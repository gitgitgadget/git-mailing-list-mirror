Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951276;
	b=k3GjZxsQKOCVjZaoSoyC9LLF53lEG6iAMkY5B3oKlI+JRO39KUmcJTvUJMYBIxTQo/ER
	 B7dzaMNbmud0DdB18lQzvNk8ioglfvWpfQI7OPcZZ/lWidv3IxR+hYRZRb8uVglSpny9j
	 YM2Vwu3LtCV9/ULRsUe2QRQ65jVQQ1ZA+7cufpXAnhczg7YWR5DxvUxDlL4LgvZIsUO7M
	 LxuNaW1ZZQ1tOqlJzELRWJIzDiRTjwNKlQUbsWUQKuXWUPem7fip7Apq/NCSEkUAQ1B0N
	 HK02iT9gaqmYzbdWSLqoBUwwe97huu9Oz8C59FBb59mQLLWvTeRV6Yg/uaIlQ857F2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C6xtDFGzPXn94hfv1Sln3rRluujqrtvX75sxjj3RfEM=;
	b=mWI76trB3a1MePh9dXH6QuDpP9Gh4Z0cqy4AGMmpNVR7tv2tu+nGQ+kMlR/zA3sDFpmX
	 wVB/b/G1L1f8yO/UVI6DYafIqd6qie4sVyCTgOA6N6k/M9a0W5b8W0wif+aPS1yJQBtX3
	 8t//SCayPOonbcQPP05xRvxBhUIkKVkvmBy5l0769Mzf2LHs8FBN1CqYVyRP/y8JmRlWp
	 2Oag7mlXXx52R9PP9uIbewbAB5ueP5Rl4eAOJzaKY4N1nL7ttwJum6j0dOIiMRPUqVROn
	 6RlmXFuq/ICS4zeaBXkCotEHDhwEyt/NNJUk+IUHj5IE0npkvw2wv6VhcKwBGe6dZhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="YAloD/OM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C81606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YAloD/OM
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so11620a12.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951275; cv=none;
        d=google.com; s=arc-20260327;
        b=D1QJ8HQp582P4uUcW3XBxnyizcz8SANXmWIXGMzvBzEk+q9TRi/eCTMYQbuGnewn2a
         UE4WPq12WVydNtAQSxEPS8Zyu/5NwdjYPXo9CSjzRugiwP9z4A+Xg7/D4Yr02MeWh4SH
         voApfPaiyCBc4j5kp7mIL8GUKAzZgt/7tMk5/CuEJCDeJQiAhi1UQVXu5+tg+z9sIuM5
         62d8jOsBrLadCfkLtaCu+nd3EaQvCovvv7Mr39YQDi43zUB8ukRYjmTF8+eWVrlxZAH2
         GG3aPE8DnCc30rHDIklZASLVScSthiu9rEh6o1erLZRlF8hQFWt/Euu9MurjxRWgSjkd
         arvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=C6xtDFGzPXn94hfv1Sln3rRluujqrtvX75sxjj3RfEM=;
        fh=+0PyURIwt/tdGg5r5S2mr/DwnCQYqBhDsBNZ0YcrB+Q=;
        b=qn2oZPbbhuFh7jZ7ON0k54uESvA1Pw8/WDYbatvxzfNRLE6wqP5ZWvdbemzs31Hhxa
         nbsPO49mispxSkMOLMeiL0froQvyWNbGliBWdTiZCgS73M4FSWg+YBFiBzQVjO+izYc/
         0tyLBGen9nYZhi5M7ehsCbbrO/XFD9sAWgCTL7EhT9/p2cJ5Rz3Vohq+zTUj8nD1OaYL
         WJODCDyGqsKWOEXpzUwoxGX9ikgSSes0aZGm/0V8xJvp3/Zw9KxgNTTbhreRi8s8rVY+
         nI0mVfg0VgcLHCN9asxiLp7pGyqQEK2J62uXKZw7ZGAyvaA0fsqIUhptwgCJLADkvDw8
         9tJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797951275; x=1798556075; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6xtDFGzPXn94hfv1Sln3rRluujqrtvX75sxjj3RfEM=;
        b=YAloD/OMI5fXNHkIt4Q+3mrXdl1FFhO2GdmEE7zEPu2lgcOzywYQaWzEBJ0J5c2E6o
         7NZV7zjg5fVLXsMVhfVxRtgsOl4zATIfacSVKrzMnsFsQ0auiqyiA3yvStKUpzGpYspK
         yEbcNzNjlFJu8VLllZPTbWmbZwISu9Xxjyrf05IosJt8Ak3hWR2RdaGYO4TdGKK7CqPm
         Ie08qn034SRSCi74eR1nSn1Jp/Jkl3/beMq5VN4hDrU+JBnsjVR/FIsiJgNJ3Pnil2Je
         NvGcayx2wVg+Ef8/TyxtZAQDugwCf3nnIjO9FeUOzGw0PrDcvrUD6PBYZc06Fr6DtPLa
         PEwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951275; x=1798556075;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C6xtDFGzPXn94hfv1Sln3rRluujqrtvX75sxjj3RfEM=;
        b=NHXxpWcvgeO3X+dZ6B3YvkoCsZC0c8GZP/mqfTb/Nck0/Z6hKNBCUKkTZbbTrjhIuk
         Bgr9bmEUb183v7QZkEAH0fnCpRtPJOrh7tkp7jc80/jfhv462Ls6aRT4taDyJbSeLWaq
         8Qpf7Mn2z31lzNGWwKYTso25PtmJbsOxEDBXI0RHze8y5D+HlMNJomgnxqCxHI30SHTV
         vLNEaYECf5cFSZIaYKxdCjtxMlMfl0mNiH8cw9MxocPRG2EpJMw4jWGfzR6AIUEeNile
         A26mM3IBmMtR7zlrpr61dzKXfM5vn7olcUf/ma1BgITEOqRVn1V/Cc4YDggCEz5rAFGm
         rF3Q==
X-Forwarded-Encrypted: i=1; AL+hErHLxbq7cp/jd+qp/5qe3FNYUCjNLH0R/S6MZbTr4ZbR3WVBUXzFryrk3PJgkSUIbQcf8eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuhkxm43ezF17BIpNj+XTbiH/usLqXORIkVx1W8accYXLdTjwW
	Zr8Ti5EvSV2N844dhW/+2LJmqsyPTiHRlaZlWBEgau85agmTxEOlfDigOD1jvUds117VVBXZRhk
	cic+laJTxkyHVujum7eKCKDJKwOG+DGjy3wTxL+hc
X-Gm-Gg: AZFdTZfe8ZN5uwLFZFMI1EBN0/irUdtMsZnk/1qOI556oewRfpX9Z2+WIIqJvARt50u
	28S6NodM3l3f+0xYlH1eAtn6VKzgg4KSRMlPIBO8X1OP4DESWcQ8C/hPz+cSkNkgcUPEbOC4eUf
	kNU8PjqEn4Y9/miJsEN6CF11aEENBmA4QtWR4H3txnemKapS6cVt1Q/s0XTVIkbSD/GxGfPGANz
	Cu98USYUzN6P5X6C3sf2FrxZax3kgTQMBbeXXPGspiRm7dJQyCqFRI++068+8OXFXfGLg4Si0ET
	LIM1enZ10maMnSNbUWDOE6oJrj3z80VGfBr/TKxJbIEomnoSOYU4jSKdRNIrdsdNJQhE96M1Bb5
	ulQxV7DIjO1ZF2t2EA+Adgg8nwVdm1gGMU8fO/ytejF1vFRhwCYjM4oEIhCnyhBZ3nxqcvNTCgs
	IgYqy52tH/Q3Yo/QWwzXr/6mZ0lsf+oBo=
X-Received: by 2002:a05:6402:210b:b0:6d0:b1a7:653e with SMTP id
 4fb4d7f45d1cf-6d2b426e394mr58104a12.29.1797951274146; Tue, 22 Dec 2026
 06:54:34 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 06:54:33 -0800
In-Reply-To: <CAGWgyh_AJRy3Co0RY=i=-nKGL4DotDXz=-BwDCjxuGmVLOpw7A@mail.gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
 <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com> <CAGWgyh_AJRy3Co0RY=i=-nKGL4DotDXz=-BwDCjxuGmVLOpw7A@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ravi Mistry <rmistry@google.com>
Date: Tue, 22 Dec 2026 06:54:33 -0800
X-Gm-Features: Aa3M54qk4Qz9KzIo01mSCbUUWMZw-Jd6rkyg2_5jWihn8aPZZHQ4nU1_lF5vo68
Message-ID: <CAF+mdid07GicyBAtFHeXdMLAp9xKjep5kcSNwTS9m6D6kpOaNg@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] repack: harden --drop-filtered and support --filter=blob:none
To: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>
Cc: Ravi Mistry via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Christian Couder <christian.couder@gmail.com>, Patrick Steinhardt <ps@pks.im>, 
	Taylor Blau <ttaylorr@openai.com>, Samuel Bronson <naesten@gmail.com>, 
	kongfankaikai <kongfankaikai@foxmail.com>
Content-Type: text/plain; charset="UTF-8"

Thanks for reviewing and testing the series, Siddharth! Glad we can
build on this for the follow-up work.

Thanks!
