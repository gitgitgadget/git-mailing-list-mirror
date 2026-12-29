Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575205;
	b=zXIX2bh4r7IffzRJ81k+KP+yk1CjjSmuZD4Uwa+91ezfb21FWgXxtsYhglaIeg1HkShB
	 POi52qoMMQUdASk1oiZEI1JZKJGJx42iqsfBsbRZ8DK6ABlSp+CuZUhBR5/aus0eCcf1+
	 CBeagtFXWUoZemugETOSHHJ1CiTFDW4WB6LbTVEdBn2oDEEm6B2hrpxWqFg9KEdpXQk2G
	 kGLFo0fh645NV1ImD1w/h7cUp+XAeuFTmHwT57dx1OKgsSHMNwD4Et8oFRh3sSB/6t5Sd
	 UwYYxo4DumszAqR5iEs5ETCkTN55b49jMmIMTf+bHjz81nTpfCqU09m/cMYCw3vI/kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575205;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Afh4HOgLJ+7OUofFOgXlQjF57c4B7zlibfWhq8z4jFc=;
	b=BlegYdweZLJfJXys1nXqt7dJUzFZw/6yDAWuFbNAsfJ1UUtmwhuO2J8hIOe2RysIXysJ
	 D4E1qxx4wvCW0w8ppzvD6Utmzp4DUk5QgUjjxUkDwSfCTp/OsjOZkyNTutKk51+pACNvp
	 PjhuT2Ugaa0KqIStbNGod7ahm6IK7E8XxXE2djlSQ+8kAE/IAkWxGm503GHJa08xUDnLW
	 Mv5yW/a9QXqajYHkX6Vmew9785mHxy0b+wPbV8+vYyaMe7nv/PwoIqTlzWdowyyewTeeO
	 +w1YB3hqj5O8ZLw7H/mvaGKc6W4necsoy81Rs2hPPKbYABJtV9+Z7Jo7A9W7LQpeOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=pNvaP4aa;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C04606A684
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C04606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=pNvaP4aa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=2PuQK0zYdjIMkHQkw3Qh0tz87IBXrORccXjeeaFDCVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=pNvaP4aakVsZOGL0UIYjB+PltjjCCvYv0kJdHSESNL+PRGddnSPldM7idAI80JLlZ
	 Lq60SIqtFqqwOKoy/obyLRHOAwJI1RPfJ5pWbPQKS8lzdX8G/NFTwoHx1WkiE/aGBR
	 D1MDjhAQYGwyLFeK2Sln3Ptid2asGjFhSprR5vfTKmA17AdMT7b+C9DdNog5E1vD5X
	 gFWAd5PVScptBk9KzgENrMc7eM8tOjWWGH4ZNLkr22BLbf6zmmu+POjc3l9FvRiSY2
	 7zlHi3suc1GnAEGzL58aSKISlPKt0vecPqq9kDZkiScIO59PN9dgItmob+kvWE/p6d
	 Vf3E6aEo9u75jOx6gBJ5A3TdTGg680i0K8uT76EhGFuqCHhewiooIp44cSAiZ79/hK
	 x9rpkulSThmdBkhP5FQyxzFAUqoz/AsqcX2G/AG6Ht2Ux5X07Qp7VYqrFKnOHEHh5F
	 m/j7e+cdePiSRFS9rl9VE7Is62PBAjZn5dtAkKGF2G47h59pXgx
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id AA3DD42AE9;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 3/8] hex: make hex_to_bytes accept kind of hex to use
Date: Tue, 29 Dec 2026 20:12:58 +0000
Message-ID: <20261229201303.1310038-4-sandals@crustytoothpaste.net>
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

Similarly to the previous commit, introduce an option for hex_to_bytes
to allow us to specify the kind of hex to use: lowercase only or not.
For now, everything remains the same as before, but we will change
things in a future commit.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
---
 builtin/index-pack.c | 2 +-
 diagnose.c           | 2 +-
 hex-ll.c             | 4 ++--
 hex-ll.h             | 2 +-
 http-push.c          | 5 +++--
 notes.c              | 5 +++--
 object-file.c        | 2 +-
 7 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/builtin/index-pack.c b/builtin/index-pack.c
index 0264c18c5f..8297ecc47e 100644
--- a/builtin/index-pack.c
+++ b/builtin/index-pack.c
@@ -1866,7 +1866,7 @@ static void repack_local_links(void)
 	while (strbuf_getline_lf(&line, out) != EOF) {
 		unsigned char binary[GIT_MAX_RAWSZ];
 		if (line.len != the_hash_algo->hexsz ||
-		    !hex_to_bytes(binary, line.buf, line.len))
+		    !hex_to_bytes(binary, line.buf, line.len, HEX_KIND_MIXED))
 			die(_("index-pack: Expecting full hex object ID lines only from pack-objects."));
 
 		/*
diff --git a/diagnose.c b/diagnose.c
index 2c1bcfe431..faa9d9f5ad 100644
--- a/diagnose.c
+++ b/diagnose.c
@@ -112,7 +112,7 @@ static void loose_objs_stats(struct strbuf *buf, const char *path)
 	while ((e = readdir_skip_dot_and_dotdot(dir)) != NULL)
 		if (get_dtype(e, &count_path, 0) == DT_DIR &&
 		    strlen(e->d_name) == 2 &&
-		    !hex_to_bytes(&c, e->d_name, 1)) {
+		    !hex_to_bytes(&c, e->d_name, 1, HEX_KIND_MIXED)) {
 			strbuf_setlen(&count_path, base_path_len);
 			strbuf_addf(&count_path, "%s/", e->d_name);
 			total += (count = count_files(&count_path));
diff --git a/hex-ll.c b/hex-ll.c
index 8f5a4e4644..3b7d22a824 100644
--- a/hex-ll.c
+++ b/hex-ll.c
@@ -71,10 +71,10 @@ const signed char hexval_lc_table[256] = {
 	 -1, -1, -1, -1, -1, -1, -1, -1,		/* f8-ff */
 };
 
-int hex_to_bytes(unsigned char *binary, const char *hex, size_t len)
+int hex_to_bytes(unsigned char *binary, const char *hex, size_t len, enum hexkind kind)
 {
 	for (; len; len--, hex += 2) {
-		unsigned int val = (hexval(hex[0], HEX_KIND_MIXED) << 4) | hexval(hex[1], HEX_KIND_MIXED);
+		unsigned int val = (hexval(hex[0], kind) << 4) | hexval(hex[1], kind);
 
 		if (val & ~0xff)
 			return -1;
diff --git a/hex-ll.h b/hex-ll.h
index 26847c7b2f..fe698f0c76 100644
--- a/hex-ll.h
+++ b/hex-ll.h
@@ -28,6 +28,6 @@ static inline int hex2chr(const char *s, enum hexkind kind)
  * values to `binary` as `len` bytes. Return 0 on success, or -1 if
  * the input does not consist of hex digits).
  */
-int hex_to_bytes(unsigned char *binary, const char *hex, size_t len);
+int hex_to_bytes(unsigned char *binary, const char *hex, size_t len, enum hexkind kind);
 
 #endif
diff --git a/http-push.c b/http-push.c
index b8f3faaed9..b5c5bad3db 100644
--- a/http-push.c
+++ b/http-push.c
@@ -1031,12 +1031,13 @@ static int get_oid_hex_from_objpath(const char *path, struct object_id *oid)
 	if (strlen(path) != the_hash_algo->hexsz + 1)
 		return -1;
 
-	if (hex_to_bytes(oid->hash, path, 1))
+	if (hex_to_bytes(oid->hash, path, 1, HEX_KIND_MIXED))
 		return -1;
 	path += 2;
 	path++; /* skip '/' */
 
-	return hex_to_bytes(oid->hash + 1, path, the_hash_algo->rawsz - 1);
+	return hex_to_bytes(oid->hash + 1, path, the_hash_algo->rawsz - 1,
+			    HEX_KIND_MIXED);
 }
 
 static void process_ls_object(struct remote_ls_ctx *ls)
diff --git a/notes.c b/notes.c
index ec9c2cb150..99b8b15d81 100644
--- a/notes.c
+++ b/notes.c
@@ -428,7 +428,7 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
 				goto handle_non_note;
 
 			if (hex_to_bytes(object_oid.hash + prefix_len, entry.path,
-					 hashsz - prefix_len))
+					 hashsz - prefix_len, HEX_KIND_MIXED))
 				goto handle_non_note; /* entry.path is not a SHA1 */
 
 			memset(object_oid.hash + hashsz, 0, GIT_MAX_RAWSZ - hashsz);
@@ -442,7 +442,8 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
 				/* internal nodes must be trees */
 				goto handle_non_note;
 
-			if (hex_to_bytes(object_oid.hash + len++, entry.path, 1))
+			if (hex_to_bytes(object_oid.hash + len++, entry.path, 1,
+					 HEX_KIND_MIXED))
 				goto handle_non_note; /* entry.path is not a SHA1 */
 
 			/*
diff --git a/object-file.c b/object-file.c
index 4c3e9d960e..17b678f7fe 100644
--- a/object-file.c
+++ b/object-file.c
@@ -1055,7 +1055,7 @@ int for_each_file_in_obj_subdir(unsigned int subdir_nr,
 		strbuf_add(path, de->d_name, namelen);
 		if (namelen == algop->hexsz - 2 &&
 		    !hex_to_bytes(oid.hash + 1, de->d_name,
-				  algop->rawsz - 1)) {
+				  algop->rawsz - 1, HEX_KIND_MIXED)) {
 			oid_set_algo(&oid, algop);
 			memset(oid.hash + algop->rawsz, 0,
 			       GIT_MAX_RAWSZ - algop->rawsz);
