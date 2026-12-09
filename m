Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849803;
	b=ze6awO9RegDb8UIVYHI87nfVr/OYxM2QOuEyIZAIdS1nAwk07eA/UNEQIgfWME5NmkMC
	 EoZWt8FWy+C+M/HDKrzmZnHZlTcON+aCt/1A8PCfxV16MAtPJgsyIhaYgM/jA5wtgw228
	 WzMEcyWzd2Q7/8A/5HwFHAt4H0UFXBqqs9YfvSwAn+jMrgPvuZ8kPzGURtrrwQCECmhYO
	 d8Xz+h4FyeKYHsfLYSbqBUBTZOUJjsIZTLNmQFIG2qPmj+ED+gfi/fZEHMkpRrxvsGkKh
	 5h0azswS7uXdJCaIrFXP3QuLLegZ3vLKT8Wfq4n6BTZkgs4Dfr4eVJ15yA2BMzuWi6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lya9JUegGZkX5Uu7XKDMGp0AMpOHjMtxYMHjuc14bKo=;
	b=qKd7QDuQrb/+kFTYe7FxsKdhCkGWplmd/uVR2hru2wj++IXltY01EG2gEX8nKi2ohcrM
	 kFKOu6q4o81vQFQCyYTT7BAxWPjIQX6eF10zVdVn/LifyaLhB3RCoiRheKLhIdNEkGAxE
	 2sAPVUWaqQ8+bPWKcT1zcLqsMlwuVc5NQMv7TXtDuS/nM/MgEmLKBYz2ypV19HUO3QqOd
	 c/ia+aM+Dce6HNZGkiFa/qSNsZJ58AmtT1+O4SRfE5PdzR8kD53ToHVp6Q+O0I4Fb3Cd6
	 yITtrkG8ZkMMMdr/euZSWMAxnYywgorOavj6QWZno0i/YBCGpuL/E7w2F06pnsFMmTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+6dRhAs;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE98F606A330
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE98F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+6dRhAs
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad2c6491fso172511eaf.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849802; x=1797454602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lya9JUegGZkX5Uu7XKDMGp0AMpOHjMtxYMHjuc14bKo=;
        b=q+6dRhAsX9MFlr+tVDeZtXPkhIlcTQQLPryGa1qyuThIicjrT6Z0zJYRFH9EojKKKH
         wUPM2K3J8JmCthNJMdVY8ORG+bSdQaqXEQfPNtR4GLFYy9tckO2NyNKH7/GelOMHwQfy
         aJ55lHZmazLbv5QveEdz2ifBtCAe8T9JdUojnmSgdaDZcnfp/K5Tzu44hcgOUPe+S3yt
         454bkRPAsGgQrSzPW1Mu0ysgl1Fcnj0phRai0ENqN0OQjolvEbB1XRJaMi5V4im9R82L
         FWlCMFOfThkQxN9QQjQkR2ZJoRCFz6qiw801JQJcULYzHkaaMG6UB/2TJ3bCJlrK7dWu
         JN4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849802; x=1797454602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lya9JUegGZkX5Uu7XKDMGp0AMpOHjMtxYMHjuc14bKo=;
        b=OhaQIfA2b+u4YbZWLhSvoKv8FVd2S9Nqu0IEgyf/zPkBN5jv4IygqsO6kJODWOCgMW
         CZTi4gG1Kk9UqHxi6zwZav+gOPEJUOrQ/n4q6LjonRLXsRXSRctFZWABhUWtyhQnYzBb
         qnt/MxKsQS7g98x+/UavsVFduMFp0+ggYMTkhnXl1la4MQJUw0C2XVSxgNeGLy3IcMDP
         tqxRI6QvXsVeRasOdwTRlXfL2+hA2+8R6ZvHJtYjlQMh9kjxl2diKC4SRc9rKjT7FdX9
         WXLnFypPbsRiY2KXR68XNKoWPc7rY9MDzyQNv608FlcBqx1chiawRuuCp0FbWMn331ST
         DNRA==
X-Gm-Message-State: APuU4Z9x6rjyFyjrKm2xsWmI/NwGslu37IBzyHxKxJ7pGp14hm9fpcMP
	MGD20GDtuTWtmrrdxm5W59f4XhoOGEcDYFEgCR7WX+ACDLYV7ZpkkOFXeagMqg==
X-Gm-Gg: AZFdTZdHYE4eqU+z+j/3mOcdS49gAgCLdqAbJUzXg7HvYBIzVziuVbTsESktyF+L8pr
	AVkwrrbXJskIHGKb9Yno0lP6LLqPkVDumwVAltmQ/KPJSUb1i7QKQ7iH1WWENNg0uYFpTXGtqFO
	Tvd9yialzXMat3Xh3/LRFC6l+tN37OFcjIisTZslpQbtb3/Pz3YR1fm0Ble4mEdUrSCcFgQFC3c
	cbdmPHSd1IH0m2bWlwh2f+DvD22Z44y3O22gR/FG7R37cjIkIy8ZDvLfYG6/9/OEgKr2pJA7ooH
	/X1gohbGJj/FqRilkBxYSWXRKYVKGf/Z+yIFuEXYaGIB99YPp4bQWVh/3yERZihaGP9Ho8Hvgo9
	UkDAVXytRezFkp1kcbHGCE6WWmGFT38qDZ4wBk2s+hjmHEXbfOEnyCLxhaknZxpxgzdFxjxirzG
	3aCJ5iC0c2JIhg8843Ih84RH/uihMOayXiTLStbS01hCuBuuhbGJ0CZXRPI9Xk55zfQt3grucrQ
	NHlrt658ifyHdztrFRUyn7OJIxJNTD/kudfQQmtYuTqW4c/oYxnWx03vxQz18TCQ4Oj8p1cNwWm
	f/KSN/Vq6gImZk8zGpubS2yDM4GtouMXKf1Ec2w1ohJghjELW0RnYyu3yFOEQnq7IW6+e+FWXCX
	1Pw37s6DSuOdU
X-Received: by 2002:a05:6820:3510:10b0:6cd:3fdc:2668 with SMTP id 006d021491bc7-71c37cbc3e7mr394532eaf.41.1796849801729;
        Wed, 09 Dec 2026 12:56:41 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:41 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 2/7] odb/transaction: split freeing out of `odb_transaction_finalize()`
Date: Wed,  9 Dec 2026 14:51:47 -0600
Message-ID: <2d3d3ce7293d75e9dbc989eb1cbcef56ce8b70d2.1796848278.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796848278.git.jltobler@gmail.com>
References: <cover.1796848278.git.jltobler@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Since ecdda043e0e2 (odb/transaction: add transaction finalize interface,
2026-08-20), an ODB transaction is ended by committing it via
`odb_transaction_commit()` and then finalizing it via
`odb_transaction_finalize()`. Finalizing performs deferred post-commit
cleanup, such as removing the ".keep" lockfiles of the "files" backend,
and also frees the transaction.

In a subsequent commit, `odb_transaction_abort()` is introduced to end a
pending transaction without making its objects visible. An aborted
transaction also needs to be freed, but finalizing a transaction that
was never committed would be confusing.

Introduce `odb_transaction_free()`, which dispatches to a new backend
specific callback, and stop freeing the transaction when finalizing it.
Finalizing is now only expected after a successful commit. Callers are
updated accordingly.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 builtin/add.c            |  1 +
 builtin/receive-pack.c   |  1 +
 builtin/unpack-objects.c |  1 +
 builtin/update-index.c   |  2 ++
 cache-tree.c             |  4 +++-
 object-file.c            | 18 +++++++++++++-----
 odb/transaction.c        | 10 ++++++++--
 odb/transaction.h        | 22 ++++++++++++++++++----
 read-cache.c             |  4 +++-
 9 files changed, 50 insertions(+), 13 deletions(-)

diff --git a/builtin/add.c b/builtin/add.c
index f565d4d0bc46..8966f7eca513 100644
--- a/builtin/add.c
+++ b/builtin/add.c
@@ -686,6 +686,7 @@ int cmd_add(int argc,
 	if (chmod_arg && pathspec.nr)
 		exit_status |= chmod_pathspec(repo, &pathspec, chmod_arg[0], show_only);
 	odb_transaction_commit_and_finalize_or_die(transaction);
+	odb_transaction_free(transaction);
 
 finish:
 	if (write_locked_index(repo->index, &lock_file,
diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
index 4f8f58950a9b..e1cc430d0851 100644
--- a/builtin/receive-pack.c
+++ b/builtin/receive-pack.c
@@ -2645,6 +2645,7 @@ int cmd_receive_pack(int argc,
 		execute_commands(commands, !!unpack_status.len, &si, transaction,
 				 &push_options);
 		odb_transaction_finalize(transaction);
+		odb_transaction_free(transaction);
 		sigchain_push(SIGPIPE, SIG_IGN);
 
 		switch (version) {
diff --git a/builtin/unpack-objects.c b/builtin/unpack-objects.c
index d2f25bed49de..c1eaa95ba214 100644
--- a/builtin/unpack-objects.c
+++ b/builtin/unpack-objects.c
@@ -608,6 +608,7 @@ static void unpack_all(void)
 		display_progress(progress, i + 1);
 	}
 	odb_transaction_commit_and_finalize_or_die(transaction);
+	odb_transaction_free(transaction);
 	stop_progress(&progress);
 
 	if (delta_list)
diff --git a/builtin/update-index.c b/builtin/update-index.c
index 018b78d6bb88..6042c2f224d0 100644
--- a/builtin/update-index.c
+++ b/builtin/update-index.c
@@ -1157,6 +1157,7 @@ int cmd_update_index(int argc,
 			 */
 			if (transaction && verbose) {
 				odb_transaction_commit_and_finalize_or_die(transaction);
+				odb_transaction_free(transaction);
 				transaction = NULL;
 			}
 
@@ -1225,6 +1226,7 @@ int cmd_update_index(int argc,
 	 * By now we have added all of the new objects
 	 */
 	odb_transaction_commit_and_finalize_or_die(transaction);
+	odb_transaction_free(transaction);
 
 	if (split_index > 0) {
 		if (repo_config_get_split_index(the_repository) == 0)
diff --git a/cache-tree.c b/cache-tree.c
index 3c86144cd16c..94bf8568353e 100644
--- a/cache-tree.c
+++ b/cache-tree.c
@@ -547,8 +547,10 @@ int cache_tree_update(struct index_state *istate, int flags)
 		odb_transaction_begin_or_die(istate->repo->objects, &transaction, 0);
 	i = update_one(istate->repo, istate->cache_tree, istate->cache, istate->cache_nr,
 		       "", 0, &skip, flags);
-	if (start_transaction)
+	if (start_transaction) {
 		odb_transaction_commit_and_finalize_or_die(transaction);
+		odb_transaction_free(transaction);
+	}
 	trace2_region_leave("cache_tree", "update", istate->repo);
 	trace_performance_leave("cache_tree_update");
 	if (i < 0)
diff --git a/object-file.c b/object-file.c
index 0d691a94d15b..efa6f8b902a6 100644
--- a/object-file.c
+++ b/object-file.c
@@ -948,8 +948,10 @@ int index_fd(struct index_state *istate, struct object_id *oid,
 				odb_transaction_begin_or_die(odb, &transaction, 0);
 			ret = odb_transaction_write_object_stream(transaction,
 								  stream, oid);
-			if (!inflight)
+			if (!inflight) {
 				odb_transaction_commit_and_finalize_or_die(transaction);
+				odb_transaction_free(transaction);
+			}
 		} else {
 			ret = hash_stream(stream, the_repository->hash_algo, oid);
 		}
@@ -1533,13 +1535,18 @@ static int odb_transaction_files_finalize(struct odb_transaction *base)
 {
 	struct odb_transaction_files *transaction =
 		container_of(base, struct odb_transaction_files, base);
-	int ret;
 
-	ret = delete_pack_lockfiles(transaction);
+	return delete_pack_lockfiles(transaction);
+}
+
+static void odb_transaction_files_free(struct odb_transaction *base)
+{
+	struct odb_transaction_files *transaction =
+		container_of(base, struct odb_transaction_files, base);
+
 	free(transaction->pack_lockfiles);
 	strvec_clear(&transaction->pack_names);
-
-	return ret;
+	free(transaction);
 }
 
 static int odb_transaction_files_env(struct odb_transaction *base,
@@ -1565,6 +1572,7 @@ int odb_transaction_files_begin(struct odb_source *source,
 	transaction->base.source = source;
 	transaction->base.commit = odb_transaction_files_commit;
 	transaction->base.finalize = odb_transaction_files_finalize;
+	transaction->base.free = odb_transaction_files_free;
 	transaction->base.write_object_stream = odb_transaction_files_write_object_stream;
 	transaction->base.write_pack = odb_transaction_files_write_pack;
 	transaction->base.env = odb_transaction_files_env;
diff --git a/odb/transaction.c b/odb/transaction.c
index 69824a3921d1..bfeb12dfff98 100644
--- a/odb/transaction.c
+++ b/odb/transaction.c
@@ -47,11 +47,17 @@ int odb_transaction_finalize(struct odb_transaction *transaction)
 	if (transaction->finalize)
 		ret = transaction->finalize(transaction);
 
-	free(transaction);
-
 	return ret;
 }
 
+void odb_transaction_free(struct odb_transaction *transaction)
+{
+	if (!transaction)
+		return;
+
+	transaction->free(transaction);
+}
+
 int odb_transaction_write_object_stream(struct odb_transaction *transaction,
 					struct odb_stream *stream,
 					struct object_id *oid)
diff --git a/odb/transaction.h b/odb/transaction.h
index f6c4b523cddc..43c95098567d 100644
--- a/odb/transaction.h
+++ b/odb/transaction.h
@@ -73,6 +73,13 @@ struct odb_transaction {
 	 */
 	int (*finalize)(struct odb_transaction *transaction);
 
+	/*
+	 * This callback is expected to free the transaction and all of its
+	 * associated memory. The function will never be called with a NULL
+	 * pointer.
+	 */
+	void (*free)(struct odb_transaction *transaction);
+
 	/*
 	 * This callback is expected to write the given object stream into
 	 * the ODB transaction.
@@ -136,13 +143,20 @@ static inline void odb_transaction_begin_or_die(struct object_database *odb,
 int odb_transaction_commit(struct odb_transaction *transaction);
 
 /*
- * Finalizes an ODB transaction, performing any deferred cleanup and freeing it.
- * Must be called for every successfully started transaction. Note that, if the
- * specified transaction is NULL, the function is a no-op. Returns 0 on success,
- * a negative error code otherwise.
+ * Finalizes a committed ODB transaction, performing any deferred cleanup. Must
+ * be called after the transaction has been successfully committed. Note that,
+ * if the specified transaction is NULL, the function is a no-op. Returns 0 on
+ * success, a negative error code otherwise.
  */
 int odb_transaction_finalize(struct odb_transaction *transaction);
 
+/*
+ * Frees an ODB transaction. Must be called for every successfully started
+ * transaction once it has been ended. Note that, if the specified transaction
+ * is NULL, the function is a no-op.
+ */
+void odb_transaction_free(struct odb_transaction *transaction);
+
 static inline void odb_transaction_commit_and_finalize_or_die(struct odb_transaction *transaction)
 {
 	if (odb_transaction_commit(transaction))
diff --git a/read-cache.c b/read-cache.c
index 59c94d6e27dd..698f50691629 100644
--- a/read-cache.c
+++ b/read-cache.c
@@ -4141,8 +4141,10 @@ int add_files_to_cache(struct repository *repo, const char *prefix,
 	if (!inflight)
 		odb_transaction_begin_or_die(repo->objects, &transaction, 0);
 	run_diff_files(&rev, DIFF_RACY_IS_MODIFIED);
-	if (!inflight)
+	if (!inflight) {
 		odb_transaction_commit_and_finalize_or_die(transaction);
+		odb_transaction_free(transaction);
+	}
 
 	release_revisions(&rev);
 	return !!data.add_errors;
-- 
2.56.0

