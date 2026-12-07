Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672431;
	b=Rdsc5Hd6xRL7UB3jU0HY//m5dI5AMj7/fxGWFsaBVTs9SKB5hVn+sDyOiOPCXS/EyIQp
	 22Ej+ja/3wy+Kq9K2Df1Cvvjdhp7JOExNByKF8jNNJ1rDWIk+H5AjP+KjrGh9aD8oLzGZ
	 ceBa/VjY59ReHbT4pQPx+E1bV3EVAnchCZPrdVljOxfZ34VGDgFcjs32704dhnf9U9W0x
	 2rwDxy6oKbKgdixjW94LqSPFJLU82Zr8w3Yv7++2APjBq7H3HcDNShE/ygY2V7cKvj2yg
	 VY79A5sOkgIS3vzSCVU25/KjusZma1HPR7ulF4psD3YYbjJyx89KWdzVFmVrXc2CWYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=RBQq2Zl90w/CMeP8fucz3cAsPi0N08eI9JYLOEBcvBg=;
	b=ghy8/hpRqfpi17oecPQpqcgN18IK5JiRI7oO1tPVoggSMTuNMDJOtzHpAe36hEllGOuf
	 pkGvxaOhusfoc4zKCYcBm5LtPnYBr6m00n1bGYF0FXQOxdOB80k7ds1IeN/kQdWnavjfC
	 no/HOoEJUURrCmtmGVvXMlIxGrlo9gCBGEYzq9nTCnhOAk1PguoNcppSnC0XcYF2GSb3v
	 oEWITNos5nelg+x1K+jZpsLefiWjAtGGnIfHjJCcrGOZjHC3KI6v+hQQX1Jfv2tht1OeZ
	 q/aDPxhsKRGIhAANV7zKG2OTB6FgjMes4ggTIoijTRhuLt+K+m240lcwdH1LRRLDbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqWgkAKZ;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324AA606A333
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324AA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqWgkAKZ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86156cf8a7eso124610a34.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672430; x=1797277230; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RBQq2Zl90w/CMeP8fucz3cAsPi0N08eI9JYLOEBcvBg=;
        b=fqWgkAKZ1ines0XwdCtWzLDoNtDDoWmdX/zS1xA3Wpwrj9l1GBd/qp3Qw5qi22HHyV
         2He3P0mOacbQwIMb1N0uEHYb+mz9WGzdDTrY70WPaQYIJmvXqusbTLjDbynjLOn43z3d
         YD4tiJhuQA8KKfNCzQj/jjTxJChq/sVJbpTCrsjbSBdwI21mMm9J+rE8GeW8eXvym1Vg
         McihfqFrSimJeTV85O9frYLV2/BfHprTeeNft0LM8/z5XhLuxQlhHCpT25p/NVPyeSj5
         0Wz4ybQugDySQGdAE46M79jJz9CdAbY/F4XH4vPsQITSZVHsdZAOduzGv62V6ytnAMeo
         zfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672430; x=1797277230;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBQq2Zl90w/CMeP8fucz3cAsPi0N08eI9JYLOEBcvBg=;
        b=zR4iMpjpNCHjfsbHkdFgBXePOcAWF+DQfwgTwwxyLh3vP3M+omfME3JhuLFH+EwZGb
         FvouY4kN4juEtTW+Y89YeJejr9ZY5mkwSWv7RfqCHf7HMQO6EFIhXdiEG9kZ1iy0DGdz
         JRrbAi0yH/yYHxhOZTunGJpN608oXTBPGrLJv9508i3RRnuL47gGnT35AZ2a7tZL62r2
         B631wUOR/crKH7nuyfab5J67zhYjzo27I+Ze0R0tg7RFnOqUQNbMF6JpQhCFpYQKghz9
         EgiZfjGEoubKza7+lYar7/KsgvqufucjmVUb00K/fuQTz7gc7OXuXpkA0AwC/nYPXA9c
         KFhA==
X-Gm-Message-State: APuU4Z/c5NV7oRseN8kpj5iMBdUnelXnDyK6pFCozx+SCEveEYwFzLTO
	AqvtdXtj0KYrjxsn2cQu87cuXIkHp0lhXNQlmn0atcaqQpb67AnyW8PEVCmRxw==
X-Gm-Gg: AZFdTZehCOWKJHMci8ZydMjglws4BdObOE+Vd/2FIlPA0+XCFWO4uV9lC9BhNLFhkmK
	ayHLShBxKVdqhkKij03Myz2EVpZlDX/qEPSCyB8Iw2aKF4e7jTdEG3HKClM6Y1OgnpwgVWyfJBW
	efrYh9UaJCtbDvPcwntkgeRe6b/dQm+8LoEFuawnvnobxZnrb+kHeXj61h5DhRbIo8lI0i8Ft4W
	El1tjuMDEDiseO8Mu5qpqbrP5tM5HwOv6cshPfMFFZg9EQtRFdk0avGDP2ONVctQvhMqr8C+8mJ
	K4pwdp26O/OJaDrMaL0owqsj9uxOM2Wfz/vmzOcYCqDqTaiBt5XXNFqdPgS/6ziYsnMhkdHwdrg
	oTxOl2ZeUdRwNqBtUDFwdTfSt+bcOJS05C4kbWyS9qx+BcL4OXqTwMxwRxT0mXpKl10P1iOleJt
	H19jtFsQdDO/0l647WtBstM4zhnsZBfFK/cd88J0Jz98Jj6jFlmwFvGeV49HlNTj8F/uBEEditk
	p0/Hn5LHdA4EEYF3os+eYjJ2c1HCA3/QQomPJPyos7hfuiZvndaMUfgHFLK36mdr/IN+TtCPW8r
	s6IEqMVpb7oCS8yzTHChVOZwGnvkvecin+1tXVSzFGmMXlwfdpoH
X-Received: by 2002:a05:6830:7199:b0:862:a5be:a6a4 with SMTP id 46e09a7af769-8642a29de36mr484659a34.13.1796672429855;
        Mon, 07 Dec 2026 11:40:29 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e76bdsm11547251a34.8.2026.12.07.11.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:29 -0800 (PST)
Message-Id: <2e7bffefb13f41c857037db80450f87fd0597bf6.1796672422.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:18 +0000
Subject: [PATCH 3/7] repack: respect kept packs, --local, and preciousObjects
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

"git repack --drop-filtered" runs candidate enumeration and --dry-run
before checking extensions.preciousObjects or discovering kept packs.
Both enumeration and promisor repacking also ignore .keep, --keep-pack,
and -l, and promisor repacking discards iteration errors.

Fix these inconsistencies:

 - Move enumeration and --dry-run after the preciousObjects check and
   existing_packs_collect(), marking --keep-pack packs in memory with
   pack_keep_in_core = 1.

 - Skip kept packs consistently and honor -l in both enumeration and
   promisor repacking, skipping on-disk .keep packs only when a local
   .keep pack exists (matching pack-objects --honor-pack-keep so
   repacking without -l still copies alternate .keep promisor packs).
   Restrict --dry-run to local packs so alternate-only blobs are not
   reported as deleted.

 - Abort if promisor pack iteration fails, clean up the pack-objects
   child on error, and return exit status 1 (not 255) on negative
   errors from cmd_repack().

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 builtin/repack.c                | 161 ++++++++++++++++---------------
 repack-filtered.c               |  12 ++-
 repack-promisor.c               |  15 ++-
 repack.c                        |  20 +++-
 repack.h                        |  12 ++-
 t/t7706-repack-drop-filtered.sh | 164 ++++++++++++++++++++++++++++++++
 6 files changed, 300 insertions(+), 84 deletions(-)

diff --git a/builtin/repack.c b/builtin/repack.c
index d28d1bfb19..898e50f56c 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -333,33 +333,6 @@ int cmd_repack(int argc,
 		if (!repo_has_promisor_remote(repo))
 			die(_("--drop-filtered requires a promisor remote"));
 
-		/*
-		 * Refuse to run while another operation is in progress. A
-		 * dropped object would just be lazily re-fetched when the
-		 * operation resumes, but triggering a network fetch in the
-		 * middle of a half-finished
-		 * merge/rebase/cherry-pick/revert/bisect is a poor
-		 * experience, so this is a UX convenience rather than a
-		 * safety measure. Bare repositories have no such state, so
-		 * the check is skipped there.
-		 */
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
-
 		/*
 		 * Explicit -b or --pack-kept-objects on the command line were
 		 * rejected above; silently override config-derived settings
@@ -374,50 +347,6 @@ int cmd_repack(int argc,
 		 * redundant packs must be deleted. Imply -d.
 		 */
 		delete_redundant = 1;
-
-		ret = enumerate_promisor_blobs(repo, &po_args.filter_options, &drop_oids);
-
-		if (ret)
-			goto cleanup;
-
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
-		if (dry_run) {
-			struct oidset_iter iter;
-			const struct object_id *oid;
-
-			oidset_iter_init(&drop_oids, &iter);
-			while ((oid = oidset_iter_next(&iter)))
-				printf("%s\n", oid_to_hex(oid));
-
-			/*
-			 * Only list the candidates to be dropped; skip
-			 * the actual repack
-			 */
-			ret = 0;
-			goto cleanup;
-		}
 	}
 
 	if (delete_redundant && repo->repository_format_precious_objects)
@@ -476,15 +405,95 @@ int cmd_repack(int argc,
 		strbuf_release(&path);
 	}
 
-	packdir = mkpathdup("%s/pack", repo_get_object_directory(repo));
-	packtmp_name = xstrfmt(".tmp-%d-pack", (int)getpid());
-	packtmp = mkpathdup("%s/%s", packdir, packtmp_name);
-
 	existing.repo = repo;
 	keep_pack_list.cmp = fspathcmp;
 	string_list_sort(&keep_pack_list);
 	existing_packs_collect(&existing, &keep_pack_list);
 
+	if (drop_filtered) {
+		/*
+		 * Refuse to run while another operation is in progress. A
+		 * dropped object would just be lazily re-fetched when the
+		 * operation resumes, but triggering a network fetch in the
+		 * middle of a half-finished
+		 * merge/rebase/cherry-pick/revert/bisect is a poor
+		 * experience, so this is a UX convenience rather than a
+		 * safety measure. Bare repositories have no such state, so
+		 * the check is skipped there.
+		 */
+		if (!is_bare_repository(repo)) {
+			struct wt_status_state state = { 0 };
+
+			wt_status_get_state(repo, &state, 0);
+			if (state.merge_in_progress || state.revert_in_progress ||
+			    state.rebase_in_progress || state.bisect_in_progress ||
+			    state.cherry_pick_in_progress || state.am_in_progress ||
+			    state.rebase_interactive_in_progress) {
+				wt_status_state_free_buffers(&state);
+				die(_("--drop-filtered cannot be used while "
+				      "another operation (merge, rebase, am, "
+				      "cherry-pick, revert, or bisect) is in "
+				      "progress"));
+			}
+			wt_status_state_free_buffers(&state);
+		}
+
+		/*
+		 * Restrict --dry-run to local packs so alternate-only blobs are
+		 * not reported as deleted; live runs without -l still include
+		 * alternate blobs in drop_oids so repack_promisor_objects()
+		 * does not copy filtered alternate blobs into local packs.
+		 */
+		ret = enumerate_promisor_blobs(repo, &po_args.filter_options,
+					       po_args.local || dry_run,
+					       &drop_oids);
+		if (ret)
+			goto cleanup;
+
+		/*
+		 * Refuse to drop blobs that the current index references.
+		 * Such a blob would only be lazily re-fetched by the next
+		 * command that touches the worktree, so dropping it reclaims
+		 * nothing. This guard just avoids that churn. Bare
+		 * repositories have no index, so the check is skipped there.
+		 */
+		if (!is_bare_repository(repo) && oidset_size(&drop_oids)) {
+			struct index_state *istate = repo->index;
+			unsigned int i;
+
+			if (repo_read_index(repo) < 0)
+				die(_("could not read the index"));
+
+			for (i = 0; i < istate->cache_nr; i++) {
+				const struct cache_entry *ce = istate->cache[i];
+
+				if (oidset_contains(&drop_oids, &ce->oid))
+					die(_("cannot drop '%s' (%s): it is referenced by the current index"),
+						ce->name, oid_to_hex(&ce->oid));
+			}
+		}
+
+		if (dry_run) {
+			struct oidset_iter iter;
+			const struct object_id *oid;
+
+			oidset_iter_init(&drop_oids, &iter);
+			while ((oid = oidset_iter_next(&iter)))
+				printf("%s\n", oid_to_hex(oid));
+
+			/*
+			 * Only list the candidates to be dropped; skip
+			 * the actual repack
+			 */
+			ret = 0;
+			goto cleanup;
+		}
+	}
+
+	packdir = mkpathdup("%s/pack", repo_get_object_directory(repo));
+	packtmp_name = xstrfmt(".tmp-%d-pack", (int)getpid());
+	packtmp = mkpathdup("%s/%s", packdir, packtmp_name);
+
 	if (geometry.split_factor) {
 		if (pack_everything)
 			die(_("options '%s' and '%s' cannot be used together"), "--geometric", "-A/-a");
@@ -852,5 +861,5 @@ cleanup:
 	pack_objects_args_release(&po_args);
 	pack_objects_args_release(&cruft_po_args);
 
-	return ret;
+	return ret < 0 ? 1 : ret;
 }
diff --git a/repack-filtered.c b/repack-filtered.c
index 869b9fc6e3..aa40374eba 100644
--- a/repack-filtered.c
+++ b/repack-filtered.c
@@ -87,6 +87,7 @@ static int collect_promisor_blob(const struct object_id *oid,
 
 int enumerate_promisor_blobs(struct repository *repo,
 			     const struct list_objects_filter_options *filter,
+			     bool local_only,
 			     struct oidset *to_drop)
 {
 	struct oidset all_promisor_blobs = OIDSET_INIT;
@@ -94,8 +95,16 @@ int enumerate_promisor_blobs(struct repository *repo,
 		.repo = repo,
 		.set = &all_promisor_blobs
 	};
+	enum odb_for_each_object_flags flags =
+		ODB_FOR_EACH_OBJECT_PROMISOR_ONLY |
+		ODB_FOR_EACH_OBJECT_SKIP_IN_CORE_KEPT_PACKS;
 	int ret = 0;
 
+	if (local_only)
+		flags |= ODB_FOR_EACH_OBJECT_LOCAL_ONLY;
+	if (repack_has_local_kept_pack(repo))
+		flags |= ODB_FOR_EACH_OBJECT_SKIP_ON_DISK_KEPT_PACKS;
+
 	/*
 	 * The caller (cmd_repack) is responsible for validating that a
 	 * blob:limit filter and a promisor remote are present before
@@ -113,8 +122,7 @@ int enumerate_promisor_blobs(struct repository *repo,
 	 * ODB_FOR_EACH_OBJECT_PROMISOR_ONLY is the correct approach.
 	 */
 	ret = odb_for_each_object(repo->objects, NULL,
-			collect_promisor_blob, &cb,
-			ODB_FOR_EACH_OBJECT_PROMISOR_ONLY);
+				  collect_promisor_blob, &cb, flags);
 	if (ret)
 		goto cleanup;
 
diff --git a/repack-promisor.c b/repack-promisor.c
index fabfdc168a..68b96f9e56 100644
--- a/repack-promisor.c
+++ b/repack-promisor.c
@@ -1,6 +1,7 @@
 #include "git-compat-util.h"
 #include "repack.h"
 #include "hex.h"
+#include "odb.h"
 #include "pack.h"
 #include "packfile.h"
 #include "path.h"
@@ -97,8 +98,17 @@ void repack_promisor_objects(struct repository *repo,
 {
 	struct write_oid_context ctx;
 	struct child_process cmd = CHILD_PROCESS_INIT;
+	enum odb_for_each_object_flags flags =
+		ODB_FOR_EACH_OBJECT_PROMISOR_ONLY |
+		ODB_FOR_EACH_OBJECT_SKIP_IN_CORE_KEPT_PACKS;
+
+	if (args->local)
+		flags |= ODB_FOR_EACH_OBJECT_LOCAL_ONLY;
+	if (!args->pack_kept_objects && repack_has_local_kept_pack(repo))
+		flags |= ODB_FOR_EACH_OBJECT_SKIP_ON_DISK_KEPT_PACKS;
 
 	prepare_pack_objects(&cmd, args, packtmp);
+	cmd.clean_on_exit = 1;
 	cmd.in = -1;
 
 	/*
@@ -111,8 +121,9 @@ void repack_promisor_objects(struct repository *repo,
 	ctx.cmd = &cmd;
 	ctx.algop = repo->hash_algo;
 	ctx.to_drop = to_drop;
-	odb_for_each_object(repo->objects, NULL, write_oid, &ctx,
-			    ODB_FOR_EACH_OBJECT_PROMISOR_ONLY);
+	if (odb_for_each_object(repo->objects, NULL, write_oid, &ctx,
+				flags) < 0)
+		die(_("failed to enumerate promisor objects"));
 
 	if (cmd.in == -1) {
 		/* No packed objects; cmd was never started */
diff --git a/repack.c b/repack.c
index eecc9ce8bf..ef8594b5d8 100644
--- a/repack.c
+++ b/repack.c
@@ -144,12 +144,16 @@ void existing_packs_collect(struct existing_packs *existing,
 		strbuf_addstr(&buf, base);
 		strbuf_strip_suffix(&buf, ".pack");
 
-		if (p->pack_keep || string_list_has_string(extra_keep, base))
+		if (string_list_has_string(extra_keep, base)) {
+			p->pack_keep_in_core = 1;
 			string_list_append(&existing->kept_packs, buf.buf);
-		else if (p->is_cruft)
+		} else if (p->pack_keep) {
+			string_list_append(&existing->kept_packs, buf.buf);
+		} else if (p->is_cruft) {
 			string_list_append(&existing->cruft_packs, buf.buf);
-		else
+		} else {
 			string_list_append(&existing->non_kept_packs, buf.buf);
+		}
 	}
 
 	existing->source = existing->repo->objects->source;
@@ -166,6 +170,16 @@ int existing_packs_has_non_kept(const struct existing_packs *existing)
 	return existing->non_kept_packs.nr || existing->cruft_packs.nr;
 }
 
+bool repack_has_local_kept_pack(struct repository *repo)
+{
+	struct packed_git *p;
+
+	repo_for_each_pack(repo, p)
+		if (p->pack_local && p->pack_keep)
+			return true;
+	return false;
+}
+
 static void existing_pack_mark_for_deletion(struct string_list_item *item)
 {
 	item->util = (void*)((uintptr_t)item->util | DELETE_PACK);
diff --git a/repack.h b/repack.h
index 9f95e3a26f..dfeb7817f4 100644
--- a/repack.h
+++ b/repack.h
@@ -79,7 +79,8 @@ struct existing_packs {
  *
  * A non-empty extra_keep must be sorted and use fspathcmp() as its
  * comparator. Its entries are pack basenames, including the ".pack"
- * suffix.
+ * suffix. Packs matching extra_keep are also marked with
+ * pack_keep_in_core = 1.
  */
 void existing_packs_collect(struct existing_packs *existing,
 			    const struct string_list *extra_keep);
@@ -95,6 +96,8 @@ void existing_packs_remove_redundant(struct existing_packs *existing,
 				     bool wrote_incremental_midx);
 void existing_packs_release(struct existing_packs *existing);
 
+bool repack_has_local_kept_pack(struct repository *repo);
+
 struct generated_pack;
 
 struct generated_pack *generated_pack_populate(const char *name,
@@ -171,8 +174,15 @@ int write_filtered_pack(const struct write_pack_opts *opts,
 			struct existing_packs *existing,
 			struct string_list *names);
 
+/*
+ * Enumerate promisor blobs matching filter into to_drop. In-core kept
+ * packs are always skipped, and on-disk .keep packs are skipped when at
+ * least one local .keep pack exists (matching pack-objects
+ * --honor-pack-keep). Alternate packs are skipped when local_only is set.
+ */
 int enumerate_promisor_blobs(struct repository *repo,
 			     const struct list_objects_filter_options *filter,
+			     bool local_only,
 			     struct oidset *to_drop);
 
 int write_cruft_pack(const struct write_pack_opts *opts,
diff --git a/t/t7706-repack-drop-filtered.sh b/t/t7706-repack-drop-filtered.sh
index 3faeb5f082..5c60ffc672 100755
--- a/t/t7706-repack-drop-filtered.sh
+++ b/t/t7706-repack-drop-filtered.sh
@@ -308,4 +308,168 @@ test_expect_success '--pack-kept-objects still packs kept objects without --drop
 	test_grep "$KEPT_OID" new-objects
 '
 
+test_expect_success '--drop-filtered rejects precious-objects repo even on --dry-run' '
+	test_when_finished "rm -rf precious-repo" &&
+	test_create_repo precious-repo &&
+	test_commit -C precious-repo base &&
+	git -C precious-repo config core.repositoryformatversion 1 &&
+	git -C precious-repo config extensions.partialclone origin &&
+	git -C precious-repo config extensions.preciousObjects true &&
+	git -C precious-repo config remote.origin.promisor true &&
+	git -C precious-repo config remote.origin.url "." &&
+
+	test_must_fail git -C precious-repo repack --drop-filtered \
+		--filter=blob:limit=1k --dry-run -a 2>err &&
+	test_grep "cannot delete packs in a precious-objects repo" err
+'
+
+test_expect_success '--drop-filtered respects .keep, --keep-pack, and -l' '
+	test_when_finished "rm -rf kept-repo alt-repo" &&
+	test_create_repo alt-repo &&
+	test_commit -C alt-repo alt-base &&
+	test-tool genrandom alt-big 3072 >alt-big &&
+	ALT_BIG=$(git -C alt-repo hash-object -w --stdin <alt-big) &&
+	test-tool genrandom alt-small 512 >alt-small &&
+	ALT_SMALL=$(git -C alt-repo hash-object -w --stdin <alt-small) &&
+	ALT_HASH=$(printf "%s\n%s\n" "$ALT_BIG" "$ALT_SMALL" |
+		git -C alt-repo pack-objects .git/objects/pack/pack) &&
+	>"alt-repo/.git/objects/pack/pack-$ALT_HASH.promisor" &&
+	delete_object alt-repo "$ALT_BIG" &&
+	delete_object alt-repo "$ALT_SMALL" &&
+
+	test_create_repo kept-repo &&
+	test_commit -C kept-repo base &&
+	git -C kept-repo config core.repositoryformatversion 1 &&
+	git -C kept-repo config extensions.partialclone origin &&
+	git -C kept-repo config remote.origin.promisor true &&
+	git -C kept-repo config remote.origin.url "." &&
+	echo "$(pwd)/alt-repo/.git/objects" >kept-repo/.git/objects/info/alternates &&
+
+	test-tool genrandom keep-dot 3072 >keep-dot &&
+	KEEP_DOT=$(git -C kept-repo hash-object -w --stdin <keep-dot) &&
+	KD_HASH=$(printf "%s\n" "$KEEP_DOT" |
+		git -C kept-repo pack-objects .git/objects/pack/pack) &&
+	>"kept-repo/.git/objects/pack/pack-$KD_HASH.promisor" &&
+	>"kept-repo/.git/objects/pack/pack-$KD_HASH.keep" &&
+	delete_object kept-repo "$KEEP_DOT" &&
+
+	test-tool genrandom keep-opt 3072 >keep-opt &&
+	KEEP_OPT=$(git -C kept-repo hash-object -w --stdin <keep-opt) &&
+	KO_HASH=$(printf "%s\n" "$KEEP_OPT" |
+		git -C kept-repo pack-objects .git/objects/pack/pack) &&
+	>"kept-repo/.git/objects/pack/pack-$KO_HASH.promisor" &&
+	delete_object kept-repo "$KEEP_OPT" &&
+
+	test-tool genrandom drop-me 3072 >drop-me &&
+	DROP_ME=$(git -C kept-repo hash-object -w --stdin <drop-me) &&
+	DM_HASH=$(printf "%s\n" "$DROP_ME" |
+		git -C kept-repo pack-objects .git/objects/pack/pack) &&
+	>"kept-repo/.git/objects/pack/pack-$DM_HASH.promisor" &&
+	delete_object kept-repo "$DROP_ME" &&
+
+	# Even without -l, --dry-run does not list alternate-only blobs.
+	git -C kept-repo repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a --keep-pack="pack-$KO_HASH.pack" >out &&
+	test_grep "$DROP_ME" out &&
+	test_grep ! "$KEEP_DOT" out &&
+	test_grep ! "$KEEP_OPT" out &&
+	test_grep ! "$ALT_BIG" out &&
+
+	# Configured repack.packKeptObjects=true is ignored so .keep packs
+	# stay untouched and are not reported as drop candidates.
+	git -C kept-repo -c repack.packKeptObjects=true \
+		repack --drop-filtered --filter=blob:limit=1k --dry-run -a -l \
+		--keep-pack="pack-$KO_HASH.pack" >out &&
+	test_grep "$DROP_ME" out &&
+	test_grep ! "$KEEP_DOT" out &&
+	test_grep ! "$KEEP_OPT" out &&
+	test_grep ! "$ALT_BIG" out &&
+
+	git -C kept-repo -c repack.packKeptObjects=true \
+		repack --drop-filtered --filter=blob:limit=1k -a -l \
+		--keep-pack="pack-$KO_HASH.pack" &&
+
+	(
+		cd kept-repo/.git/objects/pack &&
+		printf "%s\n" pack-*.promisor | sort
+	) >actual-promisors &&
+	printf "%s\n" "pack-$KD_HASH.promisor" "pack-$KO_HASH.promisor" |
+		sort >expect-promisors &&
+	test_cmp expect-promisors actual-promisors &&
+
+	git -C kept-repo cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+	test_grep ! "$DROP_ME" present &&
+	test_grep "$KEEP_DOT" present &&
+	test_grep "$KEEP_OPT" present &&
+	test_grep "$ALT_BIG" present &&
+	test_grep "$ALT_SMALL" present &&
+
+	# Verify -l did not copy alternate blobs into the local repo.
+	mv kept-repo/.git/objects/info/alternates kept-repo/alternates.bak &&
+	git -C kept-repo cat-file --batch-all-objects \
+		--batch-check="%(objectname)" >local-after-l &&
+	test_grep ! "$ALT_BIG" local-after-l &&
+	test_grep ! "$ALT_SMALL" local-after-l &&
+
+	# Without -l, a live repack copies surviving alternate promisor blobs
+	# locally while still excluding filtered alternate blobs.
+	mv kept-repo/alternates.bak kept-repo/.git/objects/info/alternates &&
+	git -C kept-repo repack --drop-filtered --filter=blob:limit=1k -a \
+		--keep-pack="pack-$KO_HASH.pack" &&
+	rm kept-repo/.git/objects/info/alternates &&
+	git -C kept-repo cat-file --batch-all-objects \
+		--batch-check="%(objectname)" >local-after-nol &&
+	test_grep "$ALT_SMALL" local-after-nol &&
+	test_grep ! "$ALT_BIG" local-after-nol
+'
+
+test_expect_success 'repack without -l repacks alternate .keep promisor packs' '
+	test_when_finished "rm -rf alt-keep dissoc-normal dissoc-drop ak-big ak-small" &&
+	test_create_repo alt-keep &&
+	test_commit -C alt-keep alt-base &&
+	test-tool genrandom ak-big 3072 >ak-big &&
+	ALT_BIG=$(git -C alt-keep hash-object -w --stdin <ak-big) &&
+	test-tool genrandom ak-small 512 >ak-small &&
+	ALT_SMALL=$(git -C alt-keep hash-object -w --stdin <ak-small) &&
+	ALT_HASH=$(printf "%s\n%s\n" "$ALT_BIG" "$ALT_SMALL" |
+		git -C alt-keep pack-objects .git/objects/pack/pack) &&
+	>"alt-keep/.git/objects/pack/pack-$ALT_HASH.promisor" &&
+	>"alt-keep/.git/objects/pack/pack-$ALT_HASH.keep" &&
+	delete_object alt-keep "$ALT_BIG" &&
+	delete_object alt-keep "$ALT_SMALL" &&
+
+	for r in dissoc-normal dissoc-drop
+	do
+		test_create_repo "$r" &&
+		git -C "$r" config core.repositoryformatversion 1 &&
+		git -C "$r" config extensions.partialclone origin &&
+		git -C "$r" config remote.origin.promisor true &&
+		git -C "$r" config remote.origin.url "." &&
+		echo "$(pwd)/alt-keep/.git/objects" >"$r/.git/objects/info/alternates" ||
+			return 1
+	done &&
+
+	# Normal repack -a -d (e.g. clone --dissociate) copies all alternate
+	# .keep promisor objects locally.
+	git -C dissoc-normal repack -a -d &&
+	rm dissoc-normal/.git/objects/info/alternates &&
+	git -C dissoc-normal cat-file --batch-all-objects \
+		--batch-check="%(objectname)" >normal-present &&
+	test_grep "$ALT_BIG" normal-present &&
+	test_grep "$ALT_SMALL" normal-present &&
+
+	# --dry-run still omits alternate-only blobs, while live --drop-filtered
+	# without -l copies surviving alternate .keep blobs and drops filtered ones.
+	git -C dissoc-drop repack --drop-filtered --filter=blob:limit=1k \
+		--dry-run -a >out &&
+	test_grep ! "$ALT_BIG" out &&
+
+	git -C dissoc-drop repack --drop-filtered --filter=blob:limit=1k -a &&
+	rm dissoc-drop/.git/objects/info/alternates &&
+	git -C dissoc-drop cat-file --batch-all-objects \
+		--batch-check="%(objectname)" >drop-present &&
+	test_grep "$ALT_SMALL" drop-present &&
+	test_grep ! "$ALT_BIG" drop-present
+'
+
 test_done
-- 
gitgitgadget

