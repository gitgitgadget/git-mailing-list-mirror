Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798229873;
	b=1DYwusWrQObzDKitvEGzawXrG3jdYFjUXPZ4sqoC4OM/ub/FeWKeomJZgho8AMy7DRat
	 lK3gWYFX1pPWHUf56EJGFEumfwv0Sc1iKyuQ3MNG9FlXA4R+/ZF+Beeqpb9SKY5MiEIbV
	 sxrRaNs5qFQWNTOUneIKWxA6CPCd+nvohOJXLsoS4aWtACNy1p8Xb1M6DWTZEwIvmoXwL
	 Nvy85r+N17cT3hVyxRPZSmimWSeV4qJibq5V5PLSd+pzRqYe9DrW6S0GyKKx5vQD6FOCj
	 ZppiVatvoNQxyhyhUP7q7WANIC2w77M67gLODpXp8rauwEj0+nOlAHhcAyULmePU8Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=hyFfqJ9vjGSnXw/+uLKbh59Oe6GeSfGTZNIm6S8wG84=;
	b=vdoNO9r7METIqUgWGeBUNOPC4imcEEAGwHTW6F9Iy+TddsrfCW1ph6933fioTnQIGM5L
	 QGRI29uGNWScH+UvLuVDk1On/mXZYMs/iI/sp0l8m+lN6FMgMr4oUzmGvCObmSwfdFhKX
	 MAokr4HEXHzvlIOpm/riDiBUk2PhtY2DcFZAzV3L7SUZ5+G3LvALzu5PI/xKVw58L82uT
	 m/h8+CoH1Lzy65XhEEc+v1YQHr9BrhYGmzfArUouGK6+AYetSLy7v68sIOdYwG304ZxMV
	 9u7gxchW+QNyzItP3U8SzWvg/V5grUO/VSRASgZLr+P5+eu9J2cgWHywhubAzgf6fzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wv2pNxT3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69452606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 20:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69452606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wv2pNxT3
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so96167a12.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 12:17:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798229872; cv=none;
        d=google.com; s=arc-20260327;
        b=iYUzkUGnC3Rpg3lP3Wej7x6NvMyum7a3ZTM7OqxPOU9OZ/YnBI7TKcgLvZUY1TRTF0
         Dj3PX9jyffITVBewiNaJ/rL7+HgF7u1CRVZA2G5y4sKMu6yGDJ1pMMUKvpCUvCuCwGZO
         Myv2rYGiKNBqO3OC7lZgLpMYycH6gDR0XuOKOrgVyV6J7waSrABQpxmU012tlr/bbC70
         ++IxvZeZ4gFR6wtd0tEqw3yrPTE02JfjmC59b0ei9mOfIag1QEXLvnmqay1D0mG9+Cc6
         DqjGXT5m/YVJr4aGAX8N+qeq/NoOKe8vjO0Nd/3BMy9MOtrXdolrFguFO/uEVWeSgSJ/
         dQyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hyFfqJ9vjGSnXw/+uLKbh59Oe6GeSfGTZNIm6S8wG84=;
        fh=t7tDRJWpmvWeUGQj8pRq9KU/NPyOVZsX3HHEF0NnUI8=;
        b=SFxGR8Kc0ko7v40C5NDuXBMrBsuzPIpxKX2uPfHEBqIys4mnlXtAgEuA2wczjhDJiO
         Vo2o1r6F32M+NBUhhCyUWpMEuhfeBzko3/It0yY2p3zFpZFYPxRQFLrvDqWHDE/dBhIY
         Dj46c+Q4gbiz3dVEheleZ/MMetjdPjjudNwdPnIpOrMCUdX8pbBpm72ofKit/jfdEYsU
         vWMGy0FJmxxQs5HKLvV77vPX6UCZy+RHMNN/NTxfRLtlLDOfqSMT1MhFiUsMbK9rVz+7
         pc2tysMnBfqZrvM6M4JiX3D63wXS+f9auqno2CQNIA0N4QCOsG8TyUyYBDJLq+Sx/TDq
         hEUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798229872; x=1798834672; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hyFfqJ9vjGSnXw/+uLKbh59Oe6GeSfGTZNIm6S8wG84=;
        b=Wv2pNxT3rDqknT/VFjlm3UvGesxVGS8gzTwCdxYEMAXpHKjiJs6QRlPjwAbq4EVXG3
         KoFRrksTG7JR3zFxncyKwNPUOT/X2YBW+DH1aK7LXljKAiBwZsCIkFTia6Vg/ldScWkd
         u1czX9GYDA9gU3kc0L0zmPLDr30F9xEyGm6TU/xLaP5YM7O0LKcKS0hYzuTadlpcEoUo
         2s2fBRehAQFGNokB4fMD7l3ZydtxzjFPUIEHTUboDF2FgYXZS1anTwJqRZZXFFokiYa5
         2JtttKpyGacVd4c1zt1oBvI1owxA8ML4CudVb5aP0rNHkPdv1yPRgEeslVxr+UU19e0u
         GHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229872; x=1798834672;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hyFfqJ9vjGSnXw/+uLKbh59Oe6GeSfGTZNIm6S8wG84=;
        b=o6IyttarWemHzK78aMoUbn65M0Nyi5yI1JzK3HvpUS/Kunm+hsaoZQRDKztYiqpWK9
         F5fl/P61q1J1yFtMFuPMCNhc5hIZqVn3o42rlykG2CAM9966uE6wB+unIkTkveQ9DBZm
         aR8gDzd2LC3pGBiSGguMFcGPYwPdC1l1cmCgYHTHBjjDUSsiZBnbI5vEm5v9gq4xflSP
         eTGtGnycqdK6H8pUVKdvDuYNeugJIxTNKwt3CSpPvlm7HaS4wPQHqbJ/FlsBJzbveC5J
         ytx66wEElDHPfNNg2gmakMvr6tFsvPc0jMSD4Q2i1K5/VmGBlXZSSDxx6RdmwsvjQln9
         MgWQ==
X-Gm-Message-State: AB4q+uGBAblPuS52TOYyR0FMWR/RAZa9N8fcComaPuC2maetjbNvUwx4
	qvXqxe1LuvR1naGbhoKLhMTvmqLqPCGmMm4jBE4NfFnvwQ4CLK1n0itLDDeRq9jXTgYBWigIAHM
	4On18VczT3DCjIu+GHFhlMdnzyNMlNRVE3EcUz/Y=
X-Gm-Gg: AZFdTZdU6777Gz6GLLKoKyRjb0MkLIjDoFsa6QUEyQoUgUDf571xr1KKZmvbaoJmH8H
	9roa3HxEbs1OHX+C8b6VwGzmgpeTpnGhY+yyL0HTvkCAhZn6c1uIYWc6J74g7j6FlGt3fNHd4He
	2PtjQRme8ywSAy0O9lFvxa4OG73tuNyfDe/ZrqQpT3+2d3RpXbkxoWFi1+KwyAHzqy83XZSOaP9
	aA5rF5oujdMfm5ZdSlQYtfowidmL3bLkvi7CzIgDtzSe/wjYgXsHzJLlV1lYpVpU9u9ux3LhN/4
	9Ml70g5mBziX293qUbaRGVsBOAPvLbJuRuzEYc7LpZ/51YVAnUxfq5duQWAAgJCMR6fbiMAvKI5
	gcc+DCtRCU0AQUTpjkYUZ9tJFxd6sJhW9Q5fCcS5twf0aCofuw7WskMPDj74=
X-Received: by 2002:a05:6402:5114:b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6d2ff9c7583mr6054985a12.20.1798229871518; Fri, 25 Dec 2026
 12:17:51 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Cynthia Uche <herroyalpriestess@gmail.com>
Date: Fri, 25 Dec 2026 21:17:40 +0100
X-Gm-Features: Aa3M54qkD-meX5R5ytFuNll6zkhLVhDKAi_wqUxxeCwjC-nHUfBoIShmtIvK8xE
Message-ID: <CAOcE0wLZhCN5YnMfHUCvnpbro9ySJvn3_SRkeuMf_DiN21wYow@mail.gmail.com>
Subject: [Outreachy] Blog: Improving command arguments and options parsing
To: Git Community <git@vger.kernel.org>
Cc: Christian Couder <christian.couder@gmail.com>, 
	Siddharth Asthana <siddharthasthana31@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

I'm Cynthia, one of the Outreachy interns this round.
My project is "Improve how command arguments and options are
scanned and parsed", and I'm starting with the sub-commands of
git bisect.

I'm writing a weekly blog about it, documenting my progress with
the project. The first two posts are up:

  Week 1: https://herr-priestess.github.io/posts/hello-outreachy/
  Week 2: https://herr-priestess.github.io/posts/what-are-the-terms/

I'll send a short note to the list for each new post.

If you have feedback or suggestions, I'd be glad to hear it.
The posts usually also note what I find difficult
and where I'm stuck, so any pointers there are very welcome.

Thanks, and happy holidays!

-- 
Cynthia
