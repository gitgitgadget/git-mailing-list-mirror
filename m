Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479211;
	b=pPyIkcpHhnOAa8Mvne6UZHZiPRULnPu9I23O/pbFFHe8i+NuTLKBLHmcpCFfNPsM2CBc
	 BXjtZnS0qNYe1+u3kfqauPDQVUHUgHTD0O3cmJudp8QmoVP5vf8Y6ZCWT0wjsYOc+4+Q3
	 U8aIcOddNAeiDldnq1voyA0I5qtMDNmUcMTME9L5/9Jnqj0XSLsuxmshza4w+mnatgTP6
	 o7ICTHlfsTkhMBlpvvDiT2syNhTIrJR1DHby3kffz6Bb4ENGJ+K/2z8Y2mXw2J133f02K
	 4/YKKGd73UhQc1bI+05YcT0BOKNlu0PMZBmqDQc7SFW4IzTosxHNut4q75Utrr+EMPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=GDK7Ohs/zFyu4AYRG6qHR7Z9FtAQN4R8LmI0hxr+cNo=;
	b=iX9B525+TgBy02BWwXQcIWD0GtEWcGi0hVqdXmgTt+a40b3hTVjL7d3zZYaWed8ZM9bY
	 MO40DIsmMEUsPxVQwqOzMlIu3xG0GEdET8ZqrJpPWywVCIfhjMIf6rHZOhP20qq/WdsW6
	 3bpm6fBuuNXPaIwHE2XVvXtOVYB0X5Rm0zYennHbFkFE09LP3AmvOEsNq1ItBhA0HsfbN
	 6pu+/Q5ozdFiyL+woFUfP3mFsvXBkLXMsxjUkwS8bXm9hrM5QayChHSfuJtw+UmsVSyGe
	 4vufTFq5X3PaS33KVXWMji5tF4AgnqZalDG1rcqfSuLthsWZiH/Lct/OUOOPE2cLVVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGyKcvmZ;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613DC606A689
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613DC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGyKcvmZ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55f19d45cf4so57208761cf.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479210; x=1799084010; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GDK7Ohs/zFyu4AYRG6qHR7Z9FtAQN4R8LmI0hxr+cNo=;
        b=GGyKcvmZ947anGHWNKFVwqjsebsDJKAnFudYQgJTDKeHjHSMZezJ6ccJ2pSyfUyJHF
         npv3gMKZAGBWX8L5DnltZvptI++Y7GU8bQDv/FIDBRFjbcyiJcr2yLFOX4PWJZVhIAyu
         Y634nkUyrFRss8upWZIFIOXiTvaNG0+zxZLKP4a8DIF7jYvH1MA9bXc8Wkx7M8zEBlHQ
         9fVz2nc+yHM35/Z6XBfp8O7UW9fgAD9/NxHKHJ1dYOf4ccV6nCX6uCfxeguV7ZCKWN2h
         AM7ura2fnhqai7F2S/3DFFj6ADl4PdISqUvOBtocIHbzlOZFPjnpaxZYufJ1oX5M8l/U
         sR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479210; x=1799084010;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GDK7Ohs/zFyu4AYRG6qHR7Z9FtAQN4R8LmI0hxr+cNo=;
        b=QcoedLijF1mlhoip/TV2nvq5FTVvKTTEoQIdIQZs/Cc8BTgwVnCT0LgiQsm/moprjD
         meOceLPYjCh/TbwvgqhqYyMG4HGCef7S6dvNBVOMRm4WeKi4G1eBcxRT/tyyGcItpsHg
         M7TvTp3ayfKJQyfoiQJElOPG+UTZWSxiHhLE7fzkuh8FUQBA1y5/x05u3Pjz7sq+97TR
         1P4DVl0+gcYXvc5sRvnj3uFK6dsyhVsWrNCXCn9SG9UeSaMIsEXFOwyh06gdv2HD8YYb
         p8PPUZiPW+0V/w9M8knUwMx5pQtCilf8Tw/4E/9g4ysBdBBg+q+qPPrdO1wjLvle5ckE
         CbAA==
X-Gm-Message-State: AB4q+uEWSdZDcSZ7KrS0WZvChJWy0t6T0nld7klq8CojbbEG/0669Aut
	WonGzOhTh3sjeUe2NYEijQL1p+fEw18vup6ylFeB7GSzYhFmzuIcKv8OfD3et4y+
X-Gm-Gg: AZFdTZdceKwqlDwBI14HL33huNAdjkIn/mFeKpZE8b6rLCvtq6OexUQn0nzzVaGh+A5
	VUp95ZQenkt/hrdHIhUWlmnW8GMi5ec6e+XpC0sP3etfSiJfyMkKSqdvtrWy3+E1vdA3xiyu9jm
	NMqCH23IaD7F8qqAZ5cHuRTxEHmtuJNBmXgSJ2uUNbh/c/ya3DifOyNKXeUqZtKQdkST7D110WB
	Ox+ojlVR4b6OGkY5+KK4RuO1DRFbjrJ/aIUcOJ6oq8Fp7tnfuifwTJtwf3y0LKN/9EU2uJVX8te
	U8j75gy1i2g91at3pJfPN+5C6UKtbBXegpzoU0+Bnu/1r4GjFQ80vJ2mc2K75SVoG9GR5Rjf+tD
	NcT/qK17aDu+TOzgdDv2rxUS4d5L/N+YR8KBg3LbZPNhD8OPoaEiUSYFLq1vSeC4jPQyGzW82ZU
	alsuw8Hzq4TUcH1rNSJVjrfc6l/cw44hSn0FUdfrCSw+SkBQEjWGxPMUWntTEvdr9MVtg1Ny1Vw
	+vUviMg+ItbJWe9GN9ixFZBnGlRv1xFaz3PCQj8cQ1gIeT5baGKpEMmwx+O1FCeow9/Iz7sns7n
	TFnRGRCyqBDLiQyOz1+RhwAsYlou4VnWuOQvzktVfYOqZSwYte+FpQ==
X-Received: by 2002:a05:6214:21e3:b0:926:858e:a0f1 with SMTP id 6a1803df08f44-926858ea12dmr69260736d6.51.1798479210204;
        Mon, 28 Dec 2026 09:33:30 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm235629046d6.5.2026.12.28.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:29 -0800 (PST)
Message-Id: <7cf68ab9c241f61c5533bfac5c4903738ce7500f.1798479203.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:20 +0000
Subject: [PATCH v3 4/7] status: suggest a force push after rewriting pushed
 commits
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
    Phillip Wood <phillip.wood123@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

After rebasing or amending commits that are already pushed,
"git status" with "@{push}" in status.compareBranches reports that the
branch and its push branch have diverged, but gives no hint on how to
publish the new commits. A plain "git push" is rejected.

When the push branch is at a commit the local branch pointed to before,
according to its reflog, it holds no work that was not here already.
Suggest a force push:

  Your branch and 'origin/topic' have diverged,
  and have 51 and 1 different commits each (1 and 1 not in 'upstream/main').
    (use "git push --force-with-lease=topic:1a2b3c4" to publish your local commits)

The hint names the commit the push branch is at. A plain
"--force-with-lease" expects whatever the remote-tracking branch points
to when the push runs, so a fetch between the hint and the push would
let it overwrite commits someone else pushed in the meantime.

The hint does not depend on how the commits were rewritten. A clean
rebase gets it as well as an amended commit or a rebase with conflicts.

There is no such hint when the push branch has commits the local branch
never pointed to, for example after someone else reworded them. A force
push would throw their work away. A push branch that is also the
upstream keeps its hint to pull.

The test suite dates every reflog entry to 2005, so stop automatic
maintenance from expiring them in the test clone, as a68cca9953 (t5520:
don't expire reflogs where it matters, 2026-10-01) does.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 remote.c                 | 49 +++++++++++++++++++++++++++++++++++++++-
 remote.h                 |  8 +++++++
 t/t6040-tracking-info.sh | 47 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 103 insertions(+), 1 deletion(-)

diff --git a/remote.c b/remote.c
index 370162ba93..32b84a69f0 100644
--- a/remote.c
+++ b/remote.c
@@ -2537,6 +2537,36 @@ static bool stat_outside_upstream(const char *branch_name, const char *base,
 	return true;
 }
 
+struct reflog_has_tip_cb_data {
+	const struct object_id *target;
+	bool found;
+};
+
+static int reflog_has_tip(const char *refname UNUSED,
+			  struct object_id *old_oid UNUSED,
+			  struct object_id *new_oid,
+			  const char *committer UNUSED,
+			  timestamp_t timestamp UNUSED,
+			  int tz UNUSED, const char *msg UNUSED,
+			  void *cb_data)
+{
+	struct reflog_has_tip_cb_data *cb = cb_data;
+
+	if (!oideq(new_oid, cb->target))
+		return 0;
+	cb->found = true;
+	return 1;
+}
+
+bool local_ref_used_to_be_at(const char *refname, const struct object_id *oid)
+{
+	struct reflog_has_tip_cb_data cb = { .target = oid };
+
+	refs_for_each_reflog_ent_reverse(get_main_ref_store(the_repository),
+					 refname, reflog_has_tip, &cb);
+	return cb.found;
+}
+
 static char *resolve_compare_branch(struct branch *branch, const char *name)
 {
 	const char *resolved = NULL;
@@ -2569,6 +2599,7 @@ static void format_branch_comparison(struct strbuf *sb,
 				     const char *upstream_name,
 				     int ours_unmerged, int theirs_unmerged,
 				     bool rebased_cleanly,
+				     const struct object_id *rewritten_tip,
 				     enum ahead_behind_flags abf,
 				     unsigned flags)
 {
@@ -2645,6 +2676,14 @@ static void format_branch_comparison(struct strbuf *sb,
 				       "respectively.\n",
 				   ours + theirs),
 				branch_name, ours, theirs);
+		if (rewritten_tip && push_remote_name && push_branch_name &&
+		    use_push_advice && advice_enabled(ADVICE_STATUS_HINTS))
+			strbuf_addf(sb,
+				_("  (use \"git push --force-with-lease=%s:%s\" to publish your local commits)\n"),
+				push_branch_name,
+				repo_find_unique_abbrev(the_repository,
+							rewritten_tip,
+							DEFAULT_ABBREV));
 		if (use_divergence_advice && advice_enabled(ADVICE_STATUS_HINTS)) {
 			if (push_remote_name && push_branch_name)
 				strbuf_addf(sb,
@@ -2692,6 +2731,8 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		int ours, theirs, cmp;
 		int ours_unmerged = 0, theirs_unmerged = 0;
 		bool rebased_cleanly = false;
+		struct object_id pushed_tip;
+		const struct object_id *rewritten_tip = NULL;
 		int is_upstream, is_push;
 		unsigned flags = 0;
 		const char *push_remote_name = NULL;
@@ -2728,6 +2769,12 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 				get_main_ref_store(the_repository),
 				upstream_ref, 0);
 
+		if (cmp > 0 && ours && theirs && is_push && !is_upstream &&
+		    !refs_read_ref(get_main_ref_store(the_repository),
+				   full_ref, &pushed_tip) &&
+		    local_ref_used_to_be_at(branch->refname, &pushed_tip))
+			rewritten_tip = &pushed_tip;
+
 		if (cmp < 0) {
 			if (is_upstream) {
 				strbuf_addf(sb,
@@ -2771,7 +2818,7 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 					 push_remote_name, push_branch_name,
 					 upstream_name, ours_unmerged,
 					 theirs_unmerged, rebased_cleanly,
-					 abf, flags);
+					 rewritten_tip, abf, flags);
 		reported = 1;
 
 		free(full_ref);
diff --git a/remote.h b/remote.h
index 19147a37fc..d5a734aed2 100644
--- a/remote.h
+++ b/remote.h
@@ -427,6 +427,14 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 			 enum ahead_behind_flags abf,
 			 int show_divergence_advice);
 
+/*
+ * Was "refname" ever at "oid" according to its reflog? Then a remote
+ * branch sitting at "oid" carries no work we have not seen, only
+ * commits we have since rewritten, for example with 'commit --amend'
+ * or 'rebase'.
+ */
+bool local_ref_used_to_be_at(const char *refname, const struct object_id *oid);
+
 struct ref *get_local_heads(void);
 
 /*
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index f58dbdb6c0..e959dfd3bc 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -21,6 +21,11 @@ test_expect_success setup '
 	git clone . test &&
 	(
 		cd test &&
+		# Commit dates are hardcoded to 2005, and the reflog entries will have
+		# a matching timestamp. Maintenance may thus immediately expire
+		# reflogs if it was running.
+		git config set gc.reflogExpire never &&
+		git config set gc.reflogExpireUnreachable never &&
 		git checkout -b b1 origin &&
 		git reset --hard HEAD^ &&
 		advance d &&
@@ -523,12 +528,14 @@ test_expect_success 'status.compareBranches with diverged push branch' '
 	git -C test reset --hard upstream/main &&
 	(cd test && advance work82) &&
 	git -C test status >actual &&
+	pushed=$(git -C test rev-parse --short origin/feature8) &&
 	cat >expect <<-EOF &&
 	On branch feature8
 	Your branch is ahead of ${SQ}upstream/main${SQ} by 1 commit.
 
 	Your branch and ${SQ}origin/feature8${SQ} have diverged,
 	and have 1 and 1 different commits each, respectively.
+	  (use "git push --force-with-lease=feature8:$pushed" to publish your local commits)
 
 	nothing to commit, working tree clean
 	EOF
@@ -766,12 +773,14 @@ test_expect_success 'status.compareBranches counts push divergence outside upstr
 		git pull --rebase &&
 		git status >../actual
 	) &&
+	pushed=$(git -C test rev-parse --short origin/feature18) &&
 	cat >expect <<-EOF &&
 	On branch feature18
 	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
 
 	Your branch and ${SQ}origin/feature18${SQ} have diverged,
 	and have 3 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
+	  (use "git push --force-with-lease=feature18:$pushed" to publish your local commits)
 
 	nothing to commit, working tree clean
 	EOF
@@ -796,12 +805,14 @@ test_expect_success 'status.compareBranches after a clean rebase of the push bra
 		git pull --rebase &&
 		git status >../actual
 	) &&
+	pushed=$(git -C test rev-parse --short origin/feature19) &&
 	cat >expect <<-EOF &&
 	On branch feature19
 	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
 
 	Your branch and ${SQ}origin/feature19${SQ} have diverged,
 	and have 3 and 1 different commits each (rebased cleanly on ${SQ}origin/main${SQ}).
+	  (use "git push --force-with-lease=feature19:$pushed" to publish your local commits)
 
 	nothing to commit, working tree clean
 	EOF
@@ -817,12 +828,14 @@ test_expect_success 'status.compareBranches after rewording a rebased commit' '
 		git commit --amend -m "work19 reworded" &&
 		git status >../actual
 	) &&
+	pushed=$(git -C test rev-parse --short origin/feature19) &&
 	cat >expect <<-EOF &&
 	On branch feature19
 	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
 
 	Your branch and ${SQ}origin/feature19${SQ} have diverged,
 	and have 3 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
+	  (use "git push --force-with-lease=feature19:$pushed" to publish your local commits)
 
 	nothing to commit, working tree clean
 	EOF
@@ -849,12 +862,46 @@ test_expect_success 'status.compareBranches after reordering rebased commits' '
 		git cherry-pick origin/reordered origin/reordered^ &&
 		git status >../actual
 	) &&
+	pushed=$(git -C test rev-parse --short origin/reordered) &&
 	cat >expect <<-EOF &&
 	On branch reordered
 	Your branch is ahead of ${SQ}origin/main${SQ} by 2 commits.
 
 	Your branch and ${SQ}origin/reordered${SQ} have diverged,
 	and have 3 and 2 different commits each (2 and 2 not in ${SQ}origin/main${SQ}).
+	  (use "git push --force-with-lease=reordered:$pushed" to publish your local commits)
+
+	nothing to commit, working tree clean
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'status.compareBranches after someone else rewrote the push branch' '
+	test_config -C test push.default current &&
+	test_config -C test status.compareBranches "@{upstream} @{push}" &&
+	(
+		cd test &&
+		git checkout -b rewritten origin/main &&
+		advance theirs &&
+		git push
+	) &&
+	git checkout rewritten &&
+	git commit --amend -m "theirs reworded" &&
+	git checkout - &&
+	git checkout main &&
+	advance main-rewritten &&
+	git checkout - &&
+	(
+		cd test &&
+		git pull --rebase &&
+		git status >../actual
+	) &&
+	cat >expect <<-EOF &&
+	On branch rewritten
+	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
+
+	Your branch and ${SQ}origin/rewritten${SQ} have diverged,
+	and have 2 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
 
 	nothing to commit, working tree clean
 	EOF
-- 
gitgitgadget

