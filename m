Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149196;
	b=zigDgZcEwKXP/LudaW8YUtkV4BIy6oWDJCU6ywtjP+9hnG+NW1R6fNjo9x8xGWAVqANb
	 ZEJjiVBH63Vl4QK2Fw1nPa+ZtIBntYhlfUHelKTi696kWHrMeFmNtH+tNV6JE5AG5dUhT
	 RBl/t8XSGtpOe5bG3gHq9CH2mC2hxeL1DY3rLzzzS6rMzS2KOpaJBbojAdh2pZAQbdkyJ
	 y9TARcqpaUUkgcPwdCeVdp68YX9FlckownKBS5DjX7546GDpbhMTS9UoR5jHsiy8MLxDr
	 Zz87jX4DQRK6eE2XYapL1eLLcTME+RQPuzZSjL0CHSSlVed9T0PIHUQwdIN/JNqqtig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=49B0XXLA7QDF0xlOPEF2q6/HfeqVQ3LeLEtRm5gnIik=;
	b=UagYEgk75M1la2yfUrHf5xzMLnPQT9QPy2o1Zxq5em0xuBNkqEjQXM9SOy879jsG/meD
	 wFujBFfa63v6lzs9sKjYA9BF7PdaW9mGCNEzAs79YPA3/JPl61nJ/c5cGBl76OhxhVu9Y
	 nGJ3V9XUVzq2gkWw7DlEr7YZnQx7818T54dYbm8qbY1npqTihdTxr9vBmSFpN5u9eth9W
	 sJ/n0Y7d9exHk9sCidFBf5El++PsLBmQvgVy8ltTR2BAKO9tpV9GXsv/K1vpn+6QdvZwZ
	 KdVNRZx5sS83iBVaKkKjzmeHfeQUxyHi48lx8EMEjJiuUAGP5vYOdYf/gxW76bI2zjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xA1alQIW;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F46606A329
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 18:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xA1alQIW
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8629fc8ad64so6450800a34.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 10:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149195; x=1796753995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49B0XXLA7QDF0xlOPEF2q6/HfeqVQ3LeLEtRm5gnIik=;
        b=xA1alQIWCwPVo++vvurf31iqRr5aNG4wNFSCinDzhZCjaziRtyG7O70cAFOjz5F3ux
         c5pK4Ul+gAepQuFsnjH9NeU4+uSQw1RhTKoRr4rEHJeHSw+4ysXZv+ZZX7urFIETiG3H
         buVgLUjuG5wZJ3VQQJsOkC4IdjRhn4Zkng+nnC6NYsmx4cGUxBhMfAGKg6du/5AB+Xqo
         GD+Q2Bdd1CKQTihik6nHgk0ZjvkLv9S0pH1BpkUuKLPYjaG/Q61yG2CSq+4Zt3C1BmEQ
         PAXo/pk3Kc9H0sNWp1ghX4gW0UVNkTmsEW265afzAFFM93MbY0EbShjHmZc6MCaME5NL
         PvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149195; x=1796753995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49B0XXLA7QDF0xlOPEF2q6/HfeqVQ3LeLEtRm5gnIik=;
        b=FnqtQ8XAVkOLzMwZ+wTbFNmrmzFKxaS5L3Fo3f7RN7k05hHgZc1ZpNg+bmtPqYIvsF
         E/Wfl5BOzhcANx1wUOUKm2m89ra2Q47HW1qIpsjANSmfjJFTk3JwAlyGWXSeeA5mK2US
         X5W1MG23WdoMVHpLxFGbXXaREkRcuEpN9q1IA1AQlOq3skGvfCgv72/XxeeGnG276xca
         4uHsq8B1VwzPEGjHRjfl5cn5iP7CCZV/yrPKqkc3Q6rLHZJN/Orl7YmrLcq+jHkT3wL6
         qg5ethcEckqkLQJZ7VKpxRr28KR15qkpmc/W04qfQ1zVkQCzF15mfHMWd0S9z/2eMI3d
         ayvg==
X-Gm-Message-State: APuU4Z8OczOyJpfZABtsWWr1mFURo1y9lc0OKOElsKljygTyq8+TfMoW
	MJa2Y58CV/Y8b0r4ZzSqER12PUADOZAJ41GNnv5bWb/nQIENeCqh/3s+NqgjBA==
X-Gm-Gg: AZFdTZd1OWwoW/LrskIo0AZ3+4xHjG8pRLctkKlErCC+9Y2Fyh7U/ZLHL9qocDeiNuL
	wExZzt8u0dkZ8oFs+VubfXeCXPsn0t0zxXh6icrZb+kE1KzDvWCXa8JKfiq3swTRmHlnH/atKpC
	T4l7mHb52aafZyl2kZMUW45ibyT0dMQhE8w2zDMmxC3HgdnfdgN+QSOy4RtZW/vS0RIBBp8zn+b
	8lTvhRxTDMJU4SHYmRY0dTUdvZ17bjfpu3GthUUS9n1lPYia8u2kyi1X0OM04WeD1KqJesKjhuG
	05s323zduP5EMx1q1x5B+GlM4vTfzZ8cvvuIM2uRomjMd6YdtV8EuAh1dQCgUsgiH+2Unq6lJqu
	r1NR41oqWLoGqZYyZdGKDfQ3xX6adOFukW8TqQlecmE4ULpFjTmekel5PzSAtx0jZsrLdsdEdBC
	wsJt/POIctwlHjhCIv++wv0qVCwJkRMI32qEAuEIHD3hmm+am09F29TSKvNarYGiK9hoZLd0Frr
	mo7Ebt9ynUISISrqi0Dhu5YUEMEOyjbk0LnIx9+Iy4OsyL1ibHy8CsWUnFAWkdkKH8Hsa0SpPt9
	KMlfcHOpmScEqjttW4qOFFFf9EuLqLX98yoaDV4IYm4F3Mn0X1yLMlFlqF6SGPpKhUY7QbLfMbY
	csHMaVcw4mBoL
X-Received: by 2002:a05:6830:4123:b0:826:b77:adef with SMTP id 46e09a7af769-86315625055mr43577429a34.14.1796149195428;
        Tue, 01 Dec 2026 10:19:55 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm16701271a34.7.2026.12.01.10.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:19:55 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	Justin Tobler <jltobler@gmail.com>
Subject: [PATCH v2 5/5] builtin/multi-pack-index: de-globalize options handling
Date: Tue,  1 Dec 2026 12:16:16 -0600
Message-ID: <46a59a5daf5200f840832cbf25430a9a6cbfedad.1796147221.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796147221.git.jltobler@gmail.com>
References: <cover.1796147221.git.jltobler@gmail.com>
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

The options for git-multi-pack-index(1) are stored in a global variable
even though each option is only needed by the subcommand that parses it.
The config callback for the "write" and "compact" subcommands also
accesses the options, but they can just as well be passed to it via the
callback data.

Now that `cmd_multi_pack_index()` no longer parses any of these options
itself, nothing requires them to be global anymore. Refactor each
subcommand to track its options in a local variable and pass them to the
config callback accordingly. With this change, no global state remains
in "builtin/multi-pack-index.c".

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 builtin/multi-pack-index.c | 54 ++++++++++++++++++++------------------
 1 file changed, 29 insertions(+), 25 deletions(-)

diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
index 7dfae23411bc..ac99fec7d3c5 100644
--- a/builtin/multi-pack-index.c
+++ b/builtin/multi-pack-index.c
@@ -62,7 +62,7 @@ static char const * const builtin_multi_pack_index_usage[] = {
 	NULL
 };
 
-static struct opts_multi_pack_index {
+struct opts_multi_pack_index {
 	const char *object_dir;
 	const char *preferred_pack;
 	const char *incremental_base;
@@ -70,11 +70,11 @@ static struct opts_multi_pack_index {
 	unsigned long batch_size;
 	unsigned flags;
 	int stdin_packs;
-} opts;
+};
 
-static struct odb_source_packed *handle_object_dir_option(struct repository *repo)
+static struct odb_source_packed *handle_object_dir_option(struct repository *repo,
+							  const char *object_dir)
 {
-	const char *object_dir = opts.object_dir;
 	struct odb_files_dir *dir;
 
 	if (!object_dir)
@@ -95,20 +95,22 @@ static struct odb_source_packed *handle_object_dir_option(struct repository *rep
 
 static int git_multi_pack_index_write_config(const char *var, const char *value,
 					     const struct config_context *ctx UNUSED,
-					     void *cb UNUSED)
+					     void *cb_data)
 {
+	struct opts_multi_pack_index *opts = cb_data;
+
 	if (!strcmp(var, "pack.writebitmaphashcache")) {
 		if (git_config_bool(var, value))
-			opts.flags |= MIDX_WRITE_BITMAP_HASH_CACHE;
+			opts->flags |= MIDX_WRITE_BITMAP_HASH_CACHE;
 		else
-			opts.flags &= ~MIDX_WRITE_BITMAP_HASH_CACHE;
+			opts->flags &= ~MIDX_WRITE_BITMAP_HASH_CACHE;
 	}
 
 	if (!strcmp(var, "pack.writebitmaplookuptable")) {
 		if (git_config_bool(var, value))
-			opts.flags |= MIDX_WRITE_BITMAP_LOOKUP_TABLE;
+			opts->flags |= MIDX_WRITE_BITMAP_LOOKUP_TABLE;
 		else
-			opts.flags &= ~MIDX_WRITE_BITMAP_LOOKUP_TABLE;
+			opts->flags &= ~MIDX_WRITE_BITMAP_LOOKUP_TABLE;
 	}
 
 	/*
@@ -132,7 +134,8 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 				      const char *prefix,
 				      struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_STRING(0, "preferred-pack", &opts.preferred_pack,
 			   N_("preferred-pack"),
@@ -157,7 +160,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 	opts.flags |= MIDX_WRITE_BITMAP_HASH_CACHE;
 
-	repo_config(repo, git_multi_pack_index_write_config, NULL);
+	repo_config(repo, git_multi_pack_index_write_config, &opts);
 
 	trace2_cmd_mode(argv[0]);
 
@@ -185,7 +188,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 				   options);
 	}
 
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
 	if (opts.stdin_packs) {
 		struct string_list packs = STRING_LIST_INIT_DUP;
@@ -215,13 +218,14 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 					const char *prefix,
 					struct repository *repo)
 {
+	struct opts_multi_pack_index opts = { 0 };
 	struct multi_pack_index *m, *cur;
 	struct multi_pack_index *from_midx = NULL;
 	struct multi_pack_index *to_midx = NULL;
 	struct odb_source_packed *packed_source;
 	int ret;
 
-	static struct option options[] = {
+	struct option options[] = {
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_STRING(0, "base", &opts.incremental_base, N_("checksum"),
 			   N_("base MIDX for incremental writes")),
@@ -235,7 +239,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 		OPT_END(),
 	};
 
-	repo_config(repo, git_multi_pack_index_write_config, NULL);
+	repo_config(repo, git_multi_pack_index_write_config, &opts);
 
 	trace2_cmd_mode(argv[0]);
 
@@ -257,7 +261,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 				   options);
 	}
 
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
 	m = get_multi_pack_index(packed_source);
 
@@ -292,7 +296,8 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
@@ -308,7 +313,7 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_verify_usage,
 				   options);
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
 	return verify_midx_file(packed_source, opts.flags);
 }
@@ -317,7 +322,8 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
@@ -333,7 +339,7 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_expire_usage,
 				   options);
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
 	return expire_midx_packs(packed_source, opts.flags);
 }
@@ -342,7 +348,8 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_UNSIGNED(0, "batch-size", &opts.batch_size,
 		  N_("during repack, collect pack-files of smaller size into a batch that is larger than this size")),
@@ -361,7 +368,7 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_repack_usage,
 				   options);
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
 	return midx_repack(packed_source, (size_t)opts.batch_size, opts.flags);
 }
@@ -371,7 +378,6 @@ int cmd_multi_pack_index(int argc,
 			 const char *prefix,
 			 struct repository *repo)
 {
-	int res;
 	parse_opt_subcommand_fn *fn = NULL;
 	struct option options[] = {
 		OPT_SUBCOMMAND("repack", &fn, cmd_multi_pack_index_repack),
@@ -389,7 +395,5 @@ int cmd_multi_pack_index(int argc,
 	argc = parse_options(argc, argv, prefix, options,
 			     builtin_multi_pack_index_usage, 0);
 
-	res = fn(argc, argv, prefix, repo);
-
-	return res;
+	return fn(argc, argv, prefix, repo);
 }
-- 
2.56.0

