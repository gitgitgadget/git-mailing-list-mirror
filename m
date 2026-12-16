Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.70.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409061;
	b=FSzS7syQkQ2uNoyX5ywLTX9w1usKX7D0KmpgHKg8WIXqZEIoKFhPcKawv/4Ux4vERTN1
	 bRWrhpZRmzzqpfe1KYuk9M39yEjL5VKfPr4fJB61FFWOIrIJUfrsBlZdvHFrEh8XgRh3n
	 xbhz5V/h3BeF8DdeCs1wevgafqJAWELv5JcNLQhYTRURP4uRXMPVoFARzoBXj2j5o6BLP
	 zrUM4sfkE9z3IatYFW32scAgmVztJ/46gwNyDlQQpkdHXD+9YpvCWOWfo3DSPdrDbXOxq
	 95iUBlXNrLsbo1jptM0yf2zVBh2UrTEFBajxwNag1zk40KzKhw2wCTe18tRyKAsdtjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409061;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:X-Face:Face:
	 MIME-Version:Content-Type:X-Rspamd-Action:X-Spamd-Result:X-Spamd-Bar:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status;
	bh=TsIJzJDjF25q2TDjR30vjGPhV+U2SuKLuQGjK2IBItU=;
	b=OAGMh2Xw3e+1mYwJx1WFc5w5ZQ/jgfnPdBJsO4lyT1JWg1bsr7Vfin7KsQoTAq+kxSdD
	 qfRbUknDSgU3hN2CgeUi+TnImPZnGHYXtMlacRdeZ6mheGZQ5QHjrebJuVeJxNu6WOSTq
	 dctFAsP6ylutd89nXhlKU+yZ9QEBnBpZg2/uGBrr8iEOx8Mejhhd0WcmmD7nSjY7nY2fR
	 nwdoxQte24AUvPue7julmIFEpKBqdfENPKG0ghIoE4fh2xifIQ+SyeMBKyGzPg0Y3TICw
	 aqdvgRkc7G2uZfZyLP2Jb9Cip1KHqSmjvbZvrtO5xLcH3jUyva6xgHTqmpQK+UoiqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eworm.de;
	spf=pass smtp.mailfrom=eworm.de;
	dkim=pass header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=4ktxUyTn;
	arc=none smtp.remote-ip=46.4.70.188
Received: from mx.mylinuxtime.de (mx.mylinuxtime.de [46.4.70.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5723606A326
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5723606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=eworm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eworm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=4ktxUyTn
DKIM-Filter: OpenDKIM Filter v2.11.0-Beta2-372-gf9a1c0bf-dirty mx.mylinuxtime.de via mx A5E072E41D2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1797409058; bh=xW3UVQvcSI3Zxb8C579lDCjdpp17jCcWoq5tt7dhQDo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=4ktxUyTnlweD+ItywToherWXL8/oJo8vtM5cykSuUVxP3CoWIdhOe/0MZ3s4npc7b
	 f9MZ2R4N+EVbbpl6k3+i8z5ukdL+KPD/L7rJupcWOgx4mVITEVIK02G+i8aabD5ZKg
	 sDNWI3XJI5S0qsDaF1COliykZxa7KRWb/7Iqf4XQ=
Received: from leda.eworm.net (unknown [176.119.150.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id A5E072E41D2;
	Wed, 16 Dec 2026 09:17:38 +0100 (CET)
Authentication-Results: mx.mylinuxtime.de;
	auth=pass smtp.auth=mail@eworm.de smtp.mailfrom=list@eworm.de
Date: Wed, 16 Dec 2026 09:17:37 +0100
From: Christian Hesse <list@eworm.de>
To: Patrick Steinhardt <ps@pks.im>
Cc: Git Mailing List <git@vger.kernel.org>, Christian Hesse <mail@eworm.de>
Subject: Re: [PATCH 1/1] imap-send: update for openssl 4.x
Message-ID: <20261216091737.619bbacd@leda.eworm.net>
In-Reply-To: <ayIxVhJw0Emy2naH@pks.im>
References: <20261215154057.157561-1-list@eworm.de>
	<ayIxVhJw0Emy2naH@pks.im>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;|\QFlOg>\Bt!b#{;dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;ftj!Hxx\1@;LM)Pz)|B%1#sfF;s;,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/pOYGxI_5Q6r0Tq0m3OLTY1e";
 protocol="application/pgp-signature"; micalg=pgp-sha512
X-Rspamd-Action: no action
X-Spamd-Result: default: False [0.00 / 15.00];
	LOCAL_OUTBOUND(0.00)[]
X-Spamd-Bar: /
X-Rspamd-Server: mx
X-Rspamd-Queue-Id: A5E072E41D2
X-Stat-Signature: dyeyw9wogc34skimqr6kfp4tbjr6tqs3

--Sig_/pOYGxI_5Q6r0Tq0m3OLTY1e
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Patrick Steinhardt <ps@pks.im> on Wed, 2026/12/16 07:36:
> > diff --git a/imap-send.c b/imap-send.c
> > index 392c6516d1..e771b2260c 100644
> > --- a/imap-send.c
> > +++ b/imap-send.c
> > @@ -228,7 +228,7 @@ static int host_matches(const char *host, const
> > ASN1_STRING *asn1_str) const char *pattern =3D (const char
> > *)ASN1_STRING_get0_data(asn1_str);=20
> >  	/* embedded NUL characters may open a security hole */
> > -	if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
> > +	if (memchr(pattern, '\0', ASN1_STRING_get_length(asn1_str)))
> >  	    return 0;
> > =20
> >  	if (pattern[0] =3D=3D '*' && pattern[1] =3D=3D '.') {
> >  =20
>=20
> According to [3], the new function is only available starting with
> OpenSSL 4.1, so this patch would break compatibility with older
> versions.

Ups, I was sure the new function did exist for some time already... Turns o=
ut
it did not, and I did not double-check, my bad.

How about adding something like this as compatibility code?

/* Introduced in OpenSSL 4.1.0 */
#if OPENSSL_VERSION_NUMBER < 0x40100000
#define ASN1_STRING_get_length (size_t)ASN1_STRING_length
#endif

Where should it go?

> The other threads also replaced `SSLv23_method()` with `TLS_method()`
> and `SSL_set1_host()` with `SSL_set1_dnsname()`. Is there any specific
> reason why you chose just this one deprecated function? I'm fine with it
> so that we can finally land _something_, as we can still fix the
> remaining parts in subsequent patch series. But it made me wonder.

The one above was the only that popped up in warnings.

I agree that we should replace these calls as well, but looks like they are
not officially deprecated in header files.

Thanks and have a nice day!
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/pOYGxI_5Q6r0Tq0m3OLTY1e
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEyBAEBCgAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAmsiSSEACgkQiUUh18yA
9HZOQwf4tiDZEiawgpoY/bwWm1xJ1Cyj00ObxwHFuBikB2pPkp2ebf5c608M3mnA
UYXmB82+X8XFs7bG3l3nJVpKLPUF5F9Grc27VLaTn9eNPfihSnvWX/4AiN8BZRsB
sDGaB5XDTHXlx0nngk+gH9CU7pola70V9yDJbktqpws6Qq/CNEb0dupFBOfAjSYK
8ufMvChLSSNSCkjBCzL+mLJ6nQZriWOzCS3Hs0UmhYoP8vXpoOvj6ueac0WAUOfr
5G+bCUDWKuNVR2UYANgXJpq6WWbVmB6bO5vmXiWe7AaU1EKxMHVyp6G4QLdXU+Ys
+cisc0Q7H1AJ/mMNAC2FJZ551S7A
=V31c
-----END PGP SIGNATURE-----

--Sig_/pOYGxI_5Q6r0Tq0m3OLTY1e--
