Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479210;
	b=uJ7kb3JsQOlOzSz0MVBeto2Rq5f737Jbu+RnUKerpDlYjEl89dYZsBi+ZUC1Crt3l03x
	 6OJnOSylNLoO2yK+8aarzIkvEOAe7iVO1yRNyNquffeAxI19Uety+VGVhyzvR9vTO7Dd2
	 GBO5cwxN4M1tc40LWTyrQ6FxsD3HYzfxVSJZxB70r6HZCuNwcxNCCWQFj7AEPa+yYpv60
	 nnw41VuxaC38MNgu7miv5TvFtqi1HA0OLONIkqIUXf4QA8wdfp/Ex9rrOEB05yRJiF9Du
	 yHNapD5Q/J7Z5Y7ZQEXebeDWcm+hV8nJMLajaWWmTTnIyYpmBldrq90lQYYsHXL8+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=syO9JOH61Ql7aPG+7zBPIt2IUH7w5eyWRKxtUU7N4gk=;
	b=q0CDWLp+eMSC5XPDQYaY4Lq2ET0KqaQkB3wEkkraH7jQVDyLZzj3o/5DQP2kLXQUWLpU
	 BjJ/A5Pf/eQ4sleZ0OelJWafAOMEIf7IYM7ntJOdPwyJOg6TpEuGn6SIF93hozcWoowM3
	 L6+x3zaReUrPQAhi3jxeRwCR4RqkF4MSJ6cSs/blyKT2GRxUlQ0Teu9eN3DyzReRdkAUT
	 QwPcIADJCMraGcWKwL60vpYh/iglMcBqKN95XteeiNsOuH04VK2WichpcnL6dUKukrvuG
	 cxnkpIeTcVFjsGUBJnpP1CB8zP4KUw0DQTR7L7811a4XkzVKDZrn9fq7qbbmhjdgfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjnv4lL3;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F59606A687
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F59606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjnv4lL3
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5624511ebc5so4529801cf.3
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479209; x=1799084009; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=syO9JOH61Ql7aPG+7zBPIt2IUH7w5eyWRKxtUU7N4gk=;
        b=Rjnv4lL3piZ+mOZP6qFUzJR6FjLu91sgDr0OJJS0TSrBcum7K16lmMuj/AH7fZv59Q
         1eL23OzAALdic18GY00uOnvJIbFXi0wVq9b+vaacdBFVwKnAyOE59bv9ViaDT2IF35um
         kGsrn0RN/itSYPofwXxpYFK8IirDuwMp0sHjjlrqKYEeWB66YgcBeEJBJ3RmSeE4EKGq
         FdiK62T7hrwowa63DFnbQeHLj9tbOkXjnZfWTQV4l1xMidP/G1kxce3rVKSTrcCUlzFz
         1/bwTfifecCdHAAUv1nxosSVYfh7FMlliVk7TKIduOkcCUAPYj2pqXOkwxggv54AvTIN
         GBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479209; x=1799084009;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syO9JOH61Ql7aPG+7zBPIt2IUH7w5eyWRKxtUU7N4gk=;
        b=LAl3bnUFNW3EWV7aPQVqQDRICflEXSlBlNGaQDazw7tkH6qKr1fmSJhGyWS8HBSsm2
         H8Y6ByrEiusIrvlXa7LBYWZYx7PK9JvtvrSTvMw6ULwidheH5+mqEV34wDzMshE1+gTC
         DvceKGoM1FFAKoas68W7NQM/4Y5gVcAYqY/Sl4W4dHTFE+G3LVr/+Xt03R0Gb/+B+LxH
         4FRNogya4M+iYWJOVMZGKoekL5zsEuOgjs+1deSOILScdPHixVOQfJmBSwQOCu3N8saR
         9RHEe3RQsTSqVyxpFiuYCbrrzBXmB/foy6FdtbbzrSqgUt5tL4KhBPeBTzVY3vrWr1sc
         B1mQ==
X-Gm-Message-State: AB4q+uG61ox/gqv+fSqXu2kV7HusjXRn5FjGNAUgaTowyu2foiz1Bm+X
	6R9PxucYkNM9pzoCKGsXCy6+KFj9N9wVHkmh/uL7NoKTaw3gLbdlqiHxdhAM5B24
X-Gm-Gg: AZFdTZeQXo6gzsfaocDD7fITMraOON6Tdy3FdXQb4PoVB0LhaHdDJZRGQOFFBuiFjkJ
	tis4hJzFzNXzixLIcsVNPOFbactqw5wI+kUac8aRCGkuc9jAjYnVh7i0e2kjw/PsiOHYB3g1FRX
	WDcYw0yqI/mukrYRnHw4DD1rPwIMeBBqbrX40Oih6FjsUrDDxR23471PR2WbJCKSgL0ztLfiAAp
	U1tNrd61exI+XnQtnf2YLrUQa2o4XkOEAHpasTy+MWfYCLRlDLpcFXcrpcucSFImcqk7QJwuqae
	a0OZJlevxNQetKldqS1noaQvl2lLoNlEEINrxF1WpIbjk0qYH/tTlvxljLNF1CXsg3mg7c5F2Lf
	eLcP5WQpk7gZq143h6Gs0C+zMypxUyrgSCcijn8jMuYsSWE8ojQTAbdQHEll6h84TDkIEU00tq4
	5wirdT4oLRvQ+h42kc4dYA1q/IWRWZqsLi3BBi+wdWlp+qD4uAd0XMYU8Na1eJ+e6mefjs2RdH2
	taY31Sz5d4HMAzV5shgGepxxdy8y8DKeEnOTz9MspAXdNbzGf758fpo7poMUx4LBSR0f/LjwL2n
	kMcUCFFiHK/uU0a20ekQxXBfHjMEWdeUWH+YFj6GWs92yd6z6+Jb5A==
X-Received: by 2002:a05:622a:349:b0:55f:62f7:6260 with SMTP id d75a77b69052e-5608f504ad5mr349906861cf.66.1798479209124;
        Mon, 28 Dec 2026 09:33:29 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm237084081cf.27.2026.12.28.09.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:28 -0800 (PST)
Message-Id: <1bb5315b9c697c0a5d81be354ee6061c033f47ed.1798479203.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:19 +0000
Subject: [PATCH v3 3/7] status: say when the push branch was rebased cleanly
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
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

After rebasing pushed work onto a newer upstream without changing it,
"git status" reports the commits outside the upstream on both sides,
as if the branch and its push branch held different work.

When both sides hold the same commits on top of the upstream, say that
the branch was rebased cleanly:

  Your branch and 'origin/topic' have diverged,
  and have 51 and 1 different commits each (rebased cleanly on 'upstream/main').

The commits have to match one by one, in the same order, with the same
changes, messages and authors. After rewording, reordering or amending
a commit the branch has changes of its own to publish, and the counts
are shown as before.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 remote.c                 | 92 +++++++++++++++++++++++++++++++++++++---
 t/t6040-tracking-info.sh | 83 ++++++++++++++++++++++++++++++++++++
 2 files changed, 169 insertions(+), 6 deletions(-)

diff --git a/remote.c b/remote.c
index ac4bb7fede..370162ba93 100644
--- a/remote.c
+++ b/remote.c
@@ -17,6 +17,7 @@
 #include "path.h"
 #include "commit.h"
 #include "diff.h"
+#include "patch-ids.h"
 #include "revision.h"
 #include "dir.h"
 #include "setup.h"
@@ -2456,19 +2457,84 @@ int stat_tracking_info(struct branch *branch, int *num_ours, int *num_theirs,
 				num_ours, num_theirs, abf);
 }
 
+static bool same_author_and_message(struct commit *a, struct commit *b)
+{
+	const char *buf_a = repo_get_commit_buffer(the_repository, a, NULL);
+	const char *buf_b = repo_get_commit_buffer(the_repository, b, NULL);
+	size_t len_a, len_b;
+	const char *author_a = find_commit_header(buf_a, "author", &len_a);
+	const char *author_b = find_commit_header(buf_b, "author", &len_b);
+	const char *message_a = strstr(buf_a, "\n\n");
+	const char *message_b = strstr(buf_b, "\n\n");
+	bool same = author_a && author_b && len_a == len_b &&
+		    !memcmp(author_a, author_b, len_a) &&
+		    message_a && message_b && !strcmp(message_a, message_b);
+
+	repo_unuse_commit_buffer(the_repository, a, buf_a);
+	repo_unuse_commit_buffer(the_repository, b, buf_b);
+	return same;
+}
+
+static bool same_patch(struct commit *a, struct commit *b,
+		       struct diff_options *diffopts)
+{
+	struct object_id id_a, id_b;
+
+	return !commit_patch_id(a, diffopts, &id_a, 0) &&
+	       !commit_patch_id(b, diffopts, &id_b, 0) &&
+	       oideq(&id_a, &id_b);
+}
+
+/*
+ * Do the topmost "nr" commits of both branches match one by one, in the
+ * same order, with the same changes, messages and authors?
+ */
+static bool same_commits_on_top(const char *branch_name, const char *base,
+				int nr)
+{
+	struct commit *ours = lookup_commit_reference_by_name(branch_name);
+	struct commit *theirs = lookup_commit_reference_by_name(base);
+	struct patch_ids ids;
+	bool same = true;
+
+	init_patch_ids(the_repository, &ids);
+	while (same && nr--) {
+		same = ours && theirs &&
+		       !repo_parse_commit(the_repository, ours) &&
+		       !repo_parse_commit(the_repository, theirs) &&
+		       same_author_and_message(ours, theirs) &&
+		       same_patch(ours, theirs, &ids.diffopts);
+		if (same) {
+			ours = ours->parents ? ours->parents->item : NULL;
+			theirs = theirs->parents ? theirs->parents->item : NULL;
+		}
+	}
+	free_patch_ids(&ids);
+	return same;
+}
+
 /*
  * Count the commits that differ between branch_name and base but are not
  * in upstream. Return false when they cannot be counted or upstream
- * accounts for none of the ours and theirs commits.
+ * accounts for none of the ours and theirs commits. Otherwise set
+ * *rebased_cleanly when both sides hold the same commits on top of
+ * upstream.
  */
 static bool stat_outside_upstream(const char *branch_name, const char *base,
 				  const char *upstream, int ours, int theirs,
-				  int *ours_unmerged, int *theirs_unmerged)
+				  int *ours_unmerged, int *theirs_unmerged,
+				  bool *rebased_cleanly)
 {
 	if (stat_branch_pair(branch_name, base, upstream, ours_unmerged,
 			     theirs_unmerged, AHEAD_BEHIND_FULL) < 0)
 		return false;
-	return *ours_unmerged != ours || *theirs_unmerged != theirs;
+	if (*ours_unmerged == ours && *theirs_unmerged == theirs)
+		return false;
+	*rebased_cleanly = *ours_unmerged &&
+			   *ours_unmerged == *theirs_unmerged &&
+			   same_commits_on_top(branch_name, base,
+					       *ours_unmerged);
+	return true;
 }
 
 static char *resolve_compare_branch(struct branch *branch, const char *name)
@@ -2502,6 +2568,7 @@ static void format_branch_comparison(struct strbuf *sb,
 				     const char *push_branch_name,
 				     const char *upstream_name,
 				     int ours_unmerged, int theirs_unmerged,
+				     bool rebased_cleanly,
 				     enum ahead_behind_flags abf,
 				     unsigned flags)
 {
@@ -2547,7 +2614,17 @@ static void format_branch_comparison(struct strbuf *sb,
 					_("  (use \"git pull\" to update your local branch)\n"));
 		}
 	} else {
-		if (upstream_name)
+		if (rebased_cleanly)
+			strbuf_addf(sb,
+				Q_("Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commit each "
+				       "(rebased cleanly on '%s').\n",
+				   "Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commits each "
+				       "(rebased cleanly on '%s').\n",
+				   ours + theirs),
+				branch_name, ours, theirs, upstream_name);
+		else if (upstream_name)
 			strbuf_addf(sb,
 				Q_("Your branch and '%s' have diverged,\n"
 				       "and have %d and %d different commit each "
@@ -2614,6 +2691,7 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		char *upstream_name = NULL;
 		int ours, theirs, cmp;
 		int ours_unmerged = 0, theirs_unmerged = 0;
+		bool rebased_cleanly = false;
 		int is_upstream, is_push;
 		unsigned flags = 0;
 		const char *push_remote_name = NULL;
@@ -2644,7 +2722,8 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		if (cmp > 0 && ours && theirs && upstream_ref && !is_upstream &&
 		    stat_outside_upstream(branch->refname, full_ref,
 					  upstream_ref, ours, theirs,
-					  &ours_unmerged, &theirs_unmerged))
+					  &ours_unmerged, &theirs_unmerged,
+					  &rebased_cleanly))
 			upstream_name = refs_shorten_unambiguous_ref(
 				get_main_ref_store(the_repository),
 				upstream_ref, 0);
@@ -2691,7 +2770,8 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		format_branch_comparison(sb, !cmp, ours, theirs, short_ref,
 					 push_remote_name, push_branch_name,
 					 upstream_name, ours_unmerged,
-					 theirs_unmerged, abf, flags);
+					 theirs_unmerged, rebased_cleanly,
+					 abf, flags);
 		reported = 1;
 
 		free(full_ref);
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index f8df16a5de..f58dbdb6c0 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -778,4 +778,87 @@ test_expect_success 'status.compareBranches counts push divergence outside upstr
 	test_cmp expect actual
 '
 
+test_expect_success 'status.compareBranches after a clean rebase of the push branch' '
+	test_config -C test push.default current &&
+	test_config -C test status.compareBranches "@{upstream} @{push}" &&
+	(
+		cd test &&
+		git checkout -b feature19 origin/main &&
+		advance work19 &&
+		git push
+	) &&
+	git checkout main &&
+	advance main19a &&
+	advance main19b &&
+	git checkout - &&
+	(
+		cd test &&
+		git pull --rebase &&
+		git status >../actual
+	) &&
+	cat >expect <<-EOF &&
+	On branch feature19
+	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
+
+	Your branch and ${SQ}origin/feature19${SQ} have diverged,
+	and have 3 and 1 different commits each (rebased cleanly on ${SQ}origin/main${SQ}).
+
+	nothing to commit, working tree clean
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'status.compareBranches after rewording a rebased commit' '
+	test_config -C test push.default current &&
+	test_config -C test status.compareBranches "@{upstream} @{push}" &&
+	(
+		cd test &&
+		git checkout feature19 &&
+		git commit --amend -m "work19 reworded" &&
+		git status >../actual
+	) &&
+	cat >expect <<-EOF &&
+	On branch feature19
+	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
+
+	Your branch and ${SQ}origin/feature19${SQ} have diverged,
+	and have 3 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
+
+	nothing to commit, working tree clean
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'status.compareBranches after reordering rebased commits' '
+	test_config -C test push.default current &&
+	test_config -C test status.compareBranches "@{upstream} @{push}" &&
+	(
+		cd test &&
+		git checkout -b reordered origin/main &&
+		advance first &&
+		advance second &&
+		git push
+	) &&
+	git checkout main &&
+	advance main-reordered &&
+	git checkout - &&
+	(
+		cd test &&
+		git fetch &&
+		git reset --hard origin/main &&
+		git cherry-pick origin/reordered origin/reordered^ &&
+		git status >../actual
+	) &&
+	cat >expect <<-EOF &&
+	On branch reordered
+	Your branch is ahead of ${SQ}origin/main${SQ} by 2 commits.
+
+	Your branch and ${SQ}origin/reordered${SQ} have diverged,
+	and have 3 and 2 different commits each (2 and 2 not in ${SQ}origin/main${SQ}).
+
+	nothing to commit, working tree clean
+	EOF
+	test_cmp expect actual
+'
+
 test_done
-- 
gitgitgadget

