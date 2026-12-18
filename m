Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623299;
	b=VzdhyGRC/6QNBaxTpTNbph2tdX6JN5the4MOaQvbW9eKONBBmSAtnPdye9OKToa+1Lqy
	 hg8hEny6LI7p+Up2Vz+Vwc8tL1FzyT0V3Cc2UjfWkM8OYybMdxGDDQaWk+UgELjsApkoN
	 5k0mtQXtnhQbkq/bpYmvcsmmTuVF4bURSs52H330eMTo4aCg29NtDZdpyWHv6r5vy0r6H
	 qh1ch3GrmY3Jf4nUe+iHcSmDIxGDgHGrN6XVii3CTvsSf+MGbbDmgaLJIbTN2T4ZxJs27
	 Dwkikd2di8LOEeEUtC+05aL5knJ645ek5LJV0f6JUwnTT/7qG6NMSOx4UXHh9QlOM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=eanhE0MR8YMe3yTyM1KsF+YxPA26lZ+/KLWtocVQ7xU=;
	b=GiRAo3SFOt8nBowH5UUso1sa/t8lZjqLg9bkBtIPtQdaNnownZcEmzuzBRGkHL/bGe5g
	 i9hDGniE1qViRCkUYhnNvaLG/CMbfkornu8dJo6PC7O9ISJZvI5fAIPg8BqIlPPph1smR
	 pmC5Lq8kC5+QFOsKUJmCidK5u5uxpvHjCIKNzYHM2MlrxshttsUxOrLaDR4ofmEZgAOnU
	 C/7KXX17KoKqkv2eXMppy5TbS0MSUT0BRWs60Qcuz7ZdWYIkqeDGV3xhvGWZpMnG8Qsut
	 dzQwshHaoL8sTkZEtvsg25DZuteu/ZKgBXzu1IFDEXk+19bFiIJzcQtCWa7oxR1F88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3EMB1O8;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFB5606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 19:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3EMB1O8
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1202981a91.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 11:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623298; x=1798228098; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eanhE0MR8YMe3yTyM1KsF+YxPA26lZ+/KLWtocVQ7xU=;
        b=E3EMB1O8fmpyHTMC2bdG6BHD8LcUCPpEZ6txxx89QGu1r/aj9kgDoDvGvGySSNiCAR
         oO62oBp7r9/W8SMnW6MfvMRh7H0TWmaCO7M6oRlw0/A2tVMptr1VVdpfV3ha5luKqh59
         wbu9dGi9RL/fDTAivO7thmmXUUD5B8UGmlTkUHOBBLSYH/6jrq1RSpgm3yyXG8FMdA1f
         g77KnFZ46bx2jctJ/dvWP5euvK5lB6lYU0l3o9EQsmokAXZrPIfWp98i38OTrWKcyf6/
         xwrAu5546B9yOppchQk4oUfPY56oQrxKDrFbTN4ju6jm6/1o6XC+/rMwkfgcD2sTbLn+
         eZvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623298; x=1798228098;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eanhE0MR8YMe3yTyM1KsF+YxPA26lZ+/KLWtocVQ7xU=;
        b=GcBMNgOJxK/3dETsv556qKQB8Ukkdi0wAST0s4hYqxxu9eem2//x9KeF4k6otmlSxS
         qDs4bG1O0SjPK+j+5I+dFA2O5U1J5UtHBFv89Rcmy4EqWtCazkkZRItmwR/cy96HZOuu
         HONFXhZ1gylVc6nwQ69cgUpypUHa5/ZgMaUEAYLj/g/3UgKbe55+DTudNrHo2T06FhU9
         AkDBQKIATEuufbSWiqa71FWBFPW3YhfqJQW6PjAC2ZaGnmeyiebSf5yH1wnHYEtInCY0
         0uq6hHUVE6jBh0SoF15jxes8jxSbv+57lojhthd2RzOa+hoO9gdOjA+AZCJ1DzF/IbJD
         7cAA==
X-Gm-Message-State: AB4q+uHzUj3CeHZ5N+zr7uK++Xzz14BrRe2vdALsJ5coHsLJgQArxZWb
	pj1HopBv/bSns5s7ROBxrLw51nb72HdlUO3nawEHTAIb4P6h1ephzOH5fDUtpw==
X-Gm-Gg: AZFdTZeS52Qw8i9D8qrQeVfLT7vHz4pYs2Ql3eTX9dB95t8wDwpWAkHzEEqWmo4UAXI
	1Ip2N8gHF2Ptm7dM1YSNB+kzj7es8eEBejhKLHZCEaJLZ47ZKgGAdn0zjlTE2JWWPJzC85GYy24
	UL18Tb4b/3iW3Fyv46kTUExAXEwDUYwz1DoD357yFOfIJA+D/9UN8W67V4DHjaUmiWEmRsdCcz1
	bVTOU8ZXv2l8DJxn9B4qPNfiUpN3JgyPVQqle5B9HwsGXZPnw8+K2H+3fRAUFfnbNjIR9obfpkV
	OaPLD88sRt5N/KYpBdGU1JufIEMdvGbVBjMT0p2vMtVY897T6ntG8VcLRyXqpTmo8OmmRIbMni7
	ferVUgGOQrAeSjHfXjFKsREd2+E3LT0vMqmIeGoo1hvM+v0HDKwrknQAkWb2bmn9osTH1pQwFYI
	y2U6ddfqhMc/d6bBT0M/59Ry2nk1hfDhi9bcYHePq1ciuZw8kIgtVRUuUAqZ0Es31w5dckqvCZN
	wPEId2WR5SYh4we6cfec1anMCzTQVqLHMI2zPdFeAU/z3hHc5EV6LrZmHQvlfAsdw/2WYfMAd5m
	uqo3zG4+S3KjD5pUjK9J+UIFKl8tJMYP6Sr7q1FZWZ9U6UFof0ZwXO8DTbT+V0UuP0KdmeLi1CV
	BQsS4slZcFAOfAd6AE5yZHuxTbmc4Mq8oEqnrNrr06TRWCNop
X-Received: by 2002:a17:90b:4d0b:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9701df0e4mr4980218a91.54.1797623297673;
        Fri, 18 Dec 2026 11:48:17 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-45.us-west-2.compute.amazonaws.com. [3.42.157.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm865301a91.0.2026.12.18.11.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:48:17 -0800 (PST)
Message-Id: <pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
In-Reply-To: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
From: "Patrick =?UTF-8?Q?L=C3=BChne?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 19:48:14 +0000
Subject: [PATCH v2 0/2] commit-graph: fail instead of writing wrong parents when merging layers
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: Derrick Stolee <stolee@gmail.com>,
    Elijah Newren <newren@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <me@ttaylorr.com>,
    Patrick =?UTF-8?Q?L=C3=BChne?= <patrick@luehne.de>

When ‘git commit-graph write --split’ merges layers and one of the commits
in them can’t be looked up, Git currently either aborts with a BUG() or, if
base layers are retained, silently records a wrong parent edge.

At GitHub, we’ve run into both. The wrong parent edges are particularly
problematic because later commit graph writes retain them. In some cases
that we observed, such wrong edges formed cycles, which later made ‘git
multi-pack-index write --bitmap’ crash. Wrong edges that don’t form cycles
can silently cause queries such as ‘git branch --contains’ to produce wrong
answers.

This series makes ‘git commit-graph write’ fail cleanly in both cases.

 * Patch 1 replaces the BUG() with die() to prevent a problematic write from
   dumping core and leaving commit-graph-chain.lock behind.

 * Patch 2 rejects cached parent positions that point into the layers being
   rewritten so that the write fails instead of recording a wrong parent
   edge. It also adds a test for each code path that writes parent edges.

This series is based on maint, but these issues are not regressions in the
Git 2.98 cycle. Both have been around since 2019, so this series isn’t
urgent. We’ve been running v1 of these patches in production at GitHub.

Changes since v1:

 * Moved the check for stale parent positions into
   find_commit_pos_in_graph(), which now searches for the commit by its
   object ID if the cached position is outside the given graph (suggested by
   Patrick Steinhardt).

 * Squashed the tests into the fix (suggested by Patrick Steinhardt).

 * Added a NEEDSWORK comment about making the commit graph data slab part of
   struct commit_graph (suggested by Patrick Steinhardt).

 * Added the new sentence to the comment on
   prepare_layer_with_missing_parent() instead of rewriting the comment
   (pointed out by Patrick Steinhardt and Junio).

 * Explained which wrong parent edges get written (asked by Patrick
   Steinhardt).

 * Quoted commands in the commit messages (suggested by Patrick Steinhardt
   and Junio).

Patrick Lühne (2):
  commit-graph: die instead of BUG() on a missing parent
  commit-graph: don’t write stale parent positions when merging layers

 commit-graph.c                |  15 +++--
 t/t5324-split-commit-graph.sh | 100 ++++++++++++++++++++++++++++++++++
 2 files changed, 111 insertions(+), 4 deletions(-)


base-commit: 03b41523c576f26ad34085378717a0c1b287470f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2361%2Fpluehne%2Fpluehne%2Fcommit-graph-fail-instead-of-writing-wrong-parents-when-merging-layers-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2361/pluehne/pluehne/commit-graph-fail-instead-of-writing-wrong-parents-when-merging-layers-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2361

Range-diff vs v1:

 1:  394accc4c1 ! 1:  95bb56b425 commit-graph: die instead of BUG() on a missing parent
     @@ Commit message
          cannot find the parent of its children and runs into this BUG()
          (addressed in this commit) or records an incorrect parent edge, which
          results in crashes and wrong results in later Git operations (addressed
     -    in the next two commits).
     +    in the next commit).
      
          We also observe this BUG() when a commit is briefly unreadable while
          close_reachable() collects the commits to be written (for example
 2:  7c7f665078 ! 2:  54848ca4ce t5324: demonstrate wrong parent edges after merging layers
     @@ Metadata
      Author: Patrick Lühne <patrick@luehne.de>
      
       ## Commit message ##
     -    t5324: demonstrate wrong parent edges after merging layers
     +    commit-graph: don’t write stale parent positions when merging layers
      
     -    When git commit-graph write --split merges a layer that lists a commit
     +    When ‘git commit-graph write --split’ merges a layer that lists a commit
          whose object cannot be found and retains the base layers below it, the
          write might succeed but silently record a child with an incorrect parent
     -    in the new layer. git commit-graph verify would then report
     +    in the new layer. ‘git commit-graph verify’ would then report
      
            commit-graph parent for <child> is <other commit> != <parent>
      
     @@ Commit message
          the race condition described in the previous commit. The wrong parent
          edges sometimes formed cycles, which later crashed the multi-pack-index
          bitmap writer. Wrong parent edges that don’t form a cycle can silently
     -    give wrong answers to queries such as git branch --contains.
     +    give wrong answers to queries such as ‘git branch --contains’.
      
     -    Add three variants of a test that demonstrates the issue and mark them
     -    as known breakages, which the next commit fixes. The test creates a
     +    When ‘git commit-graph write --split’ merges layers,
     +    merge_commit_graph() only keeps the commits it can look up. If a parent
     +    commit temporarily cannot be looked up, this can cause it to be dropped
     +    while its children are kept. If this happens, the dropped parent’s
     +    position is cached by insert_parent_or_die() when handling the children,
     +    but this position is relative to the existing chain.
     +
     +    Later on, write_graph_chunk_data() and write_graph_chunk_extra_edges()
     +    write the children but fail to find their parent among the commits being
     +    written. They then read the parent’s cached position using
     +    find_commit_pos_in_graph(). However, this relative position only still
     +    refers to the intended commit if the layers of the existing chain up to
     +    the parent are not being rewritten. Otherwise, the position now points
     +    at whatever commit the new layer stores there, and the children are
     +    written with that wrong parent. If the position is past the end of the
     +    new chain, readers reject it as invalid instead.
     +
     +    Do not return cached positions from find_commit_pos_in_graph() if they
     +    fall outside the layers being retained, and search for the commit by its
     +    object ID instead. This search fails for the dropped parent, making the
     +    write fail cleanly with an error without touching the existing chain.
     +
     +    The other callers of find_commit_pos_in_graph() are unaffected, as valid
     +    cached positions always fall within the given graph.
     +
     +    With bb5da75d61 (commit: use commit graph in
     +    `lookup_commit_reference_gently()`, 2026-02-16), merge_commit_graph()
     +    may keep such a commit in some cases, but the write would later fail
     +    with a different error (“unable to parse commit”). Even then, this
     +    doesn’t solve the issue because the commit can still be dropped, causing
     +    its children to be written with a wrong parent. Specifically, this
     +    happens if none of the commit’s children has been read from the commit
     +    graph when merge_commit_graph() reaches it, for example because the
     +    children are neither ref tips nor parents of new commits.
     +
     +    The root cause is that the commit graph data slab is global, so cached
     +    positions aren’t tied to the chain they were read from. As fixing that
     +    requires a larger refactoring, leave a NEEDSWORK comment about it above
     +    find_commit_pos_in_graph().
     +
     +    Add three variants of a test for this scenario. The test creates a
          commit graph layer with commits meeting the necessary preconditions (see
          prepare_layer_with_missing_parent()) on top of a base layer, removes the
          object of one of the commits in that layer, and then merges the layer,
     @@ Commit message
      
          [1] https://lore.kernel.org/git/20200327084248.GA607390@coredump.intra.peff.net/
      
     +    Helped-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Patrick Lühne <patrick@luehne.de>
      
     + ## commit-graph.c ##
     +@@ commit-graph.c: static int search_commit_pos_in_graph(const struct object_id *id, struct commit_
     + 	return 0;
     + }
     + 
     ++/*
     ++ * NEEDSWORK: The commit graph data slab is global, so a cached position
     ++ * is not tied to the commit graph it was read from. Making the slab part
     ++ * of struct commit_graph would prevent positions from being resolved
     ++ * against the wrong chain and make the range check below unnecessary.
     ++ */
     + static int find_commit_pos_in_graph(struct commit *item, struct commit_graph *g, uint32_t *pos)
     + {
     + 	uint32_t graph_pos = commit_graph_position(item);
     +-	if (graph_pos != COMMIT_NOT_FROM_GRAPH) {
     ++	if (graph_pos != COMMIT_NOT_FROM_GRAPH &&
     ++	    graph_pos < g->num_commits + g->num_commits_in_base) {
     + 		*pos = graph_pos;
     + 		return 1;
     + 	} else {
     +
       ## t/t5324-split-commit-graph.sh ##
      @@ t/t5324-split-commit-graph.sh: test_expect_success 'temporary graph layer is discarded upon failure' '
     - '
     - 
     - # Create commit X and its child Y and write them as a new commit-graph
     --# layer to trigger the problematic layer merges below. The merge must
     --# reach X before Y because reading Y first would cause X to be loaded as
     --# well and not dropped. To ensure that, separate Y from the new commits
     --# by a child Z, avoid tags, and generate X and Y until the object ID of
     --# X sorts before that of Y.
     -+# layer to trigger the problematic layer merges below. Any commits passed
     -+# as arguments are added as parents of Y before X, making Y a merge
     -+# commit. The layer merge must reach X before Y because reading Y first
     -+# would cause X to be loaded as well and not dropped. To ensure that,
     -+# separate Y from the new commits by a child Z, avoid tags, and generate
     -+# X and Y until the object ID of X sorts before that of Y.
     + # well and not dropped. To ensure that, separate Y from the new commits
     + # by a child Z, avoid tags, and generate X and Y until the object ID of
     + # X sorts before that of Y.
     ++#
     ++# Any commits passed as arguments are added as parents of Y before X,
     ++# making Y a merge commit.
       prepare_layer_with_missing_parent () {
      +	local other_parents= &&
      +	for parent in "$@"
     @@ t/t5324-split-commit-graph.sh: test_expect_success 'merging all layers fails gra
       
      +test_merge_with_missing_parent () {
      +	local which_parent="$1" other_parents="$2" &&
     -+	test_expect_failure "merging a layer does not write a wrong $which_parent if a commit is missing" '
     ++	test_expect_success "merging a layer does not write a wrong $which_parent if a commit is missing" '
      +		test_when_finished rm -rf merge-missing-parent &&
      +		git init merge-missing-parent &&
      +		(
 3:  e835db8482 < -:  ---------- commit-graph: don’t write stale parent positions when merging layers

-- 
gitgitgadget
