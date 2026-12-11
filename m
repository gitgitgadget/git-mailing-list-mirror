Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958543;
	b=pGR2J4M495vNic/FAdsIR4vrQmyVCs+FWluimTh443yWAPqlC2EwcPosJfUQuyZKiSMY
	 AzhnjY+O0A9WHI1FeBgVwmQLP2HAB9gGwseGzLqr/095J5vHG/9P+FDbj0+ypgZjFLI2B
	 GxmRw2izJD8gRqfph2fpXvfGq9HlxISDP132HA74/Kt4oME2ynS5R9FtBU9Ki3ZMBzr0e
	 YOr7wEVHe97xehTThbyglnaFyoUio0gNCe7AtJiK7eDAK7EkXjBV0g24KEya4TI8lzoD8
	 TOZiz5abceBz07lEAZQtb78ZQ5iebvrIuFJEOusyWyuD1eLilu1xRIaI7BFVsPqJe8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958543;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=k6AJrKTjUI1nBJ8lwMb7TLEM8sYVfVuBgjGPZNdKzdo=;
	b=EJypGQ3ZnMCh/k5UyfgC+/XudsuVlHO7SGH681WliRQQv44OKsZb4hIi0iLg+9YB0uTH
	 k3tqof/mNRN5S0u6JS5sAPLGA2C5stOeO0AC6XIH13hUtrREZEyy3pLgW+x28W6AlqC7x
	 EAvSMtZDurAOAf6372tGScO2PIItzUs9qvtQwCC2a4S8XJdPDPpbXDpmTmRw1bfU3O9AT
	 jwv9VUNL9DqF2N7NsGl6tUQdEVD7gPLK25z0Zl+nGyANP4pwqjUXfqLvf0sLNWyORRYPo
	 etTGULoyJ8CwbNXEEDAUrGkmAn1rXnm6zAUgpqzrRh+t3QSigbDpLf2FMtBT47NoR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TrABw0es;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="BM/xRUiH";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5B6606A325
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5B6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TrABw0es;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BM/xRUiH
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E48B014001A3
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:09:01 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 22:09:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796958541; x=1797044941; bh=k6AJrKTjUI
	1nBJ8lwMb7TLEM8sYVfVuBgjGPZNdKzdo=; b=TrABw0esY0rRAuz7fWEXCMncFI
	VZi8DbSDrlvoTfHHYVMbQX4zkzHeeTDmtpJFTkvM6YSFuca6YcHpm4ySEu8J2Tqw
	hBiOOn+UIIn8BiJQpbF/BAyKMpN2sRCIALA3r17XNBfQ5G/9VL25uFQCsPbflFyd
	khg3FOvuzX3KKmrFdOWZfT+rRv/6NqJVZwawEZN7LGr4hPQPqkrPeqZgT4LfSDPO
	IZF6+mKczAnOLCoWbGUryCtscl7I2EgBw2RJ1yB523vkNC9K0dXZnw9PpwEP8GCA
	6jLnOxs95SgQD59KWxj/cCexj1iTmpikLUqo9UyYtbX2Vu7Dw0aoKmfJ/2Ug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796958541; x=1797044941; bh=k6AJrKTjUI1nBJ8lwMb7TLEM8sYVfVuBgjG
	PZNdKzdo=; b=BM/xRUiHOETvX2QjkY6G6EWi6IRjSDQVElAXEyY+6bJGvHfDFPO
	97LZ11a58HUWQC6C7A1ZFD5Xwh1h0vyDDSatFDP1f5KX+lYKTf+IC954MvWiHqYt
	UwJCbX2PtHBP0SsxfD7+9FG0Z4Nh3upiQuayP4SFAfTePq5KX/K3drRIhTChaBFq
	2y1ogKpEbuwH1MAlyYkQetzYOcAV2niQmjfgYvbtnfSWtgrpAsIrLW9I/jRoPxPo
	e4Az8q+2nRsF8faC2YhTbB2nXDXAJ3L4S7Qu5CcafJvf0eMzrABUX/tLkxGRck9R
	MaoyrgSl6ZsE+rzt8xk3iAXicn9xVNRhNaw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796958541; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eSO+KEtmsdIEarB1g92DjOYeCelcNZRpxgV/cZCSfPQ8HkI
	mEcjC/iCzAxY/eFh0MPhsgI1e0mUsiJBejL8xMQLqT4CCsp71WErw+WbvidTgSNq
	rLWkhFTi0zD6zngUD29QZJB9YRqyX/nwiWzuZxEJsyE+QVPpdQT2Uw3BrmsZO3JF
	8rHOTo9DzzGA48VtJ1grmHsiQ1BMkjfozf/aQpiw5RgM4N9yA6hfxEGTfJPtABDi
	oIsuBumff93xkXpu/ikMRoyln5/Rl/qM7RQefnDFG3nnmSeIKE3QUaHbwPICI/cY
	NavqXqjeFsymHpUjKG6wPUnEol2LsVuBdrrY81w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:aR5uo4NdPKYKhwwEhAKsyHoqf8dMK0EpefJvRAep0F8=:kZ6LP/4q9xWcCGi7reC+wF5JW6U98lbEQykR6K0fD9M=;
X-ME-Sender: <xms:TWkba11PGz5viGim6H7-ntDJt2tg5Hq-oYpC-UrcQM8oL03Q_z-lzA>
    <xme:TWkba-VceMmk4TLGHFbWaLZz1cqlZNP1IzZRRYcjoYjJ63KwzrtXhDZHfq_XioM6s
    GM-8qBrV6hGTDYctMj-UhPp6U_f-qToR_R0tDUrQp3KhDJJtu5wMBc>
X-ME-Received: <xmr:TWkba4InFRBfnydr_fFlki9X_ab4Vcx_ozkVPuVgv3FLlp2QP27DeV8JIBU2AEu_bnKTIzeUq95SPQoMPFtJed5F64_wNjrYrOaG>
X-ME-Proxy-Cause: dmFkZTFXUdGal5C4AHHft/QLMjfh/6TJ8kmsXo6e83/S9LTWfPwsvFSLMNPO2Zo2YkcTHk
    ekJ6ZuXOssUYkYcH3X7aWydQdpcRph/hs2ABGTfypuwo6KXj8xXPfAiT5Yq+V7WNbWA6sX
    ajj7NqN9HHL2Vkl51+o/fxmkq/OmRe7ORSjCNQknc5iiurV8qx0Qta6C8T1if2N/JABhk4
    C7YohoPdoohDRWW+OzrrGXa7ouosdfA/VJCQMhGS+gvh+qAa7Dbg60b901I4EWCC44jifn
    4vMlAxqJjFLVK7PonyogfLDp+HE4pf2X8fqLthGqVMO/qFAnKh5V4KerXAfjUjcixiMfTA
    lYICXD/p+6RDb2maLEpCG2/cUS1FB1SXj5vpezOkNxPGWqLESkvN0h/jQSceoAH+Hzp6xI
    ap5oWmhfhAoRkre4VI25L6wiGG9sg/OprdArhQ3zCmlkSH29ADxWHksgmkw7kqSpqVGngD
    9C7o8OnlEYp3FniufWqm5XkoAgvPMmYpavD8MWK2hlW3giLrB5a99NgHVoc+Psq52BfQ3g
    /lchZn9Y6MkBXzK8L3w6HA9PCi+YwEFREhklj9mCTvBdJ7AlkmojDygqV4xOfuoAC9+7hg
    ktyiE0Cw7SzFp1vEt5gRp0vKEI2mYtQpr2uWA3sXbM+rA3nfaPAnsvbithtw
X-ME-Proxy: <xmx:TWkba40MCJFDUIBeHq5UfANN7QWoRHjD7DpWvjwYS_2LPxPwYw9zTw>
    <xmx:TWkba27aZBt-mIvW62lWDk2BwE-DI3FIDPbnt4eDWfRSENYotjn2cg>
    <xmx:TWkba5805VlDWYuZ-XiBWkyXvlafXfOwzmRvbm9ReZEpyAV4DOltxw>
    <xmx:TWkba1WdTAx2DnT4ektr2OSq_JSl3d0PRN2y0czAN8Eruk2GUHYx7g>
    <xmx:TWkbayjDaeT09q0q77Zgn3nbgIkRlW2oKg9tPDinQaxQrIeo07YBJZfc>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 22:09:00 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matt Hunter" <m@lfurio.us>
Cc: "Aniket Gupta" <aniketgupta3001@gmail.com>,  <git@vger.kernel.org>,
  "Patrick Steinhardt" <ps@pks.im>,  "Mike Beaton" <mjsbeaton@gmail.com>,
  "Phillip Wood" <phillip.wood123@gmail.com>
Subject: Re: [PATCH v4] dir: ignore CRLF-empty and space-only lines in
 pattern files
In-Reply-To: <DNHH5JKN4YOE.3F50S80FE272I@lfurio.us> (Matt Hunter's message of
	"Thu, 10 Dec 2026 19:25:06 -0500")
References: <20261106182945.1316297-1-aniketgupta3001@gmail.com>
	<20261129060057.74590-1-aniketgupta3001@gmail.com>
	<20261201080040.47247-1-aniketgupta3001@gmail.com>
	<20261208104229.13217-1-aniketgupta3001@gmail.com>
	<DNHH5JKN4YOE.3F50S80FE272I@lfurio.us>
Date: Fri, 11 Dec 2026 12:08:59 +0900
Message-ID: <xmqqtskkfr90.fsf@gitster.g>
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
Content-Type: text/plain

"Matt Hunter" <m@lfurio.us> writes:

>> Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
>> ---
>> Changes in v4:
>>
>>  - Start the log message with a plain description of the problem and
>>    what it breaks, including what cone-mode sparse-checkout does
>>    (Patrick).
>>  - Mention in gitignore(5) that a line which consists of spaces only
>>    matches no files (Patrick).
>
> v4 looks good to me as well, thanks!

Thanks for writing and reviewing, all.

Let me mark the topic as ready for 'next' then.
