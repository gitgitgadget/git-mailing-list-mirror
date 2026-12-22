Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980389;
	b=bBCSIDIO9Wu7AjiTpg/DH1h3gp6xAxPxoXTgclBmGWlvMvewxoDYmzX+Gq81vm3aAaql
	 9JLU9P5U4/JtHW1Zui4d1waBwCH/RXnmS3ZonJV49GpM95v3DafMV45du29YcTui82lwB
	 crYhHW7xj+A2DqYeshrCXHn9aP/YQ4QDPp53HAU86ZmW0jS9kqQOZbSxEGq/5tpfdal3a
	 rRnVoJnATJRtc7pZ39MuKRYbo+3IZ5Wp3/0T/okhMibzgBZsCd9caaDKuCcnd4P0COxAG
	 KSWeH/ZFJxUi5CqaHTsSupH1ChGlJfMnbF4y5tnqtuU9YN3C9hb+CPwGCd9tcRFna/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=OWTFEA6mTQ52p64dLBXvnlSG0VZTa2TsTYFhg5hfaI4=;
	b=EUV4eP+lM5qOR317a/Z/+p1UuTF6fIpBOOaVfgvgdr5UFOYeSvPkHK2iQX4AFPUr5uEL
	 o+/NhwGU1+Di8Ohm9XCg332SIw/NeTzIZH4Q2ZExPqDCaMK0XXOpy4tcWBX7ymzRA58Mn
	 dS6N60lXOiu6vihc6lNzqidX7qKalScOZUqBANAxdXLP0wWa+FmCxfnZIuKXDXk5T4oeP
	 GCeOtvrDsDyILVa7x0D+UzLTDxSyMReFcV6qYZycO50UE3jP/jaQk4JxXL7KLPxauHjfy
	 l8G1dyWaiw0f7KDV3wquxqsJH5FlOPcJkGGbJZQZzHKb7go2J6NRuk+2jMMdcJ/vpPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMhLV8x;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F182606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F182606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMhLV8x
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9525216ba0bso194781985a.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980388; x=1798585188; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OWTFEA6mTQ52p64dLBXvnlSG0VZTa2TsTYFhg5hfaI4=;
        b=jwMhLV8xSiwJVhV9PVc/hwXPsG6q2PgQ+6fYd7fkaZeyry6o0yejGuvv+feirhxWSg
         IsYjMrq+MeeuAt5e9QCJx+Kepnb9LEyrr3tM1TVhS747vDXbBtQyXWeqiWk7QfBk4B/b
         kBYmSSusb6bfJt9cXKExibLEeKs9k80T4elCQ4gjT9rBZtD5HQ8hXYspG32iLFCVyUlu
         OpEdj2TG7GjMmbTO3ojR9YvJ+ZJ8lg6PcXBH/z73ENwa+kMydN3tbDwC3ilwr4cLEfZ/
         ngv4YM5ZFgmWkqYxUNBgYb32aW0ymPHG4HlcfG7K55inTbKVOzuK+83HMCP6A8mLXmPR
         isaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980388; x=1798585188;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OWTFEA6mTQ52p64dLBXvnlSG0VZTa2TsTYFhg5hfaI4=;
        b=ghMTqsvTjJi3IglCDJp1u4m0YPjQpH4xZo3OqQG+DaW9STdsDH3riOYXG9zK1eeE9a
         rK1aUy+PGtdOaohAQEs6m2lQaUBoB++Pto+BlTV/y8OlxClOGsmC+AICdBvz4/RkoAIM
         W+V0rmsycyd/Uh1EDa6Zt4zZ+0/BraOYEL4aalrYnOw7Xeo7Vr52kN1OvIQjHiF7FMsS
         ZRc93JMuTMr82ehaqArUgZw7+560S3edFrQx1s4NmsskjDkubwndR1Ih4TAK7Slw8YoV
         dxtbpk5AngTsSUjd8g5/YiggJQjFUmVak9oWxjgIFok+K64boH8FVb0Qbx7eyGoZ/Zb4
         Sa1g==
X-Gm-Message-State: AB4q+uGFrliwh0cGwonV3o6Si40Oh/N9n0h+UDtmX7WWunnsd9c8pJiT
	iiUElcOapu2uVM9ygyJ+eEq0qXM6CA91pgV2iUvJgwf5aEatr9n3+P70feTdpsUV
X-Gm-Gg: AZFdTZcIKQgBs7CBEcr0tWBqfsPyN9pqfUGh5foUtyXa2E5JXYo1m5L+GJJxpxQ61qT
	+nKFYndUsxlUmTPXztWBTSlUr29QnRWxvt48iUQeOFtbbKJJQFe8o49lRa/AgKBTA2QqJaA2n8M
	B5QAcEyCPkw8EZVmMQ7phZAkw27UpseSD9/j/edwftvPMVLO5TZaNsrFOumuPm/2eXrYmkEtwh0
	abUDgBrPFm16lzZzviyMPBVcvqPRo4rlk8wkFd0GMqCiw54uJv+ovT8GfbHxht8R41Watqbuizu
	ZHtZyRKVBEZx31wyIuMi/35JTT+d6Ocat+hgXudLaaucvMJbqYQ8Z9qSTR3FAP/t0xbRbZ1+tcX
	L69Gry5Q/jd/e3y/BoIA1stNSMbAphqiVS7hqCWnJ2jUstqCm0aOHGrStFlW8YPi+e3VTHZK6Ec
	zhnoms+xlBvBeahM/K7/buZ00fOu0LqbCPFDcFsUQPPKju3HPsAAGKOoBGefe2xvd/Az7wZbiqB
	C7LVvIS2lTNEcqnaD4pFA5aGvXUTkTQJmKeNJFqNn6lyVaWzvD54AnAw+e2oWfwhK/i1VdmX+3u
	DYN1q12wH1eEuZn3G61pgotXb0pz7EEHsRdeOaMxaGUDmzuvWgHfV2Ho
X-Received: by 2002:a05:620a:199c:b0:93e:6481:c8e0 with SMTP id af79cd13be357-9562b26ea71mr686872885a.10.1797980387654;
        Tue, 22 Dec 2026 14:59:47 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm924323985a.8.2026.12.22.14.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:47 -0800 (PST)
Message-Id: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:39 +0000
Subject: [PATCH v18 0/7] fetch: avoid fetching every branch of a new remote in a shallow repo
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
 * Looking up the remote-tracking branch of a remote branch falls back to
   fetchRefmap when remote.<name>.fetch has no match. That covers
   @{upstream}, @{push}, git branch --track, git push --force-with-lease,
   git branch --delete-merged, and git remote with rename, show and remove.
   A branch excluded by a negative refspec in remote.<name>.fetch stays
   excluded.

Changes in v18:

 * git push --force-with-lease now finds the remote-tracking branch of a
   remote that stores it through fetchRefmap. It was rejected with "stale
   info".
 * git branch --delete-merged now keeps a branch that pushes to its own
   upstream on such a remote.
 * @{push} no longer resolves for a branch that a negative refspec in
   remote.<name>.fetch excludes, the same as @{upstream}.
 * git remote rename now moves the remote-tracking branches stored through
   fetchRefmap and updates fetchRefmap to the new name. It no longer warns
   about remote.<name>.fetch entries without a destination.
 * git remote show <name> now lists the branches stored through fetchRefmap
   as tracked, as git remote show -n <name> does.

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

 Documentation/config/remote.adoc |  17 ++
 Documentation/fetch-options.adoc |  12 +-
 Documentation/git-remote.adoc    |  15 +-
 builtin/branch.c                 |   2 +-
 builtin/fetch.c                  | 174 ++++++++++++++-----
 builtin/remote.c                 | 120 +++++++++----
 remote.c                         |  75 +++++++-
 remote.h                         |  32 ++++
 t/meson.build                    |   1 +
 t/t5505-remote.sh                |  77 ++++++++
 t/t5510-fetch.sh                 | 290 ++++++++++++++++++++++++++++++-
 t/t5586-fetch-refmap.sh          | 217 +++++++++++++++++++++++
 12 files changed, 950 insertions(+), 82 deletions(-)
 create mode 100755 t/t5586-fetch-refmap.sh


base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2412%2FHaraldNordgren%2Ffetch-shallow-narrow-refspec-v18
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2412/HaraldNordgren/fetch-shallow-narrow-refspec-v18
Pull-Request: https://github.com/git/git/pull/2412

Range-diff vs v17:

 1:  c6d650df3a = 1:  5811b48977 fetch: do not apply --refmap to a refspec with a destination
 2:  496e41baea = 2:  422090274d fetch: let --refmap apply to configured refspecs
 3:  937e756a39 ! 3:  c712f718e7 fetch: add remote.<name>.fetchRefmap
     @@ Commit message
          branches too. A branch excluded by a negative refspec in
          remote.<name>.fetch stays excluded.
      
     +    "git remote rename" warns "Not updating non-default fetch refspec"
     +    for every entry of remote.<name>.fetch without a destination, like
     +    the ones in the example above, although they have nothing to update.
     +    Stop warning about those. Move the remote-tracking branches stored
     +    through the refmap and point the refmap at the new name, the same as
     +    for remote.<name>.fetch.
     +
     +    Let "git remote show" list the branches stored through the refmap as
     +    tracked, with or without -n.
     +
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## Documentation/config/remote.adoc ##
     @@ builtin/fetch.c: static struct ref *get_ref_map(struct remote *remote,
       
       	if (tags == TAGS_SET) {
      
     + ## builtin/remote.c ##
     +@@ builtin/remote.c: struct ref_states {
     + 	.push = STRING_LIST_INIT_DUP, \
     + }
     + 
     ++static bool stored_through_refmap(struct remote *remote, const char *refname)
     ++{
     ++	char *dst = apply_refspecs(&remote->refmap, refname);
     ++	bool stored = dst && refs_ref_exists(get_main_ref_store(the_repository), dst);
     ++
     ++	free(dst);
     ++	return stored;
     ++}
     ++
     + static int get_ref_states(const struct ref *remote_refs, struct ref_states *states)
     + {
     + 	struct ref *fetch_map = NULL, **tail = &fetch_map;
     +@@ builtin/remote.c: static int get_ref_states(const struct ref *remote_refs, struct ref_states *stat
     + 	for (ref = fetch_map; ref; ref = ref->next) {
     + 		if (refname_matches_negative_refspec_item(ref->name, &states->remote->fetch))
     + 			string_list_append(&states->skipped, abbrev_branch(ref->name));
     +-		else if (!ref->peer_ref || !refs_ref_exists(get_main_ref_store(the_repository), ref->peer_ref->name))
     ++		else if (ref->peer_ref ?
     ++			 !refs_ref_exists(get_main_ref_store(the_repository), ref->peer_ref->name) :
     ++			 !stored_through_refmap(states->remote, ref->name))
     + 			string_list_append(&states->new_refs, abbrev_branch(ref->name));
     + 		else
     + 			string_list_append(&states->tracked, abbrev_branch(ref->name));
     + 	}
     ++	for (const struct ref *rm = remote_refs; rm; rm = rm->next)
     ++		if (stored_through_refmap(states->remote, rm->name) &&
     ++		    !refname_matches_negative_refspec_item(rm->name, &states->remote->fetch))
     ++			string_list_append(&states->tracked, abbrev_branch(rm->name));
     + 	stale_refs = get_stale_heads(&states->remote->fetch, fetch_map);
     + 	for (ref = stale_refs; ref; ref = ref->next) {
     + 		struct string_list_item *item =
     +@@ builtin/remote.c: static int get_ref_states(const struct ref *remote_refs, struct ref_states *stat
     + 	string_list_sort(&states->new_refs);
     + 	string_list_sort(&states->skipped);
     + 	string_list_sort(&states->tracked);
     ++	string_list_remove_duplicates(&states->tracked, 0);
     + 	string_list_sort(&states->stale);
     + 
     + 	return 0;
     +@@ builtin/remote.c: out:
     + 	return error;
     + }
     + 
     ++static void rename_refspec_destinations(const char *key,
     ++					const struct refspec *rs,
     ++					const struct rename_info *rename,
     ++					const char *old_remote_context)
     ++{
     ++	struct strbuf buf = STRBUF_INIT;
     ++
     ++	if (!rs->nr)
     ++		return;
     ++
     ++	repo_config_set_multivar(the_repository, key, NULL, NULL, CONFIG_FLAGS_MULTI_REPLACE);
     ++	for (int i = 0; i < rs->nr; i++) {
     ++		char *ptr;
     ++
     ++		strbuf_reset(&buf);
     ++		strbuf_addstr(&buf, rs->items[i].raw);
     ++		ptr = strstr(buf.buf, old_remote_context);
     ++		if (ptr) {
     ++			strbuf_splice(&buf,
     ++				      ptr-buf.buf + strlen(":refs/remotes/"),
     ++				      strlen(rename->old_name), rename->new_name,
     ++				      strlen(rename->new_name));
     ++		} else if (rs->items[i].dst && *rs->items[i].dst)
     ++			warning(_("Not updating non-default fetch refspec\n"
     ++				  "\t%s\n"
     ++				  "\tPlease update the configuration manually if necessary."),
     ++				buf.buf);
     ++
     ++		repo_config_set_multivar(the_repository, key, buf.buf, "^$", 0);
     ++	}
     ++	strbuf_release(&buf);
     ++}
     ++
     + static int migrate_file(struct remote *remote)
     + {
     + 	struct strbuf buf = STRBUF_INIT;
     +@@ builtin/remote.c: static int mv(int argc, const char **argv, const char *prefix,
     + 	for (int i = 0; i < oldremote->fetch.nr && !refspecs_need_update; i++)
     + 		refspecs_need_update = !!strstr(oldremote->fetch.items[i].raw,
     + 						old_remote_context.buf);
     ++	for (int i = 0; i < oldremote->refmap.nr && !refspecs_need_update; i++)
     ++		refspecs_need_update = !!strstr(oldremote->refmap.items[i].raw,
     ++						old_remote_context.buf);
     + 
     + 	if (refspecs_need_update) {
     + 		struct refs_for_each_ref_options opts = {
     +@@ builtin/remote.c: static int mv(int argc, const char **argv, const char *prefix,
     + 		}
     + 	}
     + 
     +-	if (oldremote->fetch.nr) {
     +-		strbuf_reset(&buf);
     +-		strbuf_addf(&buf, "remote.%s.fetch", rename.new_name);
     +-		repo_config_set_multivar(the_repository, buf.buf, NULL, NULL, CONFIG_FLAGS_MULTI_REPLACE);
     +-		for (int i = 0; i < oldremote->fetch.nr; i++) {
     +-			char *ptr;
     +-
     +-			strbuf_reset(&buf2);
     +-			strbuf_addstr(&buf2, oldremote->fetch.items[i].raw);
     +-			ptr = strstr(buf2.buf, old_remote_context.buf);
     +-			if (ptr) {
     +-				strbuf_splice(&buf2,
     +-					      ptr-buf2.buf + strlen(":refs/remotes/"),
     +-					      strlen(rename.old_name), rename.new_name,
     +-					      strlen(rename.new_name));
     +-			} else
     +-				warning(_("Not updating non-default fetch refspec\n"
     +-					  "\t%s\n"
     +-					  "\tPlease update the configuration manually if necessary."),
     +-					buf2.buf);
     +-
     +-			repo_config_set_multivar(the_repository, buf.buf, buf2.buf, "^$", 0);
     +-		}
     +-	}
     ++	strbuf_reset(&buf);
     ++	strbuf_addf(&buf, "remote.%s.fetch", rename.new_name);
     ++	rename_refspec_destinations(buf.buf, &oldremote->fetch, &rename,
     ++				    old_remote_context.buf);
     ++	strbuf_reset(&buf);
     ++	strbuf_addf(&buf, "remote.%s.fetchRefmap", rename.new_name);
     ++	rename_refspec_destinations(buf.buf, &oldremote->refmap, &rename,
     ++				    old_remote_context.buf);
     + 
     + 	read_branches();
     + 	for (size_t i = 0; i < branch_list.nr; i++) {
     +
       ## remote.c ##
      @@ remote.c: static struct remote *make_remote(struct remote_state *remote_state,
       	ret->name = xstrndup(name, len);
     @@ t/t5510-fetch.sh: test_expect_success '--refmap is not applied to a refspec with
      +		test_grep "not a branch" err
      +	)
      +'
     ++
     ++test_expect_success 'git remote rename moves the refs stored through remote.<name>.fetchRefmap' '
     ++	setup_refmap_repos main other &&
     ++	(
     ++		cd downstream &&
     ++		git config --add remote.cabal.fetch main &&
     ++		git fetch cabal other &&
     ++		git branch --track topic cabal/other &&
     ++		git remote rename cabal clique 2>err &&
     ++		test_grep ! "Not updating" err &&
     ++		test_cmp_config main remote.clique.fetch &&
     ++		test_cmp_config "+refs/heads/*:refs/remotes/clique/*" \
     ++			remote.clique.fetchRefmap &&
     ++		check_fetched_refs <<-\EOF &&
     ++		refs/remotes/clique/other
     ++		EOF
     ++		echo refs/remotes/clique/other >expect &&
     ++		git rev-parse --symbolic-full-name topic@{upstream} >actual &&
     ++		test_cmp expect actual
     ++	)
     ++'
     ++
     ++test_expect_success 'git remote show lists the branches stored through remote.<name>.fetchRefmap' '
     ++	setup_refmap_repos main other unfetched &&
     ++	(
     ++		cd downstream &&
     ++		git config --add remote.cabal.fetch main &&
     ++		git fetch cabal other &&
     ++		git remote show cabal >output &&
     ++		test_grep "main  *new (next fetch will store in remotes/cabal)" output &&
     ++		test_grep "other  *tracked" output &&
     ++		test_grep ! unfetched output &&
     ++		git fetch cabal &&
     ++		git remote show cabal >output &&
     ++		test_grep "main  *tracked" output
     ++	)
     ++'
      +
       test_expect_success 'explicitly empty --refmap option disables remote.*.fetch' '
       	git branch -f side &&
 4:  2e124f7c38 = 4:  44dd3aaf50 fetch: extract collect_upstream_from_remote() helper
 5:  a2369c2c56 ! 5:  25e40190e1 fetch: add remote.<name>.fetchUpstreams
     @@ Commit message
          the current branch is marked for merge, so "git pull" keeps
          integrating that branch alone.
      
     -    Let @{push} use the refmap too, so a branch pushed to such a remote
     -    resolves to the remote-tracking branch the push updated, instead of
     -    failing with "has no local tracking branch".
     +    Let the lookups on the push side use the refmap too. For a branch
     +    pushed to such a remote, @{push} fails with "has no local tracking
     +    branch", "git push --force-with-lease" is rejected with "stale info",
     +    and "git branch --delete-merged" deletes a branch that pushes to its
     +    own upstream. Look up the remote-tracking branch the same way as
     +    @{upstream} does, so that all three find the branch the push updated.
     +    A branch excluded by a negative refspec in remote.<name>.fetch stays
     +    excluded.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     @@ Documentation/config/remote.adoc: remote.<name>.fetchRefmap::
       	The default set of "refspec" for linkgit:git-push[1]. See
       	linkgit:git-push[1].
      
     + ## builtin/branch.c ##
     +@@ builtin/branch.c: static int branch_pushes_to_upstream(struct branch *branch,
     + 	else
     + 		push_refname = xstrdup(branch->refname);
     + 	if (push_refname)
     +-		tracking = apply_refspecs(&remote->fetch, push_refname);
     ++		tracking = remote_tracking_refname(remote, push_refname);
     + 	if (tracking && !strcmp(tracking, upstream))
     + 		ret = 1;
     + 
     +
       ## builtin/fetch.c ##
      @@ builtin/fetch.c: static void add_merge_config(struct ref **head,
       	}
     @@ remote.c: static int handle_config(const char *key, const char *value,
       	} else if (!strcmp(subkey, "receivepack")) {
       		char *v;
       		if (git_config_string(&v, key, value))
     +@@ remote.c: int remote_find_tracking(struct remote *remote, struct refspec_item *refspec)
     + 	return 0;
     + }
     + 
     ++char *remote_tracking_refname(struct remote *remote, const char *refname)
     ++{
     ++	struct refspec_item query = { .src = (char *)refname };
     ++
     ++	if (remote_find_tracking(remote, &query))
     ++		return NULL;
     ++	return query.dst;
     ++}
     ++
     + static struct ref *alloc_ref_with_prefix(const char *prefix, size_t prefixlen,
     + 		const char *name)
     + {
      @@ remote.c: void collect_upstream_from_remote(struct repository *repo,
       		strvec_push(tracked, branch->merge[i]->src);
       }
     @@ remote.c: void collect_upstream_from_remote(struct repository *repo,
       static char *error_buf(struct strbuf *err, const char *fmt, ...)
       {
      @@ remote.c: static char *tracking_for_push_dest(struct repository *repo,
     + 	char *ret;
       
       	remote = repo_remote_for_push_tracking(repo, remote);
     - 	ret = apply_refspecs(&remote->fetch, refname);
     -+	if (!ret)
     -+		ret = apply_refspecs(&remote->refmap, refname);
     +-	ret = apply_refspecs(&remote->fetch, refname);
     ++	ret = remote_tracking_refname(remote, refname);
       	if (!ret)
       		return error_buf(err,
       				 _("push destination '%s' on remote '%s' has no local tracking branch"),
     +@@ remote.c: static int remote_tracking(struct remote *remote, const char *refname,
     + 
     + 	if (!remote)
     + 		BUG("remote_tracking() called with NULL remote");
     +-	dst = apply_refspecs(&remote->fetch, refname);
     ++	dst = remote_tracking_refname(remote, refname);
     + 	if (!dst)
     + 		return -1; /* no tracking ref for refname at remote */
     + 	if (refs_read_ref(get_main_ref_store(the_repository), dst, oid)) {
      
       ## remote.h ##
      @@ remote.h: struct remote {
     @@ remote.h: struct remote {
       	/*
       	 * The setting for whether to fetch tags (as a separate rule from the
       	 * configured refspecs);
     +@@ remote.h: struct ref *get_remote_ref(const struct ref *remote_refs, const char *name);
     +  */
     + int remote_find_tracking(struct remote *remote, struct refspec_item *refspec);
     + 
     ++/*
     ++ * Return the remote-tracking ref that refname on the remote is stored
     ++ * at, or NULL if there is none. The caller frees the result.
     ++ */
     ++char *remote_tracking_refname(struct remote *remote, const char *refname);
     ++
     + /**
     +  * struct branch holds the configuration for a branch. It can be looked up with
     +  * branch_get(name) for "refs/heads/{name}", or with branch_get(NULL) for HEAD.
      @@ remote.h: void collect_upstream_from_remote(struct repository *repo,
       				   const char *refname,
       				   struct strvec *tracked);
     @@ t/t5586-fetch-refmap.sh (new)
      +	)
      +'
      +
     ++test_expect_success '@{push} does not resolve for a branch excluded by a negative refspec' '
     ++	(
     ++		cd client &&
     ++		test_must_fail git -c remote.upstream.fetch=^refs/heads/topic \
     ++			rev-parse --symbolic-full-name topic@{push} 2>err &&
     ++		test_grep "has no local tracking branch" err
     ++	)
     ++'
     ++
     ++test_expect_success 'push --force-with-lease compares with the branch stored through the refmap' '
     ++	(
     ++		cd client &&
     ++		git commit --amend -m "topic-1 amended" &&
     ++		git push --force-with-lease &&
     ++		check_upstream_tip topic topic &&
     ++		test_cmp_rev topic refs/remotes/upstream/topic
     ++	) &&
     ++	git branch -f topic main &&
     ++	(
     ++		cd client &&
     ++		test_must_fail git push --force-with-lease 2>err &&
     ++		test_grep "stale info" err
     ++	)
     ++'
     ++
     ++test_expect_success 'branch --delete-merged keeps a branch that pushes to its upstream through the refmap' '
     ++	(
     ++		cd client &&
     ++		git branch --track side upstream/side &&
     ++		git branch --delete-merged "upstream/*" side &&
     ++		git rev-parse --verify refs/heads/side
     ++	)
     ++'
     ++
      +test_done
 6:  955040d79c = 6:  6d7ae37a92 remote: add "git remote add --limited-fetch"
 7:  49ec3aaed9 = 7:  38359bc83a remote: default to --limited-fetch in a shallow repository

-- 
gitgitgadget
