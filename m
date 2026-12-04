Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400385;
	b=OB0M0+Ihw4REnos8lJ8PkxKACmBsnE+5V1B0S5f04VpVuuzo+oGsDIWeVo/MehXl0fkR
	 1XdnJeGf0XNOIOT8PVnVmsN5ZUKKCYxrgWXx1M2XNir44AQLdguyW1NZ0vxduNtcFkGz7
	 xAaEKDgjysAJCGYIIYCuW2ctfitD2FBvUg5KInzIL58LI7r/jz76u4cUXHAibsz/Ydad/
	 PkV6BupkShJQz/9iZewj0U1Win6bUEuDKMumvKg0eemSMKnwnwsqDfm2JXNr5HqvjgJHU
	 5IaaTE2odBrZaamrf7OPLIAnFxDwKqttr39FbfuDTZITslbUokBPDlL69tv5pZXrHOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=h6T2DZZtKOygcTuo0njJX9PQyQKc/SQKIUKQ58YPxOU=;
	b=k4tOv+p8DI1C2RcQyZ03YMczfKKPCPQus+dq7p4/ah9BS0uNIwyK59fb8YexmsQ4rXD+
	 kLJPxJfk157qVVrq7m1uctU4g57UP9wJhTdTU/TvoWm3LN+9pdRNsBfP6vXghmkI6Wh00
	 +P3v+QENUGaCy4t3bExwj98fM8ocIai1cmC8KvjI+MU5UMfoneRA63AHKaS8y6YJIg3SC
	 QC5S7Dgnk0oXPn2m3DgrTK5Kzf/dXkdyCA4Bck3Z7OXwZxsojOk5npsIsvPllFZWr/mRg
	 26cXAh2+qnWskC8aDaJsgU1XwufPCrx9qVLKXP/2Cqvqi/m3WHVwa75GqkhDLaCUhTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boAziJ2g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673E2606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 16:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boAziJ2g
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0458cc9easo11974585ad.3
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 08:06:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400384; cv=none;
        d=google.com; s=arc-20260327;
        b=BisEhQKrCvDzdcEBOgttbGqDbrAN9KsAePWfVvfFVuNZmOogSz3qCiyepebyTjV6s3
         2V/jZgp54GoyQHTpiB97okj3mq8b5sG0+wrR83x1plyua1way6phD6Kw8yuXmXc+yzns
         MLB1CARS81UClOSD9tHCUE0m99NmDi+OL76qKtdqysi5VfZBeBsCccoMjW9vEH3wq0pF
         EOUmSinNEoZT4AOrk/7A8C6arAA3CqS4ujWiTILYShApG8/YAaWsZp/KwHTVqQJskg+f
         RMWLk4azAq149eGJSz/WbqLuyH8RvcMTcx102k/LLHp5t+WZXIEtadflQQFGEbBBrfTO
         H6OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h6T2DZZtKOygcTuo0njJX9PQyQKc/SQKIUKQ58YPxOU=;
        fh=RJFhw5x3n0bhzWNJF8sjHK33mZpQ+vkblQ4QxqYiDFc=;
        b=CsqE+q1fSAGkkKIjZ3hQ2O/A6g645vtdfpLiFwabTzgiXncT9yeIVVN4I8meczRJ01
         jCg3z1+xiavsJjZM3htHxwBDBe1HquvbQwWhcTpm+IccVnKCKZ7MX+kFG42IeabxAH4u
         BHDjv+Xyq5zYAtSwLds8nqy3ekWj+wWW3ZURZE/P3xRtsEd3wfV9M5GkGF7cXgvDKbAI
         A0bKLxA/CLZnEvdmcIZ6Vq3exRqFCnQaFKo8Y45cJjp3yijflFPhKi7258lrZldlx8AB
         OCNn6vw1KEiJXIfe2CkGpgine9G37PCxhRPok2S8lQ4QWWZXpWJx/rz31o7ScT1/HOLr
         vOOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400384; x=1797005184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h6T2DZZtKOygcTuo0njJX9PQyQKc/SQKIUKQ58YPxOU=;
        b=boAziJ2gfblWlEtU4jYsbNo5qKuIxNFckuhw8zuHYi6QFT0NHJxpd0D+TOHC8l3U/5
         YHzDiubNjfLLlWSUb2C0ED4OaL93araP0mQtDAtaCeXsSevYToTpMY/6nQbXHbyzlbJM
         WmRncnqhqNM42jlItaUXKb86Udq9x74kYz3rYSxhW+ho7lGQ21ymF4rBjqksERLMkCzi
         sGqT8gwSN8TzZk99yHYr3p+xf9/GJdjaXWIVYuX2MbHe+74sW9wDCb1PrTxv/IWfld/B
         1ABILJQ+PFfz+hTIEOoWJJ6cTlNwZBEl2mxFkYovKK4sRLUxkrGLh0BabjLOCr6WfGYW
         81uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400384; x=1797005184;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6T2DZZtKOygcTuo0njJX9PQyQKc/SQKIUKQ58YPxOU=;
        b=XQPo7JQ/PtjNBpkDLuLv5R7BmyfWgz/BOzS3RqY5+7wTokQY5uxHJvy3vrgGeAYG+6
         48GlzO4XTpsNmeopPW93r6OlZXHy6yY8X/KeHI5NUo+3+wfYZg2FQBvfaH0wHC/6Dojc
         uV79a9egPsFcSrUSp/TejmO5PEQrGQyfvmxUGidC5SRWjb3JukiHBVIIjlJIoI+G7Z7y
         digJl9Oxg1TtcWV5m8jLy8hwedXQXWyz/oUgnDD+8iRMZgKr72qGRoUMfz5uqP5RJ7u9
         V14U1bGUrPLED82cmmhPNsVCHbIyPm6/zf4AX/kkXddUt4z84nDVF2BilNkhtPSVvlKO
         ndng==
X-Gm-Message-State: AB4q+uFZ685RhamfzTZqyLaDt9zIKt6ISQ4YPmWwMrW+i6o4eS8Oufc1
	RIXh80KxJxvzCY00+l/BMfjmte5wgXtoeFeRH0sIFoZ34XlKtDh1x072SHwNwbhn6l72rDVaO5T
	T/FlZG8MZ6kWC61HkWdAiE4nByTkB4xs=
X-Gm-Gg: AZFdTZcLBCUa7eO85el43vCpeGBTU/0tVlA7Ol9BGZXWXcypqccGfnpTz/36AFQCILM
	Mu60vJVcLOfDoOuPLtUglnRqzQNtdMgVqKqbCl5NC7G9dMY1U2Mh8lCwkN3D4IfwMFxUwjQkWs9
	7U2xOj4u+Q8c3a5dFOJ3k63c/1xonL7cT4wg4LHxoQlz0XDaZEEw7rO6Ftlj0K4QBqrjZ7mipTw
	q6mYw/JmiW/xNZOHg8lL6i6nvUIYXEt9Jae3TUt54f9ba9KqRmpEioXibpBd9+PWHUtfWLYe3lh
	qU/lcmHnSkUzL8MQoaCqgc7TOI0bfdW5TR7+icIfyedwAJX+fkUD1dbA/NYUJywQQJJysYNQxuQ
	2AJ200PwBu9SGL/AXw8pu637NZ74F2sLQoM88BVzDe/+yVoNIug1vil4pGlIEjyN4CP+GFyA/w/
	cLcOC0oBGT0EuSbfIulHKHieOS/11dGux+9h5Dw0dRykPXemHNEA/bR7r05a0HIGYZHSDSI+WFN
	KBHf/NE2jw4XQ==
X-Received: by 2002:a17:902:f54b:b0:2f1:8e40:72bd with SMTP id
 d9443c01a7336-2f1ba227a9amr26401685ad.53.1796400384352; Fri, 04 Dec 2026
 08:06:24 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2515.git.git.1796377873326.gitgitgadget@gmail.com>
In-Reply-To: <pull.2515.git.git.1796377873326.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Fri, 4 Dec 2026 11:06:12 -0500
X-Gm-Features: Aa3M54q6I0K4Sq0XCNGyqt_8WZW3cRxwIr6CvltiraGj679cryYma-oEYoied50
Message-ID: <CALnO6CCv6vUGnPYjtW0N_i4E9dCewmBDy59cred7kzdfb=Nu9w@mail.gmail.com>
Subject: Re: [PATCH] history: squash a branch whose base has moved on
To: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Phillip Wood <phillip.wood123@gmail.com>, 
	Patrick Steinhardt <ps@pks.im>, Harald Nordgren <haraldnordgren@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Harald,

On Fri, Dec 4, 2026 at 4:51=E2=80=AFAM Harald Nordgren via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> "git history squash origin/main..HEAD" fails with "the revision range
> is empty" once a fetch has brought new commits into origin/main, even
> though "git rev-list origin/main..HEAD" still lists the commits on the
> branch. The squash only goes through when the range is spelled as
> "$(git merge-base origin/main HEAD)..HEAD".
>
> The range is walked with --ancestry-path, which keeps only the
> descendants of <base> so that a side branch that forked before <base>
> and was merged later is left out. Commits on a branch that forked from
> an ancestor of <base> are not its descendants, so none of them are
> kept.

Ok, this part makes sense: with --ancestry-path and the report I gave,
we'd get an empty range (since "origin..D" selects C and D, but
ancestry-path removes them as non-ancestors/non-descendants of
origin). I don't know that I understand why we use --ancestry-path,
though (see below) the <base>..<tip> special-casing might have
something to do with it? I see Patrick suggested that in the original
discussion to avoid commits not descended from <base>, which leads
directly to the feedback I gave, I suppose.

> Treat <base> as the commit where <tip> forked from it, so that both
> spellings squash the same commits.

This part I'm not following so much: are you saying that, given
"origin..HEAD" (for example), we should resolve that to the merge-base
version instead? I suppose that makes sense from an implementation
perspective, perhaps.

> A <base> that is an ancestor of
> <tip> is its own fork point and such a range is squashed as before.

Right, we shouldn't break the existing code.

I'll admit I'm not terribly familiar with the revision walk machinery,
but this all feels like quite a lot of mechanism for a (somewhat)
simple policy. To me, "git history squash" should take a revision
range (=3D set of commits) and:

=E2=80=A2 check that the set of commits is connected, has one "bottom
[ancestor] commit", and one [descendant] tip; and
=E2=80=A2 collapse the set down to one commit, applying on the bottom's par=
ent.

Just going by the docs, I see some nods in this direction, although I
find it a bit strange in retrospect that the docs use terms "above"
and "below" (which I don't think we often use elsewhere when
describing commit topology---none of the occurrences in git-log(1) are
about commit ordering that I can see).

I can see how the current behavior is implied by

> The  range  is  given in the usual <base>..<tip> form, where <base> is
> the commit just below the oldest commit to squash.

but that really does exclude the reported case, and doesn't match with
how I think of the set of commits referred to by <base>..<tip> in
general. In fact, we accept commands like

     git history squash ^origin HEAD

too, so I don't see why the docs or implementation seem to want to
give special weight to <base>.

I'd be happy to learn what I'm missing! Maybe our implementation is
pretty close to the bullets I described above already, in which case
with the bugfix + some doc changes we're in better shape. But right
now it seems like we're doing a lot of work to treat <base> specially,
when I think we should either

=E2=80=A2 Let folks use (some parts of) the revision range machinery to
specify the set of commits however they want, and let Git figure out
the what the bottom + parent of new commit is, or
=E2=80=A2 Make the interface more explicit, like "git history squash <base>
<tip>" or something.

I think the former is more convenient, personally.

>
> Reported-by: D. Ben Knoble <ben.knoble@gmail.com>
> Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
> ---
>     history: squash a branch whose base has moved on
>
>     Fix git history squash origin/main..HEAD failing with "the revision
>     range is empty" after a fetch has moved origin/main past the commit t=
he
>     branch forked from.
>
>     Reported in
>     https://lore.kernel.org/git/CALnO6CCOyVX_Setv4fy3sUnccQn889dHhUa=3DNy=
oOLyXbe768XA@mail.gmail.com/
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-251=
5%2FHaraldNordgren%2Fhistory-squash-diverged-base-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2515/H=
araldNordgren/history-squash-diverged-base-v1
> Pull-Request: https://github.com/git/git/pull/2515
>
>  Documentation/git-history.adoc |  5 +++-
>  builtin/history.c              | 50 +++++++++++++++++++++++++++++++---
>  t/t3455-history-squash.sh      | 26 ++++++++++++++++++
>  3 files changed, 76 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/git-history.adoc b/Documentation/git-history.a=
doc
> index 1fcc30150a..291920d61b 100644
> --- a/Documentation/git-history.adoc
> +++ b/Documentation/git-history.adoc
> @@ -128,7 +128,10 @@ The range is given in the usual `<base>..<tip>` form=
, where _<base>_ is
>  the commit just below the oldest commit to squash. For example, `git
>  history squash HEAD~3..HEAD` folds the three most recent commits into
>  one, and `git history squash HEAD~5..HEAD~2` squashes an interior range
> -while leaving the two newest commits in place. Several revisions may be
> +while leaving the two newest commits in place. _<base>_ may also be a
> +branch that has gained commits since _<tip>_ forked from it, so `git
> +history squash origin/main..HEAD` folds the commits made since the fork
> +even after a fetch has updated `origin/main`. Several revisions may be
>  given, for example `HEAD~3..HEAD ^topic` to additionally exclude what is
>  already on `topic`. Rev-list options may also be given, but any that wou=
ld
>  change how the range is walked are overridden with a warning.

In other words, I think we should try to simplify this paragraph and
the implementation (if possible): it shouldn't be necessary to explain
that a range r1..r2 works to select the commits on r2 but not r1 ;)

> diff --git a/builtin/history.c b/builtin/history.c
> index 43ba76f5a1..c848526368 100644
> --- a/builtin/history.c
> +++ b/builtin/history.c
> @@ -1318,10 +1318,42 @@ static int build_squash_message(struct repository=
 *repo,
>                                 const struct strbuf *todo_buf,
>                                 struct strbuf *out);
>
> +/*
> + * The walk keeps only the descendants of its bottom commits, and <base>=
 has
> + * none in the range when the tip forked from one of its ancestors. Also=
 walk
> + * from the merge bases of <base> and each tip so that such a range is n=
ot
> + * empty.
> + */
> +static int add_merge_base_bottoms(struct repository *repo,
> +                                 struct rev_info *revs,
> +                                 struct commit *base)
> +{
> +       for (size_t i =3D 0; i < revs->cmdline.nr; i++) {
> +               struct rev_cmdline_entry *arg =3D &revs->cmdline.rev[i];
> +               struct commit_list *merge_bases =3D NULL;
> +               struct commit *tip;
> +
> +               if (arg->flags & UNINTERESTING)
> +                       continue;
> +               tip =3D lookup_commit_reference_gently(repo, &arg->item->=
oid, 1);
> +               if (!tip)
> +                       continue;
> +               if (repo_get_merge_bases(repo, base, tip, &merge_bases) <=
 0)
> +                       return -1;
> +               for (struct commit_list *p =3D merge_bases; p; p =3D p->n=
ext)
> +                       commit_list_insert(p->item,
> +                                          &revs->ancestry_path_bottoms);
> +               commit_list_free(merge_bases);
> +       }
> +       return 0;
> +}
> +
>  static int setup_squash_revisions(struct repository *repo,
>                                   int argc, const char **argv,
>                                   struct rev_info *revs)
>  {
> +       bool has_base =3D false;
> +
>         repo_init_revisions(repo, revs, NULL);
>         revs->reverse =3D 1;
>         revs->topo_order =3D 1;
> @@ -1357,11 +1389,21 @@ static int setup_squash_revisions(struct reposito=
ry *repo,
>          * something, as in "<base>..<tip>". A revision range with no suc=
h
>          * bottom commit cannot be squashed.
>          */
> -       for (size_t i =3D 0; i < revs->cmdline.nr; i++)
> -               if (revs->cmdline.rev[i].flags & BOTTOM)
> -                       return 0;
> +       for (size_t i =3D 0; i < revs->cmdline.nr; i++) {
> +               struct rev_cmdline_entry *arg =3D &revs->cmdline.rev[i];
> +               struct commit *base;
>
> -       return error(_("not a '<base>..<tip>' revision range"));
> +               if (!(arg->flags & BOTTOM))
> +                       continue;
> +               has_base =3D true;
> +               base =3D lookup_commit_reference_gently(repo, &arg->item-=
>oid, 1);
> +               if (base && add_merge_base_bottoms(repo, revs, base) < 0)
> +                       return -1;
> +       }
> +       if (!has_base)
> +               return error(_("not a '<base>..<tip>' revision range"));
> +
> +       return 0;
>  }
>
>  /*
> diff --git a/t/t3455-history-squash.sh b/t/t3455-history-squash.sh
> index 237afdfa26..643d005984 100755
> --- a/t/t3455-history-squash.sh
> +++ b/t/t3455-history-squash.sh
> @@ -264,6 +264,32 @@ test_expect_success 'squashes when the base is the r=
oot commit' '
>         test "$tip_tree" =3D "$(git rev-parse HEAD^{tree})"
>  '
>
> +test_expect_success 'squashes onto the fork point when the base has move=
d on' '
> +       test_when_finished "rm -rf upstream downstream" &&
> +       git init upstream &&
> +       (
> +               cd upstream &&
> +               test_commit base
> +       ) &&
> +       git clone --single-branch upstream downstream &&
> +       (
> +               cd upstream &&
> +               test_commit upstream-moved
> +       ) &&
> +       (
> +               cd downstream &&
> +               test_commit one &&
> +               test_commit two &&
> +               git fetch &&
> +               git history squash --no-edit origin..HEAD &&
> +               check_log_subjects HEAD <<-\EOF &&
> +               one
> +               base
> +               EOF
> +               test_cmp_rev two^{tree} HEAD^{tree}
> +       )
> +'
> +
>  test_expect_success 'squashing a mix of fixups' '
>         git reset --hard three &&
>         echo fix >file &&
>
> base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
> --
> gitgitgadget



--=20
D. Ben Knoble
