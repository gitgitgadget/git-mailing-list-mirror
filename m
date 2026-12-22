Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918428;
	b=Nl/3FXDKAsUSBOi+JO0LCJ5ReSXSPh3JSsLf2wpXeLOTx7xlLQa7o8MkoLjeq8g6eAaV
	 HcqKbpWkpdhYlBNppNiYCvayEr30z12j+tIOA1Sz0fExGjiuJPHW5McmhKpBNjxw68Und
	 ybWrdS2zEI3PceZEKi7OrqqjyT0D9L39NOEWc7SszeL1P+/uwj4RklUdNu255kfsIDoNO
	 hJ/OJFZvQTXiZW6Iei1RxCdzKtc5gZvRD4Xu+LCDWbZUlE3zXrobmr/+pJH3VnHtJODFf
	 0SYk0fWdI4nBoUzaL6jC0L6omBcaaNaqVh8K3WMgVnoxa05zDfyXcX3n4zLdUszTsTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HDu5GuU+eCYweVPRNSopVKiEirBZgZcsCDCGAwIw3H0=;
	b=fo2QGuXEBoDeEUbtTPb8ttHuGbHV07u05HcMSK8oR7xK32gK44PdKwHn5F6miuh6G4/t
	 sQb22ZxjA6aTTvQbfmNb72OBepoSxNx6Sr4kwXwl8jNkYMNooenIINbAJ7kDOeFxMMZdG
	 wVIT0ephWNUs10/gAUD0sP1YMF3wFyVNsiFyyNdENs4N1rgXH6CFDMrc+nOH9/xuz4jvq
	 iUH4CIWod1TgXQkmcNjDAHoKLA6U0My7+mB/1pIc8KS31LBtYUkEACvunVnjO/NgyMgbx
	 OBfj237zODoYj7PX3F9lTHEisN3KWxXDhLaNDpYBKOR/h7od/d258ahwfyZWiJJZRXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=QaxYZhIL;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FB4606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=QaxYZhIL
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56077e73778so3942451cf.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1797918427; x=1798523227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HDu5GuU+eCYweVPRNSopVKiEirBZgZcsCDCGAwIw3H0=;
        b=QaxYZhIL1ANGPXcSRceJuKLcNSINOFy4xc+ubW6nh9ZYf0BxEIk9Oj9KWSHKNMWoWj
         3ooBz7Ykl9wwbgEb8yOWKwx5uY4vx16JZDSQY/IhV05Qs0OUfBsrw/81nmXQ0KUNBqK0
         xoovUJPQhDAzEgGhURVILbhssTgLTR1d7E864=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918427; x=1798523227;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDu5GuU+eCYweVPRNSopVKiEirBZgZcsCDCGAwIw3H0=;
        b=x/FcXP7TYhH+opTwZdGAIDHcqiXNGqvpYgsmFlYGgdeweBn/Kt3yjdoFhA4HduUvR0
         aG+tvI3w3Nkur+zcKtsUUcD3+67SeCb4/Ykfp7ZNn9MlGlpHOCIkM2ldZkhm+EhQAkQW
         t4gTRTrSJ3E2Pv+sP1WoJRLtRLzW5lgeWKtmL5nWHWF/CT6VxNq7CQzsM9H2+FhK3wPG
         nMEKVFloXBpgrG/jSq1e52k9LuRlMCQiKEq6mvoG4NiKz1yQZ+Pb13BiqWITnraAKmea
         qJlgzB6svtjIC5jekoZg+s5KYpgcOwOYUmGwvSpYHIpb9e333e2lSDFqyE1+HYG85qs9
         9DFQ==
X-Gm-Message-State: AB4q+uFKLVOTfg3VO6FERvi9J/0+X5RtidXEbvALAR8ajR1/S8ifXz3R
	OZ25p7FzXg7X0joW1kY1j/zVqEzTAjSxh0qN9/EG89qbI/s0t63d1QH68OkWZoddigUgqyAS2o1
	z6XGRPg==
X-Gm-Gg: AZFdTZdr2k0xrDHtTlklGqiqdQd25cf5vdqNVDQXDVYEj0xKjIwa1zCbPRNhbLkhK5J
	IHZjC/vdy/kyGP0Vyf0dl5yLNBm9YJ+8U4RzpH3kgm1yTZhPnd/FG7hsYDgDZrBuVufXSMl9Boi
	pUfMTMulz4a5USEbf1vUj393TeaXrlxRoenQPD+S0UNCySszva2SmurTCQ76gN2KcrLJXWXWN+Z
	HuR+VFSAgEesZqEf1R1FnYIzo0sfdA7xWp/Xx+9GQoCUz+YgrtpMRiCb/JgO3bSkIJtnERzc7xo
	7d7rC8DU7j3Np3hmOLvgPBrztkHoamUcZgDnl7RrwDrgDmxViMZo8Wx6xSbJTo5HXE+gVh2fHDC
	2MwBP3TBo/5nAL+GYTPzClXb9LrwlZbOr6QE3GyYqkMEISuotf74n2W6ui8gfzUOVeJnLzMcU1m
	EiOSuKrRQ8Htvjkf/eiNeuSm2YG4+QZ+tDXcgTOrBZ01YNTVe8fLWSHJfPP1UAy9CMcXsG3SY89
	vGdS8gP+dMjTiDjt0ulYM8mHCYta0RmsZ1ytmQSa52usT1moKRQvR6yzBWaZCL+Mqs8SjMaXNjq
	PsNEWng9dFMXF1iB6/rMKGb5vsWQDK2SzcCOPY/9SDzLcmxUiK03p9ZolXc=
X-Received: by 2002:a05:622b:303:b0:560:2dfc:148a with SMTP id d75a77b69052e-5608f48ee8fmr18236131cf.56.1797918427089;
        Mon, 21 Dec 2026 21:47:07 -0800 (PST)
Received: from localhost ([2603:7083:85f0:25f0::1bb2])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm82574461cf.19.2026.12.21.21.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:47:06 -0800 (PST)
From: Ben Boeckel <ben.boeckel@kitware.com>
To: git@vger.kernel.org
Cc: Ben Boeckel <ben.boeckel@kitware.com>,
	Jeff King <peff@peff.net>
Subject: [PATCH 1/4] describe: traverse commits by ancestry instead of commit date
Date: Tue, 22 Dec 2026 00:46:43 -0500
Message-ID: <bad4589a508bd768384fa575938da35ab0415eb6.1797912638.git.ben.boeckel@kitware.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797912638.git.ben.boeckel@kitware.com>
References: <ZNffWAgldUZdpQcr@farprobe> <cover.1797912638.git.ben.boeckel@kitware.com>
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

An ancestor commit should never be traversed before its descendants.
This could happen if a series of commits are made in rapid succession
and they all share a commit date (to the 1-second resolution supported
in the metadata).

This was discovered in VTK's history where a `git describe` would return
the previous release's tag name rather than the one just made. The
problematic topology looks like:

    H ---- M1 -- M2 -- M3 -- M4 - ROOT
    |       \     \     \    \    /|
    |        \     \     |    \  / |
    |         \    R2 ---|---- R1 |
    |          \   /     |    /  /
     \          \ /       \  /  /
      P1 - P2 - P3 ------- P4 --

Where P1 and P3 are tagged commits. If all commits share a commit date,
`git describe` traverses in the following order:

  - H
  - M1
  - P1 (tagged)
  - M2
  - P3 (tagged)
  - P2
  - M3
  - R2
  - P4
  - M4
  - ROOT
  - R1

Although P1 is traversed before P3, P1's depth is incremented due to the
`flag_within` check despite the ancestry actually being the other way
around. When all is said and done, the description is reported as
`P3-7-g<hash>` despite the P1 tagged commit having it as an ancestor. If
P1 is restricted using `describe --match`, it is reported as
`P1-10-g<hash>` due to the traversal order issue.

With generation ordering, `git describe` correctly reports
`P1-5-g<hash>`.

Cover the same-timestamp merge with and without a current commit-graph.
Of the disjoint-history cases, the equal-date case now passes with two
candidates, while the case with distinct dates retains the older date
order and its known breakage.

Legacy topological levels can order unrelated commits differently from
corrected commit dates. As a result, a v1 commit-graph can change which
tag wins when two tags are equally distant from the same commit.

Ignore v1 graphs before parsing commits for the describe walk. Let the
existing generation backfill compute the same numbers it would without
a commit-graph. The test comparing tag selection with and without a v1
graph has been added.

An unbranched walk never compares two commits, but filling in missing
generations eagerly can read the whole history before finding a nearby
tag. Start with an unordered queue and enable generation ordering when
inserting a second pending commit. At that point the ancestry of the two
pending commits covers everything still to be visited.

With the commit-graph disabled, describing 99bd5a5c9f in Git's own
history took 432.5 ms versus 15.3 ms with Git 2.56.1 (28x slower). That
commit has 78,949 reachable commits. With a current v2 graph, the
difference was within measurement noise.

On the reported VTK commit with v9.3.0.rc0 removed and the commit-graph
disabled, generation backfill makes the lookup 3.6× slower (98.4 ms →
354.5 ms). The shorter tag search offsets some of that cost, visiting
4,410 commits instead of 22,005. With a current v2 graph, no backfill is
needed and the shorter search cuts runtime from 11.2 ms to 3.7 ms.

Reported-in: <ZNffWAgldUZdpQcr@farprobe>
Helped-by: Jeff King <peff@peff.net>
Signed-off-by: Ben Boeckel <ben.boeckel@kitware.com>
---
 builtin/describe.c  | 38 ++++++++++++++++++++---
 t/t6120-describe.sh | 76 ++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 108 insertions(+), 6 deletions(-)

diff --git a/builtin/describe.c b/builtin/describe.c
index c0abc931a5..6789f06ecd 100644
--- a/builtin/describe.c
+++ b/builtin/describe.c
@@ -3,6 +3,7 @@
 
 #include "builtin.h"
 #include "config.h"
+#include "commit-graph.h"
 #include "environment.h"
 #include "gettext.h"
 #include "hex.h"
@@ -251,6 +252,23 @@ static int compare_pt(const void *a_, const void *b_)
 	return 0;
 }
 
+static void describe_queue_put(struct prio_queue *queue, struct commit *commit)
+{
+	/*
+	 * Once there is more than one pending commit, order by generation
+	 * so children pass on their tag flags before we count their parents.
+	 * Until then, avoid reading the rest of history to fill in generations.
+	 */
+	if (!queue->compare && prio_queue_size(queue) == 1) {
+		struct commit *tips[] = { prio_queue_peek(queue), commit };
+
+		ensure_generations_valid(the_repository, tips, ARRAY_SIZE(tips));
+		queue->compare = compare_commits_by_gen_then_commit_date;
+	}
+
+	prio_queue_put(queue, commit);
+}
+
 static unsigned long finish_depth_computation(struct prio_queue *queue,
 					      struct possible_tag *best)
 {
@@ -279,7 +297,7 @@ static unsigned long finish_depth_computation(struct prio_queue *queue,
 			repo_parse_commit(the_repository, p);
 			seen = p->object.flags & SEEN;
 			if (!seen)
-				prio_queue_put(queue, p);
+				describe_queue_put(queue, p);
 			flag_before = p->object.flags & best->flag_within;
 			p->object.flags |= c->object.flags;
 			flag_after = p->object.flags & best->flag_within;
@@ -328,7 +346,7 @@ static void append_suffix(int depth, const struct object_id *oid, struct strbuf
 static void describe_commit(struct commit *cmit, struct strbuf *dst)
 {
 	struct commit *c, *gave_up_on = NULL;
-	struct prio_queue queue = { compare_commits_by_commit_date };
+	struct prio_queue queue = { 0 };
 	struct commit_name *n;
 	struct possible_tag all_matches[MAX_TAGS];
 	unsigned int match_cnt = 0, annotated_cnt = 0, cur_match;
@@ -370,7 +388,7 @@ static void describe_commit(struct commit *cmit, struct strbuf *dst)
 	}
 
 	cmit->object.flags = SEEN;
-	prio_queue_put(&queue, cmit);
+	describe_queue_put(&queue, cmit);
 	while ((c = prio_queue_get(&queue))) {
 		struct commit_list *parents = c->parents;
 		struct commit_name **slot;
@@ -428,7 +446,7 @@ static void describe_commit(struct commit *cmit, struct strbuf *dst)
 			struct commit *p = parents->item;
 			repo_parse_commit(the_repository, p);
 			if (!(p->object.flags & SEEN))
-				prio_queue_put(&queue, p);
+				describe_queue_put(&queue, p);
 			p->object.flags |= c->object.flags;
 			parents = parents->next;
 
@@ -459,7 +477,7 @@ static void describe_commit(struct commit *cmit, struct strbuf *dst)
 	QSORT(all_matches, match_cnt, compare_pt);
 
 	if (gave_up_on) {
-		prio_queue_put(&queue, gave_up_on);
+		describe_queue_put(&queue, gave_up_on);
 		seen_commits--;
 	}
 	seen_commits += finish_depth_computation(&queue, &all_matches[0]);
@@ -714,6 +732,16 @@ int cmd_describe(int argc,
 		return ret;
 	}
 
+	/*
+	 * Legacy topological levels can rank unrelated commits differently
+	 * from corrected commit dates. Ignore a v1 graph before parsing any
+	 * commits so both cases use the same generation numbers.
+	 */
+	if (!first_parent && max_candidates &&
+	    generation_numbers_enabled(the_repository) &&
+	    !corrected_commit_dates_enabled(the_repository))
+		disable_commit_graph(the_repository);
+
 	if (!all)
 		for_each_ref_opts.prefix = "refs/tags/";
 
diff --git a/t/t6120-describe.sh b/t/t6120-describe.sh
index 7a7c46658a..5b8e9d7dfb 100755
--- a/t/t6120-describe.sh
+++ b/t/t6120-describe.sh
@@ -719,7 +719,7 @@ test_expect_success 'setup: describe commits with disjoint bases' '
 '
 
 check_describe -C disjoint1 "A-3-gHASH" HEAD
-check_describe -C disjoint1 --expect-failure "A-3-gHASH" --candidates=2 HEAD
+check_describe -C disjoint1 "A-3-gHASH" --candidates=2 HEAD
 
 #       H   B
 #   o---o---o------------.
@@ -749,6 +749,80 @@ test_expect_success 'setup: describe commits with disjoint bases 2' '
 check_describe -C disjoint2 "B-3-gHASH" HEAD
 check_describe -C disjoint2 --expect-failure "B-3-gHASH" --candidates=2 HEAD
 
+test_expect_success 'set up merged history with identical commit dates' '
+	git init same-second &&
+	(
+		cd same-second &&
+		GIT_TEST_COMMIT_GRAPH=0 &&
+		export GIT_TEST_COMMIT_GRAPH &&
+		test_tick &&
+		test_commit --notick --annotate root &&
+		test_commit --notick --annotate tag-prev-release &&
+		git commit-graph write --reachable &&
+		git branch side &&
+		test_commit --notick --no-tag left &&
+		git switch side &&
+		test_commit --notick --no-tag prep &&
+		test_commit --notick --annotate tag-release &&
+		test_commit --notick --no-tag right &&
+		git switch main &&
+		git merge --no-ff -m merge side
+	)
+'
+
+test_expect_success 'describe counts commits correctly when commit dates tie' '
+	(
+		cd same-second &&
+		GIT_TEST_COMMIT_GRAPH=0 &&
+		export GIT_TEST_COMMIT_GRAPH &&
+		oid=$(git rev-parse --short HEAD) &&
+		echo "tag-release-3-g$oid" >expect &&
+		check_with_graph () {
+			git -c core.commitGraph="$1" describe >actual &&
+			test_cmp expect actual &&
+			git -c core.commitGraph="$1" describe --match tag-release >actual &&
+			test_cmp expect actual
+		} &&
+		check_with_graph false &&
+		check_with_graph true &&
+		git commit-graph write --reachable &&
+		check_with_graph true
+	)
+'
+
+# Both tags are four commits from HEAD. The older tag has a higher v1
+# generation because its side of the final merge is linear.
+test_expect_success 'set up equally distant tags and a v1 commit-graph' '
+	git init legacy-graph &&
+	(
+		cd legacy-graph &&
+		GIT_TEST_COMMIT_GRAPH=0 &&
+		export GIT_TEST_COMMIT_GRAPH &&
+		test_commit --no-tag root &&
+		git branch side &&
+		git branch recent &&
+		test_commit --no-tag older-1 &&
+		test_commit --no-tag older-2 &&
+		test_commit --annotate older &&
+		git switch side &&
+		test_commit --no-tag side &&
+		git switch recent &&
+		test_commit --no-tag newer-1 &&
+		test_tick &&
+		git merge --no-ff -m newer side &&
+		git tag -a -m newer newer &&
+		test_tick &&
+		git merge --no-ff -m tip main &&
+		git -c commitGraph.generationVersion=1 commit-graph write --reachable &&
+		git -c core.commitGraph=false describe >without-graph &&
+		git -c core.commitGraph=true describe >with-v1-graph
+	)
+'
+
+test_expect_success 'describe picks the same tag with a v1 commit-graph' '
+	test_cmp legacy-graph/without-graph legacy-graph/with-v1-graph
+'
+
 test_expect_success 'setup misleading taggerdates' '
 	GIT_COMMITTER_DATE="2006-12-12 12:31" git tag -a -m "another tag" newer-tag-older-commit unique-file~1
 '
-- 
2.56.1

