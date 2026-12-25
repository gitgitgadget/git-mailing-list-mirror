Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235329;
	b=hd398eOhP/cumJmTd6yITl78DznjhVQWGG0JhBM1NLXi2LzsBZ/X1LRskoqkWRav+//U
	 UnETJDpu20Ck/V0htBheJxH9H85ZnGdE8sxjrMCzprjQihiSMrAZJMk/9NxjBxaViAjzE
	 JL2HZ1SvMbnaY31O5zRH69JDPuPCN7kwGQCSl+mGmWrjqL8buCHr+SrrN9x4BzjVfmg43
	 Q7uEFRRFCqjK5cEIwhWMsP4fqNnwXKkShckSnYMhh59ri0nzSPG1CI0Z000+d1j7BtgKx
	 i+3bNuGKPi4EKaC3ke7rneBBtbA34a2wKRm2rrLua0+KX/SDWrWYHG9r0C7t1uiENzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=9Io1fXlnGP4LQj+lB2KTkdoE2HvqXil/I9fVEqvx9xY=;
	b=DZIY1bwMcY8NJWpXX/aHDT4Dd3Yn+YjnkjvpyPjbk3/ojINrVUf5Wb6mvQYY1BWLdo9o
	 egLsmfvZX9d2/ooVckLp+01aurV1jDqq5EMjO8TN9lFpv6dFftMi+ukZ21Tjx5u/RW0mr
	 MRWEJ43dIACj7dez8x/KeFG8H0AiTBV/NZ0KNcVkqDxeiD6NfaDpLYOulfnH5iUrXRMIH
	 JWtgp07eyRLgVwL4ZboGFsV+Tuk4Kclp/So332qX3x/zJ+SEfaE91nuTc5GIQoOfnXV52
	 8QZKSRke5gFJSoDDgDesqVMao1fQPq9y9xVE8iIlf3bfOJX9n23fB75WzubXOIE0hQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UaXV9s6U;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8F0606A33C
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8F0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UaXV9s6U
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f47a869962so15733785ad.3
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 13:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235328; x=1798840128; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Io1fXlnGP4LQj+lB2KTkdoE2HvqXil/I9fVEqvx9xY=;
        b=UaXV9s6Ul0FHgdWNVyNJYPkV53lwFMONu/qCA9SC62pHZiMtpNkzhV8kkNFHt5wQtC
         HDxsQkGxREJ9kz0btD7l3eunIa6mPtGKQ4JwGWqrHtDjzRdzPyHrEkhvxr68EGy6+DEf
         YFdEDBYFDNq6qSMquf4XFR1KX/8BvxjZC7JFkagIDabs2zelvkMlZamNU39nsHeHqVoz
         yB8BVCeXfQHvGwNDwB0K/6UO/7q0kXHwugWfBBl43FkdRVRr2WOHUK10/apzhjWssDYN
         1NS4PNlWAFR55OnDEKeEDlkMpd4NYMS6lhxRf5qVGlVtKFRb65MxVyoG233M2R9uzQ/n
         tpXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235328; x=1798840128;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Io1fXlnGP4LQj+lB2KTkdoE2HvqXil/I9fVEqvx9xY=;
        b=LUXksGpPHD/Nv2HLf7o3byc6t+lqmH+bRoTwgPWMssdxfGY/BCy4N26ZdTkT4Qcb9Y
         LJ8+kQBcJpJVS73NKItGrsZTVQCoM6NInvd34IMXi6tx36gG8b/TbYzotpOs0lwgBCJJ
         11X+LGx9hev4VAd1o52R6Hv+XDWdVNhj4x595RWjCR9rRSr5bZPoq0u7E/JcvXLEV3Go
         L1xvUzug27wueiICEqKJHcoaHNjAWj5tiNuf3G7TyWa8o2R4R6eRwurfZGpQgsZaV0y9
         dWnzaHwmYbsSHk4ONdWiIPQunMlx+3hwTvlQ4Lczn93RBfhOoIuWa3XcQT8ZUi8er2Sj
         ET6w==
X-Gm-Message-State: AB4q+uHemuQDIS+JCYjj4sdCKlzOkru3nSfEsd06SYAersPg1/oTv0Ng
	RRqJzr2iMczhvzznxSkwcRB1VPTKVeI5JNzWs4aEyY3jpGAzzF5zZo6MKFVAsw==
X-Gm-Gg: AZFdTZftB6846/J44ejdtxfBEybvqeo/VWM8q5gEyj5cnG7xDBNCUrdtSk4dUHBXO71
	9R28JpykJPOp1e8+xiGcAuSpftUVGZ4LVcovQtNn8nYUb/Af+/h9MtsBq5BAY82J8lAEVGQ4ZLc
	5MJPPFA/OK243geV5ATR6+aKiMxqkqtEIZEFVLolZX668gQj4Ny4CvxCU3SCFATVsklKIwM9KCx
	/yUzO0WjLvPza6jAn1xJFxKkcXwGBeCNTbrulMyQQckwUf09b8t1Wxg8ZKxjdsidI4jCwEdVAIe
	8VU/SzL5h7PFxIctWyjr2fJ6vu6BJkQt2XLucw/MK9cfet9YgH5LoXCK3xZkfeuIQd7LeZ7Svm6
	l0MiTr9F4GK2FexwycLzqArrIIhsGJiyRuSyRYrRbtjihZhnR4zosY3qM1PuwdYHDMp+T6ZTD9A
	2COP1B8LKuDYSq9xmc8seQHVSkyxFklT45YxfWhcRY7X2z5Iy5Oo4sFjOBXjw7ztpmCOOoZtj2l
	MORR1WPKMnjcpSAyp1PMg2VxBFo65yXFs13XoKN6Zd8m776fvSjGticJkW5Dm4bO1b09uQG7gBx
	eJXt/L+1Qnkid2FGoRvjga3HS1nXDVnVQNzAA+sjP8VhkUMXLbDEn/qsf48Hp6MNIUGCC7foRDl
	s77TxWOkAHPbE1B9Bf4i+AVe1J4ie/A==
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bbbb4515f5mr10674707a91.19.1798235327916;
        Fri, 25 Dec 2026 13:48:47 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-168.us-west-2.compute.amazonaws.com. [3.42.157.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm30206311a91.8.2026.12.25.13.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:48:47 -0800 (PST)
Message-Id: <pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 21:48:42 +0000
Subject: [PATCH v7 0/4] status: report when submodule URLs are out of sync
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
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

When a submodule's URL in .gitmodules differs from the URL configured in the
superproject's .git/config, git status warns that git submodule sync can
update the configured URL. The URL in .git/config is authoritative;
.gitmodules only suggests a URL to use.

Relative URLs are resolved as git submodule sync resolves them. For
populated submodules, the check follows the remote that git submodule sync
would update. Local remote customizations are respected, so the advice is
suppressed when that remote has multiple URLs or differs from both the
configured and declared URLs.

Changes since v1:

 * Split the series into focused patches and correct the commit messages to
   describe the configured URL rather than a cached one.
 * Return early from URL resolution for non-relative URLs, document the
   helper contracts, and fall back to the repository worktree when no remote
   is configured.
 * Restrict the warning to git status, emit it in long, short, and porcelain
   formats, and respect pathspecs and --ignore-submodules.
 * Align remote selection with git submodule sync, preserve customized and
   multi-URL remotes, avoid resolving relative URLs twice, and handle
   valueless configured URLs.
 * Add documentation for the warning, the authoritative URL in .git/config,
   and when the advice is suppressed.
 * Expand the tests to cover output formats, commit status, pathspecs,
   ignore modes, relative URLs, and customized or multi-URL remotes, using
   write_script.

Closes gitgitgadget/git#565

Alessio Attilio (4):
  submodule: share repository-aware URL resolution
  status: warn about submodule URL mismatches
  status: preserve customized submodule remotes
  status: test submodule URL warnings

 Documentation/git-status.adoc |  14 ++++
 builtin/commit.c              |   1 +
 builtin/submodule--helper.c   |  60 ++-------------
 submodule.c                   |  45 +++++++++++
 submodule.h                   |  12 +++
 t/t7508-status.sh             | 119 +++++++++++++++++++++++++++++
 wt-status.c                   | 136 ++++++++++++++++++++++++++++++++++
 wt-status.h                   |   1 +
 8 files changed, 335 insertions(+), 53 deletions(-)


base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2509%2Faattilio%2Ftopic%2Fstatus-submodule-url-sync-v7
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2509/aattilio/topic/status-submodule-url-sync-v7
Pull-Request: https://github.com/git/git/pull/2509

Range-diff vs v6:

 1:  35d9d09ebe = 1:  8e386a3106 submodule: share repository-aware URL resolution
 2:  123289e0f9 ! 2:  735d5ebddb status: warn about submodule URL mismatches
     @@ Metadata
       ## Commit message ##
          status: warn about submodule URL mismatches
      
     -    When a user changes a URL in .gitmodules, the cached URL in
     -    .git/config can remain stale. Compare the URL declared in
     -    .gitmodules with the cached superproject URL, then compare both
     -    against the submodule's selected remote URL. Warn only when the
     -    submodule remote matches neither URL, since that indicates syncing
     -    will not overwrite a local customization.
     +    When a user changes a URL in .gitmodules, the URL configured in the
     +    superproject's .git/config can remain stale while git status looks
     +    clean.  Compare active submodule declarations against the configured
     +    URLs when printing status, resolving relative URLs the same way as
     +    git submodule sync.
      
          Emit the warning on standard error for long, short, and porcelain
     -    status formats. Respect pathspecs and suppress the warning when
     -    submodules are ignored.
     +    status formats, but only when invoked from git status.  Respect
     +    pathspecs and suppress the warning when --ignore-submodules or
     +    --ignore-submodules=all is given.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
      
     @@ wt-status.c
       
       #include "git-compat-util.h"
       #include "advice.h"
     -+#include "abspath.h"
      +#include "config.h"
       #include "wt-status.h"
       #include "object.h"
     @@ wt-status.c
       #include "remote.h"
       #include "refs.h"
       #include "submodule.h"
     -+#include "url.h"
      +#include "submodule-config.h"
       #include "column.h"
       #include "read-cache.h"
 3:  69aed73e23 ! 3:  c6188e932f status: preserve customized submodule remotes
     @@ Metadata
       ## Commit message ##
          status: preserve customized submodule remotes
      
     -    Users may point a populated submodule remote at a fork. Since git
     -    submodule sync would overwrite custom or multi-URL remotes, suppress
     -    the advice unless the configured remote matches the old or declared URL.
     +    Users may point a populated submodule remote at a fork.  Since
     +    git submodule sync would overwrite custom or multi-URL remotes,
     +    suppress the advice when the remote it would update matches neither
     +    the old nor the declared URL, or when it has multiple URLs.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
      
       ## wt-status.c ##
     +@@
     + 
     + #include "git-compat-util.h"
     + #include "advice.h"
     ++#include "abspath.h"
     + #include "config.h"
     + #include "wt-status.h"
     + #include "object.h"
     +@@
     + #include "remote.h"
     + #include "refs.h"
     + #include "submodule.h"
     ++#include "url.h"
     + #include "submodule-config.h"
     + #include "column.h"
     + #include "read-cache.h"
      @@ wt-status.c: static void wt_porcelain_v2_print(struct wt_status *s)
       	}
       }
     @@ wt-status.c: static void wt_porcelain_v2_print(struct wt_status *s)
      +	free(declared_super_url);
      +
      +	key = xstrfmt("remote.%s.url", remote);
     -+	if (!repo_config_get_string_multi(&subrepo, key, &remote_urls) &&
     ++	if (!repo_config_get_value_multi(&subrepo, key, &remote_urls) &&
      +	    remote_urls->nr == 1 &&
      +	    (remote_url = remote_urls->items[0].string)) {
      +		up_path = get_submodule_up_path(path);
 4:  bceb173f58 ! 4:  4a34542713 status: test submodule URL warnings
     @@ Documentation/git-status.adoc: are what you _would_ commit by running `git commi
       third are what you _could_ commit by running `git add` before running
       `git commit`.
       
     -+When a submodule's URL in `.gitmodules` differs from the URL cached in
     ++When a submodule's URL in `.gitmodules` differs from the URL configured in
      +`.git/config`, `git status` warns that `git submodule sync` can update the
     -+cached URL. For a populated submodule, the warning is suppressed when its
     -+default remote URL differs from both URLs, since syncing would overwrite a
     ++configured URL. The URL in `.git/config` is authoritative; `.gitmodules`
     ++only suggests the URL to use. For a populated submodule, the warning is
     ++suppressed when the remote that `git submodule sync` would update has
     ++multiple URLs or differs from both URLs, since syncing would overwrite a
      +customized remote. Relative URLs are resolved as `git submodule sync`
      +resolves them.
      +
     @@ t/t7508-status.sh: test_expect_success 'setup status submodule summary' '
      +		"$PWD/url-test/updated-source" &&
      +	git -C url-test/super status --porcelain >url-test/actual 2>url-test/err &&
      +	test_grep "module.*different URL" url-test/err &&
     -+	cat >url-test/editor <<\EOF &&
     -+#!/bin/sh
     -+echo "status test commit" >"$1"
     -+EOF
     -+	chmod +x url-test/editor &&
     ++	write_script url-test/editor <<-\EOF &&
     ++	echo "status test commit" >"$1"
     ++	EOF
      +	echo staged >url-test/super/staged &&
      +	git -C url-test/super add staged &&
      +	test_set_editor "$PWD/url-test/editor" &&

-- 
gitgitgadget
