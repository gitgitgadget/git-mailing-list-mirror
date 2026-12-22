Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973962;
	b=jzqtDCZdqrq9TcUW3JU/x2IZIaAWVrJBABW/naewXw5SZkPRKhkLTXHa/TCcy8zkvv43
	 y5sE8XY+GSUoUfUnyzJrDzSE0y2KvXRpXmrcoOAibnDinkQxvcfIUHOio+rt30T17GgKn
	 nHDrIKoFFRZO8j/IlJFuZEkALBLh7vjLfe0PF9piErrkVpfdt3abcN2IbosDgP75o/EWD
	 5MAsPfTLrrdIRsiJ6gYlHE+PVN1Yog/PnJMn9BbtqUIdeDliOVkBFavlVPxpytMMU2hSC
	 0Jyi0UVwp6TDo4S1bNy9B3Ac1xZnR9ee9l3NscNayfK+OxbH8taUhSUlkVYNZ034FjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VoqBtO/9+NSaDz5hkfy2r+Wp18EkYoFaezjAjjsqrdw=;
	b=oreaxRqce7XwSi7MhXlZCJb69HwMYyFg0XnmI0akdtSwGSdMKI9cbhB1h1sKO94eeqZi
	 zWnZ95esvenZHkTqsLlPFlSud7YsSX/VC4hxF/XaRg3by8yTZXlMvQheGplOUGJBe8575
	 Fx9MT4MQ6SwheEn8+pyEmSc0As8KStYhPVFtX90f1gnnzpYzXp7k9L6d8s6IdUcLlfVPo
	 RAAi7BVtTcpYzcp0oO3eyjHnlQMlogQb9XeZYlvAz1eXH286B+QFFxEa3R2ll3w5t4mMi
	 yT2tk3lIM0IBMQtxjkhj1zpS/k54khBQ3oET5vAuaW374E3Cs06Dsl1KwL+flddXw+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVjL4hmx;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721CC606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVjL4hmx
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7656669f6so7472725ad.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 13:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973962; x=1798578762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VoqBtO/9+NSaDz5hkfy2r+Wp18EkYoFaezjAjjsqrdw=;
        b=IVjL4hmxmVWOaManCbNlx/DTKyLhkQxK7ljLbKt/dQ2J9uZST3jSCcx4yhPN76w+mG
         Wg6VSEZDuuPe8jsaaHnrK8qNSGpfTetOh7sdIgTr9eAdWh447bOnIx3HzX9wsA5de0wM
         fqczcm690/wQ1c/hCPnq8TTHoqtBuUuumTURj4YVJHzOaVYKQ2eId9u9DDio+eP9nrPi
         nCcmBrN2pJ2+XLfSxUBAOyg+CXqGdp7xmVUAzSlvJMgPGvBpOXG3dNYGfAn71GQtxUx5
         ecoOMZMgXLirvDF1trq1Csr53v12vMoi4McF0HIEnIkWZns5lpMXw5zgHUL8ZesXrQY2
         sIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973962; x=1798578762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VoqBtO/9+NSaDz5hkfy2r+Wp18EkYoFaezjAjjsqrdw=;
        b=0uxu4VdzO4uMkLoGSQPZayboKSHknCVYpxa6ACr06tyJd/LLoxinRe+KD9P5wlfjR1
         ByRlXD4MUxqFnI7r2FigcCuhoDuM5zTsTJX7p4gPucEBBdeDpOjWLYcBFe78FoKuDbi6
         m5glGXy+6kcJEwUkSWkDX/Wd82/v9/uhG+Ph+ScbZLGvbkgb52QgM68GssmKQ37h7/J6
         Hr+1jiHPGewaLKAP/PIoK7IdLJf+uwBxjNRhMCe+WE0MLDKXVUxZR0a2W0mGmqwJKt8w
         opOMhRcgmDEfopgpuK9UuOI/k5HnIoF2pZiDN8g4N73QHcAUMdrL1Ubf74lra3VaOV6p
         dGYg==
X-Gm-Message-State: AB4q+uG+SpMeA7GG40AHDYpN5AOPg85yoCLvk6qNgtYPckEYTCXL17ix
	HpVZEyW7ln2DaqiLeE1VYI2A8CXMuSWQwDZppN/n7CXiIB/4/vlcHV735cyFju8s
X-Gm-Gg: AZFdTZdPyZWDWiGpqRD2oRjoSyb/+SmRv1L7vyqoTLL0YcXQ7drB+QkhxTlS1+yH4QV
	tV/0ugzJ8Fnttbsk3huy6zAjf8HcTDCSE+zfKTWxeMwy1fDuET5IBuKGc0UAPJHEoKZ+DlMA/ms
	0dj7VryMkPtobkmmJ87bACiSDQbtzX23J3Q4GQf4X7S2ysWko32E/PycBXPZX8q0v5MnSDE8wca
	HOTcqvMpUTo77xeHkl7dmrFs5Jn7mudFjh+zCykWum27ecbDZiPS285o5yxr8GfZZEegnXY1O93
	VNqIvJ2uDxzaULCN6fNHXg0Q+YT5E1A4j/aSV86u9wyF2Moh4P3fE5c03smlrsP/lkHfeK2P+t5
	yCm96cfeaMF5ql+EH6voz6li3Y4D/2lhKQOu+px46vejisNGYaHwa4fPiTkK3QHUfCUGgghskHg
	zMCafsyGJZCfxzlvFQRDjXYRZ1pB2t50b6ZK+VN2Nk9y4XRA49WvV6WJmGJEDPCTNQOTU66TRqm
	pfd/OHEXu7U4sp5KT/7luGF51FQWPnZ/UT8wXE0Jea6acfXr/F2FIad5hvhZNdUwIeMLPHtp2fr
	udoqAdZmJk+HxEJ2PMxQ0QteyMrtgEYW2bf+XdX42c+KLQlCQo4SlyHkxZkwE3QQ5j9TR/o=
X-Received: by 2002:a17:902:ce82:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f7723f1e87mr29036065ad.67.1797973961751;
        Tue, 22 Dec 2026 13:12:41 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm4808395ad.32.2026.12.22.13.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:12:41 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v3 4/5] fsmonitor: stop when a renamed directory cannot be watched on Linux
Date: Wed, 23 Dec 2026 02:40:39 +0530
Message-ID: <20261222211040.159899-5-agab0323@gmail.com>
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

When a directory is renamed within the worktree, or moved into it from
outside, rename_dir() adds a watch for its new path. If that fails, for
example because the inotify watch limit is reached, it only writes a
trace message and the listener carries on. The directory is then not
watched, and changes in it are silently missed.

A new directory that cannot be watched makes the listener shut down
instead, so that clients fall back to a full scan. The same happens for
a subdirectory of a renamed directory, as register_inotify() runs right
after rename_dir(). Only the renamed directory itself is left out. Treat
it the same way: return the error from rename_dir(), and set
SHUTDOWN_ERROR in its caller.

A test for this has to hit the watch limit, but all processes of a user
share it. So run just the daemon in a user namespace, which has a limit
of its own since Linux 4.11, and set that to 0 once the daemon is up.
The watches it already has keep working, and new ones fail. The tests
are skipped where this is not possible.

Suggested-by: Nicolas Riebesel <nicolas@adamatec.com>
Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 compat/fsmonitor/fsm-listen-linux.c | 21 ++++++++++----
 t/t7527-builtin-fsmonitor.sh        | 43 +++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 5 deletions(-)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index 8a76696954..e22d8e82a5 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -296,12 +296,15 @@ static void add_dir_rename(uint32_t cookie, const char *path,
  *
  * Once an IN_MOVED_TO event is received, lookup the rename tracking information
  * via the event cookie and use this information to update the watch.
+ *
+ * Returns -1 if the directory cannot be watched under its new path.
  */
-static void rename_dir(uint32_t cookie, const char *path,
-		       struct fsm_listen_data *data)
+static int rename_dir(uint32_t cookie, const char *path,
+		      struct fsm_listen_data *data)
 {
 	struct rename_entry rek, *re;
 	struct watch_entry k, *w;
+	int ret = 0;
 
 	/* lookup a pending rename to match */
 	rek.cookie = cookie;
@@ -314,10 +317,12 @@ static void rename_dir(uint32_t cookie, const char *path,
 		if (w) {
 			w->cookie = 0; /* rename handled */
 			remove_watch(w, data);
-			if (add_watch(path, data))
+			if (add_watch(path, data)) {
 				trace_printf_key(&trace_fsmonitor,
 						 "failed to add watch for renamed dir '%s'",
 						 path);
+				ret = -1;
+			}
 		} else {
 			/* Directory was moved out of watch tree */
 			trace_printf_key(&trace_fsmonitor,
@@ -329,10 +334,13 @@ static void rename_dir(uint32_t cookie, const char *path,
 		/* Directory was moved from outside the watch tree */
 		trace_printf_key(&trace_fsmonitor,
 				 "no matching cookie for rename to '%s'", path);
-		if (add_watch(path, data))
+		if (add_watch(path, data)) {
 			trace_printf_key(&trace_fsmonitor,
 					 "failed to add watch for '%s'", path);
+			ret = -1;
+		}
 	}
+	return ret;
 }
 
 /*
@@ -629,7 +637,10 @@ static int process_event(const char *path,
 
 		/* received IN_MOVE_TO, update watch to reflect new path */
 		if (em_rename_dir_to(event->mask)) {
-			rename_dir(event->cookie, path, state->listen_data);
+			if (rename_dir(event->cookie, path, state->listen_data)) {
+				state->listen_data->shutdown = SHUTDOWN_ERROR;
+				goto done;
+			}
 			if (register_inotify(path, state, *batch)) {
 				state->listen_data->shutdown = SHUTDOWN_ERROR;
 				goto done;
diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
index f1c37fd18c..fc453ecc72 100755
--- a/t/t7527-builtin-fsmonitor.sh
+++ b/t/t7527-builtin-fsmonitor.sh
@@ -1519,4 +1519,47 @@ test_expect_success 'edits in a directory moved in from outside are seen' '
 	check_fsmonitor_status into
 '
 
+# Since Linux 4.11, each user namespace has its own inotify limits.
+test_lazy_prereq USERNS_INOTIFY_LIMIT '
+	unshare -Ur sh -c "echo 0 >/proc/sys/user/max_inotify_watches"
+'
+
+# Restart the daemon in its own user namespace, where any new watch fails.
+forbid_new_watches () {
+	git -C "$1" fsmonitor--daemon stop &&
+	unshare -Ur sh -c '
+		git -C "$1" fsmonitor--daemon start &&
+		echo 0 >/proc/sys/user/max_inotify_watches
+	' sh "$1"
+}
+
+# No subdirectories here: failing to watch one of those stops the daemon, too.
+test_expect_success USERNS_INOTIFY_LIMIT 'renamed directory that cannot be watched' '
+	test_when_finished "stop_daemon_delete_repo nowatch" &&
+	start_watching nowatch old &&
+	forbid_new_watches nowatch &&
+	mv nowatch/old nowatch/new &&
+	git -C nowatch add . &&
+	git -C nowatch commit -q -m rename &&
+	echo b >>nowatch/new/file &&
+	git -C nowatch status --porcelain >actual &&
+	echo " M new/file" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success USERNS_INOTIFY_LIMIT 'moved-in directory that cannot be watched' '
+	test_when_finished "stop_daemon_delete_repo nowatch && rm -rf outside" &&
+	start_watching nowatch &&
+	mkdir -p outside/pkg &&
+	echo a >outside/pkg/file &&
+	forbid_new_watches nowatch &&
+	mv outside/pkg nowatch/pkg &&
+	git -C nowatch add pkg &&
+	git -C nowatch commit -q -m add &&
+	echo b >>nowatch/pkg/file &&
+	git -C nowatch status --porcelain >actual &&
+	echo " M pkg/file" >expect &&
+	test_cmp expect actual
+'
+
 test_done
-- 
2.56.1

