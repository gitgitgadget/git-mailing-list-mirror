Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899628;
	b=plJIwdFucfgpaJ3V/BMR5lRQXPKLPq0i+JXJTWAP7Zo4eZQs6oubCZGk+uy/1z/hDVM4
	 c14xLmKZf6dn5IW5b6Vw2oJonckPqk22zVQ1YpN9rQsYImg0aKtAgzxJYuT2aRcuZ2TiW
	 7fWXfNfOzfg7dxMc5RNrvLDW13Hp8dO4MLS196NjK6bAImXLWU110xkDvGfosm0bVcDDt
	 JzgQfJE6TJiG3nnOGf08oYv98N/o18C2AX0rx7sPu9QSf/cWuS9GTwj/6Jmhn59WN9ewI
	 /xXBVog7NoDhACl5sPlZagB2RhybL7saDRxNpWHiit831RiNJRVzCN5FzGI92ghEMCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899628;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=Wwd1ukYyfDMJVKi3YzYYxLziwGGnVWMTn91KneVMpLE=;
	b=0vtS7etuNNtZW1Cs9zrJrJx4VQfQSVGq35h1ngV3pAvdRiQvhMKH7qJgbkCN+CU5/5+9
	 +u46PK/jNnB3RGTIabhkxOne76avMCjFERCURoNnOElGLQEQAFdVbZsXtATLoKFVgS9UD
	 JVXr7HRtW1KAkxrXvA8LdGf3fFHx7c4S6ebJNvsk16uJePy9ScHfsQvLb9GD/0ABk6jrl
	 Ba6OeFk2metTmU0/zBhT1sUKStMtYmFT3HPTnQu60RYKKGVxL0KWi54aYiKr4viRmNvGV
	 cfR7El4xdYZ6WLA5VkLyao9qJGOGiMHVwr4b+Ukf0rFlOtV6/Rs9bGJ2A+DneOFeqRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="Q/uXqJFZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CB9606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Q/uXqJFZ
ARC-Seal: i=1; a=rsa-sha256; t=1796899620; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=RIK1WW3gnsGtHrxPtWHQCX46RZZVFfiRooWZybee5GYyShaghNmGUsjh/S0U3LbM5SxN1Eevm5l4pPJQ30k5b1S7WRFck+z/TM6PxJ6+PuebxY/AwMaRKKnYvw0PmUFfvmrlcypR8zMMn/l8dMssoZXniUkEb6oQ1rdNiBxMrdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796899620; h=Content-Type:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Wwd1ukYyfDMJVKi3YzYYxLziwGGnVWMTn91KneVMpLE=; 
	b=a5ZfirmRcqt5yLdrWm/G6Rj0YzjUapt6MMJK8rxP4sCPPUpXgTbjVbnyDvZk1OXJnwrXobouB1EaKAMerOHU8WjFu0xp2NcUBWiPzmKFb3uhzBBZn8V1inYwIwhSz0bS9L2hO2WxT10btxZZMQKlVOUbbEcHmlh7aTnPAgqzu0M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=vmiklos@collabora.com;
	dmarc=pass header.from=<vmiklos@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Q/uXqJFZRt3Xt1PKJC/cBlZu4yyKRyMl12RgkWCFqNNDtJCdHtYHwb7l96XUY7CRg/ZqzectHLlCNEELNSR/LpAWn5VxaaVdUP8Q40JaJSklP+ywn4WfQeWBPlLJvpEAgXMO3Yhw9/TrbJrOt1VUVMk1w8hH3QCCu4D5KHRWT98=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=Wwd1ukYyfDMJVKi3YzYYxLziwGGnVWMTn91KneVMpLE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796899617575347.13448978981467;
	Thu, 10 Dec 2026 02:46:57 -0800 (PST)
Date: Thu, 10 Dec 2026 11:46:52 +0100
From: Miklos Vajna <vmiklos@collabora.com>
To: gitster@pobox.com
Cc: szeder.dev@gmail.com, ps@pks.im, git@vger.kernel.org
Subject: [PATCH] log: fix -m --follow=merges losing the history of later
 parents
Message-ID: <axqDHI6KRQs7Qqm_@collabora.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/295.760.39
X-ZohoMailClient: External

With 'git log -m --follow=merges', a merge is diffed against each of its
parents, with rename following. Take the diamond case of t4219: the two
sides of a fork rename path0 to path1 and to path2, and the merge
renames the file to path. Here 'git log -m --follow=merges path'
doesn't show "A: add path0", "C: modify path0 on lower" and "Y: rename
path0 to path2".

The problem is that the parent loop in log_tree_diff() doesn't restore
the followed path between parents. When the diff against the first
parent finds a rename, the followed path is updated, and this has two
effects. First, the second parent is diffed with the already renamed
path, not with the path of the merge. Second, the path that
propagate_follow_pathspec_to_parent() records for each parent also
starts from that updated path, so history is lost on the side of the
second parent. Without -m, merges are not diffed, so the followed path
is not updated there.

Fix the problem by saving the path of the merge before the parent loop,
and restoring it before diffing each parent and after the loop. Do this
only for merges: for a commit with a single parent, the renamed path is
what --follow needs to continue with. Also do this only with
--follow=merges: plain --follow doesn't record a path for each parent,
so restoring the path of the merge would follow it into parents that
don't have it. Add a test for this, which shows the full history of the
diamond case with -m.

Signed-off-by: Miklos Vajna <vmiklos@collabora.com>
---

Hi Junio,

This was 3/5 in the v5 series of 'log: speed up --follow following
renames for non-linear history' at
<https://lore.kernel.org/git/cover.1794078554.git.vmiklos@collabora.com/>,
now on top of the --follow=merges opt-in. I suggest this as a separate,
small topic as it's a bugfix.

Thanks,

Miklos

 log-tree.c                  | 14 ++++++++++++++
 t/t4219-log-follow-merge.sh | 16 ++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/log-tree.c b/log-tree.c
index 6fca377ed1..2c80c06074 100644
--- a/log-tree.c
+++ b/log-tree.c
@@ -1191,6 +1191,7 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
 	struct object_id *oid;
 	int is_merge;
 	int all_need_diff = opt->diff || opt->diffopt.flags.exit_with_status;
+	char *path = NULL;
 
 	if (!all_need_diff && !opt->merges_need_diff)
 		return 0;
@@ -1242,10 +1243,19 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
 			return 0;
 	}
 
+	if (is_merge && opt->diffopt.flags.follow_renames &&
+	    opt->diffopt.flags.follow_merges)
+		path = xstrdup_or_null(
+			pathspec_single_path(&opt->diffopt.pathspec));
+
 	showed_log = 0;
 	for (;;) {
 		struct commit *parent = parents->item;
 
+		/* Diff each parent with the path of the merge */
+		if (path)
+			set_pathspec_to_single_path(&opt->diffopt.pathspec,
+						    path);
 		parse_commit_or_die(parent);
 		diff_tree_oid(get_commit_tree_oid(parent),
 			      oid, "", &opt->diffopt);
@@ -1260,6 +1270,10 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
 		log->parent = parents->item;
 		opt->loginfo = log;
 	}
+	/* Propagate to parents starting from the path of the merge, too */
+	if (path)
+		set_pathspec_to_single_path(&opt->diffopt.pathspec, path);
+	free(path);
 	return showed_log;
 }
 
diff --git a/t/t4219-log-follow-merge.sh b/t/t4219-log-follow-merge.sh
index 3f8a0009dd..0e55ed1467 100755
--- a/t/t4219-log-follow-merge.sh
+++ b/t/t4219-log-follow-merge.sh
@@ -149,4 +149,20 @@ test_expect_success '--follow=merges follows renames through a fork in a single
 	test_cmp expect actual.sorted
 '
 
+test_expect_success '--follow=merges follows renames through a fork with -m' '
+	git -C diamond log --follow=merges -m --pretty=tformat:%s path >log &&
+	grep "^[A-Z]: " log | sort >actual &&
+	cat >expect <<-\EOF &&
+	A: add path0
+	B: modify path0 on upper
+	C: modify path0 on lower
+	M: merge with rename to path
+	M: merge with rename to path
+	X: rename path0 to path1
+	Y: rename path0 to path2
+	Z: modify path
+	EOF
+	test_cmp expect actual
+'
+
 test_done
-- 
2.51.3

