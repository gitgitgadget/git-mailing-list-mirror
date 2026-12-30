Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670116;
	b=qNnbAr4OLQiL2mYL/IoUFhRoMouJcC/ogWZ7sc+GS2lGFoLIfe9F2d3VwE1hR8OW74pC
	 9jNe63ui3gpkoulM9mP4iJSZVBbbV7i8K0E6K4v3TOwHv8X3IEZ/zMWsF4U2G+wtunTHU
	 KNq85J5Zph+CZn7+XYsf1sahG5gTpeUgY+AI7VGFOEzjGr5Mrn2RKZWwR0I7Yo63oubTU
	 2Ch4e3kN1ycFcg6aVtJQ3q+7fMqijrKXKa/EX3k+ZWh9qojWVWhZVMg+huQnRWnjfVszJ
	 rzOktPDEpgaSlOrpJoDmMZkphnFht76jfRyO8XYFfuOi6e2nJfIgN133CmWJNYl9AhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670116;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=Hdw7ejfCcFetJk7HDip26mzrf7qy/+tt/mJIvSh18IY=;
	b=jNmWw/JZjl+RtQags2No984lgeaZ9AXoulMUnRWHinYp8tqSw9YltTULwxMr02wenOeC
	 SfeolXnBF3J6NnjgXe4n7FT9bxs4Bac7ASqNBbXRUnIOeLQs9AWT17fCgQIsyVxue1Idc
	 2GfzoH8dvDad53EK4VykxNS5tZWiu4KyKl2wTMYjo1r7RntPsMqQR+IImWCViH78bnoLH
	 NfYqHjq9PhykGBjluBqX5K+vsuDOpz5QM9MaVNsz9/sIv+wUhTOm8/33DtZuTwSSJYkZv
	 sTsdz5KzoDjNnYUuNOuNqZ1nlpB66T6dzrQKfKIgi3gMhqqEOk+kROTDDl4H38oePdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=vM5axr8m;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D71606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 22:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=vM5axr8m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798670109;
	bh=NVsq/EzDU7FMypzCcH3Dy6r8F51Q/cxdHGbQQ1ZTI/M=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=vM5axr8m5bBSGPxyd6+NCXPy94COk5nA58TIZWHFTJijoaxQO9jjXEZKKUlTlimjs
	 ppSUve+G5bctVWJXP+1E96w0r5ghrnbcaAAQoAfpFgJP83wm6ECXE22lFI2NRswNp9
	 m7H6iqe3v3J2XGpNrQuQ3cBubwgu8GTPjhlE7963DDQl6nzJaNNl/AeJrpcMRQIQ5V
	 wdHyE2jxjGqkDHJ4Nkp5zhtk/v7A4+bqp1n3TV5wukYMfFDosF1LtJpnQPnLxF84yA
	 QbaVKBL6Op2QOuT6aig37khJJnM9zc+J8E5vbcfGo7EnigAABKoXmm4F6554wfCnnM
	 vI29ne85CAU9UlFZdQVjaoeJAvs1zSUCPDqPsQAjIwEB44ZM2D4O+jy2u1rakgBWzg
	 uunN3NR+G33yICb82DWzuveQGrzrb5IuhKPUUzp0EwOLBMcfEKkx2dVss6kLDdT3X/
	 hO4x3ItKSxbqkmb1e65BgDCxXGoOMKA9oseuvo1xIZb/k65uebn
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:7018:2c95:988e:91ed])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 060234002F;
	Wed, 30 Dec 2026 22:35:09 +0000 (UTC)
Date: Wed, 30 Dec 2026 22:35:07 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Alejandro Colomar <alx+git@kernel.org>
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Alejandro Colomar <alx+git@kernel.org>,
	"D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
 <azU8K8gMVbzkw8bi@devuan>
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
	protocol="application/pgp-signature"; boundary="biS7UAsSwoPZLeel"
Content-Disposition: inline
In-Reply-To: <azU8K8gMVbzkw8bi@devuan>
User-Agent: Mutt/2.4.1 (2026-07-04)

--biS7UAsSwoPZLeel
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-30 at 17:25:51, Alejandro Colomar wrote:
> What for?  Do you have a use for it?  Like, what do you do with that
> date, apart from contemplating it?

I want to know when the author wrote it, not when it got committed.
Since I don't use blame in anger, but more to discover information about
the commit message (or pull request, as appropriate) and possibly ask
the author questions about the change.  If I can't find more information
on my own, I'm interested in saying, "Hey, Pat, I saw that you wrote
this change on December 3.  What context do you have about it so I can
understand it better?"

Sometimes the date is useful to me because the change was written before
I started on the project or at the company and the code is therefore
extremely ancient and hasn't been touched in a long time.  That in
itself provides me context in that if it hasn't been modified in 10
years, it's likely nobody is using the code and I can delete it if I
can't find other uses of it.  It's far more relevant to me to know when
the author wrote the code because they found it useful to write and
solve a problem rather than when it was committed.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--biS7UAsSwoPZLeel
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8Fgms1hxsJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZ7fCcFCQtNRCIggIqI8C6Y85vSkxuNHWoXXDX7ZfMPh4
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAMtuAP4vnBF00ZKPcoUTJvrfxDLX17wt
Elj3LFcILqzH3BAligEAg3qsye1TrA+7EXWNTtGSsgf3cjcbs5agMBunq9ialgU=
=2ZtF
-----END PGP SIGNATURE-----

--biS7UAsSwoPZLeel--
