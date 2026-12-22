Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973955;
	b=rdCLm7oGPi6Ns63lEeQAWe9cyh6kaWcsamAnCt43nnjhBZT311OLNeYt3ptCsApP4EWI
	 wf2NI6XUPSFbkVkooCilsdqQEbwG0YFdEdK8QMYT4856fj8ROhBN7i/I5dnTdoRgv2OwG
	 qn8MdifBWkAKXna0ALiRC3cxWI2yn7bmu8aiqRRCrxRx4Q5/FjtsDzxGb2yY1rOU71FMG
	 T/NNDdGFFsX09cnrN+kx9CcpLM7c5P15ybPxYcej2jxWNPFxcMhrt9N1toVKUcG63goWM
	 sgA+0zl69tZXVd/xoOFBIJHx3UTILfN/55ZUtexInNKLHdUitAJU8SQwbSrihal7HQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8RSfBHLhWxq5R37KsMrcZjaYc/jax790rzYm+pOr/K4=;
	b=mEZrbAUjtMZ5vY6swX2pyPBC69V1versTW7zQQemPa5sGOlFpJgxyFfp1Dlq0WK0/vi7
	 g7G0Q2JtzeUEaHd0+zNCmQn+JbYF61Ltg2vspGHqKXlarUys04EMil4/7pA29J/2VqCQY
	 0jP9mnq2xkv+btPBD5m1SNhiKFdwE/OvnyIv9/Qw6UGC65lUP97v054UXPVUJw/UjxDQk
	 Gm/4v2KAs+V/yJVDKkdA2rw0mv6zi5y2HMY3CiaLoOhMdPY7e9yTLhYfjjhuy3WHyO1sQ
	 4Hqrrd6lyHj/W7Si/6svviuu9+RONoLzLZHkNBbqWW3wrhsXNSLOqyvTkGHEF+z1mzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bag5KfMT;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A02606A336
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A02606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bag5KfMT
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59c999af7so9552815ad.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 13:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973954; x=1798578754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8RSfBHLhWxq5R37KsMrcZjaYc/jax790rzYm+pOr/K4=;
        b=bag5KfMTf3xKFq1xY7etjTEZACJ37AZkwL0zQ8+TCq8/CVnGVykgKpxpj408qjy4uI
         u4Xcan5dKGE+6vFOBqtooC89cgSG3Ygwprstc3FtwBIpxKX2VSAVT0EWM42x4m/d3l5l
         2aaJV0NIBdQWlaBx9WHPHLhYOolEGC7og2ox2RSfP3cLhqGoSYFWNgrIsvCCQod0xei6
         MlPSyV3iRstLETHr3U2InWZphQQXXCVU4Xzb2FBegSF7jLr2fYpCB+jDwgqIgph1oDdo
         /NuByhQL5AKtpx//j8doqLIcpZJ3k+/QAf5hcq1Ye+PCSc+U5Wtys0cq2UUIQY9qQU6C
         xbSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973954; x=1798578754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8RSfBHLhWxq5R37KsMrcZjaYc/jax790rzYm+pOr/K4=;
        b=GGDCkkvxX7958n6bNH0bmNFTMW/nwH5EKlcuNbmamHPorfIAYzWAWdH0g2iP425HD5
         YRE0Pdp1AGlVc9ctQU6QXV/UW1JWNaL4Za31nsApPS6SQ65orY143ntaA3uOl/duV4Ew
         /55nT/p/trEaWrILMDKDtW1slwNPdtZm7DS01zc5EFjZe4ZCcoc/Ud/42sCiUoMwDS4U
         7Q7dPZPHF77fQ6aIqUuUS/WxrLovr8akvLZyovaZ15L7jCeBUCFLGcGiHMiwP5ju5Ibk
         BQtqWpGIFY4Zu+7W7CpnIOWhCP+IZbbd30IVoQHI8YMvrgUaWVcxUMEbNOCeXsSh7TMC
         OpJQ==
X-Gm-Message-State: AB4q+uGewCL7EgxEIzwiRXwBak8/uEhk/Sr1jYJxkzgfgxYApu364kCf
	DvXVH0qUNOyThPWlkVckJiEreP3rZ0RABJ6Urvl6PaYZvJZbVLTBgvw3UbFKIYZq
X-Gm-Gg: AZFdTZdGuOrjqVYD6Cn8PwQXYCorj5HTs3No6jPHHK8va8eMpeP3XfodAsKzLTEnw8G
	90iTCdu7WPR5FTGgbeyOOfBC4IdJQDbn3DyAr/L0Og4B8MT3NnOmLjYQioPMrIJO7W702Ah7zMl
	tlKWVovZQYU1Lx0X3LqRT0A2N4osOZhC6IVPmWIAi/VTb6hSzEd68p5EpWf0OSQLxl6QNhQmS52
	2NZ+UKPxKyyVJucT+BXY96zq05dZs3T7joETiCyxOoNXaOZZXs59r90d/EdtiuO+/XF9x31/v6g
	idnl3uxniVA2b/TE4CH44DXtKMW1x7wwRIRVO2p3QPBvtbRNeyAEs/JirF/WzHA6Xds0E1jSHFh
	qLl2l5V3TxjrPjQQE4h3GaAJrtbVCQRDUzAHYgc5f0JKJ07wWMELnz2mD6KRpE60Z0opjPbXdpo
	QgFQuJiZXX4Ed/qQ/sTA3IUpq90fx5Fdh1w6N+5H9YmenTAxQEkkHJ8I7zcWUyHFCF4um1RGUw7
	ZTUTudvU70vz7Ak5Xy4icBZWxxR25o4E0K0IY07je/y+X4wEklBlK1wdCoTfhcyVLGGYl8hLRC4
	jiQNplYodyPijjdRq4uSY17WdHC/sagp8hy3bnPjiYpOOBwo7A==
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr30166165ad.8.1797973954075;
        Tue, 22 Dec 2026 13:12:34 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm4808395ad.32.2026.12.22.13.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:12:33 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v3 2/5] fsmonitor: keep watch paths below a renamed directory up to date
Date: Wed, 23 Dec 2026 02:40:37 +0530
Message-ID: <20261222211040.159899-3-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222211040.159899-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261222211040.159899-1-agab0323@gmail.com>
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
2.56.1

