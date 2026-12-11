Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000800;
	b=Cs1buFNn5d8fnBTNom9+AJBBOtbyBd0LZ7xILVsUwm45mL67gILPluBiuYPtR5n7R5RR
	 n2gOHnN2qInYG7QDXctIgRUz/tXZKlojD4T7LloUoFUhtk9ym43AqvFvCmi0AM9s6C+ah
	 YePv+DZHCPrtKJ+yVTStGSQCztLWIdyU9fwCsx32uszD6gkMqpBCNefdKHiZEnKmLzz2T
	 ZhCeXv1jtPTxOI/eAdefj2BHPFh49x1hl2NzXfAY6Z01Tg5E7rD6Yy2BjZKL727ZbQt0A
	 3q0899qxUr4t2IvWZF+qm6kfv3REveJSGY5Vfyx0ZTsHw4nTheCE8x739UV0D7d0TMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTolFnSVyXUz//+2JhRhUvMb/G6dJ2gCSCkcMJRVSDs=;
	b=rJnAKYt5vtJ+VSSoyLWrAg/bTMddxJSIwLn2JgcHGBTNvz3iPa4pAHE18hCDSYIltTQV
	 uZXNE6lYwB1AUTb/jpPO7TD74dw8TBAWv6XXSUP1Um1Bsb2em3O6ZTK+CoWiM/1Wb7VsA
	 SxuDBqImYk79xk7wqcVGIr/wJyV9a2nzR2bXwIHxfVOACD4tgz/PiVQ65oSyYn+9sJ9M/
	 vIuBvrppGaFm5T5CHve+IJqaH4tNm/M3/u+CiDhwPABRCD8gAm1FFIPclzeCp3SwVrx9k
	 DdPyfsqumCYOgsuyPAgHb1NbD+i6OWCF4Df+ILH/+rvcAbP1Y58sTSdtRAS7ARnMx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZSzi95n;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28A9606A325
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZSzi95n
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6186775e9.3
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000798; x=1797605598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTolFnSVyXUz//+2JhRhUvMb/G6dJ2gCSCkcMJRVSDs=;
        b=MZSzi95nkGB1BC1IygqgcKDmK0twFGEXU2I9cB/tYNo233mTsjFUpyMszbr71aL4jp
         cYELUr68HdeSBTUnHTj0meygLOuJTnoNArLXqcCJL0NIqxsLQfZQIZnLrqFySTnYUCYL
         9k32/OVZ1df1U/s+E+cAu9H0BlF1ZVhcgL8ZLVDWr9oiPQXMcedlW3XF8vDS0a+KUzUZ
         0SbNtNqxU2W6li48VZpO1BuZPcwLjqxP51agZN2Mqx+ZyZz/tl4gwxFufFCVDdDQ9wpR
         dWSMEUJWt8aOYB3MlcamWQAZw4kyx7kWaniy8kw8QFm9rI5tzEyJj2SAoLQEVwex4IzJ
         Ekqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000798; x=1797605598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTolFnSVyXUz//+2JhRhUvMb/G6dJ2gCSCkcMJRVSDs=;
        b=KsUFNmJaip+PxI4IZb1D3kZ6Ep1OKyB9sKS/i4w4HBMie6cLbE3H4hnjGaQ3vyBTyX
         SPpKJongvLvj2k3KFB+npPtqK+ZSXtgGV31g+6JJH2TgE9RuxwYAzq4OShSTZtH8CF8B
         rVwsK3Xe+xK9BbtvfRxQAlD/jAHMkHoGicqESwpF1J00Fhc0I3GocFOAfMljfLWVyFgR
         /63/tApwqegPrcdUN8PJOiicPCUjBvVZggAdzKdBlwegQOWex9H1RoV/PwNf0+YGGnWc
         u9wSR2tfTBM1V+7Q/98bK95JIvrAN4ze52TLUIGF0n4fOJ+LUCSof9+/YGMRi92n7/E3
         voug==
X-Gm-Message-State: APuU4Z/Mb50awZcri+T5pf/zzw7sg2qf6ZapzSUnXmMYOe0cbl/qs2on
	BnIXveUIYwuclY8IjI7jXFQ8RVth5+1+jXA2y5yIGxRGKUuptqR+8aU0C+0Y9g==
X-Gm-Gg: AZFdTZdibzhc1GmQaPjUquNJ2k5moWI5vA53ZoTMRaBiMLdqPF9nVYg0/wYsjrs9tAX
	bpOX8KT4DuhxjXiWDOd0lFoShj7E1aTjYjv0fR74do+J6RrBX/Zid6woaK467xaldzdfrDFxIy5
	RyO9CgYa5IboptqbJSZyq8Ma6nXoUMZIfaPwnBQVb2ZhVlta7t265M/O3un8pI3K40Wy2QDTDpA
	t6WQdycfx4TnEfKmmdWkSk4JjEmhMJcNIx2954S8MHz4nSBfKY0ZmlIdBu7slu+fSLNEeevf74d
	bv9HU1NnXqTaeSmu97h0l/ljjtR5rv75SCS8xZJ/69T0p0H3Ak0e/SyiVnFsXjA+73/Tc4P902q
	51REb1lAT64Laa/7j671AWA7prd9/Jdvg3xuF6Jk6Pvjom1PmeaIpLqLr2qyTuDFUdmo/sNn2ie
	HTmKHbgiUHVgCzXPpIbcjEnT4OiNsGxvYpG/NYG9npzAyPNrKhVymb48m0WmLktJItVvXggvEPi
	D3sdDSD48M3eg6DmxA3dPa6w0iBafg/fFBguvEvnvtBX4MyLxIm2KlD0XqvSz67gFj3HtYWjtU6
	k96Ny2a0GFQjyTht4q/EvbuLRMMeFHdSl+wSmKoscvq64+2zqJFzFcBJeMkQZnPJXWAEM4QZVax
	sIjnk5iLVhKKvjHYwZgxL2dfmhgiH0kmTa4ObmFtVtYkVvWmPtOOxVXVLozm16yp4/0Lfj4mdwJ
	cgPx9CaYFJhGphv9/Yitn+jp1+xvBqKR0hBWxwto4=
X-Received: by 2002:a05:600c:a46:b0:4bc:2e67:cad4 with SMTP id 5b1f17b1804b1-4bc2e67ce9dmr30448935e9.33.1797000798257;
        Fri, 11 Dec 2026 06:53:18 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:17 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Patrick Steinhardt <ps@pks.im>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v3 01/10] loose: store the hash algos in struct loose_object_map
Date: Fri, 11 Dec 2026 15:53:03 +0100
Message-ID: <20261211145301.1583113-13-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261211145301.1583113-12-christian.couder@gmail.com>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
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

In the following commits `struct loose_object_map` will be used more as
we are going to introduce new functions operating on it.

To prepare for that and to avoid requiring more arguments to these
functions, let's add new `const struct git_hash_algo *storage_algo` and
`const struct git_hash_algo *compat_algo` members to this struct.

This allows us to remove the `struct repository *repo` argument to both
loose_object_map_read() and loose_object_map_write(). While at it,
let's also make `struct loose_object_map *map` the first argument to
loose_object_map_read(), and make loose_object_map_write() take a const
map.

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c | 39 ++++++++++++++++++++++-----------------
 loose.h |  6 +++++-
 2 files changed, 27 insertions(+), 18 deletions(-)

diff --git a/loose.c b/loose.c
index 5d9cd77512..d235f9aae9 100644
--- a/loose.c
+++ b/loose.c
@@ -21,10 +21,14 @@ static inline int should_use_loose_object_map(struct repository *repo)
 	return repo->compat_hash_algo && repo->gitdir;
 }
 
-void loose_object_map_init(struct loose_object_map **map)
+void loose_object_map_init(struct loose_object_map **map,
+			   const struct git_hash_algo *storage_algo,
+			   const struct git_hash_algo *compat_algo)
 {
-	struct loose_object_map *m;
-	m = xmalloc(sizeof(**map));
+	struct loose_object_map *m = xmalloc(sizeof(**map));
+
+	m->storage_algo = storage_algo;
+	m->compat_algo = compat_algo;
 	m->to_compat = kh_init_oid_map();
 	m->to_storage = kh_init_oid_map();
 	*map = m;
@@ -63,8 +67,8 @@ static int insert_loose_map(struct loose_object_map *map,
 	return inserted;
 }
 
-static int loose_object_map_read(struct repository *repo, const char *path,
-				 struct loose_object_map *map,
+static int loose_object_map_read(struct loose_object_map *map,
+				 const char *path,
 				 struct oidtree *cache)
 {
 	struct strbuf buf = STRBUF_INIT;
@@ -85,9 +89,9 @@ static int loose_object_map_read(struct repository *repo, const char *path,
 	while (!strbuf_getline_lf(&buf, fp)) {
 		const char *p;
 		struct object_id oid, compat_oid;
-		if (parse_oid_hex_algop(buf.buf, &oid, &p, repo->hash_algo) ||
+		if (parse_oid_hex_algop(buf.buf, &oid, &p, map->storage_algo) ||
 		    *p++ != ' ' ||
-		    parse_oid_hex_algop(p, &compat_oid, &p, repo->compat_hash_algo) ||
+		    parse_oid_hex_algop(p, &compat_oid, &p, map->compat_algo) ||
 		    p != buf.buf + buf.len) {
 			ret = -1;
 			goto out;
@@ -114,7 +118,8 @@ int loose_object_map_load(struct odb_source_loose *loose)
 		return 0;
 
 	if (!loose->map)
-		loose_object_map_init(&loose->map);
+		loose_object_map_init(&loose->map, repo->hash_algo,
+				      repo->compat_hash_algo);
 	if (!loose->cache) {
 		ALLOC_ARRAY(loose->cache, 1);
 		oidtree_init(loose->cache);
@@ -128,7 +133,7 @@ int loose_object_map_load(struct odb_source_loose *loose)
 			 repo->compat_hash_algo->null_oid);
 
 	path = xstrfmt("%s/loose-object-idx", loose->base.path);
-	ret = loose_object_map_read(repo, path, loose->map, loose->cache);
+	ret = loose_object_map_read(loose->map, path, loose->cache);
 
 	free(path);
 	return ret;
@@ -146,8 +151,7 @@ int repo_read_loose_object_map(struct repository *repo)
 	return 0;
 }
 
-static int loose_object_map_write(struct repository *repo,
-				  struct loose_object_map *loose_map, int fd)
+static int loose_object_map_write(const struct loose_object_map *loose_map, int fd)
 {
 	kh_oid_map_t *map = loose_map->to_compat;
 	struct strbuf buf = STRBUF_INIT;
@@ -160,8 +164,8 @@ static int loose_object_map_write(struct repository *repo,
 
 	for (; iter != kh_end(map); iter++) {
 		if (kh_exist(map, iter)) {
-			if (oideq(&kh_key(map, iter), repo->hash_algo->empty_tree) ||
-			    oideq(&kh_key(map, iter), repo->hash_algo->empty_blob))
+			if (oideq(&kh_key(map, iter), loose_map->storage_algo->empty_tree) ||
+			    oideq(&kh_key(map, iter), loose_map->storage_algo->empty_blob))
 				continue;
 			strbuf_addf(&buf, "%s %s\n", oid_to_hex(&kh_key(map, iter)), oid_to_hex(kh_value(map, iter)));
 			if (write_in_full(fd, buf.buf, buf.len) < 0)
@@ -284,9 +288,10 @@ int loose_object_idx_merge(struct repository *repo, const char *src,
 	int ret;
 	int fd;
 
-	loose_object_map_init(&map);
+	loose_object_map_init(&map, repo->hash_algo,
+			      repo->compat_hash_algo);
 
-	if (loose_object_map_read(repo, src, map, NULL) < 0) {
+	if (loose_object_map_read(map, src, NULL) < 0) {
 		ret = error(_("unable to read loose object index %s"), src);
 		goto out;
 	}
@@ -298,12 +303,12 @@ int loose_object_idx_merge(struct repository *repo, const char *src,
 		goto out;
 	}
 
-	if (loose_object_map_read(repo, dst, map, NULL) < 0) {
+	if (loose_object_map_read(map, dst, NULL) < 0) {
 		ret = error(_("unable to read loose object index %s"), dst);
 		goto out;
 	}
 
-	if (loose_object_map_write(repo, map, fd) < 0) {
+	if (loose_object_map_write(map, fd) < 0) {
 		ret = error_errno(_("unable to write %s"),
 				  get_lock_file_path(&lock));
 		goto out;
diff --git a/loose.h b/loose.h
index c69155c9ea..4a92ad9753 100644
--- a/loose.h
+++ b/loose.h
@@ -7,11 +7,15 @@ struct repository;
 struct odb_source_loose;
 
 struct loose_object_map {
+	const struct git_hash_algo *storage_algo;
+	const struct git_hash_algo *compat_algo;
 	kh_oid_map_t *to_compat;
 	kh_oid_map_t *to_storage;
 };
 
-void loose_object_map_init(struct loose_object_map **map);
+void loose_object_map_init(struct loose_object_map **map,
+			   const struct git_hash_algo *storage_algo,
+			   const struct git_hash_algo *compat_algo);
 void loose_object_map_clear(struct loose_object_map **map);
 int loose_object_map_load(struct odb_source_loose *loose);
 int repo_loose_object_map_oid(struct repository *repo,
-- 
2.56.0

