Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472057;
	b=5EzklhOLvQAIHVhBrUdL/+NPDbu8NZisXFXiQ8Fw1YjPtk9ACtqYAz0sG8pOiKNRD9d6
	 DQWi8to2wI8UQz450PTXbaTlort4GZtPUqXYdt9825QbrPIb33ddWxloChKRxkvn5pmX4
	 IhizXD1U6is6r2R63fBTUrAFHcWOcI1sxOs91eJbCfXyZofenV+pmCfc5LB3NCwK1L7Uo
	 t+g9t8si8sdXZxNC9wczXjG7GBqrtFx1U1lRFyJx+V4OrnxTHNRLwv31Q+lbPVQPozp5L
	 C6dH/D30TFScnSbG5/BbPvf5VsjDAu3j3E/nSM/bNUbM8SnVIsUlKCVcKL383c/XN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=myVf2ErqomX3LVmHKIbEeBxDggBT1EPbIplv1aPL1lw=;
	b=k/AC4PyPUWoQ7OtJ/2UPBn4c1vQ6eLtmVGvF3QHhX8UHZAFjuDTdosHQwbd3y4WaJ9yh
	 QjWZe61dCo4CHDJdBhKCh2d6Rz3V0ymNbMW7IUeNi/Dye16Y5Y6LwKthhuptZnoGqP6DH
	 Nkg/uqGiF0WguZzW46vnDTCYDjZvveVVrEGNfYPS1w796DIdSsjpekMWurWUg4i59894b
	 Uefu0Jcix6ohn6LAeXMaU6mxmrb8U+XhbLWfdmJfo6WzurZ06G0bUD8DZrNWeJAFjO2KC
	 s0GerFvxavsqNe/5tLi2uDHE7altI3mxnN6xqgdXFlx5oRwOGSKAXZK5bAtPzQg1PyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8X1FAzc;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A32606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 01:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8X1FAzc
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67dabd38cdfso170277d50.2
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 17:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472056; x=1798076856; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=myVf2ErqomX3LVmHKIbEeBxDggBT1EPbIplv1aPL1lw=;
        b=a8X1FAzcv+aCe4F4GBFLx27FbSBMLqcH4bUwb65uZH9LXHv2ZU/8n2dYXK4sQOmbda
         rpAgEm9Wbi8xbOzFTnru8PSzu0HCdoAHVGgqCcUx0CZiM8/wY0ME93FQfsGpzcyBCX9C
         5w71/pG4PaatxJPgMTH/8hBv9Bs+t4w0TmcyxYtj15PoBBogCQrCfITfN3A7JaseNGnP
         UAuxMxvEZENYfz90bmTeotnyCvwue3h++1beKF1XHYREMDeQgRx+NWN700dLuSb9qUh8
         JfYPMJ7I/O3tsF5arg/wyaQic61cSoELW5FhcWSZ1+dwlq1IRZlwuf4ydyymBVmvsaa/
         mLsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472056; x=1798076856;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myVf2ErqomX3LVmHKIbEeBxDggBT1EPbIplv1aPL1lw=;
        b=Zampg7WpGudib1dE6GA1e+rKAUn7qdLtWrGXbxt+p3mMHvYSWex0ge81KbZMOgdQJl
         pQ0DHlhkV8G4/TzuLkmtzjBKxXc7d4xJBIDbKA7aHlawgYU3+/y75eBrGbYHDAUAMLqd
         Sbvu3nZL7tU82wJ9g7tD3XPSYB1NOU7Sncqcj2cL7VUXkBNcIhBN3qE3b+I9gGi8iHE5
         hUIjrLhU6oHpbUUDw2WKCIC40rKPERv8hnq04qhnZhmIi8DHDx9Pdlk2lh05aMYPJbWU
         Tpg01gbTmBFmr1BNX1wajuTG4TQoQBwwy+9QFe5SbQD3PJINWKzMcvJuFKe9eLaazO0g
         hT1g==
X-Forwarded-Encrypted: i=1; AL+hErELvMaWa62EkhZ/Yh6xMx7KFrn+KA8/BuxBUFE8PyhmbsrNWUUugZeoAHJH8Pze5mZs7gY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGVRq04TzLXhyz26FBTV9ymSJsAoAQpiFG9q74RoDwmMts0ms8
	sgqVUTxNLQ48Jnrj6bo1dY7m2OGZRg8Y4p7bfE5FiYueRRIgdLhsqjayoZXB9w==
X-Gm-Gg: AZFdTZed677YmZc76Y62xu0mZOcNibk6QgJ/jegH1T/g+qob03xwr6c/UuKKphA4/K6
	pO5yeezdsRSOpF/nkE3v6aE7mmxT17QtiQ+wwU08jVhoIIRBlxP8qDt3sa/67x0P94jDNbooUm5
	AhpDDcaWbnVC/19hbMn3zgacx9si5xnCkAf1jKxdeoT8dVCO8UsAY+WeLH/CmHyRR5i+nOkb0z7
	5rR8OswltKraYU7XHn2japAVd9pZnHCnzRnltuMjWG12If2/kj+yC9nJm2ziapNOOfQD+4MIPP3
	tv3i/SlLWAXGCpClen17fJqx1WOyJ8emV26La7X2bu81xE02Tsi60xKamOcfr+/VdlSCM8oX0Sq
	jt9THy6i8sP7HvC4vGF0TtdPe7ks/HpYDf0ffRq0FVy6w3k4JNJ7MN4ud+k7ko4rtzHHSTLkD3s
	9eD+YF+Fn9iPQgRGoCiGh+2wdXdBmoyXU5Pqq5XGXMAMj6ftJNqOV2IRA9BqSi1XPvZXAd6rCvF
	WOHT+J5vmthCt3rEz2t9NUxQkUXbY0ro0P4fcJgelkyxkPcn75AEut3ElyA2x9S6anY4xGEI8Hx
	rgHZc4+bEmU2PVcMjpPB8Ql5UOUd6adEgwi/yJwbRQH4N3rPSBJCH7KVnGzYhD8ejMoiAa70Vqj
	vTKk+x/Fos6txEZWO9aN6cHwUN1Uat2VdCvzFs8eZH7I2P9PJ7z/4ZPndLIk0uBc7DhFjPiHCe/
	5kijbemO5yrwqW0rjoU74OiryoUjaNinEAMoS5ThBNNhoU
X-Received: by 2002:a05:690e:400c:b0:67d:e6f2:bcec with SMTP id 956f58d0204a3-680bd5ec707mr130321d50.103.1797472056137;
        Wed, 16 Dec 2026 17:47:36 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:6489:4275:e41d:89c2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361c96sm2654510d50.7.2026.12.16.17.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:47:35 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Ben Knoble <ben.knoble@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] ident: add persistent identity mapping from remote URLs
Date: Wed, 16 Dec 2026 20:47:24 -0500
Message-Id: <303A4301-81CE-4B74-AEF1-2364541F66D3@gmail.com>
References: <xmqqh5gcwunm.fsf@gitster.g>
Cc: Attilio Alessio <aattilio@ik.me>, git@vger.kernel.org
In-Reply-To: <xmqqh5gcwunm.fsf@gitster.g>
To: Junio C Hamano <gitster@pobox.com>
X-Mailer: iPhone Mail (23H131)


> Le 16 d=C3=A9c. 2026 =C3=A0 20:41, Junio C Hamano <gitster@pobox.com> a =C3=
=A9crit :
>=20
> =EF=BB=BFAlessio Attilio <aattilio@ik.me> writes:
>=20
>> +[identity "git@github.com:uniparthenope/*"]
>> +    name =3D Alessio Attilio
>> +    email =3D alessio.attilio001@studenti.uniparthenope.it
>> +[identity "git@github.com:kairosci/*"]
>> +    email =3D aattilio@ik.me
>=20
> Not interested at all in the current form.  The fact that it came with
> an unintelligible wall of text that gives incoherent rambling and a
> strong smell of slop did not help, either.
>=20
> If it were presented with a lot more compact line of thought that can
> actually be followed, perhaps like:
>=20
>    Users may want many configurable values, including the user identity
>    to be recorded in commits created in the repository, to be set
>    differently depending on the project they work on.
>=20
>    The configuration mechanism allows conditional inclusion of
>    configuration files based on local repository location,
>    $another_thing, $yet_another_thing, etc., by giving conditions to
>    the "includeIf" mechanism, but it is not easy to express "a
>    repository that interacts with these remotes" as a condition.
>=20
>    Let's add one.  Define that a repository "interacts with" a remote
>    with a URL if it has 'remote.x.url' or 'remote.x.pushurl' in its
>    local configuration file (.git/config) with the given value.  When
>    the config file reader finds
>=20
>        [includeIf "interacts:$url_pattern"]
>=20
>    it checks if the target repository's local .git/config file
>    interacts with a remote at a URL that matches the given
>    $url_pattern, and if so, performs conditional inclusion.
>=20
> it might have been more palatable.
>=20
> In addition,
>=20
> - despite your claim, includeIf is perfectly suited for a use case like
>   this one;
>=20
> - user identity is not all that special.  There are many other
>   interesting things you want to customize based on the project you
>   work with, and adding a new mechanism incompatible with everything
>   else we already have just to support user identity as something
>   special is a road to insanity.
=20
Rare but nice to see myself thinking similarly :) our mails must=20
have just crossed.=20=
