Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914531;
	b=BVl+5gi1dwnDt8fWjHpMXWf5yIYL8pgfTqZQ65zz5sG4gXcHTlYcqEWFRw213aWxBVXb
	 ekFE09LuUsDcmpGUzgN+agmvNv4ycZFh1vDAMcAlvIM+vv2+D4IseNmgpzlWtXZSlzp7Q
	 P6//lLZriC72VIW8zTmIQe84eMYwNEirbAkBXiQxYhySIuik5sw3wU2g1sL6nmqBpSXli
	 sK8EZ5ovwZf+06SY2/fGMKRhRh+YyhCoE4jMk/GyVoDOcJXKts26Mm1hP8mvo0YypJUGy
	 1Za4rRAo8jqoDYelpMWN4Xkg9BJZ/k+I9QGgk2PoKEAr/BolvPRUhuOEM+O7cgyfy/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hubO3C++FQB9fNTDrOqWsTWefkZEATrXIi+WV5ap450=;
	b=KX15B++BF7/+LeOdKKYaziWuxX2nX6RxGZwNBZ/7DwmJORpDoL1saIAq2xr7hv+xQEX5
	 IfG0oLvEoJLZrd8tSNoxA4dmZsyR5eIjIWQXDCghazAuY/6Kp7QdnpnsRg6lg5AyDhCxD
	 DmByAeCHLkbR0hpeVsKIMSyjO3yGZWrpJiKJps8kk/Oz1hL5Jgj8tkpiSmqNiSvIJ0vuf
	 4uJlXz/GMM3D65gyyH7xAfbPyr7d6KLosolMBAKlTmF4epD75eVQz2y+73cz9Bs9bn2X9
	 QRIheIyxChU9pRv1FV9Ne5uEvxjLR5niv94kxhTcxcCb2oVmWrXNSrcG7zeYbVlm13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AG1H4yfn;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5815C606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5815C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AG1H4yfn
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso2979720eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914530; x=1797519330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hubO3C++FQB9fNTDrOqWsTWefkZEATrXIi+WV5ap450=;
        b=AG1H4yfnGhK/+AbQLArrrXfvriBFaWuVXG3Il+wJUaYS+dxKgYSDoRuVV644vap3fk
         RMb7Y5qqMuwvb26U56l8sgvQeb5sYLW7ZIAsOF74t1ivEdUDvo/7huLLjT+Ji3g1QGbj
         1aJBwSuL9uvpHSPD5JBwTwJmGmtswrStxNc1wwCN/S4pHmVIyLBvVVO5XtJi8fUOGAB2
         FF+TErytrUixarv0V0XfsgWCwVwhmXbQ93FHVI3fAB1pjAHwmzm6Yp8enddNkpk9pw8X
         Jz5lHpFis1nG2TVQyEoOqv0EaJM42KTXgquxgMHGigibnFMoPfqPD4Hz1EaQ8Jn2+Bj/
         S0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914530; x=1797519330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hubO3C++FQB9fNTDrOqWsTWefkZEATrXIi+WV5ap450=;
        b=pp8ckNptIg1XAETj8gf4Hmyxtyo6IrMTFK1nK7t+4JU0a8PMhNx4OlwSH6BW/wSZlK
         yZVQHagzDVaO2vfNP0GVKWkQzmsb/JyhPEgC5xlpx+FZoHh0Zz61+8apludcAIBAoXSI
         GfRqg9e7EKZU8254PehsAWI1BcScrZz1km96FRwh+qYVf7d0O+RID9zbLESZlcBz42n7
         V/VpbJMol2SPS7gu7jEYd8LCyazl4CpklY85Q4aAFkJXxCDcVjqG4HgZ4YrTk8WtEYIP
         UWPDu8sfrRgM2dEgSAk2kSc+5MlUQTRlNrlkyUG3os2FWA8nfOmuQY9wdQp9QsX4wjGG
         a5Cw==
X-Gm-Message-State: AB4q+uE/E8NxRQymVrlHQ6+KnFXcx0kg3ZMLvma3bd9uRdL/XNOY7pDR
	A6rKNBcCia0pKZfSWPD6ARZXkvgsKZX223grZGWAW2Z/DXeRqHw+rJif7I0Syv+b
X-Gm-Gg: AZFdTZdQ6HoSxV7GeaVYkdoXGY2v/qeu4/Ggj8e4Cu1Sis/hRaoc6QV998LKnnxLSP+
	O8ljj8+PjvJvZ3TgMAq4SjYxMIs3FlcmCWZpn9NXQj/Ebkh377XpYsJA1SqVrwYM21t1GU1P6ni
	IiiVCAXReDI5Rq5FppAgYR6mQ55rcMQeTAM2ITH/mLwbgi3POon6rNm1rZPtxua9T3wDt3xOX9g
	EbdoPkFvg+pDlmQTZArj3trUnV3Ea+aoqSRz68J+RnjGxTHCgC1KFgZi3YbB4xh3LIJTik9+Ysa
	3a9pezt5U0y3q1shjRofhKtazolHeazj5zR6BQjvzFfWkmNIYXwmEwK736afp0GUSfYPmP4P9tj
	faYmkDjIRBft5aqIMLfQlDhNOft+b0CQm8fgMHsqX31MvYqeLZn/TKptHnnneJS7jePkQifDL/X
	Q6lFED5cGDfuw6o3MpfrJOqeBTnNj3LU6C4O/cFdqDeW49i8apHG6giPqMTiiO8pebpJpnIbG20
	mPIwEQ6NesHNEdPktPjqxmuX/7C978lrItEnkStE/jBWmrU5xHVViDdoIFDnqnm6C0fEjuw9QD2
	AQy2he7jOCSshaMrq1LzDtWEPvHC
X-Received: by 2002:a05:7300:ce85:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-389bc61eccbmr4775068eec.30.1796914530341;
        Thu, 10 Dec 2026 06:55:30 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm21835829eec.15.2026.12.10.06.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:30 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v2 4/5] fsmonitor: stop when a renamed directory cannot be watched on Linux
Date: Thu, 10 Dec 2026 20:24:53 +0530
Message-ID: <20261210145455.1460923-5-agab0323@gmail.com>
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

When the Linux listener sees a directory being renamed within the
worktree, or moved into it from outside (since the previous commit),
rename_dir() adds a watch for its new path. If that fails, it only
writes a trace message, and the listener goes on. The directory is then
not watched, and changes in it are silently missed.

A newly created directory that cannot be watched makes the listener
shut down with SHUTDOWN_ERROR instead, so that clients fall back to a
full scan. So does a failure for any subdirectory of a renamed
directory, as register_inotify() runs right after rename_dir(). Do the
same when the renamed directory itself cannot be watched: let
rename_dir() return the error, and set SHUTDOWN_ERROR in its caller.

This matters for errors like ENOSPC, when the inotify watch limit is
reached. There is no test: a directory that cannot be read already
fails in the opendir() of register_inotify(), and a test should not use
up the inotify watch limit, which all processes of the user share.

Suggested-by: Nicolas Riebesel <nicolas@adamatec.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 compat/fsmonitor/fsm-listen-linux.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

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
-- 
2.56.0

