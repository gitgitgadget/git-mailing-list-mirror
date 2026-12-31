Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727284;
	b=meDWnT3sbKcSFEazv/+wdFrZZDMujd9vXaF75T34Ncd4CH50Zqt09AsQQPkpi60boBjn
	 jmOuEyj/cIj8pAJS0TToK2a9iZoLNscC+2BuiOOYdtfAAS7mbnhMTArfeuPqfDkazhKeG
	 0/CJ2jNyTBKKPoYp/Gv7L8Ys8FcxpUumrw6R1tOA6/5vN2uCanH6E5ud01n8Bb9Nf3ne7
	 BCiPdCIF62w3TLm5goBR/0I8ik4QE091f7ofCAs76JmC+3yBuBgLc80Zz1e68M1bOQmV0
	 iYGkUmYZ67BBtkgSS0FELKTh+3LYrP6NQgb2rCuIYZQI+gw7NKIwRSvcR41BTv3WV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=lkwVy4QBQYtrQ3oIwnKbp5lnsBX+rTo1VX+xEXM9XuQ=;
	b=dIp/2CN01ou0E9N5+592DA+5kfBtsPpEdMo2m6GUn/9U9T/5Vt9DEyuzU6DLX2k88WzO
	 0ex/TWa+dHt5x+fpPwmYqjRZTdItg1CvkuC5mTB5frDujXR+8vL9QRpYpiebrozyUbj3Q
	 3AuVTyZkmJBDEz9B2LhzUWg5L2FPnn1rA/sjqpahsLh+5JfSJW9U46lrXs9m6g3lqd1hP
	 qOKCP79X3dneIx5FnjZSyyUCsRA89yoh9MMMWlBRj1L2GnXJHwIsWD5+JmuZuHp1EQcyF
	 BrQ2zUwG4Xh9A+FOw1tXD6ziMRKCra3D2SQ25f9ATM2CkTZpyVAJBiK2ibbOxMwrnHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDppKkBq;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30668606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 14:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30668606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDppKkBq
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b90d6e5074so71866547b3.3
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 06:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727283; x=1799332083; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lkwVy4QBQYtrQ3oIwnKbp5lnsBX+rTo1VX+xEXM9XuQ=;
        b=JDppKkBqT+NXsL7L/MohsgxjCHnPrgRuO9dfgRehVrzfCq/KwInlnxhhUk5BYKeLNj
         zGkR5r6dfnjiPwYwV7OD76pXwAcpCuIn4MOHl+6yp0pm3pbX3owVFWu3Und9GMjgYxi+
         6HssM12LruqJBm1XAJoHVoon7bn0bCr/aOhmXGu4+opn7vkOCHxIZovI8P4b+qUaAFWo
         d/bCTzsidXEQFdjMtgK3UZTLBqkNaZ+YYXf1Z+j9tZ7UrJJfVxeinoHh5Gflb6+wyxYg
         u+X1iMOipK34U6Z9nWkyzOWKTx07UbVeES3DU3HbrF/DU2K3YvcIu46UQK6pWTBnRMTB
         XqHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727283; x=1799332083;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkwVy4QBQYtrQ3oIwnKbp5lnsBX+rTo1VX+xEXM9XuQ=;
        b=Avo4KRjE0l2nm1KM6Eji79RIEfsfaAloTxpWZOkwEF+mUm7Y/s6WXMAYTWfPYUkU3L
         gP4dhaI6gwj+n9YCRoSnCGKlX1PovDMkB83lhy5q7ghMJOr6EmNk0NgrVjB16ha2qElz
         GoBm/7eug73FZbJZiwPc5KWgF/TC8EM6PVO9FD3GU0QOf0btNezYdi2ctOdYJd+4ewgK
         mGLSVjTLxPzBs+YdENfcX2gcgJr1WbS6r7B+M4MSgbUlxDiF9fMITjX8fR2PYE/nGCls
         LdHCAeFJyJ5IXorH76WQu+K1t4j2tMjoTj4e+W2pDMlLYA6q64dAtKW9Jp0zprnQUCa6
         Ovqw==
X-Gm-Message-State: AB4q+uETHNE5esVBPmjIICO5rgZdQZrQlRLykG4tDTkd1YR7tCuidJHY
	dXdNOeGItxwOHuAWE7UjPpZP4zw3UZQ5LtdhGIpPnGj7Rcu2cvUzXam+24/OV1RQ
X-Gm-Gg: AZFdTZcKY0l7gOot7WpNHoqfbNIZPLdAH3GtgFeiwpn2uqMh+A/mwYUwkMkucoF0TOz
	P8LyrNnFeL4yoTk8PcUip6T5mq86wvOMEBZeEE1UsfSHd40bKcykhttQETyPPFCBrRmGzrIu41h
	XM9cWylxTR2XETAgznecUAgMhcLEQOLMGJ3sJTYQuHG8CRfE/+HNtoh5swRqFHMrGcAx4Rh7CdE
	7QUm6jJsQ8avfa/Dp4HDgoMpepNSaJ+Re6+iZklzLq5yxlaGAbmiiDL1cgzeXl7GnCCLb86pWC1
	bIe+9tXeP10g0vIMvEBx2njyb6iofzT/XMSBeW8yZc1bfrhDKTr31AqGy55jNYSt1g6/YBC+VMu
	rCtNFfQu6NzkH3JO4HRaqEuKqD9U61MhOWPER3SS7nck8+/ssRfjXSOl5/9Vd3hE4i90ao3lW76
	Oru+jX77bDzwI7h7Kjf8Lp1HjeS/vM7RjSe3C2jT/JZZc9x3gBMte7kDFZ/oAfy8Ux2dYZK8F2F
	KYoX2WxGfe62lF49Hv8cQhmFts3xQPgXvudFDWd46uayAmArOvwfkYjq1pDXwbuEj0ahpWpc0x8
	vLz1s8DJcyTaoS2iMGzvLqYJrrBNEiqrf5K+PmFJU9B3aSeBiG/+7cb2p43GOqHAqTx9ZQZbmb4
	KKjuZD6AE/i0dDaRH897t1UloO8MmAvJbAsZfOyjOGFBUCu/WVvsVB7BX9NbQZncR0YWh9RIf71
	KFDin62+lWcnTm8W09sHD5Of8=
X-Received: by 2002:a05:690c:6612:b0:8b5:6e9:2156 with SMTP id 00721157ae682-8b91923d773mr76205377b3.46.1798727282831;
        Thu, 31 Dec 2026 06:28:02 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:752c:a7cc:a06e:8a0e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm16272911d50.15.2026.12.31.06.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:28:01 -0800 (PST)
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
Date: Thu, 31 Dec 2026 09:27:51 -0500
Message-Id: <F1485E56-95B1-4951-9DED-9EE53449E285@gmail.com>
References: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
Cc: git@vger.kernel.org
In-Reply-To: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
To: brsp _editor <bardia.saeidpour@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 31 d=C3=A9c. 2026 =C3=A0 04:25, brsp _editor <bardia.saeidpour@gmail.co=
m> a =C3=A9crit :
>=20
> =EF=BB=BFHi,
>=20
> Have you ever run into this? One of our repos is updated by a bot
> (argocd-image-updater). Out of 1424 commits, only 296 are not from
> the bot, so plain "git log" is hard to use. I always wanted to see my
> own commits or even just the human commits , this idea came to me when
> i saw the git log showing just the argocd commits which was hard to
> sort .
>=20
> This works today, but needs PCRE and is easy to get wrong:
>=20
>    git log -P --author=3D'^(?!.*argocd-image-updater)'
>=20
> I would like to suggest:
>=20
>    git log --exclude-author=3Dargocd-image-updater

This kind of thing sounds useful, but I wonder where to draw the
line on more options. (We=E2=80=99d probably want to teach it to rev-list, t=
oo.)

Instead, I=E2=80=99ve been mulling on bring some of JJ=E2=80=99s revset func=
tionality
over to Git, which would allow these kinds of queries to be ad-hoc
(but named if desired). I think that would be far more extensible.

I won=E2=80=99t be able to implement it all, though, so I=E2=80=99m hoping t=
o (eventually)
do a design doc, a minimal poc, and get some help? Right now I=E2=80=99m
using S-expressions for syntax, partly to focus on the language and partly
because, I think, a leading paren will be easy to distinguish from the
current revision syntax. For example, you might write

    git log '(not (author argo))'=
