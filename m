Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827189;
	b=0L+ssQOCb7bwAN58E1fpkg8+BaHLROQ/8BDxH4h8+W2SX/fyxvxDSP4l5TJ3+dvgO1YI
	 rdXzJmBlW7rMWwTq47sVQi7uOGNl/Z/9kG7653xODhSiFKbqZ5NVZt1N208q6XcFDtD9D
	 22OdKETl8sihOorG+EEb35LlpyxbqR6fNomhiAHODBDDdijOotvdnaZjkWVMozPQt5Amb
	 xlNt+qbcpKqcoSX5PVKiBAFhBw2oHXOawq3OAhsVVUVgzVP7w7rXS7seqYJIz9gAfre/w
	 pg8yli1stx+DcH42nA256BVEXrBKZlef5szr0kTK9vOA+u6T0eUyWH9eGaUnNJlPi3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1P5Bb3tDeCH6QXeIT5Pxcv/9J5xXX2Bu3Gi4K2LIxQ4=;
	b=BBr2bFKLr5OLvC9IQM0u14reF0Fd5UVrRG/3lLR80LYYWSvKqFnlFSdj0DY0CZbfkv0E
	 YIX1K1nR9tBIlxF3hLnV/ZzZdlDjE70DKMLcs/DGcCD/zUM+DEIlEE35KVSmiIkVWeKZO
	 6II94Iy3EfZFVg02NE23e2c/dcW/sctmeAP/jUlEuXFc96lc+jT7ZF5/h5h1zfhOt+5U4
	 4Pn6/6UALKHUeC4/2ZojnNW38ytr9VChiswnRcJMvHINNRM/1xywNZa6Rc5f9A+Tf0psf
	 54P3j5RwmnhY/dF9fuJ+Ga7upEXW0RC0phoWsEbxBT+KYlkeAq7L/P1gxjZIxIqOxCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=it45Spw1;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC54606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=it45Spw1
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10047865e9.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 06:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827187; x=1797431987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1P5Bb3tDeCH6QXeIT5Pxcv/9J5xXX2Bu3Gi4K2LIxQ4=;
        b=it45Spw1qsI6QEaitFAjZli58hzHSQjqG/+mu8Ws6lDyPGCo5VyOIDlzcl5fhBgJ7v
         QawkvRTbbjy3RbZw5UJQInzPpQPOy4NKb5hqD5JMpzuSPKlaGnWvfO0zdSVYRU8slMId
         JqzPwKKEbPUTVHd/gQuASM/eNYMZAKm2aIZR0DE9sVjfEEgn+dpMVmjo2CY+GuW1xKKn
         0056W6FZY6tjz5MRf2rDcvPjRs48FfWgSRCZo/O7i8iwxyJY6XK2vFZFWxTaPjcnWf8v
         pA0SNSUc7JIeLWnBS3IstyhtlLDvsxGZdfXBaLy0BBFpeqfmDR8I9YDbGysZ01uhA5Vc
         hg+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827187; x=1797431987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1P5Bb3tDeCH6QXeIT5Pxcv/9J5xXX2Bu3Gi4K2LIxQ4=;
        b=2roTvvPAmXG5rDYxsvX7sSYIxi1QSA0cPYKdmogHExNFeDOJm+kEwjugT2hCk8wxOn
         sKbf2C6gdLKuLUOCSdB9Z4IWWeKCnEkBUSJhPghwwWrZJvQuD6V2jBGnEoe9ZGJdXPcU
         I0O8DXWDapjbMS2Y+doSKzuouTjXyyQOsg+T9kvRcN7Vt5SjLfMHK1adoa8h2IoR+vTl
         JNO3b0Wm5H0I5CmXOJH4EuzXbwTDKNSrREv3MiiN0TP+ItmymdlXQul/iEqahPEjkZEH
         Lv6w85KUtW7Agy/z1rRkb7Ti1NngW98aNS1WscUkKnoh6vH1JUvKweBPXjZS8yNXrsZi
         LsQA==
X-Forwarded-Encrypted: i=1; AL+hErEfRQJEfjVG/Csz6itHbKVjABCICb9dUqU7+z/SWD20W4Yocdf7/5Q4vSbFCvtDIHqg9iU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fxtXVbDCorX9zRXjV2W+5qM+IIkjGeRasZ868W9CKtNNviaGd
	ws2dY2bZb5WhxYCkJUZq2yV/+lQreo8zW5UGnehYTjU9jww4deIl8AVsd0h3Kw==
X-Gm-Gg: AZFdTZf9Gc+qx+devhNWQsS79aiSfYEWyn7F0TIveRc8Kj8iwVkXbLfdzqdmYZ/vlyF
	K5/r7Dyb7KZYW5vKxa3LdY2EsOTGUsH2iUuH3a3iNNp8imZG3A1/+e1E4sMWjjsDzMHEGNUF2fr
	9tCmAk3zWMH36JcE+BLPBduVAO9kek/ecpq+dw9BvTF+DRA8rj0K5vYQJ6UTALT+5MvTIK/6+Hv
	rYr4uwkKA5CZJuuyPJFdoiWi1l740ov8lh3cNnVeHgJPuPopiEDLcn5PQMGX2gKYRiXM94ziz25
	Relm2tHyu5IVkKCX5mHbBukqeSOfmS9A3x+1YMbHWQceYhYkVqIeAbb6a2WyhoETEWM4L4EXFh4
	8oW556ZNhphvS/6EpyvtalTVcbVbuLwepox93o1PhO8vv1fJv2wCEpUdX2/xqXu/0SunQpIT35R
	Rs3HxMNlZ8yjWs0mPwsuUUUACteY8MfNp29XPvP//Qb/8rNoqH4kvqniTgOArGNoYhcoWGIBnE8
	ybzbhPSojOwbkfJ2boVpSW5/6YpJxX/Ylhy17XrLFTtOzKURcz1Vei6RG6mOPD6R/thCmoNUbNv
	TRPaoK8e16vJHMaIV5McT6Et0OYv00LQgjDqgrPunivRsMglDo7hjm0t7hp9RePWGmMyiU/XzQB
	SRw005w==
X-Received: by 2002:a05:600c:5944:b0:4bc:996:962f with SMTP id 5b1f17b1804b1-4bc09969711mr91366255e9.15.1796827187330;
        Wed, 09 Dec 2026 06:39:47 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7027671f8f.2.2026.12.09.06.39.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:39:46 -0800 (PST)
Message-ID: <7b6fda0e-f666-49d0-b1ab-55089c7b4a48@gmail.com>
Date: Wed, 9 Dec 2026 14:39:45 +0000
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [PATCH 0/2] ci: make Ubuntu container dependency setup reliable
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org
Cc: Alessio Attilio <attilio.alessio@protonmail.com>
References: <pull.2513.git.git.1796810581.gitgitgadget@gmail.com>
Content-Language: en-US
From: Phillip Wood <phillip.wood123@gmail.com>
In-Reply-To: <pull.2513.git.git.1796810581.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alessio

On 09/12/2026 10:02, Alessio Attilio via GitGitGadget wrote:
> Ubuntu rolling containers use HTTP apt sources that the GitHub runner
> network cannot reach, and their minimal images need the runner CA bundle for
> HTTPS. Switch Ubuntu apt sources to HTTPS and mount the CA bundle as a
> separate read-only file.

I'm confused by this. The jobs that use the Ubuntu rolling images seem 
to be installing packages just fine (see [1] for example). What problem 
is this patch series trying to solve?

Thanks

Phillip

[1] 
https://github.com/git/git/actions/runs/48289500003/job/148253008968#step:6:82

> Retry transient apt archive fetch failures and use the canonical Git LFS
> release URL so dependency setup can complete reliably.
> 
> Alessio Attilio (2):
>    tree-walk: preserve large entry path lengths
>    ci: restore reliable Ubuntu dependency setup
> 
>   .github/workflows/main.yml      | 19 ++++++++++++++-
>   Documentation/gitdatamodel.adoc |  7 +++++-
>   builtin/grep.c                  |  6 ++---
>   ci/install-dependencies.sh      | 25 ++++++++++++++++----
>   fsck.c                          |  4 ++--
>   tree-diff.c                     |  2 +-
>   tree-walk.c                     | 42 ++++++++++++++++++---------------
>   tree-walk.h                     |  4 ++--
>   tree.c                          |  2 +-
>   9 files changed, 77 insertions(+), 34 deletions(-)
> 
> 
> base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2513%2Faattilio%2Ftopic%2Fubuntu-apt-ci-fixes-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2513/aattilio/topic/ubuntu-apt-ci-fixes-v1
> Pull-Request: https://github.com/git/git/pull/2513

