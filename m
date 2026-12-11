Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000801;
	b=m7H5soldvxzSwUBL6+9nyfq+ZN6VkJXXiVlie7XN5glsHOcEsx9QWjrtGq5cCPRj2SbV
	 rafenIhrK1KYe/in78XRgqq/j0rFramCFQJOiY5hvi/MRUdSezWkRA2elK3elF6YBdu/t
	 gMZP0pDr8au1CRjfyaKdj2dzGL56JkHE2liVbKacSah4ZEK5V4usJ3kRuOUqNy/+LiUlh
	 g2QJ1rVgT4oMMzgRsp6F4+JfXcjtb6fD0+w+erI9rBexHjgu0nw0Z5dPmEY/Ht/VTqjY0
	 6Z4tRQHLhUL8v327/PAlF0Lf2vtIvIogbUO7WPo9S1hLoUTRxvaXLPe75BGXEGKMSZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/WRTFmrMzeFxqO57wvALD6UeiuPwqtauinv7IMs5bMY=;
	b=AC8DmRFvJSPH8EqdvidL0VMwnZKlClmL2nEXI5N2UfGp1GN2iN/ML1ZTcDrL3+ixzw9n
	 4zQc6nGNeBIhCPxElbaCblJTitl+0ygAiVt61wDiAROV7+zG/nfQcJn0x4rUypoWWWtiG
	 2YupCcNPMbZw+LxItpIrrQTTU5PZ9Lsjzqa3faUda6Uo5DPgdSHrCRx9J+iqY+PnzMYhf
	 npx9kc1wOxGdEFUL+FQEtl0Ob1yMj+pgtu8ScFeLrggSfFx7TX+Th/mWdUdICPOLhN7aC
	 IjHs/+i0n0cjLdoHJDqzqtfx+Pn38GA7kZep+enLQsh/l0rMotTsnekTXiP/kXvEFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzJaRcfL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152AE606A33C
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152AE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzJaRcfL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so10232285e9.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000799; x=1797605599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WRTFmrMzeFxqO57wvALD6UeiuPwqtauinv7IMs5bMY=;
        b=wzJaRcfLzh6ZyCuWQzDPAEolWpNc2cUGedLxSIb+xarOtLRXjM5orI2p7DDvWV57eV
         luZt53G0cAZUvCmP9zRB0JF1w38xIk8/uovP8uRMUDK3XvRWigiZq0AQJyfXioDn+/Yr
         EjG+rbYTjhlngeDXrNIOEQDV5wtOO2F2hhk/2DhYa+q4BCrSOCs5cD/pC8MtnJqe4acu
         U6mmRFs9RXn/2+cSKvLq6IoS0qVZAhzk9nMpSX17bFNXXJNY44QhaYd88SYQzqJ3Mzp5
         c53mApWNPxtxQD0AeG1+NhvaSswRUs2WGcwejS10EZ+4OgAGkpuefgu1ffAZocpDRC8V
         otvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000799; x=1797605599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/WRTFmrMzeFxqO57wvALD6UeiuPwqtauinv7IMs5bMY=;
        b=PkoEUnuCX0Qu0hSXYtC4Uv4ZdpxuCvoQChOZH8ZyRoWPwwbNDMNuPajnKzI/NKm18u
         DdQVA4cFIH6tuO7zwiWOgDF9nAPl3n6YruN9z1LFYXeEDhIk8uQd1XE+wNIzGjQWQxKH
         jCIwEuRjN7VV9cemyKoHjPbM0CtJ57nBcdQAlcj3Yzw9WdEXUOcl6UQYUFO0JD5wH94s
         fS2ZWALfxkHi6RPnT/9RoGdNGNcvDU13jh4gRA7jovcNdZabxAwjHd75PBMmDNPhbLDs
         ZyxP0KSyaBiezP0WBpAuPFbLpQ2Ga1Y9/CBOshiq7rwW3k2308+Is06vFFYgRQpa98sG
         74wA==
X-Gm-Message-State: APuU4Z/7MXD+hKYwEqD6p8hPKqmRuPleR69lCp0qXFJwCTa5byEKOSQ0
	0qwoqKs6hBB1Uxr4W284IBzUH+N1xWIZGgWEqCzvKPc0iu/b1uf/ABREtx6+cA==
X-Gm-Gg: AZFdTZdndQ3JcI82ybn5M1QSj+cyo3gVr692VyiPkcd+3HJKbL+xb2qpaXjXFQsEs1a
	dBUGh6ujfWDABTkSaRgnuBqratrnCGhHnA/TQFZ1Sw6ecKqabzGEn8T5Zpawm/lQXFTdU9MNH9z
	5w6IERUBu0PsYEQ+mKViqReoDNDDui5fO6oDRdrsJBI8FPfrtvUx0Qx5W9zgtvK9VWZPT7zMbbL
	mw0Doz+gKuU84hZImv6iKw7I7ETOgivpdZBcJJaaQneX3d6Q6V9AmqTLAJ/xtU0ynqACiEiGql1
	bmBSZh9rYpu+F3lte6yDh4pC+hIEx5kqg6eyi+gEBlpDDN4eDW2JGAEUnIEFxNri4wze9Guo6EP
	FWpDrMQPKRViOZDNYPLif/qZzK3NamGR8mMsaDJt7+cVNvtDWGWeytrqxiBtHfhnL3Njt3mS4Eo
	ELgdiGaXCVQbIb3gzg4oZfaiQAI0O3Obui/wwSGesWPdpiXolmWpkGQBxp56Jvhprxtt45F3dd+
	RBVUq+smmoLMVQA247q0E2/ZXVGHpkVKXCaDBxnrNuq+DPot4PxKfIAEIlUC69QSQMmm5v01aFk
	YwPRl6Kkm1O5VZ0r2WKlFKwd30+AzDIRjF3/4chjkNBxglTEQu7gth0ahlY9RpI6V8DS+UohwCc
	/p3IiQF/ojSuqvOu/VZCCnE4yFJZvYxNS37gv10HDxUWviGZATYLiMi6XehUgXCvjsGxCaCTSaA
	hT//J0dI7CyoiwbBCVNAD0iHtAHYkvnq3l+5aFNG9/
X-Received: by 2002:a05:600c:a013:b0:4bc:2e1b:ba05 with SMTP id 5b1f17b1804b1-4bc2e1bbc23mr34261565e9.20.1797000799322;
        Fri, 11 Dec 2026 06:53:19 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:18 -0800 (PST)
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
Subject: [PATCH v3 02/10] loose: allow looking up in an object map directly
Date: Fri, 11 Dec 2026 15:53:04 +0100
Message-ID: <20261211145301.1583113-14-christian.couder@gmail.com>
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

In preparation for wiring up object mapping into the ODB abstraction,
add a loose_object_map_lookup() function which can map object IDs
using only a `struct loose_object_map`, and use it in the existing
repo_loose_object_map_oid() function. This preserves the same
behavior, but allows us to make use of it elsewhere in the future.

Based-on-patch-by: brian m. carlson <sandals@crustytoothpaste.net>
Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c | 29 ++++++++++++++++++-----------
 loose.h | 13 +++++++++++++
 2 files changed, 31 insertions(+), 11 deletions(-)

diff --git a/loose.c b/loose.c
index d235f9aae9..59ea801c83 100644
--- a/loose.c
+++ b/loose.c
@@ -139,6 +139,22 @@ int loose_object_map_load(struct odb_source_loose *loose)
 	return ret;
 }
 
+int loose_object_map_lookup(const struct loose_object_map *map,
+			    const struct object_id *src,
+			    const struct git_hash_algo *to,
+			    struct object_id *dest)
+{
+	kh_oid_map_t *kh_map = (to == map->compat_algo) ?
+		map->to_compat : map->to_storage;
+	khiter_t pos = kh_get_oid_map(kh_map, *src);
+
+	if (pos < kh_end(kh_map)) {
+		oidcpy(dest, kh_value(kh_map, pos));
+		return 0;
+	}
+	return -1;
+}
+
 int repo_read_loose_object_map(struct repository *repo)
 {
 	struct odb_source_files *files = odb_source_files_downcast(repo->objects->source);
@@ -245,21 +261,12 @@ int repo_loose_object_map_oid(struct repository *repo,
 			      struct object_id *dest)
 {
 	struct odb_source_files *files = odb_source_files_downcast(repo->objects->source);
-	kh_oid_map_t *map;
-	khiter_t pos;
 
 	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
-		struct loose_object_map *loose_map = dir->loose->map;
-		if (!loose_map)
+		if (!dir->loose->map)
 			continue;
-		map = (to == repo->compat_hash_algo) ?
-			loose_map->to_compat :
-			loose_map->to_storage;
-		pos = kh_get_oid_map(map, *src);
-		if (pos < kh_end(map)) {
-			oidcpy(dest, kh_value(map, pos));
+		if (!loose_object_map_lookup(dir->loose->map, src, to, dest))
 			return 0;
-		}
 	}
 	return -1;
 }
diff --git a/loose.h b/loose.h
index 4a92ad9753..ac6f470d7d 100644
--- a/loose.h
+++ b/loose.h
@@ -18,6 +18,19 @@ void loose_object_map_init(struct loose_object_map **map,
 			   const struct git_hash_algo *compat_algo);
 void loose_object_map_clear(struct loose_object_map **map);
 int loose_object_map_load(struct odb_source_loose *loose);
+
+/*
+ * Look up the mapping of `src` into the algorithm `to`, which must be
+ * either the storage or the compatibility algorithm of the map. If
+ * found, the result is stored in `dest`.
+ *
+ * Returns 0 if the mapping is found, -1 otherwise.
+ */
+int loose_object_map_lookup(const struct loose_object_map *map,
+			    const struct object_id *src,
+			    const struct git_hash_algo *to,
+			    struct object_id *dest);
+
 int repo_loose_object_map_oid(struct repository *repo,
 			      const struct object_id *src,
 			      const struct git_hash_algo *dest_algo,
-- 
2.56.0

