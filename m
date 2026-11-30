Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046379;
	b=GK7pSsRp1WHtCndSvoLYhJe8WXFnj+j3lxfoTLgXcnPsE8xsmFEWgZlCF/+YL+l49ok5
	 +qmB3FhBtKDKHAwSlQxHViTrY31kexPPsBq7OqpuwmMIvrqYzFDzNolqF3cBRX8eychK4
	 sAZponWcWlBc30DGzRQnKaCQPtHcsy5CEsX4WXisK8JzyTa0+qRV/HWEf1X4mEtZ7q4zb
	 UPaFaEwmwIgw8q3tL/NbZT8nSZmXcySfYzJ5kVM5F1U9n219XFxsbHMNt8ayUgX3DPWjc
	 pcVNrpM6jg1HTI4ZuYDa2iJa/4N9U0y6DfoQhVK6GqsF6sCN0e7Vur5S9O7PGgDmsdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=VfEPHCzFwnGJT59/J8JFbaTHfx7D2GwGtyXksHspvPA=;
	b=4/Hha6Aim8jG0B/fEiVwnie2wBpzINs9VlL/JP0CjTRmAEZO8Jp/lQn9XGTlkTH0vNiG
	 0xatw5MVbpZHMKHcXi60OqrCTi7bK6eVc3fxw0v+4tBmLDacyG/oyTid8ss7rpL8wspYE
	 EVP2hgpoiSECiB4CJuEM3M67Yc60/6Ug3rnpBqzCOw4DVilvkhR5mfm3ZawGGZpd0+gKb
	 5EhTqxoZJCtqTc6q8cjk36Ier80FrXImhpKhzGCaASZsCwxbca+WDnVCi2LfcTtL2B9Qb
	 qQk2S8cBYx5VOUb4JfxpUJRO00lUASxCugF/i2YUm1tdNDdFzJwQyF4M0Hikfz2QqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sse8WnlM;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37963606A325
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37963606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sse8WnlM
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53639b8903bso128322221cf.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 05:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046378; x=1796651178; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VfEPHCzFwnGJT59/J8JFbaTHfx7D2GwGtyXksHspvPA=;
        b=Sse8WnlMrRG3dNcuafKMZkwaj6tYCDCPszpMc5Ih+Hw2uLHwJ0MAoBfXdzsLskRttt
         O+jrVho5lpm8DQiz15WdJo1M37gy6ruAgkgaeWjEQ3W3i+hqwo7O5+46YRBPCMVJ1kH4
         EhE18+0hZitcnmUpXibs9d5XMohzPvKffN+YSroVYWSiupadgALZW/XIVmihfg/4Nb1M
         fYcXiyFp6qxvqBXkMUv0cvhUolNe2gTjjufl+mfLVTLumYUNyFn4+qiT1rvGQGbFtD5S
         AuDGiyVWRlswe2hvUN3DHolau05bcSCVdKSUrumKmCQyQfVcBOXmpdYCV4ChK/6vSIEB
         kZ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046378; x=1796651178;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VfEPHCzFwnGJT59/J8JFbaTHfx7D2GwGtyXksHspvPA=;
        b=LirOUJxEZUgq9EGMKI+8SYF65mWotBO3IHf/DZhu32yjkHDLBXVu1CJ3/uYFGVZQ0m
         Z3hskYokdGvVr17RKdvX2PONbAO/Ijt8s1rCaFDJS6mw/hhFvDSnym1sJbbkR+BFXAqy
         3Xenc70/nrvnhbxP3eJWy3tFGqnGgDFFHow1ItuYWIrS9BnjAIn9wc/kOUDzvbS7wvWa
         UdJYis/RhZDwca514xPp2UNJk4oFhv94HqDsKKuUsFCM4rLudH02fFa/0I2DpQ72oXPk
         lCkFgfwG2bgXjGt4uI7s43GbwCts0OBp7bqQYAXbxtVD85Pcg+mWnfDSz7VYmotlrrmu
         kTUg==
X-Gm-Message-State: APuU4Z96ReGHSphncSPQwxfmz4Z7E2Nr9zxmb6jbc0yS9+8l7VZWi15H
	LtyuctPbyC6Ac6dN+yDtVQABsTRxUINZeTHICp/MhznVhDXUJg7BXS9WM0kNbK8Z
X-Gm-Gg: AZFdTZfxVKsAx/vknLPqVIZ6gW/VcThCLoL6HLjv9INON2LW/oyNqpWIY5pbFJNcB4D
	tM2wKrsucXDFoFKsjV/ZVYn0qN7gJdqj6zC/p+42H0TwsdfA6tv1193NoR8HGjTTNCemx3EL0NS
	qxVz+puK59GwRI3bJ+Q0p3PNgd2myfwNS8yBw8kAtBCvRhY2w7SYpgP0eKWo4vNaL8L21E3HoZn
	Sxx7npHW8hQ71Smwf02Zcr46oyjbZV/yNkUlBttmtcix49tykdDwsSG1YhH6jhzogt8AHTC2Ds1
	7F3Yg+A8/qz/sLgWLuB1zkg8e3NtvjDmpKt+kwrNn62cTOP7y4eruqcbO9AhPcjWGgKL8KpbYeq
	SmkEPJ7bG1fZPuzEigI9VbsU+7BkAKfMHylp6+/QMi1JEEQnna9NDi+VR0h4lRnnegCv5vd7KuK
	Ywzn29e9AGtSZZKtAsUt8u+BcJ5hJ6W/+h2kb6ww2RsG+fSIwdl1O9yq5QZ+T9ltr/C3lJIBj20
	aH9jkmwBzGLUXJrfALS31LH81lxuWmiKMrDnObZxTGyGo566Z82ZD1aT8FJpzmuU4LLfO42r0vO
	Bl+/GeZ6CwXznFK8iTnPXWSuXA+jaZ4=
X-Received: by 2002:a05:622a:178f:b0:535:16c4:7304 with SMTP id d75a77b69052e-55d769c7d2emr556130591cf.12.1796046377720;
        Mon, 30 Nov 2026 05:46:17 -0800 (PST)
Received: from [127.0.0.1] ([20.49.63.207])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2c6sm285397791cf.12.2026.11.30.05.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:17 -0800 (PST)
Message-Id: <pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 30 Nov 2026 13:46:09 +0000
Subject: [PATCH v17 0/7] fetch: avoid fetching every branch of a new remote in a shallow repo
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Matt Hunter <m@lfurio.us>,
    Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

In a shallow single-branch clone of a large repository, git remote add
upstream <url> sets up the default +refs/heads/*:refs/remotes/upstream/*
refspec. The next git fetch upstream then downloads every branch of that
remote, which defeats the point of a shallow clone.

This series lets a remote fetch only the branches that local branches track:

git remote add --limited-fetch upstream <url>
git fetch upstream main
git branch --set-upstream-to=upstream/main
git fetch upstream    # fetches only main from now on


What to fetch and where to store it are separate settings.
remote.<name>.fetchUpstreams says what to fetch, and
remote.<name>.fetchRefmap says where it is stored. --limited-fetch sets
both:

[remote "upstream"]
    url = <url>
    fetchRefmap = +refs/heads/*:refs/remotes/upstream/*
    fetchUpstreams = true


remote.<name>.fetchRefmap is the configured default for --refmap, the same
way remote.<name>.fetch is the default for the refspecs on the command line.
The command line overrides the configuration, and at the same level a
refspec's own destination wins over the refmap:

 * A refspec <src>:<dst> with non-empty <dst> on the command line is stored
   at <dst> only, with --refmap or with fetchRefmap.
 * A non-empty destination in remote.<name>.fetch is stored only there when
   the refmap comes from fetchRefmap.
 * --refmap on the command line replaces the destinations in
   remote.<name>.fetch. It now also works without refspecs on the command
   line, as long as the remote has something configured to fetch.

A refspec with an empty <dst>, which is what a bare <src> means, is stored
through the refmap. So this stores three branches under refs/remotes/cabal/:

[remote "cabal"]
    url = <url>
    fetch = master
    fetch = next
    fetch = seen
    fetchRefmap = +refs/heads/*:refs/remotes/cabal/*


In a shallow repository, git remote add turns --limited-fetch on by default.

Design notes:

 * A *@{upstream} entry in remote.<name>.fetch was considered for saying
   what to fetch. Released versions of Git die with "invalid refspec" on it,
   so a separate setting is used.
 * The opportunistic update through remote.<name>.fetch is unchanged. On an
   ordinary remote git fetch origin side:refs/heads/tmp still updates
   origin/side. On a remote that only has a fetchRefmap it stores only
   refs/heads/tmp.
 * Tags are followed when a fetch without command-line refspecs ends up
   storing refs, through a destination or through a refmap. --refmap="" and
   a refmap entry without a destination store nothing and follow no tags.
 * With --prefetch the refmap's destinations move under refs/prefetch/ like
   those in remote.<name>.fetch, and an empty refmap stays empty.
 * --prune only acts on destinations written in refspecs. With --refmap and
   no command-line refspecs it leaves the destinations in
   remote.<name>.fetch alone, and destinations that come from a refmap are
   not pruned.

Changes in v17:

 * A refmap entry without a destination, such as --refmap=refs/heads/main or
   --refmap=refs/heads/main:, no longer makes the fetch follow tags. Such
   entries are skipped, and the test now covers them together with
   --refmap="".
 * --prefetch no longer drops an empty --refmap or an empty fetchRefmap, so
   git fetch --prefetch --refmap= <remote> stores nothing again.
 * A fetch for a remote without a refmap no longer copies its unmapped refs
   for nothing.

Changes in v16:

 * Tags are now followed when a fetch without command-line refspecs stores
   refs through --refmap or fetchRefmap. --refmap="" stores nothing and no
   longer follows tags.
 * --refmap without command-line refspecs is rejected again when the remote
   has nothing configured to fetch, as with a bare URL.
 * --prune with --refmap and no command-line refspecs no longer prunes under
   the destinations in remote.<name>.fetch.
 * The --refmap docs and the first commit message now say that a refspec
   with non-empty <dst> is not mapped, and that commit message says "a later
   commit".

Changes in v15:

 * Added remote.<name>.fetchUpstreams to say explicitly that the upstreams
   of local branches are fetched, in addition to remote.<name>.fetch. A
   fetchRefmap alone no longer changes what is fetched.
 * A refspec with its own destination on the command line is no longer
   mapped through --refmap or fetchRefmap. This is a new first patch. A
   destination in remote.<name>.fetch is no longer mapped through
   fetchRefmap either.
 * --refmap now works without refspecs on the command line. This is a new
   second patch. It stores what remote.<name>.fetch fetches through the
   given refmap, and it overrides fetchRefmap.
 * Fixed git pull merging every tracked branch into the current one.
 * git remote add --limited-fetch now sets both fetchRefmap and
   fetchUpstreams.
 * Fixed a leftover remote.<name>.refmap in the --refmap docs.
 * Tests share helpers for repeated setup and checks, drop two steps that
   other tests cover, and the "does not fetch it twice" test now checks
   FETCH_HEAD.

Changes in v14:

 * Squashed the @{push} fix into "fetch: infer branches to fetch from a
   refmap-only remote", so the series no longer adds the bug in one patch
   and fixes it in a later one
 * Moved its test to t5586 using the refmap-only remote, so it no longer
   depends on --limited-fetch
 * Dropped the separate "remote: resolve @{push} through
   remote..fetchRefmap" commit

Changes in v13:

 * Added a new commit so @{push} resolves correctly for a --limited-fetch
   remote, falling back to remote.<name>.fetchRefmap the same way fetch
   already does when remote.<name>.fetch doesn't cover the branch being
   pushed.
 * Added a regression test to fetch: add remote.<name>.fetchRefmap covering
   a remote.<name>.fetch entry with an explicit destination, confirming it's
   stored in both that destination and the refmap's.

Changes in v12:

 * Renamed remote.<name>.refmap to remote.<name>.fetchRefmap throughout
   code, docs, and tests, so it reads unambiguously as fetch-only.
 * Added the missing code path in get_ref_map() so a branch fetched by name
   via remote.<name>.fetch is also stored through remote.<name>.fetchRefmap,
   with a new test (the "cabal" example: fetch = master/next/seen plus a
   refmap storing them all under one namespace).
 * Reworded the fetchRefmap commit message and doc entry to drop a redundant
   sentence, fix a confusing paragraph, and spell out that
   remote.<name>.fetch, when configured, still decides what's fetched while
   the refmap only remaps it.
 * Added a prefetch coverage test to t5586-fetch-refmap.sh.

Changes in v11:

 * remote_find_tracking() now falls back to remote.<name>.refmap when
   remote.<name>.fetch doesn't match. Negative refspecs in fetch still
   exclude refs, and both cases have tests
 * The helpers write straight into a strvec, take the output parameter last
   and the remote as const
 * The followRemoteHEAD lookup is done once, not duplicated in two branches
 * Clearer commit messages and docs: a working example plus a reference to
   49ca2fba39, the goal stated first, an incorrect "used to die" claim
   dropped, and an explanation of why a refmap turns on the inference
 * use_limited_fetch is a bool

Changes in v10:

 * Resolve merge conflict after master integrated
   ch/fetch-followremotehead-lazy-validation.

Changes in v9:

 * Moved the do_fetch() if/else-if/else split out of the preliminary
   helper-extraction commit and into the refmap-inference commit that needs
   it. Preliminary commit is now a simpler refactor.

Changes in v8:

 * Split into a preliminary collect_upstream_from_remote() helper commit
   plus a simplified refmap-inference commit.
 * Fixed a regression that could drop the current branch's @{upstream} when
   remote.<name>.fetch was narrowed.
 * Threaded struct repository * through instead of hardcoding
   the_repository.
 * Minor naming and comment cleanups.

Changes in v7:

 * Fixed fatal: --refmap option is only meaningful with command-line
   refspec(s) firing just from configuring remote.<name>.refmap alone, with
   nothing else to fetch.
 * When both remote.<name>.fetch and remote.<name>.refmap are configured, a
   refspec-less fetch follows .fetch as usual, .refmap only remaps something
   already being fetched by name. Added tests.

Changes in v6:

 * Remove leftover reference to deleted default-branch logic in commit
   message.

Changes in v5:

 * Renumber test file from t5585 to t5586.

Changes in v4:

 * Removed the automatic default-branch fetch. A fresh remote fetches
   nothing until you track a branch explicitly.
 * Fixed fetch report showing "new ref HEAD" instead of "new branch "
 * Reworded remote..refmap docs and commit message.

Changes in v3:

 * Replace the special ":"/"+:" fetch refspec with remote.<name>.refmap,
   reusing git's existing --refmap mechanism instead of inventing new
   refspec syntax.
 * Split the change into 4 commits.

Changes in v2:

 * Replaced the opt-in fetch.shallow config entirely with a new special
   fetch refspec (+:) that git remote add now defaults new remotes to in a
   shallow repository. The new refspec fetches whichever branches any local
   branch tracks at that remote, plus the remote's default branch.

Harald Nordgren (7):
  fetch: do not apply --refmap to a refspec with a destination
  fetch: let --refmap apply to configured refspecs
  fetch: add remote.<name>.fetchRefmap
  fetch: extract collect_upstream_from_remote() helper
  fetch: add remote.<name>.fetchUpstreams
  remote: add "git remote add --limited-fetch"
  remote: default to --limited-fetch in a shallow repository

 Documentation/config/remote.adoc |  17 +++
 Documentation/fetch-options.adoc |  12 +-
 Documentation/git-remote.adoc    |  15 +-
 builtin/fetch.c                  | 174 +++++++++++++++------
 builtin/remote.c                 |  34 ++++-
 remote.c                         |  64 +++++++-
 remote.h                         |  26 ++++
 t/meson.build                    |   1 +
 t/t5505-remote.sh                |  77 ++++++++++
 t/t5510-fetch.sh                 | 253 ++++++++++++++++++++++++++++++-
 t/t5586-fetch-refmap.sh          | 183 ++++++++++++++++++++++
 11 files changed, 802 insertions(+), 54 deletions(-)
 create mode 100755 t/t5586-fetch-refmap.sh


base-commit: 86e79b2795e3ce3b0ad7685edd368574b0c8b9f2
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2412%2FHaraldNordgren%2Ffetch-shallow-narrow-refspec-v17
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2412/HaraldNordgren/fetch-shallow-narrow-refspec-v17
Pull-Request: https://github.com/git/git/pull/2412

Range-diff vs v16:

 1:  9c7036a75d = 1:  c6d650df3a fetch: do not apply --refmap to a refspec with a destination
 2:  72c288a81e ! 2:  496e41baea fetch: let --refmap apply to configured refspecs
     @@ Commit message
          command line override remote.<name>.fetch.
      
          Tags are followed when the fetched refs end up stored somewhere, so
     -    --refmap="" follows none. --prune leaves the configured destinations
     -    alone, since this fetch does not store there. Destinations that come
     -    from the refmap are not pruned either, the same as with refspecs on
     -    the command line.
     +    --refmap="" and a refmap without a destination follow none. --prune
     +    leaves the configured destinations alone, since this fetch does not
     +    store there. Destinations that come from the refmap are not pruned
     +    either, the same as with refspecs on the command line.
      
          The option is still rejected when it has nothing to map, as in "git
          fetch --refmap=<map> <url>" for a URL with no refspecs configured.
     @@ Documentation/fetch-options.adoc: endif::git-pull[]
      
       ## builtin/fetch.c ##
      @@ builtin/fetch.c: static void map_refs_without_dst(const struct ref *ref_map,
     + 		unmapped_tail = &(*unmapped_tail)->next;
     + 	}
     + 	for (int i = 0; i < refmap->nr; i++)
     +-		get_fetch_map(unmapped, &refmap->items[i], tail, 1);
     ++		if (refmap->items[i].dst && refmap->items[i].dst[0])
     ++			get_fetch_map(unmapped, &refmap->items[i], tail, 1);
       	free_refs(unmapped);
       }
       
     @@ t/t5510-fetch.sh: test_expect_success 'explicit pull should update tracking' '
      +	)
      +'
      +
     -+test_expect_success '--refmap="" without command-line refspec does not follow tags' '
     ++test_expect_success '--refmap without a destination stores nothing and follows no tags' '
      +	test_when_finished "git tag -d refmap-unfollowed" &&
      +	git tag refmap-unfollowed &&
      +	(
      +		cd three &&
     -+		git fetch --refmap= origin &&
     ++		git update-ref refs/remotes/origin/main base-origin-main &&
     ++		o=$(git rev-parse --verify refs/remotes/origin/main) &&
     ++		for refmap in "" refs/heads/main refs/heads/main:
     ++		do
     ++			git fetch --refmap="$refmap" origin || exit 1
     ++		done &&
     ++		n=$(git rev-parse --verify refs/remotes/origin/main) &&
     ++		test "$o" = "$n" &&
      +		test_must_fail git rev-parse --verify refs/tags/refmap-unfollowed
      +	)
      +'
 3:  f94dd72443 ! 3:  937e756a39 fetch: add remote.<name>.fetchRefmap
     @@ Commit message
                  fetchRefmap = +refs/heads/*:refs/remotes/cabal/*
      
          Tags are followed for refs stored through the refmap, the same as
     -    for refs stored through remote.<name>.fetch.
     +    for refs stored through remote.<name>.fetch. With --prefetch the
     +    refmap's destinations move under refs/prefetch/ in the same way, and
     +    an empty refmap stays empty.
      
          Looking up the remote-tracking branch for a remote branch, as
          @{upstream} and "git branch --track" do, falls back to the refmap when
     @@ Documentation/fetch-options.adoc: endif::git-pull[]
       `--tags`::
      
       ## builtin/fetch.c ##
     +@@ builtin/fetch.c: static void find_non_local_tags(const struct ref *refs,
     + 	oidset_clear(&fetch_oids);
     + }
     + 
     ++static void move_dst_to_prefetch(struct refspec_item *item)
     ++{
     ++	struct strbuf new_dst = STRBUF_INIT;
     ++	char *old_dst = item->dst;
     ++	const char *sub = NULL;
     ++
     ++	strbuf_addstr(&new_dst, ref_namespace[NAMESPACE_PREFETCH].ref);
     ++
     ++	/*
     ++	 * If old_dst starts with "refs/", then place
     ++	 * sub after that prefix. Otherwise, start at
     ++	 * the beginning of the string.
     ++	 */
     ++	if (!skip_prefix(old_dst, "refs/", &sub))
     ++		sub = old_dst;
     ++	strbuf_addstr(&new_dst, sub);
     ++
     ++	item->dst = strbuf_detach(&new_dst, NULL);
     ++	item->force = 1;
     ++
     ++	free(old_dst);
     ++}
     ++
     + static void filter_prefetch_refspec(struct refspec *rs)
     + {
     + 	int i;
     +@@ builtin/fetch.c: static void filter_prefetch_refspec(struct refspec *rs)
     + 		return;
     + 
     + 	for (i = 0; i < rs->nr; i++) {
     +-		struct strbuf new_dst = STRBUF_INIT;
     +-		char *old_dst;
     +-		const char *sub = NULL;
     +-
     + 		if (rs->items[i].negative)
     + 			continue;
     + 		if (!rs->items[i].dst ||
     +@@ builtin/fetch.c: static void filter_prefetch_refspec(struct refspec *rs)
     + 			continue;
     + 		}
     + 
     +-		old_dst = rs->items[i].dst;
     +-		strbuf_addstr(&new_dst, ref_namespace[NAMESPACE_PREFETCH].ref);
     +-
     +-		/*
     +-		 * If old_dst starts with "refs/", then place
     +-		 * sub after that prefix. Otherwise, start at
     +-		 * the beginning of the string.
     +-		 */
     +-		if (!skip_prefix(old_dst, "refs/", &sub))
     +-			sub = old_dst;
     +-		strbuf_addstr(&new_dst, sub);
     ++		move_dst_to_prefetch(&rs->items[i]);
     ++	}
     ++}
     + 
     +-		rs->items[i].dst = strbuf_detach(&new_dst, NULL);
     +-		rs->items[i].force = 1;
     ++static void filter_prefetch_refmap(struct refspec *refmap)
     ++{
     ++	if (!prefetch)
     ++		return;
     + 
     +-		free(old_dst);
     +-	}
     ++	for (int i = 0; i < refmap->nr; i++)
     ++		if (refmap->items[i].dst && refmap->items[i].dst[0])
     ++			move_dst_to_prefetch(&refmap->items[i]);
     + }
     + 
     + static struct ref *get_ref_map(struct remote *remote,
      @@ builtin/fetch.c: static struct ref *get_ref_map(struct remote *remote,
       	struct ref *rm;
       	struct ref *ref_map = NULL;
     @@ builtin/fetch.c: static struct ref *get_ref_map(struct remote *remote,
       	if (remote)
       		filter_prefetch_refspec(&remote->fetch);
      +	if (effective_refmap)
     -+		filter_prefetch_refspec(effective_refmap);
     ++		filter_prefetch_refmap(effective_refmap);
       
       	if (rs->nr) {
       		for (i = 0; i < rs->nr; i++) {
     @@ builtin/fetch.c: static struct ref *get_ref_map(struct remote *remote,
      -			if (orefs)
      -				*autotags = 1;
      -		}
     -+		if (effective_refmap)
     ++		if (effective_refmap && effective_refmap->nr)
      +			map_refs_without_dst(ref_map, effective_refmap,
      +					     &oref_tail);
      +		if (orefs)
     @@ t/t5510-fetch.sh: test_expect_success '--refmap is not applied to a refspec with
      +	)
      +'
      +
     ++test_expect_success '--prefetch keeps an empty --refmap empty' '
     ++	setup_refmap_repos master &&
     ++	(
     ++		cd downstream &&
     ++		git config --add remote.cabal.fetch \
     ++			"+refs/heads/*:refs/remotes/cabal/*" &&
     ++		git fetch --prefetch --refmap= cabal &&
     ++		git for-each-ref refs/prefetch refs/remotes >actual &&
     ++		test_must_be_empty actual
     ++	)
     ++'
     ++
     ++test_expect_success '--prefetch keeps an empty remote.<name>.fetchRefmap empty' '
     ++	setup_refmap_repos master &&
     ++	(
     ++		cd downstream &&
     ++		git config --add remote.cabal.fetch \
     ++			"+refs/heads/*:refs/remotes/cabal/*" &&
     ++		git config remote.cabal.fetchRefmap "" &&
     ++		git fetch --prefetch cabal master:refs/remotes/custom/master &&
     ++		git for-each-ref --format="%(refname)" refs/prefetch refs/remotes >actual &&
     ++		echo refs/prefetch/remotes/custom/master >expect &&
     ++		test_cmp expect actual
     ++	)
     ++'
     ++
      +test_expect_success 'remote.<name>.fetchRefmap is not applied to a remote.<name>.fetch entry with a destination' '
      +	setup_refmap_repos master next &&
      +	(
 4:  f019dd4529 = 4:  2e124f7c38 fetch: extract collect_upstream_from_remote() helper
 5:  8b43d460fe = 5:  a2369c2c56 fetch: add remote.<name>.fetchUpstreams
 6:  1f7845b39a = 6:  955040d79c remote: add "git remote add --limited-fetch"
 7:  639a7a5737 = 7:  49ec3aaed9 remote: default to --limited-fetch in a shallow repository

-- 
gitgitgadget
