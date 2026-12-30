Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798649154;
	b=WPzWNQp7yEUiT6zCXRFV8YkLbb2K/ZA3LKMfoC8zU5EFXsbcS6ZP+PYKboLcCKNqqvBy
	 m76pA/v2NJvq0kUIuT14OdbnKYC0jU3yJXofljioaX4+zaRUxRyZqjalIlcWBpKLaVm0/
	 7uAjJcdDJymDW5zGWl6qg/ZbV9WQhyGAWfdnKLu1N4h8hvJKJZzsGH4vcO3BjBxLWpwx5
	 A0pVS37t5LVOep8nyDrFHBUgoIvpuHxSz+z93DLBQSp5NSePCZielGEEpFu0wcX1HX6pn
	 Qk+6+zx3JClAOc5GuZ+4WCQSvhHkz1uOUTTWNjcpyzHguUTcEs7k8mdLXxKOFXa0n4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IOgZpb96R7LfmPLDvWonkG0hVs3t9sl8SCq/GGuetIA=;
	b=qKZM+/oNohgNG3G7svJcHNh796glvKUA+K7HlRU21Zwzwx+2OV80kOSRBHmVI9Jhk5eO
	 GCjqQ5m7OgR5Ekg0u8E3kzWOBN3Qlfwpf3llqfYVdRPs8fNfKAMyz1AkxpRwNQbWZhulY
	 TVDW0PHXpDKTiz2zjKnocBBHHxvuw3FvVZwpOGu7LDJa+pa+eO5MS9bRxHDd1fTId/3vo
	 tM2d0HBwUFenA39XQiu2ezmTN+A0rqsfqdC0PAYisbbOSRUuqfYdN+bEwaDTyNNBPJCAh
	 6JaVcCQpiNu6BFhZZ6ACT6um6r7fuRCmhE0uUoujABS8pOKl0fnC4hAObIAUpjterQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoBhw3jE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B428E606A685
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 16:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B428E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoBhw3jE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f71330bc20so62997825ad.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 08:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798649153; cv=none;
        d=google.com; s=arc-20260327;
        b=cz8Q52Bnii0I1Vk3tPp5FvRLwkKydoOBFB2mOBmWldFiVV+lMx/5guSooPD3pExkIM
         /b7/meZp9OGvkJnSghv4KvHEEhEQvYEFWOWrIVkXMaiPh+p+MdWvnryTaUkBRVwJnzKQ
         gVbrcKAp8v8HPoB5+L2TG3uDr3xKca4ZqOf8ECiPNdpT7B1I2QNRL0rBTPEAckkfuJXB
         dZpr4442qOhkeYdZLqp02Md7Q1vWRZCASrfTmQCvtbrRCpxaowx8W6tRdwEEEOaAybqF
         RTeq8yso5qbJekCDlF3naZW3iN7ToxM3wi/xYabUgVN1bLEG5IUEI1D8FIjnk3nrdX3Z
         ORRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IOgZpb96R7LfmPLDvWonkG0hVs3t9sl8SCq/GGuetIA=;
        fh=idxN4W/hPm8xz+9zi6FFHrA+DpIn+wOB/Mi6KRum/2c=;
        b=iKTVxQvkSmhJblO1QiQu/gQoeya59j1XS7ofkdtg0fu81dLjSZ/lmMCPufn7BESjhL
         gBG1lSUv7+fC57iErJ5teaQhXM263D3/s4qD8+2Lnd4BpI42DsC+9PtjLG4RjAe8uKne
         MMyVSRGoGJb2REU8DQ0nrDi/fxd8koJOASix1/cc+MbDpU0LUJgCQv9obODm6Ys446RK
         JREE4Gnj/YZY+rPeQj2uwgMa/3m1Cilh9dhnJyOZnCqAdWiST3OuNtW0IMVjhtoxFrKk
         gJynMyw+cpUtE7EQRVFoFjTZmoMDZM+2Tar28A+n5G0Kzy1PSUGNRNua3bmu5TUs3kUB
         hj9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649153; x=1799253953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IOgZpb96R7LfmPLDvWonkG0hVs3t9sl8SCq/GGuetIA=;
        b=AoBhw3jEKYwladpOUlD8u8id9w2AhMnsoVbi4PJX5kvrKt78QZHUF/ftZRkl/FycTK
         GgXAkMcm3/zyzUDnseQ42RgpIW50cgqmT8iVt9I9P+YL90kQz9VRa20HfHDulZ/W6FV5
         HDwqP4ltrCEDpdtS/BzHSdWXp4jJFpDASX2WCl87t5zjZNd1y33Sled26deirXntqs8Z
         DRulIDav5Q/4jnOR1YGl7D2P/axfA2GJyZ9IUrrDu9uUZP9KZjTNGvvyHiHtx39dpy5X
         vXJAJzCTnTRAh/tUwWifCiREQOov2bywGlpTPFe5BQiOn87F9sjghSXUTzq+9R3v7Qpp
         XtRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649153; x=1799253953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOgZpb96R7LfmPLDvWonkG0hVs3t9sl8SCq/GGuetIA=;
        b=H+K6gL97T075X40B682508LYA91Zp8f2SoyvBHgOZ4KELpmbfgd+BH9D25noG/qUEi
         6boTUsGfydPhWoaiBeafDJV+eAfBtsYe29hsOKGnu5foIUYls5SRAdGpKzmDvp68bGTy
         hwhwi7lzdKpNHDBL/x+dXaw1mUWCmZ3YABctXs/R6FbyZTqMTf3YyeeGWAXciw7pgHQX
         7WT88sLzy4fTxbzADZD3x9/sZcxr+gb7phjIgveiwmOFkRaaTlgU6Odi+gI3WCYe5W9S
         4CAi7HFvNUB0D9m2tXiOUnVGKUoFl1Jbe6D17Uqk2Lb5EV4/i00UXPPTDgR8D9aUfZvN
         4FMg==
X-Forwarded-Encrypted: i=1; AL+hErEtmK2j+1FZN0eECULr6Cl00/jV/s2q3p52WytgHas0YUfyoTKfwKsPFQHHEIJYqBfMO4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvSEL1gwQp+9dQrYoTtYpVHwsAK6p5boxj4SsHw0PrqMZYmn5Z
	sHu2UKapKVqXdrR9uK6Nydphvtd3JE/xcjQ7vDnCPtNr01ZoT7G0sdVgQCkWruBOQbx8U1ydOHp
	VFDVmXJ0m1QQnVRD7F9G7zFkV7l6o3wQxYw==
X-Gm-Gg: AZFdTZeC1tjjvvhi6XczIYY6ehmEqMNyBSO0j06mEiqsFmwl+W0jQiJ95kxwr10Qh04
	9twBLAXjyJ7lDRCedopoYg8wW5P5jyGZpjemFjDaOvG61q5Iw5r6E0vtc6LAXuctAPrlrGb78qv
	1dlg+cErm1R5ismm7g3GDE1AxlYbLp9zfu3Ca0isfCfgnskfk0p6WSYKhVvWvlhWWjyQxNJNt5f
	To2IdyexFC9gfaUfwoiGf+gDa42OzWzaRAsDDQiiOdrAfnW362dgLDK3itt/r0/dIxk4LIdjn53
	E8wLbjOfnDnn0pph4hwT4UVy6Ea1msA+iQpX4y3kPFxbyXY3WfeGf53DG+r0kQMdK4aiQsOgRkD
	dHlIh/p51mvDmrmjFX6bfbW0oeY5ecddoz9Vy4JPMHfyq95GOLdQFPqrVfIsphvtTclNbPKx2Ia
	8ua9U0qSd+CA8Z8Y1oz0Tc6eBePoskZdkoeqkn151vMb/6hdi674vuLyAPim/w+iTX/9mNcUQS3
	Xm2UMosYq0OeA==
X-Received: by 2002:a17:902:c943:b0:2f1:7ce0:9f41 with SMTP id
 d9443c01a7336-2f772374c69mr216032705ad.35.1798649153097; Wed, 30 Dec 2026
 08:45:53 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
 <AAA9778E-0D22-46C9-8F37-5E912909AB44@gmail.com> <CACP9AfdrrytU2M9dPjwNKBg=012ECAq+BUyDrxiFOdkFVvBx3A@mail.gmail.com>
In-Reply-To: <CACP9AfdrrytU2M9dPjwNKBg=012ECAq+BUyDrxiFOdkFVvBx3A@mail.gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 11:45:42 -0500
X-Gm-Features: Aa3M54qIiM-ypqXhlmLJXEokdo3_50j9Jm6l3p96XVnAwgFIHTj_rlHxZazPmM0
Message-ID: <CALnO6CARipt-ktCJX8=zE+5nqEo4DtQm_FZG7u9FjY=-F4q0+w@mail.gmail.com>
Subject: Re: [PATCH 0/3] pathspec: index literal pathspecs for dir, tree-walk,
 ls-tree, and ls-files
To: Silvio Ney <sneycampos@gmail.com>
Cc: Silvio Ney via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Silvio,

On Wed, Dec 30, 2026 at 10:39=E2=80=AFAM Silvio Ney <sneycampos@gmail.com> =
wrote:
>
> On Wed, Dec 30, 2026 at 09:16:09AM -0500, Ben Knoble wrote:
> > In 2/3 you wrote the trailing // can't be normalized; I didn't totally
> > follow that restriction? I reread the pathspec glossary entry and
> > couldn't figure out what a trailing double-slash had to do with anythin=
g :/
>
> That comes from init_pathspec_item() in pathspec.c, not the glossary.
> Normally paths go through prefix_path_gently(), which collapses
> duplicate slashes, but :(top) and :(prefix:N) copy the string verbatim
> with xstrdup().  So ":(top)b//" reaches the matchers as "b//", which
> does not match "b/c" in the linear matcher (unlike "b/").
>
> Since the literal index strips at most one trailing '/' to form a key,
> we fall back to the linear matcher when an item ends in "//" so that
> behavior stays unchanged.  I should mention init_pathspec_item()
> directly in the comment and commit message.

Sorry, I'm still having a hard time understanding how pathspecs ending
in // are special, but I think I understand you to mean that

=E2=80=A2 b// matches different results from b/ as a pathspec
=E2=80=A2 the implementation of your literal-pathspec hashmap would normall=
y
strip one of the //, so it needs to treat those separately

?

Anyway, the first item doesn't hold up for me:

    diff =3D(git ls-files t/) =3D(git ls-files t//)

(Zsh syntax; use <(git=E2=80=A6) in Bash) exits successfully with no diff.

So I'm still confused ;)

> > 800 lines of non-test code for this special case? Did you have
> > real-world workflows in mind that trip over this, or is it fairly synth=
etic?
> >
> > I'm wondering if it's worth the maintenance cost if very few
> > invocations pass so many pathspecs.
>
> The cover letter only benchmarked ls-files/ls-tree/log, which made it
> look narrower than it is.  Patch 1/3 speeds up do_match_pathspec() and
> ce_path_match(), so it also covers commands invoked with
> --pathspec-from-file or --literal-pathspecs such as add, diff, status,
> restore, reset, rm, and stash.

Ok, so it covers many more commands, cool.

> In practice, IDE integrations and staging tools hit this with hundreds
> or thousands of literal paths at once: VS Code's git extension chunks up
> to 30KB of paths per `--literal-pathspecs {add,rm,clean,reset,restore}`
> call (and its agent host stages changed files into a temporary index via
> `GIT_LITERAL_PATHSPECS=3D1 git add -A --pathspec-from-file=3D...`), and
> lint-staged pipes all modified/formatted files into
> `git add --pathspec-from-file=3D- --pathspec-file-nul` and `git diff --`.
> On large repos, even a few hundred to a couple thousand paths makes
> O(cache_nr * ps->nr) noticeable.

Ah, so there is a real case! Worth mentioning that in the cover letter
and patches, I think.

> Still, ~800 lines is a lot to carry for a fast path, especially with a
> custom open-addressing table, inline hashing, and length bitmasks.  If
> the problem itself is worth solving, I can slim it down by reusing
> hashmap/strmap and dropping the micro-optimizations, or start with just
> the dir.c / ce_path_match() path if the tree-walk ancestor table isn't
> worth its complexity.

I didn't (and probably won't) take a close look at the code, but I'd
definitely avoid re-inventing hashmap code in favor of reusing
existing code unless we simply can't make this work otherwise.

One other thing: I've just realized I have a hard time reading the
performance table. Partly it's the line-wrapping, but I think partly
it's that some of the annotations aren't really explained (what is
"ls-files 10k miss" for example?). Some formatting + a legend might be
helpful there ;)

--=20
D. Ben Knoble
