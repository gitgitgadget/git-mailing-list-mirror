Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849803;
	b=AEebptVN3zgmrki/AxMbc/xVp+HDKyT1sNU4mE+Fw1KEf72DRMuyf/0WYpH4A+yWyXM8
	 GYAiuI2idwRM1YFvrOeQ19irLIJgqwAjxd19XdAliz1HSgEBZ2H4FL/e56GlD42KshPP1
	 2u1g6XW05LpgImpFGWUgYTAKvRAdICl6HFKCos92I+umcwsy4Fspzrsiv/5flnWXoKMVW
	 xHKtQfPRIBw5xF6E0O6oZuUfFE9aT6mmpBizVgDyf9+UUBeCS8WAtd3BNz3rJqEHveVDV
	 FesyJF8oiN+OQpWp7W/oisWraze8QMlAzgfBB9jbMsrYp+KV3HBLkKhaOGoa5qGuZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eIuK5xucVUEVs5JGtX7iR+7Gr3WJBk2CRHF0j7uus+0=;
	b=SC1+6I40QKBIanmXNBdzjmWfocdLyU/5tkZvY/t3obijqPneTRbLeKpDzLIhJitAU+9K
	 vKBVZzUQK/OG9MC2XKpnuwPdqGdS/4OiQBQsxjz+IYlEey46p8LZdc8jPyI1e/hwpjIar
	 vacbP/mpGywskDwaz8ZHTZ1q0rAYoethFbO5iNUObB59+o6BUnuiSc77hGN01DopOYHFq
	 nZNrIsfYlnS23GirSnpW0C+/OwOczGVPUj7emVj+LtpEwTCC9urvZWOREhSA11FYIUDL2
	 AwdVLqlCum+FJdzKkbE16mhtIjljPFJa287Lqfeb+L/02ziMMHP0irjrFpZsKN9lSAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWtc0nSw;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF55606A323
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF55606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWtc0nSw
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6d290b10a35so632465eaf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849802; x=1797454602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eIuK5xucVUEVs5JGtX7iR+7Gr3WJBk2CRHF0j7uus+0=;
        b=aWtc0nSw3SuS+ufGl0M2KRP0H8vz0kfOOkUnwFXXYORMqsq3vxFh2aP6fvbVMP4fTn
         U8CMlTtfq3WPL9Vo9v4fx/zDBdMSJJTv75z2ipuKjiJ+MhwPtej2Uo2ezEdWstzNKDob
         s3WwSada65Fprens/LWuieBhQvsT4xOqOpfsZN4JO9xMQCDLiL2bOwUyADDCehtCek8B
         Kydo7kaT9Iygrzi2zHwU8FUlhp1nB2QfUDf5flzvAM8lAtlinW7xsXePUQaAbuuy9ixF
         L5YYLmF4FrWJtuZAxyE1f7uf82CDqT+ME22ofX2djkIGShTbtDok7FEhvSE93HEoIA/k
         54sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849802; x=1797454602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eIuK5xucVUEVs5JGtX7iR+7Gr3WJBk2CRHF0j7uus+0=;
        b=rgTMKyuW8nbVrD5WyiJm+dRIr8IEA9GKkFJnJsKpRh4bB9AQ1KdqC81zsy+ySVqded
         KXfGk4cta93pxEVcvzFQ7LaRtLY511Hno0rnUnH3ZgSverg/Jf/kQSmqP65fVih0kMp+
         vJYTEOoDL+ymhkGp3jHLq7GGVu7MIpNy6Jrf2Y7veOyOJSZT4ge1yEoaj+OKkdcDL+WZ
         QSaLGT31BpBTEY4dQFpNp9NGGpZNtw24oZ3PiZNVFGdd+uRrwZCx7oiAQACOejindYn2
         8OEE+QQqfjD1unVfAmmY1WGTv3RdQACv/0MIGlnjxALKQ+fJBISBX8ZDbfmEVSZbf39/
         5Iig==
X-Gm-Message-State: APuU4Z+jS2vDuhsrT8HVm0pv7oj9/4uz/lE7IdxEPM87pUj8F5bt3jQR
	xRQzTUYImi9o/rHbq80SafOyXzf6EvBBBnBvWej4ak0+5uQ4/zG8GxtP/bQRIA==
X-Gm-Gg: AZFdTZfazKjjU+gVquEh01p5jJ1m4FYVmzD71AD+euYp3DxKsOd/0CN6uv2WRIks8yE
	VS6eYh0ApdorQucnsMy57qNRnbpSxZjiv4Niy4EA4K189qaD58tit1cPBPet0Rko7ZpHjsGAZrv
	xyvXCBx5hiwiRZwONt4WfaX7ThneB0PSoVynNRCVV+gzApep2ahzlnF5XDAL7/NgJRpB4/GLDb3
	d4T06Uokto9EUHX8N8OhzF+Fjl5Gf8lme0nAdZwpdKsHGBRPHAtL79i97x9/DsfvPjLDW8Gsx3T
	6Jvp9Q9hHMKaqlcEZei4HrvU8Z73JqEtgmYJmtQ1bRSyms24T3bir7MsQqppo9LlTJEL/LGVH8w
	pstgoM4d9kSWzcghPbUt+FOpHcFZaK7qAhVvSVBw4OjmqT2yZS+3zC5Ihl6WfToSoXxApFv0AS8
	hJiz+S9Wxc+EMQpXYl3KwJYbS/XhNs620PvRyrM2GSVk4JO9p5OL9NuWkWeAMnM5C0dYS7R+VOG
	WhjLb+3ZX4UKDLU6rHrpDw+mhR65UcWfidQp6V5cadvFQIZsFYxZzyCnmX0eWYXQ29woczbd6II
	zEM7bNUlgvBEgl5UVPlfCccvThGEjG+C4GAGfHeEC6k9C0H0nugBp8Damiawhh8eUVCKRTB6pCg
	zh2SsVKT+Qslv
X-Received: by 2002:a05:6820:1627:b0:70b:9806:c916 with SMTP id 006d021491bc7-71c29a30db7mr2901525eaf.51.1796849802416;
        Wed, 09 Dec 2026 12:56:42 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:42 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 3/7] odb/transaction: introduce `odb_transaction_abort()`
Date: Wed,  9 Dec 2026 14:51:48 -0600
Message-ID: <ab9be6b9740aa84c1e560e5c21530a0dd292af88.1796848278.git.jltobler@gmail.com>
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

Objects written to an ODB transaction only become visible once the
transaction is committed. There is no way for callers to discard a
pending transaction though, so for the "files" backend the temporary
object directory is only removed by the `tmp_objdir` exit handler.

Introduce `odb_transaction_abort()`, which ends a pending transaction
and discards any objects written to it. Subsequent commits use it to
explicitly clean up transactions that are not going to be committed,
instead of relying on exit handlers to do so implicitly.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 object-file.c     | 41 ++++++++++++++++++++++++++++++++++++-----
 odb/transaction.c | 18 ++++++++++++++++++
 odb/transaction.h | 17 +++++++++++++++++
 3 files changed, 71 insertions(+), 5 deletions(-)

diff --git a/object-file.c b/object-file.c
index efa6f8b902a6..bb0d6b2c4990 100644
--- a/object-file.c
+++ b/object-file.c
@@ -787,6 +787,24 @@ static void stream_to_pack(struct transaction_packfile *state,
 	git_deflate_end(&s);
 }
 
+static void discard_packfile_transaction(struct odb_transaction_files *transaction)
+{
+	struct transaction_packfile *state = &transaction->packfile;
+
+	if (!state->f)
+		return;
+
+	close(state->f->fd);
+	free_hashfile(state->f);
+	unlink_or_warn(state->pack_tmp_name);
+
+	for (uint32_t i = 0; i < state->nr_written; i++)
+		free(state->written[i]);
+	free(state->pack_tmp_name);
+	free(state->written);
+	memset(state, 0, sizeof(*state));
+}
+
 static void flush_packfile_transaction(struct odb_transaction_files *transaction)
 {
 	struct transaction_packfile *state = &transaction->packfile;
@@ -799,10 +817,8 @@ static void flush_packfile_transaction(struct odb_transaction_files *transaction
 		return;
 
 	if (state->nr_written == 0) {
-		close(state->f->fd);
-		free_hashfile(state->f);
-		unlink_or_warn(state->pack_tmp_name);
-		goto clear_exit;
+		discard_packfile_transaction(transaction);
+		return;
 	} else if (state->nr_written == 1) {
 		finalize_hashfile(state->f, hash, FSYNC_COMPONENT_PACK,
 				  CSUM_HASH_IN_STREAM | CSUM_FSYNC | CSUM_CLOSE);
@@ -826,7 +842,6 @@ static void flush_packfile_transaction(struct odb_transaction_files *transaction
 	for (uint32_t i = 0; i < state->nr_written; i++)
 		free(state->written[i]);
 
-clear_exit:
 	free(idx_tmp_name);
 	free(state->pack_tmp_name);
 	free(state->written);
@@ -1387,6 +1402,21 @@ static int odb_transaction_files_commit(struct odb_transaction *base)
 	return ret;
 }
 
+static int odb_transaction_files_abort(struct odb_transaction *base)
+{
+	struct odb_transaction_files *transaction =
+		container_of(base, struct odb_transaction_files, base);
+	int ret = 0;
+
+	discard_packfile_transaction(transaction);
+
+	if (tmp_objdir_destroy(transaction->objdir))
+		ret = error(_("unable to remove temporary object directory"));
+	transaction->objdir = NULL;
+
+	return ret;
+}
+
 static const char *parse_pack_header(struct pack_header *hdr, int pack_fd)
 {
 	switch (read_pack_header(pack_fd, hdr)) {
@@ -1571,6 +1601,7 @@ int odb_transaction_files_begin(struct odb_source *source,
 	transaction = xcalloc(1, sizeof(*transaction));
 	transaction->base.source = source;
 	transaction->base.commit = odb_transaction_files_commit;
+	transaction->base.abort = odb_transaction_files_abort;
 	transaction->base.finalize = odb_transaction_files_finalize;
 	transaction->base.free = odb_transaction_files_free;
 	transaction->base.write_object_stream = odb_transaction_files_write_object_stream;
diff --git a/odb/transaction.c b/odb/transaction.c
index bfeb12dfff98..f62dc40c0c10 100644
--- a/odb/transaction.c
+++ b/odb/transaction.c
@@ -37,6 +37,24 @@ int odb_transaction_commit(struct odb_transaction *transaction)
 	return ret;
 }
 
+int odb_transaction_abort(struct odb_transaction *transaction)
+{
+	int ret;
+
+	if (!transaction)
+		return 0;
+
+	/*
+	 * Ensure the transaction being aborted is still pending.
+	 */
+	ASSERT(transaction == transaction->source->odb->transaction);
+
+	ret = transaction->abort(transaction);
+	transaction->source->odb->transaction = NULL;
+
+	return ret;
+}
+
 int odb_transaction_finalize(struct odb_transaction *transaction)
 {
 	int ret = 0;
diff --git a/odb/transaction.h b/odb/transaction.h
index 43c95098567d..704cfee2fc8e 100644
--- a/odb/transaction.h
+++ b/odb/transaction.h
@@ -66,6 +66,13 @@ struct odb_transaction {
 	 */
 	int (*commit)(struct odb_transaction *transaction);
 
+	/*
+	 * The ODB source specific callback invoked to abort a pending
+	 * transaction, discarding any objects written to it instead of making
+	 * them visible. Returns 0 on success, a negative error code otherwise.
+	 */
+	int (*abort)(struct odb_transaction *transaction);
+
 	/*
 	 * Optional ODB source specific callback invoked when the transaction
 	 * needs to perform any deferred cleanup after objects have been
@@ -142,6 +149,16 @@ static inline void odb_transaction_begin_or_die(struct object_database *odb,
  */
 int odb_transaction_commit(struct odb_transaction *transaction);
 
+/*
+ * Aborts a pending ODB transaction, discarding any objects written to it
+ * without making them visible. Only a pending transaction may be aborted. A
+ * transaction that has been committed, even unsuccessfully, cannot be aborted
+ * anymore. Returns 0 on success, a negative error code otherwise. Note that, if
+ * the specified transaction is NULL, the function is a no-op and no error is
+ * returned.
+ */
+int odb_transaction_abort(struct odb_transaction *transaction);
+
 /*
  * Finalizes a committed ODB transaction, performing any deferred cleanup. Must
  * be called after the transaction has been successfully committed. Note that,
-- 
2.56.0

