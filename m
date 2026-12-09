Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827841;
	b=gS3K5ulfC43jwlXkbvvRtITnE656KbTFKcN68dDsBlgqihruojwqPq7DTKKmdP9woi2e
	 r2Dzbgcyp4FCQjIq/g6NGIp/HewyoJq13O+dZ205fgvE/CC/DldBgoFKx7UplPgpj09Ll
	 PJixWL6/2tDVO36yzYYLx6OVU6TYm7i3TmABE9SFtBcvrs/NFaPA9KdtVzS3LBhDWh1RB
	 NlWk/HPHcJxtvd1DnnUQP5OPk0fg72eHkLsGuH8WUOtXbMcRR8TuwWqQPn8ko2KOMGbo/
	 xyV1LDFqLthu9l05iqR83u9TzBopV1/T4PU/k524PFR/m/pfxXLGdKgow7ypZcjn+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=d4o0x2LrfEjFvAdie870emsJg/29Mv9ZJ6KDN0hi/1g=;
	b=5nz1aEpCmwippQZd3D4uGT1Ub1e1w6otqTA8NAdJWCnBGH1jpGpMFSzT1ddCvZt1ifse
	 H5YW4g27fegC2bKjPjIljNEbY0rrjGRUw2/BNAp6bhxtO6b1T0ATrv174+iX7gy8TwsvR
	 1YZcxWtz58h6R71H4UxKnSfjJiOPLrSUN7ThqXxzxbd85TYHkrjoaXrOjWiWLnU1H880i
	 ENfTCeHkXmwryvZxtTc5trZtp0beqJRr5FFQ5wCUbslx37Iu2Eb10qVf7E60p0Iw2gKHe
	 HIIJwyP+6FuJHyZMRfKgMDD9umWQukroTbqHQmz3uVk5yVEbZEpydws0WS7Thj48bdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SR11Ee1r;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EEA606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SR11Ee1r
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ae5389c00so602140eaf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 06:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827840; x=1797432640; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d4o0x2LrfEjFvAdie870emsJg/29Mv9ZJ6KDN0hi/1g=;
        b=SR11Ee1rhAbj6aZREF6ubYnzyt5/vKaUnJwqVUcUygwLf6EU423eRq4AIWwAobvcI1
         yWPmjoc2TUOlFNxhI1k+URjXfdaHscGko0Vm48jOJdFNhF50IlzFBzJAaCvY9HsKItGu
         caULoiXCkpnI+qJf/PklZtguDstoHt6paFeutQo/mJs19sZK+6WkSdzhJ6biYZAnjTP5
         YoEn3HJiorU847lyJUICVlqlBzpeH5f5aePF5Dns67CIQRuOxG78pe8UxORh8BgRjckh
         s+4HDvOVoo7syOW/0uaidqTUQqx307MG8fDuMrvU/BqkadcPwAn4nrbkDweoqQmpeC3G
         6yyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827840; x=1797432640;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4o0x2LrfEjFvAdie870emsJg/29Mv9ZJ6KDN0hi/1g=;
        b=Fb1Jm7rpQRKXnf2We9xEbKXEgl/F+SorfcIaYzBclvQT/xtIh8gOmqWzr/yj9jmRGW
         uMI1EWf67wtrAIrjD03oBEZPTFCuIhp4vy1FlrrQdw0mKu1euup+WmeJPK5k5uQ41Rdh
         LpgYYpKni5IritGnISqGDQQKjcPEhrv0TL6H6TxCfeOXIvEoZtNX92iZUT1jDkMWMsVk
         8kjhDRvZ2TY2c21dzs/Knh+OhT1IQ5Mo8Avfy1PpIrmLW74mSX8HIlDcMBzYLMzEZvET
         OG4n5sB/exz/b9eRuzHDbIKHSNLGGbUCLHS7byvIIo55DJ33IuW/yim3gfSejXM9swP1
         8l3w==
X-Gm-Message-State: APuU4Z+sedJoswEbLbXIiY8YSjB4nwyHbKKFW0CMPYWYIu123QkdQBiM
	OXmGAlkNFFPRnmGkcJ01TeuJfqCDu7qpQg97vHvCXhdr8UCJl1bFsUxZBQWp5Q==
X-Gm-Gg: AZFdTZeL7zZlVX27xPXCvbeUzj1iz+8RsM3mXCHiuQYUL2YerJusd9eqylHJpUSonZG
	BsqSLmYfjNLa/1QjCkYKci4ehd7kp9wldy5wOh4h9AqluIat1R1uWVoDwcyD7pXvuM/tK8+ok6r
	P+LBbdSItWFy2LxpkrXAicqocKPSa8mRl2/edJxm4ZY5/O84534JPtSCncse0xIEwujCVRJ+D6V
	/q+dJ5clfsifaaJY+0/cYBuna5Mcn3T1omv5Ai+PvIiMJozSqgfVt7G2joeHOlMsLi1qlha3Fhf
	+I53bWqi7apc0A2IunTLjXkdGlxGCGHZNFNgj+WRHqEPRAMK1ovuikF0pjc3Efy7kUJvxa/IozB
	qgyTVXPmDD9jzriTeJWahWOaJAHhbi5w/P4Wu56YfqQrsogGXXUazzAOPD4XszoPrsOuT2Fwwef
	1/G7DaV8PTkVLjBLzpAg62r+sMZaCiD6whudsObB4u+Mc46CvPjeKnULszqwFU20lZ57TbledWm
	58BMum++xPrBU66pfBYqwZ02pKMyk9L8kr9D+NEs/kfwRjgHqjrhNhVMNUONsr5+RXSAStJIlWI
	IgJWUCmep8AzhA9L7J5dDI3mYNTdVPdG
X-Received: by 2002:a05:6820:a706:10b0:71a:e389:9270 with SMTP id 006d021491bc7-71c29bacd74mr1492212eaf.79.1796827840131;
        Wed, 09 Dec 2026 06:50:40 -0800 (PST)
Received: from [127.0.0.1] ([20.40.212.244])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2acbba16sm2583995eaf.10.2026.12.09.06.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:38 -0800 (PST)
Message-Id: <pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
In-Reply-To: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 14:50:34 +0000
Subject: [PATCH v5 0/4] submodule: support worktree-specific configuration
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
Cc: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

When using multiple worktrees, submodule settings stored in the repository
config are shared between all worktrees, even when they need to differ.

For example, different branches may use different URLs for the same
submodule. More importantly, sharing submodule.<name>.gitdir causes
submodule worktrees to share the same HEAD and index, even when the
corresponding superproject worktrees record different commits for the
submodule.

This series makes submodule settings worktree-specific when
extensions.worktreeConfig is enabled. It also keeps submodule.<name>.gitdir
relative for linked worktrees, so it continues to work when the worktree is
moved along with the main worktree.

Included commits:

 * [1/4] Keep submodule.<name>.gitdir relative for linked worktrees.
 * [2/4] Resolve symlinks in submodule.<name>.gitdir.
 * [3/4] Store submodule settings in the worktree config when
   extensions.worktreeConfig is enabled.
 * [4/4] Make git submodule init copy an existing gitdir setting to the
   current worktree config only when it belongs to that worktree.


Changes in v5
=============

 * sync with Git 2.98-rc1
 * [1/4] Update the title line, as this change has implications beyond just
   'git submodule init'.
 * [2/4] Update the title line, as this change has implications beyond just
   'git submodule init'. Explain explain relevant commands in the body.
 * [2/4] Wrap a long line
 * [3/4] Explain submodule.<name>.url can be set by 'git submodule add'
 * [3/4] Use unsigned int i
 * [4/4] Remove a full stop at the end of the single-sentence warning
   message
 * [4/4] Use wt->repo instead of the_repository


Changes in v4
=============

 * [4/4] Resolve symlinks in submodule.<name>.gitdir value
 * [4/4] Fix the warning message


Changes in v3
=============

 * [1/4] Copy the path early, as relative_path may continue to use the
   provided buffer
 * [2/4] Add new commit to resolve symlinks in submodule.<name>.gitdir value
 * [3/4] Handle duplicate submodule.<name>.gitdir on 'git worktree add'
 * [3/4] Add more explanations
 * [4/4] Resolve symlinks in submodule_git_dir_matches_current_worktree()


Changes in v2
=============

 * Update the cover letter to better explain the problems this series
   addresses.
 * [1/3] Copy the string returned by worktree_git_path() early.
 * [2/3] Expand the explanation in the commit message for why the gitdir
   config is excluded from worktree add.
 * [3/3] Explain the case where the repository config contains a gitdir
   setting for another worktree, and warn when the setting is not copied.

Included commits:

 * [1/3] Keep submodule.<name>.gitdir relative for linked worktrees.
 * [2/3] Store submodule settings in the worktree config when
   extensions.worktreeConfig is enabled.
 * [3/3] Make git submodule init copy an existing gitdir setting to the
   current worktree config only when it belongs to that worktree.

Yoichi NAKAYAMA (4):
  submodule: make submodule.<name>.gitdir relative for worktrees
  submodule: resolve symlinks in submodule.<name>.gitdir
  submodule: store settings in worktree config when enabled
  submodule init: copy submodule.<name>.gitdir to config.worktree

 Documentation/config/extensions.adoc       |   9 +
 Documentation/config/submodule.adoc        |  21 +-
 Documentation/gitsubmodules.adoc           |  26 ++-
 builtin/submodule--helper.c                | 212 ++++++++++++++++-----
 builtin/worktree.c                         |  23 +++
 t/t2405-worktree-submodule.sh              | 157 +++++++++++++++
 t/t7425-submodule-gitdir-path-extension.sh | 180 ++++++++++++++++-
 7 files changed, 569 insertions(+), 59 deletions(-)


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2306%2Fyoichi%2Fsubmodule-with-worktree-v5
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2306/yoichi/submodule-with-worktree-v5
Pull-Request: https://github.com/gitgitgadget/git/pull/2306

Range-diff vs v4:

 1:  6ed1297d8f ! 1:  7521955f4b submodule init: make submodule.<name>.gitdir relative for worktrees
     @@ Metadata
      Author: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
      
       ## Commit message ##
     -    submodule init: make submodule.<name>.gitdir relative for worktrees
     +    submodule: make submodule.<name>.gitdir relative for worktrees
      
          Currently, repo_git_path_append() can produce an absolute path when
          running in a linked worktree or when GIT_DIR is set to an absolute
     @@ Commit message
      
       ## builtin/submodule--helper.c ##
      @@
     - #include "wildmatch.h"
       #include "strbuf.h"
       #include "url.h"
     + #include "thread-utils.h"
      +#include "worktree.h"
       
       #define OPT_QUIET (1 << 0)
 2:  594eefeceb ! 2:  0f3b742865 submodule init: resolve symlinks in submodule.<name>.gitdir
     @@ Metadata
      Author: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
      
       ## Commit message ##
     -    submodule init: resolve symlinks in submodule.<name>.gitdir
     +    submodule: resolve symlinks in submodule.<name>.gitdir
      
          When GIT_DIR is specified with a path containing symbolic links,
     -    'git submodule init' generates a non-canonical path for
     -    `submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
     -    resolve the symlinks.
     +    'git submodule init' and 'git submodule add' generate a non-canonical
     +    path for `submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
     +    resolve the symlinks in the path.
      
          Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
      
     @@ builtin/submodule--helper.c: static int validate_and_set_submodule_gitdir(struct
      -			      relative_path(raw_modules_dir, wt->path, &tmp) :
      -			      raw_modules_dir);
      -	strbuf_release(&tmp);
     -+	strbuf_realpath_forgiving(&raw_modules_dir, worktree_git_path(wt, "modules"), 1);
     ++	strbuf_realpath_forgiving(&raw_modules_dir,
     ++				  worktree_git_path(wt, "modules"), 1);
      +	strbuf_addch(&raw_modules_dir, '/');
      +	modules_dir = relative_path(raw_modules_dir.buf, wt->path, &tmp);
       
 3:  f5d3f71748 ! 3:  54c34e396b submodule: store settings in worktree config when enabled
     @@ Documentation/config/extensions.adoc: these config values on a per-worktree basi
       `core.repositoryFormatVersion` setting.
      
       ## Documentation/config/submodule.adoc ##
     -@@ Documentation/config/submodule.adoc: submodule.<name>.url::
     +@@
     + submodule.<name>.url::
     + 	The URL for a submodule. This variable is copied from the .gitmodules
     +-	file to the git config via 'git submodule init'. The user can change
     +-	the configured URL before obtaining the submodule via 'git submodule
     ++	file to the git config via 'git submodule init'. 'git submodule add'
     ++	also sets this variable in the git config. The user can change the
     ++	configured URL before obtaining the submodule via 'git submodule
     + 	update'. If neither submodule.<name>.active nor submodule.active are
       	set, the presence of this variable is used as a fallback to indicate
       	whether the submodule is of interest to git commands.
       	See linkgit:git-submodule[1] and linkgit:gitmodules[5] for details.
     -+	When `extensions.worktreeConfig` is enabled, 'git submodule init' and
     -+	'git submodule sync' store this setting in each worktree's config.
     -+	See linkgit:git-config[1] for details.
     ++	When `extensions.worktreeConfig` is enabled, 'git submodule add',
     ++	'git submodule init' and 'git submodule sync' store this setting in
     ++	the current worktree's config (`config.worktree`). See
     ++	linkgit:git-config[1] for details.
       
       submodule.<name>.update::
       	The method by which a submodule is updated by 'git submodule update',
     @@ Documentation/config/submodule.adoc: submodule.<name>.update::
       	and `pull.rebase` are more specific. It is populated by
       	`git submodule init` from the linkgit:gitmodules[5] file.
       	See description of 'update' command in linkgit:git-submodule[1].
     -+	When `extensions.worktreeConfig` is enabled, 'git submodule init' stores
     -+	this setting in each worktree's config. See linkgit:git-config[1] for
     -+	details.
     ++	When `extensions.worktreeConfig` is enabled, 'git submodule init'
     ++	stores this setting in the current worktree's config
     ++	(`config.worktree`). See linkgit:git-config[1] for details.
       
       submodule.<name>.branch::
       	The remote branch name for a submodule, used by `git submodule
     @@ Documentation/config/submodule.adoc: submodule.<name>.active::
       	submodule.active config option. See linkgit:gitsubmodules[7] for
       	details.
      +	When `extensions.worktreeConfig` is enabled, 'git submodule init' stores
     -+	this setting in each worktree's config. See linkgit:git-config[1] for
     -+	details.
     ++	this setting in the current worktree's config (`config.worktree`). See
     ++	linkgit:git-config[1] for details.
       
       submodule.<name>.gitdir::
       	This sets the gitdir path for submodule <name>. This configuration is
     @@ Documentation/config/submodule.adoc: submodule.<name>.active::
       	truth for submodule gitdir paths and Git will error if it is missing.
      -	See linkgit:git-config[1] for details.
      +	When `extensions.worktreeConfig` is enabled, 'git submodule init' stores
     -+	this setting in each worktree's config. See linkgit:git-config[1] for
     -+	details.
     ++	this setting in the current worktree's config (`config.worktree`). See
     ++	linkgit:git-config[1] for details.
       
       submodule.active::
       	A repeated field which contains a pathspec used to match against a
     @@ builtin/worktree.c: static void copy_filtered_worktree_config(const char *worktr
       		int bare;
      +		struct string_list keys = STRING_LIST_INIT_DUP;
      +		struct string_list_item *item;
     -+		int i;
     ++		unsigned int i;
       
       		if (safe_create_leading_directories(the_repository, to_file) ||
       			copy_file(the_repository, to_file, from_file, 0666)) {
 4:  cfee53fc44 ! 4:  15d73372a8 submodule init: copy submodule.<name>.gitdir to config.worktree
     @@ Documentation/config/submodule.adoc: submodule.<name>.gitdir::
       	has no effect. When enabled, this config becomes the single source of
       	truth for submodule gitdir paths and Git will error if it is missing.
       	When `extensions.worktreeConfig` is enabled, 'git submodule init' stores
     --	this setting in each worktree's config. See linkgit:git-config[1] for
     --	details.
     -+	this setting in each worktree's config. If this setting already exists
     -+	in the repository config, copy the value only if it belongs to the
     -+	current worktree. See linkgit:git-config[1] for details.
     +-	this setting in the current worktree's config (`config.worktree`). See
     +-	linkgit:git-config[1] for details.
     ++	this setting in the current worktree's config (`config.worktree`). If
     ++	this setting already exists in the repository config, copy the value
     ++	only if it belongs to the current worktree. See linkgit:git-config[1]
     ++	for details.
       
       submodule.active::
       	A repeated field which contains a pathspec used to match against a
     @@ builtin/submodule--helper.c: struct init_cb {
      +
      +static const char submodule_mismatch_warning[] = N_(
      +"config '%s' exists but was not copied to the worktree config because "
     -+"it does not point to a gitdir for the current worktree."
     ++"it does not point to a gitdir for the current worktree"
      +);
      +
       static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
     @@ builtin/submodule--helper.c: static int validate_and_set_submodule_gitdir(struct
      -	if (!repo_config_get_string_tmp(the_repository, key, &value)) {
      -		free(key);
      -		return 0;
     -+	if (the_repository->repository_format_worktree_config) {
     ++	if (wt->repo->repository_format_worktree_config) {
      +		struct config_set cs = { 0 };
      +		const char *filename = worktree_git_path(wt, "config.worktree");
      +		char *tmp;
     @@ builtin/submodule--helper.c: static int validate_and_set_submodule_gitdir(struct
      +		 * it to the worktree config if it belongs to the current
      +		 * worktree.
      +		 */
     -+		if (!repo_config_get_string(the_repository, key, &tmp)) {
     ++		if (!repo_config_get_string(wt->repo, key, &tmp)) {
      +			bool matches =
      +			  submodule_git_dir_matches_current_worktree(tmp);
      +
     @@ builtin/submodule--helper.c: static int validate_and_set_submodule_gitdir(struct
      +		const char *value_;
      +
      +		/* Nothing to do if the config already exists. */
     -+		if (!repo_config_get_string_tmp(the_repository, key, &value_)) {
     ++		if (!repo_config_get_string_tmp(wt->repo, key, &value_)) {
      +			free(key);
      +			return 0;
      +		}
       	}
       
      -	if (repo_config_set_worktree_gently(the_repository, key, gitdir_path->buf)) {
     -+	if (repo_config_set_worktree_gently(the_repository, key,
     ++	if (repo_config_set_worktree_gently(wt->repo, key,
      +					    value ? value : gitdir_path->buf)) {
       		free(key);
      +		free(value);

-- 
gitgitgadget
