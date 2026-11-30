Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054177;
	b=v2A9waO9rpFzbgSHMqCGVp3QzNhzhm3IJBvRWgh9upbQ2jXNfsjzX6KObLT9hkBJt/ws
	 1yC+OBkeou/tF80IurlSd7/qkLFGiqOIgiBe6OB1FA5Oe8KpI7ZuJLsDHbDfWKzay8R3s
	 pdeSLqIq7kr+rnRg60cSbSLlSlJxAreZVhQtLFTYNwAXrJKnOxILLLLXqCMur2KGJUQD8
	 /CA06VY1Iv7+Mq4edMtEJ/XP2QFZxFJDAhZeX2kPgDHW2K2KiTIJvT3jWybSRpfOiDsTV
	 dZPYggqYxjk717DBchjWY88Hq6jOiZsf+jjhFcK3CcrWdB9XpJTjOTTdjtchNAMGivA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KfUQuEftuYLtRXadgfOxR3oyrG4qe3fMKjEFr7AGGAg=;
	b=P0BnnhLt04pu8kSGkdXOMWgfAPdV0RiaL9MPHgZSGhEv2kbMBoHvyvU0fwxv3H4qiHoK
	 29dV+xatE2dRkg6/ar8Axj6T1ncAlevoVTXsERld8wH5BmWrzVz3jAtL4pIEd6cq2afMo
	 kGuSZrXw3MUOpXTL/dFaGMsNa3Ri+x3G5hWrnvX2LGgkFtbbp/vp1eb8U8rV8t9ZKj7+Y
	 1EyyWPx3esY39b//rffDbAMLLOo5VDFK7nqa4l8AyrXSNJ+1Ib+XLP3On4/jiofhVQ8of
	 kSniF+9Hq0kw6CwtUZYCzKSfkDcYDG9LwPA+Ny8b2LN/0tsQ/xeIcc9pxyREK0MXJGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2FXI6Pe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFDC606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFDC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2FXI6Pe
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so2222309a91.3
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 07:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054176; cv=none;
        d=google.com; s=arc-20260327;
        b=pBWoH1fsSvO4TGQtV/QKeqJn1I2Gm7z/mrP/KUuchl+6KC2J9S+oF4qSb7YCUOwCS7
         gzCtNYcuOjeejfE7mStik1bP6Lr7iOagaew/y7W20PHurXGi4NggSvfrg3ScQoaAagVe
         hkZGmJ6SDwJt9C6KSIzc38KGrv6z+X7Xqz2Fvsp3dtMj9wTlM/juSNhthbNwqvOKiZR5
         lwE8Hq2IlIkzDVrObcNo5zDUm3/okBzFejx4Es4ajKzF777AP79SHda+1fwLYyiwf6DB
         3HAX9w1q/Y5rQjL3Y8nF3bxA8cJjNiHWa0SCkEpRzcyL1SfPknNBK2OfYBsM+DMCjl44
         9aDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KfUQuEftuYLtRXadgfOxR3oyrG4qe3fMKjEFr7AGGAg=;
        fh=phSBB4Gfy8m+acE4awDfjgHwyCVFHuNo6MV9aQvmtHc=;
        b=fTLIfYdzQBedeMazFdvnrQSif9oVyRHDaltOBexpxp2i3R3h+PjwMXHRqHxLVeyrQf
         ZG7YRN9EfZNZSUkyv2vOlhS/mwoKKRdkrWFefkRwqhIF8C2PzqkWJ06QJM9l0qmePcaq
         FXvjGQi1wikropVUDZmG/glJnPrtMoAEd1+h+TWKYefobH2s2Jy4LUmoOwYIJerG2h8t
         BQh44do4PEsjxX9eau5W2OHXneDg6hMpf6VPs5SjD0Z9VzBuUvPZOm8qP9BWet0VxwpH
         c1d0sQ1DszoeHj0OrKdJA6zCO5bdsX3plzMU14Qp31Jt9XNwbRwLdqbaS8OaCXakqf2y
         0nvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054176; x=1796658976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KfUQuEftuYLtRXadgfOxR3oyrG4qe3fMKjEFr7AGGAg=;
        b=y2FXI6PeRtv/Tjjw+59vo1xUHxuki57x2bLJG22cFt8ehW2wcYtF3sQRq7+OZd5uU4
         PPWJ31I7JY3ARq/d7NOjinfVqKDpgEIfOUK4AOrMk2Kl6iPTCizMmr1KgIDbV1N8n7V6
         xtxkojvNMCtDyDwMhsS8SIs3f9T+bmw0fJiIySVNRLLtuBZGbl8hm6ICqWs8nRfF4wF8
         42Xdgn87MgGIL0yf2cCSj/dIl04MCAZJojQipUvBS+/p/SGKiMI9FtQQJyxt7qPEbFl+
         aNnZHlA2zXmvKmnP088U5kB4UaoXn4u/zW7iagi0k5B2D7Mi63vwJVVzRvjV6pQV6rcX
         fzAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054176; x=1796658976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfUQuEftuYLtRXadgfOxR3oyrG4qe3fMKjEFr7AGGAg=;
        b=HYLhVpBmqbuWC5+bg6DjSxnsDO33x3tzLrny9CgywSGINmNQK61I4TF9Of/45+FGAv
         r4aeDHS0oLJeyjueM8hu8Zqp41wiBcWE2QQhUDBket/aDXZUF/EV814FOf0dOwRv9P54
         X75vNFPiOeUfC3RubQSHZBICEohZzVSMCazu6TJwdKsJ0T8RJFlSjn5j2f4TeQJ55Y2r
         6NLkXtucVbYoodqyNytPFIUgP9MJRw5jQhOqYcQwJOlffAtYzGf5Wsn6/rZfLdLMByRo
         UpwkYyFl+iKDuHoGxENkxZr6VBVbo962dLFVGjN9kUn8X00MBLuRs1T6m732dcdfmOAP
         s10A==
X-Gm-Message-State: APuU4Z9YiRUuYB+hWnSfGoFOAmdTE+OOKQ/SQmP0MsAINZ2jKXdfOB0q
	4ccM8UKx5CGzzWZQPufrCRAejJ5iqFOgvshVatQMLMcGlvLFoARHUyeZNUFuN080RX49LIBEIuW
	aoXTbyxVs99Tupf2MHIIgHDvJ+/KawGo=
X-Gm-Gg: AZFdTZe9nau2ZjcIf3ybeU07W1jQDe7XWULlBWtn/MAoM2hUmDOmKQwm0RUzUzOxV3c
	abGXEHSLFZPOrSYNNGg/QftxEFRvY9YSJ6IvUW3yUNLKfsn0I+gtI8PcAJK9eKZSBWdTEagMtKe
	LB6HjH1dFZHuUAeRJnRjHVemMSzejHEqNwfgj7XFVFDqeeH3UvGCyZ6sVKS6/DhyJlkhHv8po3l
	gel/NBv7mGNLrbwcQmaGhZda9XkAZKFIw18jY9lN0UmeH7zvaWkP9uMfFTRR2K2ipo4koSXY8La
	/wvK/Vx8Y5+nrSRWHGN7Z7A/39Hcx2CNHOK96vZ4osk6mQBqNWM8ssNKHqcIyKLZ+MXS0wgpKrI
	cguTYL+D51yrmzgzorxlWPXiRyCsl85oEVszWtT52Y1eKwjvUjU/Yap3ohW+Bh8HT8zU8ak3/RO
	P2INfUlDi8f6uqIVE36SI9aVvAuyYAx5iX+yLu0DLh6eRKJgbZ5p6S3wkzDZOUO6OE
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id
 98e67ed59e1d1-3b41c92a1cdmr31074643a91.26.1796054176096; Mon, 30 Nov 2026
 07:56:16 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
 <pull.2509.v4.git.git.1795884822.gitgitgadget@gmail.com> <ad4dafd82bb3759ab77805bb2fbc27ffd33c4e52.1795884822.git.gitgitgadget@gmail.com>
In-Reply-To: <ad4dafd82bb3759ab77805bb2fbc27ffd33c4e52.1795884822.git.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 10:56:05 -0500
X-Gm-Features: Aa3M54r_TyYb7ElFek-Murmr8UvSgRPbkAU9y14zI5TDfwElXqKoAhHJ3wezzFI
Message-ID: <CALnO6CAOJugzrCQn0zDit-rG0ORu7ZFHgTtw1FvOB9eBGcTzHA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] submodule: make URL resolution repository-aware
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Alessio Attilio <attilio.alessio@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 11:54=E2=80=AFAM Alessio Attilio via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> Pass the repository explicitly to resolve_submodule_url() instead
> of relying on the_repository, and update existing callers. Resolve
> relative URLs against the repository worktree when no default
> remote URL is configured.
>
> Keep this API change separate from moving the helpers. The
> non-relative URL fast path is established in the preparatory
> patch and remains independent of repository lookup.

This is the paragraph in [2/3] that corresponds to the unusual
sentence in [1/3]. These would make fine "changes" notes on the commit
or cover letter, but this paragraph especially doesn't belong in the
proposed log message.
