Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149196;
	b=FeFpjSTe3YDuhpQylB8nIQSLXvYNp16nEmlGRdpTqpiMsKOi6sDqR216+uMO2w+3/sh/
	 sz2UJmyLOd7wnhw46IR5SHdDzAoWn86iV47hBZTNwM6gfMjWxVgenxqSZJU0CbtWffD/0
	 RymzSrZ7bOSRSQpSz4+AZCw1AuSbNvO7hFDJM0htsDgTKhcJfb+RF4Ml8ssEnVbYaMeWm
	 HqED/rNhTXUZfx90qSbN1coxnr2MvmAxP2dj5zXP9Wx/rtVvRQhxG792SUCkfwVl7dY5v
	 e5EVGFuH9m6wuLR0pJ4Cm0JL4XkcY8OVywUHVneDKEPBKm/E6HIBQw2462IR5QHt0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oyd4uugOqd4MurvRK2KBm7JMpEumpri9kL7/7ykrHew=;
	b=Psf/Y1MOaNH5Lp9RKtVQAEy8ko2IoHQBWcBsfksLo0j4A+tLBXH+rPKie7cgmqOZ5EHZ
	 ca5536/mZnhdqWck2Ij4wwHtAJ6wV15enmzANImXfzZgat0vfEub1lvHG3V7EYd7g0O8p
	 bkxpNMPgKdypwNwxikbZA8yFHcFQqgDpfJ5QMpvf3UuJRSqLOJLDScBL58rpzP/5e53Hz
	 D6L5PuimjD+wqOrTdV79wNzpqIgJkUrn5103ScUV623/68qfqyVwYRuiEYuhJpNYnECwi
	 07iTDrUGn+uvORdE2CwbgVxZuTii4AeoB5wQTHWC8lPCrIBcN+ZUJabnGZr9ngiWwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVs7efTy;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFB1606A32A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 18:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFB1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVs7efTy
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-833e671ee9fso10283904a34.0
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 10:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149195; x=1796753995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oyd4uugOqd4MurvRK2KBm7JMpEumpri9kL7/7ykrHew=;
        b=wVs7efTyxFXvzTMgupwty1blFwN/+oHx9rP6H5RsKr1ZHTwVuHoDMuuai3eueuuhZQ
         6KOTV5JlGqlY85AV6w54GUg4Q3nL0AiS/GivDWpmNiDKkQ+TACDLUJJP/gH7Ls5Cunnq
         rLaSXANH/hZqj4lRuncQOr6LgP+Ew5DR6tFEOs4hVDdUzuO7GGxHQ8iEoUdEvV9Tlgfx
         w4DQOucRcD+TnUIRvSBz7iJQaEo7+9sp9Wx75c+Y4yrHCWMoNB0nvfPC9AExbtnZdY3Q
         2EKmotdlBAMezLnk3EMbY2BKrzuDoLvfXZLRXDVaSGSy1PfJ1HojfSEwv68ZVHc4hIe5
         JWOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149195; x=1796753995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oyd4uugOqd4MurvRK2KBm7JMpEumpri9kL7/7ykrHew=;
        b=LmF8aiNFz5rhUPKWD4j9WrUUEM5jEQlVI7UT3uU1uN4MlUP8RpUbaC+NVYpMgRkbwx
         MQInY7tUG8PZAHvX7mSrc27B7ym2aWrIgSNCUA7Xuuj6IEcjGrzTgZqEOiX/pv0czZSU
         GmSDvUzsr3+MOChXjf/8g3ll49hd2YWzZFp4ne0hdR5VI8iN10uqWb1fatXGF82ZdHw6
         muxiyW1TZ8jP+18xZlmVp6AdVnVj6n68NZ/8/WAUYiCJ/7AuxZvZlzVsb7VMMN89aqCZ
         gKA7983gK93OTZ5wKWy9iaOVmGswTNII1r+ZLonPU02uo/Ya/x5ihTlO0eSq1GeiKKuN
         eN0Q==
X-Gm-Message-State: APuU4Z9Pf5Mw/Wubg+OlUkyLrgVHrKyLTRGONDFEfzOryII9T9wOnDKm
	fpFZACn4roC3TaymCvURrNVIYB6yEFxwP56xxj20ePECqvUBldhl0XmJchZ/hQ==
X-Gm-Gg: AZFdTZeRMG+dTSLs6sdv7FRWtexj6oP3OF0KhhR88hHKCnaNZ+GyisH2g9VlRuv4pww
	7NWJLHk1melE2Z1b6xFUmAuigxkohYAZz4gOg1wk5Iw80nztSxGq2Z0bMVTrglC9W4TmnW3n9Cm
	XaSwcfH/v4RsIp9ugeAu1jCq+fm0EKrVtCbQtKRnxu9QGjk0KXThxHvvWm9By2vTded++mi27I8
	QPHS5vT5WNvKJHtlpzddC4bBXHI/9zKCL9cHJjlGfIooZ20LzBeKjJmnQeWeX1aNI+nfuavpj+K
	7oyrZ756nNost2oyowrWYPSS+cWgwZ3+TJZvX3gNi0iJfGvpOGU64M+SXDS1Y4zSqBlLfLkFiP3
	Sv7eoPO7Wvh/R4hGLM3z2cZxKCHhp4TeO0oBXlErVviaOHqAhV7S7bExvkSN5fAs5kAC6jtsyj5
	HoQFW1s3ozsCAGkfc6FhEiLAaLCecnaJkb0PI+orwEUe9RYVVrovJK7mgK8hsSPIPKcr94rRH1H
	3CJ+LrWVTMlNw06BXNOap4zpYuL+b+4ZyYL6/jALEv8g+J10LO9kfAKvdgq4t2t8lxknNDz2acY
	CL5SCxyzv7Yud8k/RQQe7freN48KU4ckdKWiWpeBi3jmDz+8AFj3zrMggAp0+0Co5DR6dp/uiix
	H0EzHlqK93ORlpHj+cv81gQM7NCdWmGWWRQ==
X-Received: by 2002:a05:6830:6f0c:b0:863:acd7:a73b with SMTP id 46e09a7af769-863acd7b22bmr10875101a34.22.1796149194803;
        Tue, 01 Dec 2026 10:19:54 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm16701271a34.7.2026.12.01.10.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:19:54 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	Justin Tobler <jltobler@gmail.com>
Subject: [PATCH v2 4/5] builtin/multi-pack-index: simplify how common options are wired up
Date: Tue,  1 Dec 2026 12:16:15 -0600
Message-ID: <3bb2b9a69f1c6cd6c6690d961757acbec3c92aa6.1796147221.git.jltobler@gmail.com>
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
 builtin/multi-pack-index.c | 57 ++++++++++----------------------------
 1 file changed, 15 insertions(+), 42 deletions(-)

diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
index e84df0c947ce..7dfae23411bc 100644
--- a/builtin/multi-pack-index.c
+++ b/builtin/multi-pack-index.c
@@ -87,18 +87,11 @@ static struct odb_source_packed *handle_object_dir_option(struct repository *rep
 	return dir->packed;
 }
 
-static struct option common_opts[] = {
-	OPT_STRING(0, "object-dir", &opts.object_dir, N_("directory"),
-	  N_("object directory containing set of packfile and pack-index pairs")),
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
+	OPT_STRING(0, "object-dir", &(opts)->object_dir, N_("directory"), \
+	  N_("object directory containing set of packfile and pack-index pairs")), \
+	OPT_BIT(0, "progress", &(opts)->flags, N_("force progress reporting"), \
+		MIDX_PROGRESS)
 
 static int git_multi_pack_index_write_config(const char *var, const char *value,
 					     const struct config_context *ctx UNUSED,
@@ -139,8 +132,8 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 				      const char *prefix,
 				      struct repository *repo)
 {
-	struct option *options;
-	static struct option builtin_multi_pack_index_write_options[] = {
+	static struct option options[] = {
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_STRING(0, "preferred-pack", &opts.preferred_pack,
 			   N_("preferred-pack"),
 			   N_("pack for reuse when computing a multi-pack bitmap")),
@@ -166,8 +159,6 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 	repo_config(repo, git_multi_pack_index_write_config, NULL);
 
-	options = add_common_options(builtin_multi_pack_index_write_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -196,8 +187,6 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	if (opts.stdin_packs) {
 		struct string_list packs = STRING_LIST_INIT_DUP;
 
@@ -232,8 +221,8 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 	struct odb_source_packed *packed_source;
 	int ret;
 
-	struct option *options;
-	static struct option builtin_multi_pack_index_compact_options[] = {
+	static struct option options[] = {
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_STRING(0, "base", &opts.incremental_base, N_("checksum"),
 			   N_("base MIDX for incremental writes")),
 		OPT_BIT(0, "bitmap", &opts.flags, N_("write multi-pack bitmap"),
@@ -248,8 +237,6 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 
 	repo_config(repo, git_multi_pack_index_write_config, NULL);
 
-	options = add_common_options(builtin_multi_pack_index_compact_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -272,8 +259,6 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	m = get_multi_pack_index(packed_source);
 
 	for (cur = m; cur && !(from_midx && to_midx); cur = cur->base_midx) {
@@ -307,14 +292,12 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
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
@@ -327,8 +310,6 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 				   options);
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	return verify_midx_file(packed_source, opts.flags);
 }
 
@@ -336,14 +317,12 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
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
@@ -356,8 +335,6 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 				   options);
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	return expire_midx_packs(packed_source, opts.flags);
 }
 
@@ -365,16 +342,14 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 				       const char *prefix,
 				       struct repository *repo)
 {
-	struct option *options;
-	static struct option builtin_multi_pack_index_repack_options[] = {
+	static struct option options[] = {
+		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
 		OPT_UNSIGNED(0, "batch-size", &opts.batch_size,
 		  N_("during repack, collect pack-files of smaller size into a batch that is larger than this size")),
 		OPT_END(),
 	};
 	struct odb_source_packed *packed_source;
 
-	options = add_common_options(builtin_multi_pack_index_repack_options);
-
 	trace2_cmd_mode(argv[0]);
 
 	if (isatty(2))
@@ -388,8 +363,6 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 				   options);
 	packed_source = handle_object_dir_option(repo);
 
-	FREE_AND_NULL(options);
-
 	return midx_repack(packed_source, (size_t)opts.batch_size, opts.flags);
 }
 
-- 
2.56.0

