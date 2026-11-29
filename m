Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977137;
	b=HWQJT5F9lJkiDD1LRZRZOdLefdWpVTFsklp1KDfUMp96DUc2E+oFhFmADt2hsK9VnQA8
	 oJRZvwIKFhVh/HJL9cRi/6ZrW39kjIdAcqZulW4E99UlikbL23LCXa0Zype4MGc76OXzP
	 Np6hEDWBO4aXxr3ZdsOnTm3GvqVVSEh6SK6oeHxspH9iIYxBf9FWxLTvauoVfVdxyx/AQ
	 eo7rIk+05R+XxBYislv5hWPLBx+ULB4if6KQTvKlkr2sQlRD49qYeqb+/u9V+G4iwutF/
	 KJTS3vE0gfIGzHfaZ+Psh6N/DCyCM8evkkdy3hRu0xPHb9n999BaaiXsMwCPiKnTeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977137;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=64DNFY844KryjXUGZddUdlOeIglZTEp8Wx0qqgs4GiA=;
	b=2l2u+UVNDc1VhxwLxU/MO7ME/UfA2mMUJpnyT7aEPsLBHYSnmM+OK5GuQgnxYXd3OQ6F
	 DTDiA+dFku98sDetf6bgPWIkspmYzo52tDBdFnvBjAnvaY7cKSnkllEcbeajRjJnviY4X
	 FloHGPGng30J9kqK7HFocDp45V9aCdFLvtxwoTitmofDdtYUSGdrrl+KhMZ4JC3y1U92C
	 QOfMB4JpJ7BMpN1ftoDt53aT64Y4PwOMY3hkYXUApAuGZjeFu618B4BgSgFj1l0WZJaHW
	 u3PSZvCH7rDi9kdhlPuvyPloPwJ7uRydJt9j4J+W653IR57UMKwQIxU+6FHlPAK+9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KaRU9PI3;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9E5606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 18:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9E5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KaRU9PI3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1795977133; x=1796236333;
	bh=64DNFY844KryjXUGZddUdlOeIglZTEp8Wx0qqgs4GiA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KaRU9PI3yumt2qXuZ7Qlbffj6epadhmXqDjx2jP61I7cT+e3XE3jzWDjv2mrLfy3/
	 ZWIEV/sCYcoXXyoPOhQwACSls9jbHIN/iJz7Gl8rT7xRkrpon1YWnBnzA8sBko2EGN
	 bNNJnRxljHt9xCmkBsQde+JQH7sbF1bZTklluGDNpoIBcoXFsDLWmojDZOuqQWBBtt
	 cLqmpQKCV78HuOi6jXOEWwIDOmbALAfYSky4+FznAYaKz1cAmhplRY6Y+oKEO1zey0
	 TzHuSgP9vugJ/WKzX/gHtfh5BO1MBmuOs5yrMuzYH2oBDTUqxOLRmOXamFOK3laVGI
	 hxAgWFZifdW7w==
Date: Sun, 29 Nov 2026 18:32:11 +0000
To: Todd Zullinger <tmz@pobox.com>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Subject: Re: [PATCH] ci: use sudo when replacing dirname
Message-ID: <3M4_PTHt_xz18nUj6fYeFumshiA5K5YfRHTnbjkY_gMdGF0ggbJr95P-KrgYVUsw1GPUw10FfXRYeEqI0qRCZ7NknpBF-9c2iVD0UI7iedY=@protonmail.com>
In-Reply-To: <20261129175910.bCTHswdq@teonanacatl.net>
References: <pull.2335.git.1795974509492.gitgitgadget@gmail.com> <20261129175910.bCTHswdq@teonanacatl.net>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: 8741a0d8b504cb3640196d83bc40dacb2701b753
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------6e0d684b203ec682492e5f8d523d2d3ff3f1b3d6a08ef65a556b758b6e920acc"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------6e0d684b203ec682492e5f8d523d2d3ff3f1b3d6a08ef65a556b758b6e920acc
Content-Type: multipart/mixed;boundary=---------------------7b2685431ca68418cd1743299cbd9694

-----------------------7b2685431ca68418cd1743299cbd9694
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8


> Wasn't this already done at the beginning of the month in
> c9d34aed3f (install-dependencies: work around a permission
> problem, 2026-11-01)?
> =


> --
> Todd
> =



Oops, my branch was behind master and I missed that commit; sorry for the =
noise!

Alessio
-----------------------7b2685431ca68418cd1743299cbd9694--

--------6e0d684b203ec682492e5f8d523d2d3ff3f1b3d6a08ef65a556b758b6e920acc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsMb5wJEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmf1vkpK/8UUJrGsy1WhqfnDijUEdYfPGqvOAZF8
FW9vKBYhBFac0FsKMyEPbw2vTShTxUkNXp/XAABfhQEA7Sm5dq11expEKLfg
SnrhpzmWTBG8hkaSDDxs4DKdSSoA+wU0MpQk7Fnv/GycxAlD5JBVC6r4wLW+
xk4qV9fzMm0O
=gRxD
-----END PGP SIGNATURE-----


--------6e0d684b203ec682492e5f8d523d2d3ff3f1b3d6a08ef65a556b758b6e920acc--

