Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796051966;
	b=oLq6M/+XjTQgnt1SDhnUF6l5gAw4P+YoxHuAAEEEWQcEKVADU1FzZLkmmHzGVvgp0F5z
	 Uv/1qWgnpwwJpDH9ZFlHYJvRfPfxhPD+E2TyH13KdOXNclXxgjFrD5GQGvkLtjKv9zKjo
	 1VVTvYov6ALR8kBDmkzy2jOs8clN+RbYlI2QqIfY/iD2NJzJi4kqtkaEeP385QMFYF+Dq
	 jx1K3IzHqjzxke90EYPM1s53Gr2K13yEhyGeTGKJX34VhdqrfydvgYkerzdlI46gx7Z6k
	 gA1hexvM9CHVHguFHZc0lK+X5F7NRNPpvBBSlGBLuqfAmwMtIaaLLD29971k2SlA9gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NNf/apkXpikMoq6n4WjWtCu+/yEBKSWbimqtzVFvTeY=;
	b=hcAczlijZrZaP1YitbBYvxw3F/nYGumMuLRw7CNFRA66RKmRmmT04h/GshFTAE5oxzkZ
	 MM2CLVmyOcdL1TRssM0jzjuotN1D7mGaidVPR9tQxFzax9o2vy0vph7PDArMgJYzieFtJ
	 BgTScaGVQnwmCoKF2+PYVDUQgUFn/NMghxXriGX+0XojSWDM+Z3wNqOL0H7hJ3EfOzzYZ
	 nWQ2KNh+u1kOc5gcB3IItea8CYtenUAHJTTUjZ9pAAcJ9yp7lqlfwBj7bHNX5GFl8yyZl
	 TAsTVguH2RwDUqv+jbK2ME79TWSQ2WC/RpCwBsJ4ajwFFDzRVDd0QImSNAhWlvbqqgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egvakHBs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712BD606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712BD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egvakHBs
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a07078200fso5536626b3a.2
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 07:19:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796051966; cv=none;
        d=google.com; s=arc-20260327;
        b=FHKSOjG3x66DVn0KokAOiCZwl5FJCzWcQMLPzgR4uBzGuUr7PVPTowgVmgOabwiIM8
         HC0/Ee5s7oTnPYm+IJoB1/0n4tXQAaIOqOtCBdtlMaTUgm6RXo7QDAwk8d80pdbN/3yL
         rNbL7OLFd2dduUrqmn3oB62vSnVWRoRa9R8FG0QwQsI+TiWMk2dVYWoLfbykxw39pYS/
         rHLapvldUQh9OaEJhianKnB+4LWvdTjQZddWK4gD1zmGHbO52CKozccFJXJOeVhKWiSn
         hl88c2/o+EO2EyFU8fLGkYZdkGSCekLmypPOMr7hHCTEhlAAXOk06YmJGil6l66rQAq3
         6zjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NNf/apkXpikMoq6n4WjWtCu+/yEBKSWbimqtzVFvTeY=;
        fh=TeT+EteUUk4di0cJkXbfw0YoS7tUj+4VJwXXIzqPe8Q=;
        b=eV4NGhKsI1kUL8GmwDnrOTZQTY3dJ+mnw6HSKjHbbKFhGRxsKq3flIGYouvH6mNJN3
         pevtR7uN2yuzEX7yxvld0DuSiHuFBTXB2eWM8tA77WmpSZ6ee3mMzKFdESMLNNpwNbLn
         7/uR8/awz/2NcPjSFneIxGLfAXfnusxRgH54Cgf3Nl73Hk0pXCM43esAtI+nWvzlcjob
         Ob2ztbSiDgUVvOdzdJbX7NRJ8qjh+oZC7IKoHk8TFcn5Bs7EtRmu/KVcHkKF1tGZxZuj
         QFJMVoKhhcnFYrKGT1bkUvi1jWzsfEVH0nvt8FU0wXhzkB/K5BgU1kHEWSQierUDMvQp
         UfUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051966; x=1796656766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NNf/apkXpikMoq6n4WjWtCu+/yEBKSWbimqtzVFvTeY=;
        b=egvakHBs/zylex84DDg0N9jJ7UvuoyoZiNcE/0NXdIbPrYPCpn5mU2Z/8CFIZ4FkLM
         btFI7BlTVbNNCXFVA8eiOt2rD6pg+dTLe1/l1A5LQPQgRjx3hLTl0/hLDqM9vxsFBroG
         hEy5tFc5RquMehl97PMbdTB8DlfRxyx6eQ8GHmpSlgDEQkWFxZERN6OvU6wQg4l/Beb2
         dYB1gXZJh+jsd3oyJI7UkT7yKgx13/VlYwkzgNqVFRPPuTLjxfNWl9WCJIexH/EbrSQZ
         6HVhaxIWorbb2poNcrG54KmHPKJ6JRYsKPecCBjV5FGzBT7rFnKHzbQNjKiXANh6AMFt
         KZlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051966; x=1796656766;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNf/apkXpikMoq6n4WjWtCu+/yEBKSWbimqtzVFvTeY=;
        b=B7Z4vr6yNf/J4GKHySsX+2n/nKUWS5sy1jxmJJtfLp3+gUYy6mRVeVIhTDg1AgYp4b
         IAnHqRwtf8r4UyoLBZjGvtqTNZRqK2VWDFMo5EUOki10VeG/EB0FqeFkxJijr6F/ywR0
         QcwVUW29wpSjPCpRz3I446FFTv75SRSZfmxt3pAPlol9fFmTW41kHLwnpNnecJVIEi+7
         NYk7YW8c9CBHp6Z1k/+z2MeSh6eNpb0ZFfPvgKaL4w9m/xr3At6HFMOadxRF58Dvs9Bh
         cd825kmNVTcqExJ3GBIhCqIYys9tV7o1KUV18dSXJZY7/CSmUUk9DWCzsE7Ccjx5rlcd
         yDnw==
X-Gm-Message-State: APuU4Z+w3nrTWYNAA54GS36/uzZzGlr0lZtsd9O4K5v0kB4OTiQhNk3J
	Lhufad/j96GZ3pHhX1J4l+IGc9/WbBe7SpcJiGMxO0C826enQD3G7Ic1yW3YLeAbqj7guDyynJu
	VsxKss/zw8rUBekJPXa60B/FWA7v/V4H9ZRXo
X-Gm-Gg: AZFdTZc+1ZEij7MzihAy1xZJBA/K56S4oi1eUukZzrXnEN+tYp4HqjUs5IRriGuc4n1
	vNCyqWbQVvUDJna5nBh9m8nhZ82GEH/Tc929AV48j5DzoyIC/2BDvHnsUBn2qiNFcGarBo0BKY7
	ez98TGcYVDwgn8RwxmnYB2PO+7VaI4Yp+k4fSfzD/CoUhEk5C5GVLWcp4rLCa7X8zW3JgDtjGQU
	qkxlrqwFB8t58ovZeYwa4sw32segna1j7XsYCpGZgDaB0okyHBR3W7281ZxNmDiLrdiofACPty5
	bvpmwiQH7cXGazf+SzDnFI36LhgJWxJBwYGQT2nGdfYEFGIdhdfYKnsSAAa3cGYhdNcmVZb8coM
	kMk9AbrpSl04+De4dncmWx22kY80qCGa9CwUCNFSK/IU3qskTiZ6fjSO78Ygz9t6T5z99TZiP4P
	w8ZdQgmul4CA2SxoEeDGwivjQFjTBMEgJVt4a6nhtBIiztkjcJXf6tTLNscNCbHfuX
X-Received: by 2002:a05:6a21:328e:b0:3eb:a7ca:4d78 with SMTP id
 adf61e73a8af0-4014a276af7mr38210320637.8.1796051965836; Mon, 30 Nov 2026
 07:19:25 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ee7de58093c69fbbab686a68b5b781bc60d90a2b.1795798429.git.phillip.wood@dunelm.org.uk>
In-Reply-To: <ee7de58093c69fbbab686a68b5b781bc60d90a2b.1795798429.git.phillip.wood@dunelm.org.uk>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 10:19:14 -0500
X-Gm-Features: Aa3M54pEaKPQP66bC54Ou1uBv32svLGi7lUuyCeGgywji-3rtaB_f5jnZKYNbB0
Message-ID: <CALnO6CDyTh+O_S6Q6Nq46wckLGXdvTKJmU6uK_SKn5S=p4X20g@mail.gmail.com>
Subject: Re: [RFC PATCH] quote: make sq_quote_buf_pretty() prettier
To: Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: git@vger.kernel.org, Harald Nordgren <haraldnordgren@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>, MD Nahid Hasan Sagor <nahidhasan141400@gmail.com>, 
	Phillip Wood <phillip.wood123@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Phillip, thanks for working on this!

On Fri, Nov 27, 2026 at 11:54=E2=80=AFAM Phillip Wood <phillip.wood123@gmai=
l.com> wrote:

>  void sq_quote_buf_pretty(struct strbuf *dst, const char *src)
>  {
> -       static const char ok_punct[] =3D "+,-./:=3D@_^";
> -       const char *p;
> +       const char *p =3D src, *q;
> +       bool quote_it =3D false;
> +       unsigned brace =3D 0;
>
>         /* Avoid losing a zero-length string by adding '' */
> -       if (!*src) {
> +       if (!*p) {
>                 strbuf_addstr(dst, "''");
>                 return;
>         }
>
> -       for (p =3D src; *p; p++) {
> -               if (!isalnum(*p) && !strchr(ok_punct, *p)) {
> -                       sq_quote_buf(dst, src);
> -                       return;
> -               }
> +       /* '~' is only special if it is the first character */
> +       if (*p =3D=3D '~') {
> +               quote_it =3D true;
> +               p++;
>         }
>
> -       /* if we get here, we did not need quoting */
> -       strbuf_addstr(dst, src);
> +       for (q =3D p; *q; q++) {
> +               if (need_bs_quote(*q)) {
> +                       if (brace)
> +                               quote_it =3D true;
> +                       if (quote_it)
> +                               strbuf_addch(dst, '\'');
> +                       strbuf_add(dst, p, q - p);
> +                       p =3D q + 1;
> +                       if (quote_it)
> +                               strbuf_addch(dst, '\'');
> +                       strbuf_addch(dst, '\\');
> +                       strbuf_addch(dst, *q);
> +                       if (!brace)
> +                               quote_it =3D false;
> +               } else if (*q =3D=3D '{') {
> +                       brace++;
> +               } else if (*q =3D=3D '}' && brace) {
> +                       brace--;

I think this simple counter may count wrongly for scenarios like
"}{a,b}", but I haven't tried it myself yet. My shells (Zsh and Bash)
both do the following:

    $ echo }{a,b}
    }a }b

and I *think* that brace=3D=3D0 when we see the comma here, even though it
would need quoted to avoid expansion.

I think we are unlikely to emit such strange punctuation ourselves,
but this would be one corner case of potentially many, I suspect.

> +               } else if (!quote_it && needs_sq_quote(*q, brace)) {
> +                       quote_it =3D true;
> +               }
> +       }
> +       if (brace && !quote_it)
> +               quote_it =3D true; /* Quote unpaired '{' */
> +       if (quote_it)
> +               strbuf_addch(dst, '\'');
> +       strbuf_add(dst, p, q - p);
> +       if (quote_it)
> +               strbuf_addch(dst, '\'');
>  }
>
>  void sq_quotef(struct strbuf *dst, const char *fmt, ...)
> --
> 2.56.1.576.g0cfbda1d5c7.dirty
>


--=20
D. Ben Knoble
