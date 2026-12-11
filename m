Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000810;
	b=q8WR+PjAuoTHy6IPykqrGi5l23ILU1nynAkHZEfYb39i6yHtKB9kzojPMWyW5DzT/kob
	 rGLjOwHbmZr0FZFmGUJ/b6VuQF3DPp7akO/AWDXWcyRMtnxrx16b0aI2hYWdwBywrb6Ow
	 ngtsI/cKXDoDapyfnnZTANtIWGWw5Zd5PUsnlodPvznr+Vr4N/DQovHzA8ns2spcmYisy
	 erMzYrm3OdHJuafzoZLxI2EN+AEXuLPWLsyQSYoVYb30U4mdJFoJUcKFi8cdnyIxzLbhf
	 Xo7nwoGDMtv6GIZRHSVIFNMqinro1okvITHupsXIYRBMRwt8GqX4hxBsgu1ZlTP3Fgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZcbbLRmjQPcLQHomkyXv3Wk2SdClX3bj7MXP2SakSVI=;
	b=NAul0rrZtHVUv41Jdzexb79O1q2RtcPM8FSq1xqE3k/IPuvsidb/fUzHBaeb69i9TzXd
	 aqM9+FxvBqeDMyPsLRNkAQ2aiAvmT9aT+lRpf0vJR+fXdOW3YwiLJ21irLpKemu/MEaN6
	 tLM5cnzMQO2KfxvVLzWvCfTZ41I4I537nAd1rn6WIogVqpFGkzVD+yZR3nJq8rNjvobUv
	 cm5aMlasT5doO6Ui3ms525Cj1zNfnyGM6Zcden0lsPbeiBN/7QpyUu4LCa9prHuhPSvtj
	 hcaC+91d98K2CcdtZH6hQ5QWfEnAVRRIvwCRzYpX6TRQtGltBxo4FaCVttFr/WOiLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnNdZtXg;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177FB606A69F
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177FB606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnNdZtXg
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so2695715e9.2
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000808; x=1797605608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZcbbLRmjQPcLQHomkyXv3Wk2SdClX3bj7MXP2SakSVI=;
        b=CnNdZtXgdnESE3uKxSgs73JOa0MniEypJBZR9HmNs81paWlaFgemCb5AgmkGYtm0Up
         reNVxP2Z4K59pLs1CjZggA6nugK43NOiuJoI/S128VFu0mXL/f8+oiK64zjvq7q1wOxQ
         ZPRzhWy6x+n9X1x+XJ6ejZKZey56YBFtdr2m0yTGEPQVHLxKd1awzmS4mQ+lRIwMX84Q
         GEI9wDT7k+mzCfNHdYHfX7jP+cDWnn4lZDFmRozXhMc3Tp7MSDJ7j+CTHCzF7DN681yP
         ak2fT5J/yebvwRaClIF15sgOS4OCVN2KuOGbCfTm4kKlX05xZUcU8TjzMKB6jMv9Caf8
         +DFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000808; x=1797605608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZcbbLRmjQPcLQHomkyXv3Wk2SdClX3bj7MXP2SakSVI=;
        b=YMSaWrPw5fmWD1qvapH8hL4Uxapz1xxSTFklhB9bK3+UN95Wu2AMOZBTST7OmqSaJJ
         c1n3+H3hX0jdVpktofW6r+y3mL76sZ5kmSsKPAmRSt3JsJ53rWz+zQyRx1/PfItmav+7
         UBxh9DJB+i4WS2YjAlEHIas8XvXNaiA6BvYcsoUTLpFCn8gN1oPcqjEA0sMld+X6HPpg
         JgelxVa/m1ILkDi0YR8iUHBpMHCufNVgCHmkliupAES7JN1TZ9BMB9dbdK2he7laztqN
         aAm1HnhvKn2ZZoOKCjmdHiyCC/KYhnO0+IqCbtjPTZ2wCOyJuvtuz71bh+y50VecBwvr
         5NBQ==
X-Gm-Message-State: APuU4Z9FrV3C56iXv5r4B+2w/N7OFfpzQi28njGSIkj2Yu5qLv2VF8uK
	6AjuNhzDsz+NeUsQIHtOS3r9UGWwuOUrmFQTRLi+5ikAXHKl3fFlR1Ia3gsQww==
X-Gm-Gg: AZFdTZfRrn34EyiWp3IPNDNaryoIs+RymXNGCWffOFYwRQAXfGWeF+xNz/lMjF3llsc
	59Vbz9G4N9IePU00t4dKqjd/9Caf9y4SZkykC5kBMcSSmezFZ4aE2UKrWZcNrnewyTEixNNqfgd
	XdiHtiGjoAq6j06tCth1ATg0+fPUVWPtaXDub55qaLoQhX4HcT1EyTLqhSpen4C8yhpMALxCA4B
	vqu4Az4bByl3y4NSypUilaq3tc1kr3l5BDtX+5+Ej8ssfC1ISrjmH7Dl07ds7zFnvaU63VagA2M
	kIabWyXqUEhJFG/Vx7Cp+hRAF2vLCzFOkRspz9kD2hu/srQF0cgdNY1KrgftBDz1lQojAL0OLvz
	BdTkLftPY82Nwu9nykwCIVQOpSEktChYN9qlGjM8nQapGi5oO+FCu2xlxAjEkuFtu/mwlsuzU1N
	Bi30RVmZX2rvO5S7C2oneixxF52Nf7QTdZmcKEebzMNknX15noRAU7ytBXG1ae2KL/dpFlaUi/X
	A427Q0XxJqn8NkghtZZB+R8lqMUk3D9XNOF235z7m0DtGZ6x7C9yZRvfKKudo4JHVwxptvezkny
	/auzdPIIxSQNMmtPLLI2HimH3qCoJnvqsJgcnBmulASlBvjdclJLvtTAEwrP5L3jFw5z7FYc4fv
	O6puVASV/196gelRyNdd4CvhUSKUPG3WH8uoTg25P0ota1pB8WUblxUyvfWvkUJggLFhqMstqhj
	i4SxpUoUdr48Jwy4vQxqtoejoD3mCQbzuaPtnyhIQ=
X-Received: by 2002:a05:600c:310d:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bc27a4d935mr53355135e9.33.1797000808494;
        Fri, 11 Dec 2026 06:53:28 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:27 -0800 (PST)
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
Subject: [PATCH v3 10/10] loose: move loading the loose object map to "odb/source-loose.c"
Date: Fri, 11 Dec 2026 15:53:12 +0100
Message-ID: <20261211145301.1583113-22-christian.couder@gmail.com>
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

loose_object_map_load() in "loose.c" takes a `struct odb_source_loose`.
It checks whether the repository of the source needs a loose object
map, allocates the map and the cache of the source, adds a few default
mappings, and reads the "loose-object-idx" file of the source. It is
the last function in "loose.c" that operates on a source rather than
on a `struct loose_object_map`, and its only two callers are in
"odb/source-loose.c".

Let's move it into "odb/source-loose.c" as a new static
loose_load_oid_map() function, and let's move the
should_use_loose_object_map() helper it uses there too.

Apart from the rename, the moved code is unchanged, except that the
default mappings are now added using loose_add_oid_map() without the
ODB_WRITE_OID_MAP_WRITE flag, instead of the static insert_loose_map()
helper in "loose.c". This adds them to the map and to the cache of the
source without writing them to disk, like before.

"loose.{c,h}" then don't use `struct odb_source_loose` or `struct
odb_source_files` anymore, so let's remove the corresponding forward
declaration and the now-unneeded includes. They still use `struct
repository` though, for locking and permissions when writing to
"loose-object-idx" files, and for the hash algorithms in
loose_object_idx_merge().

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c            | 39 ---------------------------------------
 loose.h            |  3 ---
 odb/source-loose.c | 40 ++++++++++++++++++++++++++++++++++++++--
 3 files changed, 38 insertions(+), 44 deletions(-)

diff --git a/loose.c b/loose.c
index 9e99b2f4f6..86a5e4853b 100644
--- a/loose.c
+++ b/loose.c
@@ -1,9 +1,6 @@
 #include "git-compat-util.h"
 #include "hash.h"
 #include "path.h"
-#include "object-file.h"
-#include "odb.h"
-#include "odb/source-files.h"
 #include "hex.h"
 #include "repository.h"
 #include "wrapper.h"
@@ -16,11 +13,6 @@ static const char *loose_object_header = "# loose-object-idx\n";
 
 #define LOOSE_OBJECT_IDX_LOCK_TIMEOUT_MS 1000
 
-static inline int should_use_loose_object_map(struct repository *repo)
-{
-	return repo->compat_hash_algo && repo->gitdir;
-}
-
 void loose_object_map_init(struct loose_object_map **map,
 			   const struct git_hash_algo *storage_algo,
 			   const struct git_hash_algo *compat_algo)
@@ -106,37 +98,6 @@ int loose_object_map_read(struct loose_object_map *map,
 	return ret;
 }
 
-int loose_object_map_load(struct odb_source_loose *loose)
-{
-	struct repository *repo = loose->base.odb->repo;
-	char *path;
-	int ret;
-
-	if (!should_use_loose_object_map(repo))
-		return 0;
-
-	if (!loose->map)
-		loose_object_map_init(&loose->map, repo->hash_algo,
-				      repo->compat_hash_algo);
-	if (!loose->cache) {
-		ALLOC_ARRAY(loose->cache, 1);
-		oidtree_init(loose->cache);
-	}
-
-	insert_loose_map(loose->map, loose->cache, repo->hash_algo->empty_tree,
-			 repo->compat_hash_algo->empty_tree);
-	insert_loose_map(loose->map, loose->cache, repo->hash_algo->empty_blob,
-			 repo->compat_hash_algo->empty_blob);
-	insert_loose_map(loose->map, loose->cache, repo->hash_algo->null_oid,
-			 repo->compat_hash_algo->null_oid);
-
-	path = xstrfmt("%s/loose-object-idx", loose->base.path);
-	ret = loose_object_map_read(loose->map, path, loose->cache);
-
-	free(path);
-	return ret;
-}
-
 int loose_object_map_lookup(const struct loose_object_map *map,
 			    const struct object_id *src,
 			    const struct git_hash_algo *to,
diff --git a/loose.h b/loose.h
index 4b9cb4de71..822b99b051 100644
--- a/loose.h
+++ b/loose.h
@@ -5,7 +5,6 @@
 
 struct oidtree;
 struct repository;
-struct odb_source_loose;
 
 struct loose_object_map {
 	const struct git_hash_algo *storage_algo;
@@ -30,8 +29,6 @@ int loose_object_map_read(struct loose_object_map *map,
 			  const char *path,
 			  struct oidtree *cache);
 
-int loose_object_map_load(struct odb_source_loose *loose);
-
 /*
  * Look up the mapping of `src` into the algorithm `to`, which must be
  * either the storage or the compatibility algorithm of the map. If
diff --git a/odb/source-loose.c b/odb/source-loose.c
index 0717c181a8..c4ad263e3b 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -876,6 +876,42 @@ static int loose_add_oid_map(struct odb_source_loose *loose,
 	return write_one_object(loose, oid, compat_oid);
 }
 
+static inline int should_use_loose_object_map(struct repository *repo)
+{
+	return repo->compat_hash_algo && repo->gitdir;
+}
+
+static int loose_load_oid_map(struct odb_source_loose *loose)
+{
+	struct repository *repo = loose->base.odb->repo;
+	char *path;
+	int ret;
+
+	if (!should_use_loose_object_map(repo))
+		return 0;
+
+	if (!loose->map)
+		loose_object_map_init(&loose->map, repo->hash_algo,
+				      repo->compat_hash_algo);
+	if (!loose->cache) {
+		ALLOC_ARRAY(loose->cache, 1);
+		oidtree_init(loose->cache);
+	}
+
+	loose_add_oid_map(loose, repo->hash_algo->empty_tree,
+			  repo->compat_hash_algo->empty_tree, 0);
+	loose_add_oid_map(loose, repo->hash_algo->empty_blob,
+			  repo->compat_hash_algo->empty_blob, 0);
+	loose_add_oid_map(loose, repo->hash_algo->null_oid,
+			  repo->compat_hash_algo->null_oid, 0);
+
+	path = xstrfmt("%s/loose-object-idx", loose->base.path);
+	ret = loose_object_map_read(loose->map, path, loose->cache);
+
+	free(path);
+	return ret;
+}
+
 static int odb_source_loose_write_object(struct odb_source *source,
 					 const void *buf, size_t len,
 					 enum object_type type,
@@ -1082,7 +1118,7 @@ static int odb_source_loose_read_oid_map(struct odb_source *source,
 	 * let's reload the map to see if the object has appeared.
 	 */
 	if (flags & ODB_READ_OID_MAP_RELOAD)
-		loose_object_map_load(loose);
+		loose_load_oid_map(loose);
 	if (!loose->map)
 		return -1;
 	return loose_object_map_lookup(loose->map, src, to, dest);
@@ -1225,7 +1261,7 @@ struct odb_source_loose *odb_source_loose_new(struct object_database *odb,
 	if (!is_absolute_path(loose->base.path))
 		chdir_notify_register(odb_source_loose_reparent, loose);
 
-	loose_object_map_load(loose);
+	loose_load_oid_map(loose);
 
 	return loose;
 }
-- 
2.56.0

