Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108988;
	b=WRuy+O8yb/h0TAQbSB4NPEdgQ9gZicFuUtN0bOx5eXMNM3KKAEWNTQcX1/bSEzSGWS14
	 Ow/xl9E9Ut7jjVcrJ45AxT6K4kijagXQODqbx0HFFeUV5cgWTUU11DzKBkVhP/SgjAOyX
	 Vdrm7KRfA6bdMIS7q99yU51a/93/T78EWgbkqvAyOgoA7MmBsWtQ3NAyVpbhsFPSSirHK
	 2v+KEmgULPvW/abi62HBuFV9Bf8hweDP4u3WDWWZnFX62lqM4BcEElVD3YzV4uxijw01m
	 Hk6KYCJjh4+f9lZSyir/4c0Xq5/zXOS9Yba25ERJdswHpAEapQ+II7r1DkVnLhtUa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=6FZAt6j2JgygdTNe+CMXFR1aFikynoRQYvxTIAwhwd0=;
	b=swPjE4f5oJQzX7lePGAi4lbnQ78nZXjmsuM4im/svwgWzsEG3vHixkgZKFFaaYy7Ah/L
	 uW2yPrxAbFTlMXhhZrUvFs4tyzUi+Mfw+3eaPZcQITKH5lPXjRxqS3TROzuXVcMphgi47
	 nOWrTML9VtyiEvCmoH0hzOrWAGCrLy6FhHT201U1YLecEJh9vuybxrpFL+cTiHzuYztDp
	 xJaqSUWJwmS5/YCWR43FexgWNFp8dzoF6g2UbtuHY9YNYdCh/bBw8mNrI50YgKW/TqCzf
	 ggTZBvZi/Iw4tHY9KluyEDCeyZZxT5MUVZkyFHNSEgQmsBLyen5Us9HsFMNJs4l/rgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpbwDbZF;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC29606A681
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC29606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpbwDbZF
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7607efdb3so24381105ad.3
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108987; x=1798713787; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6FZAt6j2JgygdTNe+CMXFR1aFikynoRQYvxTIAwhwd0=;
        b=lpbwDbZFjFC2xUH1h3kPPVJT3RJUwL3i8oU78EqsKw1dB1OZA3MjVJCCY9i2YyO43m
         WHrciGWzLpSKn2V2F1PAnQLdaqzM26IjbZg5vYgGLDOcSva0lEMYHKUJHkOml/2a1ZTU
         hDAYD/lc6onO+HQSyKhrwGv/zLzWufo6ux3AXObtavOCYbzW0PX2S05V2hI8VgqFXE3u
         K/PMXRptqCaBG2H7zlJfa0hsxSkjPJX/xTiqdRbJBzhsZFKQeg5QB1mpW/Dq3Ppjzl++
         /z0HBLPaaG6Gk+KeJeGbxkWNaM3mNP7eU//ZKx4hNnxshwrppCNbKydceDgntUwJQBcA
         0JRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108987; x=1798713787;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6FZAt6j2JgygdTNe+CMXFR1aFikynoRQYvxTIAwhwd0=;
        b=a+xCizJQ+WYiWlV24PuvDuAsy1XpfaQwAYDh1Xs9cbs/QSTNs4s0VkbMnu/E4LUiGt
         Gyy0l69ZiPQxP1x3dHuGFFa7go4hlCVPhshcz4aRwePb9hIbnTLWKzy46j2ptpQWq+y5
         xbt2GbpfyTzHrx8URJ2EfMdq9+CKuQ31VmBUi7yEinL5tiqhJL9fnEtNXZEIYjB4t6q7
         bM3o5pDkpLiT6EXFbK9jdeZ+8AMbPIwqJ5R41lauSrHQRMkIr7GSp0j29iG0eiIRiw9j
         MAVRIzIRVjwLLCLtt/JsQcmXGj34pZm1IW1igzJElQAkWstVrh+aBPANu6ZVbld85gaz
         ay2w==
X-Gm-Message-State: AB4q+uE4Avf51tl6WN80uGrpdH9ktc/50fghYTgvAugzczHrI5vwXoMi
	raCchias2FMDcmQIMyI+AYpFafqyr98G6Phl+xCLR3UppMeb6vXFWNtGCLivk5HD
X-Gm-Gg: AZFdTZdu3WxZiNY3Rvm8vnCcnnF1EcB09JmeIwyiQn9eiUl0fFUlJ1/JfAAFYfNnGJV
	BfOY1O8pW1JV7IubfcNLnvF657qQ7SEgyJw2Zw07Fu6KV1honearjw2oeduL4KloQZjXFrn5iZA
	sDFPGiDUwqAMJI4rKDRoz+/lCrPNZUnEwNkbDkriis6OKWVBcNpy4zzRvPIt5tIMq/sj6hyHtPr
	THHWyqmgbsmpmLWBn2fYgfdoRG/63GNzG3nY0e7sFbwHaE+QBWmIDzh2hC0/ubCEN+KWyNgpFRg
	PpMLdVpCcXmkhWbFx8EcRNcF1nt2SSyxuUHVlMxUH1AT3nc53wlQ2r4MrDoUF0ptH1qlaa/KVCF
	FLZ3ro5ucSURSkaIsz9A5muLH6yM00KPhIUsJJlIYCeBsmK5Or7Uqd7isyvA4nXreuAKn7IeDoM
	mH25Gvyc8t2Ajqo4U2tADG8SdOUCBI71BbNA61jujKByYJHEiUtFgpAjSpMrF20J1nHV7ct+1R6
	pBDNpYf7YQmlpB7iAYYjpJdXkgBSHPxe8AoA2JXQ2HIVChu5I0Uw/GcQT824ZK7d3AlFh5lo3HE
	90ZnoAomaf7BWDdgJM6yoAkzEdfMDIWwhy5Tl705vFGDGActR+ecKdk=
X-Received: by 2002:a17:903:b0e:b0:2f7:349f:a746 with SMTP id d9443c01a7336-2f7722fd226mr85314245ad.16.1798108987175;
        Thu, 24 Dec 2026 02:43:07 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm113231355ad.59.2026.12.24.02.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:06 -0800 (PST)
Message-Id: <767af4e5619b5cf4dbfb0375d38824631ac19fff.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:52 +0000
Subject: [PATCH v13 06/13] branch: let --delete-integrated find branches
 merged onto changed files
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

A branch that upstream integrated with

    git merge --squash topic
    git commit

after upstream had also changed the files the branch touches is still
kept by "git branch --delete-integrated". The squash commit has neither
the branch's version of those files nor the fork point's, so the
previous check cannot see that the work landed. This happens all the
time on hosting services such as GitHub, where the "Squash and merge"
button lands pull requests this way, and other pull requests often
touch the same files first. A rebase merge onto such changes looks the
same.

For each such file, merge the branch's version into the upstream one
and treat the change as landed when that leaves the upstream version
unchanged. This has to read the files, so in a partial clone it may
download blobs.

The merge is always the built-in text merge, and merge drivers set
with attributes are not used. A driver that favors one side, as "union"
or a custom driver may, can leave the upstream version unchanged even
though the branch's change is nowhere upstream, and the branch would
then be deleted. A custom driver is also an arbitrary command that a
branch cleanup should not run.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-branch.adoc |  15 ++-
 branch.c                      |  82 +++++++++++++---
 t/t3200-branch.sh             | 180 ++++++++++++++++++++++++++++++++++
 3 files changed, 261 insertions(+), 16 deletions(-)

diff --git a/Documentation/git-branch.adoc b/Documentation/git-branch.adoc
index b496794d78..20945a35ee 100644
--- a/Documentation/git-branch.adoc
+++ b/Documentation/git-branch.adoc
@@ -240,11 +240,16 @@ remove it anyway.
 	Like `--delete-merged`, but also delete a branch whose changes
 	the upstream already has even though its commits are not there,
 	as happens after a squash or rebase merge. Such a branch is
-	deleted when some upstream commit since the fork point has its
-	version of every file it changed, even if those changes were
-	later reverted, and the message names the first such commit.
-	It does not matter who made that commit. The same rules for
-	which branches are kept apply as for `--delete-merged`.
+	deleted when some upstream commit since the fork point has all
+	of its changes, even if they were later reverted, and the
+	message names the first such commit. It does not matter who made
+	that commit. A file counts when the commit has the branch's
+	version of it. It also counts when merging the branch's version
+	into the commit's version leaves the commit's version unchanged.
+	That merge is a plain text merge that ignores merge drivers set
+	in linkgit:gitattributes[5]. It reads the file, and in a partial
+	clone it may download blobs. The same rules for which branches
+	are kept apply as for `--delete-merged`.
 
 `--dry-run`::
 	With `-d`, `-D`, `--delete-merged` or `--delete-integrated`,
diff --git a/branch.c b/branch.c
index 4f66ff70dc..abd66be0ab 100644
--- a/branch.c
+++ b/branch.c
@@ -26,6 +26,7 @@
 #include "run-command.h"
 #include "strmap.h"
 #include "tree-walk.h"
+#include "xdiff-interface.h"
 
 struct tracking {
 	struct refspec_item spec;
@@ -1289,10 +1290,17 @@ static int branch_pushes_to_upstream(struct branch *branch,
 	return ret;
 }
 
+enum change_state {
+	CHANGE_MISSING,
+	CHANGE_LANDED,
+	CHANGE_NEEDS_MERGE,
+};
+
 struct branch_change {
 	char *path;
-	struct object_id branch_oid;
-	unsigned short branch_mode;
+	struct object_id base_oid, branch_oid, upstream_oid;
+	unsigned short base_mode, branch_mode;
+	enum change_state state;
 };
 
 struct landing_search {
@@ -1324,32 +1332,84 @@ static void collect_branch_changes(struct landing_search *search,
 			   search->changes_alloc);
 		change = &search->changes[search->changes_nr++];
 		change->path = xstrdup(p->two->path);
+		oidcpy(&change->base_oid, DIFF_FILE_VALID(p->one) ?
+		       &p->one->oid : null_oid(the_hash_algo));
 		oidcpy(&change->branch_oid, DIFF_FILE_VALID(p->two) ?
 		       &p->two->oid : null_oid(the_hash_algo));
+		change->base_mode = p->one->mode;
 		change->branch_mode = p->two->mode;
 	}
 	diff_flush(&diffopt);
 }
 
-static int change_landed(const struct branch_change *change,
-			 struct commit *commit)
+static bool mergeable_as_text(const mmfile_t *file)
+{
+	return file->size <= MAX_XDIFF_SIZE &&
+	       !buffer_is_binary(file->ptr, file->size);
+}
+
+static int merge_keeps_upstream(const struct branch_change *change)
+{
+	mmfile_t base, upstream, branch;
+	mmfile_t result = { 0 };
+	xmparam_t xmp = { .level = XDL_MERGE_ZEALOUS };
+	int ret;
+
+	read_mmblob(&base, the_repository->objects, &change->base_oid);
+	read_mmblob(&upstream, the_repository->objects, &change->upstream_oid);
+	read_mmblob(&branch, the_repository->objects, &change->branch_oid);
+	ret = mergeable_as_text(&base) && mergeable_as_text(&upstream) &&
+	      mergeable_as_text(&branch) &&
+	      !xdl_merge(&base, &upstream, &branch, &xmp, &result) &&
+	      result.size == upstream.size &&
+	      !memcmp(result.ptr, upstream.ptr, upstream.size);
+
+	free(base.ptr);
+	free(upstream.ptr);
+	free(branch.ptr);
+	free(result.ptr);
+	return ret;
+}
+
+static enum change_state change_state_at(struct branch_change *change,
+					 struct commit *commit)
 {
-	struct object_id oid;
 	unsigned short mode;
 
 	if (get_tree_entry(the_repository, get_commit_tree_oid(commit),
-			   change->path, &oid, &mode) || S_ISDIR(mode))
-		return is_null_oid(&change->branch_oid);
-	return oideq(&oid, &change->branch_oid) &&
-	       mode == change->branch_mode;
+			   change->path, &change->upstream_oid, &mode) ||
+	    S_ISDIR(mode))
+		return is_null_oid(&change->branch_oid) ?
+			CHANGE_LANDED : CHANGE_MISSING;
+	if (oideq(&change->upstream_oid, &change->branch_oid))
+		return mode == change->branch_mode ?
+			CHANGE_LANDED : CHANGE_MISSING;
+	if (is_null_oid(&change->base_oid) ||
+	    is_null_oid(&change->branch_oid) ||
+	    oideq(&change->upstream_oid, &change->base_oid) ||
+	    mode != change->branch_mode || !S_ISREG(mode) ||
+	    !S_ISREG(change->base_mode))
+		return CHANGE_MISSING;
+	return CHANGE_NEEDS_MERGE;
 }
 
 static int changes_landed(struct landing_search *search,
 			  struct commit *commit)
 {
-	for (size_t i = 0; i < search->changes_nr; i++)
-		if (!change_landed(&search->changes[i], commit))
+	for (size_t i = 0; i < search->changes_nr; i++) {
+		struct branch_change *change = &search->changes[i];
+
+		change->state = change_state_at(change, commit);
+		if (change->state == CHANGE_MISSING)
 			return 0;
+	}
+	for (size_t i = 0; i < search->changes_nr; i++) {
+		struct branch_change *change = &search->changes[i];
+
+		if (change->state == CHANGE_NEEDS_MERGE &&
+		    !merge_keeps_upstream(change))
+			return 0;
+	}
 	return 1;
 }
 
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index deead4be24..b47d52878e 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2160,6 +2160,186 @@ test_expect_success '--delete-integrated deletes a squash merged branch that was
 	)
 '
 
+test_expect_success '--delete-integrated deletes a squash merged branch after upstream changed the same file' '
+	(
+		cd upstream &&
+		git checkout next &&
+		test_write_lines 1 2 3 4 5 6 7 8 9 10 >shared &&
+		git add shared &&
+		git commit -m "add shared" &&
+		git checkout main
+	) &&
+	setup_repo_for_delete_merged &&
+	(
+		cd repo &&
+		git checkout -b edits-shared --track origin/next &&
+		test_write_lines 1 two 3 4 5 6 7 8 9 10 >shared &&
+		git commit -a -m "edit line 2" &&
+		git push origin edits-shared &&
+		git checkout --detach
+	) &&
+	(
+		cd upstream &&
+		git checkout next &&
+		test_write_lines 1 2 3 4 five 6 7 8 9 10 >shared &&
+		git commit -a -m "edit line 5" &&
+		git checkout main
+	) &&
+	squash_merge_upstream edits-shared &&
+	squash=$(git -C upstream rev-parse --short next) &&
+	(
+		cd repo &&
+		git fetch origin &&
+		sha=$(git rev-parse --short edits-shared) &&
+
+		git branch --delete-integrated origin/next >actual 2>&1 &&
+		echo "Deleted branch edits-shared (was $sha, landed as $squash)." >expect &&
+		test_cmp expect actual &&
+
+		check_branches <<-\EOF
+		main
+		EOF
+	)
+'
+
+test_expect_success '--delete-integrated keeps branches whose changes did not land' '
+	(
+		cd upstream &&
+		git checkout next &&
+		test_write_lines 1 2 3 4 5 6 7 8 9 10 >doc &&
+		git add doc &&
+		git commit -m "add doc" &&
+		git checkout main
+	) &&
+	setup_repo_for_delete_merged &&
+	(
+		cd repo &&
+		git checkout -b unmerged --track origin/next &&
+		test_write_lines 1 2 3 4 5 6 7 eight 9 10 >doc &&
+		git commit -a -m "edit line 8" &&
+		git push origin unmerged &&
+		git checkout -b half-landed --track origin/next &&
+		test_write_lines one 2 3 4 5 6 7 8 9 ten >doc &&
+		git commit -a -m "edit lines 1 and 10" &&
+		git push origin half-landed &&
+		git checkout -b conflicting --track origin/next &&
+		test_write_lines 1 2 three 4 5 6 7 8 9 10 >doc &&
+		git commit -a -m "edit line 3" &&
+		git push origin conflicting &&
+		git checkout --detach
+	) &&
+	(
+		cd upstream &&
+		git checkout next &&
+		test_write_lines 1 2 3 4 five 6 7 8 9 10 >doc &&
+		git commit -a -m "edit line 5" &&
+		test_write_lines one 2 3 4 five 6 7 8 9 10 >doc &&
+		git commit -a -m "take line 1 from half-landed" &&
+		test_write_lines one 2 THREE 4 five 6 7 8 9 10 >doc &&
+		git commit -a -m "edit line 3 differently" &&
+		git checkout main
+	) &&
+	(
+		cd repo &&
+		git fetch origin &&
+
+		git branch --delete-integrated origin/next >actual 2>&1 &&
+		test_must_be_empty actual &&
+
+		check_branches <<-\EOF
+		conflicting
+		half-landed
+		main
+		unmerged
+		EOF
+	)
+'
+
+test_expect_success '--delete-integrated keeps a branch that replaced a submodule with a file' '
+	(
+		cd upstream &&
+		git checkout next &&
+		git init lib &&
+		test_commit -C lib in-lib &&
+		git add lib &&
+		git commit -m "add lib as a submodule" &&
+		git checkout main
+	) &&
+	setup_repo_for_delete_merged &&
+	(
+		cd repo &&
+		git checkout -b replaces-lib --track origin/next &&
+		rmdir lib &&
+		echo "from the branch" >lib &&
+		git add lib &&
+		git commit -m "replace lib with a file" &&
+		git push origin replaces-lib &&
+		git checkout --detach
+	) &&
+	(
+		cd upstream &&
+		git checkout next &&
+		rm -rf lib &&
+		echo "from upstream" >lib &&
+		git add lib &&
+		git commit -m "replace lib with another file" &&
+		git checkout main
+	) &&
+	(
+		cd repo &&
+		git fetch origin &&
+
+		git branch --delete-integrated origin/next >actual 2>&1 &&
+		test_must_be_empty actual &&
+
+		check_branches <<-\EOF
+		main
+		replaces-lib
+		EOF
+	)
+'
+
+test_expect_success '--delete-integrated ignores merge drivers' '
+	(
+		cd upstream &&
+		git checkout next &&
+		test_write_lines 1 2 3 4 5 6 7 8 9 10 >unioned &&
+		git add unioned &&
+		git commit -m "add unioned" &&
+		git checkout main
+	) &&
+	setup_repo_for_delete_merged &&
+	(
+		cd repo &&
+		mkdir -p .git/info &&
+		echo "unioned merge=union" >.git/info/attributes &&
+		git checkout -b drops-line --track origin/next &&
+		test_write_lines 1 2 3 4 6 7 8 9 10 >unioned &&
+		git commit -a -m "drop line 5" &&
+		git push origin drops-line &&
+		git checkout --detach
+	) &&
+	(
+		cd upstream &&
+		git checkout next &&
+		test_write_lines 1 2 3 4 five 6 7 8 9 10 >unioned &&
+		git commit -a -m "edit line 5" &&
+		git checkout main
+	) &&
+	(
+		cd repo &&
+		git fetch origin &&
+
+		git branch --delete-integrated origin/next >actual 2>&1 &&
+		test_must_be_empty actual &&
+
+		check_branches <<-\EOF
+		drops-line
+		main
+		EOF
+	)
+'
+
 test_expect_success '--delete-integrated reports a merge plainly next to an unmerged branch' '
 	setup_repo_for_delete_merged &&
 	push_topic a-unmerged unmerged-work &&
-- 
gitgitgadget

