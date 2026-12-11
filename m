Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000803;
	b=pLnZqs/eHMlvqzgqeCqn+AwBZZvPicdhFLy2vfU/kqzIf4FBRl4Z5CHF0klUQueqXh4U
	 NQlwt+XTYFchA4E510nNRMMkmZac/T31fCXpH/orsbMmdyNENIn+Vhubvz1RXB/5e0YhS
	 o4SfdFofGLh3OdiYX+42Y4dVcyWN4ZuJ9CxjE+NpH2JwOMZ5XaT388MfprcIDX0BZckBa
	 Ao9VneSWiXckW31HCEmZiv7VjeuMj06jB4Gu6j0hnP/TRpH04GRB/T2Qs7IExSxcsDZv+
	 QjrPcH9LpCTpUPF8eBc1J5u7XxXCh1rqGb9L/lloO4LzbUkOObx8vH15XWaDAtcSwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PjkyqmQDL8RyeysqUcGRJFyq9IvAC0ftwJLyx25ms6I=;
	b=yFTl6hkfaSKKiyJDzJKOHVkV+I49aPdeVDCwZuCpUV436rcj5MG2cSJRHQeAMVWJKzsj
	 h7nddUkBbt3eAIWd36Nsww1j2X4aLFhMva43zGgItz1K6XIOpfFiSHnsIk+k+lnDkhn8f
	 goaxrTAQds2k18NgYrxSIowxhExZq2ZdO/VwdjwPsnexh/5TljA1lVffwjeeJFgP5kVK0
	 Gw0xxo5CvjGq2t0xt/qRpuxkGBrcUT4glqFC0cnSOlTr7rMnDmHyI5g6XmyFC93ha5mQJ
	 MWuqK0Wczx3sQXKrTaVfHln4ZDy4BtZc9IClO2sLwGe/MXdTK5SFgRQfTfkDUQpXDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijF0Vy7c;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AE3606A685
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AE3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijF0Vy7c
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc20334795so9260405e9.3
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000802; x=1797605602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjkyqmQDL8RyeysqUcGRJFyq9IvAC0ftwJLyx25ms6I=;
        b=ijF0Vy7cHyuL+bq/wVeI8Q1FoC3uQP37jL37EiNJvTltl771VjqTLIdicFIyjaNyh4
         sPaVRxuRlXwNA156dNG9lAuOPNwAXM6k0I1KY0oriWVc6Sc6/9uP2f72wRCPLzo8kj3q
         Jq2dKchyX0U1mjlPU3SCMWWm9yNzxqSR8S1rmDxoLLx2i1tNXgInifJejz+2JRb3wEHZ
         5PlksBwt/sgtdz9IGKMLkNH930wRmg4id8e66iwo4mcdQy+ur3UG++c7qRISW1Ri5eVv
         KGci9tVvDImUoGQ7IzB/QiTikINB7LMlmcIkaHPQvElsNx2NIrAtx4zoSeuCD3QZ0riX
         SV0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000802; x=1797605602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjkyqmQDL8RyeysqUcGRJFyq9IvAC0ftwJLyx25ms6I=;
        b=kJe7rXIaRnkc1ErdpPgKy4GTQy5d4XAVTNBsCv6wsryA3FtsVnK98psLVf0at700MP
         UePDvI6zjRv63OtpbXn3sxaVqilW1GAE4OsXFNcFowhJd1WfqvEau/mk5zJ24Q2o4QpQ
         DWWAA0Fpu/q6DF6/uQzcqrW2BisffIkDTACcq8nRGhAsst8JrtepyR466GCACK1UrGR+
         6U1A4PkpMg2ttJ7CRizY4ftG3l4nRJKgGwXg7OyNXff8WcfO/wd465tKtWTQELwRfnx0
         YyPVuUMta3SjX1OtlS2pMNn9HcyySYtqlVVPwtXqoXIACwQMmefDG4X3MKdxZC1ajA2m
         z7/A==
X-Gm-Message-State: APuU4Z/DyO6TSTI7etxkA41mtjbTDC67P0ZOdtKTA/iZQdcSPaHhn6br
	CaVUlhjdF75pPbsevRLdlSh8fpk6a+rxtQ97B86O0TxDvtuv6dyV3YtHVOp4Cw==
X-Gm-Gg: AZFdTZfLF2t/zSrqeea81z5PUhN5AK/6uLanMXCNUS3cl2o3apwbGNgAT662LyeKYN2
	qkFK/F6V6aT/iJQ37KcJEh2TVgpTbFQKUUVZpyDJKWrvzNXLweGfLb95JCTVm3KX2SHR8NkVj3k
	EEcAwGbA8YeqKuqvG6BfD05ItEoDTVbG/G5ape5CBcYuWMVeicyChGAICiFcfHuGmxoeP5tleFA
	3rn7PshKLvh6APoXzVP33BPwNWPayX1gV3AtgXsuO19OVIcFMZ+FuoTIcrqY+RET8RVhCU1LRes
	thorYxCYSWDjP9ZdHw8kLZ9/nOxf8kGxfAEYFHphwOGMu/ov6h2+51v/lvdNyVIPGSk1JiFgi0x
	iDuDaHpDTQcW6ntPeU/DWonzKH08ijJbm6vcHYy7kNx47BYkS++uKiptRuHmGS28/WUNXlW9WvH
	/Ut2KMTjaGFovFOxDvy4WBj9d3YxFnbtZN0Te7BBaCr3lGCWrfS0yq0bJpAmMGNgWkeDy8rtXFz
	9AVpad/1hPSyhh91Ya1sBP1S27hK10qZZqdjxJllyJLhW683t7cc198KBiHzcT8zeliRg+7HcPE
	9KLo6sx9ZJVEbeglz10z+SVvR4psLBL3/TqEPQ361UvR2Xh8JlhVOdIrJZ1c9pKUU6LP4O5Takm
	ZE1957tky937Pjzp0EfWXH2FRO7gUa3ue+gWXgD9rPnjpHkfvpuRAoX0kdipL/WYkAKWS28tzGl
	V0X2imKiCJ9D8ODGXy6USgjjJZS1C/8iHZ2+UpDDI=
X-Received: by 2002:a05:600c:a00b:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc27babde4mr54675175e9.33.1797000801652;
        Fri, 11 Dec 2026 06:53:21 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:20 -0800 (PST)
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
Subject: [PATCH v3 04/10] loose: append a mapping to a loose object index given its path
Date: Fri, 11 Dec 2026 15:53:06 +0100
Message-ID: <20261211145301.1583113-16-christian.couder@gmail.com>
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

In "loose.c", write_one_object() appends a mapping between an object ID
and its compatibility object ID to the "loose-object-idx" file of a
`struct odb_source_loose`. To do so it computes the path of that file
from the source, and then only uses this path and the repository of the
source.

To prepare for code outside "loose.c" appending mappings to such a
file, let's move most of the code of write_one_object() into a new
loose_object_map_append() function, which takes the repository and the
path of the file to append to, and let's make write_one_object() a
small wrapper around it.

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c | 29 +++++++++++++++++++----------
 loose.h | 11 +++++++++++
 2 files changed, 30 insertions(+), 10 deletions(-)

diff --git a/loose.c b/loose.c
index 9beeab92e0..fc71082d2c 100644
--- a/loose.c
+++ b/loose.c
@@ -204,21 +204,20 @@ static int loose_object_map_write(const struct loose_object_map *loose_map, int
 	return ret;
 }
 
-static int write_one_object(struct odb_source_loose *loose,
+int loose_object_map_append(struct repository *repo, const char *path,
 			    const struct object_id *oid,
 			    const struct object_id *compat_oid)
 {
 	struct lock_file lock;
 	int fd;
 	struct stat st;
-	struct strbuf buf = STRBUF_INIT, path = STRBUF_INIT;
+	struct strbuf buf = STRBUF_INIT;
 
-	strbuf_addf(&path, "%s/loose-object-idx", loose->base.path);
-	repo_hold_lock_file_for_update_timeout(loose->base.odb->repo, &lock,
-					       path.buf, LOCK_DIE_ON_ERROR,
+	repo_hold_lock_file_for_update_timeout(repo, &lock,
+					       path, LOCK_DIE_ON_ERROR,
 					       LOOSE_OBJECT_IDX_LOCK_TIMEOUT_MS);
 
-	fd = open(path.buf, O_WRONLY | O_CREAT | O_APPEND, 0666);
+	fd = open(path, O_WRONLY | O_CREAT | O_APPEND, 0666);
 	if (fd < 0)
 		goto errout;
 	if (fstat(fd, &st) < 0)
@@ -231,21 +230,31 @@ static int write_one_object(struct odb_source_loose *loose,
 		goto errout;
 	if (close(fd))
 		goto errout;
-	adjust_shared_perm(loose->base.odb->repo, path.buf);
+	adjust_shared_perm(repo, path);
 	rollback_lock_file(&lock);
 	strbuf_release(&buf);
-	strbuf_release(&path);
 	return 0;
 errout:
-	error_errno(_("failed to write loose object index %s"), path.buf);
+	error_errno(_("failed to write loose object index %s"), path);
 	if (fd >= 0)
 		close(fd);
 	rollback_lock_file(&lock);
 	strbuf_release(&buf);
-	strbuf_release(&path);
 	return -1;
 }
 
+static int write_one_object(struct odb_source_loose *loose,
+			    const struct object_id *oid,
+			    const struct object_id *compat_oid)
+{
+	char *path = xstrfmt("%s/loose-object-idx", loose->base.path);
+	int ret = loose_object_map_append(loose->base.odb->repo, path,
+					  oid, compat_oid);
+
+	free(path);
+	return ret;
+}
+
 int repo_add_loose_object_map(struct odb_source_loose *loose,
 			      const struct object_id *oid,
 			      const struct object_id *compat_oid)
diff --git a/loose.h b/loose.h
index cce7503a45..3823103a97 100644
--- a/loose.h
+++ b/loose.h
@@ -40,6 +40,17 @@ int loose_object_map_add(struct loose_object_map *map,
 			 const struct object_id *oid,
 			 const struct object_id *compat_oid);
 
+/*
+ * Append the mapping between `oid` and `compat_oid` to the loose
+ * object index file at `path`, writing the header first if the file
+ * is empty.
+ *
+ * Returns 0 on success, -1 on error.
+ */
+int loose_object_map_append(struct repository *repo, const char *path,
+			    const struct object_id *oid,
+			    const struct object_id *compat_oid);
+
 int repo_loose_object_map_oid(struct repository *repo,
 			      const struct object_id *src,
 			      const struct git_hash_algo *dest_algo,
-- 
2.56.0

