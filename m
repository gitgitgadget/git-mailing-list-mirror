Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000802;
	b=4qiExo26FGNieb4YDN+YrIw2O0BMd7TPiaRcJ20RU3Ik1kszlUBmb2hRJxBSGzXac2Oe
	 vhWuY45IpKzpc0ZWwluGqoMlWmHi+81YeDTuzX16yx1MZmLDr02gzYtl95inJCwWFgYgc
	 xyOtPvnB0ff6DQHan4RWHx/+ZqkPpGgbW99/9gAt1TSbvD5xt1y854VR1X/GHdM+cxEls
	 /7dt82/Q9N401Z5MWc4QO65xp4/YyztT09dSpiWA9z5fWbWG7+UZMeu5SITmI5tDNgX5V
	 ZZHoi9dK+Q4tqIqTEBiGTp1+zpxayzMy93wGzMflC3m+16NQXt/UpQZXHwmtP/M/FIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0YjBWPrEdx81lfhSIpTXjlVZ0EQnys7O6uTeEdpPaIM=;
	b=gBou2OB0rwPVN8xZlMlsH0lKE2TaF+f3mcuqlNYfLrpFFqetgf2B2ZhgqEejM++74/jb
	 XeQq2hv7k3ywX3NlxjUYqlPq+MdF2Qh2a5Pc0X/lMXR0xWcaARxF2piLl9gzxY7VRHA35
	 xOZhBDpyFMSh1Xn8CVhgnsllbyBJvxdGGM9OORpJp8WWwVosEAP8R+QqYYcflnq+1f3nS
	 XjVI8/0d3h4Els9RGz/bv/EQgJso0DRU+O9WB+mpRjRf6r5K7UEcBeqUqomZjBhknuY9m
	 2tlS3wzIMEqiTaN7+JdGhox5rbpMbon23kkbz2NbxxZ8933zfTUsLrFpFNgHAhTq56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBt95Gsx;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24667606A32F
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24667606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBt95Gsx
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491846221ffso598271f8f.3
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000800; x=1797605600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0YjBWPrEdx81lfhSIpTXjlVZ0EQnys7O6uTeEdpPaIM=;
        b=tBt95GsxujQtRqpQRHFfKV/aSipPC9YY7VKHBt8F5Tzoz+hPG6/uEO5RfWUzNlAv9q
         1Vci+E7RC4hyM8WVULQvHVMY5x31o2FbbTFCkiTmlP7ZcpeB/a7KLsHtpk9/vJR4FTQ4
         ymfOrAAIQm10kqN6oqywGCi9higbCpJNVik6YxuV/Q3HTmcRV2j/lI+Efuu8rmuHdoIz
         4dKF0IjOnnzxrlXWc35w5lIV74xlbvsjY0xPxZm/x3eArOFm/n1ZSzW0CnLEtXIh38GS
         krZYT7gixpdbS1khVXo1YVnICFzWl0IGUGP9zJii+v3pc7OsdSmcn0oNxEs9ZAtTiVgB
         YWLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000800; x=1797605600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0YjBWPrEdx81lfhSIpTXjlVZ0EQnys7O6uTeEdpPaIM=;
        b=wLZE//LKUQP89bHyJQG3YWJnmNyEqcsrB4lRpUdAFDuxwQmfZQDdFi8hCjOyav2eW8
         AuMrnn+VoU+LXqNfCp8Ni2hRAeZLoaD2g7F7DW4VkKCAOPhwoHyLT/glVtYAKm7F9MXu
         0NQPaEyqdZTCFQK6SeYUUBsILU/DK5klBMm4TRKP9K8hK8jPUqUUwYlj+UDXv4jhz7di
         cG7MrPgme+GCAHLqKzLupIsSDnT2CBe6IcCV/NDuIS72ofO6lVAMfEIRNn+8afA9Nz4O
         U9ksS4hc/bJk7NwMTxwEXtWfaiQxOfR8qECUDzEl6zOe8Kmq4RsHpu6CnTu0ouMkHid6
         17eQ==
X-Gm-Message-State: APuU4Z8Q/BIJqQcLeHF3Zv3CKjttQUXLv/WJGDadfDXhOvS7ErcgO17i
	TVzKDYtqNifSVM62R7hJbOXulUh/SpFRpfAbY9Gg8cKzTCOndyPSxDq5MTBsaw==
X-Gm-Gg: AZFdTZf7nhz00nBh5NdJYj5ZLCFgCr8VuQVaHJFpGa7/1pusszENqnUUHNBHuDB2YX/
	aaOqPH3I/OvvKHAhrKCB0yB/SDf0hC/vE/zxxYyJ3wkSxDlTKROuM24yeFmaTu0B0zZDGVHkzr9
	gNjSaft6IyMaZIwbMgGs0fdoNuyCLnBWQEX+mB9YpbMsxyOXTwwNyPTu9TA7btwbGxKv++RmgTy
	lFh+u5TxbLaxAyOlvpxCngzvOKtxEUy8S3e045gtnZdtLwGacuVyO3jR2AivLKcSt1QCOOFE4+3
	Qm0jp4OLpSj9B4tv7l8gv4XqTJNa57izr7JevVL/rnvdUFlVdnamJar1+5Zc184Gmh/Z4WRwzcm
	f2FS5OTfpYabHqihRI313p9t4JngmWC7AjplVwL7FhfAmuzmsHLiVcMrq+aR/xdU33bu90f8INr
	DlYKWGLts7OD6HebJqKfDJ/J3y3g7Eo/9IC3j+GVZxaMb+xPfvb4ZaRs1qKqorcW5sxA0UfrQZP
	KpbDxt690xzX8qJ2N3zk/2b6seZdtwO/PXehSSsbZEBbeH3SHuULvwJYFdJAJtj+JbggMOrR5p+
	bpZ8lf6ZA4DuSN53bKadhj0+tBFwLQG6Zk1voNxJBRJJL/ciNjhg2IQfGF+LxZZpblQHIRPqkLO
	E4rzbZwlnk6gygIEnEhmTJe+ypB0HLmv4HFhuPfkVlbY4eWnVTvpUqv5VlYvC/G6TDVET5IpTw7
	JbSmXcEokej4bI274N5ufAPHjeDnc4ExMiYEmUT+I=
X-Received: by 2002:a05:600c:6995:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bc27a450d9mr58201295e9.6.1797000800429;
        Fri, 11 Dec 2026 06:53:20 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:19 -0800 (PST)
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
Subject: [PATCH v3 03/10] loose: add loose_object_map_add()
Date: Fri, 11 Dec 2026 15:53:05 +0100
Message-ID: <20261211145301.1583113-15-christian.couder@gmail.com>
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

In "loose.c", insert_loose_map() adds a mapping between an object ID
and its compatibility object ID to both the `to_compat` and the
`to_storage` maps of a `struct loose_object_map`, and then, if a cache
is passed, adds the compatibility object ID to it.

To prepare for code outside "loose.c" adding mappings directly to a
`struct loose_object_map`, let's extract the first part into a new
loose_object_map_add() function, and let's use it in
insert_loose_map().

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c | 12 +++++++++---
 loose.h |  9 +++++++++
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/loose.c b/loose.c
index 59ea801c83..9beeab92e0 100644
--- a/loose.c
+++ b/loose.c
@@ -57,10 +57,8 @@ static int insert_loose_map(struct loose_object_map *map,
 			    const struct object_id *oid,
 			    const struct object_id *compat_oid)
 {
-	int inserted = 0;
+	int inserted = loose_object_map_add(map, oid, compat_oid);
 
-	inserted |= insert_oid_pair(map->to_compat, oid, compat_oid);
-	inserted |= insert_oid_pair(map->to_storage, compat_oid, oid);
 	if (inserted && cache)
 		oidtree_insert(cache, compat_oid, NULL);
 
@@ -155,6 +153,14 @@ int loose_object_map_lookup(const struct loose_object_map *map,
 	return -1;
 }
 
+int loose_object_map_add(struct loose_object_map *map,
+			 const struct object_id *oid,
+			 const struct object_id *compat_oid)
+{
+	return insert_oid_pair(map->to_compat, oid, compat_oid) |
+		insert_oid_pair(map->to_storage, compat_oid, oid);
+}
+
 int repo_read_loose_object_map(struct repository *repo)
 {
 	struct odb_source_files *files = odb_source_files_downcast(repo->objects->source);
diff --git a/loose.h b/loose.h
index ac6f470d7d..cce7503a45 100644
--- a/loose.h
+++ b/loose.h
@@ -31,6 +31,15 @@ int loose_object_map_lookup(const struct loose_object_map *map,
 			    const struct git_hash_algo *to,
 			    struct object_id *dest);
 
+/*
+ * Add a mapping between `oid` and `compat_oid` in both directions.
+ *
+ * Returns 1 if newly inserted, 0 if it was already there.
+ */
+int loose_object_map_add(struct loose_object_map *map,
+			 const struct object_id *oid,
+			 const struct object_id *compat_oid);
+
 int repo_loose_object_map_oid(struct repository *repo,
 			      const struct object_id *src,
 			      const struct git_hash_algo *dest_algo,
-- 
2.56.0

