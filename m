Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063362;
	b=HmyG8fXAff26csAOvAcXa1TMLAh0COR70CTtuXUPbRDl2RJci4eXmnjPWQFwk+cL4/XN
	 jY6qPUbH0EFBVe63FspufA39IKUJ6YESdu0sAVq4dcr3zWVClnaZVXlgpPabOfsSoaYex
	 4fyBi89owN01qswEIwh9u7VUdwSF21yHIODjg9P9+L0N5OmkiVQTrJVKOI7FAlBIiIhLO
	 B30IbnnwEcsiUPjmKpfJM1exQsPXkxNnUajBg/iETIe6sfGbH7zDvBGmGMJlNU7bEk7ad
	 PrObl/otQ7U5IrvJkzKGYYEWZSu1zs8E1wJkKR5QuRXbWpVSkyZ59AqHh1170suKKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063362;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Subject:MIME-Version:
	 Content-Type:Message-ID:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=xOKRJS6S6wHqmyiEQBFpJc4S0mJhhYMzslGNlM5KTzs=;
	b=xjKo3yvK76kNt72LSLPN9USGKKWOjGTGJMqmIUAUN/Eo6AL183Jn/L2ZGeMb1CZ9Drwh
	 AVybomoNIL5dzc6GDlSDVOLjZx07KTnr8WjP5pR8jO8XHHCOBvZ64mzYKUr62PHeRvfre
	 IE582rOyvUP3WZRn3vsAfCprxr55D6ZI4tmAmBVKgsxsj1KP26FzAe9p9bBvmh+1MHe7u
	 uiE6arIrf+KWTNm8i8phHZL7piUezIy7zvPAgT8JMOn5lV/O6Vqrah4p99PkjFSKzKPV5
	 MdcLapjvDYZ+7bCL1AnMeseiVET3N+5+7iKEpjZyakDQl42Hdp2VB7GH+kibMZKciUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sibgzNa+;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60033606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 18:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60033606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sibgzNa+
DKIM2-Signature:  i=1; m=1; t=1796063359;
 mf=PGpvaGFubmVzLnNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:WJcn8bAiJvR0izBCAdwdCI37kiWv
   7iInFxINvrVHQJxTBbD5VWUU5vRNDgOXYWRJJKV+IOqzEWArxcSih0aBfP3Fts0hD7D4S3yqh16
   dOS3dmAV6pdXk7GrY9wGm4hbq/zthxLzngj5RJ/ycPWhBaGiGgDm2PSh5nBJwdoL3vN22j2DwuQ
   efXIxEki4/54Ktft92Nix9l/F1ywU5kikXGvA07/3y613le5bnZDyWZCSUq7FI+accPPKgcrF/5
   /tm1LfmMjwgBicmTUfNAR3JE0bONI0v4WIyGXswn6eRxSaxu17xs20OBS+67doUcV42YVoea+BJ
   t7LLAi54SQBD7A==;
Message-Instance:  m=1;
 h=sha256:
   o86kbQNhHfCghgO7sHpc9ZrsHpNAb0mdjCJdXmmA/rc=:
   61sARd2hhIpWaUGM0EC+d4RIxszpJ/blo0EsYLSBcKE=,
  sha512:
   SSsZkx6ojwy7q92flxM4WTvZN3GDoYM2rUcTgp3m2Ee/pUtgCGrlKLUIPQs4CFGteVMkKyxeCOSDilm20CiC8g==:
   /kUXDxz8bRIyIBdfny5Y8yw5UP9YOP8XiJddAC6WBEz59mHK50knN8U0T8y3Z9O8OHgAGFZRXJSpoBgCDGQHzw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796063359; x=1796668159;
	i=johannes.schindelin@gmx.de;
	bh=xOKRJS6S6wHqmyiEQBFpJc4S0mJhhYMzslGNlM5KTzs=;
	h=X-UI-Sender-Class:Date:From:To:Subject:MIME-Version:Content-Type:
	 Message-ID:cc:content-transfer-encoding:content-type:date:from:
	 message-id:mime-version:reply-to:subject:to;
	b=sibgzNa+kW4rWH0R9njaR8nmcjwkOeyIf7Eos52CcUSnvdUjEpDBWy1KMraB4uCb
	 ztSrXrx0ACtN4+LkQHZIcxEZej3m8fn/jsUyX0gdIeccbAhZ7i8vr7fy/93NmxlGJ
	 ujHygvX4uWeboVwFzaSFI8I5Bi7nJRDTETFaRTRpgpL2iAs3WvBatwq7x6pd9CnA/
	 mp2UgqV0wroCPFIuzEA6bTzYmpblcoo3Lh61TJYIsA+w6IfWmRicpOJoN+rvcDeIk
	 eDIOCe7b2oC6DFb5D5Lk+ndrZA4PVK1D8faa8mqUSrEHouPmcK5vqcLrSs/UxIiQR
	 7JfkngD8WrnIxQE3Ig==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M3DJv-1xUXLv3UmD-00Eofl; Mon, 30
 Nov 2026 19:29:18 +0100
Date: Mon, 30 Nov 2026 19:29:17 +0100 (CET)
From: Johannes Schindelin <johannes.schindelin@gmx.de>
To: git@vger.kernel.org, git-packagers@googlegroups.com
Subject: [ANNOUNCE] Git for Windows 2.56.1(2)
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
Message-ID: <1Msq6M-1yMUsw3i4u-0142Nc@mail.gmx.net>
X-Provags-ID: V03:K1:Af4e0L743aDjXw36DjAxDrEtjOv9LLQ1E5JoShPdd3bmztYT7qk
 90zveEH4QDzShc37ZT7HJk57YAoSLgZ3390dE9I3TVVnyBRO6QMqQqMXgepBdnRXHBpoUmx
 Q4kNdEx9/sZpr/Psb1tdAJfEtmADfcL4fCGZbcOI7ZN4QJBZFP4n/WZPg7kVmzrJULGZ3Wu
 cuvEWHZsXmbrGkb2MJhPQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:OcBI4jaziWs=;ZbcioDAzm5Xb3EZMBCoyB2GO/o2
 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
 Er9nngvdIbrRfIzxb7SxOK2ahpvH6zRQZEl2Jgo=

Dear Git users,

I hereby announce that Git for Windows 2.56.1(2) is available from:

    https://gitforwindows.org/

Changes since Git for Windows v2.56.1 (November 10th 2026)

The most exciting part about this release is support for running the
SHA-1 computation with hardware-acceleration. To opt in, set
core.sha1dcBackend either to accel or to rust. To force the computation
back to the safe-but-slow default, you can set it to c. Let us know in
the Discussion about your experience with this feature!

New Features

  * Comes with Bash v5.3.20.
  * The startup cost of running git.exe has been optimized a little.
  * Comes with the MSYS2 runtime (Git for Windows flavor) based on
    Cygwin v3.6.12.
  * Comes with Git Credential Manager v3.1.0.
  * Git for Windows now offers hardware-accelerated implementations of
    collision-detecting SHA-1. The original implementation remains the
    default; set core.sha1dcBackend to accel for accelerated C or to
    rust for the Rust implementation, where available.

Bug Fixes

  * Checking out repositories with large numbers of symbolic links used
    to take an unexpectedly long time, which has been addressed.
  * In some sandboxes (as AI agents increasingly use), Git for Windows'
    sh.exe is hidden, inadvertently causing git.exe to crash. This bug
    has been fixed by showing a proper error message instead.

Git-2.56.1.2-64-bit.exe | 4666c08263a3d9e2b2631cc27a4b4b4fac67ce9815470b8fe10219dc09bd8b1f
Git-2.56.1.2-arm64.exe | 5ff5bb442ad5cfead030b4a3e490dc7e7d74b83f3a6b1ed85c8e66529c36cbff
PortableGit-2.56.1.2-64-bit.7z.exe | 61c3b2828a05e801c8b0f70abfd6df3d8af8c25dfd117d96aadb28f6f326f391
PortableGit-2.56.1.2-arm64.7z.exe | 6f417e0941afd7fb2db81ffea2984bb77b8df23e595cb183bc38fb3b6d43e30e
MinGit-2.56.1.2-64-bit.zip | e9a9cad9be796c049d2bf709aadb728d85615011675b8e0c67548bda66f30d28
MinGit-2.56.1.2-arm64.zip | 84ae1d8b39131a6ad363004a3681cc9fa7490ce8eb82bc4f956fa047a2701caf
MinGit-2.56.1.2-32-bit.zip | b6bd0d1622437f11bb9183b9eea50ef0b1d5f172bc2f4b645f774473b51b0036
MinGit-2.56.1.2-busybox-64-bit.zip | 5384d777e7254568dc79a137e7d04e2b6070076af399d574bff06c3f3ffa53f0
MinGit-2.56.1.2-busybox-arm64.zip | 48e35f581a2d9d79d815665cee289f9f7036f37399a010de82f31555b2e454db
MinGit-2.56.1.2-busybox-32-bit.zip | 15fbaafbf17d5210f6882ffab2e087d17a371ce2ccf1d2d1c1cd74aaf47f810a
Git-2.56.1.2-64-bit.tar.bz2 | 72af905d9b890c0d3f9d5107dad790cc9a6218d9fd66514556cb790e5ea91875
Git-2.56.1.2-arm64.tar.bz2 | 6cc5b9c246d3419efe8ecbd210edc7ae0049d54375ec39bdc531593f3cf5416f

Ciao,
Johannes
