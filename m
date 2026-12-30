Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671886;
	b=fTYZvuKT1AIi3YQGDecWdc6g+cpCNctEPQH+pYr6BRfUD9fSdQZNWL9oAE+kTq7j4eLl
	 q81xyk99KpaQ3N5tYjQ7zXkomz8nZpXeiFZwcaCt28pQlRp95hrTx6D//GDubfORkJRHR
	 1VuS/zhAJsYI8e8I0e0riAOz+VkCc0Pu6+YbC2G+DGiMFRVANXZr/qKbVXYgCH6+C1G2K
	 ET8NHys+dfGv29rK0PHf/j9rzRf98NNUFIA2+Bu2t8WTUI/ZwtgI7jGzZVD3AnscOn4H2
	 Ir1iA8ZIr3Mt5kNZuI5NK9uWwp73LE7lXLW6tInELkpIWNujhKWEWJR3rauu0PfcbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671886;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=lezLj7cZV7dorgsF6krvmAHfUhU1iDx+C6XllLua/Vg=;
	b=4IF8l24a8ZH0ZMHVc26TE7pA1XcuADoyEm7clZxukcP9K599RwiPoaz5KZes7Nbb8/rQ
	 4h/+liTi2X2+y9GfRP7TTbZn52MLMLyX2GMLMdZMU8WfpfA9hhg29UzP8Uj/Ilg5ksjGT
	 bp7WApav18b4BxqPsPi0vsY9stsF9SoSnwMn7uymGT3tk8+jVNtptZcTjVeFaOlLKvR7Z
	 k6GXrFxibvnEt0atkloFNWWE6ua3868vhCXGpviFMgFBRBsDuYorMPcKdA58gCUx7xUZ0
	 /Ba9jPToo2BGNZnI0Q0cJ0rGgih/mQqf/fhKoUSyY2j6/9XKYmddVL/1VG6cV/c2lfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=uELvgqJ7;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1418606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 23:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1418606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=uELvgqJ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798671884;
	bh=R/tJly39TIQELw8g1u+j1GqhHta+xfocnP83PQFORAo=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=uELvgqJ7MZtFpbN0rhUvn8KOtW83AIVU2OJGdVJdDVuaZ4NrPzN8YeGf3IAlIpnn2
	 9B0vSzqaYDOMn3Vxq5mKuA+nYLzHe1s8eah/AkMxHLXdu/XzPVR95PVXf6nURxSb1W
	 MCrDsycAs3YubFa0j2KdDqMJKPQXijWhPT3HvarvCQfOh9w+j1bVOFzIhyvWwp/T90
	 2oVHstf4wEkfhHftjIIjkYXh4/101wP748bbEQhTU9Ifpf5v8qFg1XdWmSQlzB1YFP
	 wCpjDDGeXQI3VTd+mlWZ3l5RdEZtyOardVOEs4MASJQxWh2KaA6QPwL2VViDUMQPJe
	 jtgfy+NhI/IjSuShKvrbRvy75tI6gCRTGNnJPtZmBoSxPWqpboPS8mI0TQau68hFGk
	 TyzN4BosQ4RqSVML8Yf5YVy+iFv4fI4AozXl0DOhL19/h9+ekkYR1R1zEtK4Gm6os1
	 9hQFk/8HFZSRVSX0hUCcUXQIZUxM7EH/gTBXnEJIfUyC0yV5qoZ
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:7018:2c95:988e:91ed])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 597714002F;
	Wed, 30 Dec 2026 23:04:44 +0000 (UTC)
Date: Wed, 30 Dec 2026 23:04:43 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Alejandro Colomar <alx+git@kernel.org>
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azWOCu8obrUC_QdZ@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Alejandro Colomar <alx+git@kernel.org>,
	"D. Ben Knoble" <ben.knoble@gmail.com>, git@vger.kernel.org
References: <azJknePGPM0Bpn3s@devuan>
 <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
 <azU8K8gMVbzkw8bi@devuan>
 <azWHG_KlapjjwRuE@fruit.crustytoothpaste.net>
 <azWJi0u0SP-6wVAz@devuan>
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
	protocol="application/pgp-signature"; boundary="F8Kfy/74kY6VFPYU"
Content-Disposition: inline
In-Reply-To: <azWJi0u0SP-6wVAz@devuan>
User-Agent: Mutt/2.4.1 (2026-07-04)

--F8Kfy/74kY6VFPYU
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-30 at 22:50:16, Alejandro Colomar wrote:
> Hi Brian,

Hey,

> > Date: 2026-12-30 22:35:07+0000
> > From: "brian m. carlson" <sandals@crustytoothpaste.net>
> > I want to know when the author wrote it, not when it got committed.
> > Since I don't use blame in anger, but more to discover information about
> > the commit message (or pull request, as appropriate) and possibly ask
> > the author questions about the change.  If I can't find more information
> > on my own, I'm interested in saying, "Hey, Pat, I saw that you wrote
> > this change on December 3.  What context do you have about it so I can
> > understand it better?"
>=20
> If you already know the change, why would you use git-blame(1)?
> You'd use git-show(1) on the change.
>=20
> git-blame(1) is for finding the change, as part of a linear search; and
> for conducting that linear search, you need the commit date.  If you're
> very lucky, the linear search will take exactly one step, or will
> involve exactly one line, and in those cases you don't care about the
> commit date.

When I know what piece of code is broken or is having undesired
behaviour, I want to use vim-fugitive to walk back through the history
of the code to find the version that introduced the problem.  Code gets
re-indented all the time and there are often conditions added or changed
(e.g., feature flags added or removed) such that I need to walk back
through history via multiple blames to find the version that introduced
the relevant behaviour.

Using git blame for this purpose is far more efficient for me than using
git log to walk through a large number of diffs that might have changed
totally irrelevant lines.

> > Sometimes the date is useful to me because the change was written before
> > I started on the project or at the company and the code is therefore
> > extremely ancient and hasn't been touched in a long time.  That in
> > itself provides me context in that if it hasn't been modified in 10
> > years, it's likely nobody is using the code and I can delete it if I
> > can't find other uses of it.  It's far more relevant to me to know when
> > the author wrote the code because they found it useful to write and
> > solve a problem rather than when it was committed.
>=20
> Again, I understand this, but that would justify having the author date
> available in git-show(1) and git-log(1), not in git-blame(1).  And in
> those, either of us can use --pretty=3Dfuller to show the one we're
> missing, so I'm not too worried about defaulting to either of them.

In this context, I would just blame the entire file and see when it was
last modified.  Again, this is something easy to do in my editor with
its git blame functionality.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--F8Kfy/74kY6VFPYU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8Fgms1jgoJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZzvGeCyr2kJKNkc7Zjos8m3+Hu9bJfknY7xdndCVu8B7
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAKuxAP90YSC+2THpWcTt1etHA5WurTli
0Im8YXY2XmQdwe6KAAEArqafX3FiclBcGSSao7wWIhJllQN5FCB9cxcN3l8N1Qo=
=hpcP
-----END PGP SIGNATURE-----

--F8Kfy/74kY6VFPYU--
