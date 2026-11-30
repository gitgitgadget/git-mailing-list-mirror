Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075926;
	b=awRyDOM+GJUV3HheuhmOdtVQ7fjqXJt/vT5a5PIa5YmL5NC9Gi5sQlVYXLO53WELzd8T
	 uW4XzVRxkDt66ZXQunH2ZKHRfKm3gIfFoYepqHqXMSpj/lVAIu733XHas5tGZNGEfpCCH
	 WT0yibp2l1fRqvgNgUnJebBK6Z/dcyWhajAhB0VdYrF5qshz9DsDNegEqHS6A6UbVaFV8
	 FEGUoDMGy/0DncLsT0tj/hNXSJ6gvICPPxAY6zPES3+lNozX6I8We0hUoAG+JLeERqAYo
	 tKOfivuVsaDw1gF2EFGMtH+CR0JzF5/QlRiCVlxpZ91QRN1DAPulDydoeuzI5KfDJSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KkManeraNDThkJHOT5FkzSe2NzUTA02Cx5N1D9PTI5o=;
	b=l89M1wMaV74fBdX4h8oDbR558L9IxkSjaJQg1T59rplBAMWOGkvoRF8FvKlOfFu81TS6
	 CBN1ITeCuh2OdkqC2u78+iERcOCYh8EDYnVjMYEqdMf5c6IauR7quY1WU+wZ6XCzAPIOE
	 HDLhoQglfGFE7ZnWZemS2sCHIttk7b+kew/IHXbAv8eTkfGXfdvV1C5AfwMHflB6e1v54
	 cBiXROxtMawT35FX98XEMglKxLJUg8mLFYSPRTvjiTHWhsFH/RVhQ/IHg5pR/WKEkcQKG
	 h99G/I9da/K5Gb6a/Ako+PfSVEXrFg7/AsgEk8T0RPEkYMhADAt9LX9NCTOpr5+IqWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TapTq7f/";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF42606A683
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 21:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF42606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TapTq7f/
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6de2f213b7aso4536441eaf.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075925; x=1796680725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KkManeraNDThkJHOT5FkzSe2NzUTA02Cx5N1D9PTI5o=;
        b=TapTq7f/3oXmtemETlLVuCHCD5MixtLhCLbzB2yrmh3g0G+lSDrP0Jpf4RVGcUFUbJ
         4TRT7GeYF86Fio2FUfd8LmkLTIf7UcX5oyO3gtZTYVtH0z8g6GQ+NtD4gGxMwKBcK+Eq
         sn51mYh0ObWb4Q1IdxPMCu17sYFOKePdJiW2K9hMRYGF6qjpvyScRMGoi0G4/qHysJFR
         7/+R8oeHb1mbs2dVF26ricUgQJjDIshAOvih9ubuCinc3jlfz0L2uZVtvdZKhe3CuxSa
         9JSiKVZcHFeFKXlcL/KWjOEjDhmxzvgRJrjGoNWahyYoWx8itow+glbA7QKCM490NIfX
         uIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075925; x=1796680725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KkManeraNDThkJHOT5FkzSe2NzUTA02Cx5N1D9PTI5o=;
        b=R/F/xCEoOdw0iSEtUFWLDkhiDebhVkF8G3DHf7MaIf0BBPVOOkrQpa6sMFD8srzDXx
         AK0awx6qXiF+wWDRTCGeP4OLJ1z5/GJXrZS+MVdP9u54lv58gOjnnyVAZ68FWjqFpmUN
         vXTjRbt3qtE+VwG9Of3qApHQF7+s0ESnI5zKXzpjdGpAY5L9jk6L5Acme5SfNQS3bY0l
         3ICV632h3X/sOdhJXmMdmjJ4FCzeQF2E2GEuTDIS7sVXhHtDKG7Hcr0eZF8w1vk6Y71S
         xm5cmRt66rSdxn4839cOzQHPJgkRN1FrDlyzQh4kqbiDucm3VRpwyBXnsRUTllk9JHAO
         kWuQ==
X-Gm-Message-State: APuU4Z+c7NLSncDONzGTwpcHtPOl3jErzz4bT6vxUYxQz5ZRPK7po4Bc
	G5CNH8p4dQ63FMdEystg9y1c6Kr5t8Inmf395PFmh0l2MgZN4PBGGEXOeZZRKA==
X-Gm-Gg: AZFdTZc9hXyndowL1fQFfML3/jkF5PxlougcRXXCtG1OptohkzGthGEtaT0yxxm0kw8
	Xh5v14eIP7fd2BMeeRlwEKOG+1zv2tceDn42pTBNirBv9IQU2FEcWRGkG4DWx52px68xZyEXL1h
	Y/EVQks2yU2O0Fm0CXDKLF+DQGx5emfmxwWcMBJUacixF7exTaWCTCUlKn6ixbMCIfT62o/ye4e
	SKYl1zz4ljKL9JxGnptIGSnLP3BIFaFJA3ygXj3t195lUdY4xY5lhL+Y9TWuMMe4XrYg1wvwuf4
	22k457apLWlxSI6qt+Iofuoet+ROojJFRGL+mghrM+5hCNDL2B5+lgxhACgGEUaKjmz/0u6Hi26
	IE2CBOdRVP+R1P8HD+QH/ahPlM13wLVlleZsKIJk5fCSbl6Uk4XjRDjC6chWWOytxFLhAbpIfZF
	UJpX5SJ4ZyA/osP8VEU1vRdTu1KiLD/n+E1dpxuKZLrU5sSKtJ8NSunVJQrIZg42RA3l+qHG3P/
	c0iPbtSwFKGzXhzMsI0rJ9lIvIF+sWRgGjSZQ10jsCroGRCAB0ENqcUqGRCJBsLOEOBFrBWwfJu
	jzRFe9yrxvPFZnEwyutG32pycMdAR3wxD5XgxBNTrSMKkS8TNIofGS+4galMb3hNM9Jq7dG3uTL
	fdQndWpTl+JMd
X-Received: by 2002:a05:6820:2226:b0:71b:825e:86d6 with SMTP id 006d021491bc7-71b825e9114mr15979428eaf.75.1796075925538;
        Mon, 30 Nov 2026 13:58:45 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b37c52ae6sm23479986eaf.0.2026.11.30.13.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:45 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 5/5] builtin/multi-pack-index: de-globalize options handling
Date: Mon, 30 Nov 2026 15:55:01 -0600
Message-ID: <d8ac438101939336c17481b18ab8f3636aaabbd5.1796075503.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796075503.git.jltobler@gmail.com>
References: <cover.1796075503.git.jltobler@gmail.com>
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
 builtin/multi-pack-index.c | 77 +++++++++++++++++++++++---------------
 1 file changed, 47 insertions(+), 30 deletions(-)

diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
index d3881aee6a11..eb5c77456b33 100644
--- a/builtin/multi-pack-index.c
+++ b/builtin/multi-pack-index.c
@@ -62,7 +62,7 @@ static char const * const builtin_multi_pack_index_usage[] = {
 	NULL
 };
 
-static struct opts_multi_pack_index {
+struct opts_multi_pack_index {
 	char *object_dir;
 	const char *preferred_pack;
 	const char *incremental_base;
@@ -70,8 +70,7 @@ static struct opts_multi_pack_index {
 	unsigned long batch_size;
 	unsigned flags;
 	int stdin_packs;
-} opts;
-
+};
 
 static int parse_object_dir(const struct option *opt, const char *arg,
 			    int unset)
@@ -85,9 +84,9 @@ static int parse_object_dir(const struct option *opt, const char *arg,
 	return 0;
 }
 
-static struct odb_source_packed *handle_object_dir_option(struct repository *repo)
+static struct odb_source_packed *handle_object_dir_option(struct repository *repo,
+							  const char *object_dir)
 {
-	const char *object_dir = opts.object_dir;
 	struct odb_files_dir *dir;
 
 	if (!object_dir)
@@ -110,20 +109,22 @@ static struct odb_source_packed *handle_object_dir_option(struct repository *rep
 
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
@@ -147,7 +148,8 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 				      const char *prefix,
 				      struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		OPT_STRING(0, "preferred-pack", &opts.preferred_pack,
 			   N_("preferred-pack"),
 			   N_("pack for reuse when computing a multi-pack bitmap")),
@@ -172,7 +174,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 	opts.flags |= MIDX_WRITE_BITMAP_HASH_CACHE;
 
-	repo_config(repo, git_multi_pack_index_write_config, NULL);
+	repo_config(repo, git_multi_pack_index_write_config, &opts);
 
 	trace2_cmd_mode(argv[0]);
 
@@ -200,7 +202,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 				   options);
 	}
 
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
 	if (opts.stdin_packs) {
 		struct string_list packs = STRING_LIST_INIT_DUP;
@@ -214,6 +216,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 		string_list_clear(&packs, 0);
 		free(opts.refs_snapshot);
+		free(opts.object_dir);
 
 		return ret;
 
@@ -223,6 +226,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 			      opts.refs_snapshot, opts.flags);
 
 	free(opts.refs_snapshot);
+	free(opts.object_dir);
 	return ret;
 }
 
@@ -230,13 +234,14 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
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
 		OPT_STRING(0, "base", &opts.incremental_base, N_("checksum"),
 			   N_("base MIDX for incremental writes")),
 		OPT_BIT(0, "bitmap", &opts.flags, N_("write multi-pack bitmap"),
@@ -250,7 +255,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 		OPT_END(),
 	};
 
-	repo_config(repo, git_multi_pack_index_write_config, NULL);
+	repo_config(repo, git_multi_pack_index_write_config, &opts);
 
 	trace2_cmd_mode(argv[0]);
 
@@ -272,7 +277,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 				   options);
 	}
 
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
 	m = get_multi_pack_index(packed_source);
 
@@ -300,6 +305,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 	ret = write_midx_file_compact(packed_source, from_midx, to_midx,
 				      opts.incremental_base, opts.flags);
 
+	free(opts.object_dir);
 	return ret;
 }
 
@@ -307,11 +313,13 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
+	int ret;
 
 	trace2_cmd_mode(argv[0]);
 
@@ -323,20 +331,25 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_verify_usage,
 				   options);
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
 
-	return verify_midx_file(packed_source, opts.flags);
+	ret = verify_midx_file(packed_source, opts.flags);
+
+	free(opts.object_dir);
+	return ret;
 }
 
 static int cmd_multi_pack_index_expire(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
+	int ret;
 
 	trace2_cmd_mode(argv[0]);
 
@@ -348,22 +361,27 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_expire_usage,
 				   options);
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
+
+	ret = expire_midx_packs(packed_source, opts.flags);
 
-	return expire_midx_packs(packed_source, opts.flags);
+	free(opts.object_dir);
+	return ret;
 }
 
 static int cmd_multi_pack_index_repack(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	static struct option options[] = {
+	struct opts_multi_pack_index opts = { 0 };
+	struct option options[] = {
 		OPT_UNSIGNED(0, "batch-size", &opts.batch_size,
 		  N_("during repack, collect pack-files of smaller size into a batch that is larger than this size")),
 		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
+	int ret;
 
 	trace2_cmd_mode(argv[0]);
 
@@ -376,9 +394,12 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_repack_usage,
 				   options);
-	packed_source = handle_object_dir_option(repo);
+	packed_source = handle_object_dir_option(repo, opts.object_dir);
+
+	ret = midx_repack(packed_source, (size_t)opts.batch_size, opts.flags);
 
-	return midx_repack(packed_source, (size_t)opts.batch_size, opts.flags);
+	free(opts.object_dir);
+	return ret;
 }
 
 int cmd_multi_pack_index(int argc,
@@ -386,7 +407,6 @@ int cmd_multi_pack_index(int argc,
 			 const char *prefix,
 			 struct repository *repo)
 {
-	int res;
 	parse_opt_subcommand_fn *fn = NULL;
 	struct option options[] = {
 		OPT_SUBCOMMAND("repack", &fn, cmd_multi_pack_index_repack),
@@ -404,8 +424,5 @@ int cmd_multi_pack_index(int argc,
 	argc = parse_options(argc, argv, prefix, options,
 			     builtin_multi_pack_index_usage, 0);
 
-	res = fn(argc, argv, prefix, repo);
-
-	free(opts.object_dir);
-	return res;
+	return fn(argc, argv, prefix, repo);
 }
-- 
2.56.0

