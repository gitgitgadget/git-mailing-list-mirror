Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375919;
	b=GWGI0qMbvlV7CqkxE2bBSjx87yGqmm2nFC2hEIWWfR47Y9OzK7Tl1gDPSaasAaeqQzox
	 LahuGWgfCVuHnVgH9cK6E9C4jBcrX/MPZ73KgonOfom5v5QKr7KCMIRJyRInED2hIzPBw
	 dj3vFbloZD/7EJUESrMs/O14SYci1zwvDbgSoWAjOBZ6ljjg32b+0j83+yuG6Z8EibILd
	 EfI867tGzRl5LYr4C/XAyucu6DXAikpsOSi9DtdEYeBF0PtKLH81lqay0/C4IHttf7tXo
	 8wKm86yE6GjitsIz5KBO2d9Wd2Mivwxj3cxxKnbeGUAGQv+xAa+6q44HsQkSwz8Eo6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HssUJ4rENzqeUj+SqxvXsho278kXIqCkknBDlkje8Pg=;
	b=nW+phzBhmJb9qvScGmTxBTA10h8nggnzFhrt/St/cDipqc8QMM5t0+r503jVPpyBypFh
	 rukv67objVlQ8irU/LKtERt/PzAAf7a6bHSn/uVlFTpWSHxl8sn9wanxBCtoncmYfSMQE
	 PdG3NzKoTqt7eIMyf3oiohJhiiYwZ1ztD7pzIZtMhlVWW4qtqAWX/afNOp4yEJsgl/v7o
	 ciIaSDJm3boYAJB2aRKd9PeFlwKlG6fy51fhx68AXTANDHwNogZlFOUmMV9YDoxApkcJy
	 Woe+U9+BB6sEv/pbBmHO7duU6GTEmC+4IRe69zB2QW4wlCN6gG4n6fguja5q1Rft4hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWldTpn6;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C94D606A322
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C94D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWldTpn6
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso35659135e9.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798375917; x=1798980717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HssUJ4rENzqeUj+SqxvXsho278kXIqCkknBDlkje8Pg=;
        b=QWldTpn6uU9LlDe8zqG0QdO4oSdjzDh88g1Rs8O7PGd5tUvivpA4BJX8l2CrEwaK/d
         kxYLoJj1bGA0fwyula1qTbhtxeSDO9A1mdytmkmvnm8/aJskT3BwljHNeS5DwBdVDQDa
         sKa3NwbxdODc8YxfUqQ5u7dRNcJiAiZ4nUVT+V1NuCe0mF49awPYTNHRbJckdbKmehiN
         Il2MVLfLW1BKUweqa+4wlzZwHM6DHkOY+1ZRydLAGXNxnljvz4xWPCTKeREzVMUmHuS7
         h7gQnD7wveKHfYrO7MGj8K0G0tvqwovO3Ucu5b82I5/WzPi9WvRTwj3A8sWQUpdS7ma6
         PlVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798375917; x=1798980717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HssUJ4rENzqeUj+SqxvXsho278kXIqCkknBDlkje8Pg=;
        b=aNfJ8+9DoehQBcEOOP2zKLXBCK5TAgmQuIAT4v+dtul/J0PN/oTAaQtHj4iU9Xb3I9
         kpGfI3THydnkDegrUShCRraUA1QOAwSW10N4tXWkcD+8O2rSxDhBtHc+W4gnSbSMAqsD
         +eIzjV5unUy9fxEooaXGPEevbioq+cUlLEmfVAIutCT+gj2y6hfpQ7mZTRNefatU42FW
         k0pPvVGRXEt7F19YvYaeM2CHKfn0PUF4zRin8+jjgB1ghMFgDInhdocKwDEG+Fi0h+i6
         DFQvXmNs+LhOz+3A8ZiMcCp0nUhn0EllTSPVj2ld41X+Pr7WdCUaph57IB0FHsSVrq7u
         FNKQ==
X-Gm-Message-State: AB4q+uGIr8ahzgccU1psssUpo0Ewebs7ap/ibRdwGXq98zAs/tqrRnoW
	ouBYO0TVxAFokeSruaQi7jrNovjPenNu6jZ0u9AikuiwEJEDzMx4ZrE6hDtshw==
X-Gm-Gg: AZFdTZebcOHjQHNBx7Pu5BcM4u8xqB7hSI/WYTKVa7ZGXqJZ6KjN+3uVSu43vt+pCXA
	RKTwI8WsD0g//X6xZmPe4ivfoHg2EA5isSu6LhiTIzL7aiB53nt+9HyYcYooNhcrcm2cJsb40Dv
	70vakEKqGpO2X4vqn5/4wcJREdcI8Sp9nMxEakgAzJViaubNpQDD9Y2+PARLClJDimSfdeZMuD0
	gJ+nJ/C/qeI5zf/uEyc/dA1qNRkne3HXrfsM8sGKBOmO7ZAgKVnLO/E7IGAbf5edYbvU/0DFQUs
	cu8lFK4YK6Djtu0Z/A251/zP6Y9WdBxt4K0gmjJioqAoASuxUucMpQ6WD1iOyZ8X/HJUcjBcx+F
	G3zy0FisQf4CVRPs23iGFL3qqpUJi9/OO+VMyFwrMpJDOZrIY9hiQ1tmD4ymi2bvOfZMITuW+UG
	5MDEGUUbx1TWQJAM9NTr6Sp81IMqrb20XRt/rVfmDfnLS3U0lEjvX9XyBqzHf16jCvPiDlF7/VS
	ikCsj0rTF5k4JaVKevBYn2+twwHFqcQxRJN/GNbYCvuDrU8cD/FCSXAO+ScSIhhjznaALgSwmKS
	d6PV/3aKreN+UTr58TdikmdB4GbW4lAK5tq5Pcn8R9Tz60tzniCpn1IguWR5BI6/4YcCgzg=
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdcf8e49b7mr275782525e9.28.1798375916858;
        Sun, 27 Dec 2026 04:51:56 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm467123385e9.1.2026.12.27.04.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:51:56 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	"brian m. carlson" <sandals@crustytoothpaste.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v2 3/4] object, commit, tag: use size_t when parsing object buffers
Date: Sun, 27 Dec 2026 13:51:43 +0100
Message-ID: <6ba5106c097b66236bc3109c03469efda8c458d7.1798375572.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798375572.git.gitter.spiros@gmail.com>
References: <cover.1793444420.git.gitter.spiros@gmail.com> <cover.1798375572.git.gitter.spiros@gmail.com>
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

The functions that parse object, commit and tag buffers take the size
as an "unsigned long", while their callers have a size_t. Where "long"
is 32 bits but size_t is 64, only a prefix of an object of 4GiB or
more gets parsed, so for example the signature at the end of a large
tag is missed.

Use size_t for them. set_commit_buffer() is the exception. The commit
buffer slab still stores an "unsigned long", because accessors like
repo_get_commit_buffer() hand the size out through an
"unsigned long *". So set_commit_buffer() narrows the size with
cast_size_t_to_ulong(), which dies on such an object instead of
caching a truncated size, as repo_get_commit_buffer() already does.

No test, as it would need an object of more than 4GiB in memory, and
it would only fail where "long" is 32 bits.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 commit.c              | 8 ++++----
 commit.h              | 6 +++---
 object-file-convert.c | 2 +-
 object.c              | 2 +-
 object.h              | 2 +-
 tag.c                 | 2 +-
 tag.h                 | 2 +-
 7 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/commit.c b/commit.c
index c513762419..4a365c80ad 100644
--- a/commit.c
+++ b/commit.c
@@ -366,12 +366,12 @@ void free_commit_buffer_slab(struct buffer_slab *bs)
 	free(bs);
 }
 
-void set_commit_buffer(struct repository *r, struct commit *commit, void *buffer, unsigned long size)
+void set_commit_buffer(struct repository *r, struct commit *commit, void *buffer, size_t size)
 {
 	struct commit_buffer *v = buffer_slab_at(
 		r->parsed_objects->buffer_slab, commit);
 	v->buffer = buffer;
-	v->size = size;
+	v->size = cast_size_t_to_ulong(size);
 }
 
 const void *get_cached_commit_buffer(struct repository *r, const struct commit *commit, unsigned long *sizep)
@@ -513,7 +513,7 @@ const void *detach_commit_buffer(struct commit *commit, unsigned long *sizep)
 	return ret;
 }
 
-int parse_commit_buffer(struct repository *r, struct commit *item, const void *buffer, unsigned long size, int check_graph)
+int parse_commit_buffer(struct repository *r, struct commit *item, const void *buffer, size_t size, int check_graph)
 {
 	const char *tail = buffer;
 	const char *bufptr = buffer;
@@ -1195,7 +1195,7 @@ int parse_signed_commit(const struct commit *commit,
 }
 
 int parse_buffer_signed_by_header(const char *buffer,
-				  unsigned long size,
+				  size_t size,
 				  struct strbuf *payload,
 				  struct strbuf *signature,
 				  const struct git_hash_algo *algop)
diff --git a/commit.h b/commit.h
index 1bff712c85..beec9ec7b8 100644
--- a/commit.h
+++ b/commit.h
@@ -105,7 +105,7 @@ struct commit *lookup_commit_reference_by_name_gently(const char *name,
  */
 struct commit *lookup_commit_or_die(const struct object_id *oid, const char *ref_name);
 
-int parse_commit_buffer(struct repository *r, struct commit *item, const void *buffer, unsigned long size, int check_graph);
+int parse_commit_buffer(struct repository *r, struct commit *item, const void *buffer, size_t size, int check_graph);
 int repo_parse_commit_internal(struct repository *r, struct commit *item,
 			       int quiet_on_missing, int use_commit_graph);
 int repo_parse_commit_gently(struct repository *r,
@@ -144,7 +144,7 @@ void free_commit_buffer_slab(struct buffer_slab *bs);
  * Associate an object buffer with the commit. The ownership of the
  * memory is handed over to the commit, and must be free()-able.
  */
-void set_commit_buffer(struct repository *r, struct commit *, void *buffer, unsigned long size);
+void set_commit_buffer(struct repository *r, struct commit *, void *buffer, size_t size);
 
 /*
  * Get any cached object buffer associated with the commit. Returns NULL
@@ -394,7 +394,7 @@ int run_commit_hook(int editor_is_used, const char *index_file,
 
 /* Parse the signature out of a header. */
 int parse_buffer_signed_by_header(const char *buffer,
-				  unsigned long size,
+				  size_t size,
 				  struct strbuf *payload,
 				  struct strbuf *signature,
 				  const struct git_hash_algo *algop);
diff --git a/object-file-convert.c b/object-file-convert.c
index 63ee18630b..ead88c1021 100644
--- a/object-file-convert.c
+++ b/object-file-convert.c
@@ -51,7 +51,7 @@ int repo_oid_to_algop(struct repository *repo, const struct object_id *srcoid,
 
 static int decode_tree_entry_raw(struct object_id *oid, const char **path,
 				 size_t *len, const struct git_hash_algo *algo,
-				 const char *buf, unsigned long size)
+				 const char *buf, size_t size)
 {
 	uint16_t mode;
 	const unsigned hashsz = algo->rawsz;
diff --git a/object.c b/object.c
index 6390849b48..db77b20c92 100644
--- a/object.c
+++ b/object.c
@@ -263,7 +263,7 @@ enum peel_status peel_object(struct repository *r,
 	return peel_object_ext(r, name, oid, flags, &dummy);
 }
 
-struct object *parse_object_buffer(struct repository *r, const struct object_id *oid, enum object_type type, unsigned long size, void *buffer, int *eaten_p)
+struct object *parse_object_buffer(struct repository *r, const struct object_id *oid, enum object_type type, size_t size, void *buffer, int *eaten_p)
 {
 	struct object *obj;
 	*eaten_p = 0;
diff --git a/object.h b/object.h
index b39a041b3e..479f3568ef 100644
--- a/object.h
+++ b/object.h
@@ -250,7 +250,7 @@ struct object *parse_object_or_die(struct repository *repo, const struct object_
  * parsing it.  eaten_p indicates if the object has a borrowed copy
  * of buffer and the caller should not free() it.
  */
-struct object *parse_object_buffer(struct repository *r, const struct object_id *oid, enum object_type type, unsigned long size, void *buffer, int *eaten_p);
+struct object *parse_object_buffer(struct repository *r, const struct object_id *oid, enum object_type type, size_t size, void *buffer, int *eaten_p);
 
 /*
  * Allocate and return an object struct, even if you do not know the type of
diff --git a/tag.c b/tag.c
index 1a00ded6eb..414681c64f 100644
--- a/tag.c
+++ b/tag.c
@@ -127,7 +127,7 @@ void release_tag_memory(struct tag *t)
 	t->date = 0;
 }
 
-int parse_tag_buffer(struct repository *r, struct tag *item, const void *data, unsigned long size)
+int parse_tag_buffer(struct repository *r, struct tag *item, const void *data, size_t size)
 {
 	struct object_id oid;
 	char type[20];
diff --git a/tag.h b/tag.h
index 534687c4ca..a5f0f06c82 100644
--- a/tag.h
+++ b/tag.h
@@ -12,7 +12,7 @@ struct tag {
 	timestamp_t date;
 };
 struct tag *lookup_tag(struct repository *r, const struct object_id *oid);
-int parse_tag_buffer(struct repository *r, struct tag *item, const void *data, unsigned long size);
+int parse_tag_buffer(struct repository *r, struct tag *item, const void *data, size_t size);
 int parse_tag(struct repository *r, struct tag *item);
 void release_tag_memory(struct tag *t);
 struct object *deref_tag(struct repository *r, struct object *, const char *, int);
-- 
2.53.0

