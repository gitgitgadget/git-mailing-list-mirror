Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045606;
	b=yDNSwTLAeKTxEHS3dhg/BoxztIxOsB7CZ9zJC1S5CxESQEReNTLM2nVq58+KotKXc8XX
	 N23hmqLnYDGzXZ7gtUr+CPw1r2wCy4/BUezz2c0oLtyQK0H3AAeddbvgIMF2STYzA1b1F
	 1Z3ruyI/V4fGi9pwefYKtVBu0CacTgfZFGY1wPpHH38RvvwLTQ0GXXpjexg2asxOpYRB7
	 mSoLq3Pfvj0gISBGM7yUFrR7wHA28LL6rF/J/z9T3jzCIfTVIfaN71JtkZl40SqiX5740
	 775Z+xevGMsgCt0CL6kavF8lTdvdf+ljxBKkgOR1NzxIYowE+CJ11jOa/Qxh5vUBoVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V2CM34kgj68qv/PNPkdwDu6ogAGdYXVCY3D59cXs6Ig=;
	b=4wXxx1BVnqI40y/A+cqcpW0wIjaVlHg1kHKF+9XCULDdnIaB6eHILGDUV3nrnVudZCdb
	 iOfi9lJnoTyRf1aLmE7XI0jjxzLjZXoBeIl9pZLQh1b3A35eAIwHA8/m20FSrgmJK2pke
	 04b9e4gynJTalqwJxMHWY0LMf1I1nSHlL73AldelQwEgaZP6bt9gLn13rMhJiW7dQSUJ2
	 xV366YydEoYFu7z/5SowB8ePAscOuA5fgIkRPLjCaplJZLNykffU610ZZ7dPTzEYz6B2V
	 wOC8TpWkUlPlCN9FEfaIX6IHbOrS+Izp82pd8DbLk2QIk6QA0K1BaIMPd9da4buoKxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PelFEd6Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DF2606A31F
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 17:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PelFEd6Z
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c599178442fso318001266b.2
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045604; cv=none;
        d=google.com; s=arc-20260327;
        b=PxL8BnMdeEDMhwKP0tQQT5FyHp0SJ0L4ZZJdzEmANUVSidLC+K1cvmk/25tEcpNqsF
         +u5Q8qVhauyRzl3IWD5ZK4mh1Zu8c+jZAbNWXNxuJ/pzFfuV/bDiR+MduHyb+EKV6X0m
         ikZjns3UsdFEocqaJWu0i36NPL1pM0h528n7Apgqw9jQCb1Gj465+eVe+d8rnkLXaNFM
         5e5ZFtX1lXm39AIC+AGIwcy+1lIDyw4NIzSLuzZZlir/W3C1/mOJcrY1aNxocb7F1fnj
         XnW08tPN9xQc7j8hnlWaj93/8njybzjLlxWWNuPnxPhIQ/aXHMrdqSc4rolMr0KOlP4N
         3X6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=V2CM34kgj68qv/PNPkdwDu6ogAGdYXVCY3D59cXs6Ig=;
        fh=I6EB+LvOk9a3MZgjdgRZjnFo7Q294Wz1e6cjdxLZhsQ=;
        b=c5TW7B1Qbkzf8XrrpGwKhKc5Lx3q+0ZUSchYPI1NQqH6sNDq6E91u3VLdickFwXixm
         jWmRwRZEe4YUL/qvSFwhyo1QcgYTZEu0Lq/IRDsgjHfRcwwawAG+cqD4AyOEi5YJFTcc
         dBs0QCnlnmQkKGwxIaIKiO+caVnc6RWPlrkqikgeAP6rJJyEaZfBH7E5go3JxRi86BOI
         QPooxSv5ZQVLOC+n7qTzVAL0zaVKl6sM3hkBKyipCsr5dw7FnsUrDpyC2lZybU5rD/g2
         b9Gyyd+n+Y1Fk7tn8Xxt3XQ0+Mvtyg92fCzJggNhrF7gpjTR9m1iM+ar+s9DMU5SiMSX
         4bkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045604; x=1798650404; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2CM34kgj68qv/PNPkdwDu6ogAGdYXVCY3D59cXs6Ig=;
        b=PelFEd6Z7FmwDChp4n6jfjfUXi1FkoRH6s7UYnAd7hPlN6qbvrd6HHGiEuPXz6Clgz
         ugNIAWNEGxq/RaDg5OlyZ9HUWSLUyz8YY7Nt1yH3QpG7Vw84IBnC/dJfmm5xJIHdAdTL
         zgHtKb5kk9Lz2HJXmLfcgGMfbRp9mFYak+CE73FO4uk0ak0FpeDJceYetoWqd7gMD6FY
         OEC3zDywtVLUmVa1jC98MYWmWjERB1vIAHqs3bB4GU3bIvNJHaLGa6DSS85dZhX1CTdN
         u50/6dK2t6jfd0tlMGPB8dKG0Tm26Y2Bk+p5+LTNT+iYp+t+peRtKV769lNlErURRx/2
         oVAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045604; x=1798650404;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V2CM34kgj68qv/PNPkdwDu6ogAGdYXVCY3D59cXs6Ig=;
        b=EydRZ6UU7zUw06DZeJb4Ybj4JJIkRHHsFDGIlGbVY7fuevqL2YqVWeqoYELz1QhpKA
         vMwRLjd8ssEAGfuTvU/1XuM8BQlT5S1jJSKi2cZTRytVoI5fNiiaIDQGfQcjmBge60JY
         2s3JLBX+9EEvVwigzhBgufU2XRkj4njUwTK67/ukHwQLNZHcHCMXDC4JIaY2sxSOAXvv
         255c5TlTbDoFCDPTPpvd8jvLCde4YDmlslBctLrx9/3xxLd394x7shXZF6VjSwAvVDFG
         RnDrULDZLBry1O7ZBSvOSXuSpOXTqAglI7Znzm7Uy9rIoCxXqsGlFD0cK0dOwWVUBSZi
         ETCg==
X-Forwarded-Encrypted: i=1; AL+hErExZra2fb61FUAY7zGBdCncG2aYEyVebhCT7pFdhqZCjGIsbnhEI/hoPHAL6NvatZsOJpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS0G597//5O+jbT8zpvw49bJ67rsIWd0gXeCyxg4KAYgDI+DYq
	spNzO9uC9AisaduvnUd6m45DSAkp0q7bWO9rl9SWqUjLBlFAp49Btk6psrVqEz8oesliLF6A6td
	oZ4eloAq+SINm3HjQZIilXyMCcSjV8DE=
X-Gm-Gg: AZFdTZdDsc8WOClWbj4MkK6wWyWmp2xkkxh4E4CIrm1dOzzSlwN+JoVuDybm3UJkDcp
	CNVhpTwB6DzTl58BF/TNbyK45mmZ+A5G9CtQoKGvNeG6dO/NfbBYSkc3zAm3LyCS4NWrrij9tV1
	UrwNHJM0djRSlfkQ4Z91jA86HcHT/YA3UgnjRxpQMNg/XUbgQ4nN9pMO6esDrlXFSIXdmd+LqFo
	OQFlkLtBO4rol5nNmNy/pUReiEkeeInkUxY2/DgKeklA9X9zDxtDoTPuNfDj7TjXabbsw6VtFP0
	aQF+omkXVyAWxyddCF8eiFBqIsepcDrVBVcFxiRVq9plb8qOUqdlABeQGAhed2WCM8uODaV6q6N
	OzsJys4KQMm8mzfBlumWb5D70CzYwy01YRYT/kK1jn/Q5ltmDVQhKQYvjttQ9fMZeSVuw84wH9c
	KpvxA=
X-Received: by 2002:a17:907:2d12:b0:c56:b13f:3d83 with SMTP id
 a640c23a62f3a-c59ea9480a2mr429160866b.38.1798045603738; Wed, 23 Dec 2026
 09:06:43 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
 <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <1761d4d525562b71e6586003baf97a86d40b6da4.1797980313.git.gitgitgadget@gmail.com>
 <xmqqik0kfj8k.fsf@gitster.g> <20261223102919.86577-1-haraldnordgren@gmail.com>
 <xmqqmrpwaqp8.fsf@gitster.g>
In-Reply-To: <xmqqmrpwaqp8.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 23 Dec 2026 18:06:06 +0100
X-Gm-Features: Aa3M54pdJb3yFoWGwslUZ9lwJq_5Y9m4XYuH9jcb_cVQYLvbQi3GFaIMUAKTM6Q
Message-ID: <CAHwyqnXcnv_uirA2=i764us4h5kwrU4XvrwGCu9rNFkY+h9qug@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] push: offer a force push after rewriting pushed commits
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Aniket Gupta <aniketgupta3001@gmail.com>
Content-Type: text/plain; charset="UTF-8"

> >> ready, or very close to it, wait until it is merged to 'next', and then
> >> rebase this series on top of a merge of the other topic into v2.98.0,
> >> perhaps?
> >
> > Yes, I can wait for the other topic to reach 'next' and fix the rest in
> > the meantime. I will then attempt to change the base branch on GitHub
> > to 'next' and send a version using that.
>
> Don't base anythng on 'next'.  I already said how to synthesize the base
> branch in such a case, I think, so I won't repeat it.

Ok.


Harald
