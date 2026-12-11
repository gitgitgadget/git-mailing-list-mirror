Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000806;
	b=2AM/IB8Q2bTzuE1jwrrkC8z6yt2A9IlsC+0jb+B8XylyGCsFdIKQDj2TgyP58ULpkg/5
	 TsSlBep6deSjybMlbpkRz1PHvgooS0HDGhHAp/Jsb+HGfJoR1NCPJQQGW8qtBYYVcjWIg
	 B8HldPJyd5xo0f2rGeLOFy6PLZQgCZ4iz+J2Z5KF9ecNNxgEWwCEKupMslOrpnJC7PeYq
	 Kwsi05ySWipBpSOuFSXz/WgwgEu1PfXEs/l84XBxcQ++Uo7S6lUiJgmwHNxBNbchmnVvp
	 lBj5HoqRtISf73S2x02Gjp1etlNb64ESTgZs34djfXgQeSKd0v67g6xk7rjOo5o6C4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l+rkT5MmSnlVl6EgefKC8tOjywaL7gFLv3Heeg4nQ4M=;
	b=J0xAvdprVTWT35W2uLxsUB3UfB35xSsN1md7zfGWzOO1NxXlKvaR+lOtAIqDFyDcdh3P
	 5CWRYJzdko5eOzbFBtpzIHh+KiYLEYZXF6SZw+y8snjF3g53Myrf1q64v5/rcqwudG5a9
	 AU4/RnWMMwc0m/Mhp9F+mBJJyD2T1QvCuLoam6ScncEzM/bSCaKKufd2hmoEfltWVnQzG
	 ZOMJs+loamJ4aHEzQvAYepbe+0mV2zmKf9ZfJXapMgOM4LjZaJxM+GCecnvYNCmWL/1UY
	 yLg69zg8fWtbIJqhIXJmdaZq9h8OXlxzOUqZPI7FTDDBPLf8ftTTao1VNPEREfUEvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRHuzO+8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF86606A338
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF86606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRHuzO+8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso5780665e9.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000804; x=1797605604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+rkT5MmSnlVl6EgefKC8tOjywaL7gFLv3Heeg4nQ4M=;
        b=jRHuzO+8qpltuVFpvf+AvKSxzkul8kAs077SSuG0qfWnKxywrNIdP1qLxrR4RUTWx/
         LBc959AEmJIn/CRN6XSN7fwBszOxxqT50yEJ5df5BsnxO15b2uylyIymNC/ew4zmfBTt
         tyXIkDCa/Uses+qzFaatOqPc/tPq8eVj5ma8LCsDMxsBRG7LcPrMyo8TuKjBzeqsC+qA
         0IQ+oopfM8fyFmmU30aw+gRaaL1RTwrrvp4hdh+CAO98aPWzegiLKRAOgsMQZhx77OJ1
         /q1hY0ISTWqDQ5uLqSkfvB34g4kGxir5LalzyaquG5Mu53kN/j/Cd0vpRmJhlh11lkfT
         h3gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000804; x=1797605604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l+rkT5MmSnlVl6EgefKC8tOjywaL7gFLv3Heeg4nQ4M=;
        b=Bxh2Gf2Vr2b5oHoAfTLUhPGZMRMvhxPkO8/udum/9njyghlNpTzc6bymPWRm34GNA0
         TjKhOCtFxRnEL/Wenr6P4uZIiJy5+OBO++fb18+rcAZF9lcppMwZGgFOoDUGf3L9pd/a
         HrrSbnB6Gl7RumIftPxeZB86J00gX2x5mKQXNNHwtbEmFP5waCwlcchN1cOWA3jrhDKe
         TMXDygIm+knlIwbK/lCz2GuDmziW5rBvry2GZHuJwpqWMs+ziOgYCJGXAGibar/aNOwp
         O+D47gz5TgCnUSjl6ip12J4A/BX+ZrqoPOnMEFzMMWmeccXTtCDkGh5fG+FP+jIwUE+T
         Hjzg==
X-Gm-Message-State: APuU4Z/6ADBkoPBehsv5pIdDrfjEXaUzKB7DVFv1c8a3IPnnmhCmkBZV
	kqm0RSnc5cya0XggmW+ULpNeZbxhHd2hdYKlvlRWvaX5fPcYQMY86Kd0DudQrw==
X-Gm-Gg: AZFdTZdxXNOaTVV8YiPhaSHHhsfdxdZhjaOBOzGfu98n6Vca9WsixHVUT6OqAjWKMzz
	s5KOdk+ieQIkb7i14SBf302Tayj/21dnV7P7i9HsfKRt+95tsODYKWOnyXwlqfxQwTMdhNaBOFD
	9FK9ZuX2vft+uxvCUYoAEuH8rHDQbpC5U4kaVjjoPbq7eWDM8scA6WFIIj14Dewt5CAkSchsfD4
	y1dqk4Lrw1/y4NOnhnVlxOb5nr3S4U4DQzPUqcfQ84GtEJEBkSIqjqnpZJFnlxOhqpISIF1XHEU
	l+6/HaIb+d4GLSUSNqS7g7/tumz3A7LVmJSWKxF8q4gwj7flcFeOny2t7r3cnaIcI7dAhmpABKf
	ememkE7sOeOx+hurBGSq2n9YzslZ/g8P5IP7YHp/57vYf7T0kATOPvrFvQnNGY+tDGN3Jwlj76g
	5KaJ5RaXIUlQY0NkkGLc1JbTtjc5UjW4gQhnXI3g80sYt2eQrGBv3kPFrZi+xPoQt36lByyNuIv
	sVzLH5Vx0TgwHeBYvsXQYmk0oRNeM5BOYGYKRihVsRj/yej038xM0aGHkRucldfQD0syirj3TPT
	L5aSKp7qF4TJrvVjt52xMMD0tw1EprkeaWxeoXd6/11KGHRIiWwyBu3XZH1dWzPt5wqbuEt+m5+
	QFwjmMrjibRHVBwVQmf6/JuFYmm96PAKnfq8u2WMHkhTwaafjJ2lhut5yhnQyRcxVnyygqCg2dC
	M+en9YXy/VUV05ZpIBL+wZC8Vm/Bv4MMt2DSUR1pY=
X-Received: by 2002:a05:600c:5248:b0:4bc:ae4:81f2 with SMTP id 5b1f17b1804b1-4bc279f8e56mr59103365e9.9.1797000803993;
        Fri, 11 Dec 2026 06:53:23 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:23 -0800 (PST)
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
Subject: [PATCH v3 06/10] odb: implement interoperability functions
Date: Fri, 11 Dec 2026 15:53:08 +0100
Message-ID: <20261211145301.1583113-18-christian.couder@gmail.com>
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

From: "brian m. carlson" <sandals@crustytoothpaste.net>

An object database running with a compatibility algorithm needs a way
to map object IDs from one algorithm to another and to write mappings
into the repository.  Add these functions and implement them for the
"files" backend and for the "loose" and "packed" sources it is made of,
so that we can use them in the future.

Like when reading objects, the "files" backend looks up mappings in all
of its object directories. It starts with the main one and continues
with alternates, which is what the loose object map code already does.

A mapping is first searched in all the directories. If it's not found,
the loose object maps of all the directories are reloaded, and all the
directories are checked again, as another process may have written new
mappings in the meantime. New mappings are only written into the main
object directory, which is also where new objects are written.

Note that the "packed" sources don't write any information, since that
will be written when we index the pack, and they don't currently read
any information, since we don't yet have support for pack index v3,
which we'll need to read this properly.  This functionality will come
in a future commit.  Like for the other unsupported write callbacks,
the packed sources return an error if asked to write.

As the new write_oid_map() callback may be asked to keep a mapping only
in memory, let's make loose_add_oid_map() in "odb/source-loose.c" take
an `enum odb_write_oid_map_flags flags` argument, so that it writes the
mapping to disk only when ODB_WRITE_OID_MAP_WRITE is set.  The existing
callers that add a mapping when writing a loose object pass this flag.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 odb.c               | 17 ++++++++++++
 odb.h               | 23 ++++++++++++++++
 odb/source-files.c  | 47 ++++++++++++++++++++++++++++++++
 odb/source-loose.c  | 44 +++++++++++++++++++++++++++---
 odb/source-packed.c | 19 +++++++++++++
 odb/source.h        | 65 +++++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 212 insertions(+), 3 deletions(-)

diff --git a/odb.c b/odb.c
index 4d4fc4a571..ce75f1bdb5 100644
--- a/odb.c
+++ b/odb.c
@@ -625,6 +625,23 @@ int odb_count_objects(struct object_database *odb,
 	return ret;
 }
 
+int odb_read_oid_map(struct object_database *odb,
+		     const struct object_id *src,
+		     const struct git_hash_algo *to,
+		     struct object_id *dest,
+		     enum odb_read_oid_map_flags flags)
+{
+	return odb_source_read_oid_map(odb->source, src, to, dest, flags);
+}
+
+int odb_write_oid_map(struct object_database *odb,
+		      const struct object_id *oid,
+		      const struct object_id *compat_oid,
+		      enum odb_write_oid_map_flags flags)
+{
+	return odb_source_write_oid_map(odb->source, oid, compat_oid, flags);
+}
+
 /*
  * Return the slot of the most-significant bit set in "val". There are various
  * ways to do this quickly with fls() or __builtin_clzl(), but speed is
diff --git a/odb.h b/odb.h
index 857637f980..7f29138fd8 100644
--- a/odb.h
+++ b/odb.h
@@ -650,6 +650,29 @@ static inline int odb_write_object(struct object_database *odb,
 
 struct odb_stream;
 
+enum odb_read_oid_map_flags {
+	/* Reload this source to obtain any new information. */
+	ODB_READ_OID_MAP_RELOAD = (1 << 0),
+};
+
+int odb_read_oid_map(struct object_database *odb,
+		     const struct object_id *src,
+		     const struct git_hash_algo *to,
+		     struct object_id *dest,
+		     enum odb_read_oid_map_flags flags);
+
+enum odb_write_oid_map_flags {
+	/*
+	 * Serialize this data to disk instead of persisting it only in memory.
+	 */
+	ODB_WRITE_OID_MAP_WRITE = (1 << 0),
+};
+
+int odb_write_oid_map(struct object_database *odb,
+		      const struct object_id *oid,
+		      const struct object_id *compat_oid,
+		      enum odb_write_oid_map_flags flags);
+
 int odb_write_object_stream(struct object_database *odb,
 			    struct odb_stream *stream,
 			    struct object_id *oid);
diff --git a/odb/source-files.c b/odb/source-files.c
index e2b7b3e334..dbd4f98e8f 100644
--- a/odb/source-files.c
+++ b/odb/source-files.c
@@ -1291,6 +1291,51 @@ struct odb_files_dir *odb_source_files_find_dir(struct object_database *odb, con
 	return dir;
 }
 
+static int odb_source_files_read_oid_map_1(struct odb_source_files *files,
+					   const struct object_id *src,
+					   const struct git_hash_algo *to,
+					   struct object_id *dest,
+					   enum odb_read_oid_map_flags flags)
+{
+	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
+		int ret;
+
+		ret = odb_source_read_oid_map(&dir->loose->base, src, to, dest, flags);
+		if (ret != -1)
+			return ret;
+		ret = odb_source_read_oid_map(&dir->packed->base, src, to, dest, flags);
+		if (ret != -1)
+			return ret;
+	}
+
+	return -1;
+}
+
+static int odb_source_files_read_oid_map(struct odb_source *source,
+					 const struct object_id *src,
+					 const struct git_hash_algo *to,
+					 struct object_id *dest,
+					 enum odb_read_oid_map_flags flags)
+{
+	struct odb_source_files *files = odb_source_files_downcast(source);
+	int ret = odb_source_files_read_oid_map_1(files, src, to, dest, flags);
+
+	if (ret != -1 || (flags & ODB_READ_OID_MAP_RELOAD))
+		return ret;
+
+	return odb_source_files_read_oid_map_1(files, src, to, dest,
+					       flags | ODB_READ_OID_MAP_RELOAD);
+}
+
+static int odb_source_files_write_oid_map(struct odb_source *source,
+					  const struct object_id *oid,
+					  const struct object_id *compat_oid,
+					  enum odb_write_oid_map_flags flags)
+{
+	struct odb_source_files *files = odb_source_files_downcast(source);
+	return odb_source_write_oid_map(&files->dirs->loose->base, oid, compat_oid, flags);
+}
+
 struct odb_source_files *odb_source_files_new(struct object_database *odb,
 					      const char *payload,
 					      enum odb_new_flags flags)
@@ -1333,6 +1378,8 @@ struct odb_source_files *odb_source_files_new(struct object_database *odb,
 	files->base.write_object = odb_source_files_write_object;
 	files->base.write_object_stream = odb_source_files_write_object_stream;
 	files->base.begin_transaction = odb_source_files_begin_transaction;
+	files->base.read_oid_map = odb_source_files_read_oid_map;
+	files->base.write_oid_map = odb_source_files_write_oid_map;
 	files->base.optimize = odb_source_files_optimize;
 	files->base.optimize_required = odb_source_files_optimize_required;
 	files->base.generate_pack = odb_source_files_generate_pack;
diff --git a/odb/source-loose.c b/odb/source-loose.c
index 111e7c877e..0717c181a8 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -857,7 +857,8 @@ static int write_one_object(struct odb_source_loose *loose,
 
 static int loose_add_oid_map(struct odb_source_loose *loose,
 			     const struct object_id *oid,
-			     const struct object_id *compat_oid)
+			     const struct object_id *compat_oid,
+			     enum odb_write_oid_map_flags flags)
 {
 	/* The map is only allocated when a compatibility algorithm is in use. */
 	if (!loose->map)
@@ -869,6 +870,9 @@ static int loose_add_oid_map(struct odb_source_loose *loose,
 	if (loose->cache)
 		oidtree_insert(loose->cache, compat_oid, NULL);
 
+	if (!(flags & ODB_WRITE_OID_MAP_WRITE))
+		return 0;
+
 	return write_one_object(loose, oid, compat_oid);
 }
 
@@ -890,7 +894,8 @@ static int odb_source_loose_write_object(struct odb_source *source,
 		return -1;
 
 	if (compat_oid)
-		return loose_add_oid_map(loose, oid, compat_oid);
+		return loose_add_oid_map(loose, oid, compat_oid,
+					 ODB_WRITE_OID_MAP_WRITE);
 
 	return 0;
 }
@@ -1014,7 +1019,8 @@ static int odb_source_loose_write_object_stream(struct odb_source *source,
 	loose_cache_mark_seen(loose, oid);
 
 	if (compat)
-		err = loose_add_oid_map(loose, oid, &compat_oid);
+		err = loose_add_oid_map(loose, oid, &compat_oid,
+					ODB_WRITE_OID_MAP_WRITE);
 
 cleanup:
 	strbuf_release(&tmp_file);
@@ -1062,6 +1068,36 @@ static void odb_source_loose_reparent(const char *old_cwd,
 	loose->base.path = path;
 }
 
+static int odb_source_loose_read_oid_map(struct odb_source *source,
+					 const struct object_id *src,
+					 const struct git_hash_algo *to,
+					 struct object_id *dest,
+					 enum odb_read_oid_map_flags flags)
+{
+	struct odb_source_loose *loose = odb_source_loose_downcast(source);
+	/*
+	 * We may have loaded the object map at repo initialization but
+	 * another process (perhaps upstream of a pipe from us) may have
+	 * written a new object into the map.  If the object is missing,
+	 * let's reload the map to see if the object has appeared.
+	 */
+	if (flags & ODB_READ_OID_MAP_RELOAD)
+		loose_object_map_load(loose);
+	if (!loose->map)
+		return -1;
+	return loose_object_map_lookup(loose->map, src, to, dest);
+}
+
+static int odb_source_loose_write_oid_map(struct odb_source *source,
+					  const struct object_id *oid,
+					  const struct object_id *compat_oid,
+					  enum odb_write_oid_map_flags flags)
+{
+	struct odb_source_loose *loose = odb_source_loose_downcast(source);
+
+	return loose_add_oid_map(loose, oid, compat_oid, flags);
+}
+
 static void odb_source_loose_free(struct odb_source *source)
 {
 	struct odb_source_loose *loose = odb_source_loose_downcast(source);
@@ -1183,6 +1219,8 @@ struct odb_source_loose *odb_source_loose_new(struct object_database *odb,
 	loose->base.write_object = odb_source_loose_write_object;
 	loose->base.write_object_stream = odb_source_loose_write_object_stream;
 	loose->base.begin_transaction = odb_source_loose_begin_transaction;
+	loose->base.read_oid_map = odb_source_loose_read_oid_map;
+	loose->base.write_oid_map = odb_source_loose_write_oid_map;
 
 	if (!is_absolute_path(loose->base.path))
 		chdir_notify_register(odb_source_loose_reparent, loose);
diff --git a/odb/source-packed.c b/odb/source-packed.c
index 7fcbbb4fe9..3a30db839c 100644
--- a/odb/source-packed.c
+++ b/odb/source-packed.c
@@ -854,6 +854,23 @@ static void odb_source_packed_close(struct odb_source *source)
 	packed->midx = NULL;
 }
 
+static int odb_source_packed_read_oid_map(struct odb_source *source UNUSED,
+					  const struct object_id *src UNUSED,
+					  const struct git_hash_algo *to UNUSED,
+					  struct object_id *dest UNUSED,
+					  enum odb_read_oid_map_flags flags UNUSED)
+{
+	return -1;
+}
+
+static int odb_source_packed_write_oid_map(struct odb_source *source UNUSED,
+					   const struct object_id *oid UNUSED,
+					   const struct object_id *compat_oid UNUSED,
+					   enum odb_write_oid_map_flags flags UNUSED)
+{
+	return error("packed backend cannot write object ID mappings");
+}
+
 static void odb_source_packed_free(struct odb_source *source)
 {
 	struct odb_source_packed *packed = odb_source_packed_downcast(source);
@@ -1005,6 +1022,8 @@ struct odb_source_packed *odb_source_packed_new(struct object_database *odb,
 	packed->base.write_object = odb_source_packed_write_object;
 	packed->base.write_object_stream = odb_source_packed_write_object_stream;
 	packed->base.begin_transaction = odb_source_packed_begin_transaction;
+	packed->base.read_oid_map = odb_source_packed_read_oid_map;
+	packed->base.write_oid_map = odb_source_packed_write_oid_map;
 
 	if (!is_absolute_path(path))
 		chdir_notify_register(odb_source_packed_reparent, packed);
diff --git a/odb/source.h b/odb/source.h
index 7b56f51b82..11bc1df1c8 100644
--- a/odb/source.h
+++ b/odb/source.h
@@ -285,6 +285,42 @@ struct odb_source {
 	 */
 	int (*fsck)(struct odb_source *source,
 		    struct odb_fsck_options *options);
+
+	/*
+	 * This callback is expected to provide the mapping of an object from
+	 * the algorithm specified in `src` to the algorithm specified in `to`,
+	 * leaving the result in `dest`.  `flags` is a combination of `enum
+	 * odb_read_oid_map_flags` values: with ODB_READ_OID_MAP_RELOAD, the
+	 * source should reload its mapping data before the lookup, as another
+	 * process may have written new mappings in the meantime.
+	 *
+	 * The algo field in `src` must be set to a valid algorithm (specifically,
+	 * it must not be zero).  `to` must likewise point to a valid algorithm;
+	 * it must be non-NULL.
+	 *
+	 * The callback is expected to return 0 on success, -1 if the object is
+	 * not found, and a different negative error code on error.
+	 */
+	int (*read_oid_map)(struct odb_source *source, const struct object_id *src,
+			    const struct git_hash_algo *to, struct object_id *dest,
+			    enum odb_read_oid_map_flags flags);
+
+	/*
+	 * This callback is expected to write a mapping of an object between `oid`
+	 * and `compat_oid`.  `flags` is a combination of `enum
+	 * odb_write_oid_map_flags` values: with ODB_WRITE_OID_MAP_WRITE, the
+	 * mapping should be persisted to disk; otherwise it may only be kept in
+	 * memory.
+	 *
+	 * The algo fields in `oid` and `compat_oid` must be set to valid
+	 * algorithms (specifically, they must not be zero).
+	 *
+	 * The callback is expected to return 0 on success, and a negative
+	 * error code on error.
+	 */
+	int (*write_oid_map)(struct odb_source *source, const struct object_id *oid,
+			     const struct object_id *compat_oid,
+			     enum odb_write_oid_map_flags flags);
 };
 
 /*
@@ -540,4 +576,33 @@ static inline int odb_source_fsck(struct odb_source *source,
 	return source->fsck(source, opts);
 }
 
+/*
+ * Map the specified object ID into the specified algorithm.
+ *
+ * Returns 0 on success, -1 if the object is not found, and a different negative
+ * error code otherwise.
+ */
+static inline int odb_source_read_oid_map(struct odb_source *source,
+					  const struct object_id *src,
+					  const struct git_hash_algo *to,
+					  struct object_id *dest,
+					  enum odb_read_oid_map_flags flags)
+{
+	return source->read_oid_map(source, src, to, dest, flags);
+}
+
+/*
+ * Create a mapping between the two object IDs, which should be in the main and
+ * compatibility hash algorithms.
+ *
+ * Returns 0 on success, a negative error otherwise.
+ */
+static inline int odb_source_write_oid_map(struct odb_source *source,
+					   const struct object_id *oid,
+					   const struct object_id *compat_oid,
+					   enum odb_write_oid_map_flags flags)
+{
+	return source->write_oid_map(source, oid, compat_oid, flags);
+}
+
 #endif
-- 
2.56.0

