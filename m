Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985891;
	b=BlBr+u38t9efQAYPFMDvyDT4sx0krMYTIOvTS2kT66nZ62NQah0W2WTnPguxjX0xzhxT
	 Bx4FD0TRCWO9nAppTz5yysN8Gp8iUSvLKKrE03EdNYZzW9BgJAKUjz0Qc0bys0IaPuB/o
	 y4lazut1YyAf0HChuVV9NxupiGYr+4Jnhvlss9RXCV1XD2gJz7eu5wW7/Nxcu1D+Z0HHM
	 E2WaT4bWJtt8CnYxl8WFHb7sSYFua7dycTtsmPXH73/trxvvja6DcW3g7XzWsvbkdqAj7
	 JQSfTbiYy7QOxKeJqKpfIw1hWAh9PMmlUPvxHUN9748axvNADS6Yi5ILKfH+EY6h77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=L6GUxdexbyvdnxjk4bgrqEkbxhaDKjwopN0fFrG3ex0=;
	b=qZoO63oP3gLf/gvSeTzP2ms3leoN6Tm+LK4AUna2Ggtm8zgkGfLIUY7cLfuSRVg9ZToz
	 WcpXFeNWIh0JoqkGK6jmLCnDF70/KPWP3uyaFqKeKtWbNB6xzUFQGiQdgyuDjUW7jpB3U
	 ZfPeNBCPRNwWSRUl9YFy/a1/+SVsLnMHaVqOhL1IEvnr4WwyWhxz2sqkuG92IbUPPKY1v
	 arc1MGILX5Kwz/RaaoucHguN07tSqOQrvk4VEvCV8yf0kMifnnvggBMyCXIYPJI69xaTS
	 xPCCF+VpM3ILs7yx6z3QOodQL3j9RyPOw/+/D7CCU2/oyNXh14FeNLUYbuQHExQ8qYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aP/rkdUO";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A79606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aP/rkdUO
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad5f20016so448135eaf.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 02:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985890; x=1797590690; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L6GUxdexbyvdnxjk4bgrqEkbxhaDKjwopN0fFrG3ex0=;
        b=aP/rkdUOV6resyEXChC3eGxzNt7JIrVB6/+Gg3R75x7zsrKHgYB2YXwl251HfXsNof
         HeQrrHq04yGrfRQuMGaLwzuEY+K4Nw+Ssl5YEAxTRpAV+fM7uNXl7eDBvj+hdr9nhiPO
         mZeoDswe7rloerJOs18XDCPPaSzFinFtxXlEedQrkT2YDm91FrME8BUBlGwJIpwAXJtU
         j/pfvKwf9iciS7IkMfNSGj6Fh+e8ZJemE4/uGMatGndqHGUbxfZaFErvQS462mR7WwmA
         n/C8ZT8Y3jKTXIGIlYmpXsCBmW/9XxqH6yoawG1HXIdPVOoy4YUYdYHU0TMVALe0y9S9
         31QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985890; x=1797590690;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6GUxdexbyvdnxjk4bgrqEkbxhaDKjwopN0fFrG3ex0=;
        b=kiniO7jF12BQKbu/Kjq/XQTxpzENfhHSS58LTS21rEtlxOxYOhceP0RlI7BPyIG2Rz
         nP/gDevMkpZzY3fBtWQoLBtFQ/RWHkhqEwKN5VIqW6Yq8RLIO1dmllrhNfSBhNahcrvr
         1IhTbWmDW62HOXWkv2ECVuwPSzjrtua3wGWG5dGaFtJx4n4wsGcK+AY7GyWYeuD5gz+U
         zx2uhaZ7Tmgf/jlB2nTyEmQtyW6XIErkkpZUcc/1Vv9ZtYu38iOolGVh327CD2nlmPlX
         QWOX/b0WHg5/eDhWPoAnlB670pcKZ2SJpwW69r3EWQbyQlDVf+4bjvy9Kx1TUEDIcjO/
         6dFQ==
X-Gm-Message-State: APuU4Z9dskPVtLkQUkju2Sm3ScOs6l31CDPKpJ268LTjLCV8j9N67G3A
	oY7W5rjFIRswlvVJnB8O852OjRgEkq7wfU/zx3WUj9yE1QgfaRYbE9UD0AQUclOklZg=
X-Gm-Gg: AZFdTZfB7do2d7RIiDVuDsgHJm9DiJADuBJoviMMbkcWGLWn8BRC64LNb2Q2BD9Dm/H
	JelVb9WP9EvlY3NnFtCNVos+PBbcF0RmxFtMu1LOlkC/2yQKbqmkwdNOeizxHvQW5ItfeybBtL8
	BrfkrZaIjUTU8AINOK1MlGLz7e9m/bosEN9k5pVFMbRPncUxDJLm3sqNNTBgJXJax0n9Id4a8v0
	Yl9LkQVOZDCbNTQ+izUois0L0t7qyVHCd3QY1pac2HFitq4MVw1uy7LYg0QMMlBSd2ZKDVXe+EB
	RRMu8ejU0LAnHb8RBrLxFQbB88/zykGiCv+2mkCLO6N1lPF+EtynUynnobTuGNoqE3P+PU8Vzmi
	aHdpulV/9twUI8ma9IK5LcdwYqNSOZwaEIIBT3t7BqDj9WiR1tCsGOAmHoa46cROwfe1lBnyYTG
	sIraBNi0GSeZ88wsQJ5K1eZB9/gOYJMXmjK9GOpFD/HHwuBuCahStKreHb4kTk7MInDmuPDifYA
	Ed9/rgJUN6Lrs883sWqOi0tl5d/H8RAP8Giq+rKSpwg8jwiOBhXoAvzGQhwrhq3SyhtoFZbymbk
	l98V0bSHzONI3ScZ7aIcwBmVeA3bjXg=
X-Received: by 2002:a05:6820:991:b0:71a:f0dc:ed4 with SMTP id 006d021491bc7-71c4cf61b5dmr1621284eaf.55.1796985890328;
        Fri, 11 Dec 2026 02:44:50 -0800 (PST)
Received: from [127.0.0.1] ([20.29.63.128])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c502e5010sm1413739eaf.0.2026.12.11.02.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:44:48 -0800 (PST)
Message-Id: <pull.2357.git.1796985887390.gitgitgadget@gmail.com>
From: "James Sharpe via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 10:44:47 +0000
Subject: [PATCH] fsmonitor: update Linux watch paths after renames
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
Cc: James Sharpe <james.sharpe@datadoghq.com>,
    "james.sharpe" <james.sharpe@datadoghq.com>

From: "james.sharpe" <james.sharpe@datadoghq.com>

When a watched directory is renamed within the worktree, rename_dir()
replaces only that directory's watch. The watches on its descendants
still have paths under the old name.

The subsequent register_inotify() walk does not repair these paths.
add_watch() uses IN_MASK_CREATE, so inotify_add_watch() fails with EEXIST
for each already watched descendant inode. We treat that as success and
leave the cached paths unchanged. Later modifications and deletions are
therefore reported under the old prefix, causing clients to miss changes
at the new paths.

Replace the old prefix in every affected watch path while retaining the
existing inotify descriptors. Iterate the descriptor map, whose keys stay
unchanged, and remove and reinsert each reverse entry with its new path
hash. Keep the replacement paths interned, require a directory boundary
after the prefix, and update pending nested rename paths while preserving
their cookies.

Add a Linux regression test that advances the IPC token past a directory
rename before modifying and deleting files one and two levels below it.
Check that queries contain the new paths and no stale paths, leave a
similarly named sibling alone, and remove the renamed directories to
exercise reverse watch lookup.

Signed-off-by: james.sharpe <james.sharpe@datadoghq.com>
---
    fsmonitor: update Linux watch paths after renames

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2357%2Fjsharpe%2Ffsmonitor-linux-rename-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2357/jsharpe/fsmonitor-linux-rename-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2357

 compat/fsmonitor/fsm-listen-linux.c | 55 +++++++++++++++++++++++++----
 t/t7527-builtin-fsmonitor.sh        | 54 ++++++++++++++++++++++++++++
 2 files changed, 103 insertions(+), 6 deletions(-)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index e3dca14b62..aff23d5632 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -221,11 +221,58 @@ static void add_dir_rename(uint32_t cookie, const char *path,
 	hashmap_add(&data->renames, &re->ent);
 }
 
+/*
+ * Inotify watches follow inodes across renames. Update the cached paths for
+ * the whole subtree: add_watch() uses IN_MASK_CREATE, so it leaves existing
+ * watches untouched when inotify_add_watch() fails with EEXIST.
+ */
+static void update_watch_paths(const char *old_path, const char *new_path,
+			       struct fsm_listen_data *data)
+{
+	struct hashmap_iter iter;
+	struct watch_entry k, *w, *rw;
+	struct rename_entry *re;
+	struct strbuf path = STRBUF_INIT;
+	const char *suffix;
+
+	/* The descriptor map can be iterated because its keys do not change. */
+	hashmap_for_each_entry(&data->watches, &iter, w, ent) {
+		if (!skip_prefix(w->dir, old_path, &suffix) ||
+		    (*suffix && *suffix != '/'))
+			continue;
+
+		k.dir = w->dir;
+		hashmap_entry_init(&k.ent, strhash(k.dir));
+		rw = hashmap_remove_entry(&data->revwatches, &k, ent, NULL);
+		if (!rw)
+			BUG("missing reverse watch for '%s'", w->dir);
+
+		strbuf_reset(&path);
+		strbuf_addf(&path, "%s%s", new_path, suffix);
+		w->dir = strintern(path.buf);
+		rw->dir = w->dir;
+		hashmap_entry_init(&rw->ent, strhash(rw->dir));
+		hashmap_add(&data->revwatches, &rw->ent);
+	}
+
+	/* Keep pending nested renames associated with their relocated watches. */
+	hashmap_for_each_entry(&data->renames, &iter, re, ent) {
+		if (!skip_prefix(re->dir, old_path, &suffix) ||
+		    (*suffix && *suffix != '/'))
+			continue;
+
+		strbuf_reset(&path);
+		strbuf_addf(&path, "%s%s", new_path, suffix);
+		re->dir = strintern(path.buf);
+	}
+	strbuf_release(&path);
+}
+
 /*
  * Handle directory renames
  *
  * Once an IN_MOVED_TO event is received, lookup the rename tracking information
- * via the event cookie and use this information to update the watch.
+ * via the event cookie and use it to update the watches for the whole subtree.
  */
 static void rename_dir(uint32_t cookie, const char *path,
 		       struct fsm_listen_data *data)
@@ -243,11 +290,7 @@ static void rename_dir(uint32_t cookie, const char *path,
 		w = hashmap_get_entry(&data->revwatches, &k, ent, NULL);
 		if (w) {
 			w->cookie = 0; /* rename handled */
-			remove_watch(w, data);
-			if (add_watch(path, data))
-				trace_printf_key(&trace_fsmonitor,
-						 "failed to add watch for renamed dir '%s'",
-						 path);
+			update_watch_paths(re->dir, path, data);
 		} else {
 			/* Directory was moved out of watch tree */
 			trace_printf_key(&trace_fsmonitor,
diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
index 86195770e9..1dc75fe6ac 100755
--- a/t/t7527-builtin-fsmonitor.sh
+++ b/t/t7527-builtin-fsmonitor.sh
@@ -551,6 +551,60 @@ test_expect_success 'rename directory' '
 	retry_grep "^event: dirrenamed/*$"  .git/trace
 '
 
+test_lazy_prereq INOTIFY 'test "$FSMONITOR_DAEMON_BACKEND" = linux'
+
+test_expect_success INOTIFY 'changes below a renamed directory use the new path' '
+	test_when_finished "stop_daemon_delete_repo test_rename" &&
+
+	git init test_rename &&
+	mkdir -p test_rename/d/sub/deep test_rename/d-other/sub &&
+	echo x >test_rename/d/sub/f.txt &&
+	echo x >test_rename/d/sub/deep/f.txt &&
+	echo x >test_rename/d-other/sub/f.txt &&
+	start_daemon -C test_rename &&
+
+	test-tool -C test_rename fsmonitor-client query --token 0 >actual.raw &&
+	tr "\\000" "\\n" <actual.raw >actual &&
+	token=$(head -n 1 actual) &&
+
+	mv test_rename/d test_rename/d2 &&
+	test-tool -C test_rename fsmonitor-client query --token "$token" >actual.raw &&
+	tr "\\000" "\\n" <actual.raw >actual &&
+	test_grep "^d2/sub/f.txt$" actual &&
+	test_grep "^d2/sub/deep/f.txt$" actual &&
+	test_grep ! "^d/sub/" actual &&
+	token=$(head -n 1 actual) &&
+
+	# Advance the token past the rename so its recursive scan cannot
+	# hide stale watch paths in subsequent events.
+	echo y >>test_rename/d2/sub/f.txt &&
+	echo y >>test_rename/d2/sub/deep/f.txt &&
+	echo y >>test_rename/d-other/sub/f.txt &&
+	test-tool -C test_rename fsmonitor-client query --token "$token" >actual.raw &&
+	tr "\\000" "\\n" <actual.raw >actual &&
+	test_grep "^d2/sub/f.txt$" actual &&
+	test_grep "^d2/sub/deep/f.txt$" actual &&
+	test_grep "^d-other/sub/f.txt$" actual &&
+	test_grep ! "^d/sub/" actual &&
+	token=$(head -n 1 actual) &&
+
+	rm test_rename/d2/sub/f.txt test_rename/d2/sub/deep/f.txt &&
+	test-tool -C test_rename fsmonitor-client query --token "$token" >actual.raw &&
+	tr "\\000" "\\n" <actual.raw >actual &&
+	test_grep "^d2/sub/f.txt$" actual &&
+	test_grep "^d2/sub/deep/f.txt$" actual &&
+	test_grep ! "^d/sub/" actual &&
+	token=$(head -n 1 actual) &&
+
+	# Removing the relocated watches also exercises the reverse map.
+	rmdir test_rename/d2/sub/deep test_rename/d2/sub test_rename/d2 &&
+	test-tool -C test_rename fsmonitor-client query --token "$token" >actual.raw &&
+	tr "\\000" "\\n" <actual.raw >actual &&
+	test_grep "^d2/sub/deep$" actual &&
+	test_grep ! "^d/sub/" actual &&
+	test_grep ! "^/$" actual
+'
+
 test_expect_success 'file changes to directory' '
 	test_when_finished clean_up_repo_and_stop_daemon &&
 

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
