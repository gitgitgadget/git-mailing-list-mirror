Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519836;
	b=Jp/U1iSv/nTk2y1Mubkdn3vjugNy3y+SJS0hDAL6Sy4vyngIpedAelu0/7HiJNB7BSl9
	 ov2tP53EYdAbyLftZxSNGNi4tFtURLROuolX6iz6bQGJWhWKn7hcCsX+rNlYlChVFofib
	 vLv8d5Q8svjwwxv/sh4sUzUp426toOpx1pqxkceDxTlkKo2uekVQwM2rUJRK05urK4rXC
	 65YBXLz5w9HO9+RtxHohCQLmN+iH5PlZk1eZvzplEO712aJuyOxQPnMLxAw/W6db1WZIz
	 kfGpzwUlf547Rmu6TjCAa2Ihi0uHRPm1Z86kbbVG6Qu+o/gdGrK8l4fLtQFtbyVXtcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519836;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5RhBOErN+g19/cXGA4m1EQbbbfuJIFArcGrh6qk4BDw=;
	b=MKcmhEckn5i63SvplRuV+T19FtVG6lwltJygMYIEJvFrHCdDH3x2Me112CFDOdnJTF+D
	 BCgS7AbwX5yD60nu2mSQaW0JiFGD6uTeQLZy5tOAeyuIM3eurLhSaBDQGEtWtD93BVtRL
	 ZP1aKQCmrLgSmF47tDtQCIo8SPVOQMkl22xJUzwYHFQ9Gy+Y7ArjuJtQxIp+xZAd/yBcA
	 gU7WWvGnXv8yRtPJ7Bwom6FBnggvFNB5X8AIA5dZ+BuSlVRgVggeRO5zzROOMI4k4Xlee
	 cQblHb6mnPtR6543S/98wk5yLxBz1v1rVIqLN5m8r5nB1NW/KDDYd1YMyTjIgAcd4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="G0n/eGUR";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="ey5r/GZw";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B726606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B726606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=G0n/eGUR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ey5r/GZw
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id CF0DF1D0010A
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:03:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 10:03:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797519835; x=1797606235; bh=5RhBOErN+g
	19/cXGA4m1EQbbbfuJIFArcGrh6qk4BDw=; b=G0n/eGURvJEseYJP417vda3lHE
	9HkzcW6wRo/zIy32SC/tmY1SVuVeIuFrBQ444USZLmUtLg4wIDVwwHm/vvpzuyLY
	Wx3zi2hbBja6Ht+b3vF+Y1Fkjub6TSrXJRA8iNjUEWcIHOBLIHm2XxU8TCJJU7+Z
	Rpf/DP0VyQOhE5RJSv5bfiLUv5U+GqH0ERjquXezoVZVrTtHzJYmKraqCrwABwwx
	8zyPjgZK7+jGwD+HO6rRRq7yW47bUNO7X81eg8yQEUlisAhwdpWDN2YKtyXT6BbQ
	s/GeGmrSjJh8YKpil5+4ST2LLhTiasCevh+sS3pddFKdUVhWFhD+En0tnShA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797519835; x=1797606235; bh=5RhBOErN+g19/cXGA4m1EQbbbfuJIFArcGr
	h6qk4BDw=; b=ey5r/GZw+W87y8kZn+5AMzKhKIog9MIRZnMBcHR3r8q7IYsQORe
	0gUlGraYHftSmEiyutlxWoAXJzd7m9OCexcleFNkBtlsFH0ilZbYEesE8hyOsz2c
	pUyGfBwAcwLLdNbdiS4f5yw611fHyP71oWvervxQkzrMsIhnGbYNj5hvIpx1Xm/a
	N9HWVewwP4jTRq47FLr1Jr2+52a+jjbalPU4S0uDgcQhnQFy8MTUZumnkg+L48bh
	eMn4tB87Dy66ghbcSzVYXCv4gAclbInQ8mb6gL8AY//oSWB8QYg8hk4Bd3SwxiUM
	BiA2AfQdAg5fhNZlYkpvJNQZfUMKQ8hpDwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797519835; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JaIWjXtaHpEzGkgiAhf0XZkxWHmxJJbRvG0WayACy6v9q60
	ZQ5buTEdHFV7g6KSWUB8UxCuAf0WTzeH9QEKO49CHg1eaUrgF7YDyWeG6+QF5uN8
	carn/s9HZXItSCk2iA2aYc4W8gEkJaT2nljzqIUJBeLSASehmsRMXtML7Q/lVygt
	xQtqXd/Qd3hA68HfPtF6fhsxx6aX5qV/C2FLaZOAuRmfzLlahgrG1gqrHK238vXZ
	XB5pam/5uSoUi9j7Wb+xMcX1WVFTskOkqlI5cKpLq/kenxugR6GriV4OxfcG++Rc
	VcJVNckQeUD2moCk+Zro028V0c2eSC3XNOs+ORA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BgnRAtiiC33AXHygi3DHrFE8nddchIjhW/M0mT7CPUs=:uBfI7tbrODJLRwr+jpID1P0KiwZCTRIRp4Y5B5iW+ck=;
X-ME-Sender: <xms:2_kja2ZfgR23QsEMXddgkF4iNd95zGxDbus7Na35Y-3GrYTJ2pl2Jg>
    <xme:2_kja7pGoTDpP-8hCUqV4sVIHxyS4Wu3ykvdIIdi8UVI-a7p2tw67rwo5P5fsde_P
    02A3FWNBp5vkBixHDY_utqWNSmVWJo7VaVg7_r5EcRseeQYh4JhBF01>
X-ME-Received: <xmr:2_kjazMV8gQYpxS4-J8oNFgdh-vkHUHar9_16Kdz0L_5qV6Kc8_wUBEtgSfiRvZEzPei3Ak>
X-ME-Proxy-Cause: dmFkZTFwCCjAJCdQUaXZ3BD18LQ876RMv5HDHBDO12FjcteUFDBvlA+8zQQQh07HS/Nq4t
    /PAII8/XhasKR99n3xOG/N/fXzN/LRNCUkPKZWaX3AMZ7rLcHSw+aXsCObB/+D2ebA+wLE
    x5DwhRRadNT8y1wVZUC2ZyQEwQUKa3EJlM9/63Ih3g2RlYAAuTM5iGTjl8SB2ob6fUBb4x
    648jNx9ahvkvTQ1qlNOxwtQScqF4pOWDosF63sGYxBR4bPnBSoWDccDHRLhzPPxziRy7yj
    CGOyc/pSP8N8kQV+CmURVnUW94ZqKjGS8j0n+ebFej/iwJ5mF3QeO/Kh44ZMFK5iaT7Wdd
    Y3ZBA+1D3r5YGMQ6yEntTB4Dm9XoP49NYLqQW4iIIs57wqye7CJwfwcU5RApBQoqYT6USy
    wCgpLd+CGUDMv8If4dxLnwqmq+gKtiVbDo/50tK1h3Wr0O3c3v0XAU4OZs57bVuxaNBg1P
    4+EfBNVNuSzG67F8TdTHqVy1dfyr5Y+SeJ2Z35f28qxWnSrAxJIrYl+XI0IUdm/BdJIJ3Q
    l+5YkBKP/VrHlfxr9/YAYZfSI3yvdgBdYiGI5oRIu2pw6e9yUAZmM6rNhFsfGcHUl79XD9
    tvTiK1GRKtIqdZUU3iYngKpeuOJ5e/hyw529oczPEWpnoDdcCSnlzm9eMCrg
X-ME-Proxy: <xmx:2_kja-pG0u17NwJw1YeRlfmxWek6Tm9FeGAZJjT-Bz16brji5dcVMQ>
    <xmx:2_kjawdCq8HM5Y961N0Yzm2ZlOPtI7pLiS3FgGVnkLvLwn0FCCqIMg>
    <xmx:2_kja8TG_pUg3N5p2qE7XEsf8Zku3RWHoMFcD8UVGE9o4lijv1krYg>
    <xmx:2_kjaxYVmWwCyXhWUnJyaqxMM-Lewsx_mIUomuwhejfxzXnEsRSchg>
    <xmx:2_kja2fG1tZmi_7XEZadblNz1FJ-tH5MO9vGeJCLIACcqYhhkn0GueD4>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 10:03:53 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ea6df203 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 15:03:52 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:03:47 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Manthan Gupta <manthangupta109@gmail.com>
Cc: git@vger.kernel.org, jltobler@gmail.com, lists@haller-berlin.de,
	peff@peff.net, newren@gmail.com,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: Re: [PATCH] object-file: recreate vanished leading directory when
 finalizing
Message-ID: <ayP507UhZaldp6f-@pks.im>
References: <ayK-AT03u-AHzfsG@denethor>
 <20261216170706.15260-1-manthangupta109@gmail.com>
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
In-Reply-To: <20261216170706.15260-1-manthangupta109@gmail.com>

On Wed, Dec 16, 2026 at 10:36:28PM +0530, Manthan Gupta wrote:
> When receive-pack migrates quarantined loose objects, migrate_one()
> creates the destination fan-out directory "objects/xx" (or finds it
> present) and then calls finalize_object_file_flags() for each object
> in it. If a concurrent git-prune-packed(1) finds "objects/xx" empty in
> between, it removes it, and both link(2) and rename(2) fail with
> ENOENT:
> 
>     error: unable to write file ./objects/e2/2d7e6b...: No such file or directory
>     error: unable to migrate temporary objects
>      ! [remote rejected] HEAD -> main (unable to migrate objects to permanent storage)
> 
> A correct push is thus rejected, and the client has to retry. The
> same applies to any other user of tmp_objdir_migrate(), as Justin
> Tobler pointed out.
> 
> This is easy to hit on a busy server: receive-pack itself starts
> auto-maintenance after each push, which repacks and runs prune-packed,
> and that removes every fan-out directory whose objects got packed.
> 4e00f13e7e (odb/files: be less aggressive with geometric repacking,
> 2026-08-11) made it rarer by repacking less often, but the race remains.
> The regular loose object writer has a similar problem, which that commit
> describes; there the window is narrower because the temporary file is
> created inside the destination directory.
> 
> Teach finalize_object_file_flags() to handle ENOENT like the vanished
> destination file case added in d7fcbe2c56 (object-file: retry linking
> file into place when occluding file vanishes, 2025-01-06): if the source
> file still exists, recreate the directory that is to contain the
> destination and retry, bounded by the same retry counter. Only the last
> path component is recreated, with the same permissions as other object
> directories, so a missing object database or a missing source is still
> reported as an error. Report the errno of the failed link(2) or
> rename(2) rather than one from the recovery attempt.
> 
> The tests use a new "test-tool object-file finalize" to start from the
> state the race leaves behind, a missing destination directory, without
> needing to win it.

This patch is overly verbose and very much looks completely AI
generated. Please read through Documentation/SubmittingPatches,
especially the section about "Use of Artificial Intelligence".

Patrick
