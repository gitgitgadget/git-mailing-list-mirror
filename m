Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496098;
	b=CYTxC7MlLzu9IkwtbwT/i5fVcELO1qwpJL3fMFkOEgnCFdlgSgSNjaHFZwKRLkF8QSBN
	 FF2hdGc3zSD1dmuO1fhof/MlGB680iRpfsHDg6NXIqSKqfljGKmhrLb9mOYeEde/VHGJ3
	 cZXhHpQZjz1iPaQpgUudjtLp0hbRT+Mbi+egbp7dEoy5/dLBrONKMJ+PgbNxkwTGW6aBM
	 zDUjdA72r2nxOpgSOpii0J6mHnB0grz0W9KO7Zmk/tIYE9mod6JytnoMQc8YHwXE9TKI7
	 FOuiHfZ/z1w3m/oHX3OEW7DZlwntnUx2hUDWyLqabN6VnBHI8IQZVZqzSl9uz3Pn4RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496098;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=6g0TvOaiCfRiSp4rOzbhE0rR0ZlLn1jltSsZNhbMOP8=;
	b=bb7WYdXqC+lVTpLdANqDgY4qGrWVotzUtJo7ebpkzRwncETczMNU6gJgDEpJZ608nUwy
	 +rEpeMHjgTxKtLZcHdgJAbni57GyGffqQ+2bgxqIv3SgvynNZrgGgzLq/LBhy9IFyTLeF
	 hiFQOfCiptTQU2QDU/eeHXILnihEYoOj4BuqXWCc/36QEpi4j3bymPfwMPiVZjdr9UJrw
	 1XOe+PHXUF0k2yCxbRx3LhiHEcgAni0ZQpyccy9g4A04Fe0mnv7fYLeiXQajoRgfNju10
	 jdqYIlT25BT3K9ASXK/VpaQf5AL7MW9iP55UWkOrDsvzLm3/GqwwNw248j5DNLJ6g5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=AZeTCKp5;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056F7606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 22:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=AZeTCKp5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798496091;
	bh=Mazeqmvnnj57fDGj/5MG0baSpjUcrZdXIl00MmYj1v0=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=AZeTCKp57IaTDdC2bV1pX87WBSPK3k8QmGDg9cOozmkiCwf8HaKjbhN8n3Cdd9hKY
	 zBua/AQ6ss3kFY2lEiT5rdRMS2f/Aemw0tot+lTsyZA1/kKkiZUJTZPDuQ4gAZ07oZ
	 d+i7fEm1bBMVcIO1+tScUmEgC29ckcnvT7hVbT5OhZFoQ0N7WGYhLqmn/z42Ve6ptR
	 bKgSq1LgT138wYpFWbB/3E+PiJ6TgWwFvo2WvsCHVQXvceB0ZZXToQSz3uhoTfxich
	 i+zNxmnoJwveFPqeIjCeKTs6ax2Byk/bm5kccBmR8JXJUKOd675dcP4h/OWkdC9AY0
	 ybqQICzCBS8iWY4U5CAgag0XVhun1/rvxeGjwFE8s/qPcJJQ2FTKF4To+osbDQrjOu
	 9rw+WTYByy2J867zp4rBmVd5F4wCafJ+4gUvgiQz4lPI+zzUDkYS5xxOSOmA0nXXZa
	 gd4q4sPTN/6BEMg7C/7uA8A8xbN4GbFtpWa2c8IEmgl2aAC6OXW
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:d579:a846:9cd4:13aa])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 4783442ADD;
	Mon, 28 Dec 2026 22:14:51 +0000 (UTC)
Date: Mon, 28 Dec 2026 22:14:50 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>, Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [PATCH v2 0/7] Git 3.0: restrict hex object IDs to lowercase only
Message-ID: <azLfWVw4V-hyfMIa@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
References: <20260729233215.398654-1-sandals@crustytoothpaste.net>
 <20260907195941.1024289-1-sandals@crustytoothpaste.net>
 <xmqq7bivmwct.fsf@gitster.g>
 <xmqq5wwnwqj8.fsf@gitster.g>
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
	protocol="application/pgp-signature"; boundary="ZP/4VJ/1NSrooxIu"
Content-Disposition: inline
In-Reply-To: <xmqq5wwnwqj8.fsf@gitster.g>
User-Agent: Mutt/2.4.1 (2026-07-04)

--ZP/4VJ/1NSrooxIu
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-20 at 22:11:55, Junio C Hamano wrote:
> Junio C Hamano <gitster@pobox.com> writes:
>=20
> > "brian m. carlson" <sandals@crustytoothpaste.net> writes:
> >
> >> As far as I can tell, Git has always emitted hex object IDs in
> >> lowercase, but our object ID parser accepts both uppercase and
> >> lowercase.  This leads to much software relying on hex object IDs being
> >> broken because it doesn't handle uppercase object IDs and this can even
> >> lead to security problems when people assume that an object ID has a
> >> unique hex form.
> >
> > As far as I can recall, this had quite a lot of discussion during v1
> > (or was it RFC?) but nobody seems to have been reacted to this
> > round.  Can anybody give it an eyeball (or two) and tell us that the
> > iteration now is in line with what was discussed during the review
> > of the previous round, so that we can mark it for 'next'?
>=20
> So I did re-read these patches and found some nits.  Except for [PATCH
> 4/7] that forgets to turn a few _MIXED to _OID, they are all minor.
> Even though the same person reading the same thing twice does not add
> much review coverage, after 6 weeks the memory from my previous review
> has mostly expired, so it would be better than nothing.

I'll reroll with some changes.  My apologies for the delay, but my folks
were in town for the holidays and I prioritized spending time with them
over getting back to this series.

> Not that the implementation and its explanation were the harder part,
> but the decision to take the flak for potential breakage of existing
> projects that have been using some hand-crafted tools that record
> textual object names in uppercase hex was.  So I'll make an executive
> decree and declare that this new and retroactive restriction is what we
> want to do and any such project needs to rewrite their history, once
> this gets into a mergeable shape.

Certainly there could be some such objects, but it's very likely they're
broken with other implementations already.  I think it's extremely
unlikely that people are using them in objects because they almost
certainly don't interoperate with at least some other implementations.

> Now that I mention it, do we even have such a tool?  'fast-export' piped
> to 'fast-import' may not cut it, as the referring object changes its
> object name once the uppercase hex in the textual reference in it (e.g.,
> "object" in an annotated tag that refers to another object, or "tree" in
> a commit that refers to its tree) is normalized to lowercase hex, and
> the code may not be anticipating such a change.

fast-export and fast-import should have marks that can handle this case.
We know that except for submodules fast-export and fast-import can
handle the entire case of rewriting between hash algorithms by default,
so there should be little reason to be concerned that it can't handle
the rewrite of other object IDs.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--ZP/4VJ/1NSrooxIu
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8Fgmsy31oJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZ9K1jMVNZkBHzUvKdX92QotHS/ZSJmxyI2LQty/NWkaG
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAHp5AQDjL8CmOZGMYKhSV66K8NjAuc04
jj0cmk9fln/GqJUcgwEAzBv+oxV1z+ZNV9qQzptvHpQmgANFiX32JpDuOjjlPAQ=
=NmX3
-----END PGP SIGNATURE-----

--ZP/4VJ/1NSrooxIu--
