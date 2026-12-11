Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014260;
	b=QUtc+sx0y0gfgR9DQi90rebTB70qieFETP+ald+Mpa5LCfWMfHQv52ad2x0XGOYIhj1X
	 1Sqg9XF7rqRWS6lkCrYo5e3N8JTUewciKEfg8GoEH44zdHxWljGz8TvwQVlmzpUTrFt4C
	 XaPPg9w9KatdSuBBFiY/7oMBUTPyDug2LREXXed91fp8OkcXxwKxwxYodDdnZC1HvaukR
	 xdn1YNExWCD/lja/pzj8aFOats+tQoL9H3GwtC9IfDM25eaRMsh8SNojCSnDEfvrwdNwX
	 p1S/uZNygt8bj7n7qhjUdWzVxJUOP+IabtGTUeNBWdFVyHG8jxfv/+RkTjfIfCkOSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=ggUO6YwfUvvL3iSqyrOQvr4p9Sysso50eoi0Aj4P45Y=;
	b=XASQABvKjhHi+51gnAF/iC5mQhkg+smR6Scd442NRCrt3s8fg1vHEymiznKkwiePXlOt
	 G8JMXMYMWQK9dYEw4MdoNmIqa2MZsmCaQhmVWodnhzF+kjdv4TXv9cQ5fjZ+ViCYWBLa3
	 ynpRf8aTmiUd52JRs457BvYTW7/7A58N9nn4IKTtNjMC0wDzVe7wG8iNEB63+pK/Vu2I/
	 Sjqe/zY+3IRNJwaVcy/TopfURZJxZoW+mndgp8gTdAfztcdwEwaImJAtA6Jz+ACBS/+0g
	 jfHLAmEYKn/ygujFoV2+XPyB+x8Eh+xAW98vqg72VwBmB49ARRH0UhdcOC4ItOungAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtEqmjlA;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BC2606A698
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BC2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtEqmjlA
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e62bd929acso565427b3a.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014259; x=1797619059; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ggUO6YwfUvvL3iSqyrOQvr4p9Sysso50eoi0Aj4P45Y=;
        b=VtEqmjlAAQxiaCGNaIGT9bFD2E1imqzuyhaTm3WN0ZTSHL3t/8ozix89g3hGKYj04F
         jKlgs176fUfWyhDiqoFbNCGSiQPwJ5Ki6SA+0XoN8GC3+6hEK/MnKky6kuu363HUmHaw
         5WxSx7TexLdqD39qo9vgylvD2G0QipM0F1SXuyjFlCxfkylyBysN6tZmwuHwuSM7PERt
         YW6uq+cy7zDZ2uR9X217l9SVdUhAyBVceBGgRQJizE1jCQ9l+e9v3rXWsNXD/uiHfweE
         4X/JLJFmcsm1XEY0NOQ6vwzgX9KIcTZwpiHwbaB4sRWT52YCTCsfGI1LsSlvuJgSS4mp
         pjpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014259; x=1797619059;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggUO6YwfUvvL3iSqyrOQvr4p9Sysso50eoi0Aj4P45Y=;
        b=pb4OxHcMudH1dByaDG9AZtvNHGmuKRuNlxukmQAW3KaYi73xoQuHN2e7IeqFApccxw
         hWHhpwAlVpe3Uah3hZch8RJ5gKhsi8uGBSfJ/pla8GQqDIdw43md8JSvCAjjosKLZW9e
         sxkzhNmPenszJPavBXtHP3I6syJOTcEt0aznI66kDgIuTk/bF3OgjvJw1ABq+B5qxsJX
         eRWMsb3mvudUE7unxMiQixOT+nr8GSYU0Qdg7KoMqQ6dDjsAbATS54tn6FEZ60G3+vAz
         UdDHxKTDrWgVPMx8oTl9/rsQUE5/48M6addomRxV0itcVfvoxH8++rjg6RG+0Xrpbqo1
         K0Pw==
X-Gm-Message-State: AB4q+uHwabnw1pqCvekjgp93QucQPQSs9LoWlP5YdGa6JY8TZcDhAXTi
	MEFkibZKD986gIYmOdxPRTIgZ8cvG4e81M2a/FOG52uS4mt9ffVQTFe6ngsdsA==
X-Gm-Gg: AZFdTZesix+9f3bVnjj6JGeIX5k94wRNUXYOLmTHXRr0i67dg6HsLcFVrEV1P07/V2h
	AEefP0O1p7Rm1Tj+4X5U7vJ/QKX2kb0pomc5WCrSFq7Muj6MtoX+hQPxL30XRSqAopBnSZMh2lt
	2NZ0+JwrRSpw94b36THKnlNAOnxSuuOSExgjERYNC1PcK4EKoUWiEmfLuyxVgWJ0CU99hQ+TkU3
	4UJteRFC4iHGLmpYdgJCJ0UF8svqjUDmCWJAqNZSS6h+L+g2EdfvIIEpseIIX/dV3w5wuZ/a+8q
	dfBNOkih+CDpzdDHdobqQMBabO2zbBPJVlJg35QUGAY1qyiBehX2ktF2XOTrOamuyfNm3bmYjSd
	iUtWblNmzAEDRWPDGCgrr1x71z02nv2S2/94hZ6WJ240zvz8NmJAbtWWucl1JQF59CcFzm8ot9J
	4HZzZyb/rzxlIMK2gTxKkjo3E0zVXPNZ4BZ4xUp5CvUbUZRwYYlAOHwVAwEDTaC9J7RIZpeuHeK
	bDKUuzsyAtVgmAC2CYldh+bMGw/szSMSivIelke0BpIXWg9nQMpVeIBjoOXKrbF5u8UZ3UBs07g
	n2msQy01FdShhzX+gFfevvhHQSe6AZtUKts5aAsSo69/PgKGLpdjtCFeLOu0Z1C9zVqLQpPC8MN
	bO/3j33o=
X-Received: by 2002:a17:90b:3910:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b8ba7e4177mr3014054a91.17.1797014258568;
        Fri, 11 Dec 2026 10:37:38 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-24.us-west-2.compute.amazonaws.com. [3.42.157.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm3053373a91.4.2026.12.11.10.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:38 -0800 (PST)
Message-Id: <a260b34bfe4b1c8b1a66fe725d5abceaaa96a92c.1797014251.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 18:37:29 +0000
Subject: [PATCH v2 5/7] repack: preserve HEAD and worktree blobs with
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
index 8d43c6c942..c36ef09968 100644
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
@@ -415,32 +413,24 @@ int cmd_repack(int argc,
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
@@ -451,32 +441,13 @@ int cmd_repack(int argc,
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

