Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697025;
	b=gGdT8ze35DvyYyFIapFHy4SNqhJTvZzhS1stXItK33kP4CTLXM2yh9GtqbFV9xu25fn9
	 B1IgpH3ObCvV6iMGUiZRTvRaPMZVBDPr7dV3FKTk2HUIqNXbM6QcYcLBo/sh88vHXUgQ3
	 cz6C+HJpDEAoHqH2AZ9xiQyNoSTceJOGUjR+0T+ZaylgQqEWUz1u0JHQIzWSVJ/y987xH
	 R8TjNQjNtOGlMX1Vp4G/tluivg15GdHJyKXLPSg3fv/MgUTtE/JR+pNj7/ilBc4fVewTf
	 CkBDGQVAbe91MpAYbQu6EHmv8MfEkt5nRy9dhTgD8pWWTmFTYxS8s1dkGMVkIYBMnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697025;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPMN1lGEOs0zHUt3NcSbhrrRho0Fw7mCY1xt1NwWwHY=;
	b=e6mIvCCGaYem3bgKc38oTGAsbdATWUUhtNOIBlH/GJGoGze/nzFrti7bq5gzdVVoDgBr
	 bI8Y8uOgsKOjO3PfppCiI0sgF4UDQBGLJT9PxjOwDrFd/vbLs5b939zrd6fMH1Dn4GwXH
	 Raz11nV9Bgr2Fksrir/4ZaRJGiygrYVC4mbNFsdEBsuTnFyKqcTomhnurJnlF4ij/1DUV
	 NuefICXVPWgAsmVeIt9SmhkLcJOLEgRtkShIsyUjjrNRHesFGjmwMOvNDJRXCNxO4hdqh
	 FjP9GGIsTMctOFK3/Lntm5NO++zLra1b31OBUJGFnClcg03d6iYs/YxOVFBR/vz2bHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=IVQTxKlE;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C7E606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=IVQTxKlE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796697024; bh=xZMHxA1XNASm4u+uaOeAc+9mo1udVllo9ADBCVY6eAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IVQTxKlEyjpvEYJINLk1W5rKCwfsVvJ1io6IfzPeQYb687fdKcwotI6GbbcgYB63Q
	 zdMlRdFSe6pI4YPRp9vwhWVoW56Sih+mTaIWf2VNsEG4syJs4dFR1/4Hj6OhnOAU4d
	 wQWCk+tPq3ZX5G0qOOJBAnFUUvisl+VkrIHpjmDU=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 3D806642FE;
	Tue,  8 Dec 2026 02:30:24 +0000 (UTC)
From: Matt Hunter <m@lfurio.us>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Colin Hinton <colinlewishinton@gmail.com>
Subject: [PATCH v3 2/3] remote: defer remote.<name>.followRemoteHEAD validation
Date: Mon,  7 Dec 2026 21:29:13 -0500
Message-ID: <20261208022943.3357950-3-m@lfurio.us>
X-Mailer: git-send-email 2.98.0.rc0.260.g8fecd35053
In-Reply-To: <20261208022943.3357950-1-m@lfurio.us>
References: <20261018235508.848-1-colinlewishinton@gmail.com>
 <20261208022943.3357950-1-m@lfurio.us>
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

From: Colin Hinton <colinlewishinton@gmail.com>

Git emits a warning for an invalid remote followRemoteHEAD value during
any command that loads the remote's configuration, such as 'git push' or
'git remote -v', even though only 'git fetch' ever consults the value.

This was addressed for the general 'fetch.followRemoteHEAD' variable by
86129fddb7e6 (fetch.c: defer fetch.followRemoteHEAD validation,
2026-10-05).  Apply the same treatment now to
'remote.<name>.followRemoteHEAD' variables, which are still validated
when read in remote.c:handle_config().

Store the raw string when loaded and update the get_follow_remote_head()
helper function to parse either of the configuration variables when
needed.  Only at this point will a warning be raised due to a
misconfigured setting, and the parser will identify the affected
variable when this happens.

Commit 012bc566bad7 (remote set-head: set followRemoteHEAD to "warn" if
"always", 2024-12-05) added an interaction between git-remote and this
setting and also needs to read the configured value.  Address this by
parsing the raw string again in this spot.  This feature represents a
special case where 'always' is the only expected value, so no other
error checking is necessary here.

Now that the enum type for valid followRemoteHEAD modes is used
exclusively within git-fetch, move the type definition to
builtin/fetch.c.  We can drop the FOLLOW_REMOTE_UNCONFIGURED reserved
value, since the 'follow_remote_head_seen' flags (found in both the fetch
and remote config structs) serve this purpose.

Co-authored-by: Matt Hunter <m@lfurio.us>
Signed-off-by: Colin Hinton <colinlewishinton@gmail.com>
Signed-off-by: Matt Hunter <m@lfurio.us>
---
 builtin/fetch.c  | 71 +++++++++++++++++++++++++++++-------------------
 builtin/remote.c |  3 +-
 remote.c         | 28 +++----------------
 remote.h         | 13 ++-------
 t/t5510-fetch.sh | 18 ++++++++++++
 5 files changed, 69 insertions(+), 64 deletions(-)

diff --git a/builtin/fetch.c b/builtin/fetch.c
index fa45a460cb1b..f66ae39b2c06 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -65,6 +65,14 @@ enum display_format {
 	DISPLAY_FORMAT_PORCELAIN,
 };
 
+#define BUILTIN_FOLLOW_REMOTE_HEAD_DFLT FOLLOW_REMOTE_CREATE
+enum follow_remote_head_settings {
+	FOLLOW_REMOTE_NEVER = 0,
+	FOLLOW_REMOTE_CREATE,
+	FOLLOW_REMOTE_WARN,
+	FOLLOW_REMOTE_ALWAYS,
+};
+
 struct display_state {
 	struct strbuf buf;
 
@@ -188,35 +196,41 @@ static int git_fetch_config(const char *k, const char *v,
 }
 
 static enum follow_remote_head_settings get_follow_remote_head(
-		const struct transport *transport, const struct fetch_config *config)
+		const struct transport *transport, const struct fetch_config *config,
+		const char **no_warn_branch)
 {
 	int ret = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
+	char *key = NULL;
 	const char *setting = NULL;
 
-	/*
-	 * See remote.c's handling of remote.<name>.followRemoteHEAD
-	 * for the analogous, still-unresolved case.
-	 */
-	if (transport->remote->follow_remote_head)
-		return transport->remote->follow_remote_head;
-	else if (config->follow_remote_head_seen)
+	if (transport->remote->follow_remote_head_seen) {
+		key = xstrfmt("remote.%s.followRemoteHEAD", transport->remote->name);
+		setting = transport->remote->follow_remote_head_raw;
+	} else if (config->follow_remote_head_seen) {
+		key = xstrdup("fetch.followRemoteHEAD");
 		setting = config->follow_remote_head_raw;
-	else
-		return ret;
-
-	if (!setting)
-		die(_("missing value for 'fetch.followRemoteHEAD'"));
-	else if (!strcmp(setting, "never"))
-		ret = FOLLOW_REMOTE_NEVER;
-	else if (!strcmp(setting, "create"))
-		ret = FOLLOW_REMOTE_CREATE;
-	else if (!strcmp(setting, "warn"))
-		ret = FOLLOW_REMOTE_WARN;
-	else if (!strcmp(setting, "always"))
-		ret = FOLLOW_REMOTE_ALWAYS;
-	else
-		warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"),
-				setting);
+		no_warn_branch = NULL;
+	}
+
+	if (key) {
+		if (!setting)
+			die(_("missing value for '%s'"), key);
+		else if (!strcmp(setting, "never"))
+			ret = FOLLOW_REMOTE_NEVER;
+		else if (!strcmp(setting, "create"))
+			ret = FOLLOW_REMOTE_CREATE;
+		else if (!strcmp(setting, "warn"))
+			ret = FOLLOW_REMOTE_WARN;
+		else if (no_warn_branch &&
+				skip_prefix(setting, "warn-if-not-", no_warn_branch))
+			ret = FOLLOW_REMOTE_WARN;
+		else if (!strcmp(setting, "always"))
+			ret = FOLLOW_REMOTE_ALWAYS;
+		else
+			warning(_("unrecognized %s value '%s' ignored"), key, setting);
+
+		free(key);
+	}
 
 	return ret;
 }
@@ -1778,12 +1792,11 @@ static void warn_set_head(const char *remote, const char *head_name,
 }
 
 static int set_head(const struct ref *remote_refs, struct remote *remote,
-			int follow_remote_head)
+		int follow_remote_head, const char *no_warn_branch)
 {
 	int result = 0, create_only, baremirror, was_detached;
 	struct strbuf b_head = STRBUF_INIT, b_remote_head = STRBUF_INIT,
 		      b_local_head = STRBUF_INIT;
-	const char *no_warn_branch = remote->no_warn_branch;
 	char *head_name = NULL;
 	struct ref *ref, *matches;
 	struct ref *fetch_map = NULL, **fetch_map_tail = &fetch_map;
@@ -1973,6 +1986,7 @@ static int do_fetch(struct transport *transport,
 	struct strmap rejected_refs = STRMAP_INIT;
 	int summary_width = 0;
 	int follow_remote_head = FOLLOW_REMOTE_NEVER;
+	const char *no_warn_branch = NULL;
 
 	if (tags == TAGS_DEFAULT) {
 		if (transport->remote->fetch_tags == 2)
@@ -1996,7 +2010,8 @@ static int do_fetch(struct transport *transport,
 		if (transport->remote->fetch.nr) {
 			refspec_ref_prefixes(&transport->remote->fetch,
 					     &transport_ls_refs_options.ref_prefixes);
-			follow_remote_head = get_follow_remote_head(transport, config);
+			follow_remote_head = get_follow_remote_head(transport, config,
+					&no_warn_branch);
 		}
 		if (branch && branch_has_merge_config(branch) &&
 		    !strcmp(branch->remote_name, transport->remote->name)) {
@@ -2204,7 +2219,7 @@ static int do_fetch(struct transport *transport,
 		 * Way too many cases where this can go wrong so let's just
 		 * ignore errors and fail silently for now.
 		 */
-		set_head(remote_refs, transport->remote, follow_remote_head);
+		set_head(remote_refs, transport->remote, follow_remote_head, no_warn_branch);
 	}
 
 cleanup:
diff --git a/builtin/remote.c b/builtin/remote.c
index fb7e5b114fdc..dcf4fc0c6438 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -1606,7 +1606,8 @@ static int set_head(int argc, const char **argv, const char *prefix,
 	}
 	if (opt_a)
 		report_set_head_auto(argv[0], head_name, &b_local_head, was_detached);
-	if (remote->follow_remote_head == FOLLOW_REMOTE_ALWAYS) {
+	if (remote->follow_remote_head_raw &&
+			!strcmp(remote->follow_remote_head_raw, "always")) {
 		struct strbuf config_name = STRBUF_INIT;
 		strbuf_addf(&config_name,
 			"remote.%s.followremotehead", remote->name);
diff --git a/remote.c b/remote.c
index 49ee2ea3186c..fa230005ffd5 100644
--- a/remote.c
+++ b/remote.c
@@ -184,6 +184,7 @@ static void remote_clear(struct remote *remote)
 	string_list_clear(&remote->server_options, 0);
 	string_list_clear(&remote->negotiation_restrict, 0);
 	string_list_clear(&remote->negotiation_include, 0);
+	free(remote->follow_remote_head_raw);
 }
 
 static void add_merge(struct branch *branch, const char *name)
@@ -581,30 +582,9 @@ static int handle_config(const char *key, const char *value,
 		return parse_transport_option(key, value,
 					      &remote->negotiation_include);
 	} else if (!strcmp(subkey, "followremotehead")) {
-		const char *no_warn_branch;
-		/*
-		 * NEEDSWORK: this is validated/warned about here, during config
-		 * parsing, regardless of whether the fetch that triggered this
-		 * parse will ever consult it for this particular remote. See
-		 * fetch.c's deferred handling of fetch.followRemoteHEAD for the
-		 * pattern this should likely follow.
-		 */
-		if (!strcmp(value, "never"))
-			remote->follow_remote_head = FOLLOW_REMOTE_NEVER;
-		else if (!strcmp(value, "create"))
-			remote->follow_remote_head = FOLLOW_REMOTE_CREATE;
-		else if (!strcmp(value, "warn")) {
-			remote->follow_remote_head = FOLLOW_REMOTE_WARN;
-			remote->no_warn_branch = NULL;
-		} else if (skip_prefix(value, "warn-if-not-", &no_warn_branch)) {
-			remote->follow_remote_head = FOLLOW_REMOTE_WARN;
-			remote->no_warn_branch = no_warn_branch;
-		} else if (!strcmp(value, "always")) {
-			remote->follow_remote_head = FOLLOW_REMOTE_ALWAYS;
-		} else {
-			warning(_("unrecognized followRemoteHEAD value '%s' ignored"),
-				value);
-		}
+		free(remote->follow_remote_head_raw);
+		remote->follow_remote_head_raw = xstrdup_or_null(value);
+		remote->follow_remote_head_seen = 1;
 	}
 	return 0;
 }
diff --git a/remote.h b/remote.h
index cca02033b9d7..b95f00df2da6 100644
--- a/remote.h
+++ b/remote.h
@@ -62,15 +62,6 @@ struct remote_state {
 void remote_state_clear(struct remote_state *remote_state);
 struct remote_state *remote_state_new(void);
 
-#define BUILTIN_FOLLOW_REMOTE_HEAD_DFLT FOLLOW_REMOTE_CREATE
-enum follow_remote_head_settings {
-	FOLLOW_REMOTE_UNCONFIGURED = 0,
-	FOLLOW_REMOTE_NEVER,
-	FOLLOW_REMOTE_CREATE,
-	FOLLOW_REMOTE_WARN,
-	FOLLOW_REMOTE_ALWAYS,
-};
-
 struct remote {
 	struct hashmap_entry ent;
 
@@ -122,8 +113,8 @@ struct remote {
 	struct string_list negotiation_restrict;
 	struct string_list negotiation_include;
 
-	enum follow_remote_head_settings follow_remote_head;
-	const char *no_warn_branch;
+	char *follow_remote_head_raw;
+	int follow_remote_head_seen;
 };
 
 /**
diff --git a/t/t5510-fetch.sh b/t/t5510-fetch.sh
index 17c0be499c40..a506e2c60d17 100755
--- a/t/t5510-fetch.sh
+++ b/t/t5510-fetch.sh
@@ -290,6 +290,24 @@ test_expect_success "fetch test followRemoteHEAD warn-if-not-branch branch is di
 	test "z$head" = "z$branch"
 '
 
+test_expect_success "fetch test default followRemoteHEAD warn-if-not-branch is not supported" '
+	git -C two rev-parse --verify refs/remotes/origin/other &&
+	git -C two remote set-head origin other &&
+	test_config -C two fetch.followRemoteHEAD "warn-if-not-main" &&
+	git -C two fetch >out 2>err &&
+	test_must_be_empty out &&
+	test_grep "unrecognized fetch.followRemoteHEAD value ${SQ}warn-if-not-main${SQ} ignored" err &&
+	echo refs/remotes/origin/other >expect &&
+	git -C two symbolic-ref refs/remotes/origin/HEAD >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success "fetch test followRemoteHEAD unrecognized value names the remote" '
+	test_config -C two remote.origin.followRemoteHEAD bogus &&
+	git -C two fetch 2>err &&
+	test_grep "unrecognized remote.origin.followRemoteHEAD value ${SQ}bogus${SQ} ignored" err
+'
+
 test_expect_success "fetch test default followRemoteHEAD always" '
 	git -C two rev-parse --verify refs/remotes/origin/other &&
 	git -C two remote set-head origin other &&
-- 
2.98.0.rc0.260.g8fecd35053

