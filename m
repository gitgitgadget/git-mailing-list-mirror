Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697020;
	b=iSdV7+UV+Pnw5oMQNOkeCADk2pkddrDYK2Pg6nXDh79BL5Z/NV4vcH9ZALOpINWRl7Ev
	 4COTmom5Oot7brDb6ggkdISTef2NujmGiistwQNmsmKVl5xME1ZzXO39L7i3gikfpzXXK
	 n97QkEEt8PlNJICz0FkbC2QR7dAG7FCxjB/u1Tcy5JjXcNQETArLwYxm+M6OWD9waT35a
	 wP5TQCibiS9FLn4rSKtesqXKgSx60gl3BuohZq/7cC/eB/taExiPrWRjfrw2LU0rvezoG
	 mihVVYnmHOheKrRWr1NH7wiRyrGm0XgDSJ2bX2iAghgbrg9qx+VDgLkE/b+jHL+Wsow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697020;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zTETpZ7HpfQT0UWf1zT1sE9OUdvFVjneqG+aNxOIvfk=;
	b=aMc+l2/mFUTbhdQk+TFkPKwds4yQZxZZlQCuQBcbH5G2vmJWlI6blBKB/wkh2ol0iIXF
	 gTWx9AvWMqZBpUi6ULWJsTWhCghl/Z4YloEXe0hSu7d5+N7ZbQXZKIaQFe+qQ8U6zEug1
	 gLtLvf9cTIHu/ksVqT4+bQNONvCVZxA597DRgcVaiOqiMRrYi61ezHjMzIVAGlR06yZhl
	 /lcyIxQRGJ3BdhDS6sTTqiqScdmhIyBnDjUAV7PF1Lz6IBpiGW/d2DL/wdgusx92dBM2Z
	 QfSCUifuSX+cjdzFIuK2jxMyjnN0kDcnDqWhvvLdksTKxYYBCszrYmFqS0iPh67sEPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=d3BkxvbO;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0768F606A339
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0768F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=d3BkxvbO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796697013; bh=CSo9AbsGTDPy+xVit8w2ztxFlLTXtshgsI4Y00wnLLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d3BkxvbOo9y1rqvw0xsLx33opd7TWPdgTec0ilz5EPYwZRkSdt83ojZgC4tyWEYx1
	 xLIFw5Qz4nMkxcCgMQkv0zHbQEGBtgiGII28OCscHr/fXKOxdqpIKDkymzFzH4Hmmm
	 /EOQZe7vR71AH0AmE7NA176c88ckHYiwTsdc4AXM=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 381106419C;
	Tue,  8 Dec 2026 02:30:13 +0000 (UTC)
From: Matt Hunter <m@lfurio.us>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Colin Hinton <colinlewishinton@gmail.com>
Subject: [PATCH v3 0/3] remote.<name>.followRemoteHEAD lazy evaluation
Date: Mon,  7 Dec 2026 21:29:11 -0500
Message-ID: <20261208022943.3357950-1-m@lfurio.us>
X-Mailer: git-send-email 2.98.0.rc0.260.g8fecd35053
In-Reply-To: <20261018235508.848-1-colinlewishinton@gmail.com>
References: <20261018235508.848-1-colinlewishinton@gmail.com>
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

Prevent git commands from producing errors/warnings due to a
misconfigured 'remote.<name>.followRemoteHEAD' in situations that do not
need to consult the value.  This topic wraps up the work anticipated by
7d00999b1057 (fetch: add configuration variable fetch.followRemoteHEAD,
2026-06-19) and 86129fddb7e6 (fetch.c: defer fetch.followRemoteHEAD
validation, 2026-10-05).

v3 converts the topic to a multi-patch series:

Patch 1/3 is the callsite cleanup/refactor for the
get_follow_remote_head() helper that was originally discussed in [1],
and later iterated on in [2].  The patch was rewritten to apply cleanly
to master.

Patch 2/3 is Colin's v2 patch of this topic, updated to apply atop the
previous patch, and with some minor improvements from v2 included as
well.  See the change itemization and diffs below.

Patch 3/3 is the documentation formatting fix from earlier rounds split
out to its own patch.

The usual range-diff with the previous round is at the end of this cover
letter.  However, just before it is an interdiff comparing this v3
against v2 with the proposed refactor from [2] applied on top of it.

As of v15 of hn/fetch-refmap, it and this topic are no longer in
conflict, and these resulting patches merge cleanly to master, next, and
seen.

[1] <xmqqecdezfr1.fsf@gitster.g>
[2] <DMJFKJCI5DLL.12R7AMFO4DK2Y@lfurio.us>

Changes in v3:
  - Add refactor of call setup for get_follow_remote_head()
  - Drop FOLLOW_REMOTE_UNCONFIGURED from enum values
  - Apply whitespace fixups
  - Split out to multiple patches
  - Link to v2: https://patch.msgid.link/20261023185007.21642-1-colinlewishinton@gmail.com
  - Link to v1: https://patch.msgid.link/20261018235508.848-1-colinlewishinton@gmail.com

Colin Hinton (1):
  remote: defer remote.<name>.followRemoteHEAD validation

Matt Hunter (2):
  fetch: refactor get_follow_remote_head() setup code
  doc: remote: fix style for warn-if-not-<branch> value

 Documentation/config/remote.adoc |  4 +-
 builtin/fetch.c                  | 76 +++++++++++++++++++++-----------
 builtin/remote.c                 |  3 +-
 remote.c                         | 28 ++----------
 remote.h                         | 13 +-----
 t/t5510-fetch.sh                 | 18 ++++++++
 6 files changed, 78 insertions(+), 64 deletions(-)

Interdiff against v2 and proposed changes:
   diff --git a/builtin/fetch.c b/builtin/fetch.c
   index 844ff5105f91..f66ae39b2c06 100644
   --- a/builtin/fetch.c
   +++ b/builtin/fetch.c
   @@ -67,8 +67,7 @@ enum display_format {
    
    #define BUILTIN_FOLLOW_REMOTE_HEAD_DFLT FOLLOW_REMOTE_CREATE
    enum follow_remote_head_settings {
   -	FOLLOW_REMOTE_UNCONFIGURED = 0,
   -	FOLLOW_REMOTE_NEVER,
   +	FOLLOW_REMOTE_NEVER = 0,
    	FOLLOW_REMOTE_CREATE,
    	FOLLOW_REMOTE_WARN,
    	FOLLOW_REMOTE_ALWAYS,
   @@ -1793,7 +1792,7 @@ static void warn_set_head(const char *remote, const char *head_name,
    }
    
    static int set_head(const struct ref *remote_refs, struct remote *remote,
   -		    int follow_remote_head, const char *no_warn_branch)
   +		int follow_remote_head, const char *no_warn_branch)
    {
    	int result = 0, create_only, baremirror, was_detached;
    	struct strbuf b_head = STRBUF_INIT, b_remote_head = STRBUF_INIT,
   @@ -2011,9 +2010,8 @@ static int do_fetch(struct transport *transport,
    		if (transport->remote->fetch.nr) {
    			refspec_ref_prefixes(&transport->remote->fetch,
    					     &transport_ls_refs_options.ref_prefixes);
   -			follow_remote_head =
   -				get_follow_remote_head(transport, config,
   -						&no_warn_branch);
   +			follow_remote_head = get_follow_remote_head(transport, config,
   +					&no_warn_branch);
    		}
    		if (branch && branch_has_merge_config(branch) &&
    		    !strcmp(branch->remote_name, transport->remote->name)) {
   diff --git a/builtin/remote.c b/builtin/remote.c
   index aad92c7dcd37..dcf4fc0c6438 100644
   --- a/builtin/remote.c
   +++ b/builtin/remote.c
   @@ -1607,7 +1607,7 @@ static int set_head(int argc, const char **argv, const char *prefix,
    	if (opt_a)
    		report_set_head_auto(argv[0], head_name, &b_local_head, was_detached);
    	if (remote->follow_remote_head_raw &&
   -	    !strcmp(remote->follow_remote_head_raw, "always")) {
   +			!strcmp(remote->follow_remote_head_raw, "always")) {
    		struct strbuf config_name = STRBUF_INIT;
    		strbuf_addf(&config_name,
    			"remote.%s.followremotehead", remote->name);
   diff --git a/t/t5510-fetch.sh b/t/t5510-fetch.sh
   index 5b97dced1275..a506e2c60d17 100755
   --- a/t/t5510-fetch.sh
   +++ b/t/t5510-fetch.sh
   @@ -303,9 +303,9 @@ test_expect_success "fetch test default followRemoteHEAD warn-if-not-branch is n
    '
    
    test_expect_success "fetch test followRemoteHEAD unrecognized value names the remote" '
   -   	test_config -C two remote.origin.followRemoteHEAD bogus &&
   -   	git -C two fetch 2>err &&
   -   	test_grep "unrecognized remote.origin.followRemoteHEAD value ${SQ}bogus${SQ} ignored" err
   +	test_config -C two remote.origin.followRemoteHEAD bogus &&
   +	git -C two fetch 2>err &&
   +	test_grep "unrecognized remote.origin.followRemoteHEAD value ${SQ}bogus${SQ} ignored" err
    '
    
    test_expect_success "fetch test default followRemoteHEAD always" '

Range-diff against v2:
-:  ------------ > 1:  df9d490f8d06 fetch: refactor get_follow_remote_head() setup code
1:  58ad6bc1f383 ! 2:  240f20b0ceac remote.c: defer remote.<name>.followRemoteHEAD validation
    @@ Metadata
     Author: Colin Hinton <colinlewishinton@gmail.com>
     
      ## Commit message ##
    -    remote.c: defer remote.<name>.followRemoteHEAD validation
    +    remote: defer remote.<name>.followRemoteHEAD validation
     
    -    Continuing from 86129fd (fetch.c: defer fetch.followRemoteHEAD
    -    validation), apply the same treatment to
    -    remote.<name>.followRemoteHEAD, which is still validated in
    -    handle_config(). That emits a warning for any command that loads the
    -    remote configuration, such as "git push" or "git remote -v", even
    -    though only "git fetch" ever consults the value.
    +    Git emits a warning for an invalid remote followRemoteHEAD value during
    +    any command that loads the remote's configuration, such as 'git push' or
    +    'git remote -v', even though only 'git fetch' ever consults the value.
     
    -    Store the raw string in struct remote instead, and resolve it lazily
    -    in do_fetch() through the get_follow_remote_head() helper introduced
    -    by 86129fd. This replaces the parsed follow_remote_head and
    -    no_warn_branch members, and the NEEDSWORK comment left behind by
    -    86129fd is removed. "git remote set-head" now compares against the
    -    raw string to decide whether to rewrite "always" to "warn".
    +    This was addressed for the general 'fetch.followRemoteHEAD' variable by
    +    86129fddb7e6 (fetch.c: defer fetch.followRemoteHEAD validation,
    +    2026-10-05).  Apply the same treatment now to
    +    'remote.<name>.followRemoteHEAD' variables, which are still validated
    +    when read in remote.c:handle_config().
     
    -    Moved enum follow_remote_head_settings to builtin/fetch.c as it is no
    -    longer referenced in remote.
    +    Store the raw string when loaded and update the get_follow_remote_head()
    +    helper function to parse either of the configuration variables when
    +    needed.  Only at this point will a warning be raised due to a
    +    misconfigured setting, and the parser will identify the affected
    +    variable when this happens.
     
    -    Messages for an unrecognized or missing value name the full variable
    -    name prefix, as the helper now serves both the fetch-level and
    -    the remote-level setting.
    +    Commit 012bc566bad7 (remote set-head: set followRemoteHEAD to "warn" if
    +    "always", 2024-12-05) added an interaction between git-remote and this
    +    setting and also needs to read the configured value.  Address this by
    +    parsing the raw string again in this spot.  This feature represents a
    +    special case where 'always' is the only expected value, so no other
    +    error checking is necessary here.
     
    -    Signed-off-by: Colin Hinton <colinlewishinton@gmail.com>
    +    Now that the enum type for valid followRemoteHEAD modes is used
    +    exclusively within git-fetch, move the type definition to
    +    builtin/fetch.c.  We can drop the FOLLOW_REMOTE_UNCONFIGURED reserved
    +    value, since the 'follow_remote_head_seen' flags (found in both the fetch
    +    and remote config structs) serve this purpose.
     
    - ## Documentation/config/remote.adoc ##
    -@@ Documentation/config/remote.adoc: remote.<name>.followRemoteHEAD::
    - 	accepted values.
    - +
    - In addition to the values supported by `fetch.followRemoteHEAD`, this setting
    --may also take on the value "warn-if-not-`$branch`", which behaves like "warn",
    --but ignores the warning if the remote's `HEAD` is `remotes/<name>/$branch`.
    -+may also take on the value "warn-if-not-`<branch>`", which behaves like "warn",
    -+but ignores the warning if the remote's `HEAD` is `remotes/<name>/<branch>`.
    +    Co-authored-by: Matt Hunter <m@lfurio.us>
    +    Signed-off-by: Colin Hinton <colinlewishinton@gmail.com>
    +    Signed-off-by: Matt Hunter <m@lfurio.us>
     
      ## builtin/fetch.c ##
     @@ builtin/fetch.c: enum display_format {
    @@ builtin/fetch.c: enum display_format {
      
     +#define BUILTIN_FOLLOW_REMOTE_HEAD_DFLT FOLLOW_REMOTE_CREATE
     +enum follow_remote_head_settings {
    -+	FOLLOW_REMOTE_UNCONFIGURED = 0,
    -+	FOLLOW_REMOTE_NEVER,
    ++	FOLLOW_REMOTE_NEVER = 0,
     +	FOLLOW_REMOTE_CREATE,
     +	FOLLOW_REMOTE_WARN,
     +	FOLLOW_REMOTE_ALWAYS,
    @@ builtin/fetch.c: enum display_format {
      	struct strbuf buf;
      
     @@ builtin/fetch.c: static int git_fetch_config(const char *k, const char *v,
    - 	return git_default_config(k, v, ctx, cb);
      }
      
    --static enum follow_remote_head_settings get_follow_remote_head(const char *setting)
    -+static enum follow_remote_head_settings get_follow_remote_head(const char *setting,
    -+    const char *key, const char **no_warn_branch)
    + static enum follow_remote_head_settings get_follow_remote_head(
    +-		const struct transport *transport, const struct fetch_config *config)
    ++		const struct transport *transport, const struct fetch_config *config,
    ++		const char **no_warn_branch)
      {
    - 	if (!setting)
    + 	int ret = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
    ++	char *key = NULL;
    + 	const char *setting = NULL;
    + 
    +-	/*
    +-	 * See remote.c's handling of remote.<name>.followRemoteHEAD
    +-	 * for the analogous, still-unresolved case.
    +-	 */
    +-	if (transport->remote->follow_remote_head)
    +-		return transport->remote->follow_remote_head;
    +-	else if (config->follow_remote_head_seen)
    ++	if (transport->remote->follow_remote_head_seen) {
    ++		key = xstrfmt("remote.%s.followRemoteHEAD", transport->remote->name);
    ++		setting = transport->remote->follow_remote_head_raw;
    ++	} else if (config->follow_remote_head_seen) {
    ++		key = xstrdup("fetch.followRemoteHEAD");
    + 		setting = config->follow_remote_head_raw;
    +-	else
    +-		return ret;
    +-
    +-	if (!setting)
     -		die(_("missing value for 'fetch.followRemoteHEAD'"));
    -+		die(_("missing value for '%s'"), key);
    - 	else if (!strcmp(setting, "never"))
    - 		return FOLLOW_REMOTE_NEVER;
    - 	else if (!strcmp(setting, "create"))
    - 		return FOLLOW_REMOTE_CREATE;
    - 	else if (!strcmp(setting, "warn"))
    - 		return FOLLOW_REMOTE_WARN;
    -+	else if (no_warn_branch && skip_prefix(setting, "warn-if-not-", no_warn_branch))
    -+		return FOLLOW_REMOTE_WARN;
    - 	else if (!strcmp(setting, "always"))
    - 		return FOLLOW_REMOTE_ALWAYS;
    --	warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"), setting);
    -+	warning(_("unrecognized %s value '%s' ignored"), key, setting);
    - 	return BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
    - }
    +-	else if (!strcmp(setting, "never"))
    +-		ret = FOLLOW_REMOTE_NEVER;
    +-	else if (!strcmp(setting, "create"))
    +-		ret = FOLLOW_REMOTE_CREATE;
    +-	else if (!strcmp(setting, "warn"))
    +-		ret = FOLLOW_REMOTE_WARN;
    +-	else if (!strcmp(setting, "always"))
    +-		ret = FOLLOW_REMOTE_ALWAYS;
    +-	else
    +-		warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"),
    +-				setting);
    ++		no_warn_branch = NULL;
    ++	}
    ++
    ++	if (key) {
    ++		if (!setting)
    ++			die(_("missing value for '%s'"), key);
    ++		else if (!strcmp(setting, "never"))
    ++			ret = FOLLOW_REMOTE_NEVER;
    ++		else if (!strcmp(setting, "create"))
    ++			ret = FOLLOW_REMOTE_CREATE;
    ++		else if (!strcmp(setting, "warn"))
    ++			ret = FOLLOW_REMOTE_WARN;
    ++		else if (no_warn_branch &&
    ++				skip_prefix(setting, "warn-if-not-", no_warn_branch))
    ++			ret = FOLLOW_REMOTE_WARN;
    ++		else if (!strcmp(setting, "always"))
    ++			ret = FOLLOW_REMOTE_ALWAYS;
    ++		else
    ++			warning(_("unrecognized %s value '%s' ignored"), key, setting);
    ++
    ++		free(key);
    ++	}
      
    + 	return ret;
    + }
     @@ builtin/fetch.c: static void warn_set_head(const char *remote, const char *head_name,
      }
      
      static int set_head(const struct ref *remote_refs, struct remote *remote,
     -			int follow_remote_head)
    -+		    int follow_remote_head, const char *no_warn_branch)
    ++		int follow_remote_head, const char *no_warn_branch)
      {
      	int result = 0, create_only, baremirror, was_detached;
      	struct strbuf b_head = STRBUF_INIT, b_remote_head = STRBUF_INIT,
    @@ builtin/fetch.c: static int do_fetch(struct transport *transport,
      		if (transport->remote->fetch.nr) {
      			refspec_ref_prefixes(&transport->remote->fetch,
      					     &transport_ls_refs_options.ref_prefixes);
    --			/*
    --			 * See remote.c's handling of remote.<name>.followRemoteHEAD
    --			 * for the analogous, still-unresolved case.
    --			 */
    --			if (transport->remote->follow_remote_head)
    --				follow_remote_head = transport->remote->follow_remote_head;
    --			else if (config->follow_remote_head_seen)
    --				follow_remote_head = get_follow_remote_head(config->follow_remote_head_raw);
    --			else
    -+			if (transport->remote->follow_remote_head_seen) {
    -+				char *key = xstrfmt("remote.%s.followRemoteHEAD", transport->remote->name);
    -+				follow_remote_head = get_follow_remote_head(
    -+					transport->remote->follow_remote_head_raw,
    -+					key, &no_warn_branch);
    -+				free(key);
    -+			} else if (config->follow_remote_head_seen) {
    -+				follow_remote_head = get_follow_remote_head(
    -+					config->follow_remote_head_raw,
    -+					"fetch.followRemoteHEAD", NULL);
    -+			} else {
    - 				follow_remote_head = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
    -+			}
    +-			follow_remote_head = get_follow_remote_head(transport, config);
    ++			follow_remote_head = get_follow_remote_head(transport, config,
    ++					&no_warn_branch);
      		}
      		if (branch && branch_has_merge_config(branch) &&
      		    !strcmp(branch->remote_name, transport->remote->name)) {
    @@ builtin/remote.c: static int set_head(int argc, const char **argv, const char *p
      		report_set_head_auto(argv[0], head_name, &b_local_head, was_detached);
     -	if (remote->follow_remote_head == FOLLOW_REMOTE_ALWAYS) {
     +	if (remote->follow_remote_head_raw &&
    -+	    !strcmp(remote->follow_remote_head_raw, "always")) {
    ++			!strcmp(remote->follow_remote_head_raw, "always")) {
      		struct strbuf config_name = STRBUF_INIT;
      		strbuf_addf(&config_name,
      			"remote.%s.followremotehead", remote->name);
    @@ t/t5510-fetch.sh: test_expect_success "fetch test followRemoteHEAD warn-if-not-b
     +'
     +
     +test_expect_success "fetch test followRemoteHEAD unrecognized value names the remote" '
    -+   	test_config -C two remote.origin.followRemoteHEAD bogus &&
    -+   	git -C two fetch 2>err &&
    -+   	test_grep "unrecognized remote.origin.followRemoteHEAD value ${SQ}bogus${SQ} ignored" err
    ++	test_config -C two remote.origin.followRemoteHEAD bogus &&
    ++	git -C two fetch 2>err &&
    ++	test_grep "unrecognized remote.origin.followRemoteHEAD value ${SQ}bogus${SQ} ignored" err
     +'
     +
      test_expect_success "fetch test default followRemoteHEAD always" '
-:  ------------ > 3:  c198eec43452 doc: remote: fix style for warn-if-not-<branch> value

base-commit: 7e34d8174dcda3435d1404c9a30bef46afe6c13e
-- 
2.98.0.rc0.260.g8fecd35053

