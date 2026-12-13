Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165934;
	b=YFL7I6l4N4R4RqQp2z8c34rnqlaFxN1WHXsI/JSu9sjAb0ZAvyKCYvFIyVkPvSUJKRy8
	 nLrzeecxhOmmtk+HWR7w4IsWQZgIsvi2JWJxcQlfMiuDCR1rlK6pbrW1l6nhMBYUGxJUX
	 Yk4urJw+WVY2UmK7eVKeyPMHZAI3pxfBtiJtyVXULFZ7jJlAecLu1tv3Il1eGsYIShY38
	 Qaw+Cr87GkIcPWy49LPLV00n/ElmIdBA0UYB3gMZMwO0FL+UTMygTmqsavyZ31NpnPIF5
	 U8LlyFl3GXlzX41uhsaOxJDoB6QC16GCxRofeTXHPlTkh61cyqBuYu6X/0WSygp4tvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=nakcG0yhj7AUg9GithGjf0EFktRO28kYhIAorI2mojA=;
	b=jQLbcwQiD7psGEA9Jhg68Rvyr/lQj6kpz1104ldntH74yEIQwE4rv/8aJSmQklJIQuyB
	 Ps8i4yZF4KCLkJIG/cthc3a+z8Maa45QHj+j+I3+9h1S8IC09M3rmtAtakLVxZQDSMnZp
	 IcRsyq/pKzxnTrVSi5pgDQwCF2JD4nl12SOroZUU7TQAB2+aUYWW2VoUrmwJyRCqRa2qU
	 mgw1/o2ACRjwaC3F9tnuigLRlD+VpmydbOq8IjetqrAQnUXc1ByYmSrH4FxnzLpf+2rw8
	 2L2GlAKYKLftr1WbkDqVAGOIaTDMIKZ3TMYIZZwh3BwWoOnaFsq1+I0Z+NKQTFz3dHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jq/myLmh";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA89A606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 12:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA89A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jq/myLmh
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71bec1453ddso2761455eaf.1
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 04:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165932; x=1797770732; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nakcG0yhj7AUg9GithGjf0EFktRO28kYhIAorI2mojA=;
        b=Jq/myLmhB1PaZqJ0Wdkhrsn/Ut1cYoMtL1KV3Lzu+DF+1inmKv7xIR9Q12Jed++ccn
         B/9yzDTK72HsdTXb7C9DWHaN0HNTQJI9DU5piVvyBJL4QxheXyXbJZr3nPtXB6t2pKb8
         6G6grLjM83K1ymuwBTPLbdGfTEUN07BHrn6gk3OYtE9G7IELakgQ1D85QkvsyQfFflZY
         fOD2fVjy6N324F895bNWZ86/6mhFaHJ9ZcbPf6iRxX9a2JFYdleJAku1fLCCOo1pOw6x
         Za9ANdZl/5ad+3YQFOL2feylOu0JwYyAJqmYf7K+hQc5ldkwuXO5j8rZuMb1M2j3rp/U
         MZrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165932; x=1797770732;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nakcG0yhj7AUg9GithGjf0EFktRO28kYhIAorI2mojA=;
        b=whp7LRlWnF/NYQDVwcDBSWAzotMbgUwRusWWkRN8zf3rpVZfh6IcNvoTY2P8W6J+QN
         dten0AoGJynfY6G8W6Rbd6ySBXVmMxJAKeY3YqUfp/1av3pJedV2g5lIyS/spf0fdQCN
         4d39U3W9PU1zlkvk1uIV+IG/Bn1yl+BQN3yrAWQEH5AESJ/YXd7HWrOhDISGU3rmyQ60
         lCDD1+0pVSEz7ouJkYbMd3HFS/6lPFILwqQ4Ch95tOidhzSf8ALr3ugXqG4PCTR7WG0h
         f5aTSgoCBP/fgHzvPmuvEB5EeEubtyaD1ZVmbAttpVI4qRH2xapKTnCHSz6h/50R8tcl
         ksGw==
X-Gm-Message-State: APuU4Z/B0CE9v/AM2PXEn1sc19iH30I9my0Q/5ohqdRJQTbLp2hIfOHq
	KMl/2RY7N+cgjdnSRZGwdRnMvsLt5cJZ4OzvIobMLHAkdBH58iKQamgHVmokE4NI
X-Gm-Gg: AZFdTZfh0thY+2sJs1DuoFTJygE+t5LPLIPBiYuQkq7P3CexQIQ63tHXUIm9zy+z2Zk
	/sL1lJydpXEhoKa/dhpagIUKoBSZVZKrizg476M+yGxLEayTKE7p+lkZHoqEp/85WlCCFKzSrAp
	txqAGd4UyPxJwTPFnv/6ahPuKz3VlEkLbJ46oiGJktzppKQ2vvyjOmdhKcYTHZdA79/dzBxnCtX
	bmqcAYMKf/FvjZ5837PzfkpUbxWE8ik3Tj+hy6z6ZPNXLdz8zUgKNn4QgIay8oTgrOczz7MW0uA
	+mYYFuqJzhN+S5Vuz59Egz6bsWlN7NaVcTaR1k4qSTxjDT6q2TXjw98PSGDDFPo1sK7x+R5JDZa
	TbJ4c8y6ZMbE38FsubC3+zcUQBK5oQAcu04xXWp0C1lLNMielqycNpXN+2IgbCDdY9ib49x1cOq
	tjVzpmMktZINn0DdLuy45aeYPktyirhuyFzhasllV6z9wHKyHUB9vHrssWmd0YI9+rrMx+jtFn0
	ni60iNjEdOJ+35rJyoqvMnqoiLLW2MiUUYResP2xZOmBUonPx0htHZvi5yaKpyDxe9nQ9sbjd/M
	sDNI4d9zaHDyYbtrMQ1QiLlLOZ4CS6/g
X-Received: by 2002:a05:6820:1985:b0:71b:bfdb:92e8 with SMTP id 006d021491bc7-71c623620afmr3415309eaf.20.1797165932558;
        Sun, 13 Dec 2026 04:45:32 -0800 (PST)
Received: from [127.0.0.1] ([40.124.79.129])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5d96a552sm4827044eaf.2.2026.12.13.04.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:45:31 -0800 (PST)
Message-Id: <1366b07c863ae1ee0da1e1922535b95669241280.1797165922.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
References: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
From: "WENJIEQIU via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 13 Dec 2026 12:45:21 +0000
Subject: [PATCH 2/3] xfile: isolate test state and initialize pthread objects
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
Cc: Jeq <wenjieq2013@gmail.com>,
    WENJIEQIU <wenjieq2013@gmail.com>

From: WENJIEQIU <wenjieq2013@gmail.com>

Give the first-listing test a private HOME outside the checkout. This
keeps the default device location and unlock file predictable across
test runners while exercising the first-use behavior.

Initialize XFile's mutexes and condition variables at runtime. Sparse
rejects the plain integer null pointer in the platform's static mutex
initializer. Initialize state before starting workers or acknowledging
readiness, and clean up partially initialized state on error.

Signed-off-by: WENJIEQIU <wenjieq2013@gmail.com>
---
 t/t7529-xfile.sh |  7 +++---
 xfile/xfhub.c    | 13 +++++++---
 xfile/xfpeer.c   | 63 +++++++++++++++++++++++++++++++++---------------
 xfile/xfrange.c  |  8 +++---
 xfile/xfrate.c   | 12 +++++++--
 xfile/xfrelay.c  | 23 ++++++++++++++++--
 6 files changed, 91 insertions(+), 35 deletions(-)

diff --git a/t/t7529-xfile.sh b/t/t7529-xfile.sh
index 0087dd749e..32748c4358 100755
--- a/t/t7529-xfile.sh
+++ b/t/t7529-xfile.sh
@@ -26,11 +26,12 @@ test_expect_success !MINGW 'builtin dispatch and first local listing' '
 	git --list-cmds=builtins >builtins &&
 	test_grep "^xfile$" builtins &&
 	git init r &&
+	mkdir -m 700 xfile-home &&
 	echo "[]" >expect &&
-	git -C r xfile list --json >actual &&
+	HOME="$TRASH_DIRECTORY/xfile-home" git -C r xfile list --json >actual &&
 	test_cmp expect actual &&
-	test_path_is_file "$HOME/.local/state/git-xfile/identity" &&
-	test_path_is_file "$HOME/.xfile-device-unlock"
+	test_path_is_file xfile-home/.local/state/git-xfile/identity &&
+	test_path_is_file xfile-home/.xfile-device-unlock
 '
 
 test_expect_success !MINGW 'private local entry does not affect any Git ref or object' '
diff --git a/xfile/xfhub.c b/xfile/xfhub.c
index 5b3ceb7487..add0c43356 100644
--- a/xfile/xfhub.c
+++ b/xfile/xfhub.c
@@ -546,7 +546,6 @@ int xh_run(const char *listen, const unsigned char server_secret[32],
 #ifndef NO_PTHREADS
 	struct hub h = {
 		.secret = server_secret, .verifier = verifier, .workspace = workspace,
-		.lock = PTHREAD_MUTEX_INITIALIZER, .drained = PTHREAD_COND_INITIALIZER
 	};
 	pthread_attr_t attr;
 	int fd, rc = 7;
@@ -555,8 +554,12 @@ int xh_run(const char *listen, const unsigned char server_secret[32],
 	fd = xp_socket_open(listen, 1);
 	if (fd < 0)
 		return 5;
-	if (pthread_attr_init(&attr))
+	if (pthread_mutex_init(&h.lock, NULL))
 		goto close_listener;
+	if (pthread_cond_init(&h.drained, NULL))
+		goto destroy_lock;
+	if (pthread_attr_init(&attr))
+		goto destroy_drained;
 	if (pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED))
 		goto destroy_attr;
 	for (;;) {
@@ -580,10 +583,12 @@ int xh_run(const char *listen, const unsigned char server_secret[32],
 	stop(&h);
 destroy_attr:
 	pthread_attr_destroy(&attr);
-close_listener:
-	close(fd);
+destroy_drained:
 	pthread_cond_destroy(&h.drained);
+destroy_lock:
 	pthread_mutex_destroy(&h.lock);
+close_listener:
+	close(fd);
 	xf_wipe(&h, sizeof(h));
 	return rc;
 #else
diff --git a/xfile/xfpeer.c b/xfile/xfpeer.c
index 93c1f4265c..f9bbdbb77c 100644
--- a/xfile/xfpeer.c
+++ b/xfile/xfpeer.c
@@ -575,6 +575,19 @@ static void *serve_client(void *opaque)
 #endif
 	return NULL;
 }
+#ifndef NO_PTHREADS
+static int init_listener_threads(struct listener_state *state)
+{
+	if (pthread_mutex_init(&state->lock, NULL))
+		return -1;
+	if (pthread_cond_init(&state->idle, NULL)) {
+		pthread_mutex_destroy(&state->lock);
+		return -1;
+	}
+	return 0;
+}
+#endif
+
 static void dispatch(struct listener_state *state, int fd)
 {
 	struct accepted *job = malloc(sizeof(*job));
@@ -610,9 +623,6 @@ int xp_serve(const struct xv_ctx *ctx, int prebound)
 	unsigned char sk[32], pk[32];
 	struct listener_state state = {
 		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk,
-#ifndef NO_PTHREADS
-		.lock = PTHREAD_MUTEX_INITIALIZER, .idle = PTHREAD_COND_INITIALIZER
-#endif
 	};
 	int listening = -1, lan_fd = -1, unix_lock = -1, relay, rc = xp_load_profile(&p);
 	if (rc || !ctx || strcmp(p.root, ctx->root))
@@ -641,6 +651,12 @@ int xp_serve(const struct xv_ctx *ctx, int prebound)
 		xf_wipe(sk, 32);
 		return 5;
 	}
+#ifndef NO_PTHREADS
+	if (init_listener_threads(&state)) {
+		rc = 7;
+		goto close_listener;
+	}
+#endif
 	for (;;) {
 		int fd = relay ? xp_relay_stream(p.listen, 1) : xp_lan_accept(listening, lan_fd, &p);
 		if (fd < 0) {
@@ -662,6 +678,7 @@ int xp_serve(const struct xv_ctx *ctx, int prebound)
 	pthread_mutex_unlock(&state.lock);
 	pthread_cond_destroy(&state.idle);
 	pthread_mutex_destroy(&state.lock);
+close_listener:
 #endif
 	if (lan_fd >= 0)
 		close(lan_fd);
@@ -702,9 +719,6 @@ int xp_link_serve(const struct xv_ctx *ctx, const struct xh_config *cfg, const c
 	uint16_t port = 0;
 	struct listener_state server = {
 		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk, .offers = offers, .offer_count = count,
-#ifndef NO_PTHREADS
-		.lock = PTHREAD_MUTEX_INITIALIZER, .idle = PTHREAD_COND_INITIALIZER
-#endif
 	};
 #ifndef NO_PTHREADS
 	struct direct_listener listener = { .server = &server, .fd = -1 };
@@ -715,6 +729,10 @@ int xp_link_serve(const struct xv_ctx *ctx, const struct xh_config *cfg, const c
 	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
 	xf_public(pk, sk);
 #ifndef NO_PTHREADS
+	if (init_listener_threads(&server)) {
+		xf_wipe(sk, sizeof(sk));
+		return 7;
+	}
 	if (!cfg->relay_only)
 		listener.fd = xp_link_listen(&port);
 	if (listener.fd >= 0 && pthread_create(&direct, NULL, accept_direct, &listener)) {
@@ -750,9 +768,6 @@ static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	struct listener_state state = {
 		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk, .offers = offers,
 		.offer_count = count, .allowed = allowed, .allow_arg = allow_arg,
-#ifndef NO_PTHREADS
-		.lock = PTHREAD_MUTEX_INITIALIZER, .idle = PTHREAD_COND_INITIALIZER
-#endif
 	};
 	int prefer_wan = 0, claimed = 0, rc = 0;
 	if (!cfg->git_routes || (count && !offers) || count > XV_PAIR_MAX || !secret) {
@@ -764,15 +779,25 @@ static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	memcpy(sk, secret, sizeof(sk));
 	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
 	xf_public(pk, sk);
+#ifndef NO_PTHREADS
+	if (init_listener_threads(&state)) {
+		fputs("xfile: cannot initialize XFile data worker synchronization\n", stderr);
+		if (ready_fd >= 0)
+			close(ready_fd);
+		xf_wipe(sk, sizeof(sk));
+		return 7;
+	}
+#endif
 	if (ready_fd >= 0) {
 		int listening;
 		ssize_t written;
 		int fd;
+
+		rc = 7;
 		if (route) {
 			fputs("xfile: reverse XFile data worker cannot acknowledge a direct listener\n", stderr);
 			close(ready_fd);
-			xf_wipe(sk, sizeof(sk));
-			return 7;
+			goto done;
 		}
 		/* xp_link_listen() already bound and listened on this socket.
 		 * Repeating listen preserves its port and confirms that the worker
@@ -786,8 +811,7 @@ static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 			fprintf(stderr, "xfile: cannot listen on XFile data socket: %s (errno %d)\n",
 				strerror(saved_errno), saved_errno);
 			close(ready_fd);
-			xf_wipe(sk, sizeof(sk));
-			return 7;
+			goto done;
 		}
 		/* Do not keep a caller's capture pipe or terminal open after ready.
 		 * Failures above remain visible even for a background publication. */
@@ -797,8 +821,7 @@ static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 			if (fd >= 0)
 				close(fd);
 			close(ready_fd);
-			xf_wipe(sk, sizeof(sk));
-			return 7;
+			goto done;
 		}
 		if (fd >= 0 && fd != STDERR_FILENO)
 			close(fd);
@@ -806,10 +829,9 @@ static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 			written = write(ready_fd, "R", 1);
 		} while (written < 0 && errno == EINTR);
 		close(ready_fd);
-		if (written != 1) {
-			xf_wipe(sk, sizeof(sk));
-			return 7;
-		}
+		if (written != 1)
+			goto done;
+		rc = 0;
 	}
 	for (;;) {
 		int fd;
@@ -879,6 +901,9 @@ static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	while (state.clients)
 		pthread_cond_wait(&state.idle, &state.lock);
 	pthread_mutex_unlock(&state.lock);
+#endif
+done:
+#ifndef NO_PTHREADS
 	pthread_cond_destroy(&state.idle);
 	pthread_mutex_destroy(&state.lock);
 #endif
diff --git a/xfile/xfrange.c b/xfile/xfrange.c
index f3e678e8f3..11630ecd10 100644
--- a/xfile/xfrange.c
+++ b/xfile/xfrange.c
@@ -374,11 +374,7 @@ static int open_map(struct transfer *t, const char *name)
 }
 int xp_range_fetch(struct xr_receive *r, int *discard)
 {
-	struct transfer t = { .r = r, .map = -1,
-#ifndef NO_PTHREADS
-		.bitmap_lock = PTHREAD_MUTEX_INITIALIZER
-#endif
-	};
+	struct transfer t = { .r = r, .map = -1 };
 	struct lane lanes[LANES] = { { .t = NULL } };
 	int rc, cache = -1;
 	unsigned i, n = 1;
@@ -396,6 +392,8 @@ int xp_range_fetch(struct xr_receive *r, int *discard)
 	memcpy(mapname, r->partname, 81);
 	memcpy(mapname + 81, ".bits", 6);
 #ifndef NO_PTHREADS
+	if (pthread_mutex_init(&t.bitmap_lock, NULL))
+		return 7;
 	/* Probe outside any paired stream. Old relays can pair just one
 	 * connection, including while a client waits for the grant below. */
 	if (!multiplex && r->max_lanes > 1 && r->item->bytes > RANGE_SIZE)
diff --git a/xfile/xfrate.c b/xfile/xfrate.c
index 44fe5d48f1..bf00206742 100644
--- a/xfile/xfrate.c
+++ b/xfile/xfrate.c
@@ -27,7 +27,14 @@ struct budget {
 };
 static struct budget budgets[XP_MAX_PEERS];
 #ifndef NO_PTHREADS
-static pthread_mutex_t budget_lock = PTHREAD_MUTEX_INITIALIZER;
+static pthread_mutex_t budget_lock;
+static pthread_once_t budget_once = PTHREAD_ONCE_INIT;
+static int budget_init_error;
+
+static void init_budget_lock(void)
+{
+	budget_init_error = pthread_mutex_init(&budget_lock, NULL);
+}
 #endif
 
 unsigned long long xr_clock_ms(void)
@@ -72,7 +79,8 @@ int xr_allow_list(const unsigned char peer[32])
 	if (!now)
 		return 0;
 #ifndef NO_PTHREADS
-	if (pthread_mutex_lock(&budget_lock))
+	if (pthread_once(&budget_once, init_budget_lock) || budget_init_error ||
+	    pthread_mutex_lock(&budget_lock))
 		return 0;
 #endif
 	ok = charge(peer, now);
diff --git a/xfile/xfrelay.c b/xfile/xfrelay.c
index 4bbfe7fe1c..07719c1724 100644
--- a/xfile/xfrelay.c
+++ b/xfile/xfrelay.c
@@ -265,8 +265,20 @@ struct relay_task {
 	int active;
 };
 static struct relay_task tasks[RELAY_CAPACITY];
-static pthread_mutex_t tasks_lock = PTHREAD_MUTEX_INITIALIZER;
-static pthread_cond_t drained = PTHREAD_COND_INITIALIZER;
+static pthread_mutex_t tasks_lock;
+static pthread_cond_t drained;
+static pthread_once_t tasks_once = PTHREAD_ONCE_INIT;
+static int tasks_init_error;
+
+static void init_tasks(void)
+{
+	tasks_init_error = pthread_mutex_init(&tasks_lock, NULL);
+	if (tasks_init_error)
+		return;
+	tasks_init_error = pthread_cond_init(&drained, NULL);
+	if (tasks_init_error)
+		pthread_mutex_destroy(&tasks_lock);
+}
 
 static void *pump_worker(void *arg)
 {
@@ -335,6 +347,13 @@ int xp_relay_run(const char *ep)
 		rc = 5;
 		goto done;
 	}
+#ifndef NO_PTHREADS
+	if (pthread_once(&tasks_once, init_tasks) || tasks_init_error) {
+		close(listener);
+		rc = 7;
+		goto done;
+	}
+#endif
 	for (;;) {
 		struct pollfd p = { listener, POLLIN, 0 };
 		int fd, role, r = poll(&p, 1, 1000);
-- 
gitgitgadget

