Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623301;
	b=xd8lE4mWTtwh9YHTA+D+ba92RFwxN0yTXDEgRPyvc4qIeJrw/85mEoDScphx39zyzS4Q
	 t8Ahylyowa9AQeRTGCJne7jv5tZRqJ3MqCFBzhVXuBNYsjK3pIegQXVb5e7yKQDVyZEKX
	 Njo+Q0Z026XEZKxNwPwlzyTk7CuNGkcqCdlDR1CMk9nXIaVUgIRMsIuJzhhLPuyfSy21a
	 TibsDQAH63oqmEqKWoGBRFlf4BAgSPYvFeIrXzCjzrNlwXtkJrZD3WENSV2Svm2Jwu8b6
	 b0uCI72z46ZeUCQfAUUgMnQbFIReW1ZCuQhgxPMv0RrRn9mZt4NFYvvSA976mtP8/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=+pWtd8YHCDVvXyzcryI/e0uAnUVnRwARW2uPNHa2oGQ=;
	b=1WpnMeZhdZGHWYSdd+XLWuZ/kY7+WJyTzcL76OSOVPS+XqSSBjBO4Rzmttcx2TkIPWux
	 v2DoKteqdf6X+kDf2LSMd9GCS12jJt/R94TNuHo8dg3IaIzB84B3vL6+BoHiY6/tKtMwr
	 xm7631slh9n87PVo/xKx+SGLiaHj9CQIw6XmwXlXg8S0K63CvaPT+tLFia0cI7D7BY8Pu
	 vP8qqbxtWA3AForeDkQ/aDusA8Vmm1r71hBAausiVJI+1C561CTTTQjg9WXMtpSbnzQc9
	 /1ZDGpxVzpMSEOEXJ3qGYfuoeVXNp5SAHWCYm8OlnoDfYfcXBSb8+NhhcwV5Dev52AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qj/O8N+l";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77D3606A333
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 19:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77D3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qj/O8N+l
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1700832a12.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 11:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623300; x=1798228100; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+pWtd8YHCDVvXyzcryI/e0uAnUVnRwARW2uPNHa2oGQ=;
        b=qj/O8N+lby753E67amtbGSZUh9D2vnbqDvWO8XXTSGLK9CnuHenhSYSy3mDwozymwg
         6JBnxAWNuJMxgXHXnLilOHJOFiV2LJmJYa+rZXA+/6VEJBXgGrLEeP0r8JI6sLBZsZBM
         LbmgHuN2HwJJD9qYou5UJYUJH6pwIXd2kNikohSGb6lDJzAXRWOqV04zTKv9uJyqjpmU
         UhHYFJWTzR6E+SkdHCjpYpoHTYPl5ntjj7oGYQK1TQcgEdozoStUpBtco08FDbmDwUgN
         lyfaNfp5Ua2UYS3tN2+tFnjt2lBFbHpqd8sOcAbtqolPygy8qK9OnYu5HjIPO3Sq5hx9
         hXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623300; x=1798228100;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pWtd8YHCDVvXyzcryI/e0uAnUVnRwARW2uPNHa2oGQ=;
        b=V6c9lvDji4jc7AE1b2HsrbinTaUSs3Z8GxAMFV7RMO5EWNpvIkEUj5mQrFdvKVKEkg
         0s4UthtaIC6/0xDVUjEhWBo0gqQF96aXQBOojFPmVZI3rvX5aSK4A4VHNGhV8Pg+1er2
         j0UDNTQvo2ookmBPcil2TKbM4nTmVLTw0joLHvVtaV06hj1iAN4v9QK8t3C35nhx9eaW
         GoqFTyoVWcILBsRV5tPfwSQdlD2wbl/gEycAzaEFGjlYJjoL0evInUaw//4J+CzaHUM2
         9jlq6YUpl8uAMtjABkDUGqzUyr0w9v3hUuNNxdY5OkHpVTj7BSIlslDD80vHZA3GD3Qd
         9j2w==
X-Gm-Message-State: AB4q+uHfToGjCp2nqpPVExvPFoD77cpNHoGaPxhVrY2ddxxBytvuTLfk
	9qmkoOir2QD6ziQLKjCxN0AJPxpsDUVwE2bFFvOkMTt2LMOsWFzI9THoFV1jrA==
X-Gm-Gg: AZFdTZe5OsRfHW25oXtisz/krTs8GKtbdL6NvyIF/086E48dA9WbNO28DbX2In/fQud
	P2fr4Bct+cohsGj1E5bcevt/9yHWGmCdOzObSiotOS+w05bjy5+keoz/YWVjkP0TRvAIwc/wk0J
	clI0bfI3KN9WYfZHhqTiDeR1vDByzJRJwxo8GcXFp6J/TnmeIqcnspphL1ORiv3NwOXk8akYF+c
	D4NECiZT0XZ//DBjKaSltIaOkj1/XHzyxDxT992Y/QPwxEaGPALk1NDjjewWHtMMmZqF5QhTEiK
	ApSvvYW3uWUNtM8Qz6AstQd0O5LgOmNsQArUeIh/RTa7w4IbFcyLqKkY5Q69EoOrv4EKt5BZy3h
	xFaKtCvHO1VgBRRHK0TIBZyc+uqJUWrISeb4HOVnWzUunuZ0+LnjVFBxm0rlrSpWMOQZiqe5lnT
	Pf7st/QNERbOBAkRPpt9ueN7/nTlq169YbP7NjJVUfkjO07idgVjLcU8NVbDQYj6WUCghGDVOFO
	VZRf1jMPm6tRkUblKoOZHaI6dyZfnzZV7sgQNsp//yb4xYf2XZTrF//vziKVImGHeTD8f9iFOYp
	cC54b62nSdDE55cBX2+wpgIJaiiiTkbrnyCOPpXYjp646z/AP9mK2qpvzo9GqBIk7Md/bgZJr2e
	ViU2WsPNQZMmFroxA3BHgFJG4Q0gBvTianRihS0UEclscJE8g
X-Received: by 2002:a05:6a20:c902:b0:3fa:313e:aeff with SMTP id adf61e73a8af0-429ea78b1eemr6768355637.61.1797623299934;
        Fri, 18 Dec 2026 11:48:19 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-45.us-west-2.compute.amazonaws.com. [3.42.157.45])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7899dsm9311438a12.17.2026.12.18.11.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:48:19 -0800 (PST)
Message-Id: <54848ca4cef2e6f38182b51111e5ca4ca076ba77.1797623296.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Patrick=20L=C3=BChne?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 19:48:16 +0000
Subject: [PATCH v2 2/2] =?UTF-8?q?commit-graph:=20don=E2=80=99t=20write=20?=
 =?UTF-8?q?stale=20parent=20positions=20when=20merging=20layers?=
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
    Patrick =?UTF-8?Q?L=C3=BChne?= <patrick@luehne.de>,
    =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>

From: Patrick Lühne <patrick@luehne.de>

When ‘git commit-graph write --split’ merges a layer that lists a commit
whose object cannot be found and retains the base layers below it, the
write might succeed but silently record a child with an incorrect parent
in the new layer. ‘git commit-graph verify’ would then report

  commit-graph parent for <child> is <other commit> != <parent>

Later writes reuse the incorrect parent edge, meaning that the mistake
is carried forward and the new commit graph is broken as well.

Such a situation was discussed on the mailing list in 2020 [1], but the
assumption was that the write would fail either way. However, if the
merge keeps existing base layers, Git resolves the cached commit graph
position of a commit in the existing chain against the new chain, where
it generally points to a completely different commit. In this case, the
merge does not fail but silently continues and writes a wrong parent
edge.

We observed this issue at GitHub several times, presumably triggered by
the race condition described in the previous commit. The wrong parent
edges sometimes formed cycles, which later crashed the multi-pack-index
bitmap writer. Wrong parent edges that don’t form a cycle can silently
give wrong answers to queries such as ‘git branch --contains’.

When ‘git commit-graph write --split’ merges layers,
merge_commit_graph() only keeps the commits it can look up. If a parent
commit temporarily cannot be looked up, this can cause it to be dropped
while its children are kept. If this happens, the dropped parent’s
position is cached by insert_parent_or_die() when handling the children,
but this position is relative to the existing chain.

Later on, write_graph_chunk_data() and write_graph_chunk_extra_edges()
write the children but fail to find their parent among the commits being
written. They then read the parent’s cached position using
find_commit_pos_in_graph(). However, this relative position only still
refers to the intended commit if the layers of the existing chain up to
the parent are not being rewritten. Otherwise, the position now points
at whatever commit the new layer stores there, and the children are
written with that wrong parent. If the position is past the end of the
new chain, readers reject it as invalid instead.

Do not return cached positions from find_commit_pos_in_graph() if they
fall outside the layers being retained, and search for the commit by its
object ID instead. This search fails for the dropped parent, making the
write fail cleanly with an error without touching the existing chain.

The other callers of find_commit_pos_in_graph() are unaffected, as valid
cached positions always fall within the given graph.

With bb5da75d61 (commit: use commit graph in
`lookup_commit_reference_gently()`, 2026-02-16), merge_commit_graph()
may keep such a commit in some cases, but the write would later fail
with a different error (“unable to parse commit”). Even then, this
doesn’t solve the issue because the commit can still be dropped, causing
its children to be written with a wrong parent. Specifically, this
happens if none of the commit’s children has been read from the commit
graph when merge_commit_graph() reaches it, for example because the
children are neither ref tips nor parents of new commits.

The root cause is that the commit graph data slab is global, so cached
positions aren’t tied to the chain they were read from. As fixing that
requires a larger refactoring, leave a NEEDSWORK comment about it above
find_commit_pos_in_graph().

Add three variants of a test for this scenario. The test creates a
commit graph layer with commits meeting the necessary preconditions (see
prepare_layer_with_missing_parent()) on top of a base layer, removes the
object of one of the commits in that layer, and then merges the layer,
keeping the base layer. It then checks that the write fails, that the
existing chain is left untouched, and that the child still has its
correct parents. The three variants of the test cover the removed commit
being the child’s first, second, or third parent, as the parent edge is
written by a different code path in each case.

[1] https://lore.kernel.org/git/20200327084248.GA607390@coredump.intra.peff.net/

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Patrick Lühne <patrick@luehne.de>
---
 commit-graph.c                |  9 +++++-
 t/t5324-split-commit-graph.sh | 60 ++++++++++++++++++++++++++++++++++-
 2 files changed, 67 insertions(+), 2 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 8089229ac0..995cd6eeb5 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -994,10 +994,17 @@ static int search_commit_pos_in_graph(const struct object_id *id, struct commit_
 	return 0;
 }
 
+/*
+ * NEEDSWORK: The commit graph data slab is global, so a cached position
+ * is not tied to the commit graph it was read from. Making the slab part
+ * of struct commit_graph would prevent positions from being resolved
+ * against the wrong chain and make the range check below unnecessary.
+ */
 static int find_commit_pos_in_graph(struct commit *item, struct commit_graph *g, uint32_t *pos)
 {
 	uint32_t graph_pos = commit_graph_position(item);
-	if (graph_pos != COMMIT_NOT_FROM_GRAPH) {
+	if (graph_pos != COMMIT_NOT_FROM_GRAPH &&
+	    graph_pos < g->num_commits + g->num_commits_in_base) {
 		*pos = graph_pos;
 		return 1;
 	} else {
diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index ac0b0de667..198f6d9c87 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -771,12 +771,20 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
 # well and not dropped. To ensure that, separate Y from the new commits
 # by a child Z, avoid tags, and generate X and Y until the object ID of
 # X sorts before that of Y.
+#
+# Any commits passed as arguments are added as parents of Y before X,
+# making Y a merge commit.
 prepare_layer_with_missing_parent () {
+	local other_parents= &&
+	for parent in "$@"
+	do
+		other_parents="$other_parents -p $parent"
+	done &&
 	i=0 &&
 	while true
 	do
 		X=$(git commit-tree -p HEAD -m X$i HEAD^{tree}) &&
-		Y=$(git commit-tree -p $X -m Y$i HEAD^{tree}) || return 1
+		Y=$(git commit-tree $other_parents -p $X -m Y$i HEAD^{tree}) || return 1
 		printf "%s\n" $X $Y | sort -c 2>/dev/null && break
 		i=$((i + 1))
 	done &&
@@ -807,4 +815,54 @@ test_expect_success 'merging all layers fails gracefully if a commit is missing'
 	)
 '
 
+test_merge_with_missing_parent () {
+	local which_parent="$1" other_parents="$2" &&
+	test_expect_success "merging a layer does not write a wrong $which_parent if a commit is missing" '
+		test_when_finished rm -rf merge-missing-parent &&
+		git init merge-missing-parent &&
+		(
+			cd merge-missing-parent &&
+
+			# Create a base layer too large to be merged below.
+			test_commit_bulk 20 &&
+			git commit-graph write --reachable --split &&
+
+			# Write the second layer and keep a copy of the original
+			# chain and the parents of commit Y to check that the
+			# failing write leaves them untouched.
+			git rev-parse $other_parents >expect &&
+			prepare_layer_with_missing_parent $other_parents &&
+			echo $X >>expect &&
+			test_line_count = 2 $graphdir/commit-graph-chain &&
+			cp $graphdir/commit-graph-chain chain.before &&
+
+			# Delete the object of commit X, even though the commit
+			# graph still points to it.
+			rm $objdir/$(test_oid_to_path $X) &&
+
+			# Add two commits, just enough for the second layer to
+			# be merged into a new one, not touching the base layer.
+			test_commit_bulk 2 &&
+
+			# Commit X cannot be written as its object is missing,
+			# so the write must fail instead of silently recording a
+			# wrong parent for commit Y.
+			test_must_fail git commit-graph write --reachable --split 2>err &&
+			test_grep "missing parent $X for commit $Y" err &&
+			test_path_is_missing $graphdir/commit-graph-chain.lock &&
+			test_cmp chain.before $graphdir/commit-graph-chain &&
+
+			# The commit graph must still declare the original
+			# parents of commit Y, including commit X.
+			git log -1 --format=%P $Y >parents &&
+			tr " " "\\n" <parents >actual &&
+			test_cmp expect actual
+		)
+	'
+}
+
+test_merge_with_missing_parent "first parent" ""
+test_merge_with_missing_parent "second parent" "HEAD~1"
+test_merge_with_missing_parent "third parent" "HEAD~1 HEAD~2"
+
 test_done
-- 
gitgitgadget
