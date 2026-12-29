Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575206;
	b=ufyKmx2X4NLIiE0NZvH0IzBmbjDbLkw0B3t5pNFcOon54HmlUZV04jBADxJmxqlxZuSz
	 lA4mMqsONX1Xou8x9q0gZaguIZgTG7XQX18A9S3gJWh9rgw6iFja5iVHfqED1ofibZUhB
	 t9XaplyyG2gKBKB8soJlKnZHDluYioIvx4nLEbGTnJrNQDeJwRVugh7EBrKUjXV889uqd
	 UvjyGPmvzzkb4dD5uAlnH7oUfIUeLDQWkMe1kpoBKv//blbtgWzodtsXkPtUwXVUYjNPg
	 9suaQ2cfNBQ/DSmrW9ImrUhrcVjVCqo+oCB4qK1VFcMoLfW1BvWQis3u/3ooAlvUa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575206;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=49lPn1JjX2wXc3bAowhReoosJy5b9KutgqBuihUNTCs=;
	b=XCqyVuFdjGQAFuQJwj08qXLnVrRIHCBS4aIigB2m48DYlcjIV+kZ0LwwQyv42mWL0Q5S
	 gLilXiQwDtZobhUnO+kiWTYYDhQEQOWmdBie95Nm1qMrO8qfF28s+fko0CM8j4gg4Ij+V
	 wtOIgTszldtAU6UlXWjHkO8K5WApUCj9HM7Oc8KN3f40XjcMG0hn2t8fNBvhh4VvxJdU1
	 Ih6gCid+GA6YKDH43dbceLeSoyCC2LZT9dObR0BIh2TrujnwYCOnrSjFZoGBpz5hwJ0cg
	 n6DZrpBJ8zXD8BdvL5R+TwzGMIj+9OLnglqPdRLhexP6JlA3PJJ8IGArDLhKlrTnvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=QbYqEQoT;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C22606A335
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C22606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=QbYqEQoT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=BsxlcUCfhrIvI0lzS6UdkX+n7ny/vxLyGQ4C3hnLRKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=QbYqEQoT9EL9N9Xaz/5f4wq5vgGDBHWHSKQay9/GxvM12ChqD1ADj0OxCh8eVsohb
	 Pa9IzDhvALxFRsbm19RcKbySaSfaNr3HtZFEwd78rXy51A3ntDdfhHSPajfLS2fZNl
	 5C+f02qhEygkpLNBCYXKScgeUjVK+l1V34FsNlOIatQKwIaBbHGtX0IUe9jvmWKzwd
	 MiBuKbOILUKfJfZ/K4BSFzZ4A/QZHBwJwW0OS7EweJiRPwx8AwwhV+VwcI5qVRKa6R
	 AneatZv7iBOatYUW/FyDwoC3wKkLscl+EO7NVZKCPd5kh7iz01EulWT1WfetFQSul9
	 yTMrYZQ48oe+wqGy3/T+AMTxNiYAwxeRfaqkLaz+38vlYZwHHP4a9pMkERG6WJiMg5
	 BnipoxMXj4Cpuzf3R5kmcLNG6zZN057Sh5/zWdw0CymNfhuyw4q06oFPOQpxFwgMrq
	 yB9eh+k/50ArqjpCg79exa4vG95WsNHs0Woiimu2WOZilkl6pIM
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id B87B542AEA;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 4/8] hex: label usages of hex parsing for object IDs
Date: Tue, 29 Dec 2026 20:12:59 +0000
Message-ID: <20261229201303.1310038-5-sandals@crustytoothpaste.net>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261229201303.1310038-1-sandals@crustytoothpaste.net>
References: <20260907195941.1024289-1-sandals@crustytoothpaste.net>
 <20261229201303.1310038-1-sandals@crustytoothpaste.net>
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

In preparation for a future change, label the hex parsing we're doing
for object IDs by defining a constant called HEX_KIND_OID.  This is
currently the same as HEX_KIND_MIXED, so there is no functional change
here.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
---
 builtin/index-pack.c | 2 +-
 diagnose.c           | 2 +-
 hex-ll.h             | 2 ++
 hex.c                | 2 +-
 http-push.c          | 4 ++--
 notes.c              | 4 ++--
 object-file.c        | 2 +-
 7 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/builtin/index-pack.c b/builtin/index-pack.c
index 8297ecc47e..9a57647c14 100644
--- a/builtin/index-pack.c
+++ b/builtin/index-pack.c
@@ -1866,7 +1866,7 @@ static void repack_local_links(void)
 	while (strbuf_getline_lf(&line, out) != EOF) {
 		unsigned char binary[GIT_MAX_RAWSZ];
 		if (line.len != the_hash_algo->hexsz ||
-		    !hex_to_bytes(binary, line.buf, line.len, HEX_KIND_MIXED))
+		    !hex_to_bytes(binary, line.buf, line.len, HEX_KIND_OID))
 			die(_("index-pack: Expecting full hex object ID lines only from pack-objects."));
 
 		/*
diff --git a/diagnose.c b/diagnose.c
index faa9d9f5ad..f2d9575603 100644
--- a/diagnose.c
+++ b/diagnose.c
@@ -112,7 +112,7 @@ static void loose_objs_stats(struct strbuf *buf, const char *path)
 	while ((e = readdir_skip_dot_and_dotdot(dir)) != NULL)
 		if (get_dtype(e, &count_path, 0) == DT_DIR &&
 		    strlen(e->d_name) == 2 &&
-		    !hex_to_bytes(&c, e->d_name, 1, HEX_KIND_MIXED)) {
+		    !hex_to_bytes(&c, e->d_name, 1, HEX_KIND_OID)) {
 			strbuf_setlen(&count_path, base_path_len);
 			strbuf_addf(&count_path, "%s/", e->d_name);
 			total += (count = count_files(&count_path));
diff --git a/hex-ll.h b/hex-ll.h
index fe698f0c76..9da76f17e8 100644
--- a/hex-ll.h
+++ b/hex-ll.h
@@ -6,6 +6,8 @@ enum hexkind {
 	HEX_KIND_LOWER = 1,
 };
 
+#define HEX_KIND_OID HEX_KIND_MIXED
+
 extern const signed char hexval_table[256];
 extern const signed char hexval_lc_table[256];
 static inline unsigned int hexval(unsigned char c, enum hexkind kind)
diff --git a/hex.c b/hex.c
index 7f4788d5bf..8c0463be89 100644
--- a/hex.c
+++ b/hex.c
@@ -9,7 +9,7 @@ int get_hash_hex_algop(const char *hex, unsigned char *hash,
 		       const struct git_hash_algo *algop)
 {
 	for (size_t i = 0; i < algop->rawsz; i++) {
-		int val = hex2chr(hex, HEX_KIND_MIXED);
+		int val = hex2chr(hex, HEX_KIND_OID);
 		if (val < 0)
 			return -1;
 		*hash++ = val;
diff --git a/http-push.c b/http-push.c
index b5c5bad3db..43b4b61c70 100644
--- a/http-push.c
+++ b/http-push.c
@@ -1031,13 +1031,13 @@ static int get_oid_hex_from_objpath(const char *path, struct object_id *oid)
 	if (strlen(path) != the_hash_algo->hexsz + 1)
 		return -1;
 
-	if (hex_to_bytes(oid->hash, path, 1, HEX_KIND_MIXED))
+	if (hex_to_bytes(oid->hash, path, 1, HEX_KIND_OID))
 		return -1;
 	path += 2;
 	path++; /* skip '/' */
 
 	return hex_to_bytes(oid->hash + 1, path, the_hash_algo->rawsz - 1,
-			    HEX_KIND_MIXED);
+			    HEX_KIND_OID);
 }
 
 static void process_ls_object(struct remote_ls_ctx *ls)
diff --git a/notes.c b/notes.c
index 99b8b15d81..5ce58aeaf0 100644
--- a/notes.c
+++ b/notes.c
@@ -428,7 +428,7 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
 				goto handle_non_note;
 
 			if (hex_to_bytes(object_oid.hash + prefix_len, entry.path,
-					 hashsz - prefix_len, HEX_KIND_MIXED))
+					 hashsz - prefix_len, HEX_KIND_OID))
 				goto handle_non_note; /* entry.path is not a SHA1 */
 
 			memset(object_oid.hash + hashsz, 0, GIT_MAX_RAWSZ - hashsz);
@@ -443,7 +443,7 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
 				goto handle_non_note;
 
 			if (hex_to_bytes(object_oid.hash + len++, entry.path, 1,
-					 HEX_KIND_MIXED))
+					 HEX_KIND_OID))
 				goto handle_non_note; /* entry.path is not a SHA1 */
 
 			/*
diff --git a/object-file.c b/object-file.c
index 17b678f7fe..8580e9049a 100644
--- a/object-file.c
+++ b/object-file.c
@@ -1055,7 +1055,7 @@ int for_each_file_in_obj_subdir(unsigned int subdir_nr,
 		strbuf_add(path, de->d_name, namelen);
 		if (namelen == algop->hexsz - 2 &&
 		    !hex_to_bytes(oid.hash + 1, de->d_name,
-				  algop->rawsz - 1, HEX_KIND_MIXED)) {
+				  algop->rawsz - 1, HEX_KIND_OID)) {
 			oid_set_algo(&oid, algop);
 			memset(oid.hash + algop->rawsz, 0,
 			       GIT_MAX_RAWSZ - algop->rawsz);
