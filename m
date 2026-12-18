Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623299;
	b=jbuWafka6ThdUMYcyVi2mjGbnQ0xwakyL9FXU9K6YMqww/rm41br0A5yFBeAfo+v0JM8
	 71kkA6uQ9xeO8GTJJDe31gxhof6yqanIDgQb05exD1pOwa1f0V+rxkGJg840u8N2JU4+o
	 kP2tFW4g3PMF5fnzrsNDjefVXJJxkUes+ar1/pE7HCEhkTkq860bBhD07dvz+ZZbyMLG+
	 +nRCJqv5C7EwtsNtSU0mJoZQ9vTB70E7tGrV4su+KJGKG7ZKZUhpAmTG0vt8zMSn98XJe
	 gvipOhGCB/VBAzqSE3eIw940UAJagNTuI+s3e/52aqjoQB43TObjTBsJCeCgmodq5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=8RukrQPnmm/56qBZMcuzWIUW9Uv/Zt2SZRYuRfzXTEg=;
	b=zfSUjKYF3KTeErMBF+FdkJoCK7C//pfF57pjle0XmJOaScIqFxro89iWsWv1sxdLDTWh
	 RUePoETp+yuWuhp5U5J7Kaf/lZ6XrM1BtlYDz5lg32ojQlO3oZXdg9NZDv1cZn6JfbAa7
	 re0rIhFRbzED/Ba35jUPpZOKL9aK87FSs+g6XVVhxEsXQrVWJI2EZ53sVI8DPmWUV8hum
	 QyN+Q/8qiaA1HTGFocwySgUbIsCSKbocI2cCrwMUcCklSpWlf9NN3fBfbQlO7r2mXPt4Z
	 VJTDGNC5js/aK8IyMhdlGVZIDQrOM0U9m5o5bXynlRc1Nq7geYZX8SnwnvHqw9vj7sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NveXneSh;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9D5606A332
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 19:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9D5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NveXneSh
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1445975a91.0
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 11:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623299; x=1798228099; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8RukrQPnmm/56qBZMcuzWIUW9Uv/Zt2SZRYuRfzXTEg=;
        b=NveXneSh4hcMisqNMyzniXg9H02qCcWc6tN5w4JU4OC9zvDj5rEgZxhIpsIQomdxPC
         A9bATEmjxeWXqB9zKD0t+2AYfx7SN5/isBD6WwEUFu2T02A3AB+2YCqwMSHkQgO4hLMz
         fg19Brf+KAwAPb2i5JrHUDKpjlRGicZWOIwMPdnOt7Q9+OKK0zqns00rLxxk4mhIj0oT
         b1lWuRMtOgNXq1/iLzoI2gkJ95Mc12N5LJQSppkrvTwUZRiuStvw39WDOxff/oyYKYGY
         Qni9AbT8/nUtRr9CfgDs6e2Jr58Qd9MwG2xOvZVt4UJLTlduvdYwggxunC04c4j/tJUJ
         z86g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623299; x=1798228099;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8RukrQPnmm/56qBZMcuzWIUW9Uv/Zt2SZRYuRfzXTEg=;
        b=0+qXlF+T6GelEXHuyiI0x8WvVO9crQzs0nW3IoTc4cWDBK28jUs1JsM/HSMj8VrYEd
         sI2VL2rncJiYXEXbv8l+wlwKm7UFTHSTSFLkW2iIszHTDGFWab6Gz1mUF3pb8giT4OZ7
         KCRahtIXIpWb/lqYoHrBIL+AWPypJuYFgLBqiNhx/1otF4UHOf3MY+BvRJan5Ifv+xwm
         HcTsDPggi/SJnyd8tyPoxsdD7h1sDfhDSjxwrp2ujVDuFxQmKcVHHyVagImXemolTBNN
         tbvjWXRWnu4zbHl/PX/rRaKazbz2idMqOCoZg96VHINO/C7sJ+JifR6kme7TopQGnOsU
         +TEQ==
X-Gm-Message-State: AB4q+uE4vLT6ZL/ZIMfLXpeA8GLQRL2MIs/S89FrZj5u6npQs2/yRfGE
	bATQ+MXMVq1k1VTOnNnxFLo950JYs8qomsurr5UxW8s6dA95OULdXKueakTyvQ==
X-Gm-Gg: AZFdTZd+sNZTwSGBT93DuYfD91p+yP94rNTHfDi0eXXCh/1Q1+mi5pmyZq1ulyb6ghI
	flFkerrhLQ+GnH7PEbLAyaqkJtTrVdvJwewsXSf2/0EORW6n+CPVcd8Peuetoi2+3orAtx28A9v
	eDqkZNDhIusKkBKgCOpRWeDqvX5TZi1pHJo6/DBUUJk+kAI44WzcwRjvp2pzx3+0I/oKNrmfA1W
	dV8Ko2eudXGE5zefsyeYrI8tLaxNkFJ2qP3JeoydXJa2w9fe0WW0GnQFnaBtG1DVTzlzc81D/Ob
	1S72RMz7PkcDaZNtSlIpve3ZvHXX7Yod01DeszWDmfB/MkFg6SXZWP0KcQU6Lf70ZlBJtkSo6YI
	IRjJpgv4Oyu6UW16EvVkIKufuTE5JAzSH9rYSVrPwpb8Ax0LUkh460xJgHP1DH3ktha0E6cItAl
	WKHICA3x94pbf7JKsgEAKGX6wfPUneE4NJI0LqwF0a/TpchI8xRQYm51TrnrkNLZjCMrNczeyGe
	7txxsGZGqXiH0YAGIkm2TEK4hoAUq0bq196qeAmggz4cbddtZhrkNnzpHlZCQmxL4+7xqJt94M1
	ByY0ZkWTlVrS50FOCylltgz3z8aVgQs97FkuB/FjrSMOjlriHwgZuaIbnBJmlUDi4fAI0D3tMaa
	2KkKMUeR7pRrIE7f7XhO/UJc86lQ=
X-Received: by 2002:a17:90a:6c90:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3b99252d172mr1942662a91.1.1797623298861;
        Fri, 18 Dec 2026 11:48:18 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-45.us-west-2.compute.amazonaws.com. [3.42.157.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm3202365a91.1.2026.12.18.11.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:48:18 -0800 (PST)
Message-Id: <95bb56b425eed4ba249e79d584da066ce4cc4a1f.1797623296.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Patrick=20L=C3=BChne?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 19:48:15 +0000
Subject: [PATCH v2 1/2] commit-graph: die instead of BUG() on a missing parent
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

When writing a commit graph, the parents of all commits that are being
written are looked up in write_graph_chunk_data() and
write_graph_chunk_extra_edges(). If a parent is neither among the
commits being written nor in the remaining layers of the existing chain
below what’s being rewritten, a BUG() is triggered. This goes back to
cce99cd8c6 (commit-graph: writing missing parents is a BUG, 2018-12-19),
which expected that this could only happen because of a bug in Git.

However, we’re actually observing such missing parents at GitHub. The
evidence I collected points to a race condition when a repository is
copied to another server. If a commit graph write is triggered on the
target server after the commit graphs have arrived but while pack
indexes are still being transferred, some commits in these commit graph
layers cannot be looked up yet. This may cause merge_commit_graph() to
drop a commit. Depending on the layers involved, the write then either
cannot find the parent of its children and runs into this BUG()
(addressed in this commit) or records an incorrect parent edge, which
results in crashes and wrong results in later Git operations (addressed
in the next commit).

We also observe this BUG() when a commit is briefly unreadable while
close_reachable() collects the commits to be written (for example
because a pack moves to another object directory before that directory
is added to objects/info/alternates). Its parents are then skipped, and
if the commit becomes readable again before it is written, its parents
are missing at that stage.

While this is a problem with the repository state at the time that the
commit graph is written and not a bug in Git per se, BUG() makes it look
like one. It dumps core and leaves the lock file
(commit-graph-chain.lock) and the temporary graph file behind, so
following attempts fail because of the lock until someone removes it.

Replace BUG() with die() to fail cleanly and remove the lock, and add a
test that merges all layers while a commit in them is missing.

This is in line with a prior discussion on the mailing list in 2020,
which reproduced this condition by simulating a missing commit [1] and
suggested calling die() instead of BUG() [2].

[1] https://lore.kernel.org/git/20200322060434.GC578498@coredump.intra.peff.net/
[2] https://lore.kernel.org/git/20200327084248.GA607390@coredump.intra.peff.net/

Signed-off-by: Patrick Lühne <patrick@luehne.de>
---
 commit-graph.c                |  6 ++---
 t/t5324-split-commit-graph.sh | 42 +++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 983c11ce85..8089229ac0 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -1255,7 +1255,7 @@ static int write_graph_chunk_data(struct hashfile *f,
 			}
 
 			if (edge_value < 0)
-				BUG("missing parent %s for commit %s",
+				die(_("missing parent %s for commit %s"),
 				    oid_to_hex(&parent->item->object.oid),
 				    oid_to_hex(&(*list)->object.oid));
 		}
@@ -1286,7 +1286,7 @@ static int write_graph_chunk_data(struct hashfile *f,
 			}
 
 			if (edge_value < 0)
-				BUG("missing parent %s for commit %s",
+				die(_("missing parent %s for commit %s"),
 				    oid_to_hex(&parent->item->object.oid),
 				    oid_to_hex(&(*list)->object.oid));
 		}
@@ -1430,7 +1430,7 @@ static int write_graph_chunk_extra_edges(struct hashfile *f,
 			}
 
 			if (edge_value < 0)
-				BUG("missing parent %s for commit %s",
+				die(_("missing parent %s for commit %s"),
 				    oid_to_hex(&parent->item->object.oid),
 				    oid_to_hex(&(*list)->object.oid));
 			else if (!parent->next)
diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index bf7ba0e558..ac0b0de667 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -765,4 +765,46 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
 	)
 '
 
+# Create commit X and its child Y and write them as a new commit-graph
+# layer to trigger the problematic layer merges below. The merge must
+# reach X before Y because reading Y first would cause X to be loaded as
+# well and not dropped. To ensure that, separate Y from the new commits
+# by a child Z, avoid tags, and generate X and Y until the object ID of
+# X sorts before that of Y.
+prepare_layer_with_missing_parent () {
+	i=0 &&
+	while true
+	do
+		X=$(git commit-tree -p HEAD -m X$i HEAD^{tree}) &&
+		Y=$(git commit-tree -p $X -m Y$i HEAD^{tree}) || return 1
+		printf "%s\n" $X $Y | sort -c 2>/dev/null && break
+		i=$((i + 1))
+	done &&
+	git update-ref HEAD $Y &&
+	test_commit --no-tag Z &&
+	git commit-graph write --reachable --split=no-merge
+}
+
+test_expect_success 'merging all layers fails gracefully if a commit is missing' '
+	git init merge-all-missing-parent &&
+	(
+		cd merge-all-missing-parent &&
+
+		test_commit --no-tag A &&
+		git commit-graph write --reachable --split &&
+		prepare_layer_with_missing_parent &&
+
+		# Delete the object of commit X, even though the commit graph
+		# still points to it.
+		rm $objdir/$(test_oid_to_path $X) &&
+
+		# Add two commits so the second layer gets merged with the base
+		# layer, leaving no layer that contains commit X.
+		test_commit_bulk 2 &&
+		test_must_fail git commit-graph write --reachable --split 2>err &&
+		test_grep "missing parent $X for commit $Y" err &&
+		test_path_is_missing $graphdir/commit-graph-chain.lock
+	)
+'
+
 test_done
-- 
gitgitgadget

