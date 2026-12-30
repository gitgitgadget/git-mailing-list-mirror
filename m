Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593700;
	b=leW+LnNjFIkq3viPqbb3pt74l4KOXfXdLHvjsWhfYYcp8FhAZnHRfWZOJINZTNJJcHsM
	 AnMXUwmogTGaFc5KaAk/Kxz8bgPjiIXJF2Hp6bfW/ofxQ7UHfeleR7Men5vkZmMXP8u4Q
	 iXJNt8C1nm4rkqXhzfk9A3lnSrrSljaAPzs4mKxoHMqDapEfaX9ayRbZIsCliSMLvIQub
	 f3mjICY21cO2iE6zZZU4SoeTDFEvRqbqawTXgz2bAgLRNYlW1g+VNxByz1Il45Z2Kl0eO
	 Z+Athzw6M5nskrCbjT73tPlN0jHiDtEnRxueSVvspdLZqUPxrz2tL9+FRo/+oXzv6ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593700;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NrvTzouIosB73CBaqobamz+DPhNUFXlGizHPzfZciZg=;
	b=aaeBPmer/NCNIeNpqesWGuzy4w2Ar+dqSv37qgl8FEV3Iqs/n6C/LP62IWGdxYL3+X/C
	 hIv7+vo9cBUycund/VMupRsMQD58zsNxJNx4dE9xshA/S4Bn0+6Gv13YR7Tc+Vh9rCtga
	 gnceszkHqXZE0lV2POiAg0xOuo/eKniCASE3iIq1AlJjjwTP4gJHufnhuBJfKmNObMF3X
	 nhLj3iRztDE5SAPhRYdSlsLp/WZoBQeA/FY7gwlu8ru+CMIKj4LGo65dApPCadFe0g4Ac
	 TUWMznon04jZ+LQrilQ6JAZb60mkUC/mYh2x0GYuY11V0Jp3ftxrDtLWi5s2OnkwByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5hGrmBe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780DC606A698
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 01:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5hGrmBe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D703C1F000D9
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 01:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593700;
	bh=NrvTzouIosB73CBaqobamz+DPhNUFXlGizHPzfZciZg=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=N5hGrmBeTOYqPMAev6grmZdXW69t195ZfJTu9VOMZpgcfnrySYh459qAZB2pu0tbl
	 qHJFZ51osKubQV9sUSneXh7b48uiQ9MBEP3mTbrElQF2l0RAL6ZTIWcuL9ypNEx7zz
	 dL6mT7xTuI86k90nHzvHfYy3DSEa16zvH7PnxYrGWdZL/2EyWgXz01Xgq7QmaA4cGt
	 GDA1s8bPk2G4MhltjpUugx2vBHbm0UtVeDwvqf75kI6Zq6JtI4bqaFJSz3gjSYvHBO
	 zwEGzjVIqiKCHsok0YZzPsFQAqFb54Y1c4q5GaONFMbpnl2AtiqwnUgsbLyysaq42g
	 4cdASG5GFIp2g==
Date: Wed, 30 Dec 2026 02:21:37 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: git@vger.kernel.org
Subject: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azRWXZFOhpATedKu@devuan>
References: <azJknePGPM0Bpn3s@devuan>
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
	protocol="application/pgp-signature"; boundary="orhwtpcooj4v5spk"
Content-Disposition: inline
In-Reply-To: <azJknePGPM0Bpn3s@devuan>


--orhwtpcooj4v5spk
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: git@vger.kernel.org
Subject: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
Message-ID: <azRWXZFOhpATedKu@devuan>
References: <azJknePGPM0Bpn3s@devuan>
MIME-Version: 1.0
In-Reply-To: <azJknePGPM0Bpn3s@devuan>

Hi!

What is meant to happen when we use an explicit --onto to specify
<newbase> different than <upstream>, and we specify an <upstream> that
is not an ancestor of <branch>?

I see it sometimes works as if it considered the merge base of
<upstream> and <branch> as the actual upstream (I'd call it the oldbase,
actually).  However, this doesn't seem to be consistent, and it
sometimes doesn't behave like that.

Is this combination supported?


Have a lovely night!
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--orhwtpcooj4v5spk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms0XKEACgkQ64mZXMKQ
wqmwvg/+MKwCo6IVzvgjGoWurKPiGGqu97kuRuoRzvZf2SIn6rNfps3vCuXD5wvW
6RYZP7ZhYbElg3PdTVtUWNvodpeKNIrjvr8Dj9jE/5smoRlLflEOuhukC5jbXwoz
ssHIbWedtXuxqWeDsDORYUCE4vS238a836tOGtg1GXsE8XWQSYX5ThTtSmNJSUx0
z+uo2YWw8D8yUzGcPxAvhodrAugFCKIC1cZJhk6VDyWXASKwHDcwKevaBWiWPh8R
NqTbt5cPspw/OI18OLKDRCXLLdqwAvH8fX35FbGXRDIGowqmlbbWMH1epUze5D3z
1dmGQlsSfFgqIcOCA0G/OI4YvH9Cxccf7zV4gfFwGb/caQIPbZ53UojNNidDj39W
ofvB5NU6Dhi4vuWoBlcw+KgfiinfFkc9q02VSgWVipRaFeZz0Jvi9dlbrzhiDOUP
Pt+cRPpC2KKySeu5Qx9GnpXcXgT3DubsT4Vt59Stqf1Sk0Yxc14i7Wl4BZpAHiqb
XcxvUKiWALMabj3m7Xltg0lmp+/NyLw9n42gWDQzURFsX/dEAAmx5de+hHFa5Ol5
b9M5DOFpdkGnqShjYEBBMLBUlV+JnkHnAgZKC0v8tjnktS1lZUqvGhtwAh3e3G1t
eQJ4hhg6vjwqszHHydpRo4n/DC3zUvXy/SOD8vwMdDK3Zqsjdyo=
=yONj
-----END PGP SIGNATURE-----

--orhwtpcooj4v5spk--
