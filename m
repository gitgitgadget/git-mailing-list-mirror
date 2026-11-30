Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075926;
	b=ICDMGJkGDfPitfCSyl74TwqpRqP4xdZ+4ik1mbZM8ghzLLaDhxPKXraTsA7AUAEqAvMX
	 fDKQaR0FnVlONq0wwTOYaDfKqYqIg+VcIZIautHjUwczgb9P0/Ho/l8yvKdbYTR959aG/
	 +pvyCXZXqmlTdiWFcHHGjw34WUa1gv4asoO42aKzZaiwXtYFizIpXlImjJqOpFWE9G2Ek
	 G68g+OqSkGzM7ARhToHnGOriT3aeA0i/gRyR9IbtNe8xRDJ/JS2UReD149bSQ4kioCKiW
	 B3U9mn1J8OKcDWoXK49qbg/h0/rzF0+Sj8gYPxiZ0yU5jdNcOgvKepavsl4y0ddnuJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vDN6UPLV/PKxIqTchbUS7m0OeKJDdau3P7kqpcmdkME=;
	b=U+C11E7qF2vj/c8K1YQoGOjhpSLQq9f+xvxASUdQt3S3TlQgo2oZgNVfykZz1Uo8DHJm
	 Qq7Mwp1Sn4+KK1AIvKGTXvDh4TI2FGxyjl82aow8IfYUKxTKS8P+h/kwnePNQs/V6n2/H
	 KrfDif8ntjZvXYEycIvxiHWQ+q8K9UgvkEaAiZtr+Skqs5S8gUIyvqXvz8LGXvM5iP5Yz
	 i+sQV9RzbCebENn1NlGb+Wz7Lc6QWfMGu0Q9sBMQil1uvzbRh2Eo6xcZ7OtuHL62ZnJKd
	 eFlKlS5C2F0CRYRUvPELlm2PAdY25LIbWqeKIRWOZNiaoQp9L82388A6DqnAOq2MsFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjyrI0PB;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C9A606A333
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 21:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C9A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjyrI0PB
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71b30ed75a1so6247946eaf.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075925; x=1796680725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDN6UPLV/PKxIqTchbUS7m0OeKJDdau3P7kqpcmdkME=;
        b=KjyrI0PBIN9rzMebHfT0i6ZHf6o1lOqsRgx6R1GKfaNwDEmhAkLCOty5AnJyw2s/RV
         LLqABXp45r21P5Y4PXFQ0ZWSqd6Rg4rBaXZFYfzy7GjcvAy4fbYqlHYOqwFREU/j7gq8
         JSUehE4CZHiG4DHpnTaUIm4KnrwGhaCoRWKzoapJ3JCs6vVIxs/kT2wy8smdFoGlI82c
         Puxc4yo+LrQ3eKt6a2GuHSofl/WD7lNHMf1pxQDe0xySXgxD7sAK+24bp9LZkwZdFz6r
         C5FCQ4HmW1ttGLZYcO//LIoc3TlQVqwtOxgz04/w42UAuITPnAsyappM894LxGJ4aVdY
         VTIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075925; x=1796680725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vDN6UPLV/PKxIqTchbUS7m0OeKJDdau3P7kqpcmdkME=;
        b=uhV1c5CZgyRWOwIuxYMafaUCvQanAWuAPhCmPwKOaiSyCU/FVwgrd1Abh+6AxoGD7g
         CUXDBF9wL+ktHeSOZrNLq4s5N/1zn9Kw1/4yiAE1S67GbW77fao9EHVdWhXrWW2Ch38s
         0UeDnWe8TGBXb4yfDiMKd3gUjLQWzmZNMcpcDtTm0zpnOWDBQrkHaiMeIPJPtujW6JpH
         WDSiHy4zMMJpsiO7dV484tPuiRBw7A52zUxZfDEl9MsgfUkxlm8iiykgYlT7nHHH7uxT
         nz9m6RjL4I+7EkvLXaxzEcJgs1ZjFl/ntP8CtzoRE2bhfa0ipcSt9YIxS5I1OLnoym9A
         wBAg==
X-Gm-Message-State: APuU4Z+uoPP5qv6q6eDdjqyefjG9w9pXTr9Avxqs4lrA5Wzu2u37jtVp
	hbch5SXUGGdSJO8/MT89z+SvGl6jwSW7Z6cd07vM9re/cF9ID2ddE1fIm4uEhQ==
X-Gm-Gg: AZFdTZd1pn4ig1hHUQWFvmFC8uSUVHRHAU+DF4iea3k7z1SOJfahXgfiipUS5NGg7ll
	t/2LCwMI4z5poqHgzhtNcZlnXp6Z+prYobMkbl/gFmCpVdbwVXKKyIOHI3AlTkKQNHV9qruhn+U
	RPQyKuJPJJ2zN9yqO1QBIglwUo8XUAnxZw/K6G0wLp3IceARnSBIyRouTbgHIF4m+oeWlLySQ9C
	+jOnncLiWYDe71uZGCxBBx3L9bZvmocx+ADVJdazWAl+77LzwPbYrf5KijFMwdd4JgNwbtQCJD2
	zCIJFVXJxRckX1WLbdm5mTsiaXFn/pbUKjJe/yDnQ75ckTYKqQxgSqJiOKzq7l/lhLtnPdQLEWw
	uENnG2jZzk0ODsc3V1/57qBf1B8M4hX0tWcjWP6Ekt6/Z9YwvpCAHerqRWebZaia09nhl9Vl5fZ
	AcVEcK3++4lfrG2ya/7vDaGd2GnGGFloYAAiv2v7IegLIzEdh9eo/veXWSqqBc/uwtQ6VJgKRPH
	+bVi0vL2uFz+eQoHhUzj7XNhY17br/Eqv5gPBRFI0WRbWVPss6XPtHa15iZF+wzWB2jC6Ulgx1T
	P7G0DDxgNzfRWq9QpkzdVKKAJ00ixedlblwzGOzfmJwhSg8Ha1GU2LQtoXkd1xGZfhRPw8eEAGX
	V0/qeph3g+bWm
X-Received: by 2002:a05:6820:1353:b0:71b:c097:e22a with SMTP id 006d021491bc7-71bc097f9f8mr2248688eaf.87.1796075924925;
        Mon, 30 Nov 2026 13:58:44 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b37c52ae6sm23479986eaf.0.2026.11.30.13.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:44 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 4/5] builtin/multi-pack-index: simplify how common options are wired up
Date: Mon, 30 Nov 2026 15:55:00 -0600
Message-ID: <1c16a0988239253b3695c68c138b4b71ccc00de9.1796075503.git.jltobler@gmail.com>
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

All git-multi-pack-index(1) subcommands accept the "--object-dir=" and
"--progress" options. To avoid duplicating these common options, a
helper function concatenates them with the options array of each
subcommand. This works, but requires a separate options array to be
allocated and freed for every subcommand.

Define the common options via a preprocessor macro instead, which each
options array can include directly. This avoids the extra allocations
and is less verbose overall.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 builtin/multi-pack-index.c | 61 +++++++++++---------------------------
 1 file changed, 17 insertions(+), 44 deletions(-)

diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
index 2b4e2f0cce9e..d3881aee6a11 100644
--- a/builtin/multi-pack-index.c
+++ b/builtin/multi-pack-index.c
@@ -100,20 +100,13 @@ static struct odb_source_packed *handle_object_dir_option(struct repository *rep
 	return dir->packed;
 }
 
-static struct option common_opts[] = {
-	OPT_CALLBACK(0, "object-dir", &opts.object_dir,
-	  N_("directory"),
-	  N_("object directory containing set of packfile and pack-index pairs"),
-	  parse_object_dir),
-	OPT_BIT(0, "progress", &opts.flags, N_("force progress reporting"),
-		MIDX_PROGRESS),
-	OPT_END(),
-};
-
-static struct option *add_common_options(struct option *prev)
-{
-	return parse_options_concat(common_opts, prev);
-}
+#define MULTI_PACK_INDEX_COMMON_OPTIONS(opts) \
+	OPT_CALLBACK(0, "object-dir", &(opts)->object_dir, \
+	  N_("directory"), \
+	  N_("object directory containing set of packfile and pack-index pairs"), \
+	  parse_object_dir), \
+	OPT_BIT(0, "progress", &(opts)->flags, N_("force progress reporting"), \
+		MIDX_PROGRESS)
 
 static int git_multi_pack_index_write_config(const char *var, const char *value,
 					     const struct config_context *ctx UNUSED,
@@ -154,8 +147,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 				      const char *prefix,
 				      struct repository *repo)
 {
-	struct option *options;
-	static struct option builtin_multi_pack_index_write_options[] = {
+	static struct option options[] = {
 		OPT_STRING(0, "preferred-pack", &opts.preferred_pack,
 			   N_("preferred-pack"),
 			   N_("pack for reuse when computing a multi-pack bitmap")),
@@ -172,6 +164,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 			 N_("write multi-pack index containing only given indexes")),
 		OPT_FILENAME(0, "refs-snapshot", &opts.refs_snapshot,
 			     N_("refs snapshot for selecting bitmap commits")),
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
@@ -181,8 +174,6 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 	repo_config(repo, git_multi_pack_index_write_config, NULL);
 
-	options = add_common_options(builtin_multi_pack_index_write_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -211,8 +202,6 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	if (opts.stdin_packs) {
 		struct string_list packs = STRING_LIST_INIT_DUP;
 
@@ -247,8 +236,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 	struct odb_source_packed *packed_source;
 	int ret;
 
-	struct option *options;
-	static struct option builtin_multi_pack_index_compact_options[] = {
+	static struct option options[] = {
 		OPT_STRING(0, "base", &opts.incremental_base, N_("checksum"),
 			   N_("base MIDX for incremental writes")),
 		OPT_BIT(0, "bitmap", &opts.flags, N_("write multi-pack bitmap"),
@@ -258,13 +246,12 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 		OPT_NEGBIT(0, "write-chain-file", &opts.flags,
 			N_("write the multi-pack-index chain file"),
 			MIDX_WRITE_NO_CHAIN),
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 
 	repo_config(repo, git_multi_pack_index_write_config, NULL);
 
-	options = add_common_options(builtin_multi_pack_index_compact_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -287,8 +274,6 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	m = get_multi_pack_index(packed_source);
 
 	for (cur = m; cur && !(from_midx && to_midx); cur = cur->base_midx) {
@@ -322,14 +307,12 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	struct option *options;
-	static struct option builtin_multi_pack_index_verify_options[] = {
+	static struct option options[] = {
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
 
-	options = add_common_options(builtin_multi_pack_index_verify_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -342,8 +325,6 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 				   options);
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	return verify_midx_file(packed_source, opts.flags);
 }
 
@@ -351,14 +332,12 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	struct option *options;
-	static struct option builtin_multi_pack_index_expire_options[] = {
+	static struct option options[] = {
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
 
-	options = add_common_options(builtin_multi_pack_index_expire_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -371,8 +350,6 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 				   options);
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	return expire_midx_packs(packed_source, opts.flags);
 }
 
@@ -380,16 +357,14 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	struct option *options;
-	static struct option builtin_multi_pack_index_repack_options[] = {
+	static struct option options[] = {
 		OPT_UNSIGNED(0, "batch-size", &opts.batch_size,
 		  N_("during repack, collect pack-files of smaller size into a batch that is larger than this size")),
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
 
-	options = add_common_options(builtin_multi_pack_index_repack_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -403,8 +378,6 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 				   options);
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	return midx_repack(packed_source, (size_t)opts.batch_size, opts.flags);
 }
 
-- 
2.56.0

