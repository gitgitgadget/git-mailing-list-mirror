Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627703;
	b=HDAaqu2k5PMoweJtyN3RxxIC8BotRaXac8v4tYLxzhUi9dIBN246FqZFenGExsAF+q6m
	 NxIZ9uP5Zlmuq4Q8qE8jYdw/guT/ni6hvA6u6VDPLncH6JYux8qjFFu/s+RJt6xuIJnhx
	 IaBEW5tntXciLHzjicUghYHQ89tMNxA10miL3LWplw6qcxY9OH2y/G+/TI3xX+k+XzpqS
	 pYOyduGPZbpVuZti4yT40ueCGPyDseKBT0Cc5Kc1BwOGj6iC2iEW72EacwKn6jgWnWbQP
	 pVgvT2c+GrQX8NOLPTJcERikAmYsedKJoh0qNt8uQTXkJ4mXC+98P2TeA6JqtQYwdzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627703;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=OXwcjyST8aVuLEVPxU9l3aKt/COvP267kYCJZuMX0MM=;
	b=cUqKAFv6dt4REEoXll57Q70TNnWM/kt3hXIU4rEjIFMlVkdK6pErzqkItrrCUUJtoJS9
	 C/JDcX8UhvGG5v4k2cARHhC7wgm1hmMer3udFjMjy3yMDAL+r7AypO2YhJEttD4FY+Cwt
	 uo8/hg+nkxXfU3s4YeW2q9JASu4VEoc0PFtGt1s2nKvCX6NTUNoqxrbwUz36LXDD5fY8W
	 CHuDPKp86ssYZDpSEclPIZ7qWmTGUc5qJosLMlRIcYTpD3h3V7knj7CmnMr6nUxjOkD/3
	 jGlEhzm1Mx9M5DF9RLz1uv2HOt/M7Mg4Ilr5+QeA9eRr6UD3yL1MUGqaJUkxvkdlAOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZtaTbV68;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA89606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 21:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZtaTbV68
ARC-Seal: i=1; a=rsa-sha256; t=1797627695; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KqtNP6sH+4FfPeRtdBn9q5bRFLmyPL25OiclzI/KWWkf314d+x04/nLz0oEBNGqhCLm+BVdc06a4jpYmKAngN+IC2GIH0OcLjCYgKuFoBheMTQ7RdG3A58SrL2iui3fg+44v4aVZ1Uh2KYalwxJfWAwglk+gdZpSQsJpm8i7oTk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797627695; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=OXwcjyST8aVuLEVPxU9l3aKt/COvP267kYCJZuMX0MM=; 
	b=JUYpAnYIHB30ztZLUptchH5Yu8pJwgGdc2b63TKomTI0X+japeLFx2sTmBTUwTU8+itw6sCB10YYpmQ3x9/hppLpAiGH9uf9GkmarW0x9kPeuji5/zT9xST0dUuEahOtNvwUyWGbiMWLy0vwCIooxtvsgTz0b9KWQiIMPt00ZFU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=vmiklos@collabora.com;
	dmarc=pass header.from=<vmiklos@collabora.com>
DKIM-Signature: a=rsa-sha256; b=ZtaTbV68kZWfeyYXH+t12DOkgc1GNeqxSTMWC0WHiqAE3UJ2iZk8A9C6PdvYSF5tzHjZ8dnSv/ifT8HY2GYl3wqi1yDA57SOJE4gxGvYZKiTgSZf+CVZQwE4GuvKiOzH1CaOHA6tAJYO+w4nTYeax+RFRpK8jz0Q9Pu5nu9SA5k=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=OXwcjyST8aVuLEVPxU9l3aKt/COvP267kYCJZuMX0MM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797627693953131.81618028595824;
	Fri, 18 Dec 2026 13:01:33 -0800 (PST)
Date: Fri, 18 Dec 2026 22:01:29 +0100
From: Miklos Vajna <vmiklos@collabora.com>
To: gitster@pobox.com
Cc: szeder.dev@gmail.com, ps@pks.im, git@vger.kernel.org
Subject: [PATCH v2] log: fix -m --follow=merges losing the history of later
 parents
Message-ID: <ayWfKQ3s99bHtJGo@collabora.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <xmqq7bh7qwap.fsf@gitster.g>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.605.65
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
diamond case with -m. While at it, make set_pathspec_to_single_path()
return early when the pathspec already has the path, to avoid clearing
and re-parsing it without a reason.

Signed-off-by: Miklos Vajna <vmiklos@collabora.com>
---

Hi Junio,

On Fri, Dec 18, 2026 at 09:14:54AM +0900, Junio C Hamano <gitster@pobox.com> wrote:
> A natural and naïve reaction to the above is how we would still follow
> renames, if the effect each parent made to the diff pathspec during the
> loop completely gone by restoring.  I think the mechanism why it works
> correctly is that propagate_follow_pathspec_to_parent() keeps track of
> the set of paths necessary to do so separately from the diff pathspec
> used in the parent loop.  Am I reading this correctly?

Yes, exactly. propagate_follow_pathspec_to_parent() runs its own diff
with a separate diff_options, taking the path from the merge commit, and
remembers the result for each parent.  Then recall_follow_pathspec() at
the start of log_tree_commit() reads the remembered path and sets
opt->diffopt.pathspec.

> When follow_renames is set, diff_setup_done() enforces a single pathspec
> with at most FROMTOP or LITERAL magic, so pathspec_single_path() returns
> the followed path and xstrdup_or_null() safely handles the NULL fallback
> if opt->diffopt.pathspec were ever empty.
> 
> On the first iteration of the loop, opt->diffopt.pathspec already equals
> path, and on merges where no rename is detected, it still equals path
> afterwards.
> 
> Checking whether pathspec_single_path(&opt->diffopt.pathspec) differs
> from path before calling set_pathspec_to_single_path() would avoid
> clearing and re-parsing the pathspec unnecessarily.  I think it is
> already done in log_tree_commit() when recalling from the slab?

Indeed. I've moved this check to set_pathspec_to_single_path() so all
callers benefit.

> As an aside outside the scope of -m, in the earlier merge handling of
> log_tree_diff(), we have do_remerge_diff() call
> 
>     if (opt->remerge_diff) {
>             ...
>             return do_remerge_diff(opt, parents, oid);
>     }
> 
> which passes &opt->diffopt directly to diff_tree_oid() and returns
> before the loop.  If --remerge-diff is combined with --follow=merges and
> try_to_follow_renames() triggers against the remerged tree,
> opt->diffopt.pathspec would still be mutated before log_tree_commit()
> calls propagate_follow_pathspec_to_parent(), no?

Yes, I can reproduce this: with a merge that also renames the file,
--remerge-diff sees a rename from the remerged tree and then the history
of the parent that doesn't have that path is lost. I can look into this
separately, once this topic is in a good shape.

Thanks,

Miklos

 log-tree.c                  | 26 +++++++++++++++++++++-----
 t/t4219-log-follow-merge.sh | 16 ++++++++++++++++
 2 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/log-tree.c b/log-tree.c
index 6fca377ed1..c273588524 100644
--- a/log-tree.c
+++ b/log-tree.c
@@ -1102,6 +1102,11 @@ static const char *pathspec_single_path(const struct pathspec *ps)
 static void set_pathspec_to_single_path(struct pathspec *ps, const char *path)
 {
 	const char *paths[2] = { path, NULL };
+	const char *current = pathspec_single_path(ps);
+
+	/* Avoid clearing and re-parsing the pathspec if it doesn't change */
+	if (current && !strcmp(current, path))
+		return;
 
 	clear_pathspec(ps);
 	parse_pathspec(ps,
@@ -1191,6 +1196,7 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
 	struct object_id *oid;
 	int is_merge;
 	int all_need_diff = opt->diff || opt->diffopt.flags.exit_with_status;
+	char *path = NULL;
 
 	if (!all_need_diff && !opt->merges_need_diff)
 		return 0;
@@ -1242,10 +1248,19 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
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
@@ -1260,6 +1275,10 @@ static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
 		log->parent = parents->item;
 		opt->loginfo = log;
 	}
+	/* Propagate to parents starting from the path of the merge, too */
+	if (path)
+		set_pathspec_to_single_path(&opt->diffopt.pathspec, path);
+	free(path);
 	return showed_log;
 }
 
@@ -1279,11 +1298,8 @@ int log_tree_commit(struct rev_info *opt, struct commit *commit)
 	if (opt->diffopt.flags.follow_renames &&
 	    opt->diffopt.flags.follow_merges) {
 		const char *stored = recall_follow_pathspec(opt, commit);
-		if (stored) {
-			const char *current = pathspec_single_path(&opt->diffopt.pathspec);
-			if (!current || strcmp(current, stored))
-				set_pathspec_to_single_path(&opt->diffopt.pathspec, stored);
-		}
+		if (stored)
+			set_pathspec_to_single_path(&opt->diffopt.pathspec, stored);
 	}
 
 	if (opt->track_linear && !opt->linear && !opt->reverse_output_stage)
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

Range-diff against v1:
1:  254408cf23 ! 1:  ef231b3b55 log: fix -m --follow=merges losing the history of later parents
    @@ Commit message
         --follow=merges: plain --follow doesn't record a path for each parent,
         so restoring the path of the merge would follow it into parents that
         don't have it. Add a test for this, which shows the full history of the
    -    diamond case with -m.
    +    diamond case with -m. While at it, make set_pathspec_to_single_path()
    +    return early when the pathspec already has the path, to avoid clearing
    +    and re-parsing it without a reason.
     
         Signed-off-by: Miklos Vajna <vmiklos@collabora.com>
     
      ## log-tree.c ##
    +@@ log-tree.c: static const char *pathspec_single_path(const struct pathspec *ps)
    + static void set_pathspec_to_single_path(struct pathspec *ps, const char *path)
    + {
    + 	const char *paths[2] = { path, NULL };
    ++	const char *current = pathspec_single_path(ps);
    ++
    ++	/* Avoid clearing and re-parsing the pathspec if it doesn't change */
    ++	if (current && !strcmp(current, path))
    ++		return;
    + 
    + 	clear_pathspec(ps);
    + 	parse_pathspec(ps,
     @@ log-tree.c: static int log_tree_diff(struct rev_info *opt, struct commit *commit, struct log
      	struct object_id *oid;
      	int is_merge;
    @@ log-tree.c: static int log_tree_diff(struct rev_info *opt, struct commit *commit
      	return showed_log;
      }
      
    +@@ log-tree.c: int log_tree_commit(struct rev_info *opt, struct commit *commit)
    + 	if (opt->diffopt.flags.follow_renames &&
    + 	    opt->diffopt.flags.follow_merges) {
    + 		const char *stored = recall_follow_pathspec(opt, commit);
    +-		if (stored) {
    +-			const char *current = pathspec_single_path(&opt->diffopt.pathspec);
    +-			if (!current || strcmp(current, stored))
    +-				set_pathspec_to_single_path(&opt->diffopt.pathspec, stored);
    +-		}
    ++		if (stored)
    ++			set_pathspec_to_single_path(&opt->diffopt.pathspec, stored);
    + 	}
    + 
    + 	if (opt->track_linear && !opt->linear && !opt->reverse_output_stage)
     
      ## t/t4219-log-follow-merge.sh ##
     @@ t/t4219-log-follow-merge.sh: test_expect_success '--follow=merges follows renames through a fork in a single
-- 
2.53.1

