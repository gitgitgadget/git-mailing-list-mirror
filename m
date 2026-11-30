Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996894;
	b=5fNO3JCQRQJBuqtOk5rbg142Tsv3QjHsfouxsesVc7aDq0qa3L9maUpb1E6nWL8SnNKl
	 qwZS/D2N3muSP4keMwHwjwamQ+Tc+z8j6raEhTjN+aW+rmudl610u2U8yHImAYpcOilOW
	 9gsGL/p0pZDAdOfMpCpRjnL/ggAhod6eGlzhVHEH9bWpL/UedINpEGP4aVfZrwydOeBQx
	 Z1yGf4C/ouxn6rm4uWoi7bBMjYyp16/6i+ZUBp5sIOPUv+FqdogXs/IQNalGG6Y5NwSMj
	 UHsv3vLrx8596s804HNSh7GU7mQ5bJoB92gqIb4RKbmGIGYZGCA4zm2VTCgtuSXEGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PEdL9JuCl196Mo8gyw5YUvOZrzvEQj00QIPbdYEVPd4=;
	b=MO1qqiA04wDNrMly4xoggUqVfPg1+ZLjfzSUILR6sybvj5lW+mRGHu1KcmV1+w42xRcC
	 maPD4WdyjpQXdORhPM5qYhc7kb5Y5rO2fXI6VgaBcqDj70E9YgTm6Lc/lIzjqmdWlH2UP
	 6Aa0zR9eiWWEKMA5VmpTMBECSysfYCYf30MVfaQEvuGENWjwH3paajUMjrgln6v/UaN/t
	 qyEPLy3LAWD6aUqPRVpkvNvLumhZnwNqQJdapEL/z4XZcXKpyyu+YQPwSj/Hfay+xMGiw
	 Ofw1SBqV5VRqx4Nr8H5/aKitV+YzpiYmQ1UPnoJGIjlyPkq2MTLoS2ZCxOLdwoAn6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObDNjt3v;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6889606A32A
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 00:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6889606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObDNjt3v
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949657a20d7so893315985a.1
        for <git@vger.kernel.org>; Sun, 29 Nov 2026 16:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795996892; x=1796601692; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PEdL9JuCl196Mo8gyw5YUvOZrzvEQj00QIPbdYEVPd4=;
        b=ObDNjt3vI4LWQst7GqCw/U82riBrQqwuQCHUxBkoe1J0XHPqzxa0O755uzrIA/jGgE
         gq2aEaoDIKz8sTpkNow1ZUU1FeHF7OGB5h9nPqaa4ehTJ9DYG2Ca9wlFk+MDWy86Q07l
         UoADsxESIYst1j2sswB4o6H0osAKbqGTv/FRanp5cZBF2g6K+S2uzgy1wwwieChjRosO
         9oLh9fO4YAYFX/Axf8YAZrKwS3JKhz+SJ/6ESZzgpL0x8jD3/Xb72vOPTOIZHVVj1Q44
         lwuC6LrZi1ZlPtEd/UITpRedsYz2M049PChF9op5ni03VpdDlneOdicsxHS0R/UTjmDc
         ZANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996892; x=1796601692;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PEdL9JuCl196Mo8gyw5YUvOZrzvEQj00QIPbdYEVPd4=;
        b=z04k5EeGpBtemJ87bN3b4iqpmeSvWDqKO/LDMClAE3xkzbVTFe0OIzOjOpA00t/C7e
         iJVOl6ijvAq50eZAa9eAKxYq/0Lua16Vfjq8tXZ/mfTlnRYMarwlf0S0wyCT7YrIg27f
         Xx2ZKNaMR0rzyC2y8+ZkfHwJvd0K/krGzpQBlAZtZ4ZrxnI5LESlI4sDTSMErXHehgdy
         g4wphml0TSWMsrfnzQjrA3LvHe3vgRM0/rO2eupzDk9p/IAAi+ru58z3wcYYyKVeZPI7
         DV3FHuCPB35Cn2Om5XsqCtYcuwl7Fxa3RNZcm7W0vuQU6cbqtUoXHjiZ5y0F4RwUr/RI
         y51Q==
X-Gm-Message-State: APuU4Z8ua27cDuTu8RCwKrH8c2cE8yqxEBOwfQGuL8BNqvXlShEphuCF
	YsWY9o+IyjC7lZs7vqFIVcM4aAXGuMq2xVp9aF3qguScKjOfIeKCbRq16S4IlITe
X-Gm-Gg: AZFdTZfYxLL4CJiFvJzPDI5ouIy/ooPiMiE7G/v/Pjt+EcvMUQu5fI3cfEQr448xu3i
	kzj/CsUjqzqfQBHL7GALJ8BkXXqp9rOlP3HGcJN70u6RgeIONveO2DD4CrjRcsSbFZkIWxdZfQJ
	MXZaa2KrIJPlEPOsm8+2cXZin895T+00WfoGZ7yrHqNNaASPlTteS5AHhCU+h6VXQRa3ig26mLu
	rKJJqjzRtfsqLo+8aj37fF3H6qQaIfBJbHIjufhp3OrwlfmsBc5oQp3H45eS7pPtHJHfHtecS5d
	vezAReB1IqM8v1EsQL3R5eoiGzvx1Q+QKTuEjMOZXrjk9hMah9ElB7s6J0sv17O2vOZKbq1qWUU
	HnFaiK3dRm86/0z6LXfZkSHVW7XHuhC8tiGEWDAliYkamzEPorv0Ati2BfgSI9YHB4BPpKsUSZT
	vdqmkSshL2ZD54G7vZt3xRaS8Po91Aj3lt1AaLQPykQ+kg4MlAN2jxJrkvgvyNOOcZbqyHsbIsd
	70zcn+jhuJVAejLof3WAzPV2TvMn+SRgbcvWs0bT9wv/Fzr5Nlfbl6WaQ6tJZKSGca6Ghzj/svM
	Zf+zV7ZaMguAXNWRi6T+Bkt8AAz2ExM=
X-Received: by 2002:a05:620a:4554:b0:93f:3565:813 with SMTP id af79cd13be357-949ba80f8a1mr5165296085a.9.1795996892541;
        Sun, 29 Nov 2026 16:01:32 -0800 (PST)
Received: from [127.0.0.1] ([20.64.247.97])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm2417510585a.35.2026.11.29.16.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:01:32 -0800 (PST)
Message-Id: <46631ec7de84667a7047fc4401b2f156ed64b2cb.1795996885.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2511.git.git.1795996885.gitgitgadget@gmail.com>
References: <pull.2511.git.git.1795996885.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 30 Nov 2026 00:01:24 +0000
Subject: [PATCH 3/4] rebase: route whitespace fixes through the selected
 backend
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
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

--whitespace has historically implied the apply backend because its
value was forwarded directly to git apply.  With whitespace=fix
available in the merge backend, keep apply-specific actions on that
backend while allowing fix to reach merge and interactive rebases.

Validate the action before selecting a backend, pass fix to the merge
strategy when needed, and document the backend-specific behavior.  Keep
other whitespace actions unsupported with the merge backend.  Update
the incompatibility tests so the newly supported combinations are
expected to succeed.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 Documentation/git-rebase.adoc          |  6 +--
 builtin/rebase.c                       | 55 +++++++++++++++++++++++---
 contrib/completion/git-completion.bash |  2 +-
 t/t3422-rebase-incompatible-options.sh | 17 +++++++-
 4 files changed, 69 insertions(+), 11 deletions(-)

diff --git a/Documentation/git-rebase.adoc b/Documentation/git-rebase.adoc
index 2f0c6fbbd1..1d4c729e3f 100644
--- a/Documentation/git-rebase.adoc
+++ b/Documentation/git-rebase.adoc
@@ -466,9 +466,9 @@ merge backend;;
 	other side had no changes that conflicted.
 
 --whitespace=<option>::
-	This flag is passed to the `git apply` program
-	(see linkgit:git-apply[1]) that applies the patch.
-	Implies `--apply`.
+	In the apply backend, this flag is passed to the `git apply` program
+	(see linkgit:git-apply[1]) that applies the patch and implies `--apply`.
+	The merge backend supports only `fix`.
 +
 See also <<INCOMPATIBLE_OPTIONS,INCOMPATIBLE OPTIONS>> below.
 
diff --git a/builtin/rebase.c b/builtin/rebase.c
index 535db60181..3512fe2e14 100644
--- a/builtin/rebase.c
+++ b/builtin/rebase.c
@@ -405,6 +405,30 @@ static int is_merge(struct rebase_options *opts)
 	return opts->type == REBASE_MERGE;
 }
 
+static int rebase_whitespace_uses_apply_backend(
+	const struct rebase_options *opts, const char *strategy_opt)
+{
+	if (opts->type == REBASE_APPLY)
+		return 1;
+	if (opts->type != REBASE_UNSPECIFIED)
+		return 0;
+	return !strcmp(opts->default_backend, "apply") &&
+		!(opts->flags & REBASE_INTERACTIVE_EXPLICIT) &&
+		!(opts->root && !opts->onto_name) &&
+		opts->rebase_merges != 1 &&
+		opts->config_rebase_merges != 1 &&
+		!opts->strategy &&
+		!strategy_opt &&
+		!opts->strategy_opts.nr &&
+		!opts->exec.nr &&
+		opts->empty == EMPTY_UNSPECIFIED &&
+		opts->autosquash != 1 &&
+		opts->update_refs != 1 &&
+		opts->config_update_refs != 1 &&
+		!opts->trailer_args.nr &&
+		opts->reapply_cherry_picks != 1;
+}
+
 static void imply_merge(struct rebase_options *opts, const char *option)
 {
 	switch (opts->type) {
@@ -1119,6 +1143,8 @@ int cmd_rebase(int argc,
 	struct strbuf buf = STRBUF_INIT;
 	struct object_id branch_base;
 	int ignore_whitespace = 0;
+	int whitespace_uses_apply_backend = 0;
+	const char *whitespace = NULL;
 	const char *gpg_sign = NULL;
 	struct object_id squash_onto;
 	char *squash_onto_name = NULL;
@@ -1166,8 +1192,8 @@ int cmd_rebase(int argc,
 				  N_("passed to 'git apply'"), 0),
 		OPT_BOOL(0, "ignore-whitespace", &ignore_whitespace,
 			 N_("ignore changes in whitespace")),
-		OPT_PASSTHRU_ARGV(0, "whitespace", &options.git_am_opts,
-				  N_("action"), N_("passed to 'git apply'"), 0),
+		OPT_STRING(0, "whitespace", &whitespace, N_("action"),
+			   N_("specify how to handle whitespace errors")),
 		OPT_BIT('f', "force-rebase", &options.flags,
 			N_("cherry-pick all commits, even if unchanged"),
 			REBASE_FORCE),
@@ -1488,6 +1514,16 @@ int cmd_rebase(int argc,
 	}
 	if (options.committer_date_is_author_date || options.ignore_date)
 		options.flags |= REBASE_FORCE;
+	if (whitespace) {
+		if (strcmp(whitespace, "fix") && strcmp(whitespace, "warn") &&
+		    strcmp(whitespace, "nowarn") &&
+		    strcmp(whitespace, "error") && strcmp(whitespace, "error-all"))
+			die("Invalid whitespace option: '%s'", whitespace);
+		if (!strcmp(whitespace, "fix")) {
+			allow_preemptive_ff = 0;
+			options.flags |= REBASE_FORCE;
+		}
+	}
 
 	for (i = 0; i < options.git_am_opts.nr; i++) {
 		const char *option = options.git_am_opts.v[i], *p;
@@ -1499,10 +1535,6 @@ int cmd_rebase(int argc,
 				if (!isdigit(*(p++)))
 					die(_("switch `C' expects a "
 					      "numerical value"));
-		} else if (skip_prefix(option, "--whitespace=", &p)) {
-			if (*p && strcmp(p, "warn") && strcmp(p, "nowarn") &&
-			    strcmp(p, "error") && strcmp(p, "error-all"))
-				die("Invalid whitespace option: '%s'", p);
 		}
 	}
 
@@ -1544,6 +1576,11 @@ int cmd_rebase(int argc,
 	if (options.exec.nr)
 		imply_merge(&options, "--exec");
 
+	whitespace_uses_apply_backend =
+		rebase_whitespace_uses_apply_backend(&options, strategy_opt);
+	if (whitespace && whitespace_uses_apply_backend)
+		strvec_pushf(&options.git_am_opts, "--whitespace=%s", whitespace);
+
 	if (options.type == REBASE_APPLY) {
 		if (ignore_whitespace)
 			strvec_push(&options.git_am_opts,
@@ -1555,6 +1592,12 @@ int cmd_rebase(int argc,
 			strvec_push(&options.git_am_opts, "--ignore-date");
 	} else {
 		/* REBASE_MERGE */
+		if (whitespace && !whitespace_uses_apply_backend &&
+		    !strcmp(whitespace, "fix"))
+			string_list_append(&options.strategy_opts, "whitespace=fix");
+		else if (whitespace && !whitespace_uses_apply_backend)
+			die(_("--whitespace=%s is not supported with the merge backend"),
+			    whitespace);
 		if (ignore_whitespace) {
 			string_list_append(&options.strategy_opts,
 					   "ignore-space-change");
diff --git a/contrib/completion/git-completion.bash b/contrib/completion/git-completion.bash
index a7f1da040a..187de33708 100644
--- a/contrib/completion/git-completion.bash
+++ b/contrib/completion/git-completion.bash
@@ -1091,7 +1091,7 @@ __git_compute_merge_strategies ()
 __git_merge_strategy_options="ours theirs subtree subtree= patience
 	histogram diff-algorithm= ignore-space-change ignore-all-space
 	ignore-space-at-eol renormalize no-renormalize no-renames
-	find-renames find-renames= rename-threshold="
+	find-renames find-renames= rename-threshold= whitespace=fix"
 
 __git_complete_revlist_file ()
 {
diff --git a/t/t3422-rebase-incompatible-options.sh b/t/t3422-rebase-incompatible-options.sh
index d6830b82e0..f955309ce8 100755
--- a/t/t3422-rebase-incompatible-options.sh
+++ b/t/t3422-rebase-incompatible-options.sh
@@ -125,7 +125,22 @@ test_rebase_am_only () {
 }
 
 # Check options which imply --apply
-test_rebase_am_only --whitespace=fix
+test_expect_success '--whitespace=fix works with --merge' '
+	git checkout B^0 &&
+	git rebase --whitespace=fix --merge A &&
+	test_seq 1 9 >expect &&
+	echo "q qfoo();" >>expect &&
+	test_cmp expect foo
+'
+
+test_expect_success '--whitespace=fix works with --interactive' '
+	git checkout B^0 &&
+	GIT_SEQUENCE_EDITOR=: git rebase --whitespace=fix --interactive A &&
+	test_seq 1 9 >expect &&
+	echo "q qfoo();" >>expect &&
+	test_cmp expect foo
+'
+
 test_rebase_am_only -C4
 # Also check an explicit --apply
 test_rebase_am_only --apply
-- 
gitgitgadget

