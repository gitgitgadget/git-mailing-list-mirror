Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878684;
	b=TvcRQ+uyWkrl5KXeEQ2mKIlE3kASFLRpOOOOK/Ww+f8dFvMKQb69hYxWD7r5fNO9fISi
	 AZdnwJ1wNiGC/MFKWQSwAt6/lMp3CbnQkjSqbLUdqAkpUy4Sv3GORmqpNAMHmFnbsXt4L
	 dEqQ5gKnWFrcZrBF6rivTvcu7qfghXmz53RDHtD5iykLLbS0NHcjqJteKcOM7dV09Pm07
	 yJt+RqCBDZd9yYAelZEIgXg4fay1pWDUrBKluc2QhB4nwWodmKf9ztCTOrXSPMfqjM9Dt
	 I9XOZOyPuVSga+P0DxuipLYtvwv6AgO77QN68R498FMe/q7NLeRTgbHHpXncrRfTlUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878684;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=GRWUdwdo7ROVi7TZr2lNgdkSPui5wKE+NYFcjdlTJ94=;
	b=bD0EDhK4vO9ISoztXlrU1c91Ys2PFdr1wwb2CvSrYhdJ+SoHSw0g8Qvff048zv3S+WlJ
	 1jvcf/t0V7EFWaf2a43UqZl7FBYIk18I7xv48gm53BFFYy75CTC3DBOJbuW6ubkB1/l+Y
	 zSWDJByLryertdRcMUlylpx77d1YwQt5tIXA7aI6CcrCFY1wgV7fqCcRI5LmmN8/ZRqME
	 ZZ3nUs9NCtpzb7HStBrErdp9tYrYzajzvG8/+KSjRP9plwotJ3wLite4cebQVx9wiblv6
	 1cYb4t173d+jb+VyT1Cs403X57qkgC1LDQTOKAzVgtPB+2p1J4hWRThP+sIc97cOKnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=joFLo+Uh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TMwjywXx;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7811B606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 04:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7811B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=joFLo+Uh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TMwjywXx
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id C730A1D001E8
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 23:58:03 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 23:58:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796878683; x=1796965083; bh=GRWUdwdo7R
	OVi7TZr2lNgdkSPui5wKE+NYFcjdlTJ94=; b=joFLo+UhQBpyzDwMXQFXAc2OYV
	+A/GjmYARv9FFkJ+pqZMGWj/RkJ2xodxADcud3H4rvXyNHRPCt8eOSbTpnmW0TP3
	dvEgo8qOvahoxF5Njfi/SkMzwfV6nYeAp+hgAtmWe69z8Caww7ZcoM3xa+6GKyMr
	VDdWrCtERDP+GE8B2Up5BIZAp7aGZlOMElHmFfj2V7fwkXSMlsm3gx9pX4qxK7ps
	D3TEe3RHitQsLQ+FXUcvcC9uRDYXKAbkNyPoVm7ElxlmB8qdEbkZjVWWY+8f1LGV
	b7Bex4TnuWobIPqQk5gweZq8rlWTNQFi4YXxk5ppkLitjnhCUWBo8we4/qTg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796878683; x=1796965083; bh=GRWUdwdo7ROVi7TZr2lNgdkSPui5wKE+NYF
	cjdlTJ94=; b=TMwjywXxRNzVUjPlfMD+ma2YlzeGqJC/k/r2XUi1iYX2k6RwB2N
	BQVfc5asKlUVpdF3lSACthG//V3hXBfHnog5B64SRPuqKUEzn2PA37hzmq+lzsCe
	aQKSvrG5u6cmialqBzqb1R/sthcpsmyu25PIBHg1rJ5jsDSn9c2+s4pHgbU+mqdp
	dm3VLNdzd3MZA/bsSEAfQiY6HA0nX/0ZKnXGruZnyhhJKbV0mWV+3tzY9cLCkUs/
	DcRXe8RZYYN/Yp3yldvEPkRYry7Ftpt3L7pE8vZaSeAhqbPzxKQcIX+vDDJVNcc7
	pmpgqeZMAd0xr+T1HWi8Cbloelk3z9Gr9Og==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796878683; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:S2MDtGqDgNb11ssVxQYNOUpW7ng5li7XsPgS5BfULWgs121
	xHumhQTq9PPNMzEoB7gTnXoeQyzhxqN4A4tfSq1KfYytx8IjCpFN4r5MaC5SnzKO
	r89lgq945nx7ycjyYj+FkQybpsmRw6CEZlRtQ4r4YWrdCmS4Uw7DBMYMzH/UqSjc
	gHRB+Bp2wccBPrjALkpuf/pvPtBju9Id4o9dOPm0K1T8oVg26OXq4pp91rsDedhB
	z74ZR7Q4fv7gnwOQuAlsbR894xtWjg9C+mYRijK2FEOqW330Lr+5w91OkVzzDyMv
	XH4JcgRvvG7bw0PANubCNGFsJQ12+3JKwEYQSSw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:b3/I+D5aglpF8AOvH8j1wO7Yw0EJAo+93Q5sswkKGXk=:JLHEYkruDm3wpGrG0pGV/+P0XNVVgGasRMxR3lfKagw=;
X-ME-Sender: <xms:WzEaawGsKNeQGWnMoqRUJmCA2-Eit3qgCK_aO4_PcjzrN8kP5F7aJw>
    <xme:WzEaawMJ87AMwUYu_5DeqmKsPmPnovR9LguKCx9n3A6y5YQ9rlr0-atCdRpi839bk
    ZoiqLKFiYcLDEgaeVA7QDT1a_o2fays4XNStU4gWBJI6VCcwOd_gKQ>
X-ME-Received: <xmr:WzEaaycbaj2UXgDGx7C08BgAMhMvCdPIxUULzDaBsgnBfJNbP91vL96uvIOi5lVPcKhJsdGywyuTDjZVvHY4_NYCMJ_jIz8MueS_>
X-ME-Proxy-Cause: dmFkZTGPe9GqyLPI5HKK8DDxVRTVc2aujyMM1X6QW8s85RXcZc+658aQbO8WmxQqoiiiXp
    2cd4jaczkuJKV+Yk72tCR1S9VDp68+ooC0MSzoSOHHoKc7iDGL5rv9WXrHpg1NWOjaCr1o
    kU/g3C1xkUhGM05OZ2V4VKUR5foZKYYK8wmeUafaMP9nkTkya+Za7959f1LjPUKN2pENSr
    49OMWGvV91qCMdzltzsyGBoSdbgNX5gPrhXOTgPJcs5iW8YYxHR4mlnicubroRFRkEq54q
    CiuNQNPaIcf/YAsS3i9KNtKDlywAT/vyNLV1bCC6/i37Wihmyc+VZUhDV77IuPIiIQVEtA
    kf/D5HcQDbB73MJd4e7xHldAd1PPVfQOHzojWqcicA8HiHTghVssJgiwtobk/RZzLueNPb
    oc9vozHPOIyfZPIIsl5uYGeAJxcQL4Ol/2V8nj3d5OHvZ9CbAHE4Aw5U6Rx1GEu5F5r1ID
    cRI7VEp+xYSX4Ll0IJJaBJr9/MnNjg6V5mprgp+9F+AmQRDsbu7yNRlzT/WQBpQlwoylvP
    Qp2CkDl9supZ8FoQxLOWaRBW9HnXAdbcK3gu+P3P7MW0oLyPJ9bFDTPvYK4W2zJtXeQ1qK
    FYnzMSYQzC9uE/H2M4aRnLS0/hCgY34sXriJCXVO4WOsrB9oZ24RzA3Njnpw
X-ME-Proxy: <xmx:WzEaa9vDJ9q952I_wiuxy9vpGh04xPy5jXKVAuJaT_BBu6ZC0U4gfQ>
    <xmx:WzEaaznj3knuPu1rb3BlkyDVkgUg60ikRB9sca2Nk7_A3x6yM9p2LA>
    <xmx:WzEaa_xOlJ57crmxgmX5U1shB_qr_VgrM-3lr1amjL7a4G8sSssPVA>
    <xmx:WzEaa1NRpXIE3RXbcpgH6L52gg3Uo1gMm4lV9-FoXkhnbn9Ey2xK6A>
    <xmx:WzEaa89ldOjxuc2ZfPjCpFQjfkSJNblFeyzoyOIww-FSNkOG10sc9_u5>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:58:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Justin Tobler <jltobler@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>,  git@vger.kernel.org,  Kaartic Sivaraam
 <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v4 0/9] Introduce pluggable commit graphs (pt.1)
In-Reply-To: <axnXbeuzPYno3OZj@denethor> (Justin Tobler's message of "Wed, 9
	Dec 2026 16:35:31 -0600")
References: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
	<20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
	<axnXbeuzPYno3OZj@denethor>
Date: Thu, 10 Dec 2026 13:58:01 +0900
Message-ID: <xmqqwlphn352.fsf@gitster.g>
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

Justin Tobler <jltobler@gmail.com> writes:

> On 26/12/09 01:04PM, Patrick Steinhardt wrote:
>> Changes in v4:
>>   - Document `graph_read_expect ()` helper function.
>>   - Link to v3: https://patch.msgid.link/20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im
>
> Per the range-diff, this version of the series looks good to me. Thanks.
>
> -Justin

Thanks for writing, and reviewing.  Will replace.
