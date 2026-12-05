Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476802;
	b=wPnaDmKygqN6vYbfh4qKqONmqECt9izu0SoPJjCdZ7K9IK7cNSD8lzj6bR8PyWYyyi24
	 Dtu1rA97Ccl6TWrF2mqVt1KqQUoKPW/yQeJ6sYW0oyk0a4+8cIUqGCgIHkpJC/uI1vSVy
	 hSKJsQ7kWUgXBiqmRMe/lx8JY1bl84+1jmV7PG7Nmjop+iKQFzFHjjOKPL9fc4J2DOPEu
	 V3SaNRLLWhtGeeARIHXlMaUtxF1GWExbmrWA1OvYV5Uc40t7PaM7nBIV5FT65fxWyyBJM
	 RJk/SLOOK4bBEes0PRIQom0X3k8TiS6s0fgUWCxj4mrHUku6rJBjzP6umNBUyghvhtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476802;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 To:Content-Language:From:Subject:Autocrypt:Content-Type;
	bh=i/rFuTaBwBiF6FZaQIP+iohsVsSM6/KlEOeOoozvX2Q=;
	b=NHA5ZkaVhupHT2VtiZ0aatGoO4Bn5AoXp5ln8WxwVk/HBTOTFR8la00vK9Yv2OyNgCT5
	 GkME5Owm5ZFScz9+fMIikqSjrUY7Jn0I0CYAAYSXVTkpyqVfpZqHD2iOjZJTG7671DVIZ
	 nIncChJSXPlUkv4naWVU1a1Hdn9qfY0zse2uQF2GMpbNn/Gpcf9GQLnfiqGUFIZEioQaF
	 tT/25U9D5+sSfJOOaw6Ja15M1xW3SrV1zVbqxPb7KMGV6x3oT7eiKl+Xvdzou1BAzKChc
	 j8qSUqHUqk378wmMwyOoGHTrn+++xPL74HG85w6MUwHbAfl9bbviQk66oH8KuoTX0yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=velocifyer.com;
	spf=pass smtp.mailfrom=velocifyer.com;
	dkim=pass header.d=velocifyer.com header.i=@velocifyer.com header.a=rsa-sha256 header.s=key1 header.b="S/CBJKBI";
	arc=none smtp.remote-ip=95.215.58.40
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD21606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 13:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=velocifyer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=velocifyer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=velocifyer.com header.i=@velocifyer.com header.a=rsa-sha256 header.s=key1 header.b=S/CBJKBI
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i/rFuTaBwBiF6FZaQIP+iohsVsSM6/KlEOeOoozvX2Q=;
 c=simple/simple; d=velocifyer.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796476799; v=1; x=1797081599;
 b=S/CBJKBIqO2fDszW3l/rGV/TOktszSqdLtrnAME8yA+4fBp4OAzltcBnPSYvBug5CpXe42th
 MIWd6YDxfFPi7SDr4a+v5GnHF7uqACjtQvVlROCjWumeg4OU2+pqqS1iXtYJ9v7HN9+tCFRYqqb
 bm5HwoVgncAzawfn4flKztRapi2ybVSmWrXKjmF+25CukUxn+fEdxptFIQU6zGk3nCZgrm5gA9I
 L+3hBgJp91NksDzyY9PR5FzFI+7g3pHhEgcWE2MuWPaW3+dCfstz9h2j5j00f+B+HfGLBV9tGQQ
 idNiDMoxyTGSfWARrCC5Ai0Etpi4XspdeiuArfLgeyy4Q==
X-Envelope-To: git@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 288be59a7dbb65e2;
	Sat, 05 Dec 2026 13:19:59 +0000
X-Mizu-Trace-ID: 288be59a7dbb65e2
X-Migadu-Flow: FLOW_OUT
Message-ID: <61fe3cf6-dee9-41a7-a081-648859f2df03@velocifyer.com>
Date: Sat, 5 Dec 2026 08:19:51 -0500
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
To: git@vger.kernel.org
Content-Language: en-US
From: =?UTF-8?B?8J2VjfCdlZbwnZWd8J2VoPCdlZTwnZWa8J2Vl/CdlarwnZWW8J2Vow==?=
 <velocifyer@velocifyer.com>
Subject: Seqouia-SQZ for OpenPGP operations?
Autocrypt: addr=velocifyer@velocifyer.com; keydata=
 xjMEaCpEhBYJKwYBBAHaRw8BAQdAZBZWSN4ekixMHE7duMBmw/2uteCfmp68D/mxaYk/dyrN
 JlZlbG9jaWZ5ZXIgPHZlbG9jaWZ5ZXJAdmVsb2NpZnllci5jb20+wo8EExYIADcWIQQboPxL
 gODyGwJpjO5jTr+HQMdIvgUCaCpEhAUJBaOagAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEGNO
 v4dAx0i+HU8BAJGd99DA1VdBzcYgch16XK7mC78ZqEwGegVCRerWry8RAQC3MJUOiyQ062Ol
 /3iNXY6zk2QXaAsV8eUbFKUo1HiwAs44BGgqRIUSCisGAQQBl1UBBQEBB0CEoaVGilG8Qt/y
 Xp135G4fhWjJH7VQkPIFo8/MsZspfwMBCAfCfgQYFggAJhYhBBug/EuA4PIbAmmM7mNOv4dA
 x0i+BQJoKkSFBQkFo5qAAhsMAAoJEGNOv4dAx0i+yNYBAKcE1fbRCPqWwsIpRvOjSq9Spvhl
 veEFpUMPaQ1tp7qOAPkBfZroJ8veENH/8sz+Gf/QK6O1kcqC4d/vAASzMpOiAQ==
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ruVf0w2Z3z30UsbKT2bOtw02"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ruVf0w2Z3z30UsbKT2bOtw02
Content-Type: multipart/mixed; boundary="------------0kS6NZCCOtDsLLT51MoWhtZz";
 protected-headers="v1"; hp="clear"
Message-ID: <61fe3cf6-dee9-41a7-a081-648859f2df03@velocifyer.com>
Date: Sat, 5 Dec 2026 08:19:51 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: git@vger.kernel.org
Content-Language: en-US
From: =?UTF-8?B?8J2VjfCdlZbwnZWd8J2VoPCdlZTwnZWa8J2Vl/CdlarwnZWW8J2Vow==?=
 <velocifyer@velocifyer.com>
Subject: Seqouia-SQZ for OpenPGP operations?
Autocrypt: addr=velocifyer@velocifyer.com; keydata=
 xjMEaCpEhBYJKwYBBAHaRw8BAQdAZBZWSN4ekixMHE7duMBmw/2uteCfmp68D/mxaYk/dyrN
 JlZlbG9jaWZ5ZXIgPHZlbG9jaWZ5ZXJAdmVsb2NpZnllci5jb20+wo8EExYIADcWIQQboPxL
 gODyGwJpjO5jTr+HQMdIvgUCaCpEhAUJBaOagAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEGNO
 v4dAx0i+HU8BAJGd99DA1VdBzcYgch16XK7mC78ZqEwGegVCRerWry8RAQC3MJUOiyQ062Ol
 /3iNXY6zk2QXaAsV8eUbFKUo1HiwAs44BGgqRIUSCisGAQQBl1UBBQEBB0CEoaVGilG8Qt/y
 Xp135G4fhWjJH7VQkPIFo8/MsZspfwMBCAfCfgQYFggAJhYhBBug/EuA4PIbAmmM7mNOv4dA
 x0i+BQJoKkSFBQkFo5qAAhsMAAoJEGNOv4dAx0i+yNYBAKcE1fbRCPqWwsIpRvOjSq9Spvhl
 veEFpUMPaQ1tp7qOAPkBfZroJ8veENH/8sz+Gf/QK6O1kcqC4d/vAASzMpOiAQ==

--------------0kS6NZCCOtDsLLT51MoWhtZz
Content-Type: multipart/mixed; boundary="------------sh0xAuNAxZNpaNOnU0DcX9LN"

--------------sh0xAuNAxZNpaNOnU0DcX9LN
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

Q3VycmVudGx5IGdpdCB1c2VzIEdudVBHIGZvciBQR1Agb3BlcmF0aW9ucy4gSG93ZXZlciwg
R251UEcgaW1wbGVtZW50cyANCkxpYnJlUEdQIGluc3RlYWQgb2YgdGhlIElFVEYgc3RhbmRh
cmRpemVkIE9wZW5QR1AsIGFuZCByZWZ1c2VzIHRvIHJlYWQgDQp0aGUgbmV3ZXN0IHY2IE9w
ZW5QR1Aga2V5cywgaW5jbHVkaW5nIGtleXMgd2l0aCBSRkMgOTk4MCBQb3N0IFF1YW50dW0g
DQpDcnlwdG9ncmFwaHkuDQoNCk1vc3QgZGlzdHJvcyBwYXRjaCBMaWJyZVBHUCBvdXQgb2Yg
R251UEcsIGJ1dCBpdCBzdGlsbCB1c3VhbGx5IG9ubHkgDQppbXBsZW1lbnRzIE9wZW5QR1Ag
djQgcmF0aGVyIHRoYW4gdGhlIGxhdGVzdCB2Ni4NCg0KV2hpbGUgR251UEcgMi41LjIzIGhh
cyAqKnBhcnRpYWwqKiBzdXBwb3J0IGZvciByZWFkaW5nIChub3QgZ2VuZXJhdGluZykgDQpS
RkMgOTU4MCB2NiBLZXlzIGFuZCBSRkMgOTk4MCBQUUMga2V5cywgbW9zdCBkaXN0cm9zIGFy
ZSBza2lwcGluZyAyLjUgYXMgDQppdCBjaGFuZ2VzIHRoZSBkZWZhdWx0IGtleSBnZW5lcmF0
aW9uIG1vZGUgdG8gTGlicmVQR1AsIGFuZCB0aGUgIkZyZWVQRyIgDQpwYXRjaGVzIHRvIHJl
bW92ZSBMaWJyZVBHUCBhcmUgbm90IG91dCB5ZXQuDQpMaWJyZVBHUCBoYXMgbWFueSBbMF0g
ZG9jdW1lbnRlZCB3ZWFrbmVzc2VzIGNvbXBhcmVkIHRvIE9wZW5QR1AgdjYuDQoNClRoZXJl
Zm9yZSwgSSBzdWdnZXN0IHRoYXQgT3BlblBHUCBvcGVyYXRpb25zIGFyZSBtb3ZlZCB0byB0
aGUgbmV3ZXIgDQpsaWJyYXJ5IFNlcXVvaWEgc3F6LiBUaGUgU2VxdW9pYSBzcSBDTEkgaXMg
cG93ZXJlZCBieSB0aGUgU2VxdW9pYSBzcXogDQpsaWJyYXJ5IGFzIG9mIGEgZmV3IG1vbnRo
cyBhZ28uDQoNCkZvciBub3csIHVzZXJzIGNhbiB1c2UgdGhlIFNlcXVvaWEgcmVpbXBsZW1l
bnRhdGlvbiBvZiBncGcgDQooc2VxdW9pYS1jaGFtZWxlb24tZ251cGcsIGFrYSBncGctc3Ep
IGJ5IHJ1bm5pbmfCoGdpdCBjb25maWcgLS1nbG9iYWwgDQpncGcucHJvZ3JhbSBncGctc3Eg
LCBhc3N1bWluZyB0aGF0IGl0IGlzIGluc3RhbGxlZA0KDQpbMF0gPGh0dHBzOi8vYmxvZy5w
Z3BrZXlzLmV1L2NyaXRpcXVlLWNyaXRpcXVlLmh0bWw+DQoNCi0tIA0KR2VvcmdlIHRydWx5
LCBWZWxvY2lmeWVyDQpJbXByb3ZlIHlvdXIgd2lmaSByZWNlcHRpb24gZm9yIGZyZWUgDQo8
aHR0cHM6Ly93d3cueW91dHViZS5jb20vd2F0Y2g/dj1MWThXaTdYUlhDQT4gKExpYnJlIEpT
IHZlcnNpb24gDQo8aHR0cHM6Ly9yZWRpcmVjdC5pbnZpZGlvdXMuaW8vd2F0Y2g/dj1MWThX
aTdYUlhDQT4pDQpUaGlzIGVtYWlsIGRvZXMgbm90IGNvbnN0aXR1dGUgYSBsZWdhbGx5IGJp
bmRpbmcgY29udHJhY3QNCk15IE9wZW5QR1Aga2V5IGlzIDFCQTAgRkM0QiA4MEUwIEYyMUIg
MDI2OSA4Q0VFIDYzNEUgQkY4NyA0MEM3IDQ4QkUgDQo8aHR0cHM6Ly9ibG9nLnZlbG9jaWZ5
ZXIuY29tL3BncC1jZXJ0aWZpY2F0ZS5hc2M+LiBQbGVhc2Ugc2lnbiBpdCENClJlbWVtYmVy
IHRvIHJlcGx5IGFsbCBvbiBtYWlsaW5nIGxpc3RzDQo=
--------------sh0xAuNAxZNpaNOnU0DcX9LN
Content-Type: application/pgp-keys; name="OpenPGP_0x634EBF8740C748BE.asc"
Content-Disposition: attachment; filename="OpenPGP_0x634EBF8740C748BE.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

xjMEaCpEhBYJKwYBBAHaRw8BAQdAZBZWSN4ekixMHE7duMBmw/2uteCfmp68D/mx
aYk/dyrNJlZlbG9jaWZ5ZXIgPHZlbG9jaWZ5ZXJAdmVsb2NpZnllci5jb20+wo8E
ExYIADcWIQQboPxLgODyGwJpjO5jTr+HQMdIvgUCaCpEhAUJBaOagAIbAwQLCQgH
BRUICQoLBRYCAwEAAAoJEGNOv4dAx0i+HU8BAJGd99DA1VdBzcYgch16XK7mC78Z
qEwGegVCRerWry8RAQC3MJUOiyQ062Ol/3iNXY6zk2QXaAsV8eUbFKUo1HiwAs44
BGgqRIUSCisGAQQBl1UBBQEBB0CEoaVGilG8Qt/yXp135G4fhWjJH7VQkPIFo8/M
sZspfwMBCAfCfgQYFggAJhYhBBug/EuA4PIbAmmM7mNOv4dAx0i+BQJoKkSFBQkF
o5qAAhsMAAoJEGNOv4dAx0i+yNYBAKcE1fbRCPqWwsIpRvOjSq9SpvhlveEFpUMP
aQ1tp7qOAPkBfZroJ8veENH/8sz+Gf/QK6O1kcqC4d/vAASzMpOiAQ=3D=3D
=3DtVgn
-----END PGP PUBLIC KEY BLOCK-----

--------------sh0xAuNAxZNpaNOnU0DcX9LN--

--------------0kS6NZCCOtDsLLT51MoWhtZz--

--------------ruVf0w2Z3z30UsbKT2bOtw02
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQQboPxLgODyGwJpjO5jTr+HQMdIvgUCaxQPdwAKCRBjTr+HQMdI
vowyAQDaPWX5hKVbgNWP/Iqkclw4Ox2SwqGg0/iD/DhDa1mmRQEAwVIppjlSiDR9
8NrMklEwCRi0Tl7i1PBxqsZsAbk9QwU=
=y9lR
-----END PGP SIGNATURE-----

--------------ruVf0w2Z3z30UsbKT2bOtw02--
