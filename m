Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797949196;
	b=afrdFgqFkhPODDUQV8Nrgen9bq5viZ8X+DBrS9R8wlS9le1Xidmk8WXAk4JM41ndvkK9
	 jgEKrmeeWhSymhPY/QVatpBNJbEf/4W/vIO+6BF7tUnlNmVNVCAgve6AhcaP6dFNDQGwZ
	 FXUo/bI6OIHyrqio9lR6TZbE2BYI5JZAWWG3UGEB7nZUoEJ/LkR+WtzWJHmd9SRAfNOxz
	 F4CTp3wOlV6FlEtsjmu2fxQ5j5WayztQZBESJpOvTtZJ1Bz8cEv1bDbmzw7VYQfqS6p7m
	 OiUFq2kFsAwYWZ2PFn/4e6UZTv6Re3VbBLKhePo/sifR130kgmeYyDOXFhPDJnjc5OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=a0yHsQsANpr3idqCLmuRhjoFwG4DU5dIDSiE1hwxfYc=;
	b=vxDMBF2iQi2J7bKrUEpclX8NlOh4y1eGJxfwTwy3vysRSU/evDbc6hRqTtR15kjsiZCO
	 4qxEJdf0K29Zl3yyGXMF/1jMqbROgfM9hYwXvwki3VUpWEZbDzCV8d8Ta7rSVCi5qp6H7
	 cFyuZ0LbN9C/gxU6S30gKbL8+1w1C1B16mlXdipChQqnrgl8of1dHJ6ifJSS9dxZdgXBj
	 vyai/V6HaANcLjsXUOVdUOuZ4rUyGRJrRczSfk0cVCN8bp/WeoO7dus2jyrxJmpeLHfDt
	 58uv7Z6BCsr+cOS6YY4xnvxxbNkziWkbq5xzes5wwQu/F9lT6Q38NEXodunSp8Fq4NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXBNIrtI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC43B606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC43B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXBNIrtI
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f23caebb97so544668b3a.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:19:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797949195; cv=none;
        d=google.com; s=arc-20260327;
        b=fUNLxiphjM3jX6TEBVp3Kw6cKtQJZYU1/ygdsXQ6xtHxGN2cc5TJN4kmdyrkEfZc0I
         tlK0DLWg0ePErvTVFLVhw5OsJ6YDaLcczLBg4Pbv8bb6PuPtIANKZnqRiyp3zdmoy6hV
         INmlhrBjd8QEMkfSjnGr9LhFEV/f6oFU/h6SOqwpsxApdqhikw26z8RB0mwn5xovRG9D
         NaFHyWPECA1U1HxbWcpXJKgwMGduckCjavn/vRI2vcRl5iGxYGAnKiXxnL0Jap5RFQO1
         UPBQdPgMU+BAU6Qy4Ml6zKbgfX2dcP/tb2+cBE53T5CBtLqM/HKtubQkpejyhBA62j4u
         yaPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a0yHsQsANpr3idqCLmuRhjoFwG4DU5dIDSiE1hwxfYc=;
        fh=JwMZxYlbOpy61VlMC/g4lwU3cZwOVfj4a864+pulwyI=;
        b=TamWNY5yqBfT79u9H5YU+/HLgsaydyLLy9bDxpTlBr8qpYRFc0Viqol6gHAH1CbkvN
         QV61fYFRMAqeY+8jTp23TpXVS6+EFQAzFR0WYevgRngEnTzc7R/59RKIQV3UqtX22kBg
         GjYyCthzvmi4jYExOH1stQDbYE7szXE9uYtYsh0dlB+/tISuyYCypTaEwXDFKZubQE8S
         puzyIvafSKfKxRgP82smmhcu7tpz2sMLrJUDs086zll1aLVxnYhxoZlvcfbvjZmGfQ33
         7rzIHDCVPZdRaRUX+Rgp431uxNjzvuOBc2mtLQvtjv7co6kbXXrwSNkLu1oiZJH8vP12
         TVog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949195; x=1798553995; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0yHsQsANpr3idqCLmuRhjoFwG4DU5dIDSiE1hwxfYc=;
        b=rXBNIrtIAQ69DtzZCUxjImbC5wT5pOhPOLZqckOz/AyKsCpVvl3boXCbgnjkS2NhPk
         pywyRIs9Xzse/3oghCHSUOy7KjxClMJcXoEWpI0E7CYamWqzXiJAq87X8AbfQ44GwSf4
         Quo3sJeCXCTanDIy2iol0ntx19evAtusrzGksrf/LItb9OZCLR82TMKYk7kuLy7AVgvU
         6Qo7JO2djFgvGmf2nIiHdfMwmzPk+yflkfAjFg5fzczSfTCs9sWbf6/HxcS7ScOTwUS7
         +oQPGj7rarffc8cA+wPa6fFWUqM/UtN1fp++vAHNb0CRh/YpyATHx/QWN+7ZF2li8U4F
         /Lfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949195; x=1798553995;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a0yHsQsANpr3idqCLmuRhjoFwG4DU5dIDSiE1hwxfYc=;
        b=1Itwci4Kt6rcb6FSHNNWlhq1lxnkHurozTMny2yEFHY/IrrmkK57AShR0WxX8DUSih
         zrJsOTfPwGYFHA9QRZdQqoySvov+14yyy5wJ4GxlgkcmK7JU2xhSbXx5Q/nuu/vXqlY4
         C+fBBjU25hKK92mikz/YWULxPyTn537xnFiMPo0m+XO5vIYogbDPPZS6TFiIRmD4ERup
         u1vhfVHNT1FezMEwjNdfNh+rM3O3E8wYbMUaVurJZUVDD2Fs33BKWrX6jkQMKvRZ0Uze
         B9zJn2YBRg6yutixmWb4uY7MmySZuq+9KHc3uw3+pfr/xDPRNJKlVgkOR++0xTT8g0xf
         8u1Q==
X-Gm-Message-State: AB4q+uFMhzse8zcK+B4Xz0hdYR9TnOCkZnwP2h7QAnhrvl2G8FfYMLKK
	hVVrq4u3xr46ImoB33OJ2KgjBYCtOshW6LmZt4HEwswNjsWUJGhN8/wEkzE/zAYHwJ2fHc46imC
	wJWAka07ciQHslanGCXT5in0Zn4iLiXE=
X-Gm-Gg: AZFdTZfaQr/nsZKEoqssmag4uc+cidFor+0d3fHyLp0bs3FLUcEG/29CR+xi3037h5R
	UmC8vERjVRY83VaOAdx5cF3jMnfkA1iQNAqFi6jnELXyp0ai0+4ZiFYPtxJnQyMOr4htJvUP5VN
	hDd/NSBJs5BvsSito/Xq69Cc/eHc5f26/ZOSg49o1MSQFDKLz5UZLeY+At3yq4jcyObnDHMNtvM
	LnCUJH1Eolcih2oiKjRiyiIc6VnM2gWIsvh4dLMmuZ5b43uRKh0NR+xahz9oN7VUN/HI2MOIFCa
	/OpbCRsduvZc+CamlJPtcD8c8byjvJW2KdaL8OVSii5r0CXCzt8UCqtrtqmfWJ1EV1tkvbfJthP
	SY3pH2tPy9b8g8T2K22/t/vsYksFamSh4BFXcv3isIphuhQibOq/fAw9igCJH2S38Lf5BUUe7fm
	8tlI3auGF5JjqdMZ1HxBluKlm0m9aDZQmTOhjn6vnLwSp4LT6UeH8scpk5PSlnrYDPyYaj2W8k6
	gHjNrtTNEwj742vp1EmQbaF1+M=
X-Received: by 2002:a05:6a00:430b:b0:8e1:bab1:bb7 with SMTP id
 d2e1a72fcca58-8f274e393fcmr1992103b3a.46.1797949194852; Tue, 22 Dec 2026
 06:19:54 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com> <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
From: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>
Date: Tue, 22 Dec 2026 19:49:18 +0530
X-Gm-Features: Aa3M54rEO7jjzl9RpBdwBaIaJqlmOnHzwk3xtpZx3ivcuBlRIevHwYid6pBm0UY
Message-ID: <CAGWgyh_AJRy3Co0RY=i=-nKGL4DotDXz=-BwDCjxuGmVLOpw7A@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] repack: harden --drop-filtered and support --filter=blob:none
To: Ravi Mistry via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Christian Couder <christian.couder@gmail.com>, 
	Patrick Steinhardt <ps@pks.im>, Taylor Blau <ttaylorr@openai.com>, Ravi Mistry <rmistry@google.com>, 
	Samuel Bronson <naesten@gmail.com>, kongfankaikai <kongfankaikai@foxmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Ravi,
CC'ing Samuel and kongfankaikai, who had reported bugs..

On Sat, 12 Dec 2026 at 00:07, Ravi Mistry via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> This series fixes several safety and usability issues in "git repack
> --drop-filtered" and adds support for --filter=blob:none so partial clones
> can evict previously fetched promisor blobs.

Sorry for the delay in responding (i was busy with some university stuff :_) )

thanks a lot for working on this!! I went through v2 and it LGTM.
Thanks for fixing the bugs in what I originally sent, especially
the loss of packed local blobs and the index guard.

supporting --filter=blob:none was also on my TODO list, so thanks for
taking care of that too :)

I applied the series and ran t7706 along with the repack,
partial clone, and the other tests, and everything passed for me.

> Combining --drop-filtered with --geometric repacks or automatic
> git-maintenance runs is left for follow-up work.

There is still more work to do here. i will try to be more active
regarding those.
These are the remaining items from the original series [1]:
  * remote verification: verifying against the remote awaits the
    "remote-object-info" cat-file protocol command
  * recency: a "don't cull recently-fetched objects" rule as another
    selection criterion alongside size (5/7 keeps blobs that are
    checked out, but a blob fetched recently by eg. "git show" or "git log -p"
    is still dropped right away)
  * drop log: introduce with the error-path change that reads it

These sit alongside the --geometric and git-maintenance follow-ups you
mentioned :)

[1] https://lore.kernel.org/git/20260813200830.84348-1-r.siddharth.shrimali@gmail.com/

Thanks,
Siddharth Shrimali
