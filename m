Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639888;
	b=lOtKN2Fi5ExcQ+HM0YSKnBD4kMdSX00CmBpTJjd9vynXl1cQLOBwrrBHMpUEhI/BlYmb
	 WMOen6monMOtpnsW5HrrC3P64ZINM++daQiVCbsR7waTmlv3aha8HTBnQ8Uxtwt5J+uqh
	 nvWE8K17VEw6GvvOU0oLfC5D8IraYD5gNTN39c+Y5n/6elPuTKrrOWa6O9KszrwF3yiL5
	 tBpi2BYUtzdcNuGF8R5Yd2jcxJzTliBWAanBkR5S7m+0y9Fp1jYKIMS9TA9cprN3fnBAk
	 Px8Mga/IZKBGDS3SJG9hNTirq7PjwibLzmnk28roW1rlbg5sXOA/CqWSg2MBsDn/sSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MrB2bMlo3Y29C4Hl9HT6bvwORkMkIxrfpzqAZGWitXY=;
	b=R5iiq/fVrgkm56+ig+bECRLhIW5+BpeozvKWP6OmPnpRXYZ5vOxkNwp/iJTCn5qSoy3w
	 +thU4DGDU85dOnowNI0Tvy/aq4WcqLptbA7iqeg/t0IngEaFCXfrDP/3a0OzTWXcjKtJM
	 gEK98EnQasFdWIT9sEPL6Rcc9sXdNTG8+pArLxTakA5eXW8ExQHpCabwd6Z7aHEBNl7OY
	 kk6zFxblVWqHO/CBv/0J2nNu1WhuQzfQGfVVTs+qsycpTX2JuA4f3L77Wfqza7Ant12pc
	 xQcyW8AhF3TAadCKWVwCAT8v9WPp3uHOCDRcbXb0oqdlyGsi7omYL0OUBhW4uoZz7mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAfXUN1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA84606A335
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA84606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAfXUN1G
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso2149508a12.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 02:38:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639887; cv=none;
        d=google.com; s=arc-20260327;
        b=hCYdu0zFI3LUIXDQWOT9WWUe07FCl7nrQIL6CzJAe4IihBQY8AUiyQS4akxfhYNhIW
         vpozLMj2t6goUbHF+toSrxW/S7EKMTnkOiJa5EVpKkR6fFToFTjGg+45nsLr0rtynfWI
         MxBCCROlJHZQtgQt5cZavbjIDfNRhOyCSt7sLx+Scb29PrcYu1cs0d3k1s0RndOTbkUY
         B+cRY+XavaT93Lp5w6EXYnwABZRJZy+CPwnJUlHjb4+yepgzBAG9Z7C6IeisgU4SMVQr
         /LRnX2eEhCENaYfEaPvEF6yPE7O4hKd0ouQUP8hGAh9UgL5Tl5fIA1EyfpnWsa2SML/G
         rEEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MrB2bMlo3Y29C4Hl9HT6bvwORkMkIxrfpzqAZGWitXY=;
        fh=6NXsaiVRhisD/tO4G5Z22A/rwgRQzGLQPSyHWOf7/Yo=;
        b=DCFXAd1ZKX5QPNiA/W1EAA9QxVJGQujunbK7sLiHfBDqUlXhsyzUj8OqiGzV6I7/yb
         bm8ZVLaDQoXfA6z0ZDgxVzRQ4T8UAljg2vYsjwtG8DtFen28lpJJrvBtSAO6QgpcHwxa
         xJ/hD3bstfD7aEVUj7+gELmunAcR5729/7YaVpoSHnRnWvw7EL9tKRKT8H7vj3069D+W
         uIe2FKXQ4JvUJJhwNg+0iTXdpXmona0J/eELz+51zBPdOv5T2VhOFe7zL7TKL1cHwMJq
         edc9MMd+9iUcNnIRhKodQsDmBPTJy1qLfyyAns3PZochi64s1oTPUO9B+xD9ZTy3lxq7
         /dhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639887; x=1797244687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MrB2bMlo3Y29C4Hl9HT6bvwORkMkIxrfpzqAZGWitXY=;
        b=lAfXUN1GI3dhTwIAgPWbnzedKYba942LZGPdB+xZc8MUc083hZCzWH7VmXtfua7XwL
         zVcOK6HOCpAu/ftk6D2lWXc2yDDIOa8dSLkzPK1/NkYsCxLlXq6+IaaaagL7ioLM0JjD
         Yk1ufA8ohN6hxa07rLzcxptj89UDcCBpltZ75qMWT6gKE6bZAutofk0iNUlClmfK/WbJ
         HxP7Bt6zAMq81fabYvjttqGxc4g0R0NsXqgRDgll3pA0V6AhyeQZmlM/QDXzrZuovogp
         36sB1M72KV92rBLrEIejsXaxsn3Iy6iJTLgH6v+HrUGT7o7oltRlfSk7usGx02odENGQ
         fZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639887; x=1797244687;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrB2bMlo3Y29C4Hl9HT6bvwORkMkIxrfpzqAZGWitXY=;
        b=Dg/CSNY0Imns80QN/6S8lpuDynGra7tie2vjkpC6acgP+t+RKvXVLX/bMN0MX8BP3l
         PfVVtftL6dks+7ZSYXwf7/Q3ETVtdp/XOsaz0oQA8ABpqy0PmlktANTeLDbuHL2UG5KJ
         IwgYwohzJYOmZmtZKVHR/WXghWi+LGYdI43N1c26FITjpDJqzvr830XsGTFWnLdTVW/p
         /OEHpd2CcfYz3Z8VSSSSGLdafgIGRmbYrfdx4J9gOzLN+ZCfQCtUzwlGrRIGkfxiFFUq
         szt/GSRayfm+E5Z1a/AODBBzvqsFRd7tZiYrXUwjab0zM+QzJ6QxstBxOA90b9Uw78NC
         MeyQ==
X-Forwarded-Encrypted: i=1; AL+hErFiZ7u6UbWWoshJalBDWYKqEYcF6bNYUjtv5Lp06X8noKuxT683HP/R9NPhMgnTmq4o1RY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nGSPP9xaWZi65DT2zBE376i/5cOfMumOl2Bf3y06GLk3s6Zk6
	A1WCHrvGg7LbqD+QKLdx7X4bx3XMei+rr9KE/hDa6g99Nfb6S/VI2pIA5TTZeDuCAiNiq154Ss5
	5lfKNbc18VY6SYmyumdzWAglROmYHAbc=
X-Gm-Gg: AZFdTZcAUc3KOjkjkQ+64ANT75q01pAvU4+nhzZr6XcPUhigcUXc8//e9W3uGnaIwIx
	DfOjyRbxzgGsUW3AjdWsklFsdnAen1OZBuiVmTFD7HIsAm94O2Mi+2YGbSVFRH3YUrs2UcWXiI2
	cg0TcURj63ZHN8jHKR7OTpl0qGDU7RrGdzeAvSUZv0+0TfSQqS/PXSyl1jfekzLBO0m3qcJzkUy
	dZR+w9PsZuMrAnHFmeGrB90kfpnlw5anxIfAkZ8lDa2fq5AJRjFsr9vwaNnOEOIYAbn/Kvs0Wab
	fxdFUvxT/hFs8xDPHJhvoIfn3ZV/3kZT7bisPNiKU4tBz2Yj1KujlYE/tEliNwUyOLm7xYkwLWB
	L1Rz2csspWBVmgFS3F9grgiioY3zKyh2JxAcV32Bei4Sk0TDksoNd53gyMkuA3YXULdETORY=
X-Received: by 2002:a05:6a20:c919:b0:3fa:b233:6e09 with SMTP id
 adf61e73a8af0-413f92b05e1mr9255359637.13.1796639887203; Mon, 07 Dec 2026
 02:38:07 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com> <aw7qu97ncV5Gifmh@pks.im>
In-Reply-To: <aw7qu97ncV5Gifmh@pks.im>
From: =?UTF-8?B?T251ciBHw7xuZMO8eg==?= <ogunduz@gmail.com>
Date: Mon, 7 Dec 2026 11:37:56 +0100
X-Gm-Features: Aa3M54o2satcTVQGRhmCMp4Y4R6uZmDO4BTNOSs9Es6iHXD5hOifnRX9xOLqwSw
Message-ID: <CAPT+ZcozA6FNTY8BOYtX28TRROZreOe=1Ai4uy6yvf=_8XLf=w@mail.gmail.com>
Subject: Re: [PATCH] blame: free the suspects slab at scoreboard teardown
To: Patrick Steinhardt <ps@pks.im>
Cc: =?UTF-8?Q?Onur_G=C3=BCnd=C3=BCz_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review, Patrick!

Indeed, the current caller sets up only one scoreboard per invocation,
so this is primarily a lifecycle issue for potential future callers.

I agree that moving the suspects slab into the scoreboard would be
cleaner. I've kept the smaller, symmetric cleanup for now and updated
the comment to make the handling of global state explicit.

The origins previously remained reachable through the global suspects
slab because the final blame entries' references were not released.
The slab itself does not hold a counted reference.

I couldn't find an existing plumbing command that exercises this
lifecycle multiple times in one process, so I've dropped the dedicated
test helper and regression test as suggested.

Thanks,
Onur

On Tue, Dec 1, 2026 at 4:41=E2=80=AFPM Patrick Steinhardt <ps@pks.im> wrote=
:
>
> On Thu, Nov 26, 2026 at 03:37:10AM +0000, Onur G=C3=BCnd=C3=BCz via GitGi=
tGadget wrote:
> > From: =3D?UTF-8?q?Onur=3D20G=3DC3=3DBCnd=3DC3=3DBCz?=3D <ogunduz@gmail.=
com>
> >
> > setup_scoreboard() initializes the file-static suspects slab each
> > time it runs, but cleanup_scoreboard() doesn't free the slab. A
> > second setup overwrites the pointer to the previous slab and leaks
> > its allocations.
> >
> > Clear the slab during cleanup. Each final blame entry holds a
> > reference to its origin, so release those references first:
> > blame_origin_decref() uses the slab to unlink an origin when its
> > reference count reaches zero.
> >
> > Add a regression test that sets up and cleans up two scoreboards
> > in one process. Without the fix, LeakSanitizer reports a leaked
> > slab; with the fix the test passes for both files and reftable.
>
> So this is a theoretical concern that cannot happen in practice because
> we never blame multiple times? Doesn't mean it's not worth fixing of
> course, also to help potential future users of this interface.
>
> > diff --git a/blame.c b/blame.c
> > index 126e232416..61e1a45650 100644
> > --- a/blame.c
> > +++ b/blame.c
> > @@ -2935,6 +2935,7 @@ void setup_blame_bloom_data(struct blame_scoreboa=
rd *sb)
> >
> >  void cleanup_scoreboard(struct blame_scoreboard *sb)
> >  {
> > +     clear_blame_suspects(&blame_suspects);
> >       free(sb->lineno);
> >       free(sb->final_buf);
> >       clear_prio_queue(&sb->commits);
>
> It's of course quite ugly that we clean up global state in a function
> that pretends to act on a passed-in parameter. So ideally, we'd make
> the blame suspects a member of the scoreboard so that we can fix its
> lifecycle.
>
> But that may be a bigger change, and seeing the symmetry between
> `setup_scoreboard()` and `cleanup_scoreboard` makes me feel a bit more
> generous towards the change.
>
> > diff --git a/blame.h b/blame.h
> > index 3b34be0e5c..75a910bb67 100644
> > --- a/blame.h
> > +++ b/blame.h
> > @@ -180,6 +180,7 @@ void init_scoreboard(struct blame_scoreboard *sb);
> >  void setup_scoreboard(struct blame_scoreboard *sb,
> >                     struct blame_origin **orig);
> >  void setup_blame_bloom_data(struct blame_scoreboard *sb);
> > +/* Release all entry and caller references to origins before clearing =
the slab. */
> >  void cleanup_scoreboard(struct blame_scoreboard *sb);
>
> I don't think this comment adds much. It might have made sense if it
> explicitly mentioned that we also release global state, but it doesn't.
>
> > diff --git a/builtin/blame.c b/builtin/blame.c
> > index 48d5251c6d..332795d18f 100644
> > --- a/builtin/blame.c
> > +++ b/builtin/blame.c
> > @@ -1323,6 +1323,7 @@ parse_done:
> >  cleanup:
> >       for (ent =3D sb.ent; ent; ) {
> >               struct blame_entry *e =3D ent->next;
> > +             blame_origin_decref(ent->suspect);
> >               free(ent);
> >               ent =3D e;
> >       }
>
> And I guess that these were previously held alive by the global blame
> suspects?
>
> > diff --git a/t/helper/test-repository.c b/t/helper/test-repository.c
> > index 9ba94cdffa..245253efbd 100644
> > --- a/t/helper/test-repository.c
> > +++ b/t/helper/test-repository.c
> > @@ -65,11 +67,41 @@ static void test_get_commit_tree_in_graph(const cha=
r *gitdir,
> >       repo_clear(&r);
> >  }
> >
> > +static void test_blame_scoreboard(const char *path)
> > +{
> > +     struct repository *repo =3D the_repository;
> > +
> > +     setup_git_directory(repo);
> > +     /* A second setup exposes leaks left by the first scoreboard. */
> > +     for (int i =3D 0; i < 2; i++) {
> > +             const char *args[] =3D { "blame", "HEAD", NULL };
> > +             struct blame_scoreboard sb;
> > +             struct blame_origin *origin;
> > +             struct rev_info revs;
> > +
> > +             repo_init_revisions(repo, &revs, NULL);
> > +             setup_revisions(ARRAY_SIZE(args) - 1, args, &revs, NULL);
> > +             init_scoreboard(&sb);
> > +             sb.repo =3D repo;
> > +             sb.revs =3D &revs;
> > +             sb.path =3D path;
> > +             setup_scoreboard(&sb, &origin);
> > +             blame_origin_decref(origin);
> > +             cleanup_scoreboard(&sb);
> > +             release_revisions(&revs);
> > +     }
> > +     repo_clear(repo);
> > +}
> > +
> >  int cmd__repository(int argc, const char **argv)
> >  {
> >       if (argc < 2)
> >               die("must have at least 2 arguments");
> > -     if (!strcmp(argv[1], "parse_commit_in_graph")) {
> > +     if (!strcmp(argv[1], "blame-scoreboard")) {
> > +             if (argc !=3D 3)
> > +                     die("usage: test-tool repository blame-scoreboard=
 <path>");
> > +             test_blame_scoreboard(argv[2]);
> > +     } else if (!strcmp(argv[1], "parse_commit_in_graph")) {
> >               struct object_id oid;
> >               if (argc < 5)
> >                       die("not enough arguments");
>
> Instead of adding another helper, can this maybe be turned into a proper
> unit test?
>
> Hmm, it does require some test setup. But now that we have an in-memory
> object database I wonder whether we can abuse that for our tests and
> create a repository that sits purely in memory. It would of course also
> require an in-memory refdb, but that's probably not all that hard to do.
>
> In any case, if we had that, then writing unit tests for specific
> repository functionality that doesn't require a worktree may become more
> feasible.
>
> That being said, it feels a bit like a stretch for this particular
> commit, as that likely requires a bunch of work. But I feel like the
> boilerplate added here just to exercise a memory leak is way too
> excessive. So ultimately, if we cannot trigger this via normal plumbing
> commands, I'd lean towards not having tests at all.
>
> Thanks!
>
> Patrick



--=20
Onur G=C3=BCnd=C3=BCz
