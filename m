Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572795;
	b=NCSiW33OHqY8k/fJ/KK1LH3yiRx96rRWeXow0Nd0k8KVk69Ym08FFqETPMgAV3sSLS04
	 /rXe94xGb1MipA1DDQy0IgpAmeGJeCykwxUYvToor/AScFBLXiyHRn73DhP8nMPYK+20B
	 8Qv2jKYvn8Wk49emLe22RY5DYv0624MZvoNqp9t+4I/gtKp5S7Y5UReMZEJb0tUtltwFw
	 ZFeNpEBQovEOTFHHcZ6edHnsQd5B9Xkd68lWLzDX3MEvWYNjloB8qlyCHpWdSBf8ljOOO
	 pWLQLaLKUvlQ7jwHxeR+BiyykKwWIZ00Gvn2yjNBTvF9W/Rm4gE8cV5ITkkLCuwEFJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572795;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=Xp5jzEi50a/GxDS7vqfMx7G4bF22RMK7kiTqhbeHU40=;
	b=JLu5jqnNnesh7UUR83Y20wwdC07+1x2JnEuldeRFq4aNnmF4Lg4UjnQb+gkOZ4tLqSAn
	 abXRjX4yEI3lhUO1fTZqi7jYj+ZqHSpfKqdHJ1xZZjS8lr9GU9nvUwF6D4O/HvKpy7plX
	 mKnEo8N0dn8WdKwSFOmgeFYvb5TryyrCC23CWjj5xotqfcbk8dTLAVAGcU8sAsoRJkJkG
	 Pwjv27I/vm/ivF5OAzcqtcomJBQPhb2HzV5JIxx+UNC6uSaFm3MP0/Mht6FlTXNAcwZ0u
	 sz+082KLk0DVkWNdiP+LdaHDYiGLSwzEc3OtP7wphh4YyagvqbrIc8XxOZ9+sIo7i3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b="KF5x/Hhp";
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AEB606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 19:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=KF5x/Hhp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798572794;
	bh=9T3H9TmI0P10HSnjS7RlMO4rbA6/KWr4Wa8l/dZ+kjU=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=KF5x/HhpwHJvhGPZnf/SfoiPiSQrOPdko2Ids0zANfCCcdydpuj2ueqcbROD/fL70
	 7/q3a6SfnPgNwp6xYmC5HMsy9QnHodkjnbRW3xfGfOWx1yY7hvJ3ZZLbN9u31JHH2S
	 kIYxDZjk3arJPtP56ky+2rY86WU/cZ5QMHJVCt4CSWh+TFSzKBilH8xyZQP+SX5JUX
	 2JSaiqli14PawgtQILVsqZob3eYEC9TfEAeZmPka7V8GjJky/x9hWxSe3T/zOnkHsO
	 hregRr8YBwtd47+gp3OIAx2nhgMsYiGIjt3rx+G3a09n2m6VpdtJ1aTPSVaZ+46mYH
	 4ecVvrg1MwCgSGIu+Peq41yAvHtAGjxE8HPGzSx3VoWnB0eqa5St1ObLaRB1SkSFVS
	 HLGXnK0SCLztZlRpW1am81IbHpYpJm9L9iOASdZRGiwTOkinuKUfVbiVM0AYeuBGJg
	 cBxIVt8qGZe42qtgVmLt+w/a7t0FL78Gvu4XeH/AeOpMC7iVcq9
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 0E7E342AE5;
	Tue, 29 Dec 2026 19:33:14 +0000 (UTC)
Date: Tue, 29 Dec 2026 19:33:12 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Alexandre Zollinger Chohfi <Alexandre.Chohfi@microsoft.com>
Cc: Junio C Hamano <gitster@pobox.com>,
	Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>,
	"git@vger.kernel.org" <git@vger.kernel.org>,
	Johannes Schindelin <johannes.schindelin@gmx.de>,
	Johannes Sixt <j6t@kdbg.org>
Subject: Re: [PATCH v2] mingw: avoid lstat() after writing checkout files
Message-ID: <azQK-KcH0jv4HcME@fruit.crustytoothpaste.net>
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
 <EAYPR00MB338253950B5FF478DADC48E78021A@EAYPR00MB3382.namprd00.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="t/Uxe2gAprmjFJbS"
Content-Disposition: inline
In-Reply-To: <EAYPR00MB338253950B5FF478DADC48E78021A@EAYPR00MB3382.namprd00.prod.outlook.com>
User-Agent: Mutt/2.4.1 (2026-07-04)

--t/Uxe2gAprmjFJbS
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-29 at 19:12:06, Alexandre Zollinger Chohfi wrote:
> On 2026-12-29, brian m. carlson wrote:
> > That doesn't sound like it would be in compliance with
> > SubmittingPatches
>=20
> I can see why it reads that way. Copilot wrote most of the code, but I
> decide what to work on, and I understand these patches and can explain
> any part of them.
>=20
> I used Assisted-by because other commits in git.git already do. The
> section you quoted says it's not yet clear how the DCO applies to a
> significant amount of AI content, and that does describe these patches.
> Junio, are you OK with taking them on that basis? I'll hold new versions
> until I know.

The question is whether the commits are in compliance with the license,
which is what you're asserting with the DCO.  Note that this is
effectively a legal statement you are making, and our policy is that
it's not clear that you can definitively make that statement.

How can you clearly assert that your changes are not built on
incompatibly licensed code and how can you ensure that you've included
the copyright and license for any work it's based on (as required by the
GPL and copyright law) if you don't know the origin of the code used by
the LLM?  Given the extensive litigation that's ongoing around the world
over LLMs, it's not safe to assume that you can attach an arbitrary
license to their output.

As a distributor of Git, I don't want to be sued or arrested over
distributing code that violates the copyright or the license, even if
Microsoft is willing to take that risk.  I'm sure Microsoft wouldn't be
willing to take full legal responsibility for any negative consequences
of accepting LLM-generated code for the project in general, so I don't
think individuals should have to, either.

The kind of things where AI can be used without a problem tend to be
things where you could also make the change with a simple script in a
language like shell, Perl, Python, or Ruby, or where you're fixing
obvious typos, since those are cases which are so trivial as to
generally be considered not to meet the threshold for copyrightability.
Those are places where Assisted-by can be useful.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--t/Uxe2gAprmjFJbS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8Fgms0CvgJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZ712SpScqUGSPYFRky30L5M+oAtA3HCKLCbWWZ1kXlbi
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAFm9APwJw/QHugmO6gjzYz3CEa1Kb0KF
ohu9O45g5/DFP2VEaAEAilLN2L8ruj2VG2/VU15zEXPbkd/vncnIvZj4a2e61gA=
=E5nO
-----END PGP SIGNATURE-----

--t/Uxe2gAprmjFJbS--
