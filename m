Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008825;
	b=cH40rFELvvtrEiUE0ifrs/g37tLPrRnBuC396c70y64QcUPd/bq/5YnoD4aHMk0iERse
	 mN0Jldn8KGWbDP91Fm91xGQ/5Vqbq6wLhK3KiTw95c5fSHsWXQ7UVhQX6ahAa6qTCJ5Va
	 WqwbwEPGrLVzUBL0xNZRFmyvxTHc5nkLMbOXa9FRq97tIBOBYGOpoK1ch8B0eoCaOAa/g
	 V/U0caqwl+JudwE9/ghhPNDP+CzzrUXMHROP1g5vnE8mKMf2pyTcOKKnb9knfKbU5D9fp
	 8I+umdUQZXrq0kTaPCFM3iWdJhDUzg9xTxnuDKiqJvrjYtxFD5KyxFO1Zhc9UVWpuQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008825;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=Q4nXzsuhg28CA0qijQj9IfC1V3fhBZQW95eZNZVFZi0=;
	b=Av9wsZNtIQ6QqUOU7zBN+qsejXsNjcO5hQsPRN/T1Fvl70ANhuqTotbPoKvRWOgBos89
	 7jOlt4IK4CtYqNvEo7qPl82J4MBIT6vKDY22lkLuee4/YhjMgjQ34/oSLs0U/IPLabdzM
	 kvsGmXoPCOOvn5eJCfiuDfyOUy37gyNvXqfeVK/pH9BtUVsO5j2vVVhFljsCmC7ZjZoE6
	 8cj0sux78jMrIMSuQaXjpPWmPElOJpTTDQEwXgEtnUK/199sSmDMzDS+5YNHCTYBUpiNF
	 /3nFVIJopeLY5BwzY0qudU7UYfhT1bj3hUaDLpudkoN8Gojk66RFCyop1qnsrZkBSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philflow.io;
	spf=pass smtp.mailfrom=philflow.io;
	dkim=pass header.d=philflow.io header.i=@philflow.io header.a=rsa-sha256 header.s=default2509 header.b=pec7bLjt;
	arc=none smtp.remote-ip=188.40.28.162
Received: from www262.your-server.de (www262.your-server.de [188.40.28.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDA1606A327
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDA1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=philflow.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=philflow.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=philflow.io header.i=@philflow.io header.a=rsa-sha256 header.s=default2509 header.b=pec7bLjt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=philflow.io
	; s=default2509; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Q4nXzsuhg28CA0qijQj9IfC1V3fhBZQW95eZNZVFZi0=; b=pec7bLjtlLFKPf/5Hnbk4vNhfL
	JOurrH4EQ5gfNmAAMS2gLm5lpJQa4zprMh75eUheDqMb2SveV5yh+7Wjny3CzhvDAqgga5lCedlUM
	OOUcvmYtbdPcWZxIbvnyVMbKQocoBmz4dErvr7g7Gwgcmd6+bahFArPIU7rIpgeesVQ7HUeTxIAWl
	7qvD6sB6c/WCYQ0FHqtwfqLW1i9kx1hjEP7unS5SdtgI271uuIGtbVQ/S8Pjdi+8UzD8bqvOrJuU0
	cldr1nNgcgcfYm973uK5zRtUbKW28pYV43Pi2fjgo774l5O87APp01SxpfY91bZytTU84x3QFcO6E
	miyVhUrw==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www262.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <tech@philflow.io>)
	id 1xc459-000HGG-1x;
	Fri, 11 Dec 2026 18:06:55 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <tech@philflow.io>)
	id 1xc459-000NV7-2N;
	Fri, 11 Dec 2026 18:06:55 +0100
From: =?UTF-8?q?Philipp=20L=C3=BCtje?= <tech@philflow.io>
To: git@vger.kernel.org
Cc: Derrick Stolee <stolee@gmail.com>,
	Taylor Blau <me@ttaylorr.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH] commit-graph: do not expire graphs after a failed write
Date: Fri, 11 Dec 2026 18:06:54 +0100
Message-ID: <20261211170654.2433303-1-tech@philflow.io>
X-Mailer: git-send-email 2.56.1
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

Since 8d84097f96 (commit-graph: expire commit-graph files, 2019-06-18),
write_commit_graph() calls mark_commit_graphs() and
expire_commit_graphs() even when write_commit_graph_file() failed.
The expiry deletes old ".graph" files that are not listed in
commit_graph_filenames_after[], but that list is only complete after a
successful write. In split mode the entry for the new top layer is set
only after the base graph has been renamed into place. When that
rename fails ("failed to rename base commit-graph file"), the entry is
still NULL, and the first old ".graph" file that no earlier entry
matches is compared against it:

  #0  strcmp (l=0x0, ...)
  #1  expire_commit_graphs () at commit-graph.c:2493
  #2  write_commit_graph () at commit-graph.c:2666

(line numbers from v2.52.1). Since the process dies, its tempfiles are
never cleaned up. "commit-graph-chain.lock" stays behind and every
later split write dies on it; with fetch.writeCommitGraph that is every
later "git fetch", until someone removes the lock by hand. We ran into
this on a Forgejo server, which always fetches with
fetch.writeCommitGraph=true. There the rename most likely failed with
ENOENT because a concurrent fetch into the same repository had already
moved the single-file graph into the chain.

Even when no entry is NULL, expiring after a failed write is wrong: the
chain file on disk has not been replaced, so it can still name layers
that are not on the "after" list.

Skip marking and expiring when the write failed. That also keeps a
failed write without --split from deleting the chain file, which
expire_commit_graphs() otherwise does in that mode.

Without --split, num_commit_graphs_after is 1 while the filename arrays
are never allocated, and so far only expire_commit_graphs() set the
count back to 0 before the cleanup loop. Check the array before freeing
its entries, so the early exit does not dereference NULL; the new test
in t5318 covers that path.

Signed-off-by: Philipp Lütje <tech@philflow.io>
---
This is based on maint (v2.56.1). It also applies to master, where the
trailing context reads "if (ctx.opts->flags & COMMIT_GRAPH_WRITE_SPLIT)"
instead of "if (ctx.split)"; the resolved version passes t5318 and t5324
on master too.

The t5318 test passes with and without this patch. It fails (SIGSEGV
in the cleanup loop) when only the "goto cleanup" part is applied,
which is why the guard is there.

 commit-graph.c                | 20 +++++++++++++++++---
 t/t5318-commit-graph.sh       | 16 ++++++++++++++++
 t/t5324-split-commit-graph.sh | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 66 insertions(+), 3 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 983c11ce85..b05a552b89 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -2707,6 +2707,14 @@ int write_commit_graph(struct odb_source *source,
 	if (ctx.changed_paths)
 		deinit_bloom_filters();
 
+	/*
+	 * After a failed write the "after" state describes a chain that
+	 * was never completed, and its final slot may still be NULL.
+	 * Expiring against it could delete layers that are still in use.
+	 */
+	if (res)
+		goto cleanup;
+
 	if (ctx.split)
 		mark_commit_graphs(&ctx);
 
@@ -2732,9 +2740,15 @@ int write_commit_graph(struct odb_source *source,
 		free(ctx.commit_graph_filenames_before[i]);
 	free(ctx.commit_graph_filenames_before);
 
-	for (i = 0; i < ctx.num_commit_graphs_after; i++) {
-		free(ctx.commit_graph_filenames_after[i]);
-		free(ctx.commit_graph_hash_after[i]);
+	/*
+	 * Without --split, num_commit_graphs_after is 1 but the arrays are
+	 * never allocated; on success expire_commit_graphs() resets it to 0.
+	 */
+	if (ctx.commit_graph_filenames_after) {
+		for (i = 0; i < ctx.num_commit_graphs_after; i++) {
+			free(ctx.commit_graph_filenames_after[i]);
+			free(ctx.commit_graph_hash_after[i]);
+		}
 	}
 	free(ctx.commit_graph_filenames_after);
 	free(ctx.commit_graph_hash_after);
diff --git a/t/t5318-commit-graph.sh b/t/t5318-commit-graph.sh
index 6cecfbeaa1..c2f1384e2b 100755
--- a/t/t5318-commit-graph.sh
+++ b/t/t5318-commit-graph.sh
@@ -1010,4 +1010,20 @@ test_expect_success 'config commitGraph.changedPaths acts like --changed-paths'
 	)
 '
 
+test_expect_success 'failed write does not crash' '
+	git init failed-write &&
+	test_when_finished "rm -rf failed-write" &&
+	(
+		cd failed-write &&
+		test_commit A &&
+
+		# A file where the info directory belongs makes the write
+		# fail before any graph is written.
+		rm -r .git/objects/info &&
+		>.git/objects/info &&
+		test_must_fail git commit-graph write --reachable 2>err &&
+		test_grep "unable to create leading directories" err
+	)
+'
+
 test_done
diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index bf7ba0e558..9596e592c4 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -765,4 +765,37 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
 	)
 '
 
+test_expect_success 'failed split write does not expire graphs' '
+	git init failed-split-write &&
+	test_when_finished "rm -rf failed-split-write" &&
+	(
+		cd failed-split-write &&
+
+		test_commit A &&
+		test_commit B &&
+		test_commit C &&
+		git commit-graph write --reachable &&
+
+		# Turning the single-file graph into the base of a chain
+		# renames it to "graph-<hash>.graph". A non-empty directory
+		# of that name makes the rename fail after the new layer
+		# has been written.
+		base_hash=$(tail -c $(test_oid rawsz) $infodir/commit-graph |
+			    test-tool hexdump | tr -d " \n") &&
+		mkdir -p $graphdir/graph-$base_hash.graph/blocker &&
+
+		# An old graph file that an expiry pass would look at.
+		stale=$graphdir/graph-$(test_oid zero).graph &&
+		>$stale &&
+		test-tool chmtime =-3600 $stale &&
+
+		test_commit D &&
+		test_must_fail git commit-graph write --reachable --split 2>err &&
+		test_grep "failed to rename base commit-graph file" err &&
+		test_path_is_missing $graphdir/commit-graph-chain.lock &&
+		test_path_is_file $stale &&
+		test_path_is_file $infodir/commit-graph
+	)
+'
+
 test_done

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.56.1


