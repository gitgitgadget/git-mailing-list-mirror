Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980319;
	b=eES/yH2LcX1rMToWzZEkbeKQsYxB7nmqFTNet4/QNkZEG/860J6o0THGvnDFAr3n4u3l
	 HfGVabLngbDfhvaeDvDbFVKZDsVQViK7koBsnKu4pZuTxhPG1QX5naf6lx2nIXfGPLKeD
	 Hzja2aKAi1rE9HR91ZA7MZzrUfxyxmJItjM9jCC2VT6KbJ/0LCpGnQajtDxRi96ckznoj
	 rTF56XX9nnEqS4nXMKWa8Pr1A5TUvulWMi0rBk59baFF/zF8z1rLpXXb8I0qPJBYvk7cp
	 pPplJz2EMXOnXD+K/QzWmR//H5XGlm7DtcZOcxZyeRpuNiiFVSeZtq7ZVX8dANNOV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=1fsAxBD/BLgsivDrpXN87CbO2+JQeFEUeYY0uZYzgEc=;
	b=MNd03XCUoCy6o5D2sRsP2D64LB8N0nu4onYO6lSx2kVNZ7u1SNzRv8ErcB4MpSgabuKO
	 rVorqO+i9YKimTVYV3RYYoyPd7F+v/vXBU9XymdyFg08ehHwtiuSb4/UTiwIDoiEG6rIA
	 TcU4lwYXtA9Ur9zaB9bj+imff+blL71S4mZTyQWrdwVFBnwazc6NjcjnXTzxbEC5lmjgX
	 BRCdkvw8DK4NKYUa9nljQHOZsFCD4IyBTtoYG0/H0k73hOqtoCBPW+O6oyzsf/wAwEfpB
	 uH34Kg5SRTT5oHiCUboU1zs5VEoEPe96lQX19QNFu6sY+ESMLtIP5JKYf2qRaNcC2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RRV7sHl;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BB7606A33F
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BB7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RRV7sHl
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95284f2cf2aso110011985a.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980318; x=1798585118; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fsAxBD/BLgsivDrpXN87CbO2+JQeFEUeYY0uZYzgEc=;
        b=0RRV7sHlrZxRMji0bcvoAYoiR8r6FK6zAbqyMEGmVpShdP1TYH3EqGoWAp+uQ4O24q
         F/zKIeJMDsfIot25jC5Ipf9WiTegIfOijdZuhEb5x9BCNFAn4IzMKbCIRavv+mJMPdLI
         S7JFVkoLtVWB8kL2m95C8R08rYO63WIu2zlwv687zkzihEMPp2F0x5ML5HjVlKU7H8r4
         5+4Wp2J1yCVjOG73r0abiyym8YAHyHV0UAVTfQB94ulc/QNcjRFRTBpILBzdl1Ng6iqi
         BbKQ9vUuaQdkz87QpQAyqDP/587d02xK9ThTksZZC+9o0112UfLyrUYdm4oTPQbQ5VUA
         NDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980318; x=1798585118;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fsAxBD/BLgsivDrpXN87CbO2+JQeFEUeYY0uZYzgEc=;
        b=z7hgK8z/QZia55Onzm1DvOEwsMozv6wTULsAupVdYl/yKzWQ2DOZkyUHmtkiWnecsG
         8WfZusYDb4yAixb3lPj5uyuHpNFUe+os5PGaaPHyUxG8nfcffdElR4RX7zXlKzpQ7xic
         AHFDYv0rodcNu8tWzvE+PoDqMLmVOIIR1w1mTZsMUxaJ8mwH6RpWHlsu61+bs6qvooLP
         MlDuPmdBnMiTA6iDea1EX7E9bDv5vLy7cAD1gxiqE+i2nlNRtS1C7PBlgu6s7/627uRi
         UvHEAuiVDoltHNswKT1dWh8A1qBuwkAqwBZRl7VbjGm9fAQPHszdNIbCOUfJ+j83YQT5
         qHDA==
X-Gm-Message-State: AB4q+uFkgfA/h+zR8FSdJ4U1hsPS4pzoDiV/pQBS+CbUydnonoxCoPkZ
	pwnjQ5nlL6Q0OXSgtzBD5LUieU/qwVYvjmSRSa3HgYfFZ06uLAI8oIQgBmBZMQ==
X-Gm-Gg: AZFdTZe5kwZ5im0atIgLo6ugRDpYELXXsyBvbvcQBxKKHSpv0SruYHmizNh1/2NyE61
	fMQ+WKMM1Ej3re62Itp5kYlY4aqSGaLwqDJsJ6MCEVhL59svph1vAGw5DcHp8D2q1aZk9l6jJ6E
	KeCWamBqAY76MbQwHNSoziGvJVEmq8er+bOEIS57EluSpGxUh+jIotqX+eePWHNTLd1ydFb+8WT
	Fd/lE4dCiKWj5Ib5TS7qAlTCBIqvWbxx2ny/m1MFyEM1Xw3ZlbEdyYHIKfTODOMd2m6QTy4QfgE
	uO69ok4pKM50NI9Q9Chj/lgbH9SIpvDkbu1jxSoL6G8Jroz9XcARk8NWi/G/xNHzN9Vp/sp52gN
	1PlHQZHpKurZUw8pPFrAMXGGqXIU+jsBRC3B5w/G2ZLS9z2EiA/LHAlcPfGmDEVCjNrVWWw+rbZ
	cccSzL9TaYBtIQcfuyNaP+yitCOR+4sP6vJ6TN6SNZTp0QgSuTPCtQ6hXRo1Xt1Oa1P36F3aFBv
	kdPAMTmewt0bBG20FjsFc5Yg3QrHB1sjNI/VwfxZdi/DGOGl8TA9h3sSewUhrFQIevMIcV5xFoa
	T/zXyUvAvoTm1iTHsbVB6vEliCKyS1AbAfDHeuStA8J689CBD/Y4Vg==
X-Received: by 2002:a05:620a:28cf:b0:94e:ec0e:b508 with SMTP id af79cd13be357-9562c002ba5mr636689085a.22.1797980317670;
        Tue, 22 Dec 2026 14:58:37 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm570214885a.11.2026.12.22.14.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:37 -0800 (PST)
Message-Id: <71fe3b4b4c56fb1ccffd18a9380a40a7f846b339.1797980313.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:28 +0000
Subject: [PATCH v2 2/7] status: say when the push branch was rebased cleanly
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
"git status" reports the commits outside the upstream on both sides,
as if the branch and its push branch held different work.

When those commits carry the same changes on both sides, say that the
branch was rebased cleanly:

  Your branch and 'origin/topic' have diverged,
  and have 51 and 1 different commits each (rebased cleanly on 'upstream/main').

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 remote.c                 | 49 ++++++++++++++++++++++++++++++++--------
 t/t6040-tracking-info.sh | 30 ++++++++++++++++++++++++
 2 files changed, 69 insertions(+), 10 deletions(-)

diff --git a/remote.c b/remote.c
index 858b3ba3a5..5c42053f6c 100644
--- a/remote.c
+++ b/remote.c
@@ -2343,7 +2343,7 @@ int resolve_remote_symref(struct ref *ref, struct ref *list)
 
 static int stat_branch_pair(const char *branch_name, const char *base,
 			     const char *exclude,
-			     int *num_ours, int *num_theirs,
+			     int *num_ours, int *num_theirs, int *num_same,
 			     enum ahead_behind_flags abf)
 {
 	struct object_id oid;
@@ -2373,6 +2373,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
 	}
 
 	*num_theirs = *num_ours = 0;
+	if (num_same)
+		*num_same = 0;
 
 	/* are we the same? */
 	if (theirs == ours)
@@ -2385,6 +2387,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
 	/* Run "rev-list --left-right ours...theirs" internally... */
 	strvec_push(&argv, ""); /* ignored */
 	strvec_push(&argv, "--left-right");
+	if (num_same)
+		strvec_push(&argv, "--cherry-mark");
 	strvec_pushf(&argv, "%s...%s",
 		     oid_to_hex(&ours->object.oid),
 		     oid_to_hex(&theirs->object.oid));
@@ -2406,6 +2410,8 @@ static int stat_branch_pair(const char *branch_name, const char *base,
 			(*num_ours)++;
 		else
 			(*num_theirs)++;
+		if (num_same && (c->object.flags & PATCHSAME))
+			(*num_same)++;
 	}
 
 	/* clear object flags smudged by the above traversal */
@@ -2453,22 +2459,31 @@ int stat_tracking_info(struct branch *branch, int *num_ours, int *num_theirs,
 		return -1;
 
 	return stat_branch_pair(branch->refname, base, NULL,
-				num_ours, num_theirs, abf);
+				num_ours, num_theirs, NULL, abf);
 }
 
 /*
  * Count the commits that differ between branch_name and base but are not
  * in upstream. Return false when they cannot be counted or upstream
- * accounts for none of the ours and theirs commits.
+ * accounts for none of the ours and theirs commits. Otherwise set
+ * *same_changes when the remaining commits carry the same changes on
+ * both sides.
  */
 static bool stat_outside_upstream(const char *branch_name, const char *base,
 				  const char *upstream, int ours, int theirs,
-				  int *ours_unmerged, int *theirs_unmerged)
+				  int *ours_unmerged, int *theirs_unmerged,
+				  bool *same_changes)
 {
+	int same;
+
 	if (stat_branch_pair(branch_name, base, upstream, ours_unmerged,
-			     theirs_unmerged, AHEAD_BEHIND_FULL) < 0)
+			     theirs_unmerged, &same, AHEAD_BEHIND_FULL) < 0)
+		return false;
+	if (*ours_unmerged == ours && *theirs_unmerged == theirs)
 		return false;
-	return *ours_unmerged != ours || *theirs_unmerged != theirs;
+	*same_changes = *ours_unmerged &&
+		same == *ours_unmerged + *theirs_unmerged;
+	return true;
 }
 
 static char *resolve_compare_branch(struct branch *branch, const char *name)
@@ -2502,6 +2517,7 @@ static void format_branch_comparison(struct strbuf *sb,
 				     const char *push_branch_name,
 				     const char *upstream_name,
 				     int ours_unmerged, int theirs_unmerged,
+				     bool same_changes,
 				     enum ahead_behind_flags abf,
 				     unsigned flags)
 {
@@ -2547,7 +2563,17 @@ static void format_branch_comparison(struct strbuf *sb,
 					_("  (use \"git pull\" to update your local branch)\n"));
 		}
 	} else {
-		if (upstream_name)
+		if (same_changes)
+			strbuf_addf(sb,
+				Q_("Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commit each "
+				       "(rebased cleanly on '%s').\n",
+				   "Your branch and '%s' have diverged,\n"
+				       "and have %d and %d different commits each "
+				       "(rebased cleanly on '%s').\n",
+				   ours + theirs),
+				branch_name, ours, theirs, upstream_name);
+		else if (upstream_name)
 			strbuf_addf(sb,
 				Q_("Your branch and '%s' have diverged,\n"
 				       "and have %d and %d different commit each "
@@ -2614,6 +2640,7 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		char *upstream_name = NULL;
 		int ours, theirs, cmp;
 		int ours_unmerged = 0, theirs_unmerged = 0;
+		bool same_changes = false;
 		int is_upstream, is_push;
 		unsigned flags = 0;
 		const char *push_remote_name = NULL;
@@ -2639,12 +2666,13 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 			is_push = 1;
 
 		cmp = stat_branch_pair(branch->refname, full_ref, NULL,
-				       &ours, &theirs, abf);
+				       &ours, &theirs, NULL, abf);
 
 		if (cmp > 0 && ours && theirs && upstream_ref && !is_upstream &&
 		    stat_outside_upstream(branch->refname, full_ref,
 					  upstream_ref, ours, theirs,
-					  &ours_unmerged, &theirs_unmerged))
+					  &ours_unmerged, &theirs_unmerged,
+					  &same_changes))
 			upstream_name = refs_shorten_unambiguous_ref(
 				get_main_ref_store(the_repository),
 				upstream_ref, 0);
@@ -2691,7 +2719,8 @@ int format_tracking_info(struct branch *branch, struct strbuf *sb,
 		format_branch_comparison(sb, !cmp, ours, theirs, short_ref,
 					 push_remote_name, push_branch_name,
 					 upstream_name, ours_unmerged,
-					 theirs_unmerged, abf, flags);
+					 theirs_unmerged, same_changes,
+					 abf, flags);
 		reported = 1;
 
 		free(full_ref);
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index f8df16a5de..2ebc3573da 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -778,4 +778,34 @@ test_expect_success 'status.compareBranches counts push divergence outside upstr
 	test_cmp expect actual
 '
 
+test_expect_success 'status.compareBranches after a clean rebase of the push branch' '
+	test_config -C test push.default current &&
+	test_config -C test status.compareBranches "@{upstream} @{push}" &&
+	(
+		cd test &&
+		git checkout -b feature19 origin/main &&
+		advance work19 &&
+		git push
+	) &&
+	git checkout main &&
+	advance main19a &&
+	advance main19b &&
+	git checkout - &&
+	(
+		cd test &&
+		git pull --rebase &&
+		git status >../actual
+	) &&
+	cat >expect <<-EOF &&
+	On branch feature19
+	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
+
+	Your branch and ${SQ}origin/feature19${SQ} have diverged,
+	and have 3 and 1 different commits each (rebased cleanly on ${SQ}origin/main${SQ}).
+
+	nothing to commit, working tree clean
+	EOF
+	test_cmp expect actual
+'
+
 test_done
-- 
gitgitgadget

