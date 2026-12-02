Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235046;
	b=RfeZWsp2eQhzjc9palxB2yu/PzQxxj33iE0e3jphIg9+nZRliHFu3FRbqWPI2YZhYaks
	 97R7c+Ub5Gnx472WDmNaru2GdXPSumqr5fAWBKurcSGNE5A3PDekKs5OKA2j5MLw39ZM7
	 C6W4pUgzaAlJhDwwStDyuRSxVGswEBbeOMZzg0apIrn5KiiI4QZ9UQ98xD0dXLHo+9QIU
	 IEVG5m6AhXMpdrrLhIwtA8r9ujgU9ZdgmOU1JoUef1ADmdGLu7RHTwx8FlyT93oJRtm0L
	 APr6GzVDpddQiO6FlOEpcD/3tP2LGfF544NK+Peqpzh766Qt2qoSyyltM5F4OJOpr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:To:
	 X-Mailer;
	bh=ti2AXMTTj3J+U99GN5w1wmg/6vtVC6Bhwli0M1MEIhg=;
	b=O/2ylivtKBfpAHl/jA/tSgSJz4VeZAhzpMiji9/U0/dNFIPN7KJOpfD8b+N2BgZXaAFj
	 NxSjRLdpX4DCM2I1z80gv1A8qfHkYc24ZZKKkuvv15Qo6NaimxgK+RwoP6RhGc+hhGs4H
	 Y5Lw/eed9K2BoeTGrY7Na/29AY8mcTLfat9AVIbq+lrS2oY6x+NeKsy2Fb/+/iMHdfZNF
	 VAoh/tZHOArRX+8zfALYxwiEZ9ri6Oa/s3VFRN7SN8yrD9WE1Uv8I4SHmY8fOXVOd0YCn
	 Y5R440e98blpBFqlsV+fGhR5IE7dr12ruUly4jKGvHWzg6lO/Efpfnd8Lwsgrd+/E5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jrtc27.com;
	spf=pass smtp.mailfrom=jrtc27.com;
	dkim=pass header.d=jrtc27.com header.i=@jrtc27.com header.a=rsa-sha256 header.s=gmail.jrtc27.user header.b=Ut7HLBBa;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FC4606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 18:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jrtc27.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jrtc27.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jrtc27.com header.i=@jrtc27.com header.a=rsa-sha256 header.s=gmail.jrtc27.user header.b=Ut7HLBBa
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3edaso73469f8f.1
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 10:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jrtc27.com; s=gmail.jrtc27.user; t=1796235045; x=1796839845; darn=vger.kernel.org;
        h=to:date:message-id:subject:mime-version:content-transfer-encoding
         :content-type:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ti2AXMTTj3J+U99GN5w1wmg/6vtVC6Bhwli0M1MEIhg=;
        b=Ut7HLBBaPPAzp9TcV3ZTHMVtlwITfKqZEHDh3ulKbIYkK+sP85fH0OeftMT6RZGbXB
         361I4xzLkQYSJ3/zchRjz2mx0J4qXbXT+CqNxpCf7Bd8Ov6HtT1PKg/SazZw+jqg0+YO
         +9ZXzrfErr5ksYBn4rtZNrJXa6wT1jzOTL1xDpH1R7uHEUTbl5ZgLqLpyZRa9Re+z8/D
         xJSr7JyPlWUrBiLh1A+Tl8UGWJK44N8Q1AAmwemUm4mDvuOGaK/QqYeO+qCWylQocnQG
         C6oP/g/aPpTfmbtcFjrbrBCQlpDjxcIs6Zoe1X3Jyq9tcWOJoR2tnEKuHkMYXHB9/koS
         GPDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235045; x=1796839845;
        h=to:date:message-id:subject:mime-version:content-transfer-encoding
         :content-type:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ti2AXMTTj3J+U99GN5w1wmg/6vtVC6Bhwli0M1MEIhg=;
        b=wJCni31qMKNdMzESfxJKd0blCJe05HYVZfqqIXv/+6WCcSpHZPMw3zO2Cn9EAc1Pim
         HM7p6WwfiS0BqIa9NFDWLeOGrxx0/14JzC2iGICeTvn5ziRvzOjH+ERnxUMAvehgrQjD
         AseUUOqOpOXsEx+UtOzHRhmgB6T4Ool2D/drBr5cMqIVP56290NvE7xEWUSj3dJ8ZFmf
         VkLZt39Di12fOlOKCcJuc1bQJ6DorhZU4VFaG4JI8vx/EdhOnnAjA7AMTpIDrV3BgyB7
         I8ZXOfsCtTVY0XdBMx8pGy4JB/Cbw7+5+wJLBkSgAkCN83fLlAvlIX9DKSZYJi90oyi7
         IKPw==
X-Gm-Message-State: APuU4Z/FMzfEwBZ+WhBZnLXLTPsDg2dRBykmnYoeWgPI5oGS5fpH87Ds
	mop+xePcbpJe73zQjJ/baHJ0z3jNfOPccpIcmQJQ3uElH7g8gCXUnqSaQhZ+ZA75WPW3TsqgNbY
	R+Dd/
X-Gm-Gg: AZFdTZchVVlTIj+mYw6L7F6nGqnpX9+LIHJ9dPSRQiwNeRphdOhINpf5UXC7HMIjJzP
	yuZwD6a6ROB7W7uccw9pXcOJdqx83cysxmvwjSSRd3Nq3M4MN9jBOGmiLquZIUSgPz74Hwf9LKF
	yMgxQDwQN4UKFDTBXrdJMpGirgd/CDoGA7amyKAECgMIxkzdkuVx8vm2eHaVi+KS+hOcFaAqQm0
	GnNXB4/JbGsJAj7XFkd3xEzHNXxG1YYnCHluV7CvEvhJwO8D1RELku40is6oAivUl9fzbqUYDDc
	VhFvY9CmHLnB6HtL+yr0Nf1EpRJrKnrpZq25LFvfQa1hNPDPpfyIVi0wtUKxB22S5IOpSaeb/tq
	KKKVX+xkphdn0hl6m63AGfEu2j8JYU4XG6N8YcamSH9N8bDJfekdZsiQ5IHlIKEWku5REdPQb6K
	qfXLbZZXTTWaOXeiMMnNXDjBwZM1AAtmdrBXUz6I57pgFnhOOb6sL44fR/Mc5gA/lcrL+HO7XQb
	5ybcJHoFawCYmvD1u3SZPPScnk0sC0858z2ZAu+2FvwfYmzscRCcMaSlOGoUXGrjiHFceT7pGVf
	lPmr3nctF9sAGCrZwflO/JTpZxVCfR3vn1FoZPZ1QWW2ZP6SCe/z9g==
X-Received: by 2002:a05:6000:40ce:b0:488:8347:a110 with SMTP id ffacd0b85a97d-4abafd02fa0mr85985115f8f.7.1796235044520;
        Wed, 02 Dec 2026 10:10:44 -0800 (PST)
Received: from smtpclient.apple ([2a00:23c8:f542:6401:a92e:b92a:179:48d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm877763f8f.59.2026.12.02.10.10.43
        for <git@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 10:10:43 -0800 (PST)
From: Jessica Clarke <jrtc27@jrtc27.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Shallow clones: ctime shouldn't be used on FreeBSD with UFS +
 soft-updates
Message-Id: <41F956FA-64BC-4F68-8619-2E8B9889C26F@jrtc27.com>
Date: Wed, 2 Dec 2026 18:10:33 +0000
To: git@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi,
Git uses ctime in various ways, but one of them is to check that the
shallow file has not changed since the last time it was read during a
shallow clone. In the case of the shallow file, it comes into being by
being renamed from shallow.lock, and is then immediately stat=E2=80=99ed =
to
give the before value. However, FreeBSD=E2=80=99s UFS soft-updates
implementation has slightly surprising semantics for unlink (and
internally uses link + unlink to implement rename): it will update
ctime at the point of unlink (and thus rename), but will *also* later
update it once its asynchronous soft-updates work is finished (see [1]
that explains this latter update, and introduces the former). This
means that, if Git is keying off ctime to determine whether shallow has
changed, it can race with this soft-updates code and potentially sample
either side of it, seeing the value change solely due to internal
bookkeeping work in the filesystem.

As a result, I see git submodule update --depth=3D1 some/path
sporadically fail on a FreeBSD 15.0-RELEASE-p11 (but as far as I know
not limited to this version) builder we have, with:

> fatal: shallow file has changed since we read it

I have set core.trustctime to false in the build user=E2=80=99s =
~/.gitconfig as
a workaround. However, I imagine that other uses for ctime might be
tolerant of this behaviour, just leading to minor inefficiency, and so
having this default to false on FreeBSD might be a bit too broad a fix?
I don=E2=80=99t take a strong view on what the right fix is, but would
appreciate it if Git could by default on FreeBSD not use ctime to
determine whether the shallow file has changed.

I doubt it matters, but this is with Git 2.56.0, for what it=E2=80=99s =
worth.

Also, here=E2=80=99s an illustration this behaviour (whole script is set =
-x):

> $ ./ctime-after-mv
> + rm -fv foo bar
> bar
> + touch foo
> + stat -f %Fc foo
> 1796226770.687840000
> + sleep 2
> + stat -f %Fc foo
> 1796226770.687840000
> + sleep 2
> + mv foo bar
> + stat -f %Fc bar
> 1796226774.694149000
> + sleep 2
> + stat -f %Fc bar
> 1796226775.523101000


Thanks,
Jessica

[1] =
https://cgit.freebsd.org/src/commit/?id=3D1a75045196a26c2dd00a03a3d6d231dd=
5b422a9b

