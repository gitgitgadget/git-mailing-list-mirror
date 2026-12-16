Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432187;
	b=YVHWjEjuh4+Lz0Ip1t4EhAVam+nJ71EHTRyQPonJUIl1EnanPm/iRvBSzP2ujTuTdewC
	 Tnp25DnsyGifFcuEKpriJ1GWczkyCkvvUslmLg/8a/lwpe2WHTgd0u6Ieh5dl0hSWkRb1
	 3ibEAIGBt35jhBu4L1WDZqtKVTlFrPc42psLGNMEaDBQegfQl1hI6XOoEm2XWGoL5k+eg
	 0Rl9CsTQ1tB6di+wMvDAKhArlC5Df48leEfxxNy3waf7wB/LAos0xTPNVIvftH7tm54Bl
	 nlVZA1lCAPtvnsSkZ6l1UrvFt1GlQ7Q/ZG6UXp13lZWJ0JQhgJEHczz9yo7wd+/Wwqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Sender:From:Date:X-Google-Sender-Auth:X-Gm-Features:Message-ID:
	 Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=fwt++1ALgkJvq2ArG29QeNtm7YWrJ8z9+uxU8e71VqY=;
	b=wATRt6XxKKkmzHw5aaRtKywBPtcMcUidTSkbi2CXONL+4ndOwygPVpimqcIel6wrWs83
	 tTTQ6TddkjB6Ohp8TIqaQIPuv0LrhRlh8DUyQFGKaqLODLWM+2ymeCXu5Nxys2mP4pz9O
	 R8WnLE/zxtfX1CWNwfKdjHAOFdez68e5oH+a0E37MvnikFatTNUymU1HRrRTNnEj9XJGi
	 uRYnMR/5ctneACGWBVUt11xLkJVFWMdYA9Pa9+ZwQoM8cSFT0oPeUTBNAhtxqKLHg8Xvr
	 FEhy5216HfgSWwx6ZLaWI92RykQKFAnUppvQhH4rKMGdM0sLFTDjDlswEl5buFX5fGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Avee84Dj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C727606A326
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 14:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C727606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Avee84Dj
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2539710a12.2
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 06:43:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432186; cv=none;
        d=google.com; s=arc-20260327;
        b=jsCLLXrlBuz/Dslzr/PKzuuJatxTlQrgBeJQRRJDXGEfsq7jBvYAlSkk3jXew46Xth
         DNuNmBRPK/gDnWP1oMXxk8cZjZIsGdOjt/OahoCqybbo5D0hjredB/5GID9zeWINYZBg
         +489VbaM1MGU5Kty2e5nAcewhL/koWMzqkD3M1obUMO6Z9nTTp1dIt+silNeSyHrhYRj
         jPeblItuT5BQ90T8ZaZriPxUdnUKDWo5mzfMpAWka27lGF3PDkjub4T13QicdIe60xZa
         xuavyYRatnYZsaCeUOxmZtT2xLaJjBEgqRcyXeGdOPkxxTwHnw9Rq/29eHvBNLWQaK6A
         iBwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from:sender
         :mime-version:dkim-signature;
        bh=fwt++1ALgkJvq2ArG29QeNtm7YWrJ8z9+uxU8e71VqY=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=EIibNwcOuBENg9zn14qI333ONgMmII90W1ytMBBq6MjpJzqLSk2gV1a6N81f+nMScP
         NNMdSIDDBtvj6V1K3kVy0+O/xG8i1KTdwxbRQrTW2S5bNFn+JsXnc3bldFt4CVfirT+j
         iJPJnet2dE7URHrdOPsSYqT8bSXvSP95Yh8sW6RxctZ5A6UHWmsoqfsoO2bfq5/0dvjP
         0/JSPz9dlz8VU7ROVhRm5vSmECFYyXCI/58pnkHWf8G8ahmPnKjLzGPeJdRypOAlvL+G
         1F+IT2R2ekWUV9nFUSkoJ7GPF4l+f7nHuxzx5krebge1WLwzh1cR9shjXSWlsT6O3tYc
         HGFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432186; x=1798036986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:sender:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fwt++1ALgkJvq2ArG29QeNtm7YWrJ8z9+uxU8e71VqY=;
        b=Avee84DjPICHI+56kQdiEao9enJVJXnGTc8/ttP7nmQLrKiAyefdEajFcVH6zFERwT
         Um4uZm55rwVfIUzUPm0tAMTaRNXXLrzQKFvx0S9IcHDnwFU1L7eqYsI+tR2mSChXAU4e
         R84YJyWa9EeQDRqb7KjOPHoFB+EFKFLqvz/agufrLW6EeCqKXtuKi5IdDik9t3sKsO1D
         uLArExJk6Gz1O+YXh1xtJU2WdaLjp2nhUi/aimXPfQ4Cv74dLL4k/ngyRrJMxetVcrmG
         ljECs3sWve5y1ky5GlvI+jE9kfnyntDtoB03nM7TEgQuTwQdisDKk2FZNIVyW8DCDfSE
         /0Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432186; x=1798036986;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:sender:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fwt++1ALgkJvq2ArG29QeNtm7YWrJ8z9+uxU8e71VqY=;
        b=ZbMu2YiAXlt/nZVp0CjMMHvgU4LxDbUgJZIcXraVqIuhwbstyDKScuHIp4teQmc8Lz
         eLzCgxOWAHbRWiObSKCLmckyiWWXmcUPffIWka9UyKyfWa5unSdw9G/q6YLf2LOsD1ZL
         4eD+O+1bO+wMClzUJxiKIlltGCO1Szevvq4sMMaqpeLzDBc1sqsJ8LBsUICDwbiVUH/W
         29WELGPa3lLsq3i0HSphR+RcQAMK1UUwF99uyPtVSwW8BnlJIiW5DIWQ+NZkU5oBsckI
         7oxgbMHlSRY2DLIIGk4f/m703T9YCiQTIXWHMBiwEXl9351qrtCciFblI1r0K1FKgNoX
         7oPg==
X-Gm-Message-State: AB4q+uF5ZAFvJwFAIj7IRAceksPi2H9pXHqjp57LgjDU0uxhSBjbIXy9
	2giXzAOV0teNef0zX434wVkOhbp8dffiLWFtxPlJvv+xM50MaG2eifaqvR0eyMRrxwu9/H9R6CM
	iY73lmAPGiNPdeT2ywaJ6iJ75UxX2ZOUR91qZ
X-Gm-Gg: AZFdTZeV1mQqI+gQyRynOSyv+txl6KU2NPECdLVovz4bZE8hfzdDmCzgfOnCeske9iN
	Pc9CcuwtXh3rOHR+ZXYBL++hyy27ttIZ53eqaruVUho4gbFyDSGwV+69YMIam0GkniGPPzHr03K
	tncEEmBDNEFVdgD15ztXqVSHqcGNgSmd8JGoRyOblcMJX0Xs0ehAbL0uygY5CDaKKZ1H8B6z/MT
	0gkHjFSn+Ax5coi9JvRw0PNxdNzAA/QIVYDwgToIqNjOlu+1tUzGzEih2q2BKQxaXYEQcv4o97z
	AGeR19luCZGY1M4qdm80rKurluYwUOOKOC99uMWxbDMjcKNzHnbSz5nV5ucsEQDryr+D3vmSExN
	10EFMnfTakUtjvVmRsvVJHZ0hv1lp3mUzmll9dAcXtTgBS+65VUXWfM1ePRjRAl2G8FtvktO8kP
	ACYp6QMowZn9L9cAeseqBb/TX+wW1NBBsm/nbw0mJgZzC9vlI76BLuN/0HbcKMeefAF9oJDTV8S
	n9pAc3bkTN+o5SsmwJJv/ZBMO8zHXw=
X-Received: by 2002:a05:6402:506:b0:6ba:38c1:57e7 with SMTP id
 4fb4d7f45d1cf-6c93340470amr1692615a12.24.1797432185637; Wed, 16 Dec 2026
 06:43:05 -0800 (PST)
Received: from 115674048728 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 08:43:04 -0600
Received: from 682589531870 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:41:34 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Sender: kartikeyporwal1106@gmail.com
From: kartikeyporwal1106@gmail.com
Date: Wed, 16 Dec 2026 08:43:04 -0600
X-Google-Sender-Auth: pN7624ObsowqaNqmte9jfZSmp7c
X-Gm-Features: Aa3M54oyT80o6g-I831sR7gxiZ7MOARDYwpRQLTOFiZZsbrfNeCmK87v9ono3wM
Message-ID: <CAGdiOZgyXy24EdM8upuDw920Q3=kiqqVXseyQzDuS7DiVXS6fA@mail.gmail.com>
Subject: =?UTF-8?Q?Google_Summer_of_Code_2026_project_enquiry_=E2=80=93_Git?=
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Git team,
I am Kartikey Porwal, a student interested in contributing to Git
through Google Summer of Code 2026.
I am particularly interested in version control, dvcs, and I have been
reviewing the technologies listed for your projects, including shell
script, git, c language.
I saw that your project ideas are available at Ideas.
I will review the contributor guide at Guide and follow the
contribution process described there.
I noted that project discussions take place via Mailing list (Chat). I
will use that channel for project-specific questions.
If you have a project that would be a good fit for a new contributor,
I would appreciate any advice on an initial issue or preparation task.
I understand that participation and selection follow the official GSoC
process.
Thank you for your time.
Best regards,
Kartikey Porwal
Integrated B.Tech=E2=80=93M.Tech, Computer Science and Engineering (Cyber S=
ecurity)
National Forensic Science University
