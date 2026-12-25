Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233023;
	b=Q6ZqmW4JpCj1cQlLKOAhjpQv9DNd3FxeDtBBhcYEax5Tq2egwVuVnYUmISF5+X7EDItF
	 ESLv+3FZ8Q04g+RnkEzZVe+OoHvOqYVX+vYauEGx7uFXYg+dCYTPh/abkAZbdjnZ9Yhtn
	 DoYyJZT9MCcBb8A2t8g4k9aaSF/WyTf7i/2nwzI54N8e0sRSc+GQCo+GEoTGy3ESS62eY
	 3j2kkLM4HiX679Mu2SJ2/ClU7D/PP6yg0ycTcHTB/e6Nmu01BgwWB2RvZYHpXAlZTOJGX
	 FyS13CChVqSynasVP5T3ZBq5LsoKOO0B4NHeSJSeeqaHsyN7ZNeCCPRm9qVvCCulw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233023;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=6NaOa68Y066sr83Izbq1BGxR/4eegl96dxEjBksvjM0=;
	b=MiktyMvKGP2tklMwg5/QLIee6oxP5C0kVwquQEG7LzaOszumytZjmlOWcrXoa8VK80Uh
	 ClgRoik98DPQdU0Ly+GagSMEQQgELvQ1aa8aZmvmcPhva/3CixkIQ/Vav423gne1ihNUf
	 eqc0+yVYY4akvN1SHk7/P8XYmn3GG7a5SHaID7wlYqR7TE1sxImXJ6lMgcrSnqFncvkwY
	 4bt9pqBlobc+iLKk8t80X0n673ft6TpUXZ/lAaA5C0kRCKl6U2xuMXW8E76AfXKHK/Ek9
	 Diq2HueESv9Ph8uz//dD6RdBMw2srNFFQdQzP4rI3yo9UNDqWBKmG2fGAKVU6N6nsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bKLCHZ9v;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78759606A31F
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78759606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bKLCHZ9v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798233020; x=1798492220;
	bh=6NaOa68Y066sr83Izbq1BGxR/4eegl96dxEjBksvjM0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bKLCHZ9vaNnMyoAh5PQ0jF6uoOm81LtYx3996e6VW0vcRbuauKeF7XgpWPfWPYTGy
	 PSKxR6ddpjvorNmRj5KzR3kn92O32MK0WLVORIbHprzElm5R22JZtc7CgFOhNKBxJl
	 SdrmlJoXyqf3bqMuahRS5sNT6rFGAnDGuWzVYfTMH92SkvYkcYsPvPGEhr290ZOJgz
	 /0u2NNmW27ZhRa4R/CG/JghKVYg/6X1ax0QruMeMQ+mQAfB7aq2/ADxmajOt6F9BKO
	 tJBc6JMUXdKv7QHYeQsHnYZ4PPu9hT+Jn0BotrczC4e+MQeBujPIdaTryQMqrIxPr9
	 6/FIUZ0GUbV8w==
Date: Fri, 25 Dec 2026 21:10:17 +0000
To: Junio C Hamano <gitster@pobox.com>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, "D. Ben Knoble" <ben.knoble@gmail.com>
Subject: Re: [PATCH v6 0/4] status: report when submodule URLs are out of sync
Message-ID: <98q3BRjEJjUXuU6IAYa9IxWZF8hcBsOaQkhgzvLaGAaX3FELuK_nWOSF59NJ4EjK2ox6kAujcMMTt5POumUQiatH60AEbnNNmDagVrmr8gk=@protonmail.com>
In-Reply-To: <xmqqecbbdo5w.fsf@gitster.g>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com> <pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com> <xmqqecbbdo5w.fsf@gitster.g>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: c410cd9c78a1e82e5d59d19a881d9291f2acaa27
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------a99ee4c054e5f2a8ba0c61e84269e0d1fee902cccef9fa1416a4a71354d45cc1"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------a99ee4c054e5f2a8ba0c61e84269e0d1fee902cccef9fa1416a4a71354d45cc1
Content-Type: multipart/mixed;boundary=---------------------8d5ff6eceaba3c29e7c93b99a227d5ed

-----------------------8d5ff6eceaba3c29e7c93b99a227d5ed
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hi,

I've just finished reading all the emails. I think I agree with all the
points and have no objections, so I'll send a new reroll shortly to
address the remaining nits pointed out.

Thanks,
Alessio
-----------------------8d5ff6eceaba3c29e7c93b99a227d5ed--

--------a99ee4c054e5f2a8ba0c61e84269e0d1fee902cccef9fa1416a4a71354d45cc1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0Fgmsu26oJEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmcubmw9qQl3KWiXjHUDfRu81Gy4iCZY3skqdt4H
7e/IahYhBFac0FsKMyEPbw2vTShTxUkNXp/XAABUXAD+KE940ev4sPx8dwg1
FjJ/RxX/Od3Ys8tnGuObwL2N3YcBALD4GZFvbQ03jPBxUQy7tEqXJFlO2l0l
lZOqaQzn124P
=rXtf
-----END PGP SIGNATURE-----


--------a99ee4c054e5f2a8ba0c61e84269e0d1fee902cccef9fa1416a4a71354d45cc1--

