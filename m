Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727807;
	b=XiW1mYOgMgFi8LgrYDG+4FKe7laWO5j5Qj0RvlVbQ5NpRiJS/QIYraEH/yetPXNqKUIo
	 jzHDhsA6RqgwLkK4fLosl3VEjRfwo9HpNygViFaHy5YpdH/iwByE8NVx3a553JyqPlzZx
	 MBcxEw1fCoN8J5C0SzHZafZjLnmz+qiqHh8uP3LOnExUUpfJm4NWxUdnmX6fEUXnNB4Fc
	 7UH7WbI/A2/2sIKggSgiJxuTM8phAsq5nQ/5zLb6tTDJuMbtP3FVzprmYvgw+dPV8UAxz
	 RaWJPjyr447SxLjivILSzWIdAhP8NGSFEKURSk0ioXD3nIqL4sPjLimkYoS07wMQicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4aG/k2090aAx/HbCMQuG1wR2n9M/GO3Oa9hfDJrI7rw=;
	b=EroX+mDHig4PnuGiT7MOjYbThrC3VCRPq3r8CYFK9udI+d6qnZ7NmwxBM5+eFNXmNnB6
	 gdEPcyo+JzXJEo9kjGf3dvGwAxa2YVKexTkR/nATz161ENXCMBqEsiM6apyPEP0skTdtM
	 yBIBxyuiyFUJ+OSuTw3bjA+A9k6lmlTo3I+YtwD6NpTD4v4S6qVJwOvWc6UN8HaxjQ45N
	 uZ7BF00M4Ry0GFr6omftYPPYx1uOcMIGRcLKJS/fz4nK4UzbYIiL0izu+25PvIRqi/lxu
	 KZMRSdNVRtIOlwtuxiEHr0lnKHJhYG1FD8hOS5yycXb0Mvv9vqh2/3pIQdwOelOy9KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDFyyQiU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4148606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4148606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDFyyQiU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso6688235e9.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727805; x=1797332605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4aG/k2090aAx/HbCMQuG1wR2n9M/GO3Oa9hfDJrI7rw=;
        b=ZDFyyQiUu/WMiSrc3n2jZ2n97Hgg3QoomJ+PUx6AFPfYsGVUQodekx7rwWnI1YWqSI
         MS2A9JZp32UhzvN9tcPBcs0qQYpCxv3uEFHHtkvghcOWEIpV7JEd/Bfjdd3sCDWWM+R7
         r6FOlspQaHRrisWK1e+twzKQ7XZZKANFNlbK0286RYlUnvwdGfEzhNSVDTI17zfIqGmm
         KrucQ+dueNxgNKmX8JCQCbpNuYUOVIZaPlYYeS7I6Y+Z9OHrN1OyS3Y/z5dBHUdJc5p1
         Cep8VwYWi8D9YaPQkfCKDqhBrj2f+9zg4uQsez0iszVvofCtfws1nbpg8SPQHQT6KnKN
         eyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727805; x=1797332605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4aG/k2090aAx/HbCMQuG1wR2n9M/GO3Oa9hfDJrI7rw=;
        b=jEzYXeuF/PetjfDjPjF/uyXYzaUolBV7nMfcMUrbcIMOQFBedvjQm1p/spNcpJMspV
         GwxE5ggrh+168aRTf5ntk2Fb0HSTTMb6GryBKb7fXdBxa+h5/ALNNiXjpLWndTLkPQfK
         uNAj4cyFHatllGLNhSeT5qVwfOlAsHyGWNdZmET0qAAuUWuIc+lVy84xuenVzFQWZn5g
         8FHmOr6k2Yk7MXoYYZL4BgsYTp6PfAN5euqeEyFStzpVj03PMotGdo+mG9zUJIEQWsKk
         ar7woTqvWDf7sKFMETLpfTBzEDAEq3xMUI5aWtX//Z903DIcCZ+iknfo+54iOwYqJ1n1
         9K0A==
X-Gm-Message-State: APuU4Z+FgQslNpil1GyqRHyLk1tE+XnNrO4dWh4gWw9Vs1yXXeaYJU9W
	uisMEi1DJgcfUFfHrUkKFll+sOqHwjJCBs8F1ugNWA1LYRU2j0pOw4h1ca83qw==
X-Gm-Gg: AZFdTZfVrq2uzgcn7lZ9q9Hli814Ultr8gwO4JnbXZNBBgHLI3SMcgJoLGPSikaGNY5
	0DuhhrvQtZDudI6TYGdHhEGdaqibhG03yoLbswFozJLACEEytX3XSEoJI0JdBgmLCPfoocNYb5i
	RLajUVJ5xDt9d8m/iNpQVRX5xb3BlCKYc1XnNZYLUKwHRPlWxO7TgsNRIjXLbLI/AVDEdlan3A3
	K6WDrJyBzIbA10zqZoPrLpaF3OJbk/SKOufLJnHDLrlX5zgPwGfmKEMHWwUcQ/SI5kIDH2//O66
	Zsp1FEPcpgTMdQTpQ1iVwKbXQkgkAlReqwh1SoYDxXNKSPj00SL0hzVVmvSgueXkCMn7sX4SOhS
	Wnuu1v0DsokQa95bVwRTeVCPoak1OD+Avn4cUjsyPV4ke7RtdvbXl1Q3n0RQF+6gsbcUpjytwES
	KatYAbcxA3HBEUaBn/XM+r//5p5xfg/u18uBgMfQO1EJ3H2dWARzvg/L1OJfPIpRwwKBjJ8Fgh0
	ZwMdaBEIfjYb3IBHd5xNyQ0+ECmUQMY7ylgbGcx2+XVkQ98aL8ek+YLhvzCSThjF5RmpituTbTP
	1g6oS7BxgFFMqpSAG/aGXWiRLygYoOkfg3/Mm38oMg2XNLek7Q==
X-Received: by 2002:a05:600c:3b86:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc078e3cb6mr40258345e9.3.1796727805049;
        Tue, 08 Dec 2026 03:03:25 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f66461sm46230295e9.5.2026.12.08.03.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:03:23 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Harald Nordgren <haraldnordgren@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 2/2] status: reword message for a missing upstream branch
Date: Tue,  8 Dec 2026 12:03:16 +0100
Message-ID: <a1d428bd0e7ee5a0e69e1ce8c8293d2f638ea75a.1796726864.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796726864.git.gitter.spiros@gmail.com>
References: <20261119055726.774485-1-gitter.spiros@gmail.com> <cover.1796726864.git.gitter.spiros@gmail.com>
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

Clone an empty repository, make a commit and run "git status":

    $ git init --bare empty.git
    $ git clone empty.git work && cd work
    $ git commit --allow-empty -m initial
    $ git status
    On branch master
    Your branch is based on 'origin/master', but the upstream is gone.
      (use "git branch --unset-upstream" to fixup)

The upstream is not gone, it was never there: the remote is empty,
so origin/master has not been created yet. The advice is also not
what the user needs; "git push" creates origin/master and the
message goes away.

The message was added in f2e087395b (branch: report invalid tracking
branch as gone, 2013-08-26), assuming that a configured upstream that
cannot be resolved must have been deleted. But "git clone" of an empty
repository configures the upstream anyway, and Git has no way to tell
"deleted" from "not created yet".

Since we cannot tell the two cases apart, change the message for both,
including the "deleted" case that has been reported as "gone" since
2013, so that it is correct either way:

    Your branch is set up to track 'origin/master', which does not exist.
      (use "git push" to create it)
      (use "git branch --unset-upstream" to stop tracking it)

Only suggest "git push" when it would actually create the upstream,
that is when the push destination of the branch (what "@{push}"
resolves to) is the upstream itself. This is not the case, for
example, with push.default set to "nothing", or when pushing to a
different remote (branch.<name>.pushRemote or remote.pushDefault,
with push.default set to "upstream" too since the previous commit).
It is also not the case with push.default set to "matching": it
only pushes branches that already exist on the remote, so it would
not create the missing upstream. In all these cases only suggest
"git branch --unset-upstream".

push.default is not used when the remote has its own push refspec or
is a mirror, though, and then "git push" does create the upstream, so
suggest it even with push.default set to "matching".

"git checkout" prints the same message, so it changes too.

Leave the short "[gone]" label alone. It is untranslated in
"git status --porcelain" and in "%(upstream:track)" of
"git for-each-ref", where it is documented and scripts may parse
it. It is translated in "git status -sb" and "git branch -vv", but
under the C locale it still reads "gone", and recipes like
"git branch -vv | grep ': gone]'" are common. Rewording it can be
done separately.

Helped-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 remote.c                 |  49 ++++++++++--
 t/t6040-tracking-info.sh | 158 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 199 insertions(+), 8 deletions(-)

diff --git a/remote.c b/remote.c
index dfb82bf21a..e0c35b59df 100644
--- a/remote.c
+++ b/remote.c
@@ -2542,6 +2542,47 @@ static void format_branch_comparison(struct strbuf *sb,
 	}
 }
 
+/*
+ * Would a plain "git push" create the remote-tracking ref "upstream"?
+ *
+ * Only if "push_ref", what @{push} resolves to, is the upstream. That
+ * rules out push.default=nothing, push refspecs that do not include
+ * the branch, and pushes that go elsewhere, e.g. a mirror remote when
+ * the branch tracks a branch of a different name: @{push} does not
+ * resolve or names another ref.
+ *
+ * Even then, "matching" only updates branches that already exist on
+ * the remote, unless push refspecs or mirroring override it, as in
+ * branch_get_push_1().
+ */
+static bool push_creates(struct branch *branch, const char *push_ref,
+			 const char *upstream)
+{
+	struct remote *remote;
+
+	if (!push_ref || strcmp(push_ref, upstream))
+		return false;
+	remote = pushremote_get(pushremote_for_branch(branch, NULL));
+	if (remote && (remote->push.nr || remote->mirror))
+		return true;
+	return repo_config_values(the_repository)->push_default !=
+	       PUSH_DEFAULT_MATCHING;
+}
+
+static void format_missing_upstream(struct strbuf *sb, struct branch *branch,
+				    const char *name, const char *push_ref,
+				    const char *upstream)
+{
+	strbuf_addf(sb, _("Your branch is set up to track '%s', "
+			  "which does not exist.\n"), name);
+	if (!advice_enabled(ADVICE_STATUS_HINTS))
+		return;
+	if (push_creates(branch, push_ref, upstream))
+		strbuf_addstr(sb, _("  (use \"git push\" to create it)\n"));
+	strbuf_addstr(sb, _("  (use \"git branch --unset-upstream\" "
+			    "to stop tracking it)\n"));
+}
+
 /*
  * Return true when there is anything to report, otherwise false.
  */
@@ -2603,12 +2644,8 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 
 		if (cmp < 0) {
 			if (is_upstream) {
-				strbuf_addf(sb,
-					_("Your branch is based on '%s', but the upstream is gone.\n"),
-					short_ref);
-				if (advice_enabled(ADVICE_STATUS_HINTS))
-					strbuf_addstr(sb,
-						_("  (use \"git branch --unset-upstream\" to fixup)\n"));
+				format_missing_upstream(sb, branch, short_ref,
+							push_ref, full_ref);
 				reported = 1;
 			}
 			free(full_ref);
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index e95d420972..4752559280 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -96,7 +96,7 @@ test_expect_success 'checkout (upstream is gone)' '
 		cd test &&
 		git checkout b5
 	) >actual &&
-	test_grep "is based on .*, but the upstream is gone." actual
+	test_grep "set up to track .*, which does not exist." actual
 '
 
 test_expect_success 'checkout (up-to-date with upstream)' '
@@ -123,7 +123,161 @@ test_expect_success 'status (upstream is gone)' '
 		# reports nothing to commit
 		test_must_fail git commit --dry-run
 	) >actual &&
-	test_grep "is based on .*, but the upstream is gone." actual
+	test_grep "set up to track .*, which does not exist." actual
+'
+
+test_expect_success 'setup clone of an empty repository' '
+	git init --bare empty.git &&
+	git clone empty.git empty-clone &&
+	git -C empty-clone commit --allow-empty -m initial
+'
+
+test_expect_success 'status (upstream not yet pushed after empty clone)' '
+	cat >expect <<-EOF &&
+	On branch main
+	Your branch is set up to track ${SQ}origin/main${SQ}, which does not exist.
+	  (use "git push" to create it)
+	  (use "git branch --unset-upstream" to stop tracking it)
+
+	nothing to commit, working tree clean
+	EOF
+	git -C empty-clone status >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'checkout (upstream not yet pushed after empty clone)' '
+	test_when_finished "git -C empty-clone branch -D tmp" &&
+	cat >expect <<-EOF &&
+	Your branch is set up to track ${SQ}origin/main${SQ}, which does not exist.
+	  (use "git push" to create it)
+	  (use "git branch --unset-upstream" to stop tracking it)
+	EOF
+	git -C empty-clone checkout -b tmp &&
+	git -C empty-clone checkout main >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'status -s -b (upstream not yet pushed after empty clone)' '
+	echo "## main...origin/main [gone]" >expect &&
+	git -C empty-clone status -s -b >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'setup expected output without "git push" advice' '
+	cat >expect-no-push <<-EOF
+	On branch main
+	Your branch is set up to track ${SQ}origin/main${SQ}, which does not exist.
+	  (use "git branch --unset-upstream" to stop tracking it)
+
+	nothing to commit, working tree clean
+	EOF
+'
+
+test_expect_success 'status (missing upstream, push.default=nothing)' '
+	git -C empty-clone -c push.default=nothing status >actual &&
+	test_cmp expect-no-push actual
+'
+
+# "matching" only updates branches that already exist on the remote
+test_expect_success 'status (missing upstream, push.default=matching)' '
+	git -C empty-clone -c push.default=matching status >actual &&
+	test_cmp expect-no-push actual
+'
+
+# but push.default is not used with a push refspec or a mirror
+test_expect_success 'status (missing upstream, matching with push refspec)' '
+	git -C empty-clone -c push.default=matching \
+		-c remote.origin.push=refs/heads/main:refs/heads/main \
+		status >actual &&
+	test_grep "use \"git push\" to create it" actual
+'
+
+test_expect_success 'status (missing upstream, matching with mirror remote)' '
+	git -C empty-clone -c push.default=matching \
+		-c remote.origin.mirror=true \
+		status >actual &&
+	test_grep "use \"git push\" to create it" actual
+'
+
+test_expect_success 'status (missing upstream, mirror pushes to another name)' '
+	test_when_finished "git -C empty-clone config branch.main.merge refs/heads/main" &&
+	git -C empty-clone config branch.main.merge refs/heads/other &&
+	git -C empty-clone -c remote.origin.mirror=true status >actual &&
+	test_grep "track ${SQ}origin/other${SQ}, which does not exist" actual &&
+	test_grep ! "git push" actual
+'
+
+test_expect_success 'status (missing upstream, push refspecs without the branch)' '
+	git -C empty-clone -c remote.origin.push=refs/heads/next \
+		-c remote.origin.push=refs/heads/seen \
+		status >actual &&
+	test_cmp expect-no-push actual
+'
+
+test_expect_success 'status (missing upstream, pushRemote is another remote)' '
+	git init --bare fork.git &&
+	git -C empty-clone remote add fork ../fork.git &&
+	git -C empty-clone -c branch.main.pushRemote=fork status >actual &&
+	test_cmp expect-no-push actual
+'
+
+test_expect_success 'status (missing upstream, push.default=upstream with pushRemote)' '
+	test_must_fail git -C empty-clone -c push.default=upstream \
+		-c branch.main.pushRemote=fork push &&
+	git -C empty-clone -c push.default=upstream \
+		-c branch.main.pushRemote=fork status >actual &&
+	test_cmp expect-no-push actual
+'
+
+test_expect_success 'status (missing upstream, advice.statusHints=false)' '
+	cat >expect <<-EOF &&
+	On branch main
+	Your branch is set up to track ${SQ}origin/main${SQ}, which does not exist.
+
+	nothing to commit, working tree clean
+	EOF
+	git -C empty-clone -c advice.statusHints=false status >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'setup upstream deleted on the remote and pruned' '
+	git init --bare pruned.git &&
+	git clone pruned.git pruned-clone &&
+	(
+		cd pruned-clone &&
+		git commit --allow-empty -m initial &&
+		git push origin main &&
+		git checkout -b topic &&
+		git push -u origin topic
+	) &&
+	git -C pruned.git branch -D topic &&
+	git -C pruned-clone fetch --prune
+'
+
+test_expect_success 'status (upstream deleted on the remote and pruned)' '
+	cat >expect <<-EOF &&
+	On branch topic
+	Your branch is set up to track ${SQ}origin/topic${SQ}, which does not exist.
+	  (use "git push" to create it)
+	  (use "git branch --unset-upstream" to stop tracking it)
+
+	nothing to commit, working tree clean
+	EOF
+	git -C pruned-clone status >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'short formats still show "gone" for a deleted upstream' '
+	echo "## topic...origin/topic [gone]" >expect &&
+	git -C pruned-clone status -s -b >actual &&
+	test_cmp expect actual &&
+	git -C pruned-clone branch -vv >actual &&
+	test_grep "^\* topic .* \[origin/topic: gone\] initial$" actual &&
+	echo "topic [gone]" >expect &&
+	git -C pruned-clone for-each-ref \
+		--format="%(refname:short) %(upstream:track)" \
+		refs/heads/topic >actual &&
+	test_cmp expect actual
 '
 
 test_expect_success 'status (up-to-date with upstream)' '
-- 
2.53.0

