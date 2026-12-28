Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479214;
	b=XNdwmq1LBaEDauLCHFKEVyNfbBPnUCGIkveG9fLqJMQdaPgxPWq+Je2Dm4c6VHJLUsh4
	 g+qstKiy29044ZgrH5VTJZWAkwGVuzFJ9bQNvsYqKJawZKOvuSB3elmiacuxKdYmSNoLJ
	 Ed4yO7e9bVizYUwhYwaG7Fe1Yc/KFxrih/4dDUwtsmEvgsS7NOsnrtrBsSd1R26g3TYIJ
	 v00wZwZ0JyNqB0kMFuv5ABC1zMlofn20zDaXLi4a/8cX0W15o/LIV7A3ixAE4vDEvE0pB
	 RlDh2spFTTLnAulRmEztMW0mSyl8FR5bHfyuGU98pHeBdIrglpd1CNuzmDUZzCVnpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=AeYGJ4yetFHAKAWhcyqAn5Ito81uH6xTVywZ0EjBEZo=;
	b=EdtyzEgpkjJz0bUs5Lhx9Jqnfmb3bxueaxbZUUrd+4jMzMAqZJydD7JfKCVdOIHuvzYx
	 A3/6MWkiW/Ck5X0J/kDMulyYyc/3wGz/H7Z9uRywYwoCiMRpsselhb0GhTXa/7neP/eqd
	 zXRNOedDApBjAP0TBfMxdkYWblcI9hx6sodzCrbc3TIBkVWeyXPxw++HbYVEiHXig0YIg
	 NHiznLf+TqZPUGRPdphqUKGPDRveJRBBgVudRI9LFsuIKsaRSLVJY1tcBs5odCIWpWZl3
	 OCEp7GTj9mPhoTqSJhUe7HS17glMYT6t2TvesE1x7dZgBi1pxm8BmoEu30o03FPGoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gGlWh/5f";
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A95606A683
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A95606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGlWh/5f
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5608e3fb864so64039891cf.3
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479213; x=1799084013; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AeYGJ4yetFHAKAWhcyqAn5Ito81uH6xTVywZ0EjBEZo=;
        b=gGlWh/5fPfr2dyoPM7KmBk5s8dQ0v/4WWeMpcw/5fw+pkjLJ6INAKnSJ8QDG09RVid
         /h2ZqCkTVLdaB+sIa9PFOa5LEzYpOLEPRK3DKIlLdfEBU7b59+0XHXw9Uz9QaoCdo1K4
         AhSwFZ5kSA+0rjHBDWfB9b0Ss6eMWBmEA+kxWqjzDZv3ZjpmIePqqf24qKM2Hc2ZO66J
         6Zc/COgU7S6OhS5dJzc6KlXpC8gjwYvBLOn1oDkfMEYDyJfG5C1yJGpb3HaLANPxarkc
         eth6Afe4BKr0Qh3Xv7CKo1OcnKR00dOYJuIlmD5fH3FVRPUP8dUKa7DN7/Zrc9s/08//
         ierg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479213; x=1799084013;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AeYGJ4yetFHAKAWhcyqAn5Ito81uH6xTVywZ0EjBEZo=;
        b=j3vUHGhO09Vhlux/aXFbFx6jc1ICI1ylrcr6qxySkO/FVhR643ZVa91i07W9P2dYX1
         FZioAuDy9snYtQcu0iTOAq5JZr01JBsTQzrmmYxYCf6jfIyiKj04aS4Vt0IKapgV4nAa
         pAZt87f1TPwjsyeeu6laF3Rqn36sEG5LUUe5AITbRW4W1QRJtCeFjj61IbVwOlRo+Kw1
         B1M6PrFVhnblXC/onCmqZ4Qe6CNeWXLwuEwNl2yBZSQpb2quSXmGNjZoL6iYvdTtDFtn
         3Ky0V7w5u4Yl1l8bBB7GOBboRTn8nuYUpgHoyf533xif3sqSzKu4cIDNf5E4eCD5IOWU
         9U/g==
X-Gm-Message-State: AB4q+uGPI18H/XDFYZ1FNmHyFYPCUIcMEA30EvUlIszqsB72J0Xoo2V3
	b9KAc7O6bybE6rbnxDhk1K/nKcUGvHcaDJT3lOa735OmrMBbMx14ZleCzsCazO3h
X-Gm-Gg: AZFdTZe7xwML32czNJJjQx/KLkbFN3+UCmjAc2e2uYlcb2PRJfsNcAGqI6d/TnAor+k
	d/JItgYouJhOuVt6c/hUld5FmdDAqNOLPvoVgrlMIyogl52QCjcLqZaoonYUogEcGNbbdAvZTFZ
	/APWd+EPgbXYTU1nJCfzUuLjcMkKRoxQDw5bv77rmoQ/en2OmdpCBKmofQ/pmisBb7Ur3oLS8Dz
	zJrtqtcVHtA+SOvF9yv5H/zt+PokMVwJSzTiHhW7LSGLLJfhNZR+bocvOtMK4DjKj/i3Jott6rG
	KvcWYkBHvmgPqO6Yl4dwdU1quSAX7KXXol612EZyiatwP0Gx0K/Bi+/EECg1tRl0ny8uQpYb5zY
	iXr8mvR62Bb5bTvrgupYq7S2QCDfm7B8ntXN+KswISQeVvWkE3JQ7hjmvj73pQAbfBcvyTvwTO7
	lClKhqJmQVSRHAix0s6eIprgay+yC7AGgPALPGJGY/QuSfc8IfmjUNQHlc74DgmX3jHKatdSQQ9
	3NpdZ18jAhAvHgwxlW86h9iL0GevksNBH5JkIEl699qzybTuNHSIEXAwYZjeHlruYmdlS66snYI
	3GPQggqAtnzJny7TNqDE6SFSsQMFcB8MxXQPXH6eTCFmfFf2FmccQA==
X-Received: by 2002:ac8:5d90:0:b0:55e:6eed:6a59 with SMTP id d75a77b69052e-5622a081ae9mr185606271cf.14.1798479212625;
        Mon, 28 Dec 2026 09:33:32 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56095404e03sm149283961cf.4.2026.12.28.09.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:31 -0800 (PST)
Message-Id: <2ec5dce88645216fca11db0d95573c12bbc48a7e.1798479203.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:22 +0000
Subject: [PATCH v3 6/7] push: name the branch to pull from when it is not the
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
    Phillip Wood <phillip.wood123@gmail.com>,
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
index 83359f1408..fea9a471ab 100644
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
@@ -317,6 +318,12 @@ static const char message_advice_pull_before_push[] =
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
@@ -344,11 +351,35 @@ static const char message_advice_ref_needs_update[] =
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
+		tracking = remote_tracking_refname(remote, branch->refname);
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
@@ -392,6 +423,7 @@ static int push_with_options(struct transport *transport, struct refspec *rs,
 	int err;
 	unsigned int reject_reasons;
 	char *anon_url = transport_anonymize_url(transport->url);
+	struct remote *remote = transport->remote;
 
 	transport_set_verbosity(transport, verbosity, progress);
 	transport->family = family;
@@ -426,7 +458,7 @@ static int push_with_options(struct transport *transport, struct refspec *rs,
 		return 0;
 
 	if (reject_reasons & REJECT_NON_FF_HEAD) {
-		advise_pull_before_push();
+		advise_pull_before_push(remote);
 	} else if (reject_reasons & REJECT_NON_FF_OTHER) {
 		advise_checkout_pull_push();
 	} else if (reject_reasons & REJECT_ALREADY_EXISTS) {
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index fdd8a4dcf6..88ebc28a13 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -908,6 +908,64 @@ test_expect_success 'status.compareBranches after someone else rewrote the push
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

