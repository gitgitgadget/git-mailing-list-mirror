Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375916;
	b=knH8Rtvb7gF5njNcW3Cz6xJdU/lOJ3sxG6M1/PMBFbMIDyFLW1EcgoyjJD3CvhmV4t3A
	 pd4ncn8a6LGL77ApgpalbsckON5vQyYsH79E9tcQhYsqi0ehpeySIth3V+ufpHsgGoGGo
	 ndgggWwTEvC8kEjjvaKh/zPc0LKYw25twonkYcMuxoB+DpJfV0dQeZaT9QLyto8xdq2/3
	 546OFpjYmBlx3T+4VsTGeDL06Mh95uv+F5aI0JEK56hLeUIDx1kvfCzK4kG7vps7cdNh1
	 k9yh6fhEZWTPbz5IEkbu7yW3lzFAIJBnGqJH/HSgoTzNO2VDlhWaK8ZmyJjjcLZq/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pwrgtfF70M+IVFMoT9HQEUwWRDa5uL5vgILO2wX+Gzg=;
	b=vngZ7C/hc7mVVYBeo8mWaLeJpSIC+vZVaJX6Muyvw1r57n00dpb5nvLMQpATPAEyoIbc
	 JfinueUDhZVubqwb0qHTG6Jji3UBmdfCAkr+mAecAIadI5jIRgft3MxK1zm+mcVVA/bw2
	 JPVfWcpxc9UxnbKMZnw+ym13ZeqDFQFoHJHGAkn36gV6gK7Ei2yMfcvOuWR6fqEg3kTdJ
	 xS5RS4+TOQEQVw3a1XQeZzds1bIinczKhuTmSbnYdv8NmVLHt+XvwxizBWbSfmE1BTshW
	 J5iYN885cSb1qa7S/NX4cDBPXBRtM0v1r32y2geeuWdGKjibJ6tiOOjdRHKmzw5PFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8zmhQwD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C76606A337
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C76606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8zmhQwD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so26091325e9.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798375914; x=1798980714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwrgtfF70M+IVFMoT9HQEUwWRDa5uL5vgILO2wX+Gzg=;
        b=r8zmhQwDaM2y9Rp9B+Wn8dZikL5Z/DIsMQg5uiKYQZBWWg+CQaBZNYS6naOaXPBOAl
         uB1VY/n6kQOXwGN8v1179QTu5FnxgBacFIi2XsDuZwknYonfXfaB+W8ImWnshpck1TmK
         9KmX7kHCHeYjOI2giERoFB2azxtEZ/qkf69qrqMinI0F05ayb7EPCf00Iv5iq+AzR8to
         /mul3Pwwve3zUT6IAucxbQ+yrSnSxHEuOQ6ryaUubFzbXICRpZrc3rZfBNV3RgfXI5rS
         WssZfJbTlydMZae6ONWyQaNp6ilss/zrMdGrBbAgZQ07zTkbLNvvQ0kMvfWSoJg3ewrE
         huYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798375914; x=1798980714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwrgtfF70M+IVFMoT9HQEUwWRDa5uL5vgILO2wX+Gzg=;
        b=gW9YVknPZO1TEf/pCBbCdDHLQtU34tNtbtXiinyhhPbniokntD3Uda7G3MQ6wtAnqA
         Mvww06+Vnzct4nYG1W08PhvxkYTySPKtPSTNS0s0E3INsO9lAsx7J8CKdSYxrmVnp2+r
         j1eZTzE9lgQY8SWl/S576zN2qml60NZnRvNmkypyk94L9+Nn6SokxxpwLXLIaNCV4JmE
         MZM38qXEv9O/MTrPR0C/zt+Oca0iqil71vdAnilSShtzNoumqDhNDP0A2p51mKgpg+Fb
         S/3Nxalq6nI8k4OC5w05tZ0CBL4hhG+lPqrI+7baJr/ARrOXWPK061uu/idbc3Np6UlW
         BngQ==
X-Gm-Message-State: AB4q+uHKzIJisn0ruxviRFKNSFZiDJnIh1HBUKUTyClg3Sxiz4kZGYxC
	gBv+MyvBBfvgkVrPrjHwznpubtwm2IQAueMsbGrTbv2D08qBvC6XiqJOhV71zA==
X-Gm-Gg: AZFdTZfDaDtsO9iB2ILHizQyGMlXJxiCtqROCOa7s5QE4fK462uhg6hgKyx0sc3fbSU
	CJG5drt4eiZbPbHWxXLmMUKY2+HHeAe9n1ZJEAvg8XuX9Po+cC9TOOGsJZd2XEQAX/zvTyH+wIc
	bWS7YljrMcb1/3/4XPtvWXPZ6ADpyBg2bt3rkoPpqvFO6mnfhRQiq6YWhXhOR+hwE5VWP2OQXT0
	6SCIHVMoDAmzOOl/jXB60dqAocRPXZLc1ZSCXqIhSFem4Dl6twOSabBbAjXda7RMq8i7hpN9olz
	AUI3SosTOwfSuYnZbe/MiS9znq6a99An71XQIu+oP1y1wWghcEntoS14Hg7TntJXiQRDe4nc09A
	dgc/+Y63Ele2purKZlY03hOtz+sn86TiisVuhogm/SFomRYZkERny/vKQ6KB7wTa5hipxjcMgAd
	WdJuGi3XNZFzGaWtq0Jwhqlca3JZVlBWVUcv+4Qe0op3nMAKlwiRSJR+nc2rVAAcHgfTpnki3qZ
	LuhcipLwZrBU66G008MMAU92Zf+uyVeJFQcfoqZWYnC9VQ1qK+ykNnEdiQh57bjBNj1037fB9Fy
	5nnKUukfOPVrXZnlK2/lVALE0hfVfZJBXpZKecwSaoISdKr9GfKzGV/gXiSiKc2AgrEh7ek=
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr278425485e9.3.1798375914145;
        Sun, 27 Dec 2026 04:51:54 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm467123385e9.1.2026.12.27.04.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:51:53 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Jeff King <peff@peff.net>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v2 2/4] fsck: use size_t for the size of objects to check
Date: Sun, 27 Dec 2026 13:51:42 +0100
Message-ID: <05d878c333bb4f514a35e261fc40cab8b192cf61.1798375572.git.gitter.spiros@gmail.com>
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

fsck_object(), fsck_buffer() and the helpers below them take the
object size as an "unsigned long", while some callers have a size_t.
Where "long" is 32 bits but size_t is 64, fsck then checks only a
prefix of an object of 4GiB or more, for example of a .gitmodules
blob.

Use size_t throughout, including the loop index in verify_headers().
index-pack and unpack-objects still pass an "unsigned long" to
fsck_object(). They are fixed in a separate series that builds on
this one.

No test, as it would need an object of more than 4GiB in memory, and
it would only fail where "long" is 32 bits.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 fsck.c | 18 +++++++++---------
 fsck.h |  6 +++---
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/fsck.c b/fsck.c
index 8f68112b6d..32b339e6e3 100644
--- a/fsck.c
+++ b/fsck.c
@@ -614,7 +614,7 @@ static int verify_ordered(unsigned mode1, const char *name1,
 }
 
 static int fsck_tree(const struct object_id *tree_oid,
-		     const char *buffer, unsigned long size,
+		     const char *buffer, size_t size,
 		     struct fsck_options *options)
 {
 	int retval = 0;
@@ -826,12 +826,12 @@ static int fsck_tree(const struct object_id *tree_oid,
  *     case hit the newline we found here as the end-of-header. This makes it
  *     OK for them to use helpers like parse_oid_hex(), or even skip_prefix().
  */
-static int verify_headers(const void *data, unsigned long size,
+static int verify_headers(const void *data, size_t size,
 			  const struct object_id *oid, enum object_type type,
 			  struct fsck_options *options)
 {
 	const char *buffer = (const char *)data;
-	unsigned long i;
+	size_t i;
 
 	for (i = 0; i < size; i++) {
 		switch (buffer[i]) {
@@ -948,7 +948,7 @@ static int fsck_ident(const char **ident, const char *ident_end,
 }
 
 static int fsck_commit(const struct object_id *oid,
-		       const char *buffer, unsigned long size,
+		       const char *buffer, size_t size,
 		       struct fsck_options *options)
 {
 	struct object_id tree_oid, parent_oid;
@@ -1010,7 +1010,7 @@ static int fsck_commit(const struct object_id *oid,
 }
 
 static int fsck_tag(const struct object_id *oid, const char *buffer,
-		    unsigned long size, struct fsck_options *options)
+		    size_t size, struct fsck_options *options)
 {
 	struct object_id tagged_oid;
 	int tagged_type;
@@ -1019,7 +1019,7 @@ static int fsck_tag(const struct object_id *oid, const char *buffer,
 }
 
 int fsck_tag_standalone(const struct object_id *oid, const char *buffer,
-			unsigned long size, struct fsck_options *options,
+			size_t size, struct fsck_options *options,
 			struct object_id *tagged_oid,
 			int *tagged_type)
 {
@@ -1182,7 +1182,7 @@ static int fsck_gitmodules_fn(const char *var, const char *value,
 }
 
 static int fsck_blob(const struct object_id *oid, const char *buf,
-		     unsigned long size, struct fsck_options *options)
+		     size_t size, struct fsck_options *options)
 {
 	int ret = 0;
 
@@ -1251,7 +1251,7 @@ static int fsck_blob(const struct object_id *oid, const char *buf,
 	return ret;
 }
 
-int fsck_object(struct object *obj, void *data, unsigned long size,
+int fsck_object(struct object *obj, void *data, size_t size,
 	struct fsck_options *options)
 {
 	if (!obj)
@@ -1261,7 +1261,7 @@ int fsck_object(struct object *obj, void *data, unsigned long size,
 }
 
 int fsck_buffer(const struct object_id *oid, enum object_type type,
-		const void *data, unsigned long size,
+		const void *data, size_t size,
 		struct fsck_options *options)
 {
 	if (type == OBJ_BLOB)
diff --git a/fsck.h b/fsck.h
index e77935c8a9..2a075a5572 100644
--- a/fsck.h
+++ b/fsck.h
@@ -196,7 +196,7 @@ int fsck_walk(struct object *obj, void *data, struct fsck_options *options);
  * Blob objects my pass a NULL data pointer, which indicates they are too large
  * to fit in memory. All other types must pass a real buffer.
  */
-int fsck_object(struct object *obj, void *data, unsigned long size,
+int fsck_object(struct object *obj, void *data, size_t size,
 	struct fsck_options *options);
 
 /*
@@ -204,7 +204,7 @@ int fsck_object(struct object *obj, void *data, unsigned long size,
  * struct.
  */
 int fsck_buffer(const struct object_id *oid, enum object_type,
-		const void *data, unsigned long size,
+		const void *data, size_t size,
 		struct fsck_options *options);
 
 /*
@@ -212,7 +212,7 @@ int fsck_buffer(const struct object_id *oid, enum object_type,
  * exposed fsck_object() internals for git-mktag(1).
  */
 int fsck_tag_standalone(const struct object_id *oid, const char *buffer,
-			unsigned long size, struct fsck_options *options,
+			size_t size, struct fsck_options *options,
 			struct object_id *tagged_oid,
 			int *tag_type);
 
-- 
2.53.0

