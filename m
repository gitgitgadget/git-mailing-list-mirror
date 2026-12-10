Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911925;
	b=vnKZqdENrMFVA7f20m5h3FqDbgnmXRQPpVN/b3gzpmCV9NWOay090eienSFN+Hr6BmY8
	 qSt0n8nKsSMyK/S43tkeFlcvJKZTCTWIF/y7w6emsSLKsGO/lG5NO1t+CBPpKW4XOjAhY
	 ilLwkWSeBwPREEKGh6NHLkUni2lh7yp2cylb6+sCExQ7qDR3B84bjRwzfW1NbppC4BlEH
	 1u4iufNspk6Ko3MAARCCSKF1cjFeHrT8xrzTanHMKeGHuK+JMFX1b6MqtE9WOnmNfyKbY
	 TB3qzJUvDZpVjbNsVLiJFyICg1i94ftNmFPdLEgTIEa0asDTMoBWDxkM8Rocu9mH3eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911925;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dxxb64AOpBaPPGy6JOuydNcZveW0XELkl2LhI7TG1Us=;
	b=l7d0zAdGUwTL5xvb4vztv+Zwoe3zcofK0t5Qju9cElBDYFMbYiaUZ5LFr0rjYuMN/KSq
	 8rVGeA6GlXhXZYRugg67Nc67eHN9LzO0xM1/+nJv7fyEsLs3c88evn6wwI1CQPSVaLGJ5
	 t9FcHYiANtElgrCOXkfinpnq2dypsqzGBb2AaaZsuWhWjZr7bBj7Is4i3p+XP16NLZoEu
	 6OYkORenyOIneKYzcPrYovyUV3ZxxLsnUAW9zjx0/49qttqyY2liKSVT4U/Ybo4wmqZE/
	 jFeee7apn2++pkZX4F3O0GSRlMyZ34XW1NDr1kbGes0VxF5Y1sOxlqRh5ul432ZtB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jwgYdq53;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U7PGso3P;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DCB606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jwgYdq53;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U7PGso3P
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id D930DEC0462
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:12:03 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 09:12:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796911923; x=1796998323; bh=dxxb64AOpB
	aPPGy6JOuydNcZveW0XELkl2LhI7TG1Us=; b=jwgYdq53JcZPRP9t7xsZEWgeCZ
	S4dWqwNeMOQ+4ukPkYb6l9vzHof8BYf+tqKkGLOk1sYC3h/Q/HM/V8imJQKshfO8
	aAT4lLlsQswV/V57sVhRl5OBxrbI2jr/ecFljcm6bt/RRTApmImXLJ7GpXXi8dFo
	B6ymAMCPDzi3N3ibYMa6oTiRsf4n2IvCG9CgxEqmv9SCWOcrRKHdH5O6h3CpI5PT
	ZOxze41gouphiwL1r1pKKufLTbjX8N5eVt0gpyhfNVvIMgiqs2Ahz1xDIpbeo+wm
	1XCIkcQNvGpt3Ka2CdxwkH2m6d9aVlJLpzVped3zJPFxq0Cy2ZJIC4frdkww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796911923; x=1796998323; bh=dxxb64AOpBaPPGy6JOuydNcZveW0XELkl2L
	hI7TG1Us=; b=U7PGso3PWae14BtkYlNadsA39p4zG9S4TIQh6EJ4NzaRwGIEpHx
	ygiTdyb0eDtNq5OmECRcuDkFu0poV06bc45wlRcbThGMvTRE5X9KtaiT4hOnuS+H
	Lq1lFPOOliTb5mXIZfXy269/8uoyIP33EXbid5FOOk6L4bAfW7IPaFbagyxle+zh
	Gl9blc/xwbP1pBcPC3s0dXXGEl/AyQWfpj399BJQAVBMDVRUEStsKIS55V49/lbm
	7yJ2c2YiyKCmMNWhzaHYKajdTAI6aEO+nNkK/ZXLTMWoBkSX3uBRbRcJirbFSGvu
	YtS8Y6jgXow8AoGg+yd8/z2mnduwYuEaKQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796911923; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CKSAiyL5bPNN5Eudz8BkJ5D8e1WezbSsZHvPynANjsSb6rF
	QftmUX6cgK4Ve0RaJnBhDa2BSvsamW19bZAOO7t5kyFB1+PaM2pBgtWVU2r6HXhI
	FcxB5mll0HiXiUVnDoeaIv0Hjz7pXeeQuA9brXB7URKf2kZADIF3J7DgcRKALWZI
	GTCYgAE1u2QwSCks9HPNV3rDvFY1h7qwRd0TEX+Kjd4sx5itZnRAYfe9eoKHZXI3
	7FDwbEzqllTnTDBXDQB198iTLmQ4iDdjr001Mx6plGyz5EOY8gQzlPy6bavznyRo
	k1v9CReVW3F3H3rujTFhgk9DloYxIKwOAhmDXlA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6EbbkZAt5qjZuiIHsdQOWXBapXkgaxsvgovd+xySCuk=:6eqeTfwLbeBxt49lBa2jzR8zCVPCVC/Q1A2mwH+agt8=;
X-ME-Sender: <xms:M7Maa30_etPAHdT5ziVeg2FizLQHQz463gU180q034U8CPKQE7bsAw>
    <xme:M7Maa8H15qUmunW-WBd25WIfm7-8MnUOQ93eTCd3Ja2XJ0yWN-9qDTzLJvDJygSNW
    Ht7ZAt12xwo6BjnfwGRmI20uVKYiEH_0aRixho5eifCQgiKz-nF4A>
X-ME-Received: <xmr:M7Maa1j_VkSfSePtHu8itQw0J6e3LDdtuf8i-aZuTrrzK3faSaLGz-gEcrmAcQkvGlNe4g>
X-ME-Proxy-Cause: dmFkZTEF+1iRu0t7jr5hQD6hzcxT2G4gmMSckI6KEwmmBVeS7Vz28nmGBu0/gtTBaIriRR
    XfuPM+857E1yuaRPLsMJP2H8twgm1v+4zBbvwNnl7GyicyPweokRmwwU1q5Ih8K+G7d9o6
    MUUYLj7ImQnsvaLF0TVoBqBorsoCZZb/xvRZ/IeskNfXzfr7k45dibtCcZF+ydY83e7xhY
    7cdnMXHvxunkHsWTNuW2dyNgYXImMwjm4tyZm8OOn5sI4fFza4xSwkMtb4ONuYFcUU3Frc
    bBE5IhYeEXsohS6v7Fi6qUIk9RBh9jJDEsBES4TOj2U3sy+cVbZAixohBM5izYG+ESP2JR
    3QB8o1Pt+z0g6WviUitm5gyYiG74uie9gkl/uJQhmCH5WUyHfbK4C85cNQ9wWVIEf+wpY6
    xyArt0ANRKX86r7oeW661Ul00Wb4I8zCFE2wdqk3eDV+0sfwGpToBWDjG4s9B4YctEA1h5
    qGU+KQP1XMvDCBPjh/NsJbzlcQfp4th+sxpW3Bahai7mPC2MAQr48cYazP+x26UBe3i5dg
    Xnnxt7gNuc+bqOtkvSYN4DyMdnzWhncwNmfvGFx/UJL25LCZYwJVcYDlAlCNsqBHrvvtAq
    QPq1mTBZxp/UerhuVURva/cECpts3ebuW23tDuWwMuC/D2Z1rv0vzsF05EXA
X-ME-Proxy: <xmx:M7Maa38Rbh8FZDdaNsn2WIKh699Y6txCV1uKbHbuzDPwnvrSrrDD3w>
    <xmx:M7Maa8oKcHLsGzSEoprjyUDHD4cVu25pzorEJNiQ-cY-9SKS7jHFdw>
    <xmx:M7Maa2__NR8r3CHNnN3ChZrNR5K4vUBkh4gbgzj90py3__87FqwTdg>
    <xmx:M7MaawUvZGUQ6F0Ee5Xi30jkz3zEtHSIHLsC6WKcUF3aAUzYoofXNA>
    <xmx:M7Maa0kqcJZ6NZNA5T-4Q_tS8Irve_JBfVpFP7MLAqA6vgz8G-FLhfsv>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 09:12:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b66b2ab0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 14:12:01 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:11:56 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Rezanur Rahman Tomal <tomal5085@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: Question about test coverage for git init object storage format
 precedence
Message-ID: <axqzLCci_ZhpcTqR@pks.im>
References: <CAJViUnENuU0xPbtP9QeNfLa7XQX1r-vYb+5aHHULep3qxx0hEQ@mail.gmail.com>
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
In-Reply-To: <CAJViUnENuU0xPbtP9QeNfLa7XQX1r-vYb+5aHHULep3qxx0hEQ@mail.gmail.com>

On Thu, Dec 10, 2026 at 07:46:38PM +0600, Rezanur Rahman Tomal wrote:
> Hi,
> 
> I'm studying Git's git init implementation and its tests, and I
> noticed a possible test-coverage gap around object storage format
> precedence.
> 
> The existing tests in t/t0001-init.sh cover several precedence
> relationships, including:
> 
> --object-storage-format overriding GIT_OBJECT_STORAGE_FORMAT
> GIT_OBJECT_STORAGE_FORMAT overriding
> GIT_DEFAULT_OBJECT_STORAGE_FORMAT
> The init.defaultObjectStorageFormat configuration setting
> 
> However, I couldn't find a test that directly checks whether an
> explicit --object-storage-format option overrides
> init.defaultObjectStorageFormat.
> 
> The documented precedence indicates that the command-line option
> should take priority over the configuration setting.
> 
> Would adding a focused test for this specific combination be useful,
> or do you think the existing tests already provide sufficient
> coverage?

I don't think it's really worth it -- we already have a bunch of other
tests checking for precedence here, which is probably good enough for
now.

Thanks!

Patrick
