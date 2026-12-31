Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730448;
	b=F+K3q2U7u4NaXvpTirmh6YRYdiyOkjqkn1bBl8x4ywBwE9y+XE3n+MGhhHYlauZXPJTJ
	 1jHAFmCSUkBXXiEUN+yJf0+RKLtqdeJGklx0ULvr/ST6kZf2rC9QICcdhbWOnqeIQkiQw
	 F8nHtdZnEj51jPMPtnGPnddPERGfDuMsTLiTgOnSKTKE0+YpOuYSHGNNFydcj37mBfcSr
	 0gvsrNB0KrfnEhzBKM7eemIQTT0tCs++WnH06XrIIU8iGN3AJe+bvOBYfa8c2nnCpVK0I
	 iY3L3cfFQJAnhOZP1kQpw60hBHCnxFX7gnoBafhC82ivhAMBcTwFNY397ZrUrTs5xQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EhtuNGYdJUX9ZnSjGSrjE1N4Q5wT12xMXK8gWAfUU9Y=;
	b=q1e+yA0tsTbmD+j1RWceqDiLrOfJCdvJrZbd3l7+O845m3nBWxJaGLNKT5jmIaLSvUw7
	 j0c/jwQIYBplyLvDDDCDRituavUyd++oNBN/VGkogtBEEwl3xGbXah8sdwF+IE1FIvgxZ
	 t3fap3vJOy6M8b8ejc7AgKWk+xN1WWpeD2wW6Mp3/Lgg6619S388Q8B/pCW68lMai9CWr
	 unT7P1DQQtWKfNe2z+HD7wfwafX/CvvM2PL9ouJnaPRZ0ly8+Q+/g7zYXMd7dYDVr53hF
	 Le+pKA2vdrhuNA9KumvfNostFaYHknzlTJSrBijncV5zkZ1YQdKM+FL9eQLNszBU7dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSArTb2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAF4606A68E
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 15:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAF4606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSArTb2S
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68081eb31cfso6257068d50.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 07:20:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798730447; cv=none;
        d=google.com; s=arc-20260327;
        b=dFSTtr9c8oEcABgHsSj/oYQAdle+EAPEysnV1I2bRTaEaEUxKmZjn8PojOfbknzjpz
         YeOjQ9r/x0pC8l11Qp7FpN51RoGxTrPzUVu8vawCb1+hMFN6se6xvWbRoqUHUfJoz+Cp
         hJ7LonVaTtHe2qCeLDILxwVtQr/mlNUlW8Puo6C0DVg9IovCIyngGEJtAUcYkb0LrBh0
         DUK/SCXZ6MfzI5bO71qDu2sXZyzctd6g5d3qENWIvYXdDee4hdJTpPgTf8PwQU4xTXLr
         rOed8M4xfpCzigaonlwI1hhWXobtT0QF7jkVwaLtv91SCO5zQk+zUpk3zCatAhY/U7Fk
         ZaHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EhtuNGYdJUX9ZnSjGSrjE1N4Q5wT12xMXK8gWAfUU9Y=;
        fh=BgW3rs7Rn+CIpsheqq3vJnBEjB/bcWW0puhffRJ3I7w=;
        b=SKyqzoRKwMGrvbV49sxeQ2fjYJMd5KfOQQ7nlN3NmU722+r9i6/QVyhoUYFrIVJIGK
         8jnupKvu9SGxim2OwA82EvU9VvS4u90crYJpwDbvbghT0VUewpSL4FL/fU69T45MxebD
         qkrIWbY5S+7v65OYtieRQVkJl4fGOesATlcKN0koTG/h6+qs/mfbKFPmojEYjrkLBtge
         RqHPSMEdL/iTk5uzwVPVjeIqE5YjEdiN1uyU6kOp4Sl6bUKm8WX3qVVDnBJdrhOIedjP
         epicGWV6WXdaBICprLr63333L2XuMK16ws9l7TR4qOWtw9vwphlTvzHbGQo/qHDWAWDD
         OwIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730447; x=1799335247; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhtuNGYdJUX9ZnSjGSrjE1N4Q5wT12xMXK8gWAfUU9Y=;
        b=dSArTb2S7CAiJhLea22ahwG4K2MoLXVpV6d+vGkOYFhMrCS9255n0jFxVbSOzrY2vS
         xeM9MWE7Bo3t36J3gFavcUZImSHVeIbGxacv1sXFofKc5X7vzqvalTxw3FeIuWIL+CCN
         SiF/1JuSyVN4Gy+2HH0aQzgZwB/0WGmtAIEV3FfO9Vi0a9Dq9c+6kE69Q2b/5Ey0PYnK
         Uwm3J63ke/l2g6ZnXWOS0sO6TT9ZR9B1yXwhT77QYox5iZXLR1/lhs4zOaekrH7TVKPO
         tVajIcdrW4DGEdjxdB9gve+xrAR5qM6MLeBc8kJWgMBfzbYxBw36/Zoi6U+eBNNm6yd9
         earQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730447; x=1799335247;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EhtuNGYdJUX9ZnSjGSrjE1N4Q5wT12xMXK8gWAfUU9Y=;
        b=zS037E3QVoJ7L+wq/zM7tj5nKfWPybREhdSNXTZIurXL+S6LHtE1gFi8Y1iWeI9k4q
         36FtWnBZnobyVCaX7LBl1MJ/oi0IffBXxZo1fztzn2PRjQjEP3k1PcmZIKF+OUv3s/Ds
         0C8ZpOzRs4ZFY1u/01Tl1a4eu1OXtfyRp5s05X+ei6I4RBYFM42pVS3K593+oala2KaY
         P7HECemHwDhxmMje8U6rSrko3E1HXIGQRDkmKg90lLKZvKbCHuWdycXnV7Sq8vqV1mO5
         E0wJHY4k+jNJ2OzNuBw4KxCNmVwVlXKfjIQxQU9sDv6P8VWsaAtdAsgn7TY3EMsaQ9lt
         RRDg==
X-Gm-Message-State: AB4q+uH6j6YlHbNgbK5uMF0RUQrVfn+oNOCKun/4bWGNnfBddmMqRgGL
	Ocz9JR34EjBQVIdw76hQDFzxOKDuaw+PQ2rd8OseVHVtSTzGULZp30NATjzvfag6Qy0yM+1a5yc
	sfjGP7huBHQKnb62EDi3DRDtTHxBLa/VFQN4HHqxGeA==
X-Gm-Gg: AZFdTZfGmZYoGeDHBBtfrwH8vcsoGkQZgKA7t2P3fNP59qCdhatdR/TwOxQl71rSUbN
	awnG3Uj1VomnnfMeDLqNwWGd/PeJcwm351r0DBYKi8r3n0Zgl6Nx47b7+t7EuRHby+R2OlXV5++
	mhMooRkgCibilfVzjy5/W3na/PVuV6TD6PgxlStWvULU3zbpB+bUgfvegxsTg7H+Jtr5mAhUQ5l
	DDq/IQHDsgsps6vLGvW2INLGTbrMA+NSA+7Q0XLbSjm2Y7e5rtg+eqy9NlonjuHfn3BRWjWF2iE
	uVdPa/XCEW8KvHFrL4Yji+s96Ye2HmVXFxfYccm5Rt5+OB1sx4rTL4m2kuHpWroZ9XAmBE8u3jd
	PjNhFj2uco3Crppx18f9v1F6OKOMY1p0F0/mfEwQ/r784GyAhyvM0SO0w4IMQsyoplFokbVdQQd
	0JOoqlPysg5El4+8YZMxYxPLebZWlwV5yGQeSZMMx4rZ8bwHbqUH0=
X-Received: by 2002:a05:690e:14c4:b0:682:599e:66f1 with SMTP id
 956f58d0204a3-682599e688cmr3270202d50.55.1798730446966; Thu, 31 Dec 2026
 07:20:46 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
 <F1485E56-95B1-4951-9DED-9EE53449E285@gmail.com>
In-Reply-To: <F1485E56-95B1-4951-9DED-9EE53449E285@gmail.com>
From: brsp _editor <bardia.saeidpour@gmail.com>
Date: Thu, 31 Dec 2026 18:50:35 +0330
X-Gm-Features: Aa3M54o611uqp29lQjfIThJowKMsSwitChBWW30ieO_1teHMdPU25bbqPkyzepU
Message-ID: <CANtAg0AZdJQQ9WaT+BqheDOYtoRC0G-i2xU642GBKJvCw1RbGg@mail.gmail.com>
Subject: Re: [RFC] git log: an option to exclude commits by author?
To: Ben Knoble <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

Thanks for the reply. and putting time into this.
I thought about your email and here is my reply

> This kind of thing sounds useful, but I wonder where to draw the
> line on more options.

That is a fair concern. My line would be: if a filter already has an
opposite, use that and do not add another one. --grep has
--invert-grep, --merges has --no-merges. But --author and --committer
have nothing, so I would add it only for those two.

It would also sit right next to --author in the manual, so it is easy
to find.

> (We'd probably want to teach it to rev-list, too.)

The prototype already works with rev-list, and there is a test for it.

> Instead, I've been mulling on bring some of JJ's revset functionality
> over to Git

I like this for bigger queries, like "by Ann but not a fix, or by
Bob". Options cannot do that well.

But for simply leaving out an author, I think the option is better.
git log has no query syntax today, so users would have to learn a new
language, with quotes and brackets, just to hide a bot. If they know
--author, they can already guess --exclude-author. It is also a small
change that is mostly written, while revsets still need a design.

And both can live together: if revsets come later,
--exclude-author=argo could simply be a short way to write
(not (author argo)).

> I won't be able to implement it all, though, so I'm hoping to
> (eventually) do a design doc, a minimal poc, and get some help?

I am happy to help where I can. Just tell me what you need.

Until then, would a small patch for only these two options be OK as a
first step?

Thanks,
Bardia
