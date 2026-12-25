Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209388;
	b=NgA6ICPCDHbjpLZOOw+cR1+qvaBcqjCR2VTOMnIdiWAe2nCTSHTEOJGy8uvTKv+mvEtq
	 U8eqwkPk1+tLJYg5CNj1I62czPFJpWMoV1+iBZi9Yd3lYANccq1l4TcapH88+b3APZX1g
	 3n+UazGO/K6oKIXp1y+lq5GPcJmZoKuF3PWcD2qjpotDhypARyb4W8SYsrXeNKcuUPpZ1
	 qQrbNhsnFY65r+84oQ1gAoE7w1kl/+ywVqa/bMaWMEWKCTIhPO0yZ0fNEBXK1l92diqo1
	 3PDgwy04npxi5o62v8WuFwn72IDtWHBg3Os3ektUeRr+/E6f5oOhnDYcRhXaNC30Sbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aOJh5/Kk8QMOPrupIDCCkRf2mqg5gIA7Fd7EULIVYD4=;
	b=s8XUTuw1fTy9pkE8JLqB2wQuHa2lls+FOjaPUeLKDuGJwDtrmP5k/wKOdACjpP22xW5r
	 0fDWHiQgA1fjTyhYLqPC6Cd/6JSe7hle7odrMxgreWgJeUZ446AQNui/acM461Qimku1j
	 dxUhoknf5sdV/UCd+xTUHr7jOJDqNiRraPeVULMCvpFEXSlQ1QKsiAGX9dr7AyyaFF7Gd
	 jdLkgErgESrUqf+pkUZxs3md892TkqUI2JgNlqeM/cvh69C9KvgaKZIBFKYMD7hP8lAgu
	 JRlFg6qESevDrQYT0ba2d4Iya8bIwjGwNaeuWFdGFzcQN8Leon6kyPoMRAfOZ1THTmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmzdjbSK;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A102606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A102606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmzdjbSK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so4137160eec.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209387; x=1798814187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOJh5/Kk8QMOPrupIDCCkRf2mqg5gIA7Fd7EULIVYD4=;
        b=QmzdjbSKH2k4+z5uwgPpSfxanyapGg7PUwO+FrBwnTc/qnwQeuPsQUrLgxKwyQHv1I
         w6mNHH/4zaPCd78XMW8NpRQU2xsaEgnO4ldyKpSO8Nr8LNKP4EdT0JsItj1b8tvToNZ3
         lzh+XWtMGr5suzUqubsZS8XjAg2Ai26VK+xNBBh6sWIqbd2z9erfKWz/kbZlNSI2GNej
         18RhYbM1gCZ/hz2N3ecm69PzD6ijW5mlmtwpN1hXlpczWINwCmR2oswsxDhSIzYtomp3
         Cs8fUVIF9pHCrhMc6OxKZhR3TKjAzN3crC1I4z289w90YOJ0WRI0Bv/p7Ljli9DlPANY
         +8zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209387; x=1798814187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aOJh5/Kk8QMOPrupIDCCkRf2mqg5gIA7Fd7EULIVYD4=;
        b=pkLpa+rxc05lRD3GXklbzAdaOBLFZ2mlQRZROVSLurqhTSnDgA6v2eWsNZB8XE4SLr
         nvckMfb+1NZWiYdEV59zlhQSFOcNj0CcF7+TdrGvM/Yc49Rya3GbD5416xeNK6m4LE/b
         am1sKhtdtoUsHy0adjb3do9rypWiMWMcXqab71PBMeADNRBw//5RRPQ0G+R/tQ6KzlzY
         VCk2KxhJrhHT+7DxXkjJnDzFrxus/pnGbl8NSVjKVGDrarP2bhinGs+q6sYizzeJ2oWO
         h0pF/zutlVyfYrTivJ0Q3A3phMXF+mKj/jX1Kze48A17f/wRCtgky/++jNhFnTpE2x1w
         fSXA==
X-Gm-Message-State: AB4q+uErn1RhPRW6Tcr5pfDckT98og7NcYT7jb+xq3MgMn8b13m6tfFc
	qmQcknwQP+eBUAq4znf8IiOSpHpGyoxJy3iGiz0vSRpnDQEE53ZHXuiICvbLRA==
X-Gm-Gg: AZFdTZeDvqQi0uYDclGWbWYXspNJzKBeKNxTRsddTmKg/dgyp2zaI0ko3JpSHD2+Fg+
	UAnK7MNAFJ+8ewV4CZIPGoKWa7HWsym6XLBvJs7iwqwN9KVRrTIxX9MJ4YwMzus8T2GRSK/ohbu
	A4skhZGiIlvGhPG4wPVe9qwbFuRC19enlCG90Jg0CPg0+F+yv5ppjGJPhV5QlLv/ENiFRCqCUns
	Cijttu+a0QYGgO+yr7B/mnDFU/J8pSDGMgVKnUxm/cyveIO3KUMl8dtPQlOvO+u28fiW/Wqu1ij
	2FYYtc3u5leZit7uH1ZkDqH5rKQS2fJCgYc3NplbDZ+Bl4TxRD+1hsGG6MrDzxZKG5injDeWaKm
	oH8Q0XBXX0PvNSkBvNS+L3hNsOCfMhUkHfrjieVQ/HuCYwirla4GnT4q8ek33qXywp3HZu/o9eu
	j+VX8te/wRcs/pdkRMi9qjYPdyBvoqWGEJrs39cD4jdc+ggDmgcKJejT/AYANa+f71RN6roSz7Y
	qBybr7Y0IkNUsvnvjPU9f1LngtrJrf/oI6f+cWL24PtsP+Rf9+5cmNCo3xzrmq+ymJmNorZLrvu
	BonuZKHfQze5kk05l6Mfo4ug89BEaBidkdn1F5WLaQtlyV2rUGkPzzTGerCqS3RRGT/pnI/hUQk
	HopRH9nHxA5Sh/BLZm+yiKXr7C4LrxnmEp8M+swr7
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr16571453eec.12.1798209387010;
        Fri, 25 Dec 2026 06:36:27 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm33965577eec.0.2026.12.25.06.36.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:36:26 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: [PATCH v4 1/4] branch: move checked-out branch state into struct repository
Date: Fri, 25 Dec 2026 20:06:13 +0530
Message-ID: <20261225143616.96847-2-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143616.96847-1-aniketgupta3001@gmail.com>
References: <20261219133346.87129-1-aniketgupta3001@gmail.com>
 <20261225143616.96847-1-aniketgupta3001@gmail.com>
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

branch.c remembers in file-scope variables which branches the worktrees
have checked out, are rebasing or are bisecting. It fills them from the
worktrees of the_repository, so they cannot describe any other
repository.

Move them into a structure that struct repository owns, fill it on first
use from the worktrees of that repository and free it in repo_clear().
branch_checked_out(), branch_checked_out_worktree() and
branch_bisecting() now take the repository to look in. All callers pass
the_repository, so there is no change in behavior.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 branch.c         | 101 +++++++++++++++++++++++++++++------------------
 branch.h         |  22 +++++++----
 builtin/branch.c |  12 +++---
 builtin/fetch.c  |   5 ++-
 ref-filter.c     |   3 +-
 repository.c     |   3 ++
 repository.h     |   5 +++
 sequencer.c      |   3 +-
 8 files changed, 100 insertions(+), 54 deletions(-)

diff --git a/branch.c b/branch.c
index 021193f04c..0d2dd7bf35 100644
--- a/branch.c
+++ b/branch.c
@@ -386,11 +386,6 @@ int validate_branchname(const char *name, struct strbuf *ref)
 	return refs_ref_exists(get_main_ref_store(the_repository), ref->buf);
 }
 
-static int initialized_checked_out_branches;
-static struct strmap current_checked_out_branches = STRMAP_INIT;
-/* Like current_checked_out_branches, without the "update-ref" branches. */
-static struct strmap checked_out_worktrees = STRMAP_INIT;
-
 enum branch_checkout_kind {
 	BRANCH_CHECKOUT_KIND_CHECKOUT,
 	BRANCH_CHECKOUT_KIND_REBASE,
@@ -404,38 +399,48 @@ struct checked_out_branch {
 	enum branch_checkout_kind kind;
 };
 
-static struct checked_out_branch *checked_out_branches;
-static size_t checked_out_branches_alloc, checked_out_branches_nr;
+struct checked_out_branches {
+	struct checked_out_branch *items;
+	size_t alloc, nr;
+	struct strmap paths;
+	/* Like "paths", without the "update-ref" branches. */
+	struct strmap worktree_paths;
+};
 
-static void register_checked_out_branch(const char *prefix, const char *name,
+static void register_checked_out_branch(struct checked_out_branches *branches,
+					const char *prefix, const char *name,
 					const char *path,
 					enum branch_checkout_kind kind)
 {
 	char *refname = xstrfmt("%s%s", prefix, name);
 	char *path_copy = xstrdup(path);
 
-	ALLOC_GROW(checked_out_branches, checked_out_branches_nr + 1,
-		   checked_out_branches_alloc);
-	checked_out_branches[checked_out_branches_nr].refname = refname;
-	checked_out_branches[checked_out_branches_nr].path = path_copy;
-	checked_out_branches[checked_out_branches_nr].kind = kind;
-	checked_out_branches_nr++;
+	ALLOC_GROW(branches->items, branches->nr + 1, branches->alloc);
+	branches->items[branches->nr].refname = refname;
+	branches->items[branches->nr].path = path_copy;
+	branches->items[branches->nr].kind = kind;
+	branches->nr++;
 
-	strmap_put(&current_checked_out_branches, refname, path_copy);
+	strmap_put(&branches->paths, refname, path_copy);
 	if (kind != BRANCH_CHECKOUT_KIND_UPDATE_REF)
-		strmap_put(&checked_out_worktrees, refname, path_copy);
+		strmap_put(&branches->worktree_paths, refname, path_copy);
 }
 
-static void prepare_checked_out_branches(void)
+static struct checked_out_branches *
+get_checked_out_branches(struct repository *r)
 {
 	int i = 0;
 	struct worktree **worktrees;
+	struct checked_out_branches *branches = r->checked_out_branches;
 
-	if (initialized_checked_out_branches)
-		return;
-	initialized_checked_out_branches = 1;
+	if (branches)
+		return branches;
+	CALLOC_ARRAY(branches, 1);
+	strmap_init(&branches->paths);
+	strmap_init(&branches->worktree_paths);
+	r->checked_out_branches = branches;
 
-	worktrees = get_worktrees(the_repository);
+	worktrees = get_worktrees(r);
 
 	while (worktrees[i]) {
 		char *wt_gitdir;
@@ -447,14 +452,16 @@ static void prepare_checked_out_branches(void)
 			continue;
 
 		if (wt->head_ref) {
-			register_checked_out_branch("", wt->head_ref, wt->path,
+			register_checked_out_branch(branches,
+						    "", wt->head_ref, wt->path,
 						    BRANCH_CHECKOUT_KIND_CHECKOUT);
 		}
 
 		if (wt_status_check_rebase(wt, &state) &&
 		    (state.rebase_in_progress || state.rebase_interactive_in_progress) &&
 		    state.branch) {
-			register_checked_out_branch("refs/heads/", state.branch,
+			register_checked_out_branch(branches,
+						    "refs/heads/", state.branch,
 						    wt->path,
 						    BRANCH_CHECKOUT_KIND_REBASE);
 		}
@@ -462,7 +469,8 @@ static void prepare_checked_out_branches(void)
 
 		if (wt_status_check_bisect(wt, &state) &&
 		    state.bisecting_from) {
-			register_checked_out_branch("refs/heads/",
+			register_checked_out_branch(branches,
+						    "refs/heads/",
 						    state.bisecting_from,
 						    wt->path,
 						    BRANCH_CHECKOUT_KIND_BISECT);
@@ -474,7 +482,8 @@ static void prepare_checked_out_branches(void)
 						     &update_refs)) {
 			struct string_list_item *item;
 			for_each_string_list_item(item, &update_refs) {
-				register_checked_out_branch("", item->string,
+				register_checked_out_branch(branches,
+							    "", item->string,
 							    wt->path,
 							    BRANCH_CHECKOUT_KIND_UPDATE_REF);
 			}
@@ -485,27 +494,43 @@ static void prepare_checked_out_branches(void)
 	}
 
 	free_worktrees(worktrees);
+	return branches;
 }
 
-const char *branch_checked_out(const char *refname)
+void checked_out_branches_free(struct checked_out_branches *branches)
 {
-	prepare_checked_out_branches();
-	return strmap_get(&current_checked_out_branches, refname);
+	if (!branches)
+		return;
+	for (size_t i = 0; i < branches->nr; i++) {
+		free(branches->items[i].refname);
+		free(branches->items[i].path);
+	}
+	free(branches->items);
+	strmap_clear(&branches->paths, 0);
+	strmap_clear(&branches->worktree_paths, 0);
+	free(branches);
 }
 
-const char *branch_checked_out_worktree(const char *refname)
+const char *branch_checked_out(struct repository *r, const char *refname)
 {
-	prepare_checked_out_branches();
-	return strmap_get(&checked_out_worktrees, refname);
+	return strmap_get(&get_checked_out_branches(r)->paths, refname);
 }
 
-const char *branch_bisecting(const char *refname)
+const char *branch_checked_out_worktree(struct repository *r,
+					const char *refname)
 {
-	prepare_checked_out_branches();
-	for (size_t i = 0; i < checked_out_branches_nr; i++) {
-		if (!strcmp(refname, checked_out_branches[i].refname) &&
-		    checked_out_branches[i].kind == BRANCH_CHECKOUT_KIND_BISECT)
-			return checked_out_branches[i].path;
+	return strmap_get(&get_checked_out_branches(r)->worktree_paths,
+			  refname);
+}
+
+const char *branch_bisecting(struct repository *r, const char *refname)
+{
+	struct checked_out_branches *branches = get_checked_out_branches(r);
+
+	for (size_t i = 0; i < branches->nr; i++) {
+		if (!strcmp(refname, branches->items[i].refname) &&
+		    branches->items[i].kind == BRANCH_CHECKOUT_KIND_BISECT)
+			return branches->items[i].path;
 	}
 	return NULL;
 }
@@ -526,7 +551,7 @@ int validate_new_branchname(const char *name, struct strbuf *ref, int force)
 		die(_("a branch named '%s' already exists"),
 		    ref->buf + strlen("refs/heads/"));
 
-	if ((path = branch_checked_out(ref->buf)))
+	if ((path = branch_checked_out(the_repository, ref->buf)))
 		die(_("cannot force update the branch '%s' "
 		      "used by worktree at '%s'"),
 		    ref->buf + strlen("refs/heads/"), path);
diff --git a/branch.h b/branch.h
index a4e0cbda15..40101454af 100644
--- a/branch.h
+++ b/branch.h
@@ -105,26 +105,34 @@ void create_branches_recursively(struct repository *r, const char *name,
 				 int reflog, int quiet, enum branch_track track,
 				 int dry_run);
 
+struct checked_out_branches;
+
+/*
+ * Free what branch_checked_out() and friends have stored in a repository.
+ */
+void checked_out_branches_free(struct checked_out_branches *branches);
+
 /*
- * If the branch at 'refname' is currently checked out in a worktree,
- * then return the path to that worktree.
+ * If the branch at 'refname' is currently checked out in a worktree of
+ * 'r', then return the path to that worktree.
  */
-const char *branch_checked_out(const char *refname);
+const char *branch_checked_out(struct repository *r, const char *refname);
 
 /*
- * If a worktree has the branch 'refname' checked out, or is rebasing or
+ * If a worktree of 'r' has the branch 'refname' checked out, or is rebasing or
  * bisecting it, return the path of that worktree, or of the last one if
  * there are more. Otherwise return NULL. Unlike branch_checked_out(),
  * this ignores the branches that "git rebase --update-refs" will
  * update, because no worktree has them checked out.
  */
-const char *branch_checked_out_worktree(const char *refname);
+const char *branch_checked_out_worktree(struct repository *r,
+					const char *refname);
 
 /*
  * If the branch at 'refname' is currently used for bisecting in a
- * worktree, then return the path to that worktree.
+ * worktree of 'r', then return the path to that worktree.
  */
-const char *branch_bisecting(const char *refname);
+const char *branch_bisecting(struct repository *r, const char *refname);
 
 /*
  * Check if 'name' can be a valid name for a branch; die otherwise.
diff --git a/builtin/branch.c b/builtin/branch.c
index b536b619bb..296ed8217c 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -285,14 +285,14 @@ static int delete_branches(int argc, const char **argv, int kinds,
 
 		if (kinds == FILTER_REFS_BRANCHES) {
 			const char *path;
-			if ((path = branch_bisecting(name))) {
+			if ((path = branch_bisecting(the_repository, name))) {
 				error(_("cannot delete branch '%s' "
 					"used by worktree at '%s' for bisect"),
 					      bname.buf, path);
 				ret = 1;
 				continue;
 			}
-			if ((path = branch_checked_out(name))) {
+			if ((path = branch_checked_out(the_repository, name))) {
 				error(_("cannot delete branch '%s' "
 					"used by worktree at '%s'"),
 				      bname.buf, path);
@@ -856,7 +856,7 @@ static int delete_merged_branches(const struct strvec *upstreams,
 
 		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
 			BUG("filter returned non-branch ref '%s'", branch_refname);
-		if (branch_checked_out(branch_refname))
+		if (branch_checked_out(the_repository, branch_refname))
 			continue;
 
 		branch = branch_get(branch_name);
@@ -1189,7 +1189,8 @@ int cmd_branch(int argc,
 
 		strbuf_addf(&branch_ref, "refs/heads/%s", branch_name);
 		if (!refs_ref_exists(get_main_ref_store(the_repository), branch_ref.buf)) {
-			error((!argc || branch_checked_out(branch_ref.buf))
+			error((!argc || branch_checked_out(the_repository,
+							   branch_ref.buf))
 			      ? _("no commit on branch '%s' yet")
 			      : _("no branch named '%s'"),
 			      branch_name);
@@ -1239,7 +1240,8 @@ int cmd_branch(int argc,
 		}
 
 		if (!refs_ref_exists(get_main_ref_store(the_repository), branch->refname)) {
-			if (!argc || branch_checked_out(branch->refname))
+			if (!argc || branch_checked_out(the_repository,
+							branch->refname))
 				die(_("no commit on branch '%s' yet"), branch->name);
 			/*
 			 * Check the advice up front to avoid the ref
diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698..5045a947da 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -990,7 +990,7 @@ static int update_local_ref(struct ref *ref,
 
 	if (!update_head_ok &&
 	    !is_null_oid(&ref->old_oid) &&
-	    branch_checked_out(ref->name)) {
+	    branch_checked_out(the_repository, ref->name)) {
 		struct ref_update_display_info *info;
 		/*
 		 * If this is the head, and it's not okay to update
@@ -1527,7 +1527,8 @@ static void check_not_current_branch(struct ref *ref_map)
 	for (; ref_map; ref_map = ref_map->next)
 		if (ref_map->peer_ref &&
 		    starts_with(ref_map->peer_ref->name, "refs/heads/") &&
-		    (path = branch_checked_out(ref_map->peer_ref->name)))
+		    (path = branch_checked_out(the_repository,
+					       ref_map->peer_ref->name)))
 			die(_("refusing to fetch into branch '%s' "
 			      "checked out at '%s'"),
 			    ref_map->peer_ref->name, path);
diff --git a/ref-filter.c b/ref-filter.c
index 2bf3938c12..cc7c1e72b9 100644
--- a/ref-filter.c
+++ b/ref-filter.c
@@ -2360,7 +2360,8 @@ static int get_object(struct ref_array_item *ref, int deref,
 
 static char *get_worktree_path(const struct ref_array_item *ref)
 {
-	const char *path = branch_checked_out_worktree(ref->refname);
+	const char *path = branch_checked_out_worktree(the_repository,
+						       ref->refname);
 
 	return xstrdup(path ? path : "");
 }
diff --git a/repository.c b/repository.c
index 47e0a59cad..8cd684aaf4 100644
--- a/repository.c
+++ b/repository.c
@@ -1,5 +1,6 @@
 #include "git-compat-util.h"
 #include "abspath.h"
+#include "branch.h"
 #include "repository.h"
 #include "hook.h"
 #include "odb.h"
@@ -429,6 +430,8 @@ void repo_clear(struct repository *repo)
 		free(repo->promisor_remote_config);
 	}
 
+	checked_out_branches_free(repo->checked_out_branches);
+
 	if (repo->remote_state) {
 		remote_state_clear(repo->remote_state);
 		free(repo->remote_state);
diff --git a/repository.h b/repository.h
index efbd8b1f8b..c79d0ddc8a 100644
--- a/repository.h
+++ b/repository.h
@@ -44,6 +44,8 @@ struct repo_path_cache {
 	char *merge_labels;
 };
 
+struct checked_out_branches;
+
 struct repository {
 	/* Environment */
 	/*
@@ -167,6 +169,9 @@ struct repository {
 	/* Repository's remotes and associated structures. */
 	struct remote_state *remote_state;
 
+	/* Branches that worktrees use; filled in on first use by branch.c. */
+	struct checked_out_branches *checked_out_branches;
+
 	/* Repository's current hash algorithm, as serialized on disk. */
 	const struct git_hash_algo *hash_algo;
 
diff --git a/sequencer.c b/sequencer.c
index e0bfc6305a..43e91fde71 100644
--- a/sequencer.c
+++ b/sequencer.c
@@ -6656,7 +6656,8 @@ static int add_decorations_to_list(const struct commit *commit,
 		memset(item, 0, sizeof(*item));
 
 		/* If the branch is checked out, then leave a comment instead. */
-		if ((path = branch_checked_out(decoration->name))) {
+		if ((path = branch_checked_out(the_repository,
+					       decoration->name))) {
 			item->command = TODO_COMMENT;
 			strbuf_commented_addf(ctx->buf, comment_line_str,
 					      "Ref %s checked out at '%s'\n",
-- 
2.54.0 (Apple Git-157)

