Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980328;
	b=O1982E5imFR6FfNWWy4hupS6HGuWt8V33jm1Ddzuha9qmnzS61pfD2UdMi0wYfnNbdwH
	 ISHALd3oilQeZsXuxXGkkARjT2DXSRgMK7S2RMrxhr0AS9n8gAf10U0QNb6liZwsZ92V8
	 3ydYaGSP0fjF9jq7bjtoDWIGtd9Q2m3yy6tsRgXwhCRK3ImwzE+vEKzVX8pRYIAVVo0Fe
	 FMgo4c+ywXVctzF8eHJgOW/nwCdJFCtkqp7lw9nLtClv5LWZNFNPqEkMpIfIzmCxLhXyj
	 MWxudY7Vx7PG+fSRuOfhvuWqZitc+iypCKkgDOE7gJlJo1d/5OxwKlPume2YCXLd5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=ERV8BNeBsXnk9LOmgSlPEYxcA1a6l339T1w4gBG9UW8=;
	b=onIZmy+XmzleJoKfrJ6n3236RXXSrjKd1VPti5685TegswGwuI1Z8HGHE/LcvznMkx0A
	 P2Xh3KHVCwfo+b5yciaHNQccoChO4BJzfysMNatIpD++gEFzvo4RZyUaXPssmO04nfPIH
	 JlJyM/KpvExzW6NlElmvYEPACEPz2HrWDoC5chrPMz+z5eeE46RP1pOLrKdFAS9yhof+I
	 TWoBDY28+jG+AgISti0VvIC5ArwQggRbsMiLJqctRE590FoQyiqHBoeilgiTLDIxybcKP
	 l/i8Hh+eDynQcabNiQREXv2fbRrcwwEDowf/24pW00x6JkWP+380mi7Izv9581shr9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMmEPAIc;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306BB606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMmEPAIc
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55fd7f75ff2so12655601cf.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980327; x=1798585127; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ERV8BNeBsXnk9LOmgSlPEYxcA1a6l339T1w4gBG9UW8=;
        b=xMmEPAIc6A0Jb0MZf3fJOPb6mT4vRBu0lMK/vM8/Lgds3SGpFwpb+nCuGHDQlSvTDG
         e3DNfksM5K6fDLEIM5lOJq93Q8TFl4tKTN5fenhrUzV9/XTHUfcjKaE1Tmr+4tSQfFA0
         uKaqc6kiSrdOqiN9tdfZsniYVxRWGz3MD5GZ/1QbctdxFGIDL/MMgte+3XATGGDKR0mV
         A6mS4ku9oH+TKCHMkQYREEl8pX9wM94E9+QWuR5Qu0eWLZuuzkqiWXT+M9Nr1liGltet
         3j+/uxfNqakQ5c7Xgz6LhpZQkTt0T5q7Ji3HV9G9i7k7J817pm33x5AJpWSS4PGObXcj
         uD9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980327; x=1798585127;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERV8BNeBsXnk9LOmgSlPEYxcA1a6l339T1w4gBG9UW8=;
        b=knML9fJNn0SIYiUbQxryiEYSCysUpnpqh8yIGXZzymD1JldOX9uCeE2D31vtoPPKSc
         DXbg8okxF1YwBj/EAni/hPyVg/EUUHX7zy80o34orofhDg9hozm/jcPLKFgaD8D57QKL
         Q2OXte1AOO7lH3ZbZaqK7CfmhnLwWajmrWbFdcL165HKYGLt24IWWIlRz+Czff/BK/k6
         F1jhtaKTV7QA1u1AfpTHJaWfXlQ41ghU9/m2HC8fM231Q4SVKYMEGObRHtT4qWjwqOkV
         I5q4jxHu+MH/qKjmFMlqiF9LLYJfrQKLyy0KWyAQzOSCHJgwI6RRxzWCS3X4b0uqUpCy
         NN1A==
X-Gm-Message-State: AB4q+uEnWY5uwWHm7gQKFVAMWYtvClvK9G7F32yh1s+bHU4xFo3s7jmJ
	AUyJC50Ooz5XW3TQGFIjifUU/bKsY1Eea0QVXiKrmerW/tbujoTAbXtb7KjjOw==
X-Gm-Gg: AZFdTZc9JeJVqe98vmWgWuwn7lREeZX7JOjoKpJFFb8t0epmR/bi8iSKWOMX9vlxRx1
	axh5l0iIafqLaN5xJBE/rE8ERrapzLYFwJmoPzV/mA2ETruZrz/V2h+JFyfroFKjlIGsbFclSZd
	XXxRYQ6FtFnQmueZAmmUElgRAlsg6nsHpr7YhhDhT5nfu/T8vtR51idNM/sXw9taocevEHQXpWZ
	ur6ynmp9ai8UyxhyN6Qz/2eLVzigMg0U+Y6pfxUgLndm9cHB99ImoA5bT45zwTiLrHBpJNGNnml
	sS8Gsr5DeDDsqDKzGhDIWdpGDjhbISi0EXTqoUBDBPxJbxCru6vfbUi3UZhhuxAMzol/pU7XTHR
	Wi+ji38OTTJAyzGGXzoywCR6+IdPj36CxxKdJYxdL0a4PjjA8HwocqjpKEEWeQFv1l+aTaWISVK
	9wRJkre1WYOV8jL4eG4ZdNNA4WUCfPiWLOXA39CxhYyFL5dykZO3U1cpTP65aHU/TS5OeyGcU2S
	iPxaHndXvBvSxtcYZ/zvwVbqxIgZejdvUEPedCWOQTifi9MTPC+YUKyjTIs/3/wUKAXwZ5pL+Ts
	s2wZ2foPtO6ehUrORnRyTLbyTS30SzmBDyYZK+pw3lAxp/sVgOZfkQ==
X-Received: by 2002:ac8:598a:0:b0:560:1f79:fcc1 with SMTP id d75a77b69052e-5608f485714mr65148721cf.60.1797980327040;
        Tue, 22 Dec 2026 14:58:47 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm103084621cf.19.2026.12.22.14.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:43 -0800 (PST)
Message-Id: <0f16e8e8ad5e2ad51c584054b693659b39a1ab0e.1797980313.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:33 +0000
Subject: [PATCH v2 7/7] push: suggest a force push after a clean rebase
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
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

After rebasing pushed work onto a newer upstream without changing it,
"git status" says the branch was rebased cleanly, but a rejected
"git push" still suggests pulling from the push branch, which would
only bring back old copies of the same commits.

When the commits outside the upstream carry the same changes on both
sides, say what "git status" says and suggest only the force push:

  hint: Updates were rejected because 'origin/topic' has diverged
  hint: from your current branch, which was rebased cleanly on 'upstream/main'.
  hint: Use 'git push --force-with-lease origin topic' to replace it.
  hint: See the 'Note about fast-forwards' in 'git push --help' for details.

The comparison uses the remote-tracking branch, so it is only made
when that branch is at the tip the remote rejected. If someone else
updated the push branch since the last fetch, the hint to pull stays.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/push.c           | 22 +++++++++++++--
 remote.c                 | 17 ++++++++++++
 remote.h                 |  6 ++++
 t/t6040-tracking-info.sh | 60 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 102 insertions(+), 3 deletions(-)

diff --git a/builtin/push.c b/builtin/push.c
index 92c2b5922d..ab647e290e 100644
--- a/builtin/push.c
+++ b/builtin/push.c
@@ -302,6 +302,12 @@ static const char message_advice_pull_from_branch_before_push[] =
 	   "to integrate the remote changes.\n"
 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
 
+static const char message_advice_force_after_clean_rebase[] =
+	N_("Updates were rejected because '%s' has diverged\n"
+	   "from your current branch, which was rebased cleanly on '%s'.\n"
+	   "Use 'git push --force-with-lease %s %s' to replace it.\n"
+	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
+
 static const char message_advice_pull_or_force_before_push[] =
 	N_("Updates were rejected because '%s' has diverged\n"
 	   "from your current branch. Use 'git pull %s %s'\n"
@@ -360,15 +366,25 @@ static void advise_pull_before_push(struct remote *push_remote,
 			get_main_ref_store(the_repository), tracking, 0);
 
 	if (tracking && lease_holds &&
-	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
+	    branch_rebased_cleanly(branch, tracking)) {
+		char *upstream_name = refs_shorten_unambiguous_ref(
+			get_main_ref_store(the_repository), upstream, 0);
+
+		advise(_(message_advice_force_after_clean_rebase),
+		       tracking_name, upstream_name,
+		       remote->name, branch->name);
+		free(upstream_name);
+	} else if (tracking && lease_holds &&
+		   (reject_reasons & REJECT_NON_FF_HEAD_REWRITE)) {
 		advise(_(message_advice_pull_or_force_before_push),
 		       tracking_name, remote->name, branch->name,
 		       remote->name, branch->name);
-	else if (tracking && (!upstream || strcmp(tracking, upstream)))
+	} else if (tracking && (!upstream || strcmp(tracking, upstream))) {
 		advise(_(message_advice_pull_from_branch_before_push),
 		       tracking_name, remote->name, branch->name);
-	else
+	} else {
 		advise(_(message_advice_pull_before_push));
+	}
 
 	free(tracking_name);
 	free(tracking);
diff --git a/remote.c b/remote.c
index 270f4f0d2a..d7b977cab8 100644
--- a/remote.c
+++ b/remote.c
@@ -2486,6 +2486,23 @@ static bool stat_outside_upstream(const char *branch_name, const char *base,
 	return true;
 }
 
+bool branch_rebased_cleanly(struct branch *branch, const char *base)
+{
+	const char *upstream = branch_get_upstream(branch, NULL);
+	int ours, theirs, ours_unmerged, theirs_unmerged;
+	bool same_changes = false;
+
+	if (!upstream || !strcmp(upstream, base))
+		return false;
+	if (stat_branch_pair(branch->refname, base, NULL, &ours, &theirs,
+			     NULL, AHEAD_BEHIND_FULL) <= 0 || !ours || !theirs)
+		return false;
+	return stat_outside_upstream(branch->refname, base, upstream,
+				     ours, theirs, &ours_unmerged,
+				     &theirs_unmerged, &same_changes) &&
+	       same_changes;
+}
+
 static char *resolve_compare_branch(struct branch *branch, const char *name)
 {
 	const char *resolved = NULL;
diff --git a/remote.h b/remote.h
index 2a0bf416d9..b240eb8d1f 100644
--- a/remote.h
+++ b/remote.h
@@ -410,6 +410,12 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 			 enum ahead_behind_flags abf,
 			 int show_divergence_advice);
 
+/*
+ * Return true when the branch has diverged from base only because the
+ * work on base was rebased cleanly on the upstream of the branch.
+ */
+bool branch_rebased_cleanly(struct branch *branch, const char *base);
+
 struct ref *get_local_heads(void);
 
 /*
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index 82e7f0dd5d..1f4cfb01ef 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -804,6 +804,32 @@ test_expect_success 'status.compareBranches after a clean rebase of the push bra
 	and have 3 and 1 different commits each (rebased cleanly on ${SQ}origin/main${SQ}).
 	  (use "git push --force-with-lease" to publish your local commits)
 
+	nothing to commit, working tree clean
+	EOF
+	test_cmp expect actual &&
+	(
+		cd test &&
+		test_must_fail git push 2>../push.err &&
+		git push --force-with-lease origin feature19 &&
+		git status >../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature19 -> feature19 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because ${SQ}origin/feature19${SQ} has diverged
+	hint: from your current branch, which was rebased cleanly on ${SQ}origin/main${SQ}.
+	hint: Use ${SQ}git push --force-with-lease origin feature19${SQ} to replace it.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect push.err &&
+	cat >expect <<-EOF &&
+	On branch feature19
+	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
+
+	Your branch is up to date with ${SQ}origin/feature19${SQ}.
+
 	nothing to commit, working tree clean
 	EOF
 	test_cmp expect actual
@@ -934,4 +960,38 @@ test_expect_success 'push after rewriting pushed commits without the remote-trac
 	test_cmp expect actual
 '
 
+test_expect_success 'push after a clean rebase with a stale remote-tracking branch' '
+	test_config -C test push.default current &&
+	(
+		cd test &&
+		git checkout -b feature24 origin/main &&
+		advance work24 &&
+		git push
+	) &&
+	git checkout main &&
+	advance main24 &&
+	git checkout - &&
+	git checkout feature24 &&
+	advance other24 &&
+	git branch other24 &&
+	git checkout - &&
+	(
+		cd test &&
+		git fetch origin main other24 &&
+		git rebase origin/main &&
+		test_must_fail git push 2>../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature24 -> feature24 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because ${SQ}origin/feature24${SQ} has diverged
+	hint: from your current branch. Use ${SQ}git pull origin feature24${SQ}
+	hint: to integrate the remote changes.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect actual
+'
+
 test_done
-- 
gitgitgadget
