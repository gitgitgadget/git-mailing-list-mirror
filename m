Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914523;
	b=SbqYLYrj1oU90i76Bso91tsBwKO0dzwKdTb9kRaSmubhBbxw+ZxQSFwQhhL4GEn8oIG/
	 hKCGUN2KcBIiH7+U0GgIm9fF6j11+KfXcb3D2jF3WPSjugIUGmIPx2G44N/cKUPTN9Aco
	 sDhfsMpt/4yj+XNRkazaxgKSChRxwG8wDzpw2RTPyPl7lZEN7jqJ5CzmlUTZ4/YNKtcYt
	 c/96dSkR87YabcQWVVLqHmvH5YmF+YURllmIsdBEoTcYturvfbvXVUQLC3/1YV741Rt0S
	 22K3HpGCxFluvsJfaRhyCOcobA+8McpTJ68jFK41+q2zEwO4RuL8/9Ep19gwi5VEXJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dbJYIdSUG0cohOkb+UlGl+I+o/8jfwDVRP98kx5RO2Y=;
	b=Zmr+fLY1Z8Wn8UyxDV/ytlEq8vWfQgDX2JCTgSTrkwlbxOt0mFsmiGXmWUuofLOkNlb9
	 eGpyYT9xpZtZ0CHGJUSpNE3NuYEvL2S/PbqhLZGfGzMbAPgr3XszNsWsK5V5uoDJnPJSK
	 rg3Y7q0wMYdeuOSr/nRi1QQ4efOx6W5RLMglbUHkzmG1jp9fhW6FnZun/+G4glirBiEPG
	 WNALYxyyNOu54aIvuYNfyGdbSGcvSeJIX2SfuKegg5idNGJ9iVEs3ldkrnKfwngvx9S9S
	 CmosnPYIWU/8vmhQs8d/awCaUmVH94544Zc9T1DM2Fty1Gw1I8V8OwlKeVeY9HNNhxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1GDhdG8;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F929606A329
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F929606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1GDhdG8
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso843802eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914522; x=1797519322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dbJYIdSUG0cohOkb+UlGl+I+o/8jfwDVRP98kx5RO2Y=;
        b=i1GDhdG8aJk2QX4GLjbqO+hCqowZvD6yISEEF5UJFdrzmzBwDJ6+V0Kr2zQ+ckyEOA
         qJaK/aP3DsXGZUJ21O7LvV37339QQtuFWm5cRINJELoz2/JUNEfS0Qlg5CmoZRDYlB5h
         luYQaKegD/5Og3ySYb1Q3nWk65GLQd7by1bQL1+Aj0hgvPQnXOcdHfE+B37sts2THngz
         sl/j5MtRhAMayD/6FBvoO8XhTjv5xjob1QY91vCyjb72gCkiYdYpILLZaSz2jVKr6A1A
         KeZLj2qxTxwPcoG/g1E34vT8NHJXshZRS8O3XZx2VVP1FCLwQ/SwcQ2PRciwjem9PvOu
         xsdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914522; x=1797519322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dbJYIdSUG0cohOkb+UlGl+I+o/8jfwDVRP98kx5RO2Y=;
        b=Ful6wwgwcVQAnU4X9/mg9pp6+bRMZY77bXP+YrOVHl5pK0rsBTz0HB+XOTu0WF3bwA
         iQBzBEtNd+diexhGoH9eqDKw8zVCCUXSXgA0CD7pwjwxjCI4fPDpbbX+gAKVo9D5voum
         TKsTXWNgB0MkC8vcSpPof+U+H/lxUdl6GJqC6j0H/O8a5S3zsSSDc0meCCHnsaXz+4nZ
         Nxo3uRkts2Nw+z7fWykVTu4XaKJrhN9MmjkzR5sMKtiyfJG030UO3dNy/cBzhBeZrbpl
         qbXcQuoeEPbgEMeOrVRHBroGNG3q7fsxM1SWpQKIu/Xi/4G9KsqxHVdmsnSaqcXnJEDc
         uYSg==
X-Gm-Message-State: AB4q+uF6sqFWELFacOvPxJSU1fhmNhL0+nJGvp9u+tW01UUdUmccRkV7
	OQ8V6BZFksu6xgTkk+W1BhqN3YyVmBB6ivhbdiU4D80h0kK2ovT5hRpqwCXuqVHa
X-Gm-Gg: AZFdTZfjI8c3180Kq+t/zxOU3NYcCaQizdwAuMMyXN9yezuUNyULEmKwWtAVIylhdLF
	lQn4B2AChwOCCXnOqCykrbmem3+N6q+mszMOAFyAOuAktCFe8Gt9alUrU0cL+BHrCubjYB7DYht
	vCTTEBRs6KeJRkD+4QLlUXYwwIK6/L/IwdCdBGoerkPOkSTSVR+dJdZlhWa1aQyFR0KNRiX/UMl
	dYkaZBcdHuq/3AhCq7LS+dRKU9pevxktYVS+i5tBbwjZN8MkVbCW42650MeXxnVsSZ41cOiBlGd
	vTLNyx51Q+fCTxw2kyAR3Z0FkxhRcfPHmqK4TzmVgzQ4HImQ8jjXGRqN4OmDw2utyYbIcXcuo9F
	z3EPkqhNmCm13zI8pJb1ma9a37JKowDu5V9mSiiQNF+j/kG/pdAL7QkD3kK5dzPKzc9N3QDKVXK
	3/GrXQPNcTbif09UdPhtyqIjRuxhoW+yNyzY83Q3KCblqBXaEW2wSpYxmSuR7OVdL2wumYPP9di
	GarI0Tvmec+v4i8gflTZw5VsPuLfOtJNEAtrrcuNrIy1rV26sZKKPt8BEMoYt7vQxx81kuCM1Y0
	VUEV7hJkZ29ohTTOvo+WjV/6BcXV
X-Received: by 2002:a05:693c:20ce:10b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389bc5c857amr5222501eec.30.1796914522287;
        Thu, 10 Dec 2026 06:55:22 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm21835829eec.15.2026.12.10.06.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:21 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v2 2/5] fsmonitor: keep watch paths below a renamed directory up to date
Date: Thu, 10 Dec 2026 20:24:51 +0530
Message-ID: <20261210145455.1460923-3-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210145455.1460923-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261210145455.1460923-1-agab0323@gmail.com>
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

An inotify watch belongs to a directory, not to its path, so after a
directory is renamed, the watches on its subdirectories keep working.
The Linux listener only records the new path of the renamed directory
itself, though. When register_inotify() then walks the renamed
directory, add_watch() asks for each subdirectory's watch with
IN_MASK_CREATE, gets EEXIST, and returns without updating its maps.
Those watches stay known by their old paths, so changes below them
are reported for paths that no longer exist, and "git status" misses
them until something resets the daemon's state.

When the directory is already watched, ask for its watch again without
IN_MASK_CREATE, which returns the existing watch descriptor and only
sets the same mask on it again, and record the new path in both maps.

Erik's report [1] points out that this case was already asked about
when the listener was reviewed.

[1] https://lore.kernel.org/git/as4z1SskiPyrSKIa@vader/

Reported-by: Erik Cervin-Edin <erik@cervined.in>
Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 compat/fsmonitor/fsm-listen-linux.c | 106 ++++++++++++++++++++++------
 t/t7527-builtin-fsmonitor.sh        |   9 +++
 2 files changed, 93 insertions(+), 22 deletions(-)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index 8b5fe492d1..7b01a95cb7 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -92,29 +92,17 @@ static int rename_entry_cmp(const void *cmp_data UNUSED,
 	return e1->cookie != e2->cookie;
 }
 
-/*
- * Register an inotify watch, add watch descriptor to path mapping
- * and the reverse mapping.
- */
-static int add_watch(const char *path, struct fsm_listen_data *data)
-{
-	const char *interned = strintern(path);
-	struct watch_entry *w1, *w2;
+/* All events but reads and opens, and only for directories. */
+#define WATCH_MASK \
+	((IN_ALL_EVENTS | IN_ONLYDIR) ^ IN_ACCESS ^ IN_CLOSE ^ IN_OPEN)
 
-	/* add the inotify watch, don't allow watches to be modified */
-	int wd = inotify_add_watch(data->fd_inotify, interned,
-				   (IN_ALL_EVENTS | IN_ONLYDIR | IN_MASK_CREATE)
-				    ^ IN_ACCESS ^ IN_CLOSE ^ IN_OPEN);
-	if (wd < 0) {
-		if (errno == ENOENT || errno == ENOTDIR)
-			return 0; /* directory was deleted or is not a directory */
-		if (errno == EEXIST)
-			return 0; /* watch already exists, no action needed */
-		if (errno == ENOSPC)
-			return error(_("inotify watch limit reached; "
-				       "increase fs.inotify.max_user_watches"));
-		return error_errno(_("inotify_add_watch('%s') failed"), interned);
-	}
+/*
+ * Add watch descriptor to path mapping and the reverse mapping.
+ */
+static void record_watch(int wd, const char *interned,
+			 struct fsm_listen_data *data)
+{
+	struct watch_entry *w1, *w2;
 
 	/* add watch descriptor -> directory mapping */
 	CALLOC_ARRAY(w1, 1);
@@ -129,7 +117,81 @@ static int add_watch(const char *path, struct fsm_listen_data *data)
 	w2->dir = interned;
 	hashmap_entry_init(&w2->ent, strhash(w2->dir));
 	hashmap_add(&data->revwatches, &w2->ent);
+}
 
+/*
+ * The directory is already watched, for example because it is below a
+ * directory that was renamed: a watch follows the directory, not its
+ * path, so we still know it by the path it had before the rename.
+ * Record its new path.
+ */
+static int update_watch_path(const char *interned,
+			     struct fsm_listen_data *data)
+{
+	struct watch_entry k, *w1, *w2;
+
+	/*
+	 * Without IN_MASK_CREATE, this returns the existing watch. It also
+	 * replaces the event mask of that watch, which is harmless, as it
+	 * is the same WATCH_MASK.
+	 */
+	int wd = inotify_add_watch(data->fd_inotify, interned, WATCH_MASK);
+	if (wd < 0) {
+		if (errno == ENOENT || errno == ENOTDIR)
+			return 0; /* deleted, or not a directory */
+		return error_errno(_("inotify_add_watch('%s') failed"),
+				   interned);
+	}
+
+	k.wd = wd;
+	hashmap_entry_init(&k.ent, memhash(&k.wd, sizeof(int)));
+	w1 = hashmap_get_entry(&data->watches, &k, ent, NULL);
+	if (!w1) {
+		/* the old watch went away in the meantime */
+		record_watch(wd, interned, data);
+		return 0;
+	}
+	if (w1->dir == interned)
+		return 0; /* already known under this path */
+
+	k.dir = w1->dir;
+	hashmap_entry_init(&k.ent, strhash(k.dir));
+	w2 = hashmap_remove_entry(&data->revwatches, &k, ent, &wd);
+	if (!w2)
+		BUG("no reverse watch for '%s'", w1->dir);
+
+	trace_printf_key(&trace_fsmonitor, "watch for '%s' is now '%s'",
+			 w1->dir, interned);
+	w1->dir = interned;
+	w2->dir = interned;
+	hashmap_entry_init(&w2->ent, strhash(w2->dir));
+	hashmap_add(&data->revwatches, &w2->ent);
+	return 0;
+}
+
+/*
+ * Register an inotify watch, add watch descriptor to path mapping
+ * and the reverse mapping.
+ */
+static int add_watch(const char *path, struct fsm_listen_data *data)
+{
+	const char *interned = strintern(path);
+
+	/* add the inotify watch, don't allow watches to be modified */
+	int wd = inotify_add_watch(data->fd_inotify, interned,
+				   WATCH_MASK | IN_MASK_CREATE);
+	if (wd < 0) {
+		if (errno == ENOENT || errno == ENOTDIR)
+			return 0; /* directory was deleted or is not a directory */
+		if (errno == EEXIST)
+			return update_watch_path(interned, data);
+		if (errno == ENOSPC)
+			return error(_("inotify watch limit reached; "
+				       "increase fs.inotify.max_user_watches"));
+		return error_errno(_("inotify_add_watch('%s') failed"), interned);
+	}
+
+	record_watch(wd, interned, data);
 	return 0;
 }
 
diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
index e0c4fa0aac..f55d2b7efb 100755
--- a/t/t7527-builtin-fsmonitor.sh
+++ b/t/t7527-builtin-fsmonitor.sh
@@ -1497,4 +1497,13 @@ test_expect_success 'rename a directory again after its old path came back' '
 	check_fsmonitor_status back
 '
 
+test_expect_success 'edits below a renamed directory are reported' '
+	test_when_finished "stop_daemon_delete_repo below" &&
+	start_watching below old old/sub &&
+	git -C below mv old new &&
+	git -C below commit -q -m rename &&
+	echo b >>below/new/sub/file &&
+	check_fsmonitor_status below
+'
+
 test_done
-- 
2.56.0

