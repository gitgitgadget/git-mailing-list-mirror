Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727805;
	b=OvFpiZ59lPEitupzsxoMr+uVHYoErM4ZSm9A8ilhdwXLSA8LQQ3mPrOp63nqF/DqgWNc
	 k89AvZ1YmiFcnecEGC7/0c9+vqC9twKOV5dika2ML8vEaP2sCtlsGbXF8H0hriFDMgsSn
	 /1YkaOxVLziIlufAkakI13EdKvPBG7+WCxQm2lyVPgcozXDuYIDgSzxvfYyD+Yi/SZGYw
	 9qzR/yBaZ3nfwqKxIqLLYSgR0IX3kbKHiIzhNjojY5nbLgNEjlXYLcB5XmcUkU5rslpWS
	 XCw9i4v0IhXTs6+YXH79gf6Rm6PXnzJUc07yV7L8zzfFmaVrkeZiBeZs8w0fZWMQZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=31AvdiKTuRpnXDrvu2thmoG7rWfJ8G/IgWVHdbfATbA=;
	b=EGT5K91ZG7pQHcdOEPsNQmKxDlzgI8f/kHjhAmrQTJRiSd8DfaIa3EN8ZywdPjDIVvv4
	 OewzybBYTgaZ/s48PERe8DTlNyPy+jUgHfLciPMmykjPbx9lxEO9o/YoD1nbI3S1eFDma
	 6R5pC0sYzYX64qKKYN9hualhTXAHRoSrnAQN24G0hqY0DXPHZCeaJnakgF82yoopkVT9L
	 kUydVgBdkLxWWJdYmLSxHNEU0LrZ3y/S+7p5Bg/F3C6FaAFcr6RwM8b7KxoVC3wvk+HiT
	 QqXxaoDqkONJpMozH9mSSC6tTSxoTxws1j1FnpmelXDxNViGfokcR+NBKRfDERwhCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLl8fUlV;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F4C606A338
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F4C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLl8fUlV
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5984825e9.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727803; x=1797332603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31AvdiKTuRpnXDrvu2thmoG7rWfJ8G/IgWVHdbfATbA=;
        b=QLl8fUlVDE8GoK1USGEL9klbPrmR5x0ExCgt58JXLa0zDdyWvLXhtRhICPwQA0bLfk
         bk4Q2k/StCUlL5tOCx6oJFNw3DoiJuOq7Sbzm3QvmvwFtPmYy1AFvZ686hDhKjetymgr
         ZoVGK55SUQfd3ulWjFDOOLW063AMHTOArD7LkY1DjCWdn80SnP0XP9Smtavrl4WgNkd0
         MY0Bhl4mpIh4w02T0aKM8mu6iPH7t/gw9PXi7XrtVxwCEC0rUqQhpBNtWoo/6i8Lu1/s
         sEixNSmNX5hDv+YoLlc/cAWEWBkM1rssCFuVmqFLL60guFFbKYHXlTakNb+MZWDTYQKd
         dp2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727803; x=1797332603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31AvdiKTuRpnXDrvu2thmoG7rWfJ8G/IgWVHdbfATbA=;
        b=h8zrFV4iQdofdj+g2skLgTlvg0kN5U2r0q+m1aQjF2il3n0FPVB8lKr8MmbbKEFASd
         H/gPK6pxAZFSyweEr6ciZadd6/ivzhWcSCBZUn5rdcNctEweL1n622IoH6U2tBsoK5Vn
         csH3M99Y2MnrukYggZqdCAtIGpQJHX80IGcLb7IxtM8JXMKZIvQU742dV50Bj9H8ioyI
         bnZEIm1fKmB6K9p1g8jXPkuk3geP1mo8lJSDTmLZ60NYG59zg5QRtZd0/bfOfRq957yW
         xhm7II26y5Bsv4JFtdAH7nWYadyOCrpyxZNeiFQKzJvok1VM67lbPYH1Ep1GCzO/u+1u
         Tmkw==
X-Gm-Message-State: APuU4Z8AU8yLq4+HeASlCvnXFXcprlZ8D6tBjMHJNYnxzpgRNLOPrxXv
	rg/kiQEEa4wS/pts/j+a+Lojp9L3aSWOaGVJ7BNzOGe4lCmoavMPgVUagyw0qQ==
X-Gm-Gg: AZFdTZcJrqSRmitRDdHAEnNWxPSq/VMGuKsf1rmUB3/0KksaBQPAAYM8FiXLiOfExBJ
	XE9z3mzxGzSdXpGvMRM6XpK2S/D/PWOlBgYiulvnCzZblZBMzETS5aTsnymg2YeDP6q5leTTaGX
	cmBE+VM6CO8M1WqzOwAyvyFm0rEwULz40x7iyOcu4TnlLU1I+euP/+oOsjTNw3MyG9uEyMvKtki
	nYC/7c/11vvZQFtkwR4/VKcVUlxuUJ45CcQFGzCVWfHLiKqE/YzYxXIRhN98f3018IoXPrW5J9E
	TDnZLm9XwwCikLBGYJ3wp8YPrUhA8RBJZPNjHp14EsB2Bi1ITQC6gNEu9ORF3S+xoppv8xwAPUE
	8LTn9dUXImH0tZBfohmcSDJ1GPFfIoHMKgaDY/mdIW+2EetVGB63LNknmmMVC8FHdgotLaw6TVz
	lqHmJCOF6jnqMqVD9RCIXXz9nzmxEmZlAiqhH3oadt5pqzOWKKerGwFg/drvJdu+8fvm49p0C8z
	BxFySXyDGMrKPXKOxrfIXqYHGCZGu7hzRW73X5RWbYGvjJ2z+Tze+yC4LBS7QuCVZV9zoIWRZJG
	ENIRctcLWn4V0oyDy3tBV+lfc6KKkk3K1QKAYEXcwZ173wsGgA==
X-Received: by 2002:a05:600d:8:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc07c424c2mr27893195e9.15.1796727803228;
        Tue, 08 Dec 2026 03:03:23 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f66461sm46230295e9.5.2026.12.08.03.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:03:22 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Harald Nordgren <haraldnordgren@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 1/2] remote: reject "upstream" @{push} to another remote
Date: Tue,  8 Dec 2026 12:03:15 +0100
Message-ID: <fa8273a746626e3f2366d0c5c8c3d719b462e0e0.1796726864.git.gitter.spiros@gmail.com>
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

With push.default set to "upstream", a branch whose push remote
(branch.<name>.pushRemote or remote.pushDefault) is not the remote it
is fetched from cannot be pushed with a plain "git push", which dies
with "You are pushing to remote '<remote>', which is not the upstream
of your current branch '<branch>', without telling me what to push...".
@{push} for that branch still resolves to the upstream, though.

"git push" checks the remote in setup_default_push_refspecs(), but the
"upstream" case of branch_get_push_1() does not look at it at all.

Make @{push} follow "git push" and fail when the push remote is not the
remote of the branch. The "simple" case has compared the two remotes
since eb26c3a044 (remote: resolve "simple" @{push} when pushing to
another remote, 2026-10-31).

The users of @{push}, "git rev-parse", "%(push)" in "git for-each-ref"
and the comparison requested by status.compareBranches, already handle
the error, as they do with push.default set to "nothing". Until now
they showed a branch that "git push" would never update.

t1514 had no test for push.default set to "upstream"; add one for the
usual case and one for a different push remote.

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 remote.c                  |  5 +++++
 t/t1514-rev-parse-push.sh | 11 +++++++++++
 2 files changed, 16 insertions(+)

diff --git a/remote.c b/remote.c
index ba377efae8..dfb82bf21a 100644
--- a/remote.c
+++ b/remote.c
@@ -2109,6 +2109,11 @@ static char *branch_get_push_1(struct repository *repo,
 		return tracking_for_push_dest(repo, remote, branch->refname, err);
 
 	case PUSH_DEFAULT_UPSTREAM:
+		if (strcmp(remote->name,
+			   remotes_remote_for_branch(remote_state, branch, NULL)))
+			return error_buf(err,
+					 _("remote '%s' is not the upstream of branch '%s' (push.default is 'upstream')"),
+					 remote->name, branch->name);
 		return xstrdup_or_null(branch_get_upstream(branch, err));
 
 	case PUSH_DEFAULT_UNSPECIFIED:
diff --git a/t/t1514-rev-parse-push.sh b/t/t1514-rev-parse-push.sh
index dc2df7eb80..65ff993718 100755
--- a/t/t1514-rev-parse-push.sh
+++ b/t/t1514-rev-parse-push.sh
@@ -44,6 +44,17 @@ test_expect_success '@{push} with default=simple fails when upstream has a diffe
 	test_must_fail git rev-parse topic@{push}
 '
 
+test_expect_success '@{push} with default=upstream' '
+	test_config push.default upstream &&
+	resolve topic@{push} refs/remotes/origin/main
+'
+
+test_expect_success '@{push} with default=upstream fails when pushing to another remote' '
+	test_config push.default upstream &&
+	test_config branch.topic.pushremote other &&
+	test_must_fail git rev-parse topic@{push}
+'
+
 test_expect_success '@{push} with default=current' '
 	test_config push.default current &&
 	resolve topic@{push} refs/remotes/origin/topic
-- 
2.53.0

