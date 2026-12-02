Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219038;
	b=zHyqCuN5LeL4dkcVHY+IXaN180MYzHBcixIVmuAemtoJ2tGml0ZqXk/s8RTXSek7oTzz
	 gd2ahI/Urz8ub9Zv0dps1Jid8m55Zowi370I5A36I1618w26TwcNMxZzztdU9ZIN9uTsp
	 mGT1PqNlDjCiGioefRZ3HNEZCa0zBcZnIknyaoNe0dPswHUjJ217JjMLYL85LVLnhvkr2
	 SMTo9ashp5gUQcgg9DDI5edhazO4eoPWCZLjZtY8lHakD5AS2jPKhxIGgjNXUQ1a45zWQ
	 Ljk2lFTPH9k3GneT+Nm80cKBQn5h+/IJnUgrDMIXbYW82iHCPB8hZh/rO/lXMijfO0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wHdnIuazvE9yb3BRSptP4bBWRgeCAaB10ew8FA/C2VE=;
	b=PxWnvHOg9z0ZsguZxi8mgFp2V5YiDBtfj/nzfiqmjGKvyN4NPi6lZpqg/3FrDkalY+D0
	 pi473L3l1XOVVliSvbX6CIbKqPI8tIWcVTWeFdnMEzFWvLIEEVYM932M1qorx9V4bzEV/
	 iH4675/JW1nsS+mTE/gN16YLu46kYujkgePuJLcOABDIHnzsf6jX7MigY3an5wh7iI/+a
	 9e/14uCbu/PpsWzdOGu9saHI/fXIBYixiFZRxjZ0cqzZWnqcxzGfxCl5M07Z8aox8Ri8Y
	 VZkBExZH65uP74cMzw2TEyZLsYdwIVCiljjBndn0CqYKr7yHzIull2xrn6g+BeT1GQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=spotify.com;
	spf=pass smtp.mailfrom=spotify.com;
	dkim=pass header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=E8UIcteh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA21606A325
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 13:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA21606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=spotify.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=spotify.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=E8UIcteh
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b595601695so56555917b3.3
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 05:43:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219037; cv=none;
        d=google.com; s=arc-20260327;
        b=biXVjq/xRsP2XMbrPJ9TfW/gmbcbu6YvhnsPexwSbPFGgZLKa5k1W9bkgtU+yBMtIg
         uNADiF5TyW3okaGYx0+q0mVxp4BPZygpJxOpYbzRI7vhbCriBVWKa84at4jZNjqiwzvH
         kg2CEr/zAqvnD9WysMZ0u4BHBOXaRClOhfPhNHLM9/hcm1bI2ZQHtjaaYhOo+S7EifmB
         T+DiqYOJfJx0FVtjHjcgY/VJnu2eGShHcnArQSDtCIPS2Znty556st8ZpWMLxpCAGl2D
         ILnyxxttCATTaEFi1sHrZmk2zID+KufTps6tl00cnuNg6ddS4gW9tnS+gMtp2gDVLbBL
         b9mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wHdnIuazvE9yb3BRSptP4bBWRgeCAaB10ew8FA/C2VE=;
        fh=rh8IRLF0GUC2yna7rKRn9SxD1rA730BvK+i6SWoJyC8=;
        b=I8597oTZ5GL/eMDtI+wV+b8hbRGGHkSTzhqTveAv14TbU4e7OXm9syKq09y8Y97Djf
         Ypbfv/lp7HJ6buwPuvgi/a328Aa99ZBYi7hpJDfv3sjlULW0zp/sjThyrvfneuOjz5o5
         kgrNYfS27/nssPB7Y+6sgSRpL1YAOzEepdlddZ4azQg39K9QgepLke+r0Py1+8q+SaP5
         YUd+QFenOwd1FJaQQEVMZQchpTmII1aBHl336eOTvPP7D3KPZ96MVZm0oVWXL/D/E3RB
         oixP87PAIE7/cna3419HZJveyDOH8GA2+xBQTgN80GRe6hNCo5AMhhRNe4pIQ/ILbww+
         fQfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=spotify.com; s=google; t=1796219037; x=1796823837; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHdnIuazvE9yb3BRSptP4bBWRgeCAaB10ew8FA/C2VE=;
        b=E8UIctehNtcUJkLlT/UoQs2RRD9L01zgANsuA4wKF3FbhsJ4JEqq3kMH6ceCOiPGr5
         y0F7hI2eoHj0XKyWBHGXlZeCrMvjEmj3m9YgXABI3+6XGp0w996nUBY8tJPG9LiDFMSi
         tRAGj9OrpFelsIMS2H+jKSN0BXdmqnZ/80AR0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219037; x=1796823837;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wHdnIuazvE9yb3BRSptP4bBWRgeCAaB10ew8FA/C2VE=;
        b=PXnxPZbt0UxBW8tQ51oaVyFZ0SuZM8pELYgdhJJHW9SZPHdw+ZKkpDHGQN4lgFIlWq
         dgPPn0ywG23Bwply2XGTQYVuLjIthuncrj7cbmbWPMLAFz/YIU9v9dB21HYhR8+krg9i
         cVXywXCITdeWYJ6iZTrNFobN73Q098TaWR2Fw6Bfau12QEKIcWXQo+A7p9xbLE685mxL
         Agz0bt/io1xH3smSM+Z+1m/KicLNWFM3pQkx7P+1iKUOWZQ+Aq7REhIcPnd4srRngoQJ
         EUEQUSXDTFONYqrv9q7Q6TBgHJhQvybOiGcgi2/GNdqEslWf0izivhak//ERS/HLGFj5
         bTIg==
X-Gm-Message-State: APuU4Z86DJb/W+jW6BSB/SBnfmWcO1gPO9ss1d17JrVsdw484HO9NYFC
	bsa3UeIiq7NBwyZXkZEolgSjaS9Zt9Bizdb2WhjcjlRIbBLu+RzYGo50trHid/UkJ9y5UfCJHJf
	Fj6VKsVEkdRtpeBLW62zmBFuS4ZbZTbDWZfAMHQl2EQ==
X-Gm-Gg: AZFdTZdVxZleVIg+xAlbgov3Kevvm/6w5doWadqNohl1wACMcY+5arrr94WtvRfa/tK
	LlNInmljIj8Tr1MY0b2gBiWwQGvYDx/3f1qBLYZV6Ecjqul0prvbeV4/aFPRpweUYKLIXv9/nZn
	jTCxfnE6gEDV9K4vn+uLRuOZV/bcpzWB+TYyESsCbVdAuSlIF9zcBV6vdXyzpmcZ4suQSrfFrTz
	RgFcYpL2jAD8OynGxxvN/Bl0d+SVFkwc7A6tb8U5d4LPtY0SQFjolb7Sl+EBWGTW7j+BevsqI73
	GYCt4raswdGnojEwlamItclnNCH8zz4muVSi5BLVwLHWDG2kmbIMyiD/1W2odgV3GU6gDQwH5Ld
	0Az6lT4pjMxbZRgAwSKj4vw0VRqbwaQYSld88a847IbFsQJnxnyQcCxd+G2g=
X-Received: by 2002:a05:690c:6e8e:b0:8b4:e9d0:71ed with SMTP id
 00721157ae682-8b520506d2bmr143305407b3.60.1796219036554; Wed, 02 Dec 2026
 05:43:56 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
From: Kristofer Karlsson <krka@spotify.com>
Date: Wed, 2 Dec 2026 14:43:44 +0100
X-Gm-Features: Aa3M54oFa33XyKyxNVAkwA1E9PI4SOngDWcmFbhvn-EzvvaIqmP060M44WsfyNc
Message-ID: <CAL71e4ORmUdsfd3doLGhykhHe=rqfzaYNpwkVinfBxuzUVsDdg@mail.gmail.com>
Subject: Re: [PATCH] tree-walk: preserve large entry path lengths
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Alessio Attilio <attilio.alessio@protonmail.com>, 
	Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 19:49, Alessio Attilio via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> The tree buffer uses size_t, but decoded entry lengths were still
> stored in unsigned int and int. A large path could therefore be
> truncated before tree walkers reached it.

This fixes the same CI failure in t1600 that I sent a patch for
yesterday [1], but from the other direction: you keep the long
name, while mine rejects names longer than INT32_MAX in
decode_tree_entry().

The commit message could say more about how this broke.  The
t1600 tests started failing when 53d5cfc3b8 (tree-walk: use size_t
for the size of tree buffers, 2026-10-30) stopped truncating the
tree size, which used to hide the wrapped pathlen.  Feel free to
reuse parts of the explanation from my commit message if needed.

> Keep the decoded length as size_t so walkers can reject oversized
> index paths correctly.

I applied your patch and ran t1600 with --long, and tests 13-15
pass again without any test changes.  t1450 also passes.

> diff --git a/fsck.c b/fsck.c
> [...]
> -               has_large_name |= tree_entry_len(&desc.entry) > max_tree_entry_len;
> +               has_large_name |= max_tree_entry_len < 0 ||
> +                       tree_entry_len(&desc.entry) > (size_t)max_tree_entry_len;

Instead of the extra "< 0" check, how about turning
max_tree_entry_len into a size_t and parsing it with
git_parse_size_t()?  It was an ssize_t only because
tree_entry_len() used to return an int, and a negative
limit does not make much sense anyway.

[snip]

> diff --git a/tree-walk.h b/tree-walk.h
> [...]
> -       int pathlen;
> +       size_t pathlen;

From reading the callers, most of the code that consumes pathlen
already takes a size_t, so this looks correct to me.  One exception
I noticed is "int te_len = tree_entry_len(&entry)" in
builtin/grep.c, which still narrows it to an int.

Patrick, thinking about this more, I believe this is a better fix
than mine since it can avoid adding a new limit on path lengths.
Platforms that cannot handle such a tree still fail, just earlier,
when loading it.

This also matches how 0fbcaef6b4 (fsck: detect very large tree
pathnames, 2023-08-31) dealt with very long names: instead of a
hard limit when parsing trees, it added a configurable fsck check,
which transfer.fsckObjects can use to keep such trees out.

For the documentation, rather than a hard maximum in
gitdatamodel(7), it may then be better to say that names longer
than 4096 bytes are not portable, which is what fsck.largePathname
already warns about.

If you agree, I will drop my patch in favor of this one.

[1] https://lore.kernel.org/git/pull.2342.git.1796049772272.gitgitgadget@gmail.com/
