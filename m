Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.7.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078255;
	b=OzSIqEkALVxCaJ6XOayNGcvxOwf3v68c/4OH6ZqAboZ7YvLQR3xBgWVgYaWOQawGSAKH
	 qT0OoxRXAUbVPL7eXphLvPw82a+0EILMlgt/FWDZA2VbYhrGBExpqR89NQRV9snV+Tpry
	 JzKdT+tFfnALQXblMZjhur9IAWvZYLBjDPTZGqa5Db32+sGRZPDpedeYUu1LM511h9B2r
	 c/xsEtoj1nStUUkqQi3l/DRG+vvSNvTXo0hz+/Ha5aPRU+BYuZ1pu/4KS3fdmTB0Ca86W
	 MmzryyK8WAGmybsZ8QplyaMkptLgy45arghPygcmW1aQbcNakb+KGDn07NzwT5D4+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078255;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=9o9EWNgynXFu2LF/EXNbLv6X/e99Od/kC8uWx3Wbwfs=;
	b=gGjc3Pn50nYOg+a0R3MUd6QT3vZGQwn2KYka158ATGFirnHN1UN9IuijhlQFEPMj7ifk
	 LkqC+iuSQm3kLws2UyOs8yK9i7TqKi2RwatsDELe3cfDC+HEadL+depW+wqK9P1fSKEMu
	 kjJMIiF1mRdKFsRTW0sljEIttn8ZSQWrHrmsYgfDW+ONGnADpwlai7xua9DfQAfaT+a3m
	 C3ZW4JDimh5wCWwK7oH5AoApx0CzGnvJLt+oePgPvBxfYWI26ez/qEFn0vb6m9b7ZbnOx
	 +aT9K21btnGijeC1Bo7UlwCbxPWHWQEsUnYR7svplhM6o94QMd7Tdt4VcWOZ9X08UYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=CmuWzmBs;
	arc=none smtp.remote-ip=172.105.7.114
Received: from complex.crustytoothpaste.net (complex.crustytoothpaste.net [172.105.7.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0F3606A31A
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 22:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=CmuWzmBs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1796078248;
	bh=+4jiUmn8n5j4TsVN686KhIyDEOY7irQSss08Nov9+OE=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=CmuWzmBsPPFSXfGrwG0huQkAJxYTi05Mb6N+3rZuL99CTthupZNtWa1kBGKCGPvZo
	 NFKxftepLld52pCM3IwrROHUDmZ1wxqJZe1QUreEanuxNxnCOkyASfAPA3GTYQ+/wA
	 KlhyymdI7kUfmdoQJVvK14BoQ1ilp/ZWOOv2MDE5CXGseFA3BF6yi7VHD/Gpi4ZgPZ
	 1USvJqdWQvNmF+ZA0XJNp6J5l07teGYIxTIQc/upaN+1GjQVRlY5Ui68Mld/5P+qG2
	 b1Z1kXa7TRuWm0VbQgNyWCb/Kl7YXWHq4pvMYZYRG4xLZU6EpIAgwGA0mGtPyXLvXw
	 enUoNLlqh8HPBy/sx+OIQvJfQoVFbY5JHn3MPI/eIY3Tcu8gJuhuDoDV7cfFrcBAwe
	 Xs2PIaM/eR4wUGLyAqemG7IQBk62ZfaKEDAUWT2W0g4Fd5Rxq1EkZIDk/ITCilrxQL
	 CJ9kc00xnm2vP8PQk2vHm4z4h0n4vxEhDlAlc3Axt2MGjWbP8fj
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:e249:b806:79d0:e6bc])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by complex.crustytoothpaste.net (Postfix) with ESMTPSA id 41CA5200B1;
	Mon, 30 Nov 2026 22:37:28 +0000 (UTC)
Date: Mon, 30 Nov 2026 22:37:27 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: What's cooking in git.git (Nov 2026, #11)
Message-ID: <aw36pzHx-uHDLxCE@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
References: <xmqqfqwjcly1.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="dJzER/wK14oohMGE"
Content-Disposition: inline
In-Reply-To: <xmqqfqwjcly1.fsf@gitster.g>
User-Agent: Mutt/2.4.1 (2026-07-04)

--dJzER/wK14oohMGE
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-11-29 at 22:27:50, Junio C Hamano wrote:
> * bc/setup-default-hash-algo (2026-11-24) 1 commit
>  - setup: fix hash algorithm detection
>=20
>  The hash algorithm detection logic in repository_format_configure()
>  has been restructured to correctly apply the default hash for new
>  repositories, preventing re-initialization from inadvertently
>  modifying the hash format of existing repositories.

If we can get this in 2.98, that would be helpful, because otherwise the
WITH_BREAKING_CHANGES functionality doesn't really reflect what we're
shipping and 2.99 is effectively 3.0.

> * bc/restrict-hex-to-lowercase (2026-09-07) 7 commits
>  - hex: allow only lowercase object IDs in breaking changes mode
>  - t5324: adjust tests for corrupt commit-graph
>  - object-name: use hexval
>  - hex: label usages of hex parsing for object IDs
>  - hex: make hex_to_bytes accept kind of hex to use
>  - hex: allow specifying hex type with hex2chr
>  - hex: add functionality for lowercase-only hex
>=20
>  The parser for hex object names has been updated to reject uppercase
>  hexadecimal characters when running in the breaking changes mode, in
>  preparation for Git 3.0.
>=20
>  Needs review.

I would appreciate a review on this one if anyone has time because
again, this is a breaking change for 3.0.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--dJzER/wK14oohMGE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8FgmsN+qcJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZ/8cpnGWWaiV7EzUFVu1EGC2NHUrCkYddcE0YOvaJBm3
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAF/9AP4htXJFrlr31ENZC/aJCoTVu25d
u03MzendmrYjnEdRzwD+KR9pzfC/reWk2qCSzs+cEHRs0ei7rqD80E7x6o61Xw8=
=m0Tm
-----END PGP SIGNATURE-----

--dJzER/wK14oohMGE--
