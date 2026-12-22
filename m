Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980321;
	b=UajDsZ8OkDDk7Lc1PeRML4tw5MIFxG8vZ80Ef5uPFL6VbJ74AHHf58L1QIhItheRg8MN
	 farirwzCXrfA53uKl5gWfAXJ9lh8ROFny7HWB2Nw0w+2yCrpW7aHXvmnP4MxsBB3qf1RG
	 Gbh18wbN3LsyQtvGVs0UOfxjalhwcdEubV1S/nsJ8eF6PMhH9ER0nbqBHz6pF3sJvq1Vv
	 Z4sGQILSFb8PLB5/Q8UQS6TTNk0mmDK9kHD5KohwbT5K40jx39bYqFLDohLeAkyUPoWiV
	 ILVkK/90abEmhpTayRTybbpth1cB2Y50/QpCCJ6ByfFJOjueH2TZdOZK4BHMHgMgpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=47E1cLW06NejAoUTELkD+nmGSrTtkPO1/ldMKGmIEJQ=;
	b=vnQxR45StQD/FpFE02Pz1eo2P+RUErTSKvUhOgn52C7FUpHv63hdFBXUnWqKMXOH+I94
	 NUW0uLPvaaxSAyIAcQ1HVxbq7xG5qt91rCAcMIm8ed/IOGLo3Gc+t2MFHmplnBzoBt8wK
	 vUMqKjN4jbPlt3baWiByB9KunHq2GeDYiG35oaoI5kyp/4DXvuL8oUGDhtGu5eB0Sly6F
	 cHE/YkG3H10iOAzgDaL2pAU0XyA5SvwVApVZIjHXdrDsiuclEAYGaz9V+xO225d/pz1hs
	 7+OhWDDzF5JGdpgohX7iKXB97QKxGBG1QqRate9hr1wieBKrHhWXqTMx7oVM06VU2fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8FKkYK4;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C42606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C42606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8FKkYK4
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5602618c178so12170671cf.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980320; x=1798585120; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=47E1cLW06NejAoUTELkD+nmGSrTtkPO1/ldMKGmIEJQ=;
        b=y8FKkYK40yHKMRDq4svgvWKSx0TZ5OZEAp7qJcJ/NzRKQ6/7uZLgdhWVh9fUdY7YeV
         YpxP/nLCiFrIz6uyW8tLGOxSeCLBZ2NfHbO9nsCey5Pr5ktAslVdxQlchhh+QTV/c0M+
         OpBlbCNfwrzpR3LgzVEKwofRShSVyAPygtqZoplms0jlhIb562o3X+JVYtZMKa36oYXG
         x0J8Ry7672TLPG4wKCAVSGziKhORYuJ8L1wNLqJZRsSfIR8GXeInFMzirJ8Rab85e10Z
         uta+jsfqG2avX7bLWy35AM+/FCrvnc1obKw7X8xqEDQexl/sBo39b0GcYGUHVis1wiGg
         RbHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980320; x=1798585120;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47E1cLW06NejAoUTELkD+nmGSrTtkPO1/ldMKGmIEJQ=;
        b=F+HVpox+qnt5zwo5eCAVX72JzdJDb+NyF89tXW6OGKT/j98Mo9K9GICL80qnk268Jb
         VicufPWJBkoHgHEHPA7URGu6a/GZYQqxsYGYYBtj8m5rM73kS20ODjwB+wi5F6K6QM+F
         s36TuIsVa+oOwKLLfdNWAeuFcAMa/8QUC8csHlQx4ip3QKEJ3PmS7mlFOYoYo+ZFGkMj
         SWF/nivz8vbOKF3wCv6TpvKX+YFLDQW8nFYVz1A3w77qOhUPq6hBqN3/eaXdBvhKXlwx
         tgiqN8D3CfRF90YbC7X0TVsKJFBhAEmkaf/a/qvdUhI2jAfoc7MSrquk2rJFyWtsHcOa
         wCoQ==
X-Gm-Message-State: AB4q+uF4Vsqre3JtT94jQC8ojXA2rpNHRnzQ7lufOT+SkV44g/rxILkN
	AZ1mUXoBDrJUB9k1LMWIhPl4kfN2lVpRsQ6BWRuiZki+LPfJBoHTC00wBWsTaA==
X-Gm-Gg: AZFdTZefoWJtc+ijCBeSXyzqn08MhFCSf+EjMOmBk64f28wk0AkKiInXw9lUaEPXIKL
	zoLtnFKeKSwbC/QMCTlpjHRXLHiFbqzEVnGpAlqajj2r5SweCM45CT3/yBB7nK9YR9k/SDcurig
	Sd0gaD99xowjLsbaQ1W6NwL1Nh4I3jBpPNIqnsp+dDCFjkhNgNTFMWVHSZWcGZea6Mr+PSmd9ju
	YkNhGL8UXp5zUX4HNgyeEza6tiBJimFUG/sqF8nnDbW844uo6bY5VPU6+YVrvAU5pTgBisLFvOl
	+91itCz7LvY2NTJWU0VZpCQJGzJFwEd6MJUObe3FVKSoNEUBWMZ5uJ+BgrVC4gT0bfoeFi7lHV9
	gbMdW4DHaaNyPmng2ozQ8MEdccuifGY5qGoydt3JOwLbIZ+eELrqf/XiyGKZYWYT9A9Ifzqwu1U
	oMgQc5nTKusGRtVst+ynm4ujW09H/wHoYgp56qg9vIsj8/lIjlZSLMllWucpTECluO0km8KdICS
	lcBDEj16pIiivRHlt+i3Eiq9R4PAqpB6KTuUDCZUTI+yVeSZxGrC3HRQ/DRIqvuJokEcd/a+xyw
	EWmMRHEF4pKTlwbD4RHDW8Xma+rH5kVd75/F8C3aqXed67Q1cpEbkkyDGCcZuVs5K8sVnOpZlzU
	=
X-Received: by 2002:a05:622a:313:b0:560:7e35:a144 with SMTP id d75a77b69052e-5608f4fc5bbmr73044531cf.32.1797980319828;
        Tue, 22 Dec 2026 14:58:39 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560813f7c3csm60019911cf.28.2026.12.22.14.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:38 -0800 (PST)
Message-Id: <e910b9e8682e300c31383612cfd38e0117c0414b.1797980313.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:29 +0000
Subject: [PATCH v2 3/7] status: suggest a force push after a clean rebase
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
"git status" says the branch was rebased cleanly but gives no hint on
how to publish it. A plain "git push" is rejected, so suggest a force
push:

  Your branch and 'origin/topic' have diverged,
  and have 51 and 1 different commits each (rebased cleanly on 'upstream/main').
    (use "git push --force-with-lease" to publish your local commits)

The lease still stops the push if someone else updated the push branch
since it was last fetched.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 remote.c                 | 7 +++++--
 t/t6040-tracking-info.sh | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/remote.c b/remote.c
index 5c42053f6c..270f4f0d2a 100644
--- a/remote.c
+++ b/remote.c
@@ -2563,7 +2563,7 @@ static void format_branch_comparison(struct strbuf *sb,
 					_("  (use \"git pull\" to update your local branch)\n"));
 		}
 	} else {
-		if (same_changes)
+		if (same_changes) {
 			strbuf_addf(sb,
 				Q_("Your branch and '%s' have diverged,\n"
 				       "and have %d and %d different commit each "
@@ -2573,7 +2573,10 @@ static void format_branch_comparison(struct strbuf *sb,
 				       "(rebased cleanly on '%s').\n",
 				   ours + theirs),
 				branch_name, ours, theirs, upstream_name);
-		else if (upstream_name)
+			if (use_push_advice && advice_enabled(ADVICE_STATUS_HINTS))
+				strbuf_addstr(sb,
+					_("  (use \"git push --force-with-lease\" to publish your local commits)\n"));
+		} else if (upstream_name)
 			strbuf_addf(sb,
 				Q_("Your branch and '%s' have diverged,\n"
 				       "and have %d and %d different commit each "
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index 2ebc3573da..4074c6663a 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -802,6 +802,7 @@ test_expect_success 'status.compareBranches after a clean rebase of the push bra
 
 	Your branch and ${SQ}origin/feature19${SQ} have diverged,
 	and have 3 and 1 different commits each (rebased cleanly on ${SQ}origin/main${SQ}).
+	  (use "git push --force-with-lease" to publish your local commits)
 
 	nothing to commit, working tree clean
 	EOF
-- 
gitgitgadget

