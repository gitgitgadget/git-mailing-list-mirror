Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837358;
	b=RjTxk8se4qgETDvzrOk3u+GnHlXphuHkX6/IMCTokJyg0Xpb5paUlkZjVSorXhJw1uij
	 ATSKYr8ci9ZjQqOWZDUw87y4b9r9tmtnyuB70g82cxwLbNuoNUwcPKxapPySYTC9Q+2D6
	 /JMLiyfDBU3wNnipFBcrgGMk/gKgx1jX30D+cR50Wmmc5yFYhqoAAQTiVRwDwhdfa3lQe
	 dUuDDIJdauS4N+88fcbn7i6fRgJFaFUzD1rkqYJwu/ksSCJMKCoZ0lXGM+CmZxO3TTuzI
	 aQjF8b8ggurKCtQItnuPbFUd39WiyCyFq/AurjeSJaTF7rp+i/PH/g7LU+xgO6a8osQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=Bg84tWhVHogMu2HwSPkOJy/6KgvpA3f0qQAKDH3mvu4=;
	b=qyM/y0D2mXJb8Lph2OYZiIuCPSfyUDWDDwcvZBnxDUytRn55CmQ4DEw9ApFWcnSzh3nn
	 7pKIKWT9JT6QKvaYRHkzMcfgqBAsMh/7kYq6Xb0chjsJUiy2FwrszDp04c+JQX7VT3G9q
	 Ppdb4eIW8QZ/LuXfnP62p4QPf+WfP0bflQ59ReGEVSLA9OiwYQOYBmMiuTmOygcIuSWdo
	 onZ5tJJ4I5NIXpDoIu8lrqbOkXA4FWn2a/3WrBQbSPlN7f8WkWgcaQ83x8qG30H8ozCuY
	 PgBOpCjy2glkiJSNgrfuQw8AtZbfWOqjVmxW68yLjgh7p4znaeFysljV3cCd3hgt0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt6IHLeV;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C6606A68C
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704C6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt6IHLeV
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6ddef424972so1007674eaf.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837357; x=1797442157; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bg84tWhVHogMu2HwSPkOJy/6KgvpA3f0qQAKDH3mvu4=;
        b=Lt6IHLeVQE3s3+a0ecBJMUlv3PKgnczGOj0fUfzEHNVlT6mGCLq0FXfsNvkvlLzTEj
         IWXkzzaYibZddMiWAVUWdYCV69kyUlVDbHudRgu+iUEGgIGoTIudWCXsyy49rLFxVdZ6
         HxFpPfwTyQGl91ApCaWqqEC2NhMfN6Z8STBJD99cl+38xbmCAtHzelb6JPviGmfNiTEi
         eVKM/FO1d5pRnwL+3+tsKgNZ28SPJ7HBAQYcs3sKGwZPMpiUqbkFSX09XzALLEEHIbwc
         CV2FoXgHnYCrQ+Gny7rehAnud1fv/90jJVBkGdYLui5BDGFSoXcyUpAwrLnJ9ZG7BObl
         4rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837357; x=1797442157;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bg84tWhVHogMu2HwSPkOJy/6KgvpA3f0qQAKDH3mvu4=;
        b=CR1iCACg5BJQD0XzzDIM6nAOk1KWcLP7goysgvX7hmV5PfgIT8XKzICFO99hwfIg4b
         IO3gxuyx+5zCflxhH1FB+Qpb14yUm1JNAWBgrVNbw1GZeJh32PbcyKP8a5ErFqZXwHdt
         sL6pgRzAFjIG0TtUmNVDF1vyvLHrxnxhrfheTUucIbOrUSRDkCI5dbafvpTciw3WbqPv
         jA7kllcgeioCAY1WTstQFzG7YPvvdou3raNc3uewFlXhBJ8AxlNTHI+i2910+U8LX5IM
         g5NXR8y7kGdtll59NMl7rBU0ftCHQtYf/AORgATk9nPHaoeX5ssFDwiqqGUQSzvtbvFY
         PX/A==
X-Gm-Message-State: APuU4Z/iAQsG+wfosp6yMfiyfVa8472etQnq5ttygUPE80+Z42QngB4m
	oGKvMk04KhjRKj4NnZXJh4YVKnz+SoNLomEsvKxvYDMo04azTtNNb2el1EQfwQ==
X-Gm-Gg: AZFdTZfj26v3CzYpRKHVaXUsVGEyzBNTccNGrcV3JH2i/k8hV3FfrRZkqGs9cgWCHAA
	F4Yv0LlZcRylEUoLQAbbkwdnZFuHGA/ULOWbHv5RnuMmfnnC+sKyLMcu3A80QQBU33lTdMkMx0F
	vYk85G7Oso5TKW40hworoIgNgpsAG+afFiTg8zwPtH1g/wA3qZByPWCO2MAlR0KbQRtBzgyg1ls
	zc0w2rEEQ2Nn0wRKNLhxF16QmVR81FGvZYqH0XZd5CB7NFPQ5D33NWpWG/mKxo3054bSFy4yRIS
	qJycaACulTThOQDIw1rLcpL2TpaxZAKVcgIWLrC7+oC1WbnmvdckGs6/jTdg+EeejSOISdi8mNp
	0lMnhDQEtmae+qC1c6hZ4vKg3vyShvmpVy6gN6h/g2roVavtcWVWvZ4zwu2y1Lstemk7UkqQ/ux
	kX70ppjOfZBpMyv1J5YM3IrGN4cA7UWq5ryMmUZ2jiStwinvXrc8OWYvtfyo8mHyNl1ibOgNOw/
	izzhIEr2N8c0PquOIC/99a7Xo8gcAfJBln6KNixCl93MZEjLKU/Ib7F4VzS8Zv9yyilyFaji49m
	XCDNwX4eZlta2HMpPu2YNZhrpeCBzacn
X-Received: by 2002:a05:6820:1381:b0:717:163:aeac with SMTP id 006d021491bc7-71c29b83cadmr2566816eaf.68.1796837357253;
        Wed, 09 Dec 2026 09:29:17 -0800 (PST)
Received: from [127.0.0.1] ([20.186.238.36])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm2414028fac.11.2026.12.09.09.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:16 -0800 (PST)
Message-Id: <587391fa536ff747e5edff71917cca7bc3ff1941.1796837344.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 17:29:02 +0000
Subject: [PATCH v12 7/8] branch: say which worktree keeps --delete-merged from
 deleting a branch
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
Cc: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Jasper Mayone <me@jaspermayone.com>,
    Tuomas Ahola <taahol@utu.fi>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

Someone who keeps one worktree per topic runs

    git branch --delete-merged origin

after their topics land, and most of the merged branches stay. Each
one is checked out in its worktree, and "git branch" leaves it alone
without saying so. A branch kept because branch.<name>.deleteMerged
is false is reported, so the silence makes it look as if the
checked out ones were not merged at all.

Report a merged branch that is checked out in the same way, naming
the worktree that has it:

    Skipping 'topic' (checked out in '/src/proj-topic')

Branches that are not merged are still skipped without a message, as
they would not be deleted anyway.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/branch.c  | 23 +++++++++++++++++++----
 t/t3200-branch.sh | 21 +++++++++++++++++++++
 2 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/builtin/branch.c b/builtin/branch.c
index 350cb50b28..6c220b1d29 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -1110,6 +1110,21 @@ static bool opted_out_of_delete_merged(struct strbuf *key,
 	return true;
 }
 
+static bool kept_by_worktree(const char *branch_name,
+			     unsigned int flags)
+{
+	char *refname = xstrfmt("refs/heads/%s", branch_name);
+	const char *path = branch_checked_out(refname);
+
+	free(refname);
+	if (!path)
+		return false;
+	if (!(flags & DELETE_BRANCH_QUIET))
+		fprintf(stderr, _("Skipping '%s' (checked out in '%s')\n"),
+			branch_name, path);
+	return true;
+}
+
 static int delete_merged_branches(const struct strvec *upstreams,
 				 const char **argv, unsigned int flags)
 {
@@ -1142,8 +1157,6 @@ static int delete_merged_branches(const struct strvec *upstreams,
 
 		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
 			BUG("filter returned non-branch ref '%s'", branch_refname);
-		if (branch_checked_out(branch_refname))
-			continue;
 
 		branch = branch_get(branch_name);
 		upstream_refname = branch_get_upstream(branch, NULL);
@@ -1173,7 +1186,8 @@ static int delete_merged_branches(const struct strvec *upstreams,
 			continue;
 		}
 
-		if (!opted_out_of_delete_merged(&key, branch_name, flags))
+		if (!opted_out_of_delete_merged(&key, branch_name, flags) &&
+		    !kept_by_worktree(branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
@@ -1182,7 +1196,8 @@ static int delete_merged_branches(const struct strvec *upstreams,
 		const char *branch_name = searches[i].branch_name;
 
 		if (strmap_contains(&landed_commits, branch_name) &&
-		    !opted_out_of_delete_merged(&key, branch_name, flags))
+		    !opted_out_of_delete_merged(&key, branch_name, flags) &&
+		    !kept_by_worktree(branch_name, flags))
 			strset_add(&deletable_branch_names, branch_name);
 	}
 
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index fc1048dc5e..dc53fc2148 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2661,6 +2661,27 @@ test_expect_success '--delete-integrated honours branch.<name>.deleteMerged=fals
 	)
 '
 
+test_expect_success '--delete-merged names the worktree that keeps a merged branch' '
+	test_when_finished "rm -rf merged-wt" &&
+	setup_repo_for_delete_merged &&
+	create_merged_branch merged &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		git worktree add ../merged-wt merged &&
+		merged_wt=$(git -C ../merged-wt rev-parse --show-toplevel) &&
+
+		git branch --delete-merged origin/next >actual 2>&1 &&
+
+		echo "Skipping ${SQ}merged${SQ} (checked out in ${SQ}$merged_wt${SQ})" >expect &&
+		test_cmp expect actual &&
+		check_branches <<-\EOF
+		main
+		merged
+		EOF
+	)
+'
+
 test_expect_success "branch -d still deletes a deleteMerged=false branch" '
 	setup_repo_for_delete_merged &&
 	create_merged_branch kept &&
-- 
gitgitgadget

