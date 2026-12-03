Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292650;
	b=eTA6Vr33ye6vjESn3Hu5ycheM9SNYS1f9DWqkm+yl87lnUYbGqzO4QHPiC+Nlf8tKo/L
	 SFO15Q1cCcm7osBOqENQBkhonGw0B3cDXZn6xJ5byadDy21vnHd2F3Qb+NMZe/v1Nfub/
	 gpQ/DrtfZe0ynkxyMmTtsUMnrgFqpHf0cPxN4R966RQyWLXxbyUkO31qlpQClAipo6UIF
	 J3MMIhcg3NF1ANVrmfMS8BqfznCeKzOcA4ilNOeFfxnEGv7L/KjEW8SpcFWBqRg+Z+MND
	 dTL+bMVQrBHSrgOoJ9Ocm0tgS6mBqf40K7YQWzby0265QnwBpJFEco9SqU+8XcGJObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292650;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=8GFOKe8UzsU62ISG8Yo8NV50anpj9tXJk3Gz8KC0peY=;
	b=qVmzfwizSx9uWQ4s9/XLC+YNJid7xppcYKnWvjJX01bPfflbxp6lF3MF2v7q4dn1KUJW
	 bsN0SF3BKh+Ptc9iM2hQV9ap+4HR40ahtgStsh22w7UWUZPPp+Rodz2X5HulcmDtBrDm1
	 O4/OUVpZO8YhqNRA2NE2sYjy7fumHF15o4W10fgdZrEgC1w7YadFrn8ZDM5bmUjuGKqu5
	 53ZxAVe2xzHmyUB2fUivf5ca4BLS1BMd5WLn8kUeULoiEDfabe0xEuo2PW9TlqUhJHXiN
	 3ikAOBeytOpBS0BmFO5qqzssVYYM8QY1eO8Un2A7w/z8/9GUSsZh7QQpOj92xg2TRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=akYYQeeH;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84892606A332
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 10:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84892606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=akYYQeeH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796292647; x=1796551847;
	bh=8GFOKe8UzsU62ISG8Yo8NV50anpj9tXJk3Gz8KC0peY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=akYYQeeHqGZXuqiTsrJ/IadZIcTH2P7OgziQCRqCXQOMkbEH7pNUi6CBLyyMkGK0J
	 +7zAPExdDwbK/lDEgFYLNdy4JuovxFeLLWWv+2zZp6egoz5EhqyKPuPf3XXFT8eqyA
	 1wuRcuiW8u3FkgPMGyDt0fSZ02JZxp7eK5wK3bkF5gZvzXLgzOFUYaX4axAFpQ6N1H
	 7cFBqbgU6wV1toAtYsJLLPUPetvE1oDzEDLgDVp7b+9Y4O3uTgqJMNUYh4XGZh23cL
	 zH3p9EVDBxCt5k/ovSjLfUYxwpIR1JqtIgiovJoHfwaK7PRIp+y2XkX0Q/hXNC1qHl
	 oDszYmhsdniRg==
Date: Thu, 03 Dec 2026 10:10:42 +0000
To: Patrick Steinhardt <ps@pks.im>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org, Daniel Zoghalchali <daniel@latchkey.dev>, "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: Re: [PATCH v2] pack-objects: handle missing objects when excluding promisor objects
Message-ID: <gxUKqIWRaKjakrzUnYi4xxRIVfU0BtL48tBKT0Yv0Gbs1SZ-AVlZvFvnb2RMx23lAJDL2DlYd0RFvJWV9rgB5BydfiSu333gz-3kYMOO76s=@protonmail.com>
In-Reply-To: <axETwZYmv6PpxWSV@pks.im>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im> <20261202-b4-pks-pack-objects-repack-links-with-missing-objects-v2-1-23ad4a9a783e@pks.im> <xmqqtskvz7rs.fsf@gitster.g> <axESVVMtGk-QgQOj@pks.im> <axETwZYmv6PpxWSV@pks.im>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: 76696bb86226784effa662fb40c9a48277636ee0
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------208692f92ad417e655fd3f7d5d79283ebfa9e0f345973a0a897e11a35293e6ea"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------208692f92ad417e655fd3f7d5d79283ebfa9e0f345973a0a897e11a35293e6ea
Content-Type: multipart/mixed;boundary=---------------------3adbb2cb2262cd8baf0a97dcbd4ddef0

-----------------------3adbb2cb2262cd8baf0a97dcbd4ddef0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hi Patrick,

I owe you a sincere apology. I used an LLM while working on this and compl=
etely failed to realize that it had reproduced your existing patch and tes=
ts verbatim.

That is entirely on me. I should never have submitted code without verifyi=
ng its origin or checking prior discussions on the list. I had no intentio=
n of taking credit for your work, and I understand why this looks unaccept=
able.

Please drop my patch series completely. I am sorry for the noise and for w=
asting your and Junio's time. I will make sure this never happens again.

Best,
Alessio
-----------------------3adbb2cb2262cd8baf0a97dcbd4ddef0--

--------208692f92ad417e655fd3f7d5d79283ebfa9e0f345973a0a897e11a35293e6ea
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsRQBQJEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmd3TzLS/5aj+H+PN3pkYpnTzu00maP+r/q0XnMt
cq7iixYhBFac0FsKMyEPbw2vTShTxUkNXp/XAACKnQD/af+l4tuDer09/pc1
LT3WGAwqkkuifIY5QjOFg+56w6sA/jyPCuIWhNHpGR9f0y4a6EH6G57rGFx6
FObkvkr5mj0J
=GdBG
-----END PGP SIGNATURE-----


--------208692f92ad417e655fd3f7d5d79283ebfa9e0f345973a0a897e11a35293e6ea--

