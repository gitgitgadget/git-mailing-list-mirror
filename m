Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980323;
	b=bW40/tG6UskiZEgoA6Nxz4Ndk7eziyOxle1UYAHpeERL83phub+nyOgom2KUxer6w+E6
	 vZths7/bEjTLiB86tAjeLgZbDIR/GxWlr5BzVZVU4k2AUUq1My/DldxV/LPhdMVhMDPTK
	 5ZuB2UT1metiKy2fLqUsfi+RUWaxSB4/W4H0bGFqLODi3+lodbozQSEJpUo5O8KDwQj9L
	 Bf/ZXlMl3kLuKUnQ60l3EBZUKAzx4xAIoMHYKeIElQZ+7i9hpTVWutg3Oe7qwOaeimjmu
	 PuEjlEOzKx25qe85tvmZASczJbqU6kAz3dsiqYB85okfEJ6rRymvdaGryuHbItW9W6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=gVtH3tAzJGsrLMc25nLQWQiDORXJ2pdIGUdfWDGPixI=;
	b=r5hGFipYoxSK19uUAyGXBoTohmAakvmDZdgVJ2zPYno/Us9jt0WuRZVCB3xCa2u5zCYT
	 Th8w3arpvERddhQEiSYPFyZBc0jpfpcfFp6wE1Y849AxYcyVlasirtv3EoFjhmulGqJOr
	 HSc6y9X8QjFGXBf/qZ1FkfdPY3EzPLuLffVaye5WiraRX2aKvPw+K2HFPyjNziT7C9TGi
	 W/4nSijtrgP7xEoRQls22NilG2VAkItDRdMJ6oXeBZSW760JB7vCCesmn4eO+7L5ocFhQ
	 zXjG9K5z+JHpwmUn8NpaKMJ8bT11593R5Y3AH420Yu7eA1qy7aRgnLIZ2hfSZJgpPaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P1O/lO8C";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230DC606A683
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1O/lO8C
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5361e313e63so13036951cf.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980322; x=1798585122; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gVtH3tAzJGsrLMc25nLQWQiDORXJ2pdIGUdfWDGPixI=;
        b=P1O/lO8CWq6hrcIZ5+agKlcbtTmCpKSG7rUxEkuFKz4QGXQv0SDOt5zSxOCjzY+70T
         GsFuy3xj73qqKhWH59WM9QKaAU/bRbcorYpS+9jndxnKLuavg0lrznyFORuuWEhEP7gd
         /9C/9UuZJgix0ZFq5Jy/dzkL9Bxcx/8MbHdqZJpe6Sz6Qt0Y5bchJITJRn6dsm2yIh8K
         7gTI8ER+cWRMpHzAD2QYRnt+Bu99pVA2DWN3tL+H4a02Ijb0Px48Z8g0+p75cJKma4BQ
         CrBFv/PGyUI9PfjFKAVJS2WaUPMH2UIakKws8QZy4sfTZIQnDyV7qNIjdCBKbeW2vi7M
         +nzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980322; x=1798585122;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gVtH3tAzJGsrLMc25nLQWQiDORXJ2pdIGUdfWDGPixI=;
        b=rO0q4gQ946d4UPWKIz7OxrlcrUyKUOZH1YCyAHUilheOLzJ2sjVeEZdgLxnCXoF5PH
         GtjGc3KSbC9ykE22E3lUbVCBYe6df9OEWV3qRv5npLOib1xj+TTuFhyIJSRac6FyQ7HF
         Xa0Pxc2nMSWalAdoOo85Ur6FA1+Kd9MeS9MBlIx4LiDYsSWKoYekn7Y1c8u5NFmeJLCK
         Cr0P991RXN4IK6UKrUq1FVRiwIbu777++TjwIFQTd4qer1FIbKzQf3lvmRjy77sKrS97
         Sl7oebIOgJgigDgMaT7ZQ8fn97unDPLtI7J6qrLoQV3lh9JZiJ3LJUSsktjTP3T+xPuq
         W/cg==
X-Gm-Message-State: AB4q+uFNmnd26lX1neLEgtcIOYnszYUc1GAfVzmv1tYHf634k6DOIXx1
	9mIquDbGBBh2eARUePoQ0bbUOCc/jFuSR8PaZ2cxDXp7fFojGQyC6AsDV9vQ/g==
X-Gm-Gg: AZFdTZc9lmVh+WNh6R4mfQm677Pze9k/UFxkUb0lZ6tOhaIzIfVaXSBqfhBxlkoIbq+
	axTDpP7uTVudUVzdmFCgjVD+Ul7DplU/RjFSIJFYZMCg6EkKe9HQqF06SK3wZVFEoBarSjQ4qLT
	5J8udXAFjQE2as+vOSDbuSrNYOFibHzaXuebphYb08NQzCCQxb1BiRkwV2sLFeTIIr9Pnbm365j
	QdvF1z06WvdU98jGzGPW+zMBTk6Sfw1+24spDwut+fA3MIm7zBIshH69fjNgrbY1+GxlBcqIcd7
	Mje696w0dMDMZn3Beut1JsTPCF2QtjVGTwn9BRuAzssLyPk0U8sLBjgNzPFjdhpCb4RqHyEHgYv
	gwWjEd91RSW2JgP5KzarKCpJM3g26MgA2r4HPU4B+sQAq4b7WlBYXlV/+0inGP/PcUkguqykr/m
	u5VABSjFrCVCC82WpNazuQw918mLCXffS8Y01JR+h98Q1omES2qB76adp3K+YpG3RJ0amet5AQf
	K1K7bWf+r/zttsT/PB6iTPJMSem/XTwBTysdZPp1rclh5qFn9/HELdrig/pI5ZVA3dyU5k7vqPf
	p1yvm6HNJ0xqarY0IEYYkcm/VhGpVKNKCSmo1M3FaP2y9uTs52Up7Q==
X-Received: by 2002:a05:622a:356:b0:560:757a:55d2 with SMTP id d75a77b69052e-5608f3beb54mr67902201cf.10.1797980322003;
        Tue, 22 Dec 2026 14:58:42 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a698462sm103229641cf.29.2026.12.22.14.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:41 -0800 (PST)
Message-Id: <ba9286377c3ce5d1bd47470e603fa839a3927705.1797980313.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:31 +0000
Subject: [PATCH v2 5/7] push: name the branch to pull from when it is not the
 upstream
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

When someone else pushed to the branch you push to, such as a topic
branch on your fork, "git push" is rejected with a hint to run
"git pull" first. If that branch is not your upstream, the pull merges
the upstream and leaves the push branch diverged, so the push is
rejected again.

Name the branch that diverged and suggest pulling from it:

  hint: Updates were rejected because 'origin/topic' has diverged
  hint: from your current branch. Use 'git pull origin topic'
  hint: to integrate the remote changes.
  hint: See the 'Note about fast-forwards' in 'git push --help' for details.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/push.c           | 38 +++++++++++++++++++++++---
 t/t6040-tracking-info.sh | 58 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 93 insertions(+), 3 deletions(-)

diff --git a/builtin/push.c b/builtin/push.c
index 2377b5af55..bc0ed04a1e 100644
--- a/builtin/push.c
+++ b/builtin/push.c
@@ -12,6 +12,7 @@
 #include "environment.h"
 #include "gettext.h"
 #include "hex.h"
+#include "refs.h"
 #include "refspec.h"
 #include "run-command.h"
 #include "remote.h"
@@ -295,6 +296,12 @@ static const char message_advice_pull_before_push[] =
 	   "use 'git pull' before pushing again.\n"
 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
 
+static const char message_advice_pull_from_branch_before_push[] =
+	N_("Updates were rejected because '%s' has diverged\n"
+	   "from your current branch. Use 'git pull %s %s'\n"
+	   "to integrate the remote changes.\n"
+	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
+
 static const char message_advice_checkout_pull_push[] =
 	N_("Updates were rejected because a pushed branch tip is behind its remote\n"
 	   "counterpart. If you want to integrate the remote changes, use 'git pull'\n"
@@ -322,11 +329,35 @@ static const char message_advice_ref_needs_update[] =
 	   "remote changes, use 'git pull' before pushing again.\n"
 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
 
-static void advise_pull_before_push(void)
+static void advise_pull_before_push(struct remote *push_remote)
 {
+	struct branch *branch = branch_get(NULL);
+	struct remote *remote = NULL;
+	const char *upstream = NULL;
+	char *tracking = NULL;
+	char *tracking_name = NULL;
+
 	if (!advice_enabled(ADVICE_PUSH_NON_FF_CURRENT) || !advice_enabled(ADVICE_PUSH_UPDATE_REJECTED))
 		return;
-	advise(_(message_advice_pull_before_push));
+
+	if (branch) {
+		remote = repo_remote_for_push_tracking(the_repository,
+						       push_remote);
+		tracking = apply_refspecs(&remote->fetch, branch->refname);
+		upstream = branch_get_upstream(branch, NULL);
+	}
+	if (tracking)
+		tracking_name = refs_shorten_unambiguous_ref(
+			get_main_ref_store(the_repository), tracking, 0);
+
+	if (tracking && (!upstream || strcmp(tracking, upstream)))
+		advise(_(message_advice_pull_from_branch_before_push),
+		       tracking_name, remote->name, branch->name);
+	else
+		advise(_(message_advice_pull_before_push));
+
+	free(tracking_name);
+	free(tracking);
 }
 
 static void advise_checkout_pull_push(void)
@@ -370,6 +401,7 @@ static int push_with_options(struct transport *transport, struct refspec *rs,
 	int err;
 	unsigned int reject_reasons;
 	char *anon_url = transport_anonymize_url(transport->url);
+	struct remote *remote = transport->remote;
 
 	transport_set_verbosity(transport, verbosity, progress);
 	transport->family = family;
@@ -404,7 +436,7 @@ static int push_with_options(struct transport *transport, struct refspec *rs,
 		return 0;
 
 	if (reject_reasons & REJECT_NON_FF_HEAD) {
-		advise_pull_before_push();
+		advise_pull_before_push(remote);
 	} else if (reject_reasons & REJECT_NON_FF_OTHER) {
 		advise_checkout_pull_push();
 	} else if (reject_reasons & REJECT_ALREADY_EXISTS) {
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index e7dcc1dc4b..8458a87527 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -809,6 +809,64 @@ test_expect_success 'status.compareBranches after a clean rebase of the push bra
 	test_cmp expect actual
 '
 
+test_expect_success 'push to a push branch someone else updated suggests pulling from it' '
+	(
+		cd test &&
+		git checkout -b feature20 origin/main &&
+		advance work20 &&
+		git push origin feature20
+	) &&
+	git checkout feature20 &&
+	advance other20 &&
+	git checkout - &&
+	(
+		cd test &&
+		advance mine20 &&
+		git fetch &&
+		test_must_fail git push origin feature20 2>../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature20 -> feature20 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because ${SQ}origin/feature20${SQ} has diverged
+	hint: from your current branch. Use ${SQ}git pull origin feature20${SQ}
+	hint: to integrate the remote changes.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'push to the upstream branch' '
+	(
+		cd test &&
+		git checkout -b feature21 origin/main &&
+		advance work21 &&
+		git push -u origin feature21
+	) &&
+	git checkout feature21 &&
+	advance other21 &&
+	git checkout - &&
+	(
+		cd test &&
+		advance mine21 &&
+		git fetch &&
+		test_must_fail git push 2>../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature21 -> feature21 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because the tip of your current branch is behind
+	hint: its remote counterpart. If you want to integrate the remote changes,
+	hint: use ${SQ}git pull${SQ} before pushing again.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect actual
+'
+
 test_expect_success 'push of another branch to the name of the current branch' '
 	(
 		cd test &&
-- 
gitgitgadget

