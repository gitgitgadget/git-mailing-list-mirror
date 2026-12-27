Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383533;
	b=t/OzxG1BF95vQr/CFbmQB7pIpstcPtOb4/bnqEmt+RV4R+89jiW1olbYOhAVi1+IBXj/
	 WLBMtkGN84H5rN7Q8Jp+UyTR2QOvhuoivI5d7TWbyK5vWV8eXoOH8FxPWVGuQZS3ZADsx
	 2k3YYpBr/aqSTkSzupUhhtWsN36Yupf326DfmjvxjukEiBT9N0p/wJYjr9Ms9wfN35zXB
	 5Jfaaa1VesU7wDsyqxeyI3+j+sygdYWerF3QXhSsyUEhryhUOrSqGz5RvajeAUo48jVMr
	 FEKaotbFjEUKkZFpj+HIgpMLhVd72qf1b6WmP3jVhjeGIA38RhsFUZwG4Y1wDfuYJog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=9Asdi1PddZJ3mjcU7rdJ4wjzWfN+hZRg+R57XiYdQIg=;
	b=4aFWKNViX6hY3lhVM6XbUiAntNMuOGG7CWTj3yIOPlJb7w+KxaTTDgN5XQiMuT0M0/2W
	 DFKaLp8p2GVJp6iy7/i8KvG5cIA2dauvtd4K/3wyjSVJI+SPF3kMDe/KwZM+weVUoIiqg
	 QHTrFHexE4jq/4mk4a7EmuUGHRmiX0YZ+btqVwaOmhVYie4RVUR/0okkQ+UHxfBBBUQPp
	 ihSOgMTG+A25h8j7H8ReFM/So5fN4lrCh4b+pVYRAxv3CyG1xgnOI6gSakvT+UYLkoFR0
	 ZRZMf9AmOR0IeIhRRtXaSaoyjkz026g4JZ4bmTqsBlJrgXtvpDs3YlxdLOz3xDYtywQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1MjBtzG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5461C606A31F
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 14:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5461C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1MjBtzG
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c526cd606f0so589696666b.3
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 06:58:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798383532; cv=none;
        d=google.com; s=arc-20260327;
        b=iCAR/WnuM1bvrUjwcKkTGAzS25a20CIvKrTHj8mD1L4GcpYGAfLftrpr0BoF9YMnG7
         8aVA/qVJ2+7mWEQAFQwf3HnKiw8h2t+Lgd5wMo2STar6HoGzjCKpBKRftXWe9RC0OiFo
         /SHDqImLMvQrsIQka8K1Vz3ZkLm2etP+PrjeZNC1RhEN4U4cKkosUYXKtOMsUK3LMoat
         ci1QybZflHtWeX6F0ddteJtltGhSZ6Pfx9o1H1lF5lnE9BHy4tnVMX2Ono/lF3dZ3RbF
         DjafJqBbV1WN1uT+lyUQJjUoxbetadPHuZOH68/v4/566UdSbmAOkPn9LWxprbMukRG8
         zNeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=9Asdi1PddZJ3mjcU7rdJ4wjzWfN+hZRg+R57XiYdQIg=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=YKKABTcoanBKeJ+w/YgmUntXen0hd4RWNoZNT15b47q0jCcS7TRBzellEtCkRb8LL7
         IcLrSKszXCOxKTH/4Q1YO+IGfN547SRnaTmv7lWnUmmRaCWYe5sfdnZohE2FXVHt4XbH
         fJVPWx+1PKQ9mrzoPvdLHXtm6Q1XU5ZDiMAaC1krgG+Z41zjk/RAjqWq/70eO0/qsQBm
         5+MvdAsbrgEJuh13N0+C0vz03GOhMluD0nmcmc5O7JXbcvy5y3ZEEtQrArCjHeqJhz6t
         QLxkvb9ryPD+3c8IFom+cpDB0t9l/46WmVhdeBOa0wS5SCiKYQOuoGsVdqPh1/0RuGt7
         31KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383532; x=1798988332; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9Asdi1PddZJ3mjcU7rdJ4wjzWfN+hZRg+R57XiYdQIg=;
        b=L1MjBtzGly/SZf3Le3jA7gcKfdzYJesFP3dTcREfzTj7oXnS4Tow0VnYYTShj5McwA
         91FwV3Z/c5ipV5Oeizp4xIOBAFkW91uoj9c7B1PyC9/Ph1hwS6cQTnI/zi8DWoHBCIq7
         4EzPCIME8d+OFaE9hz+EwFG+44v0TKLxwqOspwjWI9+gCVIl5txpyNofXK01Kmy5ece1
         3KkKa60uHU51ErK/TIKxi7gbvEPJ5vrHgU3u89L/LyJk0ZjsfyM5kfc1K/LhXZ2Xo5fK
         lIV34OgTJbrr5h3Bhlge2duS/WLb6gV8KCUeIkFiOSAJtTIZzJZP3Y1G9cdeR5A78XAQ
         9a7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383532; x=1798988332;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Asdi1PddZJ3mjcU7rdJ4wjzWfN+hZRg+R57XiYdQIg=;
        b=Kfw+wVwarpcni/Jdamu7DSdSlDodq7Y6n6HQHuGuzp6NfyqI/6XKYbwnaaWEzU/v0F
         5J0nxoL73rmV8t2vlhklaG3EvrWFF4r0r1Ga9z3tQPvwRmdi1ofMjNM+qdIG6Cr6cTth
         3h1Lr5mfBrl8er2VysJ44KDF+zo6W7Iw0I/yng3KKv5gh0HEcu9ypP3VJWPVYNLBhgUh
         IWzduQy10LgZn4qj84xMqMc0xLirlbsy/0jkKUYMXDLNsG1wzQ/7PyUGCHnPxRo7twn1
         LfNeNeNkkuVUgnPhI6M1zhJGSKoOaTI/BYk5zNXc+d373YqbzlnETfMgm4I9o13BnuEk
         5cHw==
X-Gm-Message-State: AB4q+uHdv6loyHoFAV6a94HVG2/KgabmzZqjb3mx7rcRg+2JoEbZdnD6
	HC5b3GaOkPyB3E07quUJ6TLnmQtwZP5zhsQkKNjqpdsk18/vx73F3iHiUA2AgjRqB2WeEUC98NL
	hYsHDbEYXp6iNUuXwPR7lWbfCYM9GmSRTZg==
X-Gm-Gg: AZFdTZep7bHeuetWE+mpy2DV9Iwvqe1KiRJq4+Mc5U2+OLY89I6bghyM0KvSjv9y7f4
	0BzYzxLXFdaTR8UBCAtGI3avWXxNrJ5zQT+dXTRiUKbMxbVqNXY7uWat8Rdqy/GTOw9V9/kmvhi
	uvz5/1ibHPTDIGuWEQWDCYjoUQPhfwRtfVgoBUMvjX5GG894hGPooIGhXTEvDWJt4n+Mf185+K7
	0F43tMy4C6vSNygF9kKnAfGxHF3uUS0+hDpdd0OB2qb9/JvPbNSe8FXRxY9lpu1tUxlNOVY1zeI
	3rSDue9BFpmrkoFvhXNdfRjKbWwkApXvnyooV+yIiex6fjt4O+tJCqJ7by05pjfMDRYdcn9Cqza
	Q0xF5NsWuzNKjCxRihDFBswA5P4nRZmSMe7uDySVdfErMgAGkp2OsBWn60z0qv2kGeaChehSKn6
	EQCZ0NULsL/kdOV9r+A4ivPFNUHhzKmTS+RCjFpocJeMYQeIylCJqcp8d9xjVwCVMOqbts6AECM
	5c=
X-Received: by 2002:a17:907:3f8d:b0:c55:d76e:92be with SMTP id
 a640c23a62f3a-c59ea807713mr1072420366b.19.1798383531544; Sun, 27 Dec 2026
 06:58:51 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rhello Yorobe <rhelloy@gmail.com>
Date: Sun, 27 Dec 2026 09:58:42 -0500
X-Gm-Features: Aa3M54odKr5dVOdILd6CleNO3N0V5i8HnDQavtzyiyWlAYmHLiSGCJIYd1YkS3M
Message-ID: <CADnZMCDw9A=Mqr_tE9-heFbGQpUUyMernmyg61rTEFjvnNKZmg@mail.gmail.com>
Subject: Question: check-ignore and Windows junction lookup guarantees
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am looking for a documented contract for Git for Windows, not just
observed behavior. Does git check-ignore guarantee that every
filesystem lookup it performs for supplied paths and applicable ignore
files avoids resolving directory junctions or other reparse points
outside a designated root?

The gitignore manual says Git does not follow symbolic links when
accessing a working-tree .gitignore file. Does that statement also
cover intermediate Windows junctions in supplied paths or ignore-rule
discovery? If there is a guarantee, please identify its scope,
conditions, versions, and authoritative reference. If not, please say
so.

Separately, can classification of a supplied path set with
check-ignore be treated as equivalent to ignored-file enumeration,
including ignored directories and negated patterns? If not, what
differences matter?

Thank you.
