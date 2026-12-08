Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723926;
	b=bfcuq9ulwlhgniFPpKHKK12GB1fN4OswieDLoWlTFq0KF+IrURIkuj6v+WCyyv9ERsWZ
	 Wl89Nomt4TWxUIsAWwWibdJklwIZZUOjJBf6znOsYdslXV6skOO5kmimYlAud/s8E2O91
	 NRu/FQ2yd+5L5P28dWyoUot35pQJYIPxWiaKhjKrcuWvBQRsCreLLsJwRYDWjqK4hP8tD
	 mvLsHlmssUgbzfNIbRX86zEIT9ssBBWAgAkKgmQA6ANka7ZY3BMac66je/um8ctG0IkvA
	 8k9cRzFIIx911LpC/juOTzO8b4HBT50iwGnaJP/I5Zst1I/Fi/m8KtuUlw9SgvLr7qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AG9SllvJfZHZkTRMs0wIug2LonnjtYWcvlGNvlDArpY=;
	b=j3QAulbNcbyP7NN+guRAUBRbRJybH2DnV2GH7tLI8fdP7hRzknsTdsQ89+EmiZP25V83
	 4++pdneoyWrUq5l6y1AF5nD7agVuknZh2QfnbN8nWwtoCJbJjn6AaXVdGLnJTN/Ju28yA
	 uyZGQpwE4fIXSMloK8hiXjKijYTojL4iOHCeELL9LS96sohfwBwouij7jZwfD1uqEqD5P
	 gEGQhlCZBixIZ3cYq9OwYG1ppmG6zy1zUrlAhnVqnojWL1Ta1pBWz0HUmEGkimhE8PKwa
	 2DPmgFv7q30VoPV6h0fTs/5VCqBHEaHxkJAqOKB16lMlywOfalx+w5cCiLN+FsqcczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szj6MXnn;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFCD606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFCD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szj6MXnn
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo557814f8f.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 01:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723924; x=1797328724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AG9SllvJfZHZkTRMs0wIug2LonnjtYWcvlGNvlDArpY=;
        b=szj6MXnn1iImflSKRUgnRtQ8VOKdROelgOUng/zWNWGCEbeIFf9PXQf+DC0oHQhJqE
         /h3dOg7M5mFDnd/9ZQzgl6hvnTYLLbnXbbX9dJ3r3LUvRa3ZtMIOxo7VUUqHM1Ip1epg
         LDUsmIg6QTMSfzUNWiId6TSJQzu68GrlpjGIZBVZwBzvKSQmVkfTMJvDsjFteln18ipt
         NnwU2kaqSz3ALpEEyVyiwmqD2DDr5TDdPOBu56jgoxHbmZrMq66kyQi15wZiFoIak6hX
         vgEmllK9c1uCrxt2AvH/XODJCyr5VQrG7l7BTyNHco7Jb587b0981XDx/DzBlVPB9E6+
         tjig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723924; x=1797328724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AG9SllvJfZHZkTRMs0wIug2LonnjtYWcvlGNvlDArpY=;
        b=mP0KuC0peSy7oNMBG9i1ahx65uErZZF1bA+8eMhgaETaRD7EbwLHIgxsvR9GADQwQv
         23hBuFWvY6X2dqQGE7/aGTeRVDsKn0ey22owqc62KqzvxV+GBcSC9LUL6xyYUAE6eKaI
         G/JbpDGWPIsK1efQ90CcE3C0aknkXSoR8qW4GBxluIvvJ+2yv2DkwpuygQw54gOz5WSL
         ELKq5LzzrootmXz2gc254AU2tHd0DRJ6IEi7FmL3XAACoilY7qGKcS3Hr/LMxkil0m4L
         AdGokgdOlec4fmjVa4B4NgYzhdG6s7MkXBMRERpSo9y9tFiCFqygGvD7SWeB4h6PVV6z
         g+WA==
X-Gm-Message-State: AB4q+uHiqvSm0Rbjq3RAswB4cKWk2jT8hp7q/wMpkX90p+1LbHbc5QYU
	aEYWri8zoN5+kXT4eAFxnGCmQ28i7uINcaDVd2Va4zmkS2u+l0rOOUQpikSUbw==
X-Gm-Gg: AZFdTZf/KY2iIP9tQzhtDxWjyc6p0VMWbU/ta6K7WyUsxkmozPF0EtiSj9IeSdQtm1G
	24MMz2eDTxAwXmbhnUSmApdvQE+ZeE/kspc/M5T88dE/rdsU/qq+mNUp3Zojb0MEGbl+PEXh+Ap
	OySrH79hsj50HgMXJ7wv1mEoE8rJaRW0/3VYQy22ctsD/cCs68io/34/KNu5F7pURTr92NayXCt
	MIFA10VAFhOKBYgBtFougtOYQef9wqu5gH7EPn65mBfxHT0Kged0gJ+ChSFpTW9AMBULai0r/Oz
	xSwB7BCpoMXh/tfwtefxMRNJvdE/4i+ptPuOCfaySHvH1Novk12H212ESS73Fbjb8RilI3jeeW1
	s5gXUHBO7UDbMVlKkaTB7cRfsIPbD0d7Dsi3Gcax0rrAL0+vAtCKdxBRaXLK28cMswsCRwmNGG5
	mnSnPavWDYHdFC815H6/af0bGiNlSV3jtQcZ95qS580+JgT5JURIouGl1uQYtd4cTaCN+NOagmD
	aeG12jvMcR1rh73F8iyg+rRayUv9+Xds17M9KLJpY+qQWlBwmQekAgdUcqtqORNGev5X6lq3KoY
	Md12EEyiXMd4uumIFzdURoHb9Az0r3hEh2mjh9D4kKVcMAVNvg==
X-Received: by 2002:adf:e001:0:20b0:490:1395:9b00 with SMTP id ffacd0b85a97d-4dd80ec0d69mr3065709f8f.10.1796723924361;
        Tue, 08 Dec 2026 01:58:44 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm30927630f8f.35.2026.12.08.01.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:58:43 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Christian Couder <christian.couder@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Toon Claes <toon@iotcl.com>,
	Elia Pinto <gitter.spiros@gmail.com>
Subject: [PATCH v4 1/4] odb: use size_t for the length of objects to write
Date: Tue,  8 Dec 2026 10:58:25 +0100
Message-ID: <1a0fe5efdc656570c504c0303afdd91dee298f49.1796723455.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796723455.git.gitter.spiros@gmail.com>
References: <cover.1793439137.git.gitter.spiros@gmail.com> <cover.1796723455.git.gitter.spiros@gmail.com>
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

c6a4629e32 (odb: use size_t for object_info.sizep and the size APIs,
2026-06-15) widened the read side of the object database API, and the
write_object() callback of odb_source already takes a size_t. But the
functions around it, odb_write_object_ext(), odb_write_object(),
odb_source_write_object() and write_loose_object(), still take an
"unsigned long", which on Windows is 32 bits while size_t is 64.

Most callers hand them a size_t from a strbuf or from
odb_read_object(), and the length is silently truncated. This shows up
when "git add" or "git hash-object -w" runs a file over 4GiB through a
conversion (core.autocrlf, on by default in Git for Windows, an eol or
ident attribute, or a clean filter): index_mem() and
index_stream_convert_blob() write a blob holding only the first "size
mod 2^32" bytes. The index records it with the stat data of the real
file, so "git status" stays clean and nobody notices until the file is
checked out again. "git hash-object" without "-w" goes through
hash_object_file(), which takes a size_t, so it reports a different
object ID for the same file.

Use size_t throughout, including for the size kept by the in-memory
source.

The existing t1007 test for filtered files over 4GB only hashes them;
add one that writes the object with "-w" and checks its object ID and
that it exists.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 odb.c                  |  2 +-
 odb.h                  |  4 ++--
 odb/source-inmemory.c  |  2 +-
 odb/source-loose.c     |  2 +-
 odb/source.h           |  2 +-
 t/t1007-hash-object.sh | 11 +++++++++++
 6 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/odb.c b/odb.c
index 4d4fc4a571..80bb8895cd 100644
--- a/odb.c
+++ b/odb.c
@@ -702,7 +702,7 @@ void odb_assert_oid_type(struct object_database *odb,
 }
 
 int odb_write_object_ext(struct object_database *odb,
-			 const void *buf, unsigned long len,
+			 const void *buf, size_t len,
 			 enum object_type type,
 			 struct object_id *oid,
 			 const struct object_id *compat_oid_in,
diff --git a/odb.h b/odb.h
index 857637f980..a09748bdc2 100644
--- a/odb.h
+++ b/odb.h
@@ -634,14 +634,14 @@ enum odb_write_object_flags {
  * Returns 0 on success, a negative error code otherwise.
  */
 int odb_write_object_ext(struct object_database *odb,
-			 const void *buf, unsigned long len,
+			 const void *buf, size_t len,
 			 enum object_type type,
 			 struct object_id *oid,
 			 const struct object_id *compat_oid,
 			 enum odb_write_object_flags flags);
 
 static inline int odb_write_object(struct object_database *odb,
-				   const void *buf, unsigned long len,
+				   const void *buf, size_t len,
 				   enum object_type type,
 				   struct object_id *oid)
 {
diff --git a/odb/source-inmemory.c b/odb/source-inmemory.c
index 75cf29fa9d..c13cffc805 100644
--- a/odb/source-inmemory.c
+++ b/odb/source-inmemory.c
@@ -10,7 +10,7 @@
 struct inmemory_object {
 	enum object_type type;
 	const void *buf;
-	unsigned long size;
+	size_t size;
 };
 
 static const struct inmemory_object *find_cached_object(struct odb_source_inmemory *source,
diff --git a/odb/source-loose.c b/odb/source-loose.c
index e6d908229b..e6a8782199 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -781,7 +781,7 @@ static int end_loose_object_common(struct odb_source_loose *loose,
 
 static int write_loose_object(struct odb_source_loose *loose,
 			      const struct object_id *oid, char *hdr,
-			      int hdrlen, const void *buf, unsigned long len,
+			      int hdrlen, const void *buf, size_t len,
 			      const time_t *mtime, unsigned flags)
 {
 	int fd, ret;
diff --git a/odb/source.h b/odb/source.h
index 7b56f51b82..8daf5df31c 100644
--- a/odb/source.h
+++ b/odb/source.h
@@ -454,7 +454,7 @@ static inline int odb_source_freshen_object(struct odb_source *source,
  * object ID and the compatibility object ID, if non-NULL.
  */
 static inline int odb_source_write_object(struct odb_source *source,
-					  const void *buf, unsigned long len,
+					  const void *buf, size_t len,
 					  enum object_type type,
 					  const struct object_id *oid,
 					  const struct object_id *compat_oid,
diff --git a/t/t1007-hash-object.sh b/t/t1007-hash-object.sh
index 463b38f990..e76557981d 100755
--- a/t/t1007-hash-object.sh
+++ b/t/t1007-hash-object.sh
@@ -297,4 +297,15 @@ test_expect_success EXPENSIVE,SIZE_T_IS_64BIT \
 	test_cmp expect actual
 '
 
+test_expect_success EXPENSIVE,SIZE_T_IS_64BIT \
+		'write filtered files over 4GB correctly' '
+	{ test -f big || test-tool genzeros $((5*1024*1024*1024)) >big; } &&
+	test_oid large5GB >expect &&
+	test_config filter.null-filter.clean "cat" &&
+	echo "big filter=null-filter" >.gitattributes &&
+	git hash-object -w -- big >actual &&
+	test_cmp expect actual &&
+	git cat-file -e "$(cat actual)"
+'
+
 test_done
-- 
2.53.0

