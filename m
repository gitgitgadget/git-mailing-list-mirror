Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432187;
	b=cMEOUAthtevigH9xQtgaDKatuhMV5+RfQE9IRK9+3UtSCh00mFKAKiZOvaViQ3aHcEU6
	 06QNru/8HByYURRAXYzCH27PTqp5eaQ4gJx53kIR+4Kv89SDFf/LpUiE7TMetBE7+xFXs
	 NalNVey7iXRRFoOBnLy7WMcXyqRctZt1ITYZHbna2JF6wBAjIrUMOnqbdrx6X4TZgWlvp
	 UyqoIwPeg8WnYq7OGcv+qESSlKDMZO8cJEahV0nIl//I4l4xVNqsDS0Fl8g5GLuaful0l
	 OH5x1mICJkWBx77Y1zCvoq08cPeoRTVxfBvoiliewblhf2rEBolzClGk8yHx24feSyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Sender:From:Date:X-Google-Sender-Auth:X-Gm-Features:Message-ID:
	 Subject:To:Content-Type;
	bh=wsby65nVVjLSKNPiEWIvpVHhQgpDLHrlOdGpJRgB6to=;
	b=PoL7JqO91zK85QmodYWBQHEyRnln7rk/gsWqq4pUJjU1pR/cUvgwlNndnF3JtsWPKCZP
	 RMFkundDeU9pTKr4I9lt9BFSkNKg1+Mq1d2K8grkN69/TMPhmJWOtDFmp7xcZ5BK490A5
	 XoOF+3lbrAfYlO9qP/XitHYuqDjIFjH/vHnmxEPDPUO63SkH+Ix5VSSDQ/wyqhCB/r9CT
	 Sd9n7P9ddvnliwISiDf++MX09GYqbnAIdQfxqiIlVcP+hjXRr2x+1phCXfgH/EqNsqj5l
	 LTD51xJptgw/D7C5ct9T1y0ipv27EsqB7SAnh9KSb7E+5YvyBJx86mQGcktmwB4LTDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNw7HgCL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B40606A322
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 14:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNw7HgCL
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2366446a12.0
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 06:43:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432185; cv=none;
        d=google.com; s=arc-20260327;
        b=Qo/Ca4FWUqK6PVWixfFuOyvph6CC+98hm1mPYKNwRMEgXLGocqL0hJHJgQa0iavPCo
         tjoPWWCQcsnZUzZbnzOb7eJGWrOV7TJqNta7loptFW7RttO8Eq0jFC0iAqSKWOI+SN2x
         JemtODWm6nuFvNFI33oqUL+IWT9H7M5sx9vT0SfUmUGK0Lw17u/CoxwvEhXYEK3C7yBM
         YGotr/sxfRWSaHy0L96k/mkmWOIqaG4INNGSKrivS3ma09X6Lpb+4WGKUWovighB+iiG
         MhoOePSRqEwzN7sPpPHGzFFYJ6zoM0O5BNRRGV9tpgRNesz/S/LhH3I9JTs1UNPjio5A
         4VPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:sender:mime-version:dkim-signature;
        bh=wsby65nVVjLSKNPiEWIvpVHhQgpDLHrlOdGpJRgB6to=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=d8NTng3fS6x4fFy0UYD8jz6YTjnR/Q/wLrW/bykjcxbvRyP2UUdIfbsSLo64abXzDP
         rPoUYvw4VH99cseggnxs5wioPe0XCpKiTuM3HXRbdwKIcuCWVxY9q4GSmJqLgVy0uWBB
         KlGyUZnr5q2gxCGoPhouLCz2yzxR0ebi139uFqgo42AEVg4yOX+upSmK8pR962dgwlWR
         V4ePgV03kO1Gi2bOkdsWw6O+3g7t4IcERw6zS0mv1f8uXtCgl/PVsRTSrTq5Eka98X7m
         yZosaC4zjAN0vJsZPWGeUp9SKCPtvEe4Tv6zf9muQ9TfmV1SVLTgRYKdgJDec6BGUqBE
         hJRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432185; x=1798036985; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:sender:mime-version
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wsby65nVVjLSKNPiEWIvpVHhQgpDLHrlOdGpJRgB6to=;
        b=fNw7HgCL5IPspIwxZlRajzu3wPPhh12ftrfhOoIMxFxv4t6qyyyzv+wUdpNTrfanNY
         0zKb1VI96PF3BidfiaXZszaRgUR8lGCFiMErBeTN790Wc9hZG01AUoVF/9rahcbTLmnx
         yb/EqW30N9um6xPza/xFdgRG5cp244z4u1KLBUYSDEYO0AtzVWDzZ5/wuXX8SaIVkVMW
         vvrIEwFIICfO+R9hYUSYn32vAYxEvkumiUvMp+LGH6mgwo+h9VkspkmI9vaoWwTp/eQb
         6RzGJknLhINo7EsREW4Sdqau2CznYVlBAP+33lHaB4yS/L6oxf+y9uOwwyovy2mxbF0D
         ilMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432185; x=1798036985;
        h=content-type:to:subject:message-id:date:from:sender:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wsby65nVVjLSKNPiEWIvpVHhQgpDLHrlOdGpJRgB6to=;
        b=Q1kKGNTCUnh5qp8tiFj3ztDhi/YWwFm8IlEKq4fcrAk8u4XXiF4TOj95Ki1LPe7bIW
         24NrbCf5VKvRx90JwsfJwceea/rEbN98x0cZudjnon6JrFoY7XSmqxeekEPpHbNFxIYy
         CQaUOi7N2z9mtbfJn1k0EL/5NlrKQPzju8XxqGpC3atFrVaM816bYUpbS8IKo0ABcNei
         v+dZaqp6VNUcTgsuxKsIklIhYb2N1nlUo+SSW5N6aeUWAa0vnULu/idG0MYyw1/kRmEr
         EwANV2QC+MGERIQTlZWBHgrSsUSgxWJYQYyTGu7unVNwFp06CA4t/qKtZDf8wjMmXR/8
         v+YA==
X-Gm-Message-State: AB4q+uEqtz4ZU9cwiImwRdztF5r166fMN3c8mgJD+cFfg4h09sRuLrgm
	WNXyPZuPUc4CxWB1uqkrIhxumBFZCOGPNvRET1TOLLyLzyvKdXYlNUhRAFkZSV/2ULq2/wFSaTx
	hFZYftXqCyW3+4ddRwhlsq+Nq5bvpOkB7i3lM
X-Gm-Gg: AZFdTZeUapd1JjJcUqGqXTYpdZJKdXDqqIZDavoEiy7NJhVUgOQ4HkK9v4MU1MiJ9He
	NUiv0oWZZnVPa0/5gf4DYMslzf2pFoRUE+rLE76dgxPTGqW4FzznKKi/HYS1bn/vOlD4qKcFGp/
	VE4ohtNZ6I4Wvy0Je/v7Sr0apHXxIceC3Z4C/Ai+ObBD4govsUXsLzu4frdrbJsk+krbrFEA6Pr
	FTCWYnSj8h0U9NCu/8fccqF3nFO5INe6EIcKwRqN0HyBBrf1m7zlE3c4uW/udgXUWKqXTTjm/Ek
	rTbVdPcFsLapjr4W8lij43w7OQ9EK4+0p1u5w/AW5uFjfTGtSHSN53BL8IImVIswn7/pQquU2CL
	CWW8I/vI5FREDNjwYiR/fnKVB7ya2sHQs86Y4q/DTuLtPLS9NPLMtFbRWgvYucXSa0HROOdBEzL
	pbBWHP7EO6Hqg+2wqNZ6T+oKKf1VBYxR6lClWGX4peew8T+w9abwxkDfHCpjrJdX/gvJ5Hmeq//
	WqyYYMprOPWRdchuBpvxGy5jCCaH4g=
X-Received: by 2002:aa7:c4f4:0:b0:6c7:12f9:dd25 with SMTP id
 4fb4d7f45d1cf-6c931ea9b92mr1468211a12.14.1797432184994; Wed, 16 Dec 2026
 06:43:04 -0800 (PST)
Received: from 115674048728 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 09:43:03 -0500
Received: from 682589531870 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 08:41:36 -0600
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
Date: Wed, 16 Dec 2026 09:43:03 -0500
X-Google-Sender-Auth: MCnoy4-NDrQw-ygH6ono8wVkPI0
X-Gm-Features: Aa3M54pnZaWsb9ZKbNCCgqP5K99qQq6-Y3CUHCVPymm7JSRVhG23CqIeklF7QQI
Message-ID: <CAGdiOZh1u-JvgYnJ+1j8TmORD5bs2iZ1k9uKM46AsseOiM5caw@mail.gmail.com>
Subject: =?UTF-8?Q?Google_Summer_of_Code_2026_project_enquiry_=E2=80=93_Git?=
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Git team,
I am Priya Verma, a student interested in contributing to Git through
Google Summer of Code 2026.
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
Priya Verma
B.Tech Information Technology
JSS University, Noida
