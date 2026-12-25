Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798226214;
	b=dLFBCKuP8pk9jXyYV4T3thgJp8cgdUxY8XwBL1xCD/mGiZ0zcGfcM0oclvgWqt5xUTpj
	 KJ1vJcdhtoYQJr/mDDyLDLpWNxErzwuACf2bjOwyN4MdKcbLW3EPlSi1yJ2T/CaMrOBkM
	 j1vqbnDuu1tGVYpCVE63tDr/hrP5Ia0gTUndXP7kKncX+634p0kVWhPbVf94b8AIlWdD7
	 mx8Iqdkk5eOEbg9di3M3+C/PVajChMOgyPQH99QNyUWcFwwHouumBG3ZdCidJZFlxesa3
	 JEirtRZ9igi+yCTj08GIwPG0YBxhBJVNyZnwGgiycbCKqKny8ELbb3v9HWC5DhgmcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=sASEOWUDY3JLhPH3wor2Y3QIRNKUMfDEaOCeIvAjVxA=;
	b=rowi0sYNa4JzEDBrY4asEBTzKc5t1/opeZCE26MtBEGMtOZfr5yWkSWAGx2VYcZ9q7QT
	 udPZ1uPcVlFaoR8xM1m/2igy/9txK5vE46vPA8tuUSS20b+1EzeX0Ns/3zW6nxbCWDqgY
	 uiNSG4aZyztqTwP2CNfb6PAidM6GKXve3HP5U4W4M3XtSeXNE7MFGlNcNqlMs8LgLXzmD
	 TokPEFl8HZdMGpro8ySQr95zOthKr9dX0yhWa385uLGa63dk5RBdjmf98lAy6ZgGCiiET
	 +Lf/meiUqYo/vj+Oj1RM9fsxFdDcsUT2z300XoT5vqx2ZIJBX6KXA4Juqo1Ekfyk1kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBvAOBxC;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974B3606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBvAOBxC
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866af72be6cso495032a34.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 11:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798226212; x=1798831012; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sASEOWUDY3JLhPH3wor2Y3QIRNKUMfDEaOCeIvAjVxA=;
        b=sBvAOBxCIsR++Nd04m3nmpD740lxGWjIIditCyItOw/w43yDL8d85s1habKEac+ai8
         zUKTujcR9lbySru/Kqm06p1OfTdK16shHsk+uXJwcgy48pZviQJ2j5F+xju+pMGBX1q3
         mDAYc6gDgzI9fkOp9llsQBZmrC5491P9XFDvDPbULiPEFhfAQOUXsm+V0g97yuaxNJsY
         wP0g1ykucnocFN/3tCu/7TdK/2kqi5YTGJ3+xnfacLNkmy4+4ucelETxE9HOyvScAK36
         uof+RmSbbboZb3cXykHhiTEITBIJOKKawz/1woSvL32T0+X14oo9RcZ3DYyLKO7jhHOE
         uoVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226212; x=1798831012;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sASEOWUDY3JLhPH3wor2Y3QIRNKUMfDEaOCeIvAjVxA=;
        b=VyZESiVl+938gY13avsXRKniL81rlozAMT3iZzCS4xk3SGqYbzgo25tLbJ4yeJiztL
         47t1SsgNSq1wI9RgkfTJnjEGEuv7QsshrlxliuZadN8d0QKgGykYnNpNiJkd64Z9yW3J
         r1wnD4m+ztP64XOCu8IIvX5q947dmvrR6+th5PZ1lFlzN91F8LLqTA6SLPwelx/49kxf
         xo0C4eo+faZtWLU4aXKDbA6u1QVcNuLN7qfGy0y78BMJl9nFDIj8Ws4ckRu8huWXPOhr
         KPh0Y71nKLnyxN1EzmgV4lVPKAs+6W8TVN65QepB7Ba96V7J/giMDeaoBfuwjBCy6AyT
         0iiQ==
X-Gm-Message-State: AB4q+uG8qfDQ0fHH04tQlab1rt4IzsLPeRpx/OyDh08sEZ3uqzMFLnvH
	cUqahRl6ivmwdUffPivuiugQq9gVD/9FfpOWSz5JuInLO6CGIeAGCE3dCBXojA==
X-Gm-Gg: AZFdTZdltmbESvuS0bf1AIyjaxJy7dJocllOc8xHzqV0aUEuwkVp20qI33ilA7b9Rju
	ZH4ZmAdebGEE+YVENTx8b6Ald2MHakzhBjD4WxnwYhpefMDdea/rfkVgj0BEvID/ad+6AKvOhTQ
	z6f46VWVwJWknTooDfcMz4dlZ3knFN2P8hnXZ4gODruj9mR3E64jtdmvmNYpbjdKVjeSrA5bB9K
	M92/G0aod7xkIqYXM9mwxPLOZNuA214C/v1aauSOal1Af79jwRUvwGm5qU6g/AOaptA4RTxlCKi
	H8mkQ6IAFco/xkC1eyMX5Hy980lahCfWb+VvfFL3bXpcpt7UNN2dQcoe/JbsTVwMflKH/vfbJ8G
	CehN8t6axrWyazCewpUdOE9NWLV3MSwFY0Fn6CECfKGZk0+HaENUYbUS7m1gyj4WZBoBx/scT76
	LV8IrRaAPajEO3qFsVCN8G994/9ECfFtlFiJVue6gend0thDDR4tCwKFnsXPlWJpWLa0L9mudSa
	LFaBHbHfNrkTfJnVch7UZHbALQwNnM/zsWabqGHurhFs18KcJY9rwJPXMvKBfM1BcISh+rZidno
	sA9MjdDLlmnZ1vc5dxW/+niqJozwsgC4O3Ix1u3T6htWCk6BaQ==
X-Received: by 2002:a05:6830:4ac6:b0:866:6133:c982 with SMTP id 46e09a7af769-8668401be8dmr10324733a34.14.1798226212381;
        Fri, 25 Dec 2026 11:16:52 -0800 (PST)
Received: from [127.0.0.1] ([20.64.19.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm20303525a34.6.2026.12.25.11.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:16:51 -0800 (PST)
Message-Id: <pull.2381.git.1798226209588.gitgitgadget@gmail.com>
From: "valery1707 via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 19:16:49 +0000
Subject: [PATCH] merge: add --trailer option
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
Cc: Christian Couder <christian.couder@gmail.com>,
    John Passaro <john.a.passaro@gmail.com>,
    Li Chen <me@linux.beauty>,
    Patrick Steinhardt <ps@pks.im>,
    valery1707 <valery1707@gmail.com>,
    Valeriy Vyrva <valery1707@gmail.com>

From: Valeriy Vyrva <valery1707@gmail.com>

Teach 'git merge' to accept the '--trailer' option, matching the
behavior of 'git commit', 'git rebase' and 'git tag'.
The trailers are appended to the merge commit message using the
existing trailer machinery, so the trailer.* configuration is honored.

When the merge stops before creating a commit, the trailers are
written to MERGE_MSG so that they are included when the merge is
concluded later.

Document the option and add tests covering ordinary merges,
--no-commit, conflict resolution, configuration and invalid input.

The scope is limited to 'git merge' for now.
The same option could be added to the other commands that
accept '--signoff', namely 'git pull', 'git cherry-pick'/'git revert'
and 'git am', in follow-up patches.

Signed-off-by: Valeriy Vyrva <valery1707@gmail.com>
---
    merge: add --trailer option

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2381%2Fvalery1707%2Fmerge-with-trailer-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2381/valery1707/merge-with-trailer-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2381

 Documentation/git-merge.adoc     |   1 +
 Documentation/merge-options.adoc |  14 +++
 builtin/merge.c                  |  16 ++++
 t/meson.build                    |   1 +
 t/t7616-merge-trailer.sh         | 144 +++++++++++++++++++++++++++++++
 5 files changed, 176 insertions(+)
 create mode 100755 t/t7616-merge-trailer.sh

diff --git a/Documentation/git-merge.adoc b/Documentation/git-merge.adoc
index 5b7b41cd10..45344f2c8f 100644
--- a/Documentation/git-merge.adoc
+++ b/Documentation/git-merge.adoc
@@ -13,6 +13,7 @@ git merge [-n] [--stat] [--compact-summary] [--no-commit] [--squash] [--[no-]edi
 	[--no-verify] [-s <strategy>] [-X <strategy-option>] [-S[<keyid>]]
 	[--[no-]allow-unrelated-histories]
 	[--[no-]rerere-autoupdate] [-m <msg>] [-F <file>]
+	[--trailer <token>[(=|:)<value>]]...
 	[--into-name <branch>] [<commit>...]
 git merge (--continue | --abort | --quit)
 
diff --git a/Documentation/merge-options.adoc b/Documentation/merge-options.adoc
index 952cb85e9a..4729a2239b 100644
--- a/Documentation/merge-options.adoc
+++ b/Documentation/merge-options.adoc
@@ -104,6 +104,20 @@ actual commits being merged.
 
 include::signoff-option.adoc[]
 
+ifdef::git-merge[]
+`--trailer <token>[(=|:)<value>]`::
+	Specify a (_<token>_, _<value>_) pair that should be applied as a
+	trailer to the merge commit message (in case one is created).
+	For example, `git merge --trailer "Reviewed-by:C O Mitter \
+	<committer@example.com>"` will add the `Reviewed-by` trailer
+	to the merge commit message.
++
+This option can be given multiple times. The `trailer.*` configuration
+variables (linkgit:git-interpret-trailers[1]) can be used to define if
+a duplicated trailer is omitted, where in the run of trailers
+each trailer would appear, and other details.
+endif::git-merge[]
+
 `--stat`::
 `-n`::
 `--no-stat`::
diff --git a/builtin/merge.c b/builtin/merge.c
index c6f9356ccb..84f230d088 100644
--- a/builtin/merge.c
+++ b/builtin/merge.c
@@ -51,6 +51,7 @@
 #include "commit-reach.h"
 #include "wt-status.h"
 #include "commit-graph.h"
+#include "trailer.h"
 
 #define DEFAULT_TWOHEAD (1<<0)
 #define DEFAULT_OCTOPUS (1<<1)
@@ -79,6 +80,7 @@ static int allow_trivial = 1, have_message, verify_signatures;
 static int check_trust_level = 1;
 static int overwrite_ignore = 1;
 static struct strbuf merge_msg = STRBUF_INIT;
+static struct strvec trailer_args = STRVEC_INIT;
 static struct strategy **use_strategies;
 static size_t use_strategies_nr, use_strategies_alloc;
 static struct strvec xopts = STRVEC_INIT;
@@ -334,6 +336,8 @@ static struct option builtin_merge_options[] = {
 	OPT_AUTOSTASH(&autostash),
 	OPT_BOOL(0, "overwrite-ignore", &overwrite_ignore, N_("update ignored files (default)")),
 	OPT_BOOL(0, "signoff", &signoff, N_("add a Signed-off-by trailer")),
+	OPT_STRVEC(0, "trailer", &trailer_args, N_("trailer"),
+		   N_("add custom trailer(s)")),
 	OPT_BOOL(0, "no-verify", &no_verify, N_("bypass pre-merge-commit and commit-msg hooks")),
 	OPT_END()
 };
@@ -898,6 +902,14 @@ static void read_merge_msg(struct strbuf *msg)
 		die_errno(_("Could not read from '%s'"), filename);
 }
 
+static void append_trailers(struct strbuf *msg)
+{
+	if (!trailer_args.nr)
+		return;
+	strbuf_complete_line(msg);
+	amend_strbuf_with_trailers(msg, &trailer_args);
+}
+
 static void write_merge_state(struct commit_list *);
 static void abort_commit(struct commit_list *remoteheads, const char *err_msg)
 {
@@ -963,6 +975,7 @@ static void prepare_to_commit(struct commit_list *remoteheads)
 	}
 	if (signoff)
 		append_signoff(&msg, ignored_log_message_bytes(msg.buf, msg.len), 0);
+	append_trailers(&msg);
 	write_merge_heads(remoteheads);
 	write_file_buf(git_path_merge_msg(the_repository), msg.buf, msg.len);
 	if (run_commit_hook(0 < option_edit, repo_get_index_file(the_repository),
@@ -1153,6 +1166,7 @@ static void write_merge_state(struct commit_list *remoteheads)
 {
 	write_merge_heads(remoteheads);
 	strbuf_addch(&merge_msg, '\n');
+	append_trailers(&merge_msg);
 	write_file_buf(git_path_merge_msg(the_repository), merge_msg.buf,
 		       merge_msg.len);
 }
@@ -1410,6 +1424,8 @@ int cmd_merge(int argc,
 		parse_branch_merge_options(branch_mergeoptions);
 	argc = parse_options(argc, argv, prefix, builtin_merge_options,
 			builtin_merge_usage, 0);
+	if (trailer_args.nr && validate_trailer_args(&trailer_args))
+		die(NULL);
 	if (shortlog_len < 0)
 		shortlog_len = (merge_log_config > 0) ? merge_log_config : 0;
 
diff --git a/t/meson.build b/t/meson.build
index 17dc1a044c..94cea843b9 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -973,6 +973,7 @@ integration_tests = [
   't7612-merge-verify-signatures.sh',
   't7614-merge-signoff.sh',
   't7615-diff-algo-with-mergy-operations.sh',
+  't7616-merge-trailer.sh',
   't7700-repack.sh',
   't7701-repack-unpack-unreachable.sh',
   't7702-repack-cyclic-alternate.sh',
diff --git a/t/t7616-merge-trailer.sh b/t/t7616-merge-trailer.sh
new file mode 100755
index 0000000000..9b08308cbb
--- /dev/null
+++ b/t/t7616-merge-trailer.sh
@@ -0,0 +1,144 @@
+#!/bin/sh
+
+test_description='git merge --trailer
+
+Check that git merge adds the requested trailers to the merge commit
+message.'
+
+GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME=main
+export GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME
+
+. ./test-lib.sh
+
+REVIEWED_BY="Reviewed-by: A U Thor <author@example.com>"
+HELPED_BY="Helped-by: C O Mitter <committer@example.com>"
+
+test_expect_success 'setup' '
+	git commit --allow-empty -m "Initial empty commit" &&
+	test_commit base file1 base &&
+	git checkout -b topic &&
+	test_commit topic-work file2 topic &&
+	git checkout main &&
+	test_commit main-work file3 main
+'
+
+test_expect_success 'merge --trailer adds trailers to the merge commit' '
+	git checkout -B basic main &&
+	git merge --no-edit -m "Merge topic" \
+		--trailer "$REVIEWED_BY" \
+		--trailer "$HELPED_BY" topic &&
+	test_commit_message HEAD <<-EOF
+	Merge topic
+
+	$REVIEWED_BY
+	$HELPED_BY
+	EOF
+'
+
+test_expect_success 'merge --trailer works with an autogenerated message' '
+	git checkout -B autogenerated main &&
+	git merge --no-edit --trailer="$REVIEWED_BY" topic &&
+	test_commit_message HEAD <<-\EOF
+	Merge branch '\''topic'\'' into autogenerated
+
+	Reviewed-by: A U Thor <author@example.com>
+	EOF
+'
+
+test_expect_success '--signoff comes before --trailer' '
+	git checkout -B signoff main &&
+	git merge --no-edit --signoff -m "Merge topic" \
+		--trailer "$REVIEWED_BY" topic &&
+	test_commit_message HEAD <<-EOF
+	Merge topic
+
+	Signed-off-by: $(git var GIT_COMMITTER_IDENT | sed -e "s/>.*/>/")
+	$REVIEWED_BY
+	EOF
+'
+
+test_expect_success 'trailer configuration is honored' '
+	git checkout -B config main &&
+	git -c trailer.Bug.ifexists=replace -c trailer.Bug.ifmissing=add \
+		merge --no-edit -m "Merge topic" \
+		--trailer "Bug: 123" --trailer "Bug: 456" topic &&
+	test_commit_message HEAD <<-EOF
+	Merge topic
+
+	Bug: 456
+	EOF
+'
+
+test_expect_success 'trailer.<name>.key is honored' '
+	git checkout -B custom-key main &&
+	git -c trailer.review.key=Reviewed-by \
+		merge --no-edit -m "Merge topic" \
+		--trailer "review: A U Thor <author@example.com>" topic &&
+	test_commit_message HEAD <<-EOF
+	Merge topic
+
+	$REVIEWED_BY
+	EOF
+'
+
+test_expect_success 'trailer with missing value is allowed' '
+	git checkout -B missing-value main &&
+	git merge --no-edit -m "Merge topic" --trailer "Acked-by:" topic &&
+	test_commit_message HEAD <<-EOF
+	Merge topic
+
+	Acked-by:
+	EOF
+'
+
+test_expect_success 'reject empty --trailer argument' '
+	git checkout -B empty-trailer main &&
+	test_expect_code 128 git merge --trailer "" topic 2>err &&
+	test_grep "empty --trailer" err &&
+	test_path_is_missing .git/MERGE_HEAD
+'
+
+test_expect_success 'reject trailer with missing key before separator' '
+	git checkout -B missing-key main &&
+	test_expect_code 128 git merge --trailer ": no-key" topic 2>err &&
+	test_grep "missing key before separator" err &&
+	test_path_is_missing .git/MERGE_HEAD
+'
+
+test_expect_success 'merge --trailer survives conflict resolution' '
+	git checkout -B conflict main &&
+	echo main >conflict-file &&
+	git add conflict-file &&
+	git commit -m "add conflict file on main" &&
+	git checkout -B conflict-topic main &&
+	echo topic >conflict-file &&
+	git add conflict-file &&
+	git commit -m "add conflict file on topic" &&
+	git checkout conflict &&
+	test_must_fail git merge --no-edit -m "Merge conflict-topic" \
+		--trailer "$REVIEWED_BY" conflict-topic &&
+	test_grep "$REVIEWED_BY" .git/MERGE_MSG &&
+	echo resolved >conflict-file &&
+	git add conflict-file &&
+	git merge --continue &&
+	test_commit_message HEAD <<-EOF
+	Merge conflict-topic
+
+	$REVIEWED_BY
+	EOF
+'
+
+test_expect_success 'merge --no-commit preserves trailers for git commit' '
+	git checkout -B no-commit main &&
+	git merge --no-commit -m "Merge topic" \
+		--trailer "$REVIEWED_BY" topic &&
+	test_grep "$REVIEWED_BY" .git/MERGE_MSG &&
+	git commit --no-edit &&
+	test_commit_message HEAD <<-EOF
+	Merge topic
+
+	$REVIEWED_BY
+	EOF
+'
+
+test_done

base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
-- 
gitgitgadget
