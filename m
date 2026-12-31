Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756002;
	b=tqqYhDu2LVDEl94sqtak/lClQK6ChpHcbyVQ9tboQeskgURW3FN0UcNbUW+S1B8DT/Hf
	 fW4nHW9vyzqQx4K8nrH95siAPKn//Dv0wh5/kVfqsHtMYgpGbpJSCAJivp/aTedcVzRAo
	 c+Deot1f5PHL7sR4C+9txSwygVpaDgw0Y8SlYaIp2HDqNy+fF6JSYn1sUVtJbrOftdOuf
	 6NVW0Nu738nR+tZ0yCIOgOCiBSP/FO7/OaNxNe2qF9TczRITxsFmfgxlCH9go+6DlKmYk
	 6czOU4414XpA5+6/fltlp40m66d+oXom3JVH20WRWtli3/HMdK02W4YmF7x8sgjSGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=K9/1+FdzLzQVQcE8Tp6VImTty/+FRcE5frlDKrqBegE=;
	b=aHq+rHO2CDUkWIyoPh6Iyu9EWn0/RnBI9EQpakNj+fQCSVWB/Mr1E6LLNDXNH3ui9aZ4
	 5zCuUebvw0V80l//+JleU8DMdhsK5NQQ+Asp+B7ilG4EZtElhQpKFHZFXHEHafHbUfIHt
	 yvc7sJqoxVWHht2XBIXma0TM2/L5GaL5sub6WF0+cAnKDwiSSYP4lhHR5rV5iYFUabxmQ
	 yNnVbM6xwmxNxXkih6F4bhjP8T/PbmsHmDCwljmhh+pMBUkhqxQscfXHFzGEOn28HG8V/
	 JTPQkHwMszczDQC6m7Pfs6xd0hDU9wpFRiwpdyo0vA2B357kMKOjok+p4i0QlnDT4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3G9faRm;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADB3606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 22:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3G9faRm
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681fb6eadedso5203270d50.2
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 14:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756001; x=1799360801; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9/1+FdzLzQVQcE8Tp6VImTty/+FRcE5frlDKrqBegE=;
        b=r3G9faRmrd0djrb89UofOfvTo5cUF4Rg99mfM28xtCmml+1Uu9X/+IWY8rRMicwtZO
         vKCRUOUCqekbaICxvqzpbN0zbQNYClsDx3OBeLmeNOWss5axaFwRxkflOqyGLRaI3v/n
         jmVViy7+YtmCNRMYKda6UAAd8sMVxglaD1+Ro/yLe2S1Y7VeJ6BT+RRDYPx3bxBYnICv
         nNYEtXbrKU6x+T6XEwpAQL+wM3Qr0xi8gXy8VbeAS2nObGRkUrwHb6XOGq7+4MyGGHIO
         Jkn/I29ri8PqCkEV+uxBJY8heVXw8vZpSGAzedloKnLRyq5u5dU167p6rerNRwKV5gi9
         5IZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756001; x=1799360801;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9/1+FdzLzQVQcE8Tp6VImTty/+FRcE5frlDKrqBegE=;
        b=IkETQIoXXh+f6oJ39IBO+xxn8uEy8e6c2+f8UVe2hhjLBWhMhxVKKn0v6ku9gHpqWD
         fmrlCg7XKIuYUPb8fzO4+hWDFeKQBmEuZXve+pKn7RbLlguIkSqwG1Mp2aVTW8wZrJYJ
         fIWRz13Yvv3xPI/W6iJFNpug6g6Rvtpk8NqxOUgFb+MfdNL482DREhZtdaDx/ZXmOpcJ
         /a79ftaL+zPE11h5C2+gc5qe9bDQ96xn/NosVy/z8nHAyqHl1jXBjWSk+YKQIdPHExL+
         9dMDWyoqQsdSnaYsZ48tFDgj2QLugn1+FYR2EW7eqI0nufCPzUlu4xtl9BBNYRmJEnzf
         1sdg==
X-Forwarded-Encrypted: i=1; AL+hErEgz8/fkbJJv7hzczvevJBkdZ782AqRKps/ffFs9ZEma5uHzNa1upe6ryRh0C5b6premlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYNHyZG3gSI6jgbYf5rXeTlf5AmbctzDAD30ltFiRQdNVwfaFa
	jmhuaVQ9USGYanPmW4FiLEs/iAWryWqN0K33hapRpo9kFqqX5T4ZNPMdE6unPA==
X-Gm-Gg: AZFdTZfJjdR8K9lATna3DLS99ltkepgvoi2lWbaeolO5JKPENchjR9QH6Lym9tfMk/x
	Uugwxf/D8EuWsMYTHjylW8F9z42ID2+4s0p9Ez389qMvEpSPK14Z3pX0mbSdgBkJO7hEWPGN3pl
	L0RDjrNN2WPiZxrn6J6ZRi2Qm8DNd30SWRIBGIMmI5XjAbmZ7ULsESg0uS1Pu4cC2YmjgQK5GYY
	2mEzfvsgsIyhRfh2uwe+zd6tTDgr5oCWVCZnDC83LIKGGZ8IwlFob5hO+z2XSNoiX7gaf5riHS6
	1lvIlW1+2yrE2Wl+nc3h4DBUHVlN0ilLT0Fu0yMTqYskeWwCcbE6gbomJjqFWUa8kKdh2EpnlXX
	x0apIBVPCRRRsil4IRvG1TQo2pWlIeYoVl+QdLg17hUG+xDVtA7xBK67tslomZZwWABef5BQz+M
	abmmItOIr+SFM2woFeSe2Vm4eaD5KsqMVWPjHYnoPz66sktAiP/m4fmlztuFqNs6Ik7EzRyQTY6
	zl1bpZUWLQfKzBg9oMkd52sjBAmawiTje0xwKp6rSxr55NgfGv8zWvFKp3zA0MZayv27iN+JJF5
	gfJavWHvlhKl+TL4BMkUIOMiTm/bsdIavPDjFrI1BVfx/aRbr4ZQKNafGzF9mUWjpRddDBxmO9L
	K9WtX3RjsKFFakq5ZqvsnDJz1FppgG92zgK5fb3EmeGj0UsI2ZVFT9IfRBkKQGmET57DfJ6rz+j
	2vD7hIYTwN1MBrx0p2YriZLg8=
X-Received: by 2002:a05:690e:1488:b0:682:67c3:9831 with SMTP id 956f58d0204a3-68267c39ed5mr4086593d50.79.1798756001017;
        Thu, 31 Dec 2026 14:26:41 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:582f:a401:5dce:6205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5551sm16717477d50.6.2026.12.31.14.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:26:40 -0800 (PST)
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
Subject: Re: [RFC] git log: an option to exclude commits by author?
Date: Thu, 31 Dec 2026 17:26:29 -0500
Message-Id: <D8677972-88AB-4ADD-8B0D-6621EDEBB929@gmail.com>
References: <azZqSqcpUNnzDq4P@fruit.crustytoothpaste.net>
Cc: brsp _editor <bardia.saeidpour@gmail.com>, git@vger.kernel.org
In-Reply-To: <azZqSqcpUNnzDq4P@fruit.crustytoothpaste.net>
To: "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: iPhone Mail (23H131)


>=20
> Le 31 d=C3=A9c. 2026 =C3=A0 09:44, brian m. carlson <sandals@crustytoothpa=
ste.net> a =C3=A9crit :
>=20
> =EF=BB=BFOn 2026-12-31 at 14:27:51, Ben Knoble wrote:
>> This kind of thing sounds useful, but I wonder where to draw the
>> line on more options. (We=E2=80=99d probably want to teach it to rev-list=
, too.)
>>=20
>> Instead, I=E2=80=99ve been mulling on bring some of JJ=E2=80=99s revset f=
unctionality
>> over to Git, which would allow these kinds of queries to be ad-hoc
>> (but named if desired). I think that would be far more extensible.
>>=20
>> I won=E2=80=99t be able to implement it all, though, so I=E2=80=99m hopin=
g to (eventually)
>> do a design doc, a minimal poc, and get some help? Right now I=E2=80=99m
>> using S-expressions for syntax, partly to focus on the language and partl=
y
>> because, I think, a leading paren will be easy to distinguish from the
>> current revision syntax. For example, you might write
>>=20
>>    git log '(not (author argo))'
>=20
> Ooh, I'm very much in favour of this approach.  I like that a lot more
> than adding more one-off options.  I also like S-expressions for this,
> but of course I'm open to other ideas as well if others prefer something
> different.

Thanks! It=E2=80=99s been on my list to explore for a while.

I really want to do a triangular workflows guide first, though, so don=E2=80=
=99t expect
anything soon. I=E2=80=99ll keep both y=E2=80=99all=E2=80=99s names on my in=
terested list, though :)=
