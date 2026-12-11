Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009249;
	b=CAW5BlAr3y2U91Od9KeI73OUHt7Dz/WtYZvejbe9mHoJ7NzdKX6S9E8doXZrK3huwQmd
	 TrELrRYMhuL8ooSFG7OjeBbDkTMHK4z6kmesIofXmgkhOZ9iWQ+GdEXTNAu8ejUpDVj/J
	 VTsIRv3SiOs8Mxl4e7w/PVLEp3rhp9XBUNfRMMbEsBOAxECq+38ziBd1TEIMYpyDbjx9U
	 Txft1DalL3tsDDabYH/1VH7q/LQ2T4veIpfMCwhIxmr7w/3MVw3eikHUcRizMOCwPjboT
	 99r2+p6PRUZGMtXLV16s4VyKcc1ptBGdB2dl74+pZag9vIxbcqKkgpZE+MDa3t3nesA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=p9LqLz1NCTejpizFr9URmM+F9HFawTjEAQd2jBOe5Jo=;
	b=woukZuTtdXS8xWDkfFvqWjca8RfN+JtcrxHZkboxNI0Qc/I1CJJ3yi0rbeTsKNKLS4WD
	 NnQURlOmUg+Leb11XRQR900ZCfsW/Vq9uFO/0UDiFruzt/aCZQgzD40Q7+wOCGaz/h/iS
	 VCnEeB0NHOPfBHvHD01JTM5GDKM5czqYgAca+X6cnkTlxaZJBYGj4mfQXIbovbcHqdp+A
	 XHVI6ky5yXqtG8+j3se/YRcCq+s3kG8wQNTAP7tEpls2g7AXKejV1kEnWA50cqcoCh6FK
	 zpzKbnTiJjlHPGPyfgnUiAoNpBhAAsiwwUwSJ5AsapOpJz9P8BNL5Z6UYq6ZmiE1a5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adq8b1Lg;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B22A606A6AE
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B22A606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adq8b1Lg
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389b2887035so1216507eec.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 09:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009248; x=1797614048; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p9LqLz1NCTejpizFr9URmM+F9HFawTjEAQd2jBOe5Jo=;
        b=Adq8b1LgEYy2T8F6uLrACN+vR2RKURe+T+cnuA7jejjslitf2wko25BGZoqvdq7qGe
         NA+C6pb2tVjvAP6tCvSY77yrgPFKPvtLwhu5Jc3MDrKQYgc68yuChOj/0jewxiinxbvI
         ZJeG3jy4sD7nwdBlKCYuL4Y07aC/arCL3R2Qic216r+Bc1XCZIyIzLPod5Qtu13CjZ9T
         GlnmfznOBYLRG1pqraxhIHdEfCYWK4/LcddhlnfBA2Da1jj+iRBEuak2FkI8xqrhLdzx
         d9G51Q7UxTy/atLiaEiUP3kkj18ado9JTOVNuZsO2LccUsXZnIC4gQgzrWlZW2b5xIBf
         VxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009248; x=1797614048;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9LqLz1NCTejpizFr9URmM+F9HFawTjEAQd2jBOe5Jo=;
        b=IWUe10+0aLgcsNG9RE4ghX24fxPzAamrKsFXuMQP6VGnF1I6lQNPluD2eQiJtWOeqt
         ijOEh71fBn5AKtqiMyHJgOlFLZjYG7bTUlrkZiBB2ZHtngDtnNoOfC3Hzw8pXoGM9LW+
         1zfTSUn2I7/GMmPBh551Z2SQkA25gXQ+o6ou7m5SzKum9oF80ROF1qQzzV99PqDUud0c
         UdSmmm2xiX+TO5WXiIsMG49M2FAgWCxHmaTWhGrVciYJ1GAiB+7cYfFwHvLiM6GfL011
         KdJE9WWX4bM/+eF/r38oF9lxlsOaIZ4mXE8XaYNsHWkIE9jZ4ykk/nWp5l0HxAhIKrtJ
         rsyg==
X-Gm-Message-State: AB4q+uEJZl58NlkSwuCCXwYjazVr/VEsgtoZfRuHEG4ydhP/AdLZWGHA
	RSZeWJILbPcR2SxxR8zmcJjNH5qkvbBXKDaQzdQF1wepvFtsJMhI1+0dggZQHsp1
X-Gm-Gg: AZFdTZe5SEY/vr4OQmaar6oeGMrcfdUDvWfuMsAOwjBx8JVeadjg9hupmM0QRGQgt+R
	T6B64tThuJtw6WVtMdmp/wXsbKISsPKSEGjDumhCxfq0U0p5OqyVZ2u0FrvKDoW67cf/Bj+yDp8
	PU3Cgbil+dkvIsFQP8MdeSgzvdlgm9h5bI6XEcbUOC94BezCnAkMaslZ9YRfhYBmQYwKCe36f+E
	mB75vP8vLWPwY54p8SOji2bpYEZMI1Dxlmml/SvZhUemUlvevMDm6O7YUays6QbKjNoigmuOUJC
	1ZXd+QM327mZtrzz2Vk3Wn80oBsLVuNiAtOjdVYoeo2+Rr1aV1rm3h9pj740iT85PFmiLYIvH+n
	O71/XxvpJXZY3+18wBO67CKoaLw3AVeBa0AIAfWiyRaUuHCj4CB3qyHipiyubzUkxmlLuPbnNlM
	TgUrbJHO9PEugPUqc6VTEfKaKX1glJc907Z6pzvOlNcZzdx+VkN3CtWuoC3D0g/AMNh1qoEY5Gq
	D5sPsoXhHgdeXmD21o2vef7NkIQGcNGGWbnYRFOopbacfZ7/WCMsNS5yfWuigylK3mpNm9oMu3Q
	Dt/CpdhslteOIhza85pM9rGQrgEnNUg=
X-Received: by 2002:a05:7300:7247:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389e3639ca5mr3551749eec.24.1797009248211;
        Fri, 11 Dec 2026 09:14:08 -0800 (PST)
Received: from [127.0.0.1] ([20.163.60.217])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77670b2sm9168567eec.10.2026.12.11.09.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:14:07 -0800 (PST)
Message-Id: <b5b43cbb62892e3fda2e26feb424a6e6812ffe0f.1797009244.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
References: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
From: "Ju Liu via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 17:14:04 +0000
Subject: [PATCH 2/2] fsmonitor: stop interning Linux watch paths with
 strintern()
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

add_watch() in the Linux inotify backend interns every watched directory
path with strintern() (even before checking whether inotify_add_watch()
succeeded) and remove_watch() leaves the interned strings in hashmap.c's
process-global static pool forever.  In worktrees that repeatedly create
and remove uniquely named directories (such as build fingerprints or
temporary test directories), these strings accumulate unboundedly for
the lifetime of the daemon.

Heap-allocate the directory path once after inotify_add_watch() succeeds
for the watches/revwatches pair and free it in remove_watch().  Give
pending rename_entry records their own xstrdup() copy, freed in
rename_dir() and fsm_listen__dtor(), and pass lookup strings via
hashmap's keydata parameter to revwatches_entry_cmp().

Signed-off-by: Ju Liu <ju.liu@shopify.com>
---
 compat/fsmonitor/fsm-listen-linux.c | 45 +++++++++++++++++------------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index e3dca14b62..75132c093d 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -30,14 +30,14 @@ struct watch_entry {
 	struct hashmap_entry ent;
 	int wd;
 	uint32_t cookie;
-	const char *dir;
+	char *dir;
 };
 
 struct rename_entry {
 	struct hashmap_entry ent;
 	time_t whence;
 	uint32_t cookie;
-	const char *dir;
+	char *dir;
 };
 
 struct fsm_listen_data {
@@ -63,13 +63,13 @@ static int watch_entry_cmp(const void *cmp_data UNUSED,
 static int revwatches_entry_cmp(const void *cmp_data UNUSED,
 				const struct hashmap_entry *eptr,
 				const struct hashmap_entry *entry_or_key,
-				const void *keydata UNUSED)
+				const void *keydata)
 {
 	const struct watch_entry *e1, *e2;
 
 	e1 = container_of(eptr, const struct watch_entry, ent);
 	e2 = container_of(entry_or_key, const struct watch_entry, ent);
-	return strcmp(e1->dir, e2->dir);
+	return strcmp(e1->dir, keydata ? keydata : e2->dir);
 }
 
 static int rename_entry_cmp(const void *cmp_data UNUSED,
@@ -90,11 +90,11 @@ static int rename_entry_cmp(const void *cmp_data UNUSED,
  */
 static int add_watch(const char *path, struct fsm_listen_data *data)
 {
-	const char *interned = strintern(path);
+	char *dir;
 	struct watch_entry *w1, *w2;
 
 	/* add the inotify watch, don't allow watches to be modified */
-	int wd = inotify_add_watch(data->fd_inotify, interned,
+	int wd = inotify_add_watch(data->fd_inotify, path,
 				   (IN_ALL_EVENTS | IN_ONLYDIR | IN_MASK_CREATE)
 				    ^ IN_ACCESS ^ IN_CLOSE ^ IN_OPEN);
 	if (wd < 0) {
@@ -105,20 +105,22 @@ static int add_watch(const char *path, struct fsm_listen_data *data)
 		if (errno == ENOSPC)
 			return error(_("inotify watch limit reached; "
 				       "increase fs.inotify.max_user_watches"));
-		return error_errno(_("inotify_add_watch('%s') failed"), interned);
+		return error_errno(_("inotify_add_watch('%s') failed"), path);
 	}
 
+	dir = xstrdup(path);
+
 	/* add watch descriptor -> directory mapping */
 	CALLOC_ARRAY(w1, 1);
 	w1->wd = wd;
-	w1->dir = interned;
+	w1->dir = dir;
 	hashmap_entry_init(&w1->ent, memhash(&w1->wd, sizeof(int)));
 	hashmap_add(&data->watches, &w1->ent);
 
 	/* add directory -> watch descriptor mapping */
 	CALLOC_ARRAY(w2, 1);
 	w2->wd = wd;
-	w2->dir = interned;
+	w2->dir = dir;
 	hashmap_entry_init(&w2->ent, strhash(w2->dir));
 	hashmap_add(&data->revwatches, &w2->ent);
 
@@ -146,13 +148,14 @@ static void remove_watch(struct watch_entry *w, struct fsm_listen_data *data)
 	if (w1->cookie)
 		BUG("removing watch for '%s' which has a pending rename", w1->dir);
 
-	k2.dir = w->dir;
-	hashmap_entry_init(&k2.ent, strhash(k2.dir));
-	w2 = hashmap_remove_entry(&data->revwatches, &k2, ent, NULL);
+	k2.dir = NULL;
+	hashmap_entry_init(&k2.ent, strhash(w->dir));
+	w2 = hashmap_remove_entry(&data->revwatches, &k2, ent, w->dir);
 	if (!w2)
 		BUG("double remove of reverse watch for '%s'", w->dir);
 
-	/* w1->dir and w2->dir are interned strings, we don't own them */
+	/* w1->dir and w2->dir share one heap allocation owned by the pair */
+	free(w1->dir);
 	free(w1);
 	free(w2);
 }
@@ -197,9 +200,9 @@ static void add_dir_rename(uint32_t cookie, const char *path,
 	struct rename_entry *re;
 
 	/* lookup the watch descriptor for the given path */
-	k.dir = path;
+	k.dir = NULL;
 	hashmap_entry_init(&k.ent, strhash(path));
-	w = hashmap_get_entry(&data->revwatches, &k, ent, NULL);
+	w = hashmap_get_entry(&data->revwatches, &k, ent, path);
 	if (!w) {
 		/*
 		 * This can happen in rare cases where the directory was
@@ -214,7 +217,7 @@ static void add_dir_rename(uint32_t cookie, const char *path,
 
 	/* add the pending rename to match against later */
 	CALLOC_ARRAY(re, 1);
-	re->dir = w->dir;
+	re->dir = xstrdup(w->dir);
 	re->cookie = w->cookie;
 	re->whence = time(NULL);
 	hashmap_entry_init(&re->ent, memhash(&re->cookie, sizeof(uint32_t)));
@@ -238,9 +241,9 @@ static void rename_dir(uint32_t cookie, const char *path,
 	hashmap_entry_init(&rek.ent, memhash(&rek.cookie, sizeof(uint32_t)));
 	re = hashmap_get_entry(&data->renames, &rek, ent, NULL);
 	if (re) {
-		k.dir = re->dir;
-		hashmap_entry_init(&k.ent, strhash(k.dir));
-		w = hashmap_get_entry(&data->revwatches, &k, ent, NULL);
+		k.dir = NULL;
+		hashmap_entry_init(&k.ent, strhash(re->dir));
+		w = hashmap_get_entry(&data->revwatches, &k, ent, re->dir);
 		if (w) {
 			w->cookie = 0; /* rename handled */
 			remove_watch(w, data);
@@ -254,6 +257,7 @@ static void rename_dir(uint32_t cookie, const char *path,
 					 "no matching watch for rename to '%s'", path);
 		}
 		hashmap_remove_entry(&data->renames, &rek, ent, NULL);
+		free(re->dir);
 		free(re);
 	} else {
 		/* Directory was moved from outside the watch tree */
@@ -447,6 +451,7 @@ void fsm_listen__dtor(struct fsmonitor_daemon_state *state)
 	struct fsm_listen_data *data;
 	struct hashmap_iter iter;
 	struct watch_entry *w;
+	struct rename_entry *re;
 	struct watch_entry **to_remove;
 	size_t nr_to_remove = 0, alloc_to_remove = 0;
 	size_t i;
@@ -478,6 +483,8 @@ void fsm_listen__dtor(struct fsmonitor_daemon_state *state)
 
 	hashmap_clear(&data->revwatches); /* remove_watch freed the entries */
 
+	hashmap_for_each_entry(&data->renames, &iter, re, ent)
+		free(re->dir);
 	hashmap_clear_and_free(&data->renames, struct rename_entry, ent);
 
 	FREE_AND_NULL(state->listen_data);
-- 
gitgitgadget
