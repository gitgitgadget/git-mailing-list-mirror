Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533165;
	b=Jay85cLcD6T6JgwpjObnNWG6zwIw7p4bskgYBA8GqWtc/NaeQfjME3HMnmH3QwkO12YI
	 oY6NRBW5Aw1VVByKdqasI6T3UDAc2KNfmeWscatUAzNJBtNchnNZCs3L/aJi1sSbVZZh4
	 sPwsqljEKCCqr7KHlqV2qjo3eKo6/V+5Z1irlK5nl3Sf3j9dpOLmILuw/q6itdB60tRGC
	 SvWJFUyzb9z/BjvetzjASU7bLcKWnXzJDm62NPw+/CBReK42GlmvfO6gMRGfC+SgkifW8
	 7NHmSH77hH2/Yx7aWixfPfcxybjWcBejJcjdc/BXaiB7uyXXUKwVx0FLT1ot47rOljQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=VV7JEZ67cl4t95Ad40nsvaBT96dugRTc4ImloN56FQU=;
	b=32mn+3JkfwXucdrDaVCW3T3HnWZSIwoSUL9uxg9AGiGJBVAOsTZXB61Yc9SVOvCElWh7
	 7GTl7HOW0NQTrZVkbqhYooB1RyHJo3+Xtm5Zu/FqGjtZrDHvFSpjCRKDQqlg4wT9v7PKG
	 wyEPrav7hDhXr5+X2d3zDmlR0J1LDt2vAJO6Ybzl/9hRbg0+WDdPZuk49iqcHWTqabUF4
	 vZiHURaaXWzEkOtl8AoGALukBQ6TQWeWQXCdJC01QTGex0YHIHotrCqv6d0DkYULhGVyr
	 a8CqHm8gaQbnFTm8Y3BlpRJzCuufbueYIVYtn35zA+2jjPxE7Jjtx8vCaoiMBkOuXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5MyTiO7;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028AC606A323
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 18:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028AC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5MyTiO7
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso451732a91.3
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533164; x=1798137964; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VV7JEZ67cl4t95Ad40nsvaBT96dugRTc4ImloN56FQU=;
        b=H5MyTiO7y9zqiOJuG+nYeB/SEN8LN4ocGiubJvjTRrLU13qMEsYFL7NOTDHNtjBAXF
         E4Kz1lShFMw9HXQ4jkDabLkfbhRpAlZkzSr37KV32Hg3ZHtbWZiwMctzqOrm0OypBeR9
         Rd25VtdE2aqKS3QcumaxgAn3BMXX1og2LcFegOFD7M1SEd21iAvPAFRGsPaUCiyv5KB5
         BKbZNa2W2RTkkO7i5En4mOkruyr4A79pOziKvZ9eHLqkMUwBOxsb4EAeEiKcAoZSNPBt
         7Akrwuy4qC1V7VD3FZHP/R05ui3zib4yuYhUC4PELmT/HUU8X860TUtKX0l/nEuo9Uuj
         8ajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533164; x=1798137964;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VV7JEZ67cl4t95Ad40nsvaBT96dugRTc4ImloN56FQU=;
        b=q8F49CmMAza6EF0/jkGCWU63tYNnD7f6XnNSxexwmAQJWeDmZpUZsR0Kqa/4y9a6lf
         77pgIdLDjJiwkphmj66Vd8wbNGtIM49ivfpy1oVL4vWbXEeCk7ZbBxUxbXeXtLhnNnrx
         eUYXqKsSx5zy78BN9bT/wkzOTCYi+gfCQbr2Kfxz6NU2A5seOO3rUqHMr0ZwfNJYIRo1
         a18A+5CdETWVgjdRogzKDi8zLqClvirbeKOqyO/Gr58yuX09cfwAe+VYQ8aBgCsoCYm8
         +g3GPOP0/tE1uRirVu1ZkE5KSDjYRvBjuEEsuG2Rr4a4SOj51+MHtnZS+jDYTR63HBbu
         zhaA==
X-Gm-Message-State: AB4q+uFzjia+G2Yz6dyKzwfd+xWEs8Bt8ifE4MB1/bvwss0SpS/urAXT
	v2nLoAGp3ugl0wm3+5kzAQWzZpShpKGDPznfjACEGU/EyGaxftaCd1f15hPVYQ==
X-Gm-Gg: AZFdTZcj2lmYydN9sQmu2rjQQrveO4Iin42SimFfn8jrrRcjOY3voVopZm0YDtzwMd3
	VzikgGAYIPWLcatWUig/ZsoxqFoQeRYmgbRTlj0SAVOr97MxrhyAA14zmbfm++oWDBUrfueL4QX
	byDmWRLdkSo+5b1AJK1c/m2IqiXwhsTy01hB9a3Lohc68NNSex1/dN208YCE+t/CMFR4Tl8BFZ2
	8/9jqoKQPOC4DtKx/O0gKHJWzKhuXov/p1Btig63FcOHv7AXfRTtbK6ykVNyEIBoFHr4qb23ZgT
	ZnhnM8bTA4YECI9t4RBiHdr5mxm27EPjqBWa0PeNYyII5TsqhJKqGWyjDHWDjmK3KN/miIHgU/L
	bgXeAFPoAM40YZH/xiG7fyT6SFRm4siScnOEbpLv/27f+eNea70OZJGzHP6wY9ZOVAF0hM1dpXX
	4vRtreN2xBfnkJAtsNNTe2qCDOnmQbMRmTdzKI6nyiRx57S2ItbyYotT9jgpfsPvSLwoIPcZ8Vo
	0vaO/+4NJ9PBl2oN0DaZ5MArkcv20yfEs11DYCq+eu4XreLhVyjAdTzfh6KebejKE+vamMI4E6W
	jMq8XFNr+4YLQ5QAtXq5l0o0H2U4Jbrh6U21Z6yQ0TWX7FzTlTBhOa4hp+scRUUtQoX4K9mxKwQ
	4AnmgtTCXboo3HaovverWdZMavHudAY0KHJ0yLJp4dGgxngt2sGUo
X-Received: by 2002:a17:90b:530b:b0:3b8:b805:a867 with SMTP id 98e67ed59e1d1-3b9702dcb15mr2074271a91.49.1797533164040;
        Thu, 17 Dec 2026 10:46:04 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-129.us-west-2.compute.amazonaws.com. [3.42.157.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm17288228a91.5.2026.12.17.10.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:46:02 -0800 (PST)
Message-Id: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 18:46:01 +0000
Subject: [PATCH] config: allow inline conditional values
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Junio C Hamano <gitster@pobox.com>,
    Alessio Attilio <aattilio@ik.me>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <aattilio@ik.me>

From: Alessio Attilio <aattilio@ik.me>

Keep project identity rules and values inside gitconfig itself.

Today, includeIf selects repositories by directory and remote URL,
but loads matching values from another file. This makes gitconfig
a wrapper around per-project configuration stored elsewhere on disk.
Let includeIf assign a fully qualified variable inline at the
condition's position in the config stream, preserving the existing
matching rules and the existing last-config-wins ordering semantics.

Find the assignment separator by scanning candidate keys from left
to right and requiring balanced quotes in subsection names. This
keeps an '=' in a subsection from being mistaken for the separator.
Validate candidates quietly, then canonicalize the match with
git_config_parse_key() to avoid diagnostics for rejected candidates.
Values continue through normal config-file parsing unchanged here.
Reject inline include directives; preserve the callback context and
existing restrictions on remote URL values in hasconfig conditions.

Signed-off-by: Alessio Attilio <aattilio@ik.me>
---
    config: allow inline conditional values
    
    This patch lets an includeIf section set ordinary configuration
    variables inline.
    
    includeIf can select settings by repository, but it can only read the
    selected values from another file. This splits a short conditional
    setting between its rule in gitconfig and its value elsewhere. This
    patch keeps both in gitconfig, at the rule's position in the normal
    configuration stream.
    
    The implementation uses Git's existing value parser and callback path.
    It validates candidate key boundaries, including = in quoted subsection
    names and values. For a subsection name containing =, escape its quotes
    in the config value (\"). Existing ordering and the
    hasconfig:remote.*.url restriction are preserved. Inline include
    directives are rejected; use the dedicated path variable for files.
    
    For example:
    
    [includeIf "gitdir:~/work/**"]
    	config = user.name=Jane Doe
    	config = user.email=jane@work.example
    	config = sendemail.from=jane@work.example
    
    
    The same syntax works with remote URL conditions. These are
    repository-specific git-send-email defaults, not a separate From address
    for every patch in a series.
    
    I have withdrawn and discarded my earlier identity-specific series:
    https://lore.kernel.org/git/303A4301-81CE-4B74-AEF1-2364541F66D3@gmail.com/T/
    
    I could not follow the submission guidelines with b4, so I recreated the
    series with GitGitGadget.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2526%2Faattilio%2Finline-conditional-config-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2526/aattilio/inline-conditional-config-v1
Pull-Request: https://github.com/git/git/pull/2526

 Documentation/config/includeif.adoc |  25 +++++
 config.c                            |  97 +++++++++++++++++--
 t/t1300-config.sh                   | 140 +++++++++++++++++++++++++++-
 3 files changed, 252 insertions(+), 10 deletions(-)

diff --git a/Documentation/config/includeif.adoc b/Documentation/config/includeif.adoc
index 82fe431c34..a392d9b13e 100644
--- a/Documentation/config/includeif.adoc
+++ b/Documentation/config/includeif.adoc
@@ -4,3 +4,28 @@ includeIf.<condition>.path::
 	the "CONFIGURATION FILE" section in the main
 	linkgit:git-config[1] documentation,
 	specifically the "Includes" and "Conditional Includes" subsections.
+
+includeIf.<condition>.config::
+	A `config` variable in an `includeIf` section can set an ordinary
+	configuration variable when the condition matches. Its value has the
+	form `<name>=<value>`, where `<name>` is a fully qualified
+	configuration variable. An `=` inside a quoted subsection name is
+	part of `<name>`. Since config values are parsed first, escape the
+	quotes around such a subsection, as in
+	`branch.\"foo=bar\".remote=upstream`. A boolean variable may also be
+	specified without `=<value>`, which sets it to true. Inline
+	`include.path` and `includeIf.*` directives are rejected; use the
+	dedicated `path` variable to include another file. For example:
++
+----
+[includeIf "hasconfig:remote.*.url:git@github.com:work/**"]
+	config = user.name=Jane Doe
+	config = user.email=jane@work.example
+----
++
+	As with `path`, the condition is evaluated using the rules described
+	in linkgit:git-config[1]. Each matching `config` variable is
+	processed at its position in the config file, so the usual ordering
+	and precedence rules apply. The restrictions on configuring
+	`remote.*.url` from a file included by
+	`includeIf.hasconfig:remote.*.url:` also apply to inline values.
diff --git a/config.c b/config.c
index 89326f3b33..951023e957 100644
--- a/config.c
+++ b/config.c
@@ -373,7 +373,7 @@ static int forbid_remote_url(const char *var, const char *value UNUSED,
 			      &key) &&
 	    remote_name &&
 	    !strcmp(key, "url"))
-		die(_("remote URLs cannot be configured in file directly or indirectly included by includeIf.hasconfig:remote.*.url"));
+		die(_("remote URLs cannot be configured in content included by includeIf.hasconfig:remote.*.url"));
 	return 0;
 }
 
@@ -434,6 +434,82 @@ static int include_condition_is_true(const struct key_value_info *kvi,
 	return 0;
 }
 
+static int inline_config_key_is_valid(const char *key)
+{
+	const char *p;
+	int quoted = 0;
+
+	for (p = key; *p; p++) {
+		if (quoted && *p == '\\' && p[1]) {
+			p++;
+			continue;
+		}
+		if (*p == '"')
+			quoted = !quoted;
+		else if (*p == '=' && !quoted)
+			return 0;
+	}
+
+	return !quoted && git_config_key_is_valid(key);
+}
+
+static int handle_inline_config(const char *value,
+				const struct config_context *ctx,
+				struct config_include_data *inc)
+{
+	struct key_value_info kvi = *ctx->kvi;
+	struct config_context inline_ctx = {
+		.kvi = &kvi,
+	};
+	const char *inline_value = NULL;
+	config_fn_t fn = inc->fn;
+	char *key, *canonical_key;
+	const char *equals;
+	int ret;
+
+	if (!value)
+		return config_error_nonbool("includeIf.config");
+
+	if (inc->opts->unconditional_remote_url)
+		fn = forbid_remote_url;
+	/*
+	 * Look for the first separator after a valid key. An '=' may appear
+	 * inside a quoted subsection name, e.g. branch."foo=bar".remote.
+	 */
+	equals = strchr(value, '=');
+	while (equals) {
+		key = xstrndup(value, equals - value);
+		if (inline_config_key_is_valid(key)) {
+			ret = git_config_parse_key(key, &canonical_key, NULL);
+			inline_value = equals + 1;
+			break;
+		}
+		free(key);
+		equals = strchr(equals + 1, '=');
+	}
+	if (!equals) {
+		key = xstrdup(value);
+		ret = git_config_parse_key(key, &canonical_key, NULL);
+		if (!ret && !inline_config_key_is_valid(key)) {
+			free(canonical_key);
+			ret = error(_("invalid inline configuration key: %s"), key);
+		}
+	}
+	if (!ret) {
+		if (!strcmp(canonical_key, "include.path") ||
+		    starts_with(canonical_key, "includeif.")) {
+			free(canonical_key);
+			free(key);
+			return error(_("include directives cannot be set with "
+				"includeIf.config"));
+		}
+		ret = fn(canonical_key, inline_value, &inline_ctx, inc->data);
+		free(canonical_key);
+	}
+	free(key);
+	return ret;
+}
+
 static int git_config_include(const char *var, const char *value,
 			      const struct config_context *ctx,
 			      void *data)
@@ -455,14 +531,17 @@ static int git_config_include(const char *var, const char *value,
 		ret = handle_path_include(ctx->kvi, value, inc);
 
 	if (!parse_config_key(var, "includeif", &cond, &cond_len, &key) &&
-	    cond && include_condition_is_true(ctx->kvi, inc, cond, cond_len) &&
-	    !strcmp(key, "path")) {
-		config_fn_t old_fn = inc->fn;
-
-		if (inc->opts->unconditional_remote_url)
-			inc->fn = forbid_remote_url;
-		ret = handle_path_include(ctx->kvi, value, inc);
-		inc->fn = old_fn;
+	    cond && include_condition_is_true(ctx->kvi, inc, cond, cond_len)) {
+		if (!strcmp(key, "config"))
+			ret = handle_inline_config(value, ctx, inc);
+		else if (!strcmp(key, "path")) {
+			config_fn_t old_fn = inc->fn;
+
+			if (inc->opts->unconditional_remote_url)
+				inc->fn = forbid_remote_url;
+			ret = handle_path_include(ctx->kvi, value, inc);
+			inc->fn = old_fn;
+		}
 	}
 
 	return ret;
diff --git a/t/t1300-config.sh b/t/t1300-config.sh
index e7b5bde7af..9a9b77f77b 100755
--- a/t/t1300-config.sh
+++ b/t/t1300-config.sh
@@ -2961,6 +2961,129 @@ test_expect_success 'includeIf.hasconfig:remote.*.url respects last-config-wins'
 	test_cmp expect-main-config actual
 '
 
+test_expect_success 'includeIf.hasconfig:remote.*.url supports inline variables' '
+	git init hasremoteurlTest &&
+	test_when_finished "rm -rf hasremoteurlTest" &&
+
+	cat >>hasremoteurlTest/.git/config <<-EOF &&
+	[remote "foo"]
+		url = git@github.com:work/project.git
+	[user]
+		email = default@example.com
+	[includeIf "hasconfig:remote.*.url:git@github.com:work/**"]
+		config = user.name=Jane Doe
+		config = user.email=jane@work.example
+	[includeIf "hasconfig:remote.*.url:git@github.com:other/**"]
+		config = user.email=nobody@example.com
+	EOF
+
+	echo Jane Doe >expect-name &&
+	echo jane@work.example >expect-email &&
+	git -C hasremoteurlTest config --get user.name >actual &&
+	test_cmp expect-name actual &&
+	git -C hasremoteurlTest config --get user.email >actual &&
+	test_cmp expect-email actual
+'
+
+test_expect_success 'includeIf.gitdir supports inline variables' '
+	git init hasgitdirTest &&
+	test_when_finished "rm -rf hasgitdirTest" &&
+
+	cat >>hasgitdirTest/.git/config <<-EOF &&
+	[includeIf "gitdir:$(pwd)/hasgitdirTest/.git"]
+		config = user.email=work@example.com
+	EOF
+
+	echo work@example.com >expect-email &&
+	git -C hasgitdirTest config --get user.email >actual &&
+	test_cmp expect-email actual
+'
+
+test_expect_success 'includeIf.config supports equals in names and values' '
+	git init inline-equals-test &&
+	test_when_finished "rm -rf inline-equals-test" &&
+
+	cat >>inline-equals-test/.git/config <<-EOF &&
+	[includeIf "gitdir:$(pwd)/inline-equals-test/.git"]
+		config = branch.\"foo=bar\".remote=upstream
+		config = user.name=Jane.Doe=work
+	EOF
+
+	echo upstream >expect &&
+	git -C inline-equals-test config --get "branch.\"foo=bar\".remote" >actual &&
+	test_cmp expect actual &&
+
+	echo Jane.Doe=work >expect &&
+	git -C inline-equals-test config --get user.name >actual 2>err &&
+	test_must_be_empty err &&
+	test_cmp expect actual
+'
+
+test_expect_success 'includeIf.config preserves value quoting and escapes' '
+	git init inline-value-test &&
+	test_when_finished "rm -rf inline-value-test" &&
+
+	cat >>inline-value-test/.git/config <<-EOF &&
+	[includeIf "gitdir:$(pwd)/inline-value-test/.git"]
+		config = user.inline=
+		config = user.inline="  padded value  "
+		config = user.inline="said \"hello\""
+		config = user.inline="one\\\\two"
+		config = user.inline="a # b"
+		config = user.inline="line1\nline2"
+	EOF
+
+	printf "%s\\0" "" "  padded value  " "said \"hello\"" \
+		"one\\two" "a # b" >expect &&
+	printf "line1\\nline2\\0" >>expect &&
+	git -C inline-value-test config --null --get-all user.inline >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'includeIf.config supports valueless boolean variables' '
+	git init inline-bool-test &&
+	test_when_finished "rm -rf inline-bool-test" &&
+
+	cat >>inline-bool-test/.git/config <<-EOF &&
+	[includeIf "gitdir:$(pwd)/inline-bool-test/.git"]
+		config = user.useConfigOnly
+		config = branch.\"foo=bar\".remote
+	EOF
+
+	echo true >expect &&
+	git -C inline-bool-test config --bool --get user.useConfigOnly >actual &&
+	test_cmp expect actual &&
+	git -C inline-bool-test config --bool --get \
+		"branch.\"foo=bar\".remote" >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'includeIf.config rejects unbalanced subsection quotes' '
+	git init inline-malformed-key-test &&
+	test_when_finished "rm -rf inline-malformed-key-test" &&
+
+	cat >>inline-malformed-key-test/.git/config <<-EOF &&
+	[includeIf "gitdir:$(pwd)/inline-malformed-key-test/.git"]
+		config = branch.\"foo=bar.remote
+	EOF
+
+	test_must_fail git -C inline-malformed-key-test config --list 2>err &&
+	test_grep "invalid inline configuration key" err
+'
+
+test_expect_success 'includeIf.config refuses inline include directives' '
+	git init inline-include-test &&
+	test_when_finished "rm -rf inline-include-test" &&
+
+	cat >>inline-include-test/.git/config <<-EOF &&
+	[includeIf "gitdir:$(pwd)/inline-include-test/.git"]
+		config = include.path=other-config
+	EOF
+
+	test_must_fail git -C inline-include-test config --list 2>err &&
+	test_grep "include directives cannot be set with includeIf.config" err
+'
+
 test_expect_success 'includeIf.hasconfig:remote.*.url globs' '
 	git init hasremoteurlTest &&
 	test_when_finished "rm -rf hasremoteurlTest" &&
@@ -3014,7 +3137,22 @@ test_expect_success 'includeIf.hasconfig:remote.*.url forbids remote url in such
 
 	# test with any Git command
 	test_must_fail git -C hasremoteurlTest status 2>err &&
-	test_grep "fatal: remote URLs cannot be configured in file directly or indirectly included by includeIf.hasconfig:remote.*.url" err
+	test_grep "fatal: remote URLs cannot be configured in content included by includeIf.hasconfig:remote.*.url" err
+'
+
+test_expect_success 'includeIf.hasconfig:remote.*.url forbids inline remote URLs' '
+	git init hasremoteurlTest &&
+	test_when_finished "rm -rf hasremoteurlTest" &&
+
+	cat >>hasremoteurlTest/.git/config <<-EOF &&
+	[remote "foo"]
+		url = foourl
+	[includeIf "hasconfig:remote.*.url:foourl"]
+		config = remote.bar.url=barurl
+	EOF
+
+	test_must_fail git -C hasremoteurlTest status 2>err &&
+	test_grep "fatal: remote URLs cannot be configured in content included by includeIf.hasconfig:remote.*.url" err
 '
 
 test_expect_success 'includeIf.hasconfig:remote.*.url skips a url without a value' '

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
