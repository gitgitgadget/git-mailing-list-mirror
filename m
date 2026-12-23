Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.149.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043017;
	b=DpkHOGzRHBlQu+6tEDRRO89Rg9O9/X1xB1bxRJQ9z5QV7+8FcfHsEvara6B45wDhWrII
	 ZgBHL/MBReZIiCf7t1mu/4Nim4XFJA5f4zPhdzatrCbqX3y/2fRF1skC1R9FmE9q3si1Z
	 K3zo/7Vot4MIRUSVc8S1XCQWjshfluRX01+60Jn3w4h+cBUne635PRx+lI6Syqk+OXvMP
	 h8rSsqOC3zyxBXq6FnskIOBs8UhtHrMyPia00MfhrsJV7pMR5SyuXzS7FqwXAdewxXRWK
	 ObFtStbGepYOeoMHCSX5vr4xJU+e++wP6IJ/noIZHoZexj0Ntq5M9hFbqW/5XF5NFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043017;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:X-Smurf-Spam-Score:X-Smurf-Whitelist;
	bh=AI2MnaTNj1xbYJBNcYHWYnnxex1mYl0AZRtkuaMZTw8=;
	b=hJLDWzcvSUzEQA6Q89rLe5VnZCusE/uNf/1lCPHp8nSSgOb0V7LNaBLOitZ5zd24PF4T
	 fsOIaatlf+iw8KFj7jz6RkfogM09iuvFRVxM47EoSDUQssrNxqXxhc2mN8IPvj4ZxJwYW
	 upKTT7cM/FfOHacPQfD8f3qVHaacMfmctQugj1UVRS3y97A0Ilv/TBugM1FOrHsX6VGqu
	 CIC1ocCsEuMR4bkRzB13QxS/RJzI+scycMlUlYFJ4SOWRiHH/Xe7GHf587LlWGxMjnULf
	 4mJKbLWW9m4RkDS+qYsooL5D34BhKWQyynL33hSWWzPdV7FdKS3tv+yNMxUHjzFrPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=urlichs.de;
	spf=fail smtp.mailfrom=urlichs.de;
	dkim=pass header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=TzPvl31L;
	arc=none smtp.remote-ip=213.95.149.21
Received: from mail.m-u.xyz (mail.m-u.xyz [213.95.149.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD99606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 16:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=urlichs.de
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=urlichs.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=TzPvl31L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=urlichs.de;
	s=20160512; h=From:Date:Message-ID;
	bh=AI2MnaTNj1xbYJBNcYHWYnnxex1mYl0AZRtkuaMZTw8=; b=TzPvl31LOTxnRnKc+Tpl9qLXzG
	epCyz8lRRFn+MgJCpyPI8fIIahs/8x2skAKZBnooCACH+2hxxG+c1hM6Ggd47wJwBgLZw/ESr/WHg
	Ap52wN/TvAnXMLTiOCByUHL2jP2HjX2ATPHfqzZMtCwZG7nGnJ91XTPcF1/rj3spUBzaLrwpWixK2
	Beq4wA7/CpSQa6nC3DVZXdKcM2GGaxUmLOjZaipZWlgLObjkC0VbFSWs6WFR+6UPjrM2IPUW4B/aR
	D9utVH3OhT0UORQUEnMDPmySbC6pXs4Lp86SSTtLiF08OnlKR9boI3+wt8dCJyU7ETwMajtkCNoS7
	7towUV762r7bue3/fw/LgXt4Itv9o3bcD6yWcTxe4GlkeaQoP43ANQD9Myaa2hK4ctyNxii6aNToo
	zXjXecP9qumELW2m6YO4mHP7tIn4/X9TPJtGBLHHeqQomFMxpUnfYaquHIIJfTNPw7hlzH/MUUV+j
	Fndu6X8gMpcqvI2tjj2gDrxsEKnKpm15gzEhypUBXRunOTcbQ0nPC9LxOv41SSInIyAg9LAf1T7HX
	kwUDEkxngBqNCP9/Xjhspz4G0BliWfEhRuEhf5uc1epdoJTAKFH+LNJmvrOA6WVv27xN5dG6IzFs0
	tfv3JWlEolQQ4QP0nARA9qoJBI78ZPYmSa2OSRkHA=;
Received: from asi.s.smurf.noris.de ([2001:780:107:200::a])
	by vm-mail with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <matthias@urlichs.de>)
	id 1xgOpz-000000004TA-3J5H
	for git@vger.kernel.org;
	Wed, 23 Dec 2026 17:05:13 +0100
Message-ID: <0af14ef9-d9ad-4889-bfa6-7d5dfaa59065@urlichs.de>
Date: Wed, 23 Dec 2026 17:04:43 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] worktree remove: accept submodules unless something
 would be lost
To: git@vger.kernel.org
References: <20261223153621.3834-1-matthias@urlichs.de>
 <20261223153621.3834-4-matthias@urlichs.de>
 <20261223160053.82621-1-me@jaspermayone.com>
Content-Language: en-US
From: Matthias Urlichs <matthias@urlichs.de>
In-Reply-To: <20261223160053.82621-1-me@jaspermayone.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------rbXZXQd8rjb30zy5iuU80m5z"
X-Smurf-Spam-Score: -1.0 (-)
X-Smurf-Whitelist: +relay_from_hosts

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------rbXZXQd8rjb30zy5iuU80m5z
Content-Type: multipart/mixed; boundary="------------SDY2Ztu5NGQKsCpFqSQGifQx";
 protected-headers="v1"; hp="clear"
Message-ID: <0af14ef9-d9ad-4889-bfa6-7d5dfaa59065@urlichs.de>
Date: Wed, 23 Dec 2026 17:04:43 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] worktree remove: accept submodules unless something
 would be lost
To: git@vger.kernel.org
References: <20261223153621.3834-1-matthias@urlichs.de>
 <20261223153621.3834-4-matthias@urlichs.de>
 <20261223160053.82621-1-me@jaspermayone.com>
Content-Language: en-US
From: Matthias Urlichs <matthias@urlichs.de>
In-Reply-To: <20261223160053.82621-1-me@jaspermayone.com>

--------------SDY2Ztu5NGQKsCpFqSQGifQx
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjMuMTIuMjYgMTc6MDAsIEphc3BlciBNYXlvbmUgd3JvdGU6DQo+IFRoZSBzdWJtb2R1
bGUgcGF0aCAoZGlzcGxheV9wYXRoIGluIGNoZWNrX3N1Ym1vZHVsZXMoKSkgd291bGQgYmUN
Cj4gZWFzaWVyIHRvIGFjdCBvbiwgYXQgbGVhc3QgZm9yIGEgcG9wdWxhdGVkIHN1Ym1vZHVs
ZSwgc2luY2UgdGhhdCBpcw0KPiB3aGVyZSB0aGUgdXNlciBoYXMgdG8gZ28gdG8gZmluaXNo
IG9yIGFib3J0IHRoZSBiaXNlY3QuDQoNCkdvb2QgaWRlYTsgSSdsbCBhZGQgdGhhdCB0byB0
aGUgcGF0Y2guDQoNCi0tIA0KLS0gcmVnYXJkcw0KLS0gDQotLSBNYXR0aGlhcyBVcmxpY2hz
DQoNCg==

--------------SDY2Ztu5NGQKsCpFqSQGifQx--

--------------rbXZXQd8rjb30zy5iuU80m5z
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEr9eXgvO67AILKKGfcs+OXiW0wpMFAmsr8R4FAwAAAAAACgkQcs+OXiW0wpME
3BAAyoSaRYAZBylc6SeJNStxM+qO/Hj+mh2Jdstwp9ETXF6wZwE6j4P8L5hwbGtfhrUPTPCl+t7L
x/aWZsMHyYz98ZfppQWX4Gcelqq2MH2s/vubegQKcbWOeZRhrDCuzFuDZidkvADF4QoM+dfqrrkV
DkmzxFv18oCwEE13QoOsE+hqWzWii9KbHAeOvSV5OItukZmAWlPeMJMGnKviWv6OCPZH7sjb+MNE
fz37RgClrIOJH5DLbKHDfxR0UGgpntY8jBNiE0vWQcA/OozNu/07/zeHKvGnaUnEvyQU7HTLHoDH
6b4VtOwh9TSJ1tsliKjbPPGCmK71Cw8j/dS/E1/xMylPv+YtWs1ovVuAWZqSEqdYayIbHf2bJv/9
B/PxlitSN0M44OS90aCqgKzLzeAvyQdmPF7qB0fbVVOH/Xx5+D0UplhnKVuJ0ILbEXV1VJjyJCH2
0GAkMAqAKn1XfJeecC8ToACsQ20Nes8eIVWEgbRsreT8AjQUcZGDR2vgMDpbzwxAZaxM2TqxEt3p
MltGeEF/TxH2OL6i/KZfVqCzdx2u7LPdyjE6VaKGpwXNcR+lv7kskTormioRN6PPaMivayaaJ5VJ
zWmDeuaDw5mTiM9zWS+TyMj5veeCV1+ymzL+TYGDNkmbEhnyFyPZq2Hqn4EtnIvoRXm+QvAD7fgd
j2E=
=0yR6
-----END PGP SIGNATURE-----

--------------rbXZXQd8rjb30zy5iuU80m5z--
