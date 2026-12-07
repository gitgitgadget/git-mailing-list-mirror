Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672434;
	b=fRI1bdxo3Fc3gXOxKKERimn/2WSzd9KakqXGKQ7REC2Nj5SAXgVKu5NScj7oK7ShSqDJ
	 JicIz09pywRIwEangFPrsgGFK5N7u+GMm0gR62FE9bSKXD6nYawZqI+uigtSB26ree7DZ
	 vI4dvO17+k3FQ8PJGnLoDLl/1BHeaLkQ68Zd/MRcS1eofzGb2Jqh0gIQbL5gNXivr4HY0
	 1vfHV29CNC9pEYLlDuRmfFupV/Tajl0hnVvbG63i3+HYdzeohhlJWgvpkf3336NiXMHsd
	 csAvyDFv9PoiiDPYnkUwrjxC4h0xs2UV90ftd/Cb15mbYbBtnbasjpK7xXFprsLnxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=w70hwZTKCIrSjdfhDtRtqLHYmcav48PLhVzmqAx7rRY=;
	b=zpa+JBc6biHUUaX9lMxy9Q7gAA4BvUq5P/JUFR+p/L7NtSPRKd1sRootti8i5j/sVaRK
	 RWIrhQx1yrxzxuI2QSwYKqSatyM+drs2bgtoqiYrCvQ/9fvPa/ur+4hYUeZeiKEg2HNfE
	 HmcG0yOy56Zb9o/atxUJsr3v4KeLBUL7kmqd2KlyqxaN/1BOaPQf+NiXhir5SGDmm3UoJ
	 n4Cq6Rti6k2fbeSp/sRWk6aH6bF7YktBOp5IrWkS3EUoewzF5mfy4tDQbPyNXtEXvuxI0
	 W6vWV9VCpa9NNt9I3fO5OSm53sX9S2opBXmHMgVsTNqInA8UWaeQrTA91LYCQx1XsoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX0cW2MH;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E22D606A330
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E22D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX0cW2MH
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b98b2e47so57555a34.2
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672432; x=1797277232; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w70hwZTKCIrSjdfhDtRtqLHYmcav48PLhVzmqAx7rRY=;
        b=oX0cW2MH2piuRwLGZ/DA3Tvfa3iiG/5WFkdaMVgMrMzmcWo/HttrsDnZsSxpHik5xg
         zUFW1jtLJjrvOaIKcBdUyEnEXMlen9lhWW2vjogd/Pz4apH6zr7HfZ9LHOUof3GRNAOW
         D5HTNsKj4mrbQTD1RFKIVg5c5/Q+nbyqNAykRq2737UGekNXnkXOX5/nEVl49BnR1uU1
         yk/jAKegYcAKMbkqF1D7N2I5JFweol2mzL45kLlMEixU8321uVYuWQ0HoFYr5NzJeSmf
         8E7qurTQX/enbnK5cIrSOc8Hn+jh8RD4gXLmAjJnUwK0LxCrTlnr9+pEj8w6CdX+Djna
         J8BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672432; x=1797277232;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w70hwZTKCIrSjdfhDtRtqLHYmcav48PLhVzmqAx7rRY=;
        b=ntubWY5he1ridY4u3+GEDnSlJL4hVV6DsVmbMKz+Y5jOAPAnzbM8UfXPmI/aTIBjry
         ZRp/sGBSyN68s5mh3+mzJ8tgQ3ngg4IITyRhOzgBgss+efD516Esb8b2iW0SUgpY5t2X
         DIVqR+oQb1l+DdsFOnBrrB64ydeuBZ2/1vwT3Dzjx4atFddLEaLjjAEPPp5rVrNyjgE6
         jEBPd5aNHeZaVA72lmcs6LAaMh4to2EbWE5eDp6qIRYkWgi2SfY+fKceU2s8Q1dK2aty
         7dCOs9pmDgFJYRW3PSnmedIknwxEymN+dVA5lxaQI6o0exFOwk6hUP17eK1lnaXxo4kv
         qqzQ==
X-Gm-Message-State: APuU4Z/fhhzWPV46uxgzNG3fWlITlYVAQc0cX/ZOtK9wLQN6YJyX44wt
	d0R8fk5UFYdAeOrBVkDj29vgPCmewu39ARqvUAAGCNGD1NhSj3O4eaZmU6z6Og==
X-Gm-Gg: AZFdTZfwGdb7+syyy+wnJRAjRnGEJDF5dgzLatkxOcIvIg4LbpV3LpRQRieArvI6g0P
	xlQO4qcrAzQekn4JWKPekIQDMoFo4sHxC+UmoP01CBq+xWJGBMgamVhqpD3wrql6iF+4D1nfEle
	qK+5yihsudpZI+GOBsfIYOkKkn2REsLdaC7LH8YjfHzdYcTpdCxHh5qlHI+StML9SJsn6oxdVYX
	//e7BhXJ5UgtM3LBmHVoopKGU8SyFNnQ3HcFifwk00u8cT14/Jbe3/R/YKnZIKmiScj2kkrqLx3
	KxTtDpt1W/uZWPkl1e7uMl//WNUMqX4hS5xNIRsUbQ5443TPQka7EEYQxCYa3axKK/jcGrI+npF
	FvtdyP7Q53DUw6+jkZBJTJx2C73J9b9AMjq5HZqLh1FDk754DKAj3so/2KXlwZJoi99SzSo8iBO
	pkKwl2I9LRhS0w4c0IdS6u+MyCTJqmFbVeWPVywZBc1MojTncpHiP3DExYs3aKJ/JYINGXzFZEN
	zaFCmPY/D5U+a9wBr0bYAVHkh2XsGcLUlFDxi7DzL7v3T+pB8pvGOQ78f0yzalPIBeSTh4ArqrN
	kpqppyUoYVtZa1liwbwlx+5Daz14xt4=
X-Received: by 2002:a05:6830:927:b0:862:9ae0:8911 with SMTP id 46e09a7af769-863f899b4b9mr9796508a34.6.1796672431784;
        Mon, 07 Dec 2026 11:40:31 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e76cbsm11590763a34.5.2026.12.07.11.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:31 -0800 (PST)
Message-Id: <de473324397913f698b15f7ec387512edb2d6f16.1796672422.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:20 +0000
Subject: [PATCH 5/7] repack: preserve HEAD and worktree blobs with
 --drop-filtered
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
Cc: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>,
    Christian Couder <christian.couder@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Ravi Mistry <rmistry@google.com>,
    Ravi Mistry <rmistry@google.com>

From: Ravi Mistry <rmistry@google.com>

Since c6fed8b7a6 (builtin/repack: add guards for --drop-filtered,
2026-08-14), "git repack --drop-filtered" aborts whenever any
candidate blob is referenced by the current index. That makes the
option unusable in any non-bare repository where at least one
checked-out file matches the filter. The existing checks also skip
linked worktrees and blobs referenced only by HEAD.

Keep blobs needed by any non-bare worktree (including linked
worktrees of a bare repository) out of the drop set instead of
aborting:

 - Check every non-bare worktree for in-progress operations (merge,
   rebase, am, cherry-pick, revert, or bisect).

 - Inspect each worktree's index with READ_INDEX_READ_ONLY so sparse
   indices stay collapsed without side effects, preserving checked-out
   blobs while skipping sparse-excluded entries and submodules.

 - Disable lazy fetches during pack and worktree inspection, walk each
   worktree's HEAD tree (skipping submodules and sparse-excluded
   subtrees), and remove referenced blobs from the drop set so both
   --dry-run and live repacks preserve them.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 Documentation/git-repack.adoc   |  13 +-
 builtin/repack.c                |  69 ++----
 repack-filtered.c               | 229 ++++++++++++++++++++
 repack.h                        |  16 ++
 t/t7706-repack-drop-filtered.sh | 365 +++++++++++++++++++++++++++++++-
 5 files changed, 629 insertions(+), 63 deletions(-)

diff --git a/Documentation/git-repack.adoc b/Documentation/git-repack.adoc
index 46e0289032..6f3b0d1a0a 100644
--- a/Documentation/git-repack.adoc
+++ b/Documentation/git-repack.adoc
@@ -212,12 +212,13 @@ and existing cruft packs are pruned immediately.
 +
 As a convenience, since dropped objects remain recoverable by lazy fetch,
 `--drop-filtered` refuses to run while another operation
-(merge, rebase, am, cherry-pick, revert, or bisect) is in progress, to
-avoid a surprising network fetch mid-operation, and refuses to drop any
-blob that the current index references, since such a blob would only be
-lazily re-fetched by the next command that inspects the working tree.
-These checks are skipped in bare repositories, which have neither a
-working tree nor an index.
+(merge, rebase, am, cherry-pick, revert, or bisect) is in progress in
+any worktree, to avoid a surprising network fetch mid-operation. Blobs
+referenced by `HEAD` or the index of any non-bare worktree (excluding
+entries hidden by sparse checkout) are automatically preserved rather
+than dropped, so routine working-tree commands do not immediately
+re-fetch them. Bare repositories with no linked worktrees skip these
+worktree checks.
 
 --dry-run::
 	Only meaningful with `--drop-filtered`. List the objects that
diff --git a/builtin/repack.c b/builtin/repack.c
index 898e50f56c..e24cf2e770 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -18,8 +18,6 @@
 #include "list-objects-filter-options.h"
 #include "oidset.h"
 #include "hex.h"
-#include "wt-status.h"
-#include "read-cache-ll.h"
 
 #define ALL_INTO_ONE 1
 #define LOOSEN_UNREACHABLE 2
@@ -411,32 +409,24 @@ int cmd_repack(int argc,
 	existing_packs_collect(&existing, &keep_pack_list);
 
 	if (drop_filtered) {
+		int saved_fetch_if_missing;
+
 		/*
-		 * Refuse to run while another operation is in progress. A
-		 * dropped object would just be lazily re-fetched when the
-		 * operation resumes, but triggering a network fetch in the
-		 * middle of a half-finished
-		 * merge/rebase/cherry-pick/revert/bisect is a poor
-		 * experience, so this is a UX convenience rather than a
-		 * safety measure. Bare repositories have no such state, so
-		 * the check is skipped there.
+		 * Refuse to run while another operation is in progress in any
+		 * worktree. A dropped object would just be lazily re-fetched
+		 * when the operation resumes, but triggering a network fetch
+		 * in the middle of a half-finished
+		 * merge/rebase/cherry-pick/revert/bisect is a poor experience,
+		 * so this is a UX convenience rather than a safety measure.
 		 */
-		if (!is_bare_repository(repo)) {
-			struct wt_status_state state = { 0 };
-
-			wt_status_get_state(repo, &state, 0);
-			if (state.merge_in_progress || state.revert_in_progress ||
-			    state.rebase_in_progress || state.bisect_in_progress ||
-			    state.cherry_pick_in_progress || state.am_in_progress ||
-			    state.rebase_interactive_in_progress) {
-				wt_status_state_free_buffers(&state);
-				die(_("--drop-filtered cannot be used while "
-				      "another operation (merge, rebase, am, "
-				      "cherry-pick, revert, or bisect) is in "
-				      "progress"));
-			}
-			wt_status_state_free_buffers(&state);
-		}
+		if (repack_worktree_operation_in_progress(repo))
+			die(_("--drop-filtered cannot be used while "
+			      "another operation (merge, rebase, am, "
+			      "cherry-pick, revert, or bisect) is in "
+			      "progress"));
+
+		saved_fetch_if_missing = repo->fetch_if_missing;
+		repo->fetch_if_missing = 0;
 
 		/*
 		 * Restrict --dry-run to local packs so alternate-only blobs are
@@ -447,32 +437,13 @@ int cmd_repack(int argc,
 		ret = enumerate_promisor_blobs(repo, &po_args.filter_options,
 					       po_args.local || dry_run,
 					       &drop_oids);
+		if (!ret)
+			ret = repack_exclude_worktree_blobs(repo, &drop_oids);
+
+		repo->fetch_if_missing = saved_fetch_if_missing;
 		if (ret)
 			goto cleanup;
 
-		/*
-		 * Refuse to drop blobs that the current index references.
-		 * Such a blob would only be lazily re-fetched by the next
-		 * command that touches the worktree, so dropping it reclaims
-		 * nothing. This guard just avoids that churn. Bare
-		 * repositories have no index, so the check is skipped there.
-		 */
-		if (!is_bare_repository(repo) && oidset_size(&drop_oids)) {
-			struct index_state *istate = repo->index;
-			unsigned int i;
-
-			if (repo_read_index(repo) < 0)
-				die(_("could not read the index"));
-
-			for (i = 0; i < istate->cache_nr; i++) {
-				const struct cache_entry *ce = istate->cache[i];
-
-				if (oidset_contains(&drop_oids, &ce->oid))
-					die(_("cannot drop '%s' (%s): it is referenced by the current index"),
-						ce->name, oid_to_hex(&ce->oid));
-			}
-		}
-
 		if (dry_run) {
 			struct oidset_iter iter;
 			const struct object_id *oid;
diff --git a/repack-filtered.c b/repack-filtered.c
index aa40374eba..204e076807 100644
--- a/repack-filtered.c
+++ b/repack-filtered.c
@@ -1,14 +1,28 @@
 #include "git-compat-util.h"
+#include "commit.h"
+#include "dir.h"
+#include "gettext.h"
+#include "hash.h"
 #include "repack.h"
+#include "repo-settings.h"
 #include "repository.h"
 #include "run-command.h"
+#include "strbuf.h"
 #include "string-list.h"
 #include "hex.h"
 #include "packfile.h"
+#include "path.h"
 #include "list-objects-filter-options.h"
 #include "list-objects-filter.h"
+#include "object.h"
 #include "odb.h"
 #include "promisor-remote.h"
+#include "read-cache-ll.h"
+#include "refs.h"
+#include "tree.h"
+#include "tree-walk.h"
+#include "worktree.h"
+#include "wt-status.h"
 
 int write_filtered_pack(const struct write_pack_opts *opts,
 			struct existing_packs *existing,
@@ -139,3 +153,218 @@ cleanup:
 	oidset_clear(&all_promisor_blobs);
 	return ret;
 }
+
+static bool worktree_operation_in_progress(const struct worktree *wt)
+{
+	struct wt_status_state state = { 0 };
+	struct ref_store *wt_refs;
+	bool in_progress = false;
+
+	if (file_exists(worktree_git_path(wt, "MERGE_HEAD")) ||
+	    file_exists(worktree_git_path(wt, "sequencer/todo")) ||
+	    wt_status_check_rebase(wt, &state) ||
+	    wt_status_check_bisect(wt, &state))
+		in_progress = true;
+
+	wt_status_state_free_buffers(&state);
+	if (in_progress)
+		return true;
+
+	wt_refs = get_worktree_ref_store(wt);
+	if (wt_refs &&
+	    (refs_ref_exists(wt_refs, "CHERRY_PICK_HEAD") ||
+	     refs_ref_exists(wt_refs, "REVERT_HEAD")))
+		return true;
+
+	return false;
+}
+
+bool repack_worktree_operation_in_progress(struct repository *repo)
+{
+	struct worktree **worktrees = get_worktrees(repo);
+	struct worktree **p;
+	bool in_progress = false;
+
+	for (p = worktrees; *p; p++) {
+		if ((*p)->is_bare)
+			continue;
+		if (worktree_operation_in_progress(*p)) {
+			in_progress = true;
+			break;
+		}
+	}
+
+	free_worktrees(worktrees);
+	return in_progress;
+}
+
+static int exclude_tree_blobs(struct repository *repo,
+			      struct tree *tree,
+			      struct index_state *istate,
+			      struct strbuf *path,
+			      int depth,
+			      struct oidset *to_drop)
+{
+	struct tree_desc desc;
+	struct name_entry entry;
+	size_t base_len = path->len;
+	int was_parsed;
+	int ret = 0;
+
+	if (!tree || !oidset_size(to_drop))
+		return 0;
+
+	if (depth > repo->settings.max_allowed_tree_depth)
+		return error(_("exceeded maximum allowed tree depth"));
+
+	was_parsed = tree->object.parsed;
+	if (repo_parse_tree_gently(repo, tree, 1))
+		return 0;
+
+	if (init_tree_desc_gently(&desc, &tree->object.oid,
+				  tree->buffer, tree->size, 0)) {
+		ret = -1;
+		goto out;
+	}
+
+	while (desc.size && oidset_size(to_drop)) {
+		entry = desc.entry;
+		if (update_tree_entry_gently(&desc)) {
+			ret = -1;
+			goto out;
+		}
+
+		if (S_ISGITLINK(entry.mode))
+			continue;
+
+		strbuf_setlen(path, base_len);
+		strbuf_add(path, entry.path, tree_entry_len(&entry));
+
+		if (S_ISDIR(entry.mode)) {
+			struct tree *subtree;
+
+			strbuf_addch(path, '/');
+			if (istate && istate->sparse_index) {
+				int pos = index_name_pos_sparse(istate,
+								path->buf,
+								path->len);
+				if (pos >= 0 &&
+				    S_ISSPARSEDIR(istate->cache[pos]->ce_mode))
+					continue;
+			}
+
+			subtree = lookup_tree(repo, &entry.oid);
+			ret = exclude_tree_blobs(repo, subtree, istate,
+						 path, depth + 1, to_drop);
+			if (ret)
+				goto out;
+		} else {
+			if (!oidset_contains(to_drop, &entry.oid))
+				continue;
+			if (istate && istate->cache_nr) {
+				int pos = index_name_pos_sparse(istate,
+								path->buf,
+								path->len);
+				if (pos >= 0 &&
+				    ce_skip_worktree(istate->cache[pos]))
+					continue;
+			}
+			oidset_remove(to_drop, &entry.oid);
+		}
+	}
+
+out:
+	strbuf_setlen(path, base_len);
+	if (!was_parsed)
+		free_tree_buffer(tree);
+	return ret;
+}
+
+static int exclude_worktree_blobs_1(struct repository *repo,
+				    const struct worktree *wt,
+				    struct strbuf *path,
+				    struct oidset *to_drop)
+{
+	struct index_state wt_istate = INDEX_STATE_INIT(repo);
+	struct index_state *istate = NULL;
+	const char *index_path;
+	const char *wt_gitdir;
+	char *allocated_index_path = NULL;
+	char *allocated_wt_gitdir = NULL;
+	int ret = 0;
+
+	if (wt->is_current) {
+		index_path = repo_get_index_file(repo);
+		wt_gitdir = repo_get_git_dir(repo);
+	} else {
+		allocated_index_path = xstrdup(worktree_git_path(wt, "index"));
+		allocated_wt_gitdir = get_worktree_git_dir(wt);
+		index_path = allocated_index_path;
+		wt_gitdir = allocated_wt_gitdir;
+	}
+
+	if (file_exists(index_path) &&
+	    read_index_from_ext(&wt_istate, index_path, wt_gitdir,
+				READ_INDEX_READ_ONLY) >= 0)
+		istate = &wt_istate;
+
+	free(allocated_index_path);
+	free(allocated_wt_gitdir);
+
+	if (istate) {
+		unsigned int i;
+
+		for (i = 0; i < istate->cache_nr && oidset_size(to_drop); i++) {
+			const struct cache_entry *ce = istate->cache[i];
+
+			if (S_ISSPARSEDIR(ce->ce_mode) ||
+			    S_ISGITLINK(ce->ce_mode) ||
+			    ce_skip_worktree(ce))
+				continue;
+
+			oidset_remove(to_drop, &ce->oid);
+		}
+	}
+
+	if (oidset_size(to_drop) && !is_null_oid(&wt->head_oid)) {
+		struct commit *commit =
+			lookup_commit_reference_gently(repo, &wt->head_oid, 1);
+		if (commit) {
+			struct tree *tree = repo_get_commit_tree(repo, commit);
+
+			strbuf_reset(path);
+			ret = exclude_tree_blobs(repo, tree, istate,
+						 path, 0, to_drop);
+		}
+	}
+
+	release_index(&wt_istate);
+	return ret;
+}
+
+int repack_exclude_worktree_blobs(struct repository *repo,
+				  struct oidset *to_drop)
+{
+	struct worktree **worktrees, **p;
+	struct strbuf path = STRBUF_INIT;
+	int ret = 0;
+
+	if (!oidset_size(to_drop))
+		return 0;
+
+	prepare_repo_settings(repo);
+
+	worktrees = get_worktrees(repo);
+	for (p = worktrees; *p && oidset_size(to_drop); p++) {
+		if ((*p)->is_bare)
+			continue;
+
+		ret = exclude_worktree_blobs_1(repo, *p, &path, to_drop);
+		if (ret)
+			break;
+	}
+
+	strbuf_release(&path);
+	free_worktrees(worktrees);
+	return ret;
+}
diff --git a/repack.h b/repack.h
index dfeb7817f4..18f6ff832e 100644
--- a/repack.h
+++ b/repack.h
@@ -185,6 +185,22 @@ int enumerate_promisor_blobs(struct repository *repo,
 			     bool local_only,
 			     struct oidset *to_drop);
 
+/*
+ * Return true if any non-bare worktree has an in-progress operation
+ * (merge, rebase, am, cherry-pick, revert, or bisect).
+ */
+bool repack_worktree_operation_in_progress(struct repository *repo);
+
+/*
+ * Remove blobs referenced by any non-bare worktree's index or HEAD tree
+ * (excluding sparse-excluded entries and submodules) from to_drop.
+ * Callers should disable repo->fetch_if_missing before calling so missing
+ * promisor trees do not trigger lazy fetches. Returns 0 on success or a
+ * negative value on error (e.g. corrupt tree or excessive tree depth).
+ */
+int repack_exclude_worktree_blobs(struct repository *repo,
+				  struct oidset *to_drop);
+
 int write_cruft_pack(const struct write_pack_opts *opts,
 		     const char *cruft_expiration,
 		     unsigned long combine_cruft_below_size,
diff --git a/t/t7706-repack-drop-filtered.sh b/t/t7706-repack-drop-filtered.sh
index 5c60ffc672..9e6bce07cc 100755
--- a/t/t7706-repack-drop-filtered.sh
+++ b/t/t7706-repack-drop-filtered.sh
@@ -226,18 +226,367 @@ test_expect_success '--drop-filtered refuses when a merge is in progress' '
 	test_grep "in progress" err
 '
 
-test_expect_success '--drop-filtered refuses to drop an index-referenced blob' '
+test_expect_success '--drop-filtered preserves index-referenced blobs' '
 	# Create a large blob, add it to the index and make it a promisor object
-	# so the index references it and enumeration picks it up.
+	# alongside an unreferenced large promisor blob.
 	test-tool genrandom idx 4096 >repo/tracked-big.bin &&
 	git -C repo add tracked-big.bin &&
-	OID=$(git -C repo rev-parse :tracked-big.bin) &&
-	printf "%s\n" "$OID" | pack_as_from_promisor >/dev/null &&
-	delete_object repo "$OID" &&
+	IDX_OID=$(git -C repo rev-parse :tracked-big.bin) &&
+	printf "%s\n" "$IDX_OID" | pack_as_from_promisor >/dev/null &&
+	delete_object repo "$IDX_OID" &&
+	UNREF_OID=$(promisor_blob unref-idx 4096) &&
 
-	test_must_fail git -C repo -c repack.writeBitmaps=false \
-		repack --drop-filtered --filter=blob:limit=1k --dry-run -a 2>err &&
-	test_grep "referenced by the current index" err
+	git -C repo repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out &&
+	test_grep ! "$IDX_OID" out &&
+	test_grep "$UNREF_OID" out &&
+
+	git -C repo repack --drop-filtered --filter=blob:limit=1k -a &&
+	git -C repo cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+	test_grep "$IDX_OID" present &&
+	test_grep ! "$UNREF_OID" present
+'
+
+test_expect_success '--drop-filtered preserves HEAD blobs even when replaced in index' '
+	test_when_finished "rm -rf head-repo" &&
+	test_create_repo head-repo &&
+	test_commit -C head-repo base &&
+	git -C head-repo config core.repositoryformatversion 1 &&
+	git -C head-repo config extensions.partialclone origin &&
+	git -C head-repo config remote.origin.promisor true &&
+	git -C head-repo config remote.origin.url "." &&
+
+	test-tool genrandom head-blob 4096 >head-repo/head-big.bin &&
+	git -C head-repo add head-big.bin &&
+	git -C head-repo commit -m "add head-big" &&
+	HEAD_OID=$(git -C head-repo rev-parse HEAD:head-big.bin) &&
+	HASH=$(printf "%s\n" "$HEAD_OID" |
+		git -C head-repo pack-objects .git/objects/pack/pack) &&
+	>"head-repo/.git/objects/pack/pack-$HASH.promisor" &&
+	delete_object head-repo "$HEAD_OID" &&
+
+	# Replace the file in the index so HEAD_OID is only in HEAD, not the index.
+	echo small >head-repo/head-big.bin &&
+	git -C head-repo add head-big.bin &&
+
+	test-tool genrandom old-blob 4096 >old-blob &&
+	OLD_OID=$(git -C head-repo hash-object -w --stdin <old-blob) &&
+	OLD_HASH=$(printf "%s\n" "$OLD_OID" |
+		git -C head-repo pack-objects .git/objects/pack/pack) &&
+	>"head-repo/.git/objects/pack/pack-$OLD_HASH.promisor" &&
+	delete_object head-repo "$OLD_OID" &&
+
+	git -C head-repo repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out &&
+	test_grep ! "$HEAD_OID" out &&
+	test_grep "$OLD_OID" out &&
+
+	git -C head-repo repack --drop-filtered --filter=blob:limit=1k -a &&
+	git -C head-repo cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+	test_grep "$HEAD_OID" present &&
+	test_grep ! "$OLD_OID" present
+'
+
+test_expect_success '--drop-filtered handles linked worktrees and bare repos' '
+	test_when_finished "rm -rf wt-src wt-bare.git wt-linked wt-sparse" &&
+	test_create_repo wt-src &&
+	test_commit -C wt-src base &&
+	mkdir -p wt-src/in-cone wt-src/out-of-cone &&
+	test-tool genrandom wt-head 4096 >wt-src/wt-head.bin &&
+	test-tool genrandom wt-sparse-in 4096 >wt-src/in-cone/keep.bin &&
+	test-tool genrandom wt-sparse-out 4096 >wt-src/out-of-cone/drop.bin &&
+	git -C wt-src add wt-head.bin in-cone/keep.bin out-of-cone/drop.bin &&
+	git -C wt-src commit -m "add wt-head and sparse dirs" &&
+	WT_HEAD_OID=$(git -C wt-src rev-parse HEAD:wt-head.bin) &&
+	WT_SPARSE_IN=$(git -C wt-src rev-parse HEAD:in-cone/keep.bin) &&
+	WT_SPARSE_OUT=$(git -C wt-src rev-parse HEAD:out-of-cone/drop.bin) &&
+
+	git clone --bare wt-src wt-bare.git &&
+	git -C wt-bare.git repack -a -d &&
+	git -C wt-bare.git config core.repositoryformatversion 1 &&
+	git -C wt-bare.git config extensions.partialclone origin &&
+	git -C wt-bare.git config remote.origin.promisor true &&
+	git -C wt-bare.git config remote.origin.url "." &&
+
+	# Mark the existing bare pack as promisor so HEAD blobs are promisor blobs.
+	for p in wt-bare.git/objects/pack/pack-*.pack
+	do
+		>"${p%.pack}.promisor" || return 1
+	done &&
+
+	git -C wt-bare.git worktree add ../wt-linked HEAD &&
+
+	# Stage another large promisor blob in the linked worktree index.
+	test-tool genrandom wt-idx 4096 >wt-linked/wt-idx.bin &&
+	git -C wt-linked add wt-idx.bin &&
+	WT_IDX_OID=$(git -C wt-linked rev-parse :wt-idx.bin) &&
+	HASH=$(printf "%s\n" "$WT_IDX_OID" |
+		git -C wt-bare.git pack-objects objects/pack/pack) &&
+	>"wt-bare.git/objects/pack/pack-$HASH.promisor" &&
+	rm "wt-bare.git/objects/$(test_oid_to_path "$WT_IDX_OID")" &&
+
+	# Add an unreferenced promisor blob that should be dropped.
+	test-tool genrandom wt-unref 4096 >wt-unref &&
+	WT_UNREF_OID=$(git -C wt-bare.git hash-object -w --stdin <wt-unref) &&
+	UNREF_HASH=$(printf "%s\n" "$WT_UNREF_OID" |
+		git -C wt-bare.git pack-objects objects/pack/pack) &&
+	>"wt-bare.git/objects/pack/pack-$UNREF_HASH.promisor" &&
+	rm "wt-bare.git/objects/$(test_oid_to_path "$WT_UNREF_OID")" &&
+
+	git -C wt-bare.git repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out &&
+	test_grep ! "$WT_HEAD_OID" out &&
+	test_grep ! "$WT_IDX_OID" out &&
+	test_grep "$WT_UNREF_OID" out &&
+
+	git -C wt-bare.git repack --drop-filtered --filter=blob:limit=1k -a &&
+	git -C wt-bare.git cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+	test_grep "$WT_HEAD_OID" present &&
+	test_grep "$WT_IDX_OID" present &&
+	test_grep ! "$WT_UNREF_OID" present &&
+
+	# Linked worktree with a sparse index and staged edits must not expand
+	# or write loose tree objects during --dry-run worktree inspection.
+	(
+		sane_unset GIT_TEST_SPLIT_INDEX &&
+		git -C wt-bare.git worktree add ../wt-sparse HEAD &&
+		git -C wt-sparse sparse-checkout init --cone --sparse-index &&
+		git -C wt-sparse sparse-checkout set in-cone &&
+		git -C wt-sparse ls-files --sparse >sparse-entries &&
+		test_grep "^out-of-cone/$" sparse-entries &&
+		echo edited >wt-sparse/in-cone/staged.txt &&
+		git -C wt-sparse add in-cone/staged.txt &&
+		git -C wt-bare.git worktree remove --force ../wt-linked &&
+
+		git -C wt-bare.git count-objects >count.before &&
+		GIT_TRACE2_EVENT="$(pwd)/trace2-bare.txt" \
+			GIT_TRACE2_EVENT_NESTING=10 \
+			git -C wt-bare.git repack --drop-filtered \
+			--filter=blob:limit=1k --dry-run -a >out &&
+		git -C wt-bare.git count-objects >count.after &&
+		test_cmp count.before count.after &&
+		test_region ! index ensure_full_index trace2-bare.txt &&
+		test_grep ! "$WT_SPARSE_IN" out &&
+		test_grep "$WT_SPARSE_OUT" out
+	) &&
+
+	# Refuse when a linked worktree has a rebase or cherry-pick in progress.
+	git -C wt-bare.git worktree remove --force ../wt-sparse &&
+	git -C wt-bare.git worktree add ../wt-linked HEAD &&
+	git -C wt-linked checkout -b conflict-a &&
+	echo one >wt-linked/conflict.txt &&
+	git -C wt-linked add conflict.txt &&
+	git -C wt-linked commit -m one &&
+	git -C wt-linked checkout -b conflict-b HEAD~1 &&
+	echo two >wt-linked/conflict.txt &&
+	git -C wt-linked add conflict.txt &&
+	git -C wt-linked commit -m two &&
+
+	test_must_fail git -C wt-linked rebase conflict-a &&
+	test_must_fail git -C wt-bare.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a 2>err &&
+	test_grep "in progress" err &&
+	git -C wt-linked rebase --abort &&
+
+	test_must_fail git -C wt-linked cherry-pick conflict-a &&
+	test_must_fail git -C wt-bare.git repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a 2>err &&
+	test_grep "in progress" err &&
+	git -C wt-linked cherry-pick --abort
+'
+
+test_expect_success '--drop-filtered skips mode-160000 submodule gitlinks in HEAD' '
+	test_when_finished "rm -rf gitlink-repo" &&
+	test_create_repo gitlink-repo &&
+	test_commit -C gitlink-repo base &&
+	git -C gitlink-repo config core.repositoryformatversion 1 &&
+	git -C gitlink-repo config extensions.partialclone origin &&
+	git -C gitlink-repo config remote.origin.promisor true &&
+	git -C gitlink-repo config remote.origin.url "." &&
+
+	test-tool genrandom gl-keep 4096 >gitlink-repo/keep.bin &&
+	git -C gitlink-repo add keep.bin &&
+	FAKE_SUB=$(test_oid deadbeef) &&
+	git -C gitlink-repo update-index --add --cacheinfo "160000,$FAKE_SUB,sub" &&
+	git -C gitlink-repo commit -m "add keep and gitlink" &&
+	KEEP_OID=$(git -C gitlink-repo rev-parse HEAD:keep.bin) &&
+	HASH=$(printf "%s\n" "$KEEP_OID" |
+		git -C gitlink-repo pack-objects .git/objects/pack/pack) &&
+	>"gitlink-repo/.git/objects/pack/pack-$HASH.promisor" &&
+	delete_object gitlink-repo "$KEEP_OID" &&
+
+	test-tool genrandom gl-drop 4096 >gl-drop &&
+	DROP_OID=$(git -C gitlink-repo hash-object -w --stdin <gl-drop) &&
+	DROP_HASH=$(printf "%s\n" "$DROP_OID" |
+		git -C gitlink-repo pack-objects .git/objects/pack/pack) &&
+	>"gitlink-repo/.git/objects/pack/pack-$DROP_HASH.promisor" &&
+	delete_object gitlink-repo "$DROP_OID" &&
+
+	git -C gitlink-repo repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out &&
+	test_grep ! "$KEEP_OID" out &&
+	test_grep "$DROP_OID" out &&
+
+	git -C gitlink-repo repack --drop-filtered --filter=blob:limit=1k -a &&
+	git -C gitlink-repo cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+	test_grep "$KEEP_OID" present &&
+	test_grep ! "$DROP_OID" present
+'
+
+test_expect_success '--drop-filtered drops sparse-excluded blobs in cone and non-cone mode' '
+	test_when_finished "rm -rf sparse-cone sparse-noncone" &&
+	(
+		sane_unset GIT_TEST_SPLIT_INDEX &&
+		for mode in cone noncone
+		do
+			dir="sparse-$mode" &&
+			test_create_repo "$dir" &&
+			mkdir -p "$dir/in-cone" "$dir/out-of-cone" &&
+			test-tool genrandom "in-$mode" 4096 >"$dir/in-cone/keep.bin" &&
+			test-tool genrandom "out-$mode" 4096 >"$dir/out-of-cone/drop.bin" &&
+			git -C "$dir" add in-cone/keep.bin out-of-cone/drop.bin &&
+			git -C "$dir" commit -m "initial" &&
+			IN_OID=$(git -C "$dir" rev-parse HEAD:in-cone/keep.bin) &&
+			OUT_OID=$(git -C "$dir" rev-parse HEAD:out-of-cone/drop.bin) &&
+
+			git -C "$dir" config core.repositoryformatversion 1 &&
+			git -C "$dir" config extensions.partialclone origin &&
+			git -C "$dir" config remote.origin.promisor true &&
+			git -C "$dir" config remote.origin.url "." &&
+
+			HASH=$(printf "%s\n%s\n" "$IN_OID" "$OUT_OID" |
+				git -C "$dir" pack-objects .git/objects/pack/pack) &&
+			>"$dir/.git/objects/pack/pack-$HASH.promisor" &&
+			delete_object "$dir" "$IN_OID" &&
+			delete_object "$dir" "$OUT_OID" &&
+
+			if test "$mode" = cone
+			then
+				git -C "$dir" sparse-checkout init --cone --sparse-index &&
+				git -C "$dir" sparse-checkout set in-cone &&
+				git -C "$dir" ls-files --sparse >sparse-entries &&
+				test_grep "^out-of-cone/$" sparse-entries
+			else
+				git -C "$dir" sparse-checkout set --no-cone "/in-cone/*"
+			fi &&
+
+			GIT_TRACE2_EVENT="$(pwd)/trace2-$mode.txt" \
+				GIT_TRACE2_EVENT_NESTING=10 \
+				git -C "$dir" repack --drop-filtered \
+				--filter=blob:limit=1k --dry-run -a >out &&
+			test_region ! index ensure_full_index "trace2-$mode.txt" &&
+			test_grep ! "$IN_OID" out &&
+			test_grep "$OUT_OID" out &&
+
+			git -C "$dir" repack --drop-filtered --filter=blob:limit=1k -a &&
+			git -C "$dir" cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+			test_grep "$IN_OID" present &&
+			test_grep ! "$OUT_OID" present || return 1
+		done
+	)
+'
+
+test_expect_success '--drop-filtered handles index with FSMN extension without leaking' '
+	test_when_finished "rm -rf fsmn-repo" &&
+	test_create_repo fsmn-repo &&
+	test_commit -C fsmn-repo base &&
+	git -C fsmn-repo config core.repositoryformatversion 1 &&
+	git -C fsmn-repo config extensions.partialclone origin &&
+	git -C fsmn-repo config remote.origin.promisor true &&
+	git -C fsmn-repo config remote.origin.url "." &&
+
+	test-tool genrandom fsmn-keep 4096 >fsmn-repo/keep.bin &&
+	git -C fsmn-repo add keep.bin &&
+	KEEP_OID=$(git -C fsmn-repo rev-parse :keep.bin) &&
+	git -C fsmn-repo update-index --fsmonitor &&
+	(cd fsmn-repo && test-tool dump-fsmonitor) >fsmn-dump &&
+	test_grep "^fsmonitor last update" fsmn-dump &&
+
+	test-tool genrandom fsmn-drop 4096 >fsmn-drop &&
+	DROP_OID=$(git -C fsmn-repo hash-object -w --stdin <fsmn-drop) &&
+	HASH=$(printf "%s\n%s\n" "$KEEP_OID" "$DROP_OID" |
+		git -C fsmn-repo pack-objects .git/objects/pack/pack) &&
+	>"fsmn-repo/.git/objects/pack/pack-$HASH.promisor" &&
+	delete_object fsmn-repo "$KEEP_OID" &&
+	delete_object fsmn-repo "$DROP_OID" &&
+
+	git -C fsmn-repo repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out &&
+	test_grep ! "$KEEP_OID" out &&
+	test_grep "$DROP_OID" out
+'
+
+test_expect_success '--drop-filtered preserves split-index blobs without freshening shared index' '
+	test_when_finished "rm -rf split-repo" &&
+	test_create_repo split-repo &&
+	test_commit -C split-repo base &&
+	git -C split-repo config core.repositoryformatversion 1 &&
+	git -C split-repo config extensions.partialclone origin &&
+	git -C split-repo config remote.origin.promisor true &&
+	git -C split-repo config remote.origin.url "." &&
+
+	# Backdate staged.bin before adding so racy-git smudging does not copy
+	# KEEP_OID into .git/index; only merging the split-index base preserves
+	# it. Then backdate the active shared index to verify it is not freshened.
+	test-tool genrandom split-keep 4096 >split-repo/staged.bin &&
+	test-tool chmtime =-10 split-repo/staged.bin &&
+	git -C split-repo add staged.bin &&
+	KEEP_OID=$(git -C split-repo rev-parse :staged.bin) &&
+	git -C split-repo update-index --split-index &&
+	(cd split-repo && test-tool dump-split-index .git/index) >split-dump &&
+	test_grep ! "$KEEP_OID" split-dump &&
+	SHARED_OID=$(sed -n -e "s/^base //p" split-dump) &&
+	SHARED_IDX="split-repo/.git/sharedindex.$SHARED_OID" &&
+	test_path_is_file "$SHARED_IDX" &&
+	test-tool chmtime =-3600 "$SHARED_IDX" &&
+	MTIME_BEFORE=$(test-tool chmtime --get "$SHARED_IDX") &&
+
+	test-tool genrandom split-drop 4096 >split-drop &&
+	DROP_OID=$(git -C split-repo hash-object -w --stdin <split-drop) &&
+	HASH=$(printf "%s\n%s\n" "$KEEP_OID" "$DROP_OID" |
+		git -C split-repo pack-objects .git/objects/pack/pack) &&
+	>"split-repo/.git/objects/pack/pack-$HASH.promisor" &&
+	delete_object split-repo "$KEEP_OID" &&
+	delete_object split-repo "$DROP_OID" &&
+
+	git -C split-repo repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out &&
+	test_grep ! "$KEEP_OID" out &&
+	test_grep "$DROP_OID" out &&
+	MTIME_AFTER=$(test-tool chmtime --get "$SHARED_IDX") &&
+	test "$MTIME_BEFORE" = "$MTIME_AFTER"
+'
+
+test_expect_success '--drop-filtered does not lazy-fetch missing HEAD subtrees' '
+	test_when_finished "rm -rf nofetch-repo" &&
+	test_create_repo nofetch-repo &&
+	mkdir nofetch-repo/sub &&
+	echo "in subtree" >nofetch-repo/sub/file.txt &&
+	test-tool genrandom nf-keep 4096 >nofetch-repo/keep.bin &&
+	git -C nofetch-repo add sub/file.txt keep.bin &&
+	git -C nofetch-repo commit -m "initial" &&
+	KEEP_OID=$(git -C nofetch-repo rev-parse HEAD:keep.bin) &&
+	SUBTREE_OID=$(git -C nofetch-repo rev-parse HEAD:sub) &&
+
+	git -C nofetch-repo config core.repositoryformatversion 1 &&
+	git -C nofetch-repo config extensions.partialclone origin &&
+	git -C nofetch-repo config remote.origin.promisor true &&
+	git -C nofetch-repo config remote.origin.url "file://$(pwd)/no-such-remote" &&
+
+	test-tool genrandom nf-drop 4096 >nf-drop &&
+	DROP_OID=$(git -C nofetch-repo hash-object -w --stdin <nf-drop) &&
+	HASH=$(printf "%s\n%s\n" "$KEEP_OID" "$DROP_OID" |
+		git -C nofetch-repo pack-objects .git/objects/pack/pack) &&
+	>"nofetch-repo/.git/objects/pack/pack-$HASH.promisor" &&
+	delete_object nofetch-repo "$KEEP_OID" &&
+	delete_object nofetch-repo "$DROP_OID" &&
+	delete_object nofetch-repo "$SUBTREE_OID" &&
+
+	git -C nofetch-repo repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out 2>err &&
+	test_must_be_empty err &&
+	test_grep ! "$KEEP_OID" out &&
+	test_grep "$DROP_OID" out
 '
 
 test_expect_success '--drop-filtered preserves packed local blobs' '
-- 
gitgitgadget

