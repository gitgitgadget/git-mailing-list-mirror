Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581972;
	b=FfXvTM/4W4+lXxlRjLDDUPslsPEIxc2IVOTek/iOiqbYxBE49bN0zn6JxRsdr6W02dyS
	 97qZ7wr3vdj99iUukVpIS7QP8aCcztYlNN6GUGGFHbciGBjvOvWX+tEC03b6Q7kWn4/sP
	 hGH27cQOJ8c3fjLs9Hav2fnyoZWjoa8vhii4YWPNMkG7vW+oFSu4KE/X856hFjPAUuzmT
	 em3jitLb04+JBFlpwJHXVV15ag+HIvRIZFW1gwtVSSv8ICPZg3j91rGWak9Poi6/HgtJN
	 JrJHsOU5hM1stbUfuIPXk0PPtjK/CCC+yEFl3kk81xwQgjoHLCVyVS3+N1AOyTjHmkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581972;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=nVO91ILsnlZeK/oRiXEoeX0gd9Rw41ZFJS+y8ubRCHY=;
	b=w13zGA4nrDfcQitpIAqlCjXa1vIuHCTh8sDTbH4O+tDw2D9CigEkaY2+bCiqG9kfdVKb
	 X5dXOp/vRC72qRQC//a5oo3IrnyOSq1nPNrsaJavFxSg8Jmya1WtuAqevVfcXivxdSP8k
	 D2rB5LIxqrZtLG7o5d/xp3HBUEvPb5cN5dht5KPQ6Ym/EegCvvO954vNTwAkw4+x5vNYf
	 cCRIZ4yf0v5XoHhAl1UxcswFsjjVBI98imGZr6GbuLEAJ70px6sQENTkqzMAKJBAyi0PK
	 NFtccQGVEF0k3BFkH1W8Ijt6uFv+3GATMSE2ieOZvSlVw9fM6i1WibHiUFUA8cvDN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=UCIfmMvR;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00415606A331
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00415606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=UCIfmMvR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1797581965; bh=5ukmJOIdPuilRXsFWGm8XUWhX1FlmQOIJfliW/Q7Ock=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To:From;
	b=UCIfmMvRTSNstREe6ncjaySPBO+7tgOJX4ZJMymDH/F+X4IYft4CsiOh1tZBrOzN7
	 Hac4LSqMODk3DT2OMlZ0tUxFtlRs6ChIEi3fApmQ/vc2D1s0OPIEHxiYRoYdYUxorR
	 A1j5mr0VYB+AhLrZqGcXimIc2gNGAu+pyoT+8JtY=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 7251B644FB;
	Fri, 18 Dec 2026 08:19:25 +0000 (UTC)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 03:19:05 -0500
Message-Id: <DNNPM9KENUWV.377YZK2R1KW0H@lfurio.us>
Cc: <git@vger.kernel.org>, "Junio C Hamano" <gitster@pobox.com>, "Attilio
 Alessio" <aattilio@ik.me>, "Attilio Alessio"
 <attilio.alessio@protonmail.com>
To: "Ben Knoble" <ben.knoble@gmail.com>, "Alessio Attilio via GitGitGadget"
 <gitgitgadget@gmail.com>
From: "Matt Hunter" <m@lfurio.us>
Subject: Re: [PATCH] config: allow inline conditional values
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com>
 <9919BDA3-9A71-4366-A1B3-A06BDDB03772@gmail.com>
In-Reply-To: <9919BDA3-9A71-4366-A1B3-A06BDDB03772@gmail.com>

On Thu Dec 17, 2026 at 8:46 PM EST, Ben Knoble wrote:
>> Le 17 d=C3=A9c. 2026 =C3=A0 13:46, Alessio Attilio via GitGitGadget <git=
gitgadget@gmail.com> a =C3=A9crit :
>>=20
>>    [includeIf "gitdir:~/work/**"]
>>        config =3D user.name=3DJane Doe
>>        config =3D user.email=3Djane@work.example
>>        config =3D sendemail.from=3Djane@work.example
>
> =E2=80=A6although here I=E2=80=99d be tempted to get rid of =C2=AB config=
 =C2=BB altogether=20
> and just allow =C2=AB key =3D value =C2=BB.
>
> I guess that might have to be =C2=AB inlineIncludeIf =C2=BB or something =
though,
> if it would otherwise be ambiguous with the existing mechanism?

I suppose what this really is is just an 'if' block, since the express
purpose is not to include any other file at all.  If named this way, it
would be a lot more natural to list the configs directly like you
suggest.

    [if "gitdir:~/work/**"]
        user.name =3D Jane Doe
        user.email =3D jane@work.example
        sendemail.from =3D jane@work.example

though one might imagine an alternate timeline where conditionally includin=
g
another file stacks with this syntax, instead of the way it works now:

        include.path =3D ~/.gitconfig.other


But I find myself agreeing with Junio [1], and am not sure that the
complexity invited by this is worth the payoff.  Especially if the
motivation is no more than simplifying the use of multiple identities
and keeping a self-contained .gitconfig

(Any other specific motivations are not obvious to me from the patch)

[1] <xmqqv74rqdvr.fsf@gitster.g>
