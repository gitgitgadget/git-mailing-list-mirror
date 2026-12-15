Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308639;
	b=pgG/q0s6zU6+F1VUdp1OSvT0G+GMzK7MX2b45+0hIb9tqx0HlYWLnnbUsJhLHIzX795M
	 FH/nzaVhIcO0cduOMCa2WP8EV7Bse/O7z1yJitiFDgSwfZl7oA/U2VqVGT/2CRE9N9Lbk
	 L+eGZgDxAjyiVs9HNKSUY8U3Y5vylU483SDvSA24hl0v7R2qluarsAvH4l8HQ32Kkl/DQ
	 nbnIQnY5qsdTucznz28+jb+p6mGhktVj657dzdv8iHEcTUhdTLn7YcHnLB6o7HvVm4P7O
	 G27xD9IVCfnK4rD62pwAcg0vlndilTwKjszLn/YzlVXa5u3FlaJgJSOJGpEMEIxbR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=iORnQ1p9Y1ThZygzCWza52uAbutVvq0fsQuYMCUWfV4=;
	b=OEQ34BJc/mWJRlpac8QCsMyW2GQ/4XodnEiGa9hkU7LhaaLRMecCz5n7XE24q/sUWjBs
	 8ikJiwn7IKwB/h7TQtJCJavG/Dj89qwWT88VfvP1TIxxdYALq2JQ1qwMOkxF7CIKa/Wtb
	 2+cRu34q3qvRaznU1y5NsEv+pijsiOryGXp27t/1JZZwIlz8BP0xDI0WB6ltuDbjtU/uM
	 btXF2NSUxACe8OEhQ+IZAIi5H7j7sD7mhmdJeSDq2WbHLQ5hoZNGyehsgJSMx6zDQqW/Q
	 RWsvJ/oGiSGQF+AEq8uIYaFEpAT9Gsq9KZMr4jbEWke9qTYAyQqGe68hFp1Z19FXkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIiYx+mW;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01068606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01068606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIiYx+mW
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f20b304c0so24418085a.3
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 20:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308638; x=1797913438; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iORnQ1p9Y1ThZygzCWza52uAbutVvq0fsQuYMCUWfV4=;
        b=rIiYx+mWEWcT5llg8DMjjs19biQKiYK2sTviDYiOVe/dlJRi82kcw+FdtG2Fa/Bq2L
         kLJgqCYFpZhfeoKGu0XydwiopDpEAQia0jYWjX9a7PhSb8FKjHtWfREhVcY+8TpD7LSE
         112c8XpXt/LC9epnqqxG6nbw1iZ2B0cNsqRmGKKitngT801ufrhlRvSa2VcdsVdNBxVn
         dwhmecZXNQDWqaz6g7+UDFT/ljAajVevRMVXA6iTj63+y1x2K7WB7k9RCrpWOnrJjTZX
         qFvHTop3qukJ8rxNtL785DoIszMWriW9ql036v0FmYXA6PZOKszKN52D8Cwbnye9WYr2
         1kbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308638; x=1797913438;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iORnQ1p9Y1ThZygzCWza52uAbutVvq0fsQuYMCUWfV4=;
        b=z0u1lq28H0J/mup2RPLaqK5X/X1vqq7S3/0s4s+51Zwe/SWKfN5FiC4IXWY0UFoK15
         zL40Q1PGqzpeQSRnCx3kYenLyQ26X8eep6UOk/1uGmbQVZD6vJ/LDUzAhMPDZiT0dtMi
         QV+CknXwIJFBPql/xvx/EoefJgTQOeAjzz09JAWJxUVShriee7sQp8kH2EDDkZmLqZwD
         y7ka8fptP6vPmYwBV9xr9WnRj00psyCD/MbOPnGNSMz7vftp/Ssg4aDaHxg5Vhi7ntsF
         6j6j9O1YgfmML98C8ZuzDNqbOLZqWHPrGcHGG48QB3MCbvbDZo4+TrY8RIMsFq0trNMk
         jEsQ==
X-Gm-Message-State: APuU4Z9esOwvIJeZvckfW2xfatrTQYbZtpGkfD1uwdEzjAuriET/zfA0
	Suwh+9resYdi6RMDOzVNJ8J59rdLhdxFmNMbEkgxyV4ooBBZ57A1lkCfZmnRJA==
X-Gm-Gg: AZFdTZcwhvTUH/AJ3FaghvxZkQAFzWUx8Zegv0GlajZ+6HE7Arc58T+/hZDdEVBw/ul
	9+LsNHWD5vCRlXOH/rqj4BSyEoM48mjMKFNbzAJI/wj8NFZS2xVRrdEdoD/8B3Tw3vCE9sPqSS1
	8bbf82D4PAyleVJ8fNZbfRtxRRemWJt7xt/rq332AmIJcdrPCiBT0OWlaSA2CFWRMooz0yrfjmR
	YIvJ6KJKn4mQ0PNgPJoJnm/xcgAnNypMck9k1igsyH1mpsWOG0ybxnro6Q5TO9dT8L9UDmF92P8
	UGnlRdP88pA21slNlgDM5af0y4uInRB/zDWtJnj4Pza3KxTsk6OARKnD2HU0g4OS6cZ0fI6XzbK
	dJwB7xiosKFITwy98anMzKf7daQkXEbZYdM75TtIhuPM6SN6j8YaFCsU1CK41olaXPCLRhSXaMf
	ha58gz5hIVeM41P7kY5y4OkVZOuI9yHC9JkM2EukSYNu2m77Wsz9MghZX0NNA8+VRx1HR5/sxlO
	O1DNRE14NAgIM7MQMMH+MeU/grvRsImN3XwnwRWNz4wQkzrqiCB5G+TSNnH09xEJv6VD5cW/UcE
	5x1GPfYBcm/UAlOeLmUiELI/vNs6rxyxAxNceHMqveM8plSvToTqA5JzCcbBj40/hsPOVVMCbdE
	=
X-Received: by 2002:a05:620a:480b:b0:949:caf1:48d2 with SMTP id af79cd13be357-94caea787damr183618485a.45.1797308637818;
        Mon, 14 Dec 2026 20:23:57 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-41-210-135.compute-1.amazonaws.com. [3.41.210.135])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ee068bsm27403185a.13.2026.12.14.20.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:23:57 -0800 (PST)
Message-Id: <pull.2366.git.1797308636915.gitgitgadget@gmail.com>
From: "Thomas Bachem via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 04:23:56 +0000
Subject: [PATCH] rebase --continue: do not commit on top of the fake root
 commit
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
Cc: Phillip Wood <phillip.wood@dunelm.org.uk>,
    Johannes Schindelin <Johannes.Schindelin@gmx.de>,
    Elijah Newren <newren@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Junio C Hamano <gitster@pobox.com>,
    Thomas Bachem <mail@thomasbachem.com>,
    Thomas Bachem <mail@thomasbachem.com>

From: Thomas Bachem <mail@thomasbachem.com>

Without --onto, "git rebase --root" starts on an empty "fake root"
commit, which the first pick replaces with the new root commit. But
if that pick stops, for example with a conflict because the todo
list was reordered, "git rebase --continue" commits on top of the
fake root. The rebased history then starts with an empty commit that
has no message. The same happens after "reset [new root]" in
"git rebase -r".

If that pick is a "reword" and conflicts, "git rebase --continue"
does amend the fake root, but the new root commit keeps the fake
root's author and date.

"git commit" cannot create a root commit while HEAD exists, so amend
the fake root whenever "git rebase --continue" would commit on top
of it, taking the author and date from the picked commit. Remove the
special case for "reword", which is no longer needed. Without it, a
"reword" that conflicts as the first pick stops like a "pick" and no
longer advises the user to run "git commit --amend".

If the user resolves the conflict and runs "git commit" before
"git rebase --continue", that commit still ends up on top of the
fake root. Avoiding that would need "git commit" to know about the
fake root, or "git rebase --continue" to rewrite the user's commit.

Assisted-by: Claude Opus 5.5
Assisted-by: Claude Fable 5.2
Signed-off-by: Thomas Bachem <mail@thomasbachem.com>
---
    rebase --continue: do not commit on top of the fake root commit
    
    This is based on maint, as released versions have the same bug.
    
    Elijah's en/no-amend-during-conflicts, which was reverted before 2.56.0,
    made "git commit --amend" die while a rebase is stopped at a conflict.
    The amend added here runs in that state, and with the topic re-applied
    on top of this patch the new tests fail with "cannot amend". A new
    version of that topic would have to let this amend through.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2366%2Fthomasbachem%2Frebase-root-continue-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2366/thomasbachem/rebase-root-continue-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2366

 sequencer.c                   | 46 +++++++++++++++++++++-----
 t/t3404-rebase-interactive.sh | 61 +++++++++++++++++++++++++++++++++++
 t/t3430-rebase-merges.sh      | 19 +++++++++++
 3 files changed, 118 insertions(+), 8 deletions(-)

diff --git a/sequencer.c b/sequencer.c
index 6dae43e4db..40fb2ef0c5 100644
--- a/sequencer.c
+++ b/sequencer.c
@@ -1154,8 +1154,19 @@ static int run_git_commit(const char *defmsg,
 
 	if (!(flags & VERIFY_MSG))
 		strvec_push(&cmd.args, "-n");
-	if ((flags & AMEND_MSG))
+	if ((flags & AMEND_MSG)) {
 		strvec_push(&cmd.args, "--amend");
+		if ((flags & CREATE_ROOT_COMMIT)) {
+			/*
+			 * We are amending the fake root commit. Take the
+			 * author from the author script rather than from
+			 * that commit, and do not report the fake root
+			 * commit to the post-rewrite hook.
+			 */
+			strvec_pushl(&cmd.args, "--reset-author",
+				     "--no-post-rewrite", NULL);
+		}
+	}
 	if (opts->gpg_sign)
 		strvec_pushf(&cmd.args, "-S%s", opts->gpg_sign);
 	else
@@ -5100,16 +5111,12 @@ static int pick_one_commit(struct repository *r,
 		struct object_id oid;
 
 		/*
-		 * If we are rewording and have either
-		 * fast-forwarded already, or are about to
-		 * create a new root commit, we want to amend,
-		 * otherwise we do not.
+		 * If we are rewording and have fast-forwarded
+		 * already, we want to amend, otherwise we do not.
 		 */
 		if (item->command == TODO_REWORD &&
 		    !repo_get_oid(r, "HEAD", &oid) &&
-		    (oideq(&item->commit->object.oid, &oid) ||
-		     (opts->have_squash_onto &&
-		      oideq(&opts->squash_onto, &oid))))
+		    oideq(&item->commit->object.oid, &oid))
 			to_amend = 1;
 
 		return error_with_patch(r, item->commit, arg, item->arg_len,
@@ -5551,6 +5558,29 @@ static int commit_staged_changes(struct repository *r,
 		}
 	}
 
+	if (opts->have_squash_onto) {
+		struct object_id head;
+
+		if (!repo_get_oid(r, "HEAD", &head) &&
+		    oideq(&head, &opts->squash_onto)) {
+			/*
+			 * "git commit" cannot create a root commit while
+			 * HEAD exists, so amend the fake root commit. It
+			 * refuses to amend while CHERRY_PICK_HEAD exists,
+			 * which a pick whose commit failed leaves behind.
+			 */
+			if (refs_ref_exists(get_main_ref_store(r),
+					    "CHERRY_PICK_HEAD") &&
+			    refs_delete_ref(get_main_ref_store(r), "",
+					    "CHERRY_PICK_HEAD", NULL,
+					    REF_NO_DEREF)) {
+				ret = error(_("could not remove CHERRY_PICK_HEAD"));
+				goto out;
+			}
+			flags |= AMEND_MSG | CREATE_ROOT_COMMIT;
+		}
+	}
+
 	if (run_git_commit(final_fixup ? NULL : rebase_path_message(),
 			   reflog_action, opts, flags)) {
 		ret = error(_("could not commit staged changes."));
diff --git a/t/t3404-rebase-interactive.sh b/t/t3404-rebase-interactive.sh
index ff11abb2f2..df5d6daa7f 100755
--- a/t/t3404-rebase-interactive.sh
+++ b/t/t3404-rebase-interactive.sh
@@ -1077,6 +1077,67 @@ test_expect_success 'rebase -i --root temporary sentinel commit' '
 	git rebase --abort
 '
 
+test_expect_success 'rebase -i --root when new root conflicts' '
+	test_when_finished "reset_rebase" &&
+	git checkout B &&
+	(
+		set_fake_editor &&
+		test_must_fail env FAKE_LINES="2" git rebase -i --root
+	) &&
+	git add file1 &&
+	git rebase --continue &&
+	git rev-list HEAD >actual &&
+	test_line_count = 1 actual &&
+	test_commit_message HEAD -m B &&
+	git log -1 --format="%an <%ae> %ad" B >expect &&
+	git log -1 --format="%an <%ae> %ad" HEAD >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'rebase -i --root reword when new root conflicts' '
+	test_when_finished "reset_rebase" &&
+	git checkout B &&
+	test_hook post-rewrite <<-\EOF &&
+	echo "$1" >>post-rewrite.args
+	EOF
+	(
+		set_fake_editor &&
+		test_must_fail env FAKE_LINES="reword 2" \
+			git rebase -i --root 2>err &&
+		test_grep ! "git commit --amend" err &&
+		git add file1 &&
+		FAKE_COMMIT_MESSAGE="B changed" git rebase --continue
+	) &&
+	git rev-list HEAD >actual &&
+	test_line_count = 1 actual &&
+	test_commit_message HEAD -m "B changed" &&
+	git log -1 --format="%an <%ae> %ad" B >expect &&
+	git log -1 --format="%an <%ae> %ad" HEAD >actual &&
+	test_cmp expect actual &&
+	echo rebase >expect &&
+	test_cmp expect post-rewrite.args
+'
+
+test_expect_success 'rebase -i --root when commit of new root fails' '
+	test_when_finished "reset_rebase" &&
+	git checkout C &&
+	test_hook prepare-commit-msg <<-\EOF &&
+	test -f hook-ok
+	EOF
+	(
+		set_fake_editor &&
+		test_must_fail env FAKE_LINES="3" git rebase -i --root
+	) &&
+	>hook-ok &&
+	git rebase --continue &&
+	git rev-list HEAD >actual &&
+	test_line_count = 1 actual &&
+	test_commit_message HEAD -m C &&
+	git log -1 --format="%an <%ae> %ad" C >expect &&
+	git log -1 --format="%an <%ae> %ad" HEAD >actual &&
+	test_cmp expect actual
+'
+
 test_expect_success 'rebase -i --root fixup root commit' '
 	git checkout B &&
 	(
diff --git a/t/t3430-rebase-merges.sh b/t/t3430-rebase-merges.sh
index 9bd61c58b3..9db5ccbfa5 100755
--- a/t/t3430-rebase-merges.sh
+++ b/t/t3430-rebase-merges.sh
@@ -443,6 +443,25 @@ test_expect_success 'a "merge" into a root commit is a fast-forward' '
 	test_cmp_rev HEAD $head
 '
 
+test_expect_success 'a conflicting "pick" on a new root becomes a root commit' '
+	test_when_finished "git checkout unrelated" &&
+	test_when_finished "test_might_fail git rebase --abort" &&
+	git checkout -b conflicting-root A &&
+	test_commit --no-tag conflicting-A A.t &&
+	head=$(git rev-parse HEAD) &&
+	cat >script-from-scratch <<-EOF &&
+	reset [new root]
+	pick $head
+	EOF
+	test_config sequence.editor \""$PWD"/replace-editor.sh\" &&
+	test_tick &&
+	test_must_fail git rebase -i -r HEAD^ &&
+	git add A.t &&
+	git rebase --continue &&
+	git rev-list HEAD >actual &&
+	test_line_count = 1 actual
+'
+
 test_expect_success 'A root commit can be a cousin, treat it that way' '
 	git checkout --orphan khnum &&
 	test_commit yama &&

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
