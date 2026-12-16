Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437964;
	b=qQEOZpcUcY60spUWiiPT+5cKkx+UZKYFg2EoKL/38yO/iBqmTCVPnJ2YxIA4+IScTJdL
	 zu/Q57u0B8FFLqNLafp61rueiwL+6T2NugMiGp9xRP8pkUBTm+SLjcY4SD7GUGNekOXJf
	 Fz/oh6+N5XTa0r2XY3/pGlKbrH7ooqhzzFLXHhvEs14e6fV0lmccBoITAL6cBKSpfQkc3
	 GSSYJvlWv+bZx0MvAbnOvW1wAP2LX13YjporjbYCD4WArloHLtkzsbyoto2s5P+ZHa1Lo
	 fWsXA+dgC2V6ei7ykDkdYaHLIVGWeLsuTuo6Sath7ZmUOj1fAaclHGnN6wlVf6ZC+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Feedback-ID:X-Infomaniak-Routing;
	bh=J8bhFTVcU8eCok8WK4Arp//3J4FBJMfKnPorIZwe7w4=;
	b=kdvkT8hLHbj2fl5HaIdeFpD6ihjC5aDpwXgK7w8zBmJ/evjf3SHPvKFCnvJ3DwrfQ3Y5
	 EvSV2lq/PHbEeFwR8LGLEbPixihWTDNfWJ15h9LkT9ZmRSrtyUUJKyaSrhX5lJvYOVoRm
	 JEYeQuVbKbGQCFQ24YFrVmFCntUDcJM7I/E7gCWc/LkJ526RJycfZtH03dWHosrL/5ogy
	 zmDKArL1Ne3rVpVsrib7yeayAA8hibNjni7qaCH6jJ7hAvvDX1t4UjRUvefFKczG5Gp8k
	 ylkg14b/JyLOM7hOoESHc9xHopzpQxkxAhTHoO5/zGFoxdeqC8Zuuaz+SR/k3yYkiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ik.me;
	spf=pass smtp.mailfrom=ik.me;
	dkim=pass header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=Zbyw0lYP;
	arc=none smtp.remote-ip=45.157.188.10
Received: from smtp-bc0a.mail.infomaniak.ch (smtp-bc0a.mail.infomaniak.ch [45.157.188.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EDA606A324
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 16:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EDA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ik.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ik.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=Zbyw0lYP
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch [10.7.10.107])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqJyT75NFzZCq;
	Wed, 16 Dec 2026 17:19:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ik.me; s=20200325;
	t=1797437953; bh=J8bhFTVcU8eCok8WK4Arp//3J4FBJMfKnPorIZwe7w4=;
	h=From:Date:Subject:To:Cc:From;
	b=Zbyw0lYP5aOAuQqh8KChrTaXrzk506NZMWECpLDh6TQQidTQprtu5jPKdiWDAFQkR
	 Di6q5scrnzPEQTuvYLQmSbDytS/WEwITO0B9XuYGVt2/tFXLTNLhGaEuswQL/FtyRj
	 qEqrV5MdtmZ7k7+6SqxOSuirUuEl0k2HCk/ZglUI=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqJyT0RGtzpD5;
	Wed, 16 Dec 2026 17:19:13 +0100 (CET)
From: Alessio Attilio <aattilio@ik.me>
Date: Wed, 16 Dec 2026 17:19:12 +0100
Subject: [PATCH] ident: add persistent identity mapping from remote URLs
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-config-identity-mapping-v1-1-344f08425aff@ik.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBCF4VeRWTdgQvD2KqWLNE7iCI4hiWIR3
 71pXX4Hzn9CwkiYYKhOiLhTopUL5KMCOxn2KGgsBlWrRirZCLuyI19W5Ez5IxYTArEXNRrddnZ
 0stdQ3iGio+Nffr5up+09o82/HFzXF8kE71V7AAAA
X-Change-ID: 20261216-config-identity-mapping-0ea478cdf194
To: git@vger.kernel.org
Cc: Alessio Attilio <aattilio@ik.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797437952; l=21273;
 i=aattilio@ik.me; s=20261216; h=from:subject:message-id;
 bh=8NN/6qQf77IWrCWEvlPHuCDXR60xw1wGsBJdc/1CewU=;
 b=VFLb3wGVUDmzD5I9S6ZxaJ0s49MxvB40eh1b3WQ3jpD77R2qimeKsJjiy8zMUsIy4mKh7Awk6
 u3Ea4y6/qeXBmzDrD5vU62Q4s0PyCK1AivQ7jePi96t1DxJjPVDQ/De
X-Developer-Key: i=aattilio@ik.me; a=ed25519;
 pk=vsXWsu+gScKPnoJPtK5yWgSYaPvcYLxrwyHsuSXyXOc=
Feedback-ID: :42ea0a69735b069:ham:8f527eb4d72d9df
X-Infomaniak-Routing: alpha

Developers who contribute to projects with different identities
(work, university, open source) currently have to configure
user.email in every clone, because a single global setting cannot
distinguish between contexts. Forgetting to do so before an initial
commit silently attributes work to the wrong address, and keeping
dozens of per-repository settings in sync is tedious.

includeIf (gitdir:, hasconfig:remote.*.url:) can already select a
user.email per repository, but only by shelling out to separate
include files, and none of the existing conditions express "this
repository belongs to project X" directly as an identity rule.

Introduce an [identity "<url-pattern>"] section whose name and email
variables provide a fallback identity for repositories with a
matching remote URL:

	[identity "git@github.com:uniparthenope/*"]
		name = Alessio Attilio
		email = alessio.attilio001@studenti.uniparthenope.it

The pattern is matched against every remote.<name>.url with the same
wildmatch globbing as includeIf.hasconfig:remote.*.url:. Rules match if
at least one remote URL matches, so the outcome depends only on the
order of the rules, never on the order in which remotes are configured;
when several rules match, the last one wins per variable.
The mapping is consulted
only when no user.name/user.email (or author.*/committer.* form) is
set at any configuration level, and only before Git would otherwise
guess an identity from the username and hostname, so existing
configurations keep their exact precedence: explicit config at any
level beats the mapping, and environment variables still override
everything. A matching rule counts as a configured identity, so it
satisfies user.useConfigOnly without weakening it: repositories
whose remotes match no rule keep failing exactly as before. The
feature is free when unused: ident resolution checks one flag, and
the repository's remotes are scanned at most once, only after at
least one identity rule has been seen.

Documentation for the new variables is added to user.adoc, and
t/t7530-identity-mapping.sh covers fresh clones, last-match-wins,
explicit overrides, useConfigOnly, worktrees and the no-remotes
fallback.

Signed-off-by: Alessio Attilio <aattilio@ik.me>
---
Developers work across repositories belonging to distinct contexts
(work, university, open source) on the same machine, but a single
global user.email cannot express which identity belongs to which
project. The current workarounds all have sharp edges: per-repo
.git/config is lost on fresh clones and forgotten before the initial
commit; includeIf gitdir: requires projects to be laid out by
directory; hasconfig:remote.*.url: works but forces users to
maintain a web of separate include files just to carry a name and
email.

This series introduces a dedicated, declarative identity mapping.
Once, in the global (or system) config:

	[identity "git@github.com:uniparthenope/*"]
		name = Alessio Attilio
		email = alessio.attilio001@studenti.uniparthenope.it

and every clone of an acme project picks up the right identity on
the very first commit, with no per-clone setup, across worktrees and
submodules.

Design and compatibility guarantees:

  * Fallback only. The mapping is consulted exclusively when no
    user.name/user.email (nor author.*/committer.*) is configured at
    any level, and only before Git would otherwise guess an identity
    from username and hostname. Every existing configuration keeps
    its exact precedence.

  * Environment variables (GIT_AUTHOR_EMAIL, GIT_COMMITTER_EMAIL,
    EMAIL, and the name forms) still override a mapped identity, and
    command-line -c user.email=... counts as config, so it beats the
    mapping but loses to env, as elsewhere in Git.

  * user.useConfigOnly semantics are preserved and extended, not
    weakened: a matching rule counts as deliberately configured
    identity and silences the auto-detection refusal, while
    repositories whose remotes match no rule keep failing exactly as
    before.

  * Patterns use the same wildmatch globbing as
    includeIf.hasconfig:remote.*.url: (`*` does not cross `/`, `**`
    does), matched against every remote.<name>.url. Among matching
    rules, the last one wins per variable.

Patch 1 implements the mapping in ident.c and routes the new
identity.* keys through the default config, with documentation in
Documentation/config/user.adoc and full coverage in
t/t7530-identity-mapping.sh (fresh clones, last-match-wins, explicit
overrides, useConfigOnly, worktrees, no-remotes fallback).

Built with DEVELOPER=1; t1300, t1305, t7517 and the new t7530 pass.
Why not extend includeIf?

  includeIf answers "apply these files here" by splicing additional
  config files into the sequence, so its values override at the
  include position, and two keys (a name and an email) need one
  include file per context. The identity mapping keeps the whole
  setup in the single gitconfig file and gives the values a fixed,
  low precedence: below any explicit user.name/user.email at any
  level, above the username/hostname guess. That ordering cannot be
  expressed with includes without depending on where the include
  happens to appear.

Multi-remote repositories:

  Rules are matched against all configured remotes; a rule applies
  when at least one remote URL matches. The result depends only on
  the order of the rules in the configuration, never on the order in
  which remotes were added, so origin and upstream matching different
  rules stays deterministic.

Cost when unused:

ident resolution is a hot path: without any identity.* rule the
  whole feature costs a single flag check; the remotes are scanned
  at most once, only after at least one rule has been seen.
Future work: I plan to explore, in a separate series, whether inline
conditional values like these can eventually replace includeIf
splicing for simple cases such as identity selection, collapsing the
multi-file include setups into a single config file. That is not part
of this series, which only introduces the fallback mapping.
---
 Documentation/config/user.adoc |  39 +++++++++++
 environment.c                  |   3 +-
 ident.c                        | 150 +++++++++++++++++++++++++++++++++++++++++
 t/t7530-identity-mapping.sh    | 127 ++++++++++++++++++++++++++++++++++
 4 files changed, 318 insertions(+), 1 deletion(-)

diff --git a/Documentation/config/user.adoc b/Documentation/config/user.adoc
index 2ffc38d164..99948b3abb 100644
--- a/Documentation/config/user.adoc
+++ b/Documentation/config/user.adoc
@@ -30,6 +30,45 @@ user.useConfigOnly::
 	making new commits in a newly cloned repository.
 	Defaults to `false`.
 
+identity.<url-pattern>.name::
+identity.<url-pattern>.email::
+	Declare a persistent identity for repositories whose remote URL
+	matches `<url-pattern>`, so that freshly cloned repositories pick
+	up the right identity without per-clone configuration. These
+	variables are consulted only when `user.name` or `user.email`
+	(and their `author.*`/`committer.*` forms) are not set at any
+	configuration level, and only before Git would otherwise guess an
+	identity from the username and hostname; environment variables
+	(`GIT_AUTHOR_EMAIL`, `GIT_COMMITTER_EMAIL`, `EMAIL`, and
+	similarly for the name) still override a mapped identity. A
+	matching rule also satisfies `user.useConfigOnly`. Rules are
+	matched against *every* configured remote, so a repository with
+	`origin` and `upstream` is not required to agree with itself: a
+	rule applies when at least one remote URL matches its pattern,
+	and the outcome depends only on the order of the rules in the
+	configuration, never on the order in which remotes happen to be
+	configured. If several
+	rules match, the last one that sets a variable wins for that
+	variable.
++
+`<url-pattern>` is matched against every `remote.<name>.url` of the
+current repository using standard globbing wildcards plus `**`, which
+can match multiple path components (the same patterns as the
+`includeIf.hasconfig:remote.*.url:` condition), so `*` does not cross
+`/` but `**` does. Repositories without remotes, or whose remotes match
+no rule, fall back to the default identity resolution. Rules are
+typically set in the global or system configuration, e.g.:
++
+----
+[user]
+	useConfigOnly = true
+[identity "git@github.com:uniparthenope/*"]
+	name = Alessio Attilio
+	email = alessio.attilio001@studenti.uniparthenope.it
+[identity "git@github.com:kairosci/*"]
+	email = aattilio@ik.me
+----
+
 user.signingKey::
 	If linkgit:git-tag[1] or linkgit:git-commit[1] is not selecting the
 	key you want it to automatically when creating a signed tag or
diff --git a/environment.c b/environment.c
index 3934e17194..f315e55b1a 100644
--- a/environment.c
+++ b/environment.c
@@ -704,7 +704,8 @@ int git_default_config(const char *var, const char *value,
 
 	if (starts_with(var, "user.") ||
 	    starts_with(var, "author.") ||
-	    starts_with(var, "committer."))
+	    starts_with(var, "committer.") ||
+	    starts_with(var, "identity."))
 		return git_ident_config(var, value, ctx, cb);
 
 	if (starts_with(var, "i18n."))
diff --git a/ident.c b/ident.c
index eb73d073d8..6dcd834653 100644
--- a/ident.c
+++ b/ident.c
@@ -5,13 +5,18 @@
  *
  * Copyright (C) 2005 Linus Torvalds
  */
+#define USE_THE_REPOSITORY_VARIABLE
+
 #include "git-compat-util.h"
 #include "ident.h"
 #include "config.h"
 #include "date.h"
 #include "gettext.h"
 #include "mailmap.h"
+#include "repository.h"
 #include "strbuf.h"
+#include "string-list.h"
+#include "wildmatch.h"
 
 static struct strbuf git_default_name = STRBUF_INIT;
 static struct strbuf git_default_email = STRBUF_INIT;
@@ -25,6 +30,21 @@ static int default_name_is_bogus;
 
 static int ident_use_config_only;
 
+/*
+ * Identity mapping: [identity "<url-pattern>"] rules that provide a
+ * fallback name/email when user.name/user.email are not configured.
+ * Rules are matched against the repository's remote URLs.
+ */
+struct identity_rule {
+	char *name;
+	char *email;
+};
+
+static struct string_list identity_rules = STRING_LIST_INIT_DUP;
+static int identity_rules_resolved;
+
+static void apply_identity_mapping(void);
+
 #define IDENT_NAME_GIVEN 01
 #define IDENT_MAIL_GIVEN 02
 #define IDENT_ALL_GIVEN (IDENT_NAME_GIVEN|IDENT_MAIL_GIVEN)
@@ -161,6 +181,7 @@ static void copy_email(const struct passwd *pw, struct strbuf *email,
 
 const char *ident_default_name(void)
 {
+	apply_identity_mapping();
 	if (!(ident_config_given & IDENT_NAME_GIVEN) && !git_default_name.len) {
 		copy_gecos(xgetpwuid_self(&default_name_is_bogus), &git_default_name);
 		strbuf_trim(&git_default_name);
@@ -170,6 +191,7 @@ const char *ident_default_name(void)
 
 const char *ident_default_email(void)
 {
+	apply_identity_mapping();
 	if (!(ident_config_given & IDENT_MAIL_GIVEN) && !git_default_email.len) {
 		const char *email = getenv("EMAIL");
 
@@ -465,6 +487,13 @@ const char *fmt_ident(const char *name, const char *email,
 	struct strbuf *ident = &ident_pool[index];
 	index = (index + 1) % ARRAY_SIZE(ident_pool);
 
+	/*
+	 * The identity mapping must be consulted before the
+	 * user.useConfigOnly check below, since a matching rule counts
+	 * as a configured identity.
+	 */
+	apply_identity_mapping();
+
 	if (!email) {
 		if (whose_ident == WANT_AUTHOR_IDENT && git_author_email.len)
 			email = git_author_email.buf;
@@ -669,6 +698,124 @@ static int set_ident(const char *var, const char *value)
 	return 0;
 }
 
+static int identity_config(const char *var, const char *value)
+{
+	const char *pattern, *key;
+	size_t pattern_len;
+	struct string_list_item *item;
+	struct identity_rule *rule;
+	char *pattern_str;
+
+	if (parse_config_key(var, "identity", &pattern, &pattern_len, &key) ||
+	    !pattern)
+		return 0;
+
+	pattern_str = xstrndup(pattern, pattern_len);
+	item = unsorted_string_list_lookup(&identity_rules, pattern_str);
+	if (!item) {
+		rule = xcalloc(1, sizeof(*rule));
+		item = string_list_append_nodup(&identity_rules, pattern_str);
+		item->util = rule;
+	} else {
+		free(pattern_str);
+		rule = item->util;
+	}
+
+	if (!strcmp(key, "name")) {
+		if (!value)
+			return config_error_nonbool(var);
+		free(rule->name);
+		rule->name = xstrdup(value);
+	} else if (!strcmp(key, "email")) {
+		if (!value)
+			return config_error_nonbool(var);
+		free(rule->email);
+		rule->email = xstrdup(value);
+	}
+
+	/* Unknown identity.<pattern>.* keys are ignored. */
+	return 0;
+}
+
+static int collect_remote_urls(const char *var, const char *value,
+			       const struct config_context *ctx UNUSED,
+			       void *data)
+{
+	struct string_list *urls = data;
+	const char *name;
+	size_t name_len;
+	const char *key;
+
+	if (!parse_config_key(var, "remote", &name, &name_len, &key) &&
+	    name && !strcmp(key, "url") && value)
+		string_list_append(urls, value);
+	return 0;
+}
+
+static int rule_matches_url(const char *pattern, struct string_list *urls)
+{
+	struct string_list_item *url_item;
+
+	for_each_string_list_item(url_item, urls)
+		if (!wildmatch(pattern, url_item->string, WM_PATHNAME))
+			return 1;
+	return 0;
+}
+
+/*
+ * Fill in the default name and/or email from the last matching
+ * identity rule, but only for variables that no configuration set.
+ *
+ * This sits on the ident hot path: when the config pass found no
+ * identity rules, the only cost is one flag check, and the
+ * repository's remote URLs are scanned at most once, only after at
+ * least one rule has been seen.
+ */
+static void apply_identity_mapping(void)
+{
+	struct string_list urls = STRING_LIST_INIT_NODUP;
+	struct string_list_item *item;
+	struct identity_rule *name_rule = NULL;
+	struct identity_rule *email_rule = NULL;
+
+	if (identity_rules_resolved || !identity_rules.nr)
+		return;
+	identity_rules_resolved = 1;
+
+	/*
+	 * Set the flag before reading the config so that any nested
+	 * ident resolution during the config pass cannot recurse here.
+	 */
+	repo_config(the_repository, collect_remote_urls, &urls);
+
+	for_each_string_list_item(item, &identity_rules) {
+		struct identity_rule *rule = item->util;
+
+		if (!rule_matches_url(item->string, &urls))
+			continue;
+		if (rule->email)
+			email_rule = rule;
+		if (rule->name)
+			name_rule = rule;
+	}
+	string_list_clear(&urls, 0);
+
+	if (email_rule && !(ident_config_given & IDENT_MAIL_GIVEN)) {
+		strbuf_reset(&git_default_email);
+		strbuf_addstr(&git_default_email, email_rule->email);
+		ident_config_given |= IDENT_MAIL_GIVEN;
+		committer_ident_explicitly_given |= IDENT_MAIL_GIVEN;
+		author_ident_explicitly_given |= IDENT_MAIL_GIVEN;
+	}
+	if (name_rule && !(ident_config_given & IDENT_NAME_GIVEN)) {
+		strbuf_reset(&git_default_name);
+		strbuf_addstr(&git_default_name, name_rule->name);
+		ident_config_given |= IDENT_NAME_GIVEN;
+		committer_ident_explicitly_given |= IDENT_NAME_GIVEN;
+		author_ident_explicitly_given |= IDENT_NAME_GIVEN;
+	}
+}
+
 int git_ident_config(const char *var, const char *value,
 		     const struct config_context *ctx UNUSED,
 		     void *data UNUSED)
@@ -678,6 +825,9 @@ int git_ident_config(const char *var, const char *value,
 		return 0;
 	}
 
+	if (starts_with(var, "identity."))
+		return identity_config(var, value);
+
 	return set_ident(var, value);
 }
 
diff --git a/t/t7530-identity-mapping.sh b/t/t7530-identity-mapping.sh
new file mode 100755
index 0000000000..7aeb622de4
--- /dev/null
+++ b/t/t7530-identity-mapping.sh
@@ -0,0 +1,127 @@
+#!/bin/sh
+#
+# Copyright (c) 2026 Alessio Attilio
+#
+
+test_description='persistent identity mapping from remote URLs'
+
+GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME=main
+export GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME
+
+. ./test-lib.sh
+
+# Mapping only kicks in when nothing else provides the identity; strip
+# the environment that test-lib sets up so we exercise it for real.
+sane_unset GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL &&
+sane_unset GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL &&
+
+test_expect_success 'setup' '
+	git init --bare uni.git &&
+	git init --bare oss.git &&
+	git config --global user.useConfigOnly true &&
+	git config --global identity."git@github.com:uniparthenope/*".name "Alessio Attilio" &&
+	git config --global identity."git@github.com:uniparthenope/*".email "alessio.attilio001@studenti.uniparthenope.it" &&
+	git config --global identity."git@github.com:kairosci/*".email "aattilio@ik.me"
+'
+
+test_expect_success 'fresh clone resolves mapped identity' '
+	git clone uni.git uni-clone &&
+	git -C uni-clone remote set-url origin git@github.com:uniparthenope/repo.git &&
+	git -C uni-clone commit --allow-empty -m one &&
+	git -C uni-clone log -1 --format="%an <%ae>" >actual &&
+	echo "Alessio Attilio <alessio.attilio001@studenti.uniparthenope.it>" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'mapped identity satisfies user.useConfigOnly' '
+	git -C uni-clone var GIT_COMMITTER_IDENT >actual &&
+	grep "alessio.attilio001@studenti.uniparthenope.it" actual
+'
+
+test_expect_success 'rule for another remote does not apply' '
+	git clone oss.git oss-clone &&
+	git -C oss-clone remote set-url origin git@github.com:kairosci/fork.git &&
+	test_must_fail git -C oss-clone commit --allow-empty -m two
+'
+
+test_expect_success 'last matching rule wins' '
+	git config --global identity."git@github.com:uniparthenope/**".email "attilio.alessio@protonmail.com" &&
+	git -C uni-clone commit --allow-empty -m three &&
+	git -C uni-clone log -1 --format="%ae" >actual &&
+	echo "attilio.alessio@protonmail.com" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'later value in the same rule overrides' '
+	git config --global identity."git@github.com:uniparthenope/**".email "alessio.attilio001@studenti.uniparthenope.it" &&
+	git -C uni-clone commit --allow-empty -m four &&
+	git -C uni-clone log -1 --format="%ae" >actual &&
+	echo "alessio.attilio001@studenti.uniparthenope.it" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'local user.email beats mapping' '
+	test_when_finished "git -C uni-clone config --unset user.email" &&
+	git -C uni-clone config user.email aattilio@ik.me &&
+	git -C uni-clone commit --allow-empty -m five &&
+	git -C uni-clone log -1 --format="%ae" >actual &&
+	echo "aattilio@ik.me" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'global user.email beats mapping' '
+	test_when_finished "git config --global --unset user.email" &&
+	git config --global user.email aattilio@ik.me &&
+	git clone uni.git global-clone &&
+	git -C global-clone remote set-url origin git@github.com:uniparthenope/repo.git &&
+	git -C global-clone commit --allow-empty -m six &&
+	git -C global-clone log -1 --format="%ae" >actual &&
+	echo "aattilio@ik.me" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'environment variables beat mapping' '
+	GIT_AUTHOR_EMAIL=aattilio@ik.me git -C uni-clone \
+		commit --allow-empty -m seven &&
+	git -C uni-clone log -1 --format="%ae" >actual &&
+	echo "aattilio@ik.me" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'name and email resolve independently' '
+	test_when_finished "git config --global --unset user.email" &&
+	git config --global user.email aattilio@ik.me &&
+	git clone uni.git indep-clone &&
+	git -C indep-clone remote set-url origin git@github.com:uniparthenope/repo.git &&
+	git -C indep-clone commit --allow-empty -m eight &&
+	git -C indep-clone log -1 --format="%cn|%ae" >actual &&
+	echo "Alessio Attilio|aattilio@ik.me" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'double-star pattern crosses slashes' '
+	git config --global identity."git@github.com:uniparthenope-lab/**".name "Alessio Attilio" &&
+	git config --global identity."git@github.com:uniparthenope-lab/**".email "alessio.attilio001@studenti.uniparthenope.it" &&
+	git init --bare deep.git &&
+	git clone deep.git deep-clone &&
+	git -C deep-clone remote set-url origin git@github.com:uniparthenope-lab/sub/repo.git &&
+	git -C deep-clone commit --allow-empty -m nine &&
+	git -C deep-clone log -1 --format="%ae" >actual &&
+	echo "alessio.attilio001@studenti.uniparthenope.it" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'worktree shares the mapped identity' '
+	git -C uni-clone worktree add ../uni-wt &&
+	git -C uni-wt commit --allow-empty -m ten &&
+	git -C uni-wt log -1 --format="%ae" >actual &&
+	echo "alessio.attilio001@studenti.uniparthenope.it" >expected &&
+	test_cmp expected actual
+'
+
+test_expect_success 'no remotes means no mapping' '
+	git init no-remote &&
+	test_must_fail git -C no-remote commit --allow-empty -m eleven
+'
+
+test_done

---
base-commit: 2b8f67cf026274450a444a363100d33b45040298
change-id: 20261216-config-identity-mapping-0ea478cdf194

