Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209385;
	b=fwxKkVZSKPGJbuAMQlmOWZ07iy+RizD3v6bTFQDbQbH4DEXBwdurbABOXIr68ECpnzWI
	 zE/Pf4Wjq+v3mESOb8nXeAU+KLWJhNSqKyEjG+APcD5jNaGuaLOt7JWxOMZgd3gMsJKt2
	 bhMrSIU9wV/rCLpCm1/4YxwLmKl3ABwbmeh+Od5eWZ5Igzx13NlAWWHfQHrsCjEc+lJTb
	 xFEKTZTqtl6Pw1nzD+p1XmlWikfOvu/hUaZbZ86oa6q5zNxTKgfEkLXakdxcmDYZjnvl0
	 MdP/eCPREvv+owUxuLh1k2TIZR6KrpNgBumglTTBfYb0cukiw/dCiM1FHoJhcoX36dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yx6a1ac/IKHLjK7gLnr9lFpG08oI8alYNZH0o2a+oGY=;
	b=mtNV6kxljJQgW757peaX2dly4vSQz+gX6laRZfagnBI6hSWjhB6WGh9mfuiTFSg19KLJ
	 5mh9GZY7bqxtLkkIJxDJfirwk9KhGuzZ2zu2uLbNPFalmra1qXXtkVwANPrKTrX0nkDXF
	 l2jqY0lRgcqbz0VfyNk6OOd/F9qHJe+4denaN2jwc1r/1q75zbuC5O8yn2bj3hltCLEQ4
	 DchZi6eL9BucCEOB9D9fCaaPZtf66kydseEBU2VSMJbiTdsmNtZCxnUFyxpb5BveeQRg/
	 +AFdckHkd0mKmVT/ScvZW/FGCmVuJbgCdqAAP7tpot0JoC+HgEtt5fQvnomAKCzmpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlM9llNV;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ADF606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1ADF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlM9llNV
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so5670608eec.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209384; x=1798814184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yx6a1ac/IKHLjK7gLnr9lFpG08oI8alYNZH0o2a+oGY=;
        b=wlM9llNVLF6zTiVC8RrIUq9ATEQbJ+oVJDXhI42fvFyZPz3O6rmVSDkeX4CXizPFS3
         +k/xPW1jESvpTOXMQ5Q1Xm2/QoyaviXPS5VZZnYQO900R1k+s0i6G0z3/2H8H7DSqWhG
         xh+20AuF82b7D3uJLT6nOBCO3zAKHJWwWFzcKDpHID2ocn+rHCKmM8jRFZBEGttbM7ux
         pgDoWWhJJUdcgMb4YqLoIiRPD2emskeNUdd4uZkqYpbPu4zcO2udxgrclC/lLDAgGwog
         +sOH0JJrmwSsr1H7sZtr+4D25FBk2iAz8jQ/rTxvG25nXhGjPravxqxGQyA0SZk5Si6U
         deNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209384; x=1798814184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yx6a1ac/IKHLjK7gLnr9lFpG08oI8alYNZH0o2a+oGY=;
        b=uNDKLhOxYA8O9bsq8/ndjyUN4Oh6earvknBaZsCc2n97irwuq4WvwjG+yYfp2qqBWc
         wZx2iZ8a2/QtxCnA2V2aX/rUe7+Ge7Y3dtAtYStvTt05woLu+xmdQnL//YXIQhzdOfIB
         c+JF7tpQ4pgfqPz+wgIn46zET5XFfQ3jcQ+kugC7xTlcnfoE1kIzVhEtrRIS/1WgY4qw
         7VCNiEcTm3r+j7rbVRorBjFaTH2mMZZDM6RvHyVUeNy0r/1XL/+RvysFZzO+kuH9FXOr
         WgrG6qDZb2Dwl4MGXqlpLcu4UJVqdH0RxE4aKvtyEFRideEYFaPXBxA46Q9a0Nng1Ktz
         RTpQ==
X-Gm-Message-State: AB4q+uESVO+klAprZ7rUWoALSrlF7BQZi+FQRP9S0Mn+QetCxEKdYdmA
	yQrCN4Q3cpPMtbX8XQSvjP1WoXnSmTRXUH9CG2y0XtpZB4xdKnuuMs71pl+0vw==
X-Gm-Gg: AZFdTZcUfjfhzJ65/VCe7e/uPy+JowT015++X82HKDgbEEdj/1OAiByjPhBrcQyOsyE
	Iyvj4lO9ADh0ehh2cQLeZ8GybtMXc07ctW5LarDMWPMcOUnH/Mov7bOtn/USRMnZ8516KGZKR5b
	8ABOpuUdxk+BZpPpZQCzi6RtuPCrn+jU7fk0pWTreIP9y4xdFJxtQhgNqvmHDY7yDUKFF+qixNC
	8fbpjrttH2erQS+m2QAezaVtSw104nq6/Sv1hPtRzcsVpIw9zdtaHtO8aHqDw2d4oqzkgUnOIUu
	sDh9+tjmqEH995dDCjNOOaR7nyrXuwXRqpib1oLybEJSrSQnMQXukh5Arc39un+nemSXu+UQVqQ
	ua6UhYIviCEcJZyoabPVAzq81f5hLcpaAIQuHKFwPnY2vSCuC1XxjNQompC+S4DuvVxLP2kLFf7
	pzider+CACnIZyTcpbwhI6maEEbnruOluqcrVMR52uOTMITFwNn8xQzzbVbvF9jHpAsubTiRAsl
	A8er/i26tpaFrb02z+wGek0jH9L1NTO3EA7B3GA4iaatwWtiZPNUAP7RtLi8JxQGn/kB1hmkvLl
	oTxgJ9xsQ6Gpd6fXHbA99cQt3N9W56Il9ZP88leYg23ny+Mp06XJzmChaheNzhoVhQw/GL6c/Y2
	2IxLtv/+RNnTNTl6otGKo49f5CsEvQoS0Q6b8vfDH
X-Received: by 2002:a05:7300:7256:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38b2787b77dmr16415234eec.11.1798209383520;
        Fri, 25 Dec 2026 06:36:23 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm33965577eec.0.2026.12.25.06.36.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:36:23 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: [PATCH v4 0/4] history: refuse to rewrite branches used by other worktrees
Date: Fri, 25 Dec 2026 20:06:12 +0530
Message-ID: <20261225143616.96847-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219133346.87129-1-aniketgupta3001@gmail.com>
References: <20261219133346.87129-1-aniketgupta3001@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"git history" rewrites local branches even if another worktree has them
checked out, is rebasing them or is bisecting them. This series makes it
refuse to do that.

One side effect: the branches are now looked up before the editor
opens. If the editor moves a branch that is being rewritten, the
update fails with "cannot lock ref" and nothing changes. The files
backend already did this, and reftable used to follow the move.

Checking again at the time of the ref update, as Patrick suggested, is
not part of this series. A worktree that starts using a branch after the
check, for eg while the editor is open, goes unnoticed.

jm/worktree-rebase-bisect-checked-out has since been merged, so this is
based on master at b8df996a24 (The first batch of Git 2.99 cycle,
2026-12-24).

Changes since v3:

 - New patch 1 moves the checked-out branch state of branch.c into
   struct repository, as Junio suggested.

 - New patch 2 fixes the --update-refs=head hint that "squash" already
   prints on master. It was shown even if that mode would fail too. The
   same advice in git-history.adoc now has a condition.

 - Patch 3 (v3's patch) suggests --update-refs=head only if HEAD
   contains the commit, as Junio pointed out. The hint of "squash" is
   also left out if another worktree uses the current branch or a rebase
   is in progress in the current worktree. The documentation of
   --update-refs=head is reworded to match.

 - New patch 4 refuses to rewrite a detached HEAD during a bisect,
   because "git bisect reset" would leave the rewrite on no branch.

Aniket Gupta (4):
  branch: move checked-out branch state into struct repository
  history: suggest --update-refs=head only if it can work
  history: refuse to rewrite branches used by other worktrees
  history: do not rewrite a detached HEAD while bisecting

 Documentation/config/advice.adoc |   7 +-
 Documentation/git-history.adoc   |  21 +-
 branch.c                         | 124 +++++++---
 branch.h                         |  29 ++-
 builtin/branch.c                 |  12 +-
 builtin/fetch.c                  |   5 +-
 builtin/history.c                | 193 ++++++++++++++-
 ref-filter.c                     |   3 +-
 repository.c                     |   3 +
 repository.h                     |   5 +
 sequencer.c                      |   3 +-
 t/t3450-history.sh               | 391 +++++++++++++++++++++++++++++++
 t/t3455-history-squash.sh        |  32 +++
 13 files changed, 757 insertions(+), 71 deletions(-)

Range-diff against v3:
-:  ---------- > 1:  3b1cdd7cf5 branch: move checked-out branch state into struct repository
-:  ---------- > 2:  d7aa9eaab8 history: suggest --update-refs=head only if it can work
1:  935bdb3548 ! 3:  e8a56cd0f2 history: refuse to rewrite branches used by other worktrees
    @@ Commit message
         away.
     
         Mention --update-refs=head with the existing advice.historyUpdateRefs
    -    hint, except when --update-refs=head would refuse as well.
    +    hint, but only if HEAD contains the commit and --update-refs=head would
    +    not refuse as well. Apply the latter condition to the hint of "squash",
    +    too.
     
         Reported-by: Toon Claes <toon@iotcl.com>
         Reported-by: Nikita Bobko <nikita@nbobko.com>
    @@ Documentation/config/advice.adoc: all advice messages.
     -		cannot be rewritten as a descendant of the squashed commit, to
     -		tell the user about `--update-refs=head`.
     +		Shown when `git history` refuses to rewrite a local branch that a
    -+		worktree uses, if `--update-refs=head` would avoid the refusal.
    -+		Also shown when `squash` cannot rewrite a local branch as a
    -+		descendant of the squashed commit.
    ++		worktree uses, or when `squash` cannot rewrite a local branch as
    ++		a descendant of the squashed commit, to suggest
    ++		`--update-refs=head` if that would work.
      	ignoredHook::
      		Shown when a hook is ignored because the hook is not
      		set as executable.
    @@ Documentation/git-history.adoc: empty.
     +refused: a rewrite gives the commits new IDs, so bisect could end up
     +reporting a commit that is no longer on the branch. With `branches`, the
     +command refuses to run if it would rewrite any such branch. With `head`,
    -+only the current branch is rewritten, so the command refuses only if
    -+another worktree uses it. In both modes the command also refuses to
    -+rewrite `HEAD` while a rebase is in progress in the current worktree.
    ++the current branch is the only one it can rewrite, so no other branch is
    ++checked. In both modes the command also refuses to rewrite `HEAD` while a
    ++rebase is in progress in the current worktree.
      
      EXAMPLES
      --------
     
      ## branch.c ##
    -@@ branch.c: struct checked_out_branch {
    +@@ branch.c: struct checked_out_branches {
    + 	struct strmap paths;
    + 	/* Like "paths", without the "update-ref" branches. */
    + 	struct strmap worktree_paths;
    ++	char *current_worktree_path;
    + };
      
    - static struct checked_out_branch *checked_out_branches;
    - static size_t checked_out_branches_alloc, checked_out_branches_nr;
    -+static char *current_worktree_path;
    - 
    - static void register_checked_out_branch(const char *prefix, const char *name,
    - 					const char *path,
    -@@ branch.c: static void prepare_checked_out_branches(void)
    + static void register_checked_out_branch(struct checked_out_branches *branches,
    +@@ branch.c: get_checked_out_branches(struct repository *r)
      		if (wt->is_bare)
      			continue;
      
     +		if (wt->is_current)
    -+			current_worktree_path = xstrdup(wt->path);
    ++			branches->current_worktree_path = xstrdup(wt->path);
     +
      		if (wt->head_ref) {
    - 			register_checked_out_branch("", wt->head_ref, wt->path,
    - 						    BRANCH_CHECKOUT_KIND_CHECKOUT);
    -@@ branch.c: const char *branch_bisecting(const char *refname)
    + 			register_checked_out_branch(branches,
    + 						    "", wt->head_ref, wt->path,
    +@@ branch.c: void checked_out_branches_free(struct checked_out_branches *branches)
    + 		free(branches->items[i].path);
    + 	}
    + 	free(branches->items);
    ++	free(branches->current_worktree_path);
    + 	strmap_clear(&branches->paths, 0);
    + 	strmap_clear(&branches->worktree_paths, 0);
    + 	free(branches);
    +@@ branch.c: const char *branch_bisecting(struct repository *r, const char *refname)
      	return NULL;
      }
      
    -+const char *branch_used_elsewhere(const char *refname)
    ++const char *branch_used_elsewhere(struct repository *r, const char *refname)
     +{
    -+	prepare_checked_out_branches();
    -+	for (size_t i = 0; i < checked_out_branches_nr; i++) {
    -+		struct checked_out_branch *b = &checked_out_branches[i];
    ++	struct checked_out_branches *branches = get_checked_out_branches(r);
    ++	const char *current = branches->current_worktree_path;
    ++
    ++	for (size_t i = 0; i < branches->nr; i++) {
    ++		struct checked_out_branch *b = &branches->items[i];
     +
     +		if (strcmp(refname, b->refname))
     +			continue;
     +		if (b->kind == BRANCH_CHECKOUT_KIND_CHECKOUT &&
    -+		    current_worktree_path &&
    -+		    !strcmp(b->path, current_worktree_path))
    ++		    current && !strcmp(b->path, current))
     +			continue;
     +		return b->path;
     +	}
    @@ branch.c: const char *branch_bisecting(const char *refname)
       * 'force' can be used when it is OK for the named branch already exists.
     
      ## branch.h ##
    -@@ branch.h: const char *branch_checked_out(const char *refname);
    +@@ branch.h: const char *branch_checked_out_worktree(struct repository *r,
       */
    - const char *branch_bisecting(const char *refname);
    + const char *branch_bisecting(struct repository *r, const char *refname);
      
     +/*
     + * Like branch_checked_out(), but ignore the checkout of the current
    -+ * worktree. A branch that the current worktree is rebasing or bisecting
    -+ * is still reported.
    ++ * worktree of 'r'. A branch that the current worktree is rebasing or
    ++ * bisecting is still reported.
     + */
    -+const char *branch_used_elsewhere(const char *refname);
    ++const char *branch_used_elsewhere(struct repository *r, const char *refname);
     +
      /*
       * Check if 'name' can be a valid name for a branch; die otherwise.
    @@ builtin/history.c: static int parse_ref_action(const struct option *opt, const c
     +	return ret;
     +}
     +
    -+static bool head_mode_would_refuse(struct repository *repo,
    -+				   const struct string_list *used,
    -+				   const char *head_target)
    ++static bool head_mode_would_refuse(struct repository *repo)
     +{
    -+	return (head_target && string_list_has_string(used, head_target)) ||
    -+	       rebase_in_progress(repo);
    ++	char *head_target = refs_resolve_refdup(get_main_ref_store(repo),
    ++						"HEAD", 0, NULL, NULL);
    ++	bool ret = (head_target && starts_with(head_target, "refs/heads/") &&
    ++		    branch_used_elsewhere(repo, head_target)) ||
    ++		   rebase_in_progress(repo);
    ++
    ++	free(head_target);
    ++	return ret;
     +}
     +
    -+static void collect_used_branches(const struct commit *commit,
    ++static void collect_used_branches(struct repository *repo,
    ++				  const struct commit *commit,
     +				  struct string_list *used,
     +				  bool *rewrites_head)
     +{
    @@ builtin/history.c: static int parse_ref_action(const struct option *opt, const c
     +			*rewrites_head = true;
     +		if (decoration->type != DECORATION_REF_LOCAL)
     +			continue;
    -+		path = branch_used_elsewhere(decoration->name);
    ++		path = branch_used_elsewhere(repo, decoration->name);
     +		if (path)
     +			string_list_append(used, decoration->name)->util =
     +				xstrdup(path);
    @@ builtin/history.c: static int revwalk_contains_merges(struct repository *repo,
     -	if (get_revision(&revs)) {
     -		ret = error(_("replaying merge commits is not supported yet!"));
     +	if (action == REF_ACTION_BRANCHES)
    -+		collect_used_branches(original, &used, &rewrites_head);
    ++		collect_used_branches(repo, original, &used, &rewrites_head);
     +
     +	while ((commit = get_revision(&revs))) {
     +		if (commit->parents && commit->parents->next) {
    @@ builtin/history.c: static int revwalk_contains_merges(struct repository *repo,
     +			goto out;
     +		}
     +		if (action == REF_ACTION_BRANCHES)
    -+			collect_used_branches(commit, &used, &rewrites_head);
    ++			collect_used_branches(repo, commit, &used,
    ++					      &rewrites_head);
     +	}
     +
     +	if (action == REF_ACTION_HEAD && head_target &&
     +	    starts_with(head_target, "refs/heads/")) {
    -+		const char *path = branch_used_elsewhere(head_target);
    ++		const char *path = branch_used_elsewhere(repo, head_target);
     +
     +		if (path)
     +			string_list_append(&used, head_target)->util =
    @@ builtin/history.c: static int revwalk_contains_merges(struct repository *repo,
     +			error(_("cannot rewrite branch '%s' used by worktree at '%s'"),
     +			      branch, path);
     +		}
    -+		if (action == REF_ACTION_BRANCHES &&
    -+		    !head_mode_would_refuse(repo, &used, head_target))
    ++		/* "rewrites_head" also tells us that HEAD contains "original" */
    ++		if (action == REF_ACTION_BRANCHES && rewrites_head &&
    ++		    !head_mode_would_refuse(repo))
     +			advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
     +					  _("Use --update-refs=head to rewrite only "
     +					    "the current branch and leave such branches "
    @@ builtin/history.c: static int setup_revwalk(struct repository *repo,
      	if (ret < 0)
      		goto out;
      
    +@@ builtin/history.c: static int resolve_squash_range(struct repository *repo,
    + 		 */
    + 		ret = error(_("the following branches cannot be rewritten as "
    + 			      "descendants of the squashed commit:%s"), branches.buf);
    +-		if (head_mode_can_rewrite(repo, tip))
    ++		if (head_mode_can_rewrite(repo, tip) &&
    ++		    !head_mode_would_refuse(repo))
    + 			advise_if_enabled(ADVICE_HISTORY_UPDATE_REFS,
    + 					  _("Use --update-refs=head to rewrite "
    + 					    "only the current branch and leave "
     
      ## t/t3450-history.sh ##
     @@ t/t3450-history.sh: test_expect_success 'raises an error with unknown argument' '
    @@ t/t3450-history.sh: test_expect_success 'raises an error with unknown argument'
     +		done
     +	)
     +'
    ++
    ++test_expect_success 'no hint if HEAD does not contain the commit' '
    ++	test_when_finished "rm -rf repo wt" &&
    ++	git init repo --initial-branch=main &&
    ++	(
    ++		cd repo &&
    ++		test_commit first &&
    ++		git checkout -b topic &&
    ++		test_commit second &&
    ++		test_commit third &&
    ++		git checkout main &&
    ++		test_commit on-main &&
    ++		git worktree add ../wt topic &&
    ++
    ++		test_must_fail git history drop second 2>err &&
    ++		test_grep "^error: cannot rewrite branch .topic. used by worktree at" err &&
    ++		test_grep ! "^hint:" err
    ++	)
    ++'
    ++
    ++test_expect_success 'squash gives no hint if --update-refs=head would refuse' '
    ++	test_when_finished "rm -rf repo wt" &&
    ++	git init repo --initial-branch=main &&
    ++	(
    ++		cd repo &&
    ++		test_commit base &&
    ++		test_commit one &&
    ++		test_commit two &&
    ++		test_commit three &&
    ++		git branch mid HEAD~2 &&
    ++
    ++		test_must_fail git history squash --no-edit base..two 2>err &&
    ++		test_grep "^hint: .* --update-refs=head" err &&
    ++
    ++		git worktree add --force ../wt main &&
    ++		test_must_fail git history squash --no-edit base..two 2>err &&
    ++		test_grep "^error: the following branches cannot be rewritten" err &&
    ++		test_grep ! "^hint:" err &&
    ++		git worktree remove ../wt &&
    ++
    ++		test_must_fail git rebase --exec false HEAD~1 &&
    ++		test_must_fail git history squash --no-edit base..two 2>err &&
    ++		test_grep "^error: the following branches cannot be rewritten" err &&
    ++		test_grep ! "^hint:" err
    ++	)
    ++'
     +
      test_done
-:  ---------- > 4:  1369fa7d81 history: do not rewrite a detached HEAD while bisecting

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.54.0 (Apple Git-157)

