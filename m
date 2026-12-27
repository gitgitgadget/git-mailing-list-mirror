Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374915;
	b=T3huDOp6xhUsnkgx4PoEiU9fu2Mq8eKdkh3rk+Ik4YUtad9JB4WYzJqcxkyvacEGt1+v
	 rUU4FUjpIQeu6dDo5K9eH2n5UOQH4ipyxDGwl5r6VywwIX7e86/iXMnR68YejJR6B3z3x
	 SFEIemEthQk/+v9qULvite8svbBbL8JPKh4EbPu8t9GKKNYqGvuWVtGD8w/J/kiTMogSF
	 pOuayRXrUqpaWGv9Cm8WWJq7OaGViIT7o02rL02bPkmBvmqzLu/fKsMBx5ZwuN5Q+NAli
	 CD6TEEpg1yPSjQvmUscHHTZcBVNHwVHASUpjSDMc5IkF2AsXa+OLSa3x7Afh2fuW0sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OstRp3BqT95EGrxrhKHFpJyI+tgxQITwEXG47JoaGYY=;
	b=NqE970nusdi24eLErIxCZzRwCnPAot+gJih41OS30pemTPcaqvuRQ1M2tKA4iUzRqGFj
	 4uMuaTol95Vre4uZOBdnDYubVlFUvT5r5KfFbegdLeQQM8+6yODbMG4riZ6/GAuaxJ45R
	 0zmHUwxitWa0bzhYhDpJ0vBcpFHCBZpUAWJeSHFFvOQ3B7jO7YfTrZZ2tFp9DkS+6AkGc
	 PzDd8seOgLJnKg3J0kOSDEWbNh4IibrlprvxjDIyWc83/Gfzwr1xBEoJmgJCurRKiP6VD
	 I8kH9CxNsMm6k2nQGN87A/uQqECllYiWwuitIQlkqJp8ieSyzgcYpxXXw/ige74aixA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8+jV+Yc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C34606A322
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8+jV+Yc
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9247e3a4c23so32654466d6.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798374914; cv=none;
        d=google.com; s=arc-20260327;
        b=YmnYT3+ne+EhmwPiTODp1CtZWcxeg4vJUJGUpW/boy3PKGssoW3y+GmkdJ5m3MJg0L
         KgSzrZSa7ISjIYre/AY+m7DlJB0kyVHFcfFMDdkfq4X7sHWDB1ObVsk2i/shPcsobw44
         cra2g1UwbEevuAwDLHnmBuDyVI/sqLdnMlKg8EIqbHWBmAs2E48D30m46+QvxDwxLMUN
         ccWdVAKHy5sS/gKZJLnCrB6PAyeUsYfOmugfQsiLhLrtQhwq4fZoheE+IYLrri9WoN6e
         7JTWkHgEUwM9w/wN+IXa0A+EfQP4XvwAIuzF9O/yNb9hZwbQg1qgVeg8IQCM3jYawo3o
         NSyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OstRp3BqT95EGrxrhKHFpJyI+tgxQITwEXG47JoaGYY=;
        fh=BS/KpLKMo61eDwqdjsS0BQtxKHQVQ8Ba117DnMkzi1M=;
        b=ay+UODCynEp5UxANCU+pUfEN6vIOFGv6ZcJm8DjJD7xSsOUV+2n38VXJ9ozQxvJVF0
         XgI37B037eW3Bl2arCgDmuj0OnHoZGrIUW3EWKzDlyB6FEqCjLB5so0lvNAr0rltmceQ
         21kY4ckgoo6H3lXk1LK7BsW5aTxn5YqmDhfDyN+IhFOj6uaKlINty++CE6i9e4e9/pNN
         BuDGk/wCQ/byrbbaLIqeiNlDrEWP5UxJbXdGCmHSS4al56/Ni0ymJvakhJaGc9Uldo5I
         wueDu62OI8EIQ2/4p+yfYPKLJ+1L2ACnw769VsW4XZeW1OoDZzfAEMGkyP5GOsCKUlGE
         rB+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374914; x=1798979714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OstRp3BqT95EGrxrhKHFpJyI+tgxQITwEXG47JoaGYY=;
        b=m8+jV+Yco5DELQOKoO5oxhUE8w3H1mYB/tnJg0KQS8xbyIRo4ZEe/d9INNuX5k1Ypq
         MdaModwiNNQ2+wqc7teaHFggZSERCbMUIqKR1qNZzVElRIfyvENpy3z3tqYAgkKUijk6
         6lH2UM0/e6C3Cl30KdzmxDAP3NChaMJL6XVXPaklGyVJ8cAYHRU870cPPvul1CtC4uaU
         JjBNnU9Gc3BS46H3xU1Prj8af93/yrpcxrG1uFET1MrlWu21KYFlAxfK7B0gWKgr+Tgt
         dy20LA4el5aRIK8a5BbwpaAUcdWbCiZQ9p1bEooIR/EHAAVeR7T0xk0jhCg7j9mMoAOx
         tbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374914; x=1798979714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OstRp3BqT95EGrxrhKHFpJyI+tgxQITwEXG47JoaGYY=;
        b=SmONGz84m+82xD8JQ9AD8bh9ax62CeE40OZklX/CxxgO1MZjfYfRNkVMay4vW0S13Q
         Jhj/3JFaF5N8ADkcQcwgtttMNHcWlNw1UILeUxqrSQbZ34diSLtVRwCB1rSiHAOsfO24
         +SjTube08pDNfDi/C2ih01YFUlu/2Lbduk0Yt+ADQleX4rtCNk6MhnA9HmUyxo4fK+2e
         tna00MfOJbpcgIlgCuhw7mdTCzbiSE9sv405or8I+72aGuHIqxhpQ4G0g0yto2FjsIOF
         KS6/09Khq53I44Y1PYLqL0i31WmJFR0+BTRX+PKdP23y5DE50PLAAVx8VXS8Ip5AV7Hx
         pM7w==
X-Forwarded-Encrypted: i=1; AL+hErEdlTsozBxMpF1OtQvyxf09Jm6aQecg0wksXJub4Ziz9bCrv7jLtdehG59Kj4gbaDhlouU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs7ZVhpOVoMFt3Tl5DCPD8bEJNLkukXX1JfpfmIbxV1iYDG/3N
	fv1yk7tJ638L5Np3/UmuzTVSA0C3FsPJL9w4A+cKsazDYlL/xyseTJozlKSmclLvP8M6UR+Xy03
	Jvucg3y9+wIscAu3GaSoWVD/tuHMbm6s=
X-Gm-Gg: AZFdTZd7fBgM+wtMQZhUT+bG637aTAYi188/PleoSmnAf6Tt2GrYDQSlibKQwH46LcC
	3i99/aRvAjwDdVvo5jEm+1cYzpcov6sVTiFtQGs2lERQ10r5AV1weYOGcN9Rehdse0sf+J48DOp
	wk0AwOjpXQcRNV2PxVM5F0oVoOXvzlLBFgro2s/+GeBsonMUvtIu5y3D7Ht/qvo+E19ueZu90W1
	18i2bjysbRRSoF6NB9PHE2hdrqZIlhwF7q1RB5ZkTzgiNe5LwFxDfD5TfV9MG9KvzfBdT6piWok
	PoXqBI/bt+i/gW2qXXGiQY9Qi5lVB73nALbiwQLH4j7eY1uPF+r/zkEDRlsWBS99fWGDtelACqh
	cYYKD8j3+stZ8xSXj8HzAfBRqnbFoFNtPvhMoYry8XZ594hRL/tRJCD6pbN/82RMofB1ctndRVX
	qBkFZ2tFeEeBguWlR+yMDjXA5Hrw7ZtzdNqE1HKFWSbnPi4yU=
X-Received: by 2002:ad4:5f8b:0:b0:91e:9d18:6a61 with SMTP id
 6a1803df08f44-9249fb79725mr299738206d6.5.1798374914314; Sun, 27 Dec 2026
 04:35:14 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
 <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com> <39b747bd8163e43e56f3a45352d976ea195e8c6a.1797521669.git.gitgitgadget@gmail.com>
 <xmqqy09nrw5g.fsf@gitster.g>
In-Reply-To: <xmqqy09nrw5g.fsf@gitster.g>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Sun, 27 Dec 2026 21:35:02 +0900
X-Gm-Features: Aa3M54oke_HSP7Uj5rj0bW4AysKTV9hBqGz721xU_OcUiQVTy_srxzS9BdH5gOA
Message-ID: <CAF5D8-u5C7qVe4Kg6kEcLCU7NFc59fFXoJCYRJtU=kMiJFA9=g@mail.gmail.com>
Subject: Re: [PATCH v4 5/5] worktree repair: avoid breaking unrelated .git
 file and gitdir
To: Junio C Hamano <gitster@pobox.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Eric Sunshine <sunshine@sunshineco.com>, Caleb White <cdwhite3@pm.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 2:32=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
> >  t/t2406-worktree-repair.sh | 57 ++++++++++++++++++++---
> >  worktree.c                 | 95 +++++++++++++++++++++++++-------------
> >  2 files changed, 114 insertions(+), 38 deletions(-)
>
> > +     /* find the last separator */
> > +     while (dotgit_contents < id && !is_dir_sep(*(id - 1)))
> > +             id--;
> > +     if (id =3D=3D dotgit_contents || id =3D=3D id_end)
> > +             return 1;
> > +
> > +     prefix_end =3D id - 1;
> > +
> > +     /* skip repeated separators */
> > +     while (dotgit_contents < prefix_end && is_dir_sep(*(prefix_end - =
1)))
> > +             prefix_end--;
> > +
> > +     /* check for "/worktrees" */
> > +     if (prefix_end - dotgit_contents < prefixlen + 1 ||
> > +         strncmp(prefix_end - prefixlen, prefix, prefixlen) ||
> > +         !is_dir_sep(*(prefix_end - prefixlen - 1)))
> > +             return 1;
> > +
> > +     strbuf_add(worktree_id, id, id_end - id);
> > +     return 0;
> >  }
>
> The backward scan handles trailing and repeated separators cleanly
> without reading past the start of dotgit_contents.  However, it does not
> reject "." or ".." as the extracted worktree ID.
>
> Imagine a .git file contains "gitdir: /path/to/repo/.git/worktrees/..".
> get_worktree_id() extracts ".." and returns 0.  Then infer_backlink()
> formats ".git/worktrees/.." with repo_common_path_replace(), which
> leaves ".."  intact, and calls is_git_directory(".git/worktrees/..").
>
> Because ".git/worktrees/../HEAD", "objects", and "refs" resolve to the
> main repository's .git directory, is_git_directory() returns 1.
> repair_worktree_at_path() then resolves inferred_backlink to
> "/path/to/repo/.git" and calls write_worktree_linking_files(), which
> creates a stray gitdir file inside the main .git directory and rewrites
> the worktree's .git file to point directly at .git before
> repair_worktrees() runs.  Oops?

I investigated the cases involving `.` and `..` as worktree IDs.

These turned out to be pre-existing issues. With the original code,
`git worktree repair <path>` could incorrectly infer the Git directory
for a linked worktree when its `.git` file contained either `.` or `..` as
the worktree ID, resulting in an unintended `gitdir` file being created.

I think it makes more sense to address these cases as part of the
current patch series, since the existing changes provide a better
place to handle them, including the error handling. I'll add a
separate commit to address them.

I also found another pre-existing issue where `git worktree repair`
can leave duplicate `gitdir` files after repairing worktree links. I'll
include fixes for both issues in the updated patch series.

Thanks,
--=20
Yoichi NAKAYAMA
