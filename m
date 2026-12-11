Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009248;
	b=0aYze+oHp05of6/L2YtTEHK6cVSxtV8cSYhqOJkl8L+RfSb9LVkRDCnWdoUpP8hGtjFR
	 mir0MvxqtZTZqtKsp+C4+7CIfSna28vGZLa0bKt8jNStA+7k63FhiRjTDRp1uE93dZRsc
	 CYBUrUPH5wUaNUmmJes2xgPyx2CpjWfI5dfd/+fE/sV72hrJYMk3IDJ34Zlb12zsAjMz4
	 8Y/n1MBT700z1fVgi+qS+xHCgv8SBreIZX4YGOPyY4aIhNuxgUL2GItdnH5doxrSyizkn
	 n9IoWKBN0tboucDAi//ZZkrpDVkMqbUKkpfGBac5tOQn/rvfE/vj8Au9Fgp5Aebtc+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=7XN5vHtx2kKAT0VvPHFAXzHZCM2OIH8oWC6Eb/BekmY=;
	b=rcSLQRE8/0t0/BEL9rEinDq7B6cQVVX2unmU+pMMUgIRMuHPDhR81Otl7Tbh0UXkOusG
	 9nLI8hVNFuxMynMKgFHU5AzGr+gr3jb8Bb8ZGOc5491lNEHLiHMbr3GzSk0vV/tgUHHQu
	 mf+PxS38TBrqhqZGjJLB11MhG7YFklaeg0JnC/dT5l/GTdjtaud0rR7wfSt3OG9y7MUKF
	 +ENeAYKwNfbLqBVttfd+9Xuf8ZuBGa4LIoK+Z//d/eJUaIKPMb+RQkA4XC/yQ4SxL5a8y
	 5vJgT0eyTVYRh3Xd/XoWmWUJyZGUo8fswG3/KcCMs17bacz0LQlobmTB3nA2c3EPd8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cdowc5ie;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6FB606A33F
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6FB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cdowc5ie
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so1829132c88.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 09:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009247; x=1797614047; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7XN5vHtx2kKAT0VvPHFAXzHZCM2OIH8oWC6Eb/BekmY=;
        b=Cdowc5ieJBVYzPwcEnboy+gbF0NskhRtAaZKBbrtj4Twk1KGgKXAY+K/cfZkw9mTHS
         qSK4vpCCSpy0LQsLt7kqA09+hjX2wWuy7+cNmDeldFRKsCIz7C9zcB97/9mJ89maM48h
         dBjsLFE9t7QrxJKPf6g2g+MJ9wLPSd7/6CNfFu4QQldf7smkWAR8jZ8MLSUsSmX7E2Hk
         Owpf17BUAwNN+PasZFLyyOeKaw9uFF/2STipnQRXdRJ5c/94eODAg5cJwgUMOSsHxPyA
         RG1xnusZBh86C4YWApYBfWfKWfgfJJDCAfe6cJmL9r+DOM/ONDw+lKeTvDjFbP8ZtukO
         DhBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009247; x=1797614047;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7XN5vHtx2kKAT0VvPHFAXzHZCM2OIH8oWC6Eb/BekmY=;
        b=YtXEmcSjOeg5I/XDpDu0Baqt2HdxwgT1lS0Mv0EsH1NbpJr+Obubwz3XbRSvRvxO52
         mABhnydHaPwXWnJgWEVNeg5Xq+i4BrPgi8mdkiT9Sp0tc1FDAoksVVpBYaTYaaUWVEfx
         unNHCnDorljFcqy/oRD5pECx2SvIItTExh067dqjS7zQIraMEZejs7VBlrnfbTd8BlCT
         /ADeafvcEBFQuC6JEfVXWwGFJm2VbY0TtfPJxE31nCa1g2CPPux/M0oXCHlm/XlGF2fP
         UQNY6ECL9bgy+dWS54QKfeyTrpRYYvw2v213D+LPMqzSOSvlgjC7aZoy8+vSMaGDRe1p
         I8UQ==
X-Gm-Message-State: AB4q+uFfJhpKcis6QF+Lfz9waWclytASZ7Qpv9vDZvyjp2L/djRm49jE
	Zjacv+ivv7WdZZWkOEB+l21Al838HxeiBmEzm9cr2hpXkvmIUB5ZedtKgaanxpIc
X-Gm-Gg: AZFdTZchl7IkqnwZvTseEsGRblz7a89SSnaCGcJkzkJYtt4A3DDnTLpyW/yjAv10tgb
	SHptaKcbaM11i67KdCapzHrctY96QzoSwsWZSbGE6e41bHgK41Av9MZKzoc4Qi1lO2kdcFYRL7f
	9fZ4yKySsnVjFCFsdJb8oFzcH/1EUVNrmv2UkDroNdjIoRFyAmtH5mII8Wm/3OUNv82d2eIIMjg
	V2eROWK9EZ7U4cfMHTGxcFeMIv6NV11tahlHJaAvEJ62V+K+HRo8FoFqd54gqhO3LuKVwkKygWQ
	hDef4LAbqE+P1QI2acAjRvRtCDXj3cc80Fo0u6ofh0/KHwF9qxPRPmHk5AKkvTd+12RBVP6UU4m
	WBhsj58QpUEIyGguLGbGZ+4kMHRJm55nJ10tIKKHOrt/YgG/wztOpsBRfDlquBRYm6VUR1G0/oO
	H9zNPrYNAI7rv1KtP+buiO6LNaAEQUK58zorauQEFfsN0BHf2hHqBXn/euA+P9ziICO/HW9Md42
	DeNRYYTtOe5JbQyIhVxe8/YEJjPb32ti6Kk4GBMR7qu89pOxYLWmAoMyuAI5AmMFAjGGXegXeVh
	VGbH3BoEPc2Gt29OdUeGcc2j/EbPDnqt8acKLbUWd/lFkLzKreTD
X-Received: by 2002:a05:7300:2392:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-389e366df1dmr3320862eec.29.1797009246893;
        Fri, 11 Dec 2026 09:14:06 -0800 (PST)
Received: from [127.0.0.1] ([20.163.60.217])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77670b2sm9168414eec.10.2026.12.11.09.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:14:06 -0800 (PST)
Message-Id: <e3916b1cdcce08eed0226977723b3110bdc21dcf.1797009244.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
References: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
From: "Ju Liu via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 17:14:03 +0000
Subject: [PATCH 1/2] fsmonitor: store batch paths in an owned buffer instead
 of strintern()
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
Cc: Paul Tarjan <github@paulisageek.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>,
    Ju Liu <ju.liu@shopify.com>,
    Ju Liu <ju.liu@shopify.com>

From: Ju Liu <ju.liu@shopify.com>

fsmonitor_batch__add_path() interns every filesystem event path via
strintern(), which inserts each unique string into hashmap.c's
process-global static map and never frees or evicts entries.  Even when
with_lock__truncate_old_batches() prunes old batches,
fsmonitor_force_resync() discards stale token data, or
fsmonitor_publish() immediately drops events on an unpinned batch 0,
fsmonitor_batch__free_list() only frees the pointer arrays while every
unique path ever touched in the worktree stays pinned in memory for the
lifetime of the daemon.

In large worktrees with build directories that generate unique
content-hashed artifact filenames (for example Rust target/ trees), a
long-lived fsmonitor--daemon accumulates hundreds of megabytes of
unreclaimable strings.

Since b1cebd7194 (fsmonitor: convert shown khash to strset in
do_handle_client, 2026-04-15), do_handle_client() already deduplicates
paths by string value rather than pointer identity, so interning is no
longer needed.  Replace interned_paths in struct fsmonitor_batch with an
owned NUL-delimited struct strbuf released by
fsmonitor_batch__free_list(), and clear do_handle_client()'s borrowed
strset before releasing the reference on token_data so its keys never
outlive the pinned batches.

Add a regression test in t7527 exercising multi-batch overflow (past
MY_COMBINE_LIMIT), deduplication, and flush.

Signed-off-by: Ju Liu <ju.liu@shopify.com>
---
 builtin/fsmonitor--daemon.c  | 56 ++++++++++++++----------------------
 t/t7527-builtin-fsmonitor.sh | 33 +++++++++++++++++++++
 2 files changed, 54 insertions(+), 35 deletions(-)

diff --git a/builtin/fsmonitor--daemon.c b/builtin/fsmonitor--daemon.c
index 4161dd8282..14da48635c 100644
--- a/builtin/fsmonitor--daemon.c
+++ b/builtin/fsmonitor--daemon.c
@@ -376,8 +376,8 @@ struct fsmonitor_token_data {
 struct fsmonitor_batch {
 	struct fsmonitor_batch *next;
 	uint64_t batch_seq_nr;
-	const char **interned_paths;
-	size_t nr, alloc;
+	struct strbuf paths;
+	size_t nr;
 	time_t pinned_time;
 };
 
@@ -457,6 +457,7 @@ struct fsmonitor_batch *fsmonitor_batch__new(void)
 	struct fsmonitor_batch *batch;
 
 	CALLOC_ARRAY(batch, 1);
+	strbuf_init(&batch->paths, 0);
 
 	return batch;
 }
@@ -466,12 +467,7 @@ void fsmonitor_batch__free_list(struct fsmonitor_batch *batch)
 	while (batch) {
 		struct fsmonitor_batch *next = batch->next;
 
-		/*
-		 * The actual strings within the array of this batch
-		 * are interned, so we don't own them.  We only own
-		 * the array.
-		 */
-		free(batch->interned_paths);
+		strbuf_release(&batch->paths);
 		free(batch);
 
 		batch = next;
@@ -481,26 +477,17 @@ void fsmonitor_batch__free_list(struct fsmonitor_batch *batch)
 void fsmonitor_batch__add_path(struct fsmonitor_batch *batch,
 			       const char *path)
 {
-	const char *interned_path = strintern(path);
-
-	trace_printf_key(&trace_fsmonitor, "event: %s", interned_path);
+	trace_printf_key(&trace_fsmonitor, "event: %s", path);
 
-	ALLOC_GROW(batch->interned_paths, batch->nr + 1, batch->alloc);
-	batch->interned_paths[batch->nr++] = interned_path;
+	strbuf_add(&batch->paths, path, strlen(path) + 1);
+	batch->nr++;
 }
 
 static void fsmonitor_batch__combine(struct fsmonitor_batch *batch_dest,
 				     const struct fsmonitor_batch *batch_src)
 {
-	size_t k;
-
-	ALLOC_GROW(batch_dest->interned_paths,
-		   batch_dest->nr + batch_src->nr + 1,
-		   batch_dest->alloc);
-
-	for (k = 0; k < batch_src->nr; k++)
-		batch_dest->interned_paths[batch_dest->nr++] =
-			batch_src->interned_paths[k];
+	strbuf_addbuf(&batch_dest->paths, &batch_src->paths);
+	batch_dest->nr += batch_src->nr;
 }
 
 /*
@@ -879,22 +866,20 @@ static int do_handle_client(struct fsmonitor_daemon_state *state,
 	 * so walk the batch list backwards from the current head back
 	 * to the batch (sequence number) they named.
 	 *
-	 * We use a strset to de-dup the list of pathnames.
-	 *
-	 * NEEDSWORK: each batch contains a list of interned strings,
-	 * so we only need to do pointer comparisons here to build the
-	 * hash table.  Currently, we're still comparing the string
-	 * values.
+	 * We use a strset to de-dup the list of pathnames.  Entries
+	 * borrow pointers into the pinned batches' path buffers, so
+	 * clear the set before releasing our reference on token_data.
 	 */
 	strset_init_with_options(&shown, NULL, 0);
 	for (batch = batch_head;
 	     batch && batch->batch_seq_nr > requested_oldest_seq_nr;
 	     batch = batch->next) {
-		size_t k;
+		const char *s = batch->paths.buf;
+		const char *end = s + batch->paths.len;
 
-		for (k = 0; k < batch->nr; k++) {
-			const char *s = batch->interned_paths[k];
-			size_t s_len;
+		while (s < end) {
+			/* Each path is stored with a trailing NUL */
+			size_t s_len = strlen(s) + 1;
 
 			if (!strset_add(&shown, s))
 				duplicates++;
@@ -903,9 +888,6 @@ static int do_handle_client(struct fsmonitor_daemon_state *state,
 						 "send[%"PRIuMAX"]: %s",
 						 count, s);
 
-				/* Each path gets written with a trailing NUL */
-				s_len = strlen(s) + 1;
-
 				if (payload.len + s_len >=
 				    LARGE_PACKET_DATA_MAX) {
 					reply(reply_data, payload.buf,
@@ -917,6 +899,8 @@ static int do_handle_client(struct fsmonitor_daemon_state *state,
 				strbuf_add(&payload, s, s_len);
 				count++;
 			}
+
+			s += s_len;
 		}
 	}
 
@@ -925,6 +909,8 @@ static int do_handle_client(struct fsmonitor_daemon_state *state,
 		total_response_len += payload.len;
 	}
 
+	strset_clear(&shown);
+
 	pthread_mutex_lock(&state->main_lock);
 
 	if (token_data->client_ref_count > 0)
diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
index f2770e9056..cbee210bb0 100755
--- a/t/t7527-builtin-fsmonitor.sh
+++ b/t/t7527-builtin-fsmonitor.sh
@@ -645,6 +645,39 @@ test_expect_success 'flush cached data' '
 	test_grep "file_3" actual_q3
 '
 
+test_expect_success 'multi-batch overflow, deduplication, and flush' '
+	test_when_finished "stop_daemon_delete_repo test_bulk" &&
+
+	git init test_bulk &&
+
+	start_daemon -C test_bulk --tk true &&
+
+	mkdir test_bulk/bulk &&
+	for i in $(test_seq 1 1100)
+	do
+		>"test_bulk/bulk/f_$i" || return 1
+	done &&
+	echo a >>test_bulk/bulk/f_1 &&
+	echo b >>test_bulk/bulk/f_1 &&
+
+	test-tool -C test_bulk fsmonitor-client query --token "builtin:test_00000001:0" >actual &&
+	tr "\000" "\012" <actual >lines &&
+	test_grep "^bulk/f_1$" lines &&
+	test_grep "^bulk/f_1100$" lines &&
+	grep "^bulk/f_1$" lines >f1_matches &&
+	test_line_count = 1 f1_matches &&
+
+	test-tool -C test_bulk fsmonitor-client flush >flush_out &&
+	nul_to_q <flush_out >flush_q &&
+	test_grep "^builtin:test_00000002:0Q/Q$" flush_q &&
+
+	>test_bulk/after_flush &&
+	test-tool -C test_bulk fsmonitor-client query --token "builtin:test_00000002:0" >actual_after &&
+	tr "\000" "\012" <actual_after >lines_after &&
+	test_grep "^after_flush$" lines_after &&
+	test_grep ! "^bulk/f_1$" lines_after
+'
+
 # The next few test cases create repos where the .git directory is NOT
 # inside the one of the working directory.  That is, where .git is a file
 # that points to a directory elsewhere.  This happens for submodules and
-- 
gitgitgadget

