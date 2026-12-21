Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822193;
	b=TgVyddS+Jy19M62aMN/+d3KLiVZ4Qhky2grA0IcEg3ChfgHdJOW5+P162bRnUAmqUMpN
	 CemDVCp4WYdO8ucLcH9nGEqXOUeByXwUDHy/IHXGRgx3rsXmk0qCGikGbibxxSHrUCKdi
	 f8q3r8vBkW6x0S8EdMhbQasCNjId4rRsNKPMiB/DCHokTp/54F6zbjoAgAiPr54MWmqwm
	 sX0rYFYNpLODFf448X/m2fWjJVZj2oVtA61VFC5NI0e+ZJdbPmtCmwYVkCQInkM4ajjWf
	 XmUzlIAXnvlY15G5RKwdwQJ0HGe6qvfkuTjG8RElINFTlpZArv+Mh3XhEiiFbp+g+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822193;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FVNSeNv6xEMzwc7P2Qbx4ZfHlGpvomO9FS/lN9cX9LI=;
	b=0tS1NBx0ypfFp/J61cj7a+Z/08EN19R0mwE6okACrvbT05VlVWdOcNdhru8kjqKfGdff
	 uT5wDOKGH261+zUgGa5EOQLLAEew/e2IhV37G3INUdC1kJ5DHx+eHunmdeljmmOhET4jn
	 O4G4ujQ5sUMqKJEtOm4HQr8zi2z//aKCofCKOQSsqoTWpxmeAZ1y63+DEA2gg7UYW7muK
	 Fs+M0UyrEhXm55GKdEApvdlH/IFD9132edS46kAtluZP0vREbmRGISliaRli/cRO+kwrj
	 o75tqi/c+i3CHLmouWFCN5E15x2+UMSMej6OvRDD5Y3xs1jlxKGVeeswrqVufiLb1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="ABB/GJ4O";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P2ld1xwn;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9453C606A332
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9453C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ABB/GJ4O;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P2ld1xwn
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id EEF5E7A010D
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 22:03:11 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 22:03:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797822191;
	 x=1797908591; bh=FVNSeNv6xEMzwc7P2Qbx4ZfHlGpvomO9FS/lN9cX9LI=; b=
	ABB/GJ4OvTF0tHPkjJbDQXNpyxj0zxNjwSkX/ZD0pqD4dfSRLkJ+7a5Zcg3h5EE0
	Y9c6aUi9E5tS6hrizo7xAjCgeo0GsPYKVBHqFgOaWP8TCog+XiYF6pVJtBrPM/5I
	IgPW9LUQtTeHyWnJHav7R03ocmu7RT8PIHJaEh6vh8Qsn4BTptrNkbcSH1Cb2aww
	1wVo+dTdlyBikTmmbBAZLQSBplosN9rw+Y2pzB+NRX7suwm9w9qxgiuZWNXd/h/2
	ZuxfBYTObG2vYopshJuoaAFI6FGqOSKjg2OhHIZgpnhk0mnRUg0ddeoVGe+dfpTs
	2z0Ek2JUONwBSBUynYwXRA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797822191; x=
	1797908591; bh=FVNSeNv6xEMzwc7P2Qbx4ZfHlGpvomO9FS/lN9cX9LI=; b=P
	2ld1xwncBqAulihkmMHu6xl2FQU6dAg6snfBjGo6rJwZ852nklca/6lKBv8O0sZc
	BrXnAQOLCh8HGvhw0Y2XEdrrwDdqIrg2yk/et66TAneArTnMpsnJhCbNKZifWbP9
	BgpTtSDVOkhZQGI8k1oHkp77ygtfhSllRlmA56z8yk3OcElgIXkb9xSUIkf6vzfA
	F3OH5K+xmIXgZmmQUw3Eaf3fM7QpkvxLqXu9dsdj/V3P97UxcnGSQAKiGHMH9EU0
	uuS3CZBoirQ9UZYQzHLU4OvEIdpTH/lnv10F+w1RNUoOv87GTL2Y9uaDppu4YuGM
	3W9ueKySafowhGIGt6ZyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797822191; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:lWrWBO5Av5ff9xzCXNwjy6RKtS35Qf2u18PYZ5jAJ2AC+B9
	Ff/AcnadF0Tj3vnQk55/J335P6UaQE7SiSp4CujkmMhhacXnxGjXP+wzIJqIEUg+
	4gG0Flq4GUTFLNTYqsH5Qne+yJl5qFBlDYSGuKa5vUGYPp5ARb1uqGdYBu3weQ1D
	iCmwBZvzhleab8gePJEdaqD1B1oWuHv5tpM3+k7pVxhLLhfRPcPjWBv3+7wXXL3S
	IUbl7qHBiOJ7JA/onPtnck04B98BZXw+y8q3TreqeDV2wTgfHAJfdb6/VrTkcGwN
	DOHa7KPV0LKxsiqm5SwII9v7uzwaH+UlqZH5Ctw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:uejmCXtkBuKzI9uyNm/CvbToPZmFNnSwLFBt31Sm+co=:vKbCx2SYQWSJTAXmTwJDnvXVjhY4gKigJup7xgiSGq8=;
X-ME-Sender: <xms:75Yoa26Kypz9w8RvVLhX0knluGTPcxLQXSDRiiOXRWNpEtzJFi5Ccg>
    <xme:75Yoa26FMh8Jx0Os8BU0A44lABZPLGKjoeGDaLn6g3tuUAMl3LBHfoskmtUnT4mtW
    04fqMqIQm3bbUKORVxzqzj2ZEMtL-kpfTLql-ZU1n4SSNpcIH8d>
X-ME-Received: <xmr:75Yoa6extX9OzsDwmM10s897t8nQUtSbGTnuJzMNGHPM2_THQtkd1FOkchLq9THRPyXnMo3eft18t0uFXA9kxFy036nfJZoBBQ>
X-ME-Proxy-Cause: dmFkZTErf1EaTLoAZwLLYCNRcANMooQh5w0HdhgGIv2j0iTnKXT6K9RwlsR9cP2xwQ3dlY
    NTS4rGz114GeIwkS1w+i2W64qlyf0U2vGS6Y89HkLTSJhejCuUA6fqSo+fkGqnLAq8KAv0
    eF3+RFnunUchkvfxSMuXL1S3vdZWO+B7lCVhSWQFiNJjvAN2VBXgF6/J+lJY2SBDlFXCed
    U2Vy/0LjdrC//7IEvqCADcEn6wo/3/cB94Z6btLqNjUc+Cbvv15DNUAT0+fjhuJYOMSYQS
    /me0hUc1JcE7HF9JUB5SCWnJlxcW0/US+jIRAgBoRMtlQy8A6mvd3F+Z3BeVsnGPC4IzRu
    XauIjupl+ErxnzfSBlqYZIMRMI01dsHTeglvsgBH8MQbfWRwfcbWS6QKyzhqfg11SJGRfD
    klzu3mX4BQBTn3wRKMt/fBe6Rvd1YP5aOsSi4JOINEr5KZ0n+anY3icgkW7q6l8n3AM2j+
    ajmiMsdxFKV+E9iMoP5KbWyChT0W9tP1OaxbAdSh0w4pCXnVPoyjsfcmp79wVeDr3PTc/0
    fLhQvokLvdqC5v5/lybAVRaXZtkkjSuSwE77YgMd+9ulLVtAc1rT6bHoGGCc1xINp3S4dz
    z7GTTAbzRouLo+cDRIH8YQaEU8l3hy+di7wywFZo/uFGV/MWn4dJzOKIEUJg
X-ME-Proxy: <xmx:75YoayC8DA-Tm5cHICF4Yb-Z57ZGR5GQhG8-Yp4k_1fP2Kt5gmL1Gw>
    <xmx:75Yoa18PMrTPW8QaTJpxQG3V3noEnE_o7KysCb9wclV64mPGu16D4w>
    <xmx:75Yoa1IzSo90RUtcqpbWC4GXS0Y8FIuw987XjHymLA0xOkpZcQ1UDw>
    <xmx:75Yoa2iZNqAZvGR_CEYhakldx1QUNo_PitS5qLvkdaed2iZCsN7gag>
    <xmx:75Yoa3eSEbu82CBgpVSqa0iZvJz2d3G24hInRT4JkVAc9pErqsnOV3Wb>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 22:03:11 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v3 4/4] doc: convert git-fast-export.adoc to synopsis style
In-Reply-To: <9c8d7c928706b76f9c08910657f763ff447d7eb7.1797801887.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 20 Dec 2026
	21:24:47 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
	<9c8d7c928706b76f9c08910657f763ff447d7eb7.1797801887.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 12:03:09 +0900
Message-ID: <xmqqsdzrpc7m.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Jean-Noël Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Jean-Noël Avila <jn.avila@free.fr>
>
>  * convert synopsis section
>  * convert options to `` style
>  * convert _<placeholder>_ style
>  * convert inline list of values to sub definition lists
>
> Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>
> ---
>  Documentation/git-fast-export.adoc | 203 +++++++++++++++--------------
>  1 file changed, 103 insertions(+), 100 deletions(-)

Unchanged from the previous iteration and looking good.
