Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028911;
	b=BBhs5LXkxCf0flOjZf6UhyMsZA9lY1T6vT1LIuBBBglOr8gdlUDWcvbO0bb0e2S/EQpv
	 F80ExhYSsgyv1xh45HWUClYcEcHJBREQqyDR2ixYvlsp3tD28FsBsjG/lbl9ie/9q8AFx
	 2aF8C1Qwx9d8bCZvX2+S2shMmL3SM8MwaA5jPlDtxTL9NVlpJMJuSXJr2h+Q6pyuWZpxc
	 wbgXexx1mMcDnlhUfKVlzDTultLYJCm77Mxh5PL32X3o34iKbDpxxVt2O0tXBy5MJ8tQ3
	 YgvAjkQtclswn4B3BqKfpwtA+vO9fem4EGbM06bb4qbL8YSyJG/HkMiPttK629Bq18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028911;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=orLCUIei1Jz1fdsrNXUHj2NB3xGHzuVZvvyD9ckFUls=;
	b=f8R30GRMiJznJkMI5lgZMyc7MZyIBLwlCMIxqUkzi6htx8UvmtxWIoy/Fda755yINGMd
	 Mpz01sVlYJ3kpTgGwQQ2T2KdIoevqXOccSNkNlMS5hYrHPUS8+RN7/tIm37LoeABZBrtj
	 QmjSad3f6p9tsdgnv/RnNa9QyTasAgQXwGwAturU19mJEJwyGk4lOyGClaoj36WH24RfG
	 CaU79BLnxrtoYmfxHeRqpj/2ZSwY9PLIMi84NHnTFBMlJJfQl7hz2wGW56MLsf61VM84r
	 v+xKcyTJAwfW5gpoemMvCIcO1ix4UegwO1X21ahQQDmIku89C4oLDttBzP5BHKVUfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b="hLVFB/js";
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C96606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 22:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=hLVFB/js
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1797028904;
	bh=K2EkmEeXkEQFWQVDS+a7lBU9vCJLBXpDEWJH7OmBPnw=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=hLVFB/jsq9rRwGIi6yxCo2hRHUDNT07QDhNoJTXJHrNI2CTeQTkEeV/4EzlL3OgFT
	 aRj5PLFKFEb/M945zRDQH0QSue+bPZlIVMItpLVe455px40ltRrkABqt9cXqRrXx0f
	 hE2l5AL7j7doRuMf7qFKCtaYcrpd6WDpYO3cQZJYF4yLgM9BoVVjrXXGsH9xmPI8GI
	 PeX7zA34VihDOrtnHhVGyUGQNrdRFpILFKxo6Rr9sE1YwoFhB4LLIIWtBa0iqVwzID
	 8TlrU7onW6QHbnj5GwbxzSAPE9H1Zpo1xcFnnTNB9AltPDC+1td0c3eTr5VQgjjlN2
	 aje/tRvEAAa/pIp4pobhxADVsuI+AvelxXWhOmaJPn+/BZFfa8biHapfTmBsJCl99g
	 wRtU5cMlLsBss49S4SN3IvXlqULoQHYspwCy59r6veoFUjpP7u125vSA1RIeBDkHnE
	 RLsc8GGQsDT2V+b+fr36JQTPvoQkkPEBQNIW2zpQ+q8t22tAABt
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:d5c3:5461:1d09:4d18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 254D3407C2;
	Fri, 11 Dec 2026 22:41:44 +0000 (UTC)
Date: Fri, 11 Dec 2026 22:41:42 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Jonatan Holmgren <jonatan@jontes.page>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [RFC] Downloading files/directories from remotes
Message-ID: <axx8Jniez7SqDXHT@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Jonatan Holmgren <jonatan@jontes.page>,
	"git@vger.kernel.org" <git@vger.kernel.org>
References: <f9a23991-c3e9-4310-8ae2-4457beca6c23@jontes.page>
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
	protocol="application/pgp-signature"; boundary="KAyXfK2dIncqEMEI"
Content-Disposition: inline
In-Reply-To: <f9a23991-c3e9-4310-8ae2-4457beca6c23@jontes.page>
User-Agent: Mutt/2.4.1 (2026-07-04)

--KAyXfK2dIncqEMEI
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-11 at 21:46:29, Jonatan Holmgren wrote:
> Hi again,
>=20
> I'd like to propose an easier way to download individual files or
> directories from a remote without creating a local repository. The UX cou=
ld
> look something like this:
> `git download git@remote.example:repo.git HEAD Documentation/` [1]
>=20
> The motivation is to support developers interested in obtaining a subset =
of
> a repository's contents rather than working with the repo itself. Examples
> include config file examples, docs, etc.
>=20
> Currently this can be achieved with:
> `git archive --remote=3D<someremote> HEAD <somepath> | tar -xf -`
>=20
> However this requires the remote to support git-upload-archive, which is =
not
> widely available.

I definitely agree that this is not widely supported.  But I don't
believe a new approach would be any more widely supported.  Forges which
don't support git-upload-archive are not likely to add this new feature.

I'll tell you why it is not supported, though: caching.  Using the
forge-specific interfaces over HTTPS allows caching of repeatedly
requested files and archives, requests for which tend to be extremely
voluminous.  HTTPS also allows things like conditional requests and 304
Not Modified responses.  304 responses are a substantial portion of all
responses and sending them saves both sides a bunch of bandwidth.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--KAyXfK2dIncqEMEI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8FgmscfCYJEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZyOM7ZoVoIcZ5mq/Oc7kDq+ySjMSTzy1L9fSWanNEU8v
FiEECCzmip28ZfuD0cORfAxJYoiHooEAAAcpAP9jyKmyU6f/GZHS7pPTtc5H3grj
ccw2a15cggicXH4bnwD6AkSX3XBJpePB7uETg3UaOLxbSJ3FOvlWox/taOAqswE=
=hBAq
-----END PGP SIGNATURE-----

--KAyXfK2dIncqEMEI--
