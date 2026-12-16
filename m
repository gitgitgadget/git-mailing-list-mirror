Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410536;
	b=Bz1H1v0k1ezIX9T0PD8RWcITRvxUCzrFCAGG13omV7yjWJy6pb2Z3QoZf/rbAOS+vS0m
	 NBZUkyLnJo1ScoTzakcwIY/WQztxAbmvWRizkcCtI+b979oWiL8PJsnkVddr6RkRJXcwM
	 YA5DV5cq69LQmGkA9XXRKORuCOb4cTbZ2pixYdR3Qg7DKbB/DJNldlJnSKiAjvZPJAoR/
	 dyAVVrVl2ao45ydfhfO4HVpkquZ3qBg+ZR7zTggo2EYl1GYDUdBMjPt3/r9V2y3XCDq7I
	 AMi1MRCw4GyHXbCGX2IS9gTtxHc2taeI2SBVQUrtXh4lXi5sr+lIY/FIJV2XUGuTlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410536;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vjtb0+9uapJZoC+B01G+qNIlwUuZNeEDkQ/ejieWsCU=;
	b=POmcsi+iWhHiKbXCM8N13HFLBw7A0SgCNefrzthAZB1HkPPTxu5yggW1psR8i6nhScCT
	 0tHftNvYI4E1j1DAZhkVcuMSlLnW4thZKqnLaePcelyHLEzy2Csv1eAf2RH7DIim84+Rq
	 8Ipa0e66grBh8U7MIlTv38iT32FR0vF/XKP8SVNCwTAOVxyAMiHOtT+cPFasvF+7hjvA3
	 HvwXpyq/uWd9n/FUTKg1+upCL46h8UFux0Vt1aYlWFH0PxcYATGn+6fHq2d/BMu49dhoL
	 TNAPM0kYk8YfY4E1G8qFoIM/RnQ8IrFZHv0F5dFgcl6191hRZNySfnp6UDlfZev5hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MsHs4nu6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NHQHBUsR;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539BB606A32C
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MsHs4nu6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NHQHBUsR
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 8DC3FEC012B
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 03:42:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 03:42:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797410535; x=1797496935; bh=vjtb0+9uap
	JZoC+B01G+qNIlwUuZNeEDkQ/ejieWsCU=; b=MsHs4nu6SlZa+Fko+nHw6+3Ud7
	c9WelvFOzudVQ6Mw74f1FvSsmXiJ93H+MpDZ7aBW08eubKa1qOjuienwBKD3lZWK
	qDiX/19UmohYpBjTeVUa73Wj1zGwxwdJc4RkLLi2dIVllqk8G4A3R+apmWygXV25
	HE0z0uWygoX/GEy8LIOXPtDYsCUo7Rc4LJo6Gy4ChrH2XGswvHQG7t8P/xu/yDfK
	dY8ydE9OqKXHySKrsCWPOZHyDUIOPZbsNpFulpZAor0SWpUEyzjbM/qGC31AyhKM
	tk5bElEf+VjHp70UI5Pev8RkUEUbEoJaFYWbKZChPOqXjxb60JURe33wo2uw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797410535; x=1797496935; bh=vjtb0+9uapJZoC+B01G+qNIlwUuZNeEDkQ/
	ejieWsCU=; b=NHQHBUsRsgCiu/YXIW3Zx0d0R3aGN1LyNyHUsiHKdc2qoI29tRb
	RqXUV5eHmYqomB0Cm6XeMCHPLLYlNmlxOPk3V/K70i3jceYV5a+wsEXetXEnT8Y5
	WJZ0n+fVZ2/M4y+RfR57+WpaxljlMIhiMRs9Xc7pX51U5NjKKS9+iAlLINJCJ8eF
	YjFKQr7rfEy7KveVz4N0eI4ZqCcKT7/yCwZYTWw45xR0Fl5k7dFKlDJioBnx2j2y
	93VIpvlTrlXlcn86jVUYuaKFuW3+VIyZ9pn+ARfoRNp3zyGuPBRZj1mHQyb0qhcq
	9jCXDQaaN2sOmiqnSQRMt2M1cBy50auP0AQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797410535; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CKm4WuiuDPljIyjBM//jyQvgV0B8teDMTXwilgBFWIg0pPz
	zxfTEaV1coQVk0wh+8rgVJ89/do1vT5vp3nM0dAFYmYsY7FyuZTYb3A8naXa/ewh
	PMKJtMBX0ddyLvRQMP5Vw6524w2DeC47bI+UR8OxPwXjWQBfQntDRile1cbQVM94
	TeM8sGoYkNoeljEMW8zWutjAjjCWal+3NTLo0pxT/wlB5/RbfS7g00gwULwz/eoU
	hauKW6sQ0DEUzswe93NpY+rNgjDhGeFeEO85gpbjufo+7boEh9GOW7T8UEUL1qcW
	TLDqNH0UcNEWXRBT0fk/kcX3OrdAbKx5Ny7ePxw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PV/n4Fc2v03cv+bdTHVf56OaenYQP8FPQU0zl0s8Kus=:tRtesh/LENzu7n0nzGnpyxqH/HC2uZd4OEQLxBGY4So=;
X-ME-Sender: <xms:504ia6aEBO6cV-EbQPioUtkFXOVwgwnEs0dQsfHKhs-O4q-zI794hw>
    <xme:504iazY-tXyyIbb0kaFEbbUBnt1seUKve2rNkyK4D51vMvp7qDwaGJZARJ5xMCZRW
    q6xD2YrCH9crXozSssFAt8Vpxd47Sax0hnkMB_fziHkFp17etzhvn8>
X-ME-Received: <xmr:504iayn3IFED0G2Iu8s4qJ81VKJ22ck--uMG1oYjkjBhfV_DmUFqZgmbhH4KPZccbN0VED4>
X-ME-Proxy-Cause: dmFkZTE2M7oec8sG+35GSzChl7m05TAbiQaN5qJjnBaZQ8SESZi5j2a57PBTUDiwRE95HJ
    E48OnUpFd6+TOl/g9UK0x3We3j//0hmffxpuCYzuJa6OFeav6zUTdySfIZRIIjXMf8/jH1
    y6ZSlz74M/Cqr1lkMzVj737dDMdQLnEPTxjeB7IH19IGPU//qR8XKPhkBmjQqcyq7fBVJo
    UKKaqyHgWPbPY4zpbpP5UuiVswPJ2CLHXGhGp5ybsFryMCwH13L8wEux6CiwieXb7HObf+
    KGHP2iAHI5kpmS5XTFG3D9YgrlFHlKdZi/kjzlbnCu7idJxvQaVzYo8AfV7jR6F0ukdxnK
    ECQJWQa+4gfkt9LdzNdQEeyWh752/0veYn2WReUaRRb232Y9H8YbKqpabdiRO8Ue49Xrt1
    NSblXbW0uiVqMLCddL6XFzBTgCNFpUF5OYJeMr4AvU8pJo6ZQZIRM5TE3KMJRW3rZai2vh
    caM0DcPA57Bl4DGIXVjCyTRjV6rSDysMmZklnxID1qx97J0xVAkj3hkQRLi1xWXQaXfdRI
    w1KM7+RSYyantf42uO11b9HfovhezwQlNm5QHSFwb/Mk/Ff0ieoK65CxCZzenI3RgttF9i
    flKO4QJNIpGnlbPjDJrFBz6ya/Hofi2LvCstiTFbxmxTJgFycVIQGxlztb4g
X-ME-Proxy: <xmx:504ia3xbvri1Mri4RsXE6oPjSSek-S4BIS9xs_dsoL-jdi12dAVchA>
    <xmx:504ia4PZVHd8lNIbiB3GpJIMJBvhVdwSdNOT4aBk2wUUuHzqrRew2w>
    <xmx:504iazQ66MZgrYClDNWSQ9ITv0SJO6aYK_QuyOTjc3QAJyTwSQ7KBw>
    <xmx:504ia-YysPBze4-mYQklo2dBwLWk1zFsty9hqvheZOOegvbPpYsqwg>
    <xmx:504ia9zdprrYqwcIoInnCt0q8h1P5oyJ1fCzqD13o27nD6Yv8MMGug-1>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 03:42:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 46175714 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 08:42:13 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:42:07 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2] doc: document gc.auto fallback for maintenance.auto
Message-ID: <ayJO3_q6dfaVtBwp@pks.im>
References: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
 <eedebc2f-cde0-4eb9-902e-e75f81ae0da8@slotsi03m44>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <eedebc2f-cde0-4eb9-902e-e75f81ae0da8@slotsi03m44>

On Tue, Dec 15, 2026 at 08:58:10PM -0800, Wolfgang Faust wrote:

Please make sure to reply to review feedback directly so that it becomes
easy to see whether you're going to address the feedback. And it ensures
human interactions on the mailing list, which is something that we value
quite a bit nowadays.

Also, it would have been great to add a range-diff so that I can see
what has changed compared to the previous version. Like this I have to
manually compare the two versions to figure out what's changed.

> diff --git a/Documentation/config/maintenance.adoc b/Documentation/config/maintenance.adoc
> index 165102518c..c505bc67f5 100644
> --- a/Documentation/config/maintenance.adoc
> +++ b/Documentation/config/maintenance.adoc
> @@ -2,6 +2,10 @@ maintenance.auto::
>  	This boolean config option controls whether some commands run
>  	`git maintenance run --auto` after doing their normal work. Defaults
>  	to true.
> ++
> +If unset, the value of `gc.auto` is used as a fallback: setting it to
> +zero or a negative value disables automatic maintenance, while any positive
> +value leaves it enabled.

Okay, so the only change here is that you now explicitly say "automatic
maintenance" instead of just "maintenance". With that change I'm happy
with this version.

Thanks!

Patrick
