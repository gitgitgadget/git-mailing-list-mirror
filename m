Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558240;
	b=lhYPLdPPq41TT+SbVPS8ARg3HDGJrjMJRXcOcra4PbmZTgRRfbZafLBH7ADxbdHPFXxD
	 Bmr4ikx6mQD3n1gSS1aBuUUyIFMI4B1wgvDNnt0qYewUkHRPllV69wgNycsCP3boF/udQ
	 4sCCfK/iF+NOdpAWQDH+VUauHW5IO+YUawBZ5qtVwEHmVMp1g6YEsYmTYFf+BG+u4qbHG
	 11JzCCbc81NEDzsDswq/yN2EhScHp1iUc7yw228JZlZCF0IVHxpIdvp9qouKlRYlV+E35
	 8DemucYpgJ5VHoH1eSLlJu7aoL83Fvj//lUa4bu+VaSkfCw1Yz02ZQlEmhxFcGpcVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558240;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=b5txat+zhAb5+hdITm7FrR3JqAko1nCbIJoVLlsUkaM=;
	b=A5qsfh0zdt7EIa7+FqkMJ/WUw30vHXUrfrF72XJXiGv3+QU3sWk5dQFEpxBOKtiG+OoF
	 8rVDwH/fP4/wRSEx3wU8othC/5xo9ZRtTz6800oevnSlBO5XXWCVlWdjVOg5pz3ZpchL0
	 STo/KIYjsqz0n8gYmfSO/Nc/38NPWyZEprn1iSYB2cPnG1xtxt6cECb84z78ysh8xBsCY
	 kKAD5f9z76c70RG+T3eAkEgMllXMtiGuiASbeSznz0jWAewLr+Zh7hOjKD77b/WcoMyos
	 5vvZvk5Ca1WOkbId9Wvvft/5gEpctfFjjDEQGv5h5GIUD48QPRTpy519YX2g/QO/k3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=JOxOzrr7;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3B1606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 15:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=JOxOzrr7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798558237;
	bh=b2ZFEJGb4bzn9GiYRui0RpXs90ZrWdEMd66a98gYqEI=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=JOxOzrr7fvQCbbjWwJV8ZRrHSY8iQU3yx1ECVriq3IEnH1Hf2fbxwXCBMsz8a1Z+5
	 RKdlp4EqJY4xTjTY/TGPGW+Oeap29cVsveSEjmT9VKla/Qvc4iHw/Ec/mvqmr4IjTZ
	 AqwxCsgb15jQFNnFTRGMELh0CnaAu5/2xKHXikOw+iQtqkLQ19EYxnR+msJygVun9n
	 rzTmB2Dn3sLMrUEZEFkEoj/5FlbDn8z74ncT2ekYeDxvEeW+mXb20AsrTME3JNCBdt
	 lHgUmTlv/mmbjSX03YL4/jQUKN4A4bIwO/8bZYoFqAPEbXxaZzQuFVWRgHtXcyZAtX
	 9eiOIoVuI4GWBbWYSHVLUxeT1ug2a/cc27Q2RAk7PN2goZc0/91SDzKJWiCn9wX7OE
	 n84urHY7BddaSgBTA0s5eMZkFP4lrshuNcDeEKX3ZAqPp2Ju9/WSRjgwzxAaw2klxA
	 5HgyKvKxmHvc3d0iC4fQRt7opUNxbPHNafSLO4qozK/HUkSwY+w
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:d579:a846:9cd4:13aa])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id EF45C42ADD;
	Tue, 29 Dec 2026 15:30:36 +0000 (UTC)
Date: Tue, 29 Dec 2026 15:30:35 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
Cc: Junio C Hamano <gitster@pobox.com>,
	Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>,
	"git@vger.kernel.org" <git@vger.kernel.org>,
	Johannes Schindelin <johannes.schindelin@gmx.de>,
	Johannes Sixt <j6t@kdbg.org>
Subject: Re: [PATCH v2] mingw: avoid lstat() after writing checkout files
Message-ID: <azPSGrTBxTNGnyr0@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>,
	Junio C Hamano <gitster@pobox.com>,
	Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>,
	"git@vger.kernel.org" <git@vger.kernel.org>,
	Johannes Schindelin <johannes.schindelin@gmx.de>,
	Johannes Sixt <j6t@kdbg.org>
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
 <pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
 <xmqq33rgam3z.fsf@gitster.g>
 <DS0PR00MB3399C5E2521276AD1BAE939C8021A@DS0PR00MB3399.namprd00.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="mqFHc4C6CMWsVBVk"
Content-Disposition: inline
In-Reply-To: <DS0PR00MB3399C5E2521276AD1BAE939C8021A@DS0PR00MB3399.namprd00.prod.outlook.com>
User-Agent: Mutt/2.4.1 (2026-07-04)

--mqFHc4C6CMWsVBVk
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-29 at 04:06:58, Alexandre Zollinger Chohfi wrote:
> > Because an AI bot cannot take responsibility for any copyright or any
> > other violation this patch may have made, it cannot be a Co-author in
> > the [[dco]] sense; we do not want to see their names listed on the
> > Co-authored-by trailers.
>=20
> Understood, I'll remove it from all three patches in v3.
>=20
> I used GitHub Copilot, mostly with Claude models, for the code, the
> tests and the commit messages. v3 will say so with an Assisted-by
> trailer that names the models. I've reviewed the patches, and the
> sign-off is mine.

That doesn't sound like it would be in compliance with
SubmittingPatches:

    The Developer's Certificate of Origin requires contributors to certify
    that they know the origin of their contributions to the project and
    that they have the right to submit it under the project's license.
    It's not yet clear that this can be legally satisfied when submitting
    significant amount of content that has been generated by AI tools.

    [...]

    To avoid these issues, we will reject anything that looks AI
    generated, that sounds overly formal or bloated, that looks like AI
    slop, that looks good on the surface but makes no sense, or that
    senders don=E2=80=99t understand or cannot explain.

Also, I don't think we want people writing commit messages at all using
AI.  We want your personal explanation on why this change is valuable
and should be included; if you personally can't explain that, then it's
probably a sign that your changes need to be thought through more
clearly.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--mqFHc4C6CMWsVBVk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8Fgmsz0hsJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZ8OUjNcYzxCE5PHhCAKdBzjsjQvTRIvUOWmNCq0eQQhD
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAHDUAP0QSDhHvh0mAKQvVrOrZY2OuXDN
8EkvVbZj3+jPWCTiUAD/WA8qmT5lQOz+lmA9R8huBxo1Yq32dIZiyWhnKvXk2QE=
=rTx9
-----END PGP SIGNATURE-----

--mqFHc4C6CMWsVBVk--
