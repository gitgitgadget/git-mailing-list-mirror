Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264872;
	b=CiyC5XK4fp1Vn/tRJOjXsJWMUGC79Oa5zziy7BWowLtxWlsYF5AvjMqc/91wQg+YjzwL
	 uSNIUO254lstEJkkEvacYfGpQ+x8j+P4BQ8EC7JGsV6cIQIyntCHrFoQsX4TywOaLOhwR
	 hGoB0pTSDmoq1wuaUbK5/O8VsrSyxy1AncKcvSe3uiuFpyIKeOVAOwrEM3t6YidhSUR91
	 lHFHRtjtIX2j8G4lG9/i6JSCPoWMFpDENK88JXIVgXheC3IF2exIdedVNOKF/ehWawyWC
	 xPZ3urtEL4N69yVorEc5aDrDHJ1Q+0CScUpyX/XqV8AkfpPh40saOO4VnSKc8vxS3HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=hKwLCUbAtCDQ6wX21maswkLUzfR47j+n8HlSWQrxWNs=;
	b=zntB8Mk1bpGjbRLeA/eVarwpd3gXQpC9YcugtiOj0kojwSWwnHJbp2wME7X5/6z83kIj
	 JwVOcWEgjCJHJLAXkIAMJw3vYGpGa0mD3c9AdRyUeG4WJKjBzQ3RB8w+otMs3noMEEwgL
	 5H/tBtze4qTHG7ioFjaDEQFjo2O72Wl1tg9zY8RwcjRHM6V13Y2AofkDuMbd2sxeoXmZa
	 BOSoSrN25ywRsAQGQm/7BZGEyR6skf/EaFKS810CqmbCIe/VzfOP7ONlddZhGCMftSk08
	 MrnDJbDQ0APSg8BrlLOqkWeJUi3aYCBTCj4dH05DuYjWnchloMhRlO6jlu31OTcZzYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pt9naJWG;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE53F606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE53F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pt9naJWG
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1635788a91.3
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264871; x=1797869671; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hKwLCUbAtCDQ6wX21maswkLUzfR47j+n8HlSWQrxWNs=;
        b=pt9naJWGZHhmRInJUm4fHMRtPX+ymVYlVcCVVm2lo8ixFml4Ab687hWa77UJ5X4LIe
         Gwn41/fEs1e0ZNxoBj9bpZh8KBgat7mle/+IL3JaacchpBsm4hM1S89xGu4rrnK9QhhA
         fQnVhYMvWtv4wgES41rYkBavQ8N2W30vZwwPlu6H+pKSOyRYU+7jeGJqrlXp7yLBaZeh
         Rg8FzYoEvaVwVAqtGibAepNitMvIDEdPSnpE8iteRMETsuXA/S9ozBNsupH4lwOvAtxR
         i5vY6h5fY9akjl0e5r5tfwyTzwiYOATu6K0jsO7ae0bHSZQipL2xCF/ing0dDED4tiXF
         ejsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264871; x=1797869671;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKwLCUbAtCDQ6wX21maswkLUzfR47j+n8HlSWQrxWNs=;
        b=Q3OjoeMSQYyIyM9VzCqh21HD3qwAeJc1ytA9SPpdDGaXcHKHy5vYK8Yu4OYD4mfvMK
         8wsSGq7G6dY5N/PrduNmu9L7sL05I96CEmNuYKm2R/q48EiMyZgUoggeW4/Hhc9cleZP
         K1PRINmNsyjsVA9sSbVkvJYN75f2SWlS+YuPOD7H5gvN8f3MzkqJ9lCIcL2RUaOfE+j9
         WqBWhe0+wyrPYPZymExE0xr6rdHn78z4usYWXD1MoyWaRaY+OoIuOEwD7wJ5vJclfyrE
         BHNpY+j7LNJJ6MVC3UoZstvREclEkTgDca66npj7gasE7D+atHKnBrOOGVRnVqqjIn52
         +vmw==
X-Gm-Message-State: AB4q+uHXNdqGkqXNOHkW3Lhi9d1niPdyqD/Gnfcx4Y8BIrdr67e61xde
	7nQ6diP417AAHWTjZ4E8pmwgWpFOWRi2TgySdyZkPLPmRPbdiRRr5g6ri9JwgQ==
X-Gm-Gg: AZFdTZeiy9nP7bkICtOiAmsAvXS1fMNquOBJRlJwERrmVofE28VkPkXfyvIPn6m+Aio
	p7eugD/S4faelME35o4K3knhmknGe+vZaXdXlJ0GZleAyCMJZUqH+dufY9jLWHlDxdC3TPTSDZK
	AUlJJpfab30qnCNN7tCq1VxriJi1NorZOk9mmUzd7b7NBM1SsWKdAWxzxHjLskoUfWzRxOjqeM/
	H/c9cTcua+WOD2fFc2WR7RZjNMFxZj7OWn2DHKvMVg1y6spb45JE3RXWT9nfZiShHiKh+Ftec0x
	PPBOqaOtUKfx0h2WZa0CosABimSXGokwvxqasEgjDQELjS17pQMubShx9z4WmZ7zsnW/7Uoraby
	fYTgJ2LeVUB3Ia5tjEO1WQiWD/K4GH4JjBPr0Nv2VUfEtOrs10pQl8NRX5ZptxbUO6v5o1f8urF
	myrJRTOvGzBAgAw9CAMw1rnkaFV6ReAKfVM2ChNC65c5OtHo/cNxDbm+6XIfoD2SJky5DchV3LH
	GTPLa0TqHSpZBGUUslfUTYqLiJZn2A6KwCG2mjMlHXxe9/vX8IGgF5E0/Qm/Z18UFnTMduRGUJd
	bk6vosoMS9Y5E56mKrZAAAY/8HmKZOIo5H9M15EMzuBoRY1RgLCyQ+jwJD1CZwp17e97PMUkXld
	0pQU3hFY=
X-Received: by 2002:a17:90b:4f81:b0:3b8:4e7c:ad7c with SMTP id 98e67ed59e1d1-3b8e9fd50c7mr4685627a91.33.1797264870839;
        Mon, 14 Dec 2026 08:14:30 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-91.us-west-2.compute.amazonaws.com. [3.42.157.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm569675a91.11.2026.12.14.08.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:30 -0800 (PST)
Message-Id: <394accc4c1d650241e135102814ea8a446733842.1797264867.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Patrick=20L=C3=BChne?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 16:14:25 +0000
Subject: [PATCH 1/3] commit-graph: die instead of BUG() on a missing parent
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

From: =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>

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
in the next two commits).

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

