Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110989;
	b=Ljz2fbhR0riKBwTJpU6xOcGr5Df4yLjmPeZZeZKcxqEO+gEvbFLh2DketWZQX9TQWBEz
	 EMbyCsZiu53aOlvJG0kwhmyOLq19P2g/2rNaLBC0f9hc4j6s8eLNSJCL6GJawT5C+KmR4
	 lK8YYwKwtg8jie/e//PRbW5zxMPrC/iB5OMGX/C0HC4KRcwGSJ+AghWfknLWBPdSGKvpu
	 OblCqaUTAg5ESHAjRxPKfkuSHvMb2SIKvSPXOuvzWAiFH9zaLBBfrvu72FimdMikuJNYU
	 XORDCs6vto/j3ugmkao7wjvzJboBfE9DnYwT917PrK4abyafQBQAy7fJ25J5X9nkoXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vPSvhwI1giXJO3mnmMOyVqdFE35UEtd4R/WX0lRx+zc=;
	b=37hOMH8rPpo9Gq24owmswX3XP/gUPqQFjFRkfkWK1/mXktmuYWqnR/B8bg5EOXFtlIPk
	 wos5Yi/sfqyN02a43TkwKtip19KOnDLmn80CcXP1l01u73pyxzdZL4oLKF01pVelsWprm
	 wc7pGnv1eX47bLYl3sCGbVEH5Yph6G8lTm9wujyGWPiK5wJmi6Os/crZNcmbKs40YA75I
	 HPQY09F2b+lqS6+bQ2cBFrJ7JFqzGGgeQQl/Wf0xiiabM64TXGDmDT/OoBNl31TQgcMOH
	 4X3SdMkewcu3Fb5s3VfbExJFPYFlvqOstvBtAcHEwYLPcvvpVriWqttBkrD1H2Ace7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mhOObNKB;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1819C606A324
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 11:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1819C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mhOObNKB
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1331427a91.0
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 03:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110988; x=1798715788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vPSvhwI1giXJO3mnmMOyVqdFE35UEtd4R/WX0lRx+zc=;
        b=mhOObNKBnhypwR7bwSHdkj5CGzX1Y6vajfhfAJ+eOKmHkE4zcEJNeCNmZR3uXxtzmG
         XwgiV5DmTNUQHb5zbiaNP0zYM0h/MgAE88i52uhZzjJaTEJa5kmADdBkIR/tq8Xsj99b
         BWTGRPo14HaSiY1/yFxo0mxyoDwl8Wje5iOPgWND42O6Fv2iUoJI2EOS9pjhUK3D7QFt
         0H+/ZH7OrXR4CLeOVWVXrZ5PXYPNqSliWqJqhDuFEHDHDC3Fb9UAkn76GYJlS4Ja1b5d
         oj2YzzWHSSgHVr40qtKL736yGwkMFv8LLup1ay7G1tsOVp7XjH2cQZujRQ76UawBj2Gq
         B4uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110988; x=1798715788;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vPSvhwI1giXJO3mnmMOyVqdFE35UEtd4R/WX0lRx+zc=;
        b=yG4i5alHP3rQcqMZofY9+ZIdxb+ERF+4PXW1m4sYeS7TzGFJorBYyADUZqCmRGRy76
         kd9HYdRygkuSr0sibKdzEuZGcYluRDCgPNjip6erhI08HBHjh8EtXAYGMMm9z+2Cqpec
         m+HEo+1Ecr0gGbfMKXU1xAFYWIukQVMldPhMioJIXOFkoF2lQpD21/asKe9OeR4hYNZQ
         X8YqaiUm4u8nPM9LcAUHpljyKD75JPb+jUz4IEWL6b+S9qgeqP005EWX2+/N5vynEBqV
         NHj+i8GJwf5ydnNqloQNS7amKhBDW2ows2Fngbcx0PmHnbvH6d4rBpK+4rhZAhROSM5E
         uZyg==
X-Forwarded-Encrypted: i=1; AL+hErFKAXdQBurxANoLQczyoCxyXmX8Md2/KbtzEU6QLxHPDcCGbF1c2eIZ0huFIj08gcVg+YQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJZFd3scLH6v/wlgtbmBgXqC8vgsRZEfx+njn9gn7Ktqnk+GNl
	mvRGwIvl/mVaZLqwC260pUjcXwQAZY57+M/gxAb1IuiWxXCRKnQPJYs1nnTfuA==
X-Gm-Gg: AZFdTZdcQ2x8KOPvrJqmZ6GhEtiIaPxQqfkgC46H991zLf+1g7Zy9iA63wchrsALGv7
	t8WYjOIQFiwjKj34cFN5anKxlzYn66K7dUcv7aVqrJ/b8JcYVqQX6Eh3GYds6nWucg0RWt/kyPo
	7YAE2WngIY6EirO5BxPaCsVA1Il6sTWUW+9uztn7X2WcJ0v8dRfjwxoqBTdDEXm+NHzUzMpR82t
	RQQTa2ltq+549qrZiyUVpDjMjmlQdiQ9xPbOJ0k5QAjliNIYth0D+Tgan7v6yFXnGrEI+GvMPP/
	ylz+ITYDJiHNWk+rHejdpjbgNwPYxBeQDziFwNOMGu1IMxwW0T3hcWLBFKypZbaO7VL9Hg+rxM7
	YKdLsUDMpylSHN6NVts3n9xI1CQdO2QKLCnBlf3AggN/npVofklhDWDJUDRBfkQNaBshKlPl4NP
	Ka79TMyDypo8/DSxPzT1lvIIDna0rrZ+l8/RCo1KeH7PYSJOJ5tl8dveanwSj0l1Asl9TnkaYpR
	bC59NoohQvmQ7y2+x5Xv/8OAFq0F37JVIIbspoKsOXBwXjfXNyHIEOBjOptAXconWVMZzdNtAvj
	n5DOczVxks0iYk9WRW2/xPdKZ6iyBi6AiLg8FDz+lCJt6e6ushNM1/6tlzyMPEaqrlZUe6+ZmuB
	kQytXRGC4u5qqLR66+oqPfwY8
X-Received: by 2002:a17:90b:57cf:b0:3b5:dd3e:91cd with SMTP id 98e67ed59e1d1-3bbbb6b5a59mr6889257a91.41.1798110987877;
        Thu, 24 Dec 2026 03:16:27 -0800 (PST)
Received: from [192.168.1.35] ([103.215.237.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm26446550a91.12.2026.12.24.03.16.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:16:27 -0800 (PST)
Message-ID: <18ff2805-7b99-4fa8-9afd-8ceb1d7ce820@gmail.com>
Date: Thu, 24 Dec 2026 16:46:24 +0530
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
Subject: Re: [Outreachy PATCH] doc: update stale cmd_* signature examples
To: Cynthia Uche <herroyalpriestess@gmail.com>
Cc: christian.couder@gmail.com, siddharthasthana31@gmail.com,
 usmanakinyemi202@gmail.com, git@vger.kernel.org
References: <20261222101909.696-1-herroyalpriestess@gmail.com>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261222101909.696-1-herroyalpriestess@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 15:49, Cynthia Uche wrote:
> Examples in api-parse-options.adoc and MyFirstObjectWalk.adoc still
> show cmd_foo() without the struct repository *repo parameter, as does
> a paragraph in builtin.h. The prototype in builtin.h was updated in
> 2ac93bfcbc (builtin.h: update documentation, 2026-01-09); update the
> remaining places to match, and describe the repo parameter in
> builtin.h.
> 

Nice. I suppose we have one other place where we show cmd_foo() without 
the repository parameter. It is in cmd_checkout() in 
Documentation/technical/api-trace2.adoc

If possible, it would be nice if you could also fix that place. But it 
isn't a blocker per-se for this patch.

> Helped-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
> Mentored-by: Christian Couder <christian.couder@gmail.com>
> Mentored-by: Siddharth Asthana <siddharthasthana31@gmail.com>
> Signed-off-by: Cynthia Uche <herroyalpriestess@gmail.com>
> ---
>   Documentation/MyFirstObjectWalk.adoc           | 2 +-
>   Documentation/technical/api-parse-options.adoc | 2 +-
>   builtin.h                                      | 8 ++++++--
>   3 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/MyFirstObjectWalk.adoc b/Documentation/MyFirstObjectWalk.adoc
> index 76e635b93a..78198837ea 100644
> --- a/Documentation/MyFirstObjectWalk.adoc
> +++ b/Documentation/MyFirstObjectWalk.adoc
> @@ -67,7 +67,7 @@ We'll need to include the `parse-options.h` header.
>   
>   ...
>   
> -int cmd_walken(int argc, const char **argv, const char *prefix)
> +int cmd_walken(int argc, const char **argv, const char *prefix, struct repository *repo)
>

Surrounding context text don't seem to talk too much about the 
signature. So, I think we're good with just this change.

> diff --git a/builtin.h b/builtin.h
> index 4e47a4ebd3..9c15fef58e 100644
> --- a/builtin.h
> +++ b/builtin.h
> @@ -108,6 +108,10 @@
>    * convert a user-supplied pathname (typically relative to that directory)
>    * to a pathname relative to the top of the work tree.
>    *
> + * `repo` is the repository the command operates on. It is `NULL` if
> + * the command does not use `RUN_SETUP`, and also when `RUN_SETUP_GENTLY`
> + * is used outside of a repository.
> + *

I think this reads a bit trickily and also doesn't cover the case where 
RUN_SETUP may get demoted to RUN_SETUP_GENTLY. This can happen when we 
pass '-h' or '--help-all' as the only argument to a command.

Given this, I wonder if the following reads more accurately:

   * `repo` is the repository the command operates on. It is `NULL` if
   * the command specifies neither `RUN_SETUP` nor `RUN_SETUP_GENTLY`.
   * It is also `NULL` if a `RUN_SETUP_GENTLY` command is run where no
   * repository is found. A `RUN_SETUP` command normally dies in that
   * situation, but when its only argument is `-h` or `--help-all`, it
   * is called with a `NULL` `repo` instead. Such a command must not
   * dereference `repo` before handling those options.

What do you think?

-- 
Sivaraam

