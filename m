Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433893;
	b=gaPCsameGLnRji1IcbmwrBw0ZCcXH9AsqWrb4HbKZi4d48CU1301FxDuPy6mtIba6EZn
	 N1EKg68XbFPDaXqxf/Tj39Ju/jgBvfDXJWfPA0kg/KkYppHjJ5rzVpaXylcvLp+UI6iPT
	 GKSqt4MnESGB9uCl3NiNg+C1CTM/PVrhv2Nef8Gxo09jIFYtJ9HQW+hj5PQEoVyMBO2nu
	 tClaMTuVzN8o1nBeK9iPB/6ksCXMiIi6DNYjwG4T66mVD9napKODFNSe9sVagQYZxEmg6
	 WqrVjcJS6g3APMoqOgqJpiwyYr/9Sul9cM41K6JXT7LeasKEz+78VMUCcYz6yfrVVvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433893;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=GE4bzkY481Y5G00twDu0IO60gHGU9iimwuRG/3wo2pU=;
	b=lkeh7ha+4PWHzmA5irZk85XTreeoGn1cTMTTsIv+zkblSmdKVxSOLwUUtAqBo+aB1BUp
	 fe8N7dgQs5lOIyzuk9D9y3GSyxBwYsMtHcZlU4eocLwTpn4LVGnIUmm4Z5y6hEwhKmL4v
	 p89eXMYWAJTSnpbivs4PZXcnDDdjGb22lfEGnxj/ddTQKa71kn/ZgfflcSJgn6DQ6BSE0
	 DuWkTJ+984bfa0Q+lcZ+1chEqi7A+zz1Q2QkXL1/lpIFdIBulvJcOpX0h6YiMyWddnmdH
	 ZuGfJSzwTt0fNKvA6DkS+XXWPHn8DmZezdT4fHsNlpQa2WKE8WpXybPwa6FW0ogXgbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=mwMQHeCB;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A99606A322
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 15:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=mwMQHeCB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1797433885;
	bh=vEiox/vfgd3KYdzz6l7RZcu8TomToXtWtyhls7y2l7s=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=mwMQHeCB+NwxdwF2OMXVXbqeVEZzw4L0LSh4KffPQqdWccWELd8Fq1eTRk7nwNksX
	 v55JRljPWxS+RVEn7WmfW4urKD2vMQWdtls4IHC1EnHecYf1PNUNLapm18gXk/dUPX
	 IRoQKowhYdirUjYarkdLABOBL7zYz/GxVwXym0qYBfIm0n04nxRWrjTAW2BDowzsMZ
	 k+UNMvJONc+7JeB503wAChkRY/LMJYf8zcVxwz9b7fnKbjye4/H7ji0mrb6b3u2nnr
	 uW3WTGCQd28P980ogHHy1PqDUebH0cFXZrtGWsp+BusxiMPD0lMq36vS0fekxG+hhq
	 c+Z9KNwT2MtyOKxAEHfxxi6qE82OcpN2WC74LTOzdiGmHiSmMhqmeb6zju+GCEHPHa
	 5+v+Oc1HjaKySNpDzTIE2LQ6VjfATdgnHZadcfOMjgPjXxbJWyKFGDqwUqRSXFCa9i
	 t8zFTq61bEYKWDCBqcw5WVI0zRUxtDVVlTlEiAiRTaTYhJ1LxgP
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:6f7f:1cd2:7220:29a4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id ABD69400A6;
	Wed, 16 Dec 2026 15:11:25 +0000 (UTC)
Date: Wed, 16 Dec 2026 15:11:24 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Matthew John Cheetham via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Johannes Schindelin <johannes.schindelin@gmx.de>,
	Matthew John Cheetham <mjcheetham@outlook.com>
Subject: Re: [PATCH/RFC 0/3] safe.host: limit the hosts Git connects to
Message-ID: <ayKqG8zuF7DLz-6a@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Matthew John Cheetham via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Johannes Schindelin <johannes.schindelin@gmx.de>,
	Matthew John Cheetham <mjcheetham@outlook.com>
References: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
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
	protocol="application/pgp-signature"; boundary="qqK5B9rBhJ7c43sy"
Content-Disposition: inline
In-Reply-To: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
User-Agent: Mutt/2.4.1 (2026-07-04)

--qqK5B9rBhJ7c43sy
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-10 at 11:12:57, Matthew John Cheetham via GitGitGadget wrote:
> Organisations that want to be sure their source code only travels to and
> from hosting services they trust, e.g. their GitHub or Azure DevOps insta=
nce
> or a server they host internally, today have only network-level controls
> such as proxies and firewalls to rely on, and those are not always in pla=
ce
> on developer machines and build agents.

But this would be allowed to be overridden in the global config, so it
wouldn't be an effective control for those organizations.

If people need to install software on build agents, then it's assumed
that they're going to have administrator privileges and be able to
execute arbitrary code.  The assumption also has to be that anyone with
physical access can execute arbitrary code, so this won't be effective
for developer machines, either.

> Open questions
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
>  1. Is this something Git itself should do, given that network-level
>     controls exist? I think the cases above, recursive submodule clones in
>     particular, make it worthwhile, but I'd like to hear other views.

No, I don't think it is.  It's not going to be a useful, effective
control and I'm worried that everyone's going to try to attack it and
hand us a giant heap of security vulnerabilities about it.

You noted below that the value passed to the SSH client is checked and
not the actual host names that's connected to, so this will be able to
be trivially bypassed with SSH.  It gives people a warm and fuzzy
feeling, but it's going to provide a false sense of security.

>  5. Third-party remote helpers and proxies are not checked, and for SSH t=
he
>     host comes from the URL rather than from ~/.ssh/config. Are any of th=
ese
>     gaps a problem in practice?

Yes, and they're going to be a source of security reports.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--qqK5B9rBhJ7c43sy
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8FgmsiqhsJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZwLJdbRjay/+5pj7SGVsGTdreNfXdNQw8AYBnxs8//vx
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAFzzAP9tKKzwXVQi7WBQYOatQDr8vdzc
dT8D8zfjUTUHTiIGiAEA5WFwv050VvukrZFvw+RbOdAgWNt1DOAPEo/fBipQfws=
=rlpG
-----END PGP SIGNATURE-----

--qqK5B9rBhJ7c43sy--
