Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837356;
	b=SYM3Kt/HLZ163ifZ1UWYORy/VMqg2ird7HF9ELfzYTVSaTvOenwwPN5vXLj5XHuJpAct
	 OHNGi1+BmwTEi8TLbL7Jqg8C1DLUI19REwR/2Aty5AemrUJyx/XYMfn4DLbxceHnwUJt7
	 AooWTv58V8UVFQTkrggwx0fMNVqhhN1641mn4orQmaGm67BVyuN3qrFn3pu/kn8UBq5Hk
	 h/uDb67Mv1X0Terfomx+NsG0ZiqyXVH1vmTDlXnIrMDXwvOMuVQoP++ulSq+SEQ7sM9a+
	 FI2v6fHMWjpyO+9rCVJYBs5AN5FjtoExUNpq0u35dAD1p8zXQ0mSRCgHUJYdiDX+yYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=bhcdk0aN6UEPRLsDVagHK4AMU/2ndOcxI938D8y5ZDk=;
	b=sYraEED04CHXWG8ovH1xAmxw/QlgeDfJO+Yp7+4+JqkRNy/L3WiwCsYhT+hAi/v4t7Qb
	 3BiG/urLTn+AjxHMw6Yn1IPmQ6J9lFJvkUTFYhgrsLnrUhTxOM0XOIZks8l7tqNcMdbwi
	 Eym8sb956TnR+u4S9VTMneK2v8xKoG5Wn4N/D2ClM4OA1Eak4iFtm+gghz7EYPc3d7iJs
	 bua5lnfaRksM3AKBoBfQddjYV1pnmWU4HQpxNr63r+HaSakHC1S6EJ+990ygGPmiYHyCV
	 PfXfIl003aLbFQPfJGMXyS0h1kTwXFmDbAWatV10gr2MlnRin1Oge/OxtLfmeRL9geg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yggEuVvm;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77ABA606A33B
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77ABA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yggEuVvm
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-702fd86d674so1297485eaf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837355; x=1797442155; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhcdk0aN6UEPRLsDVagHK4AMU/2ndOcxI938D8y5ZDk=;
        b=yggEuVvm6/sURbKj3P2GiazCyifzzg+nTmqE5WTuLcnaUoxnTy9YKX6vSRFVubte18
         t7TehTq1Wf6EPEe9ns8WzEn2E/30VEBvT8bWX6OIym4tVopxmZo7/OVY+KkZ5SMhxwQB
         RBGF84eHZMgjhGRmE8Xxtt+lPryjt14W8v++NuI+lELz3EiB98LGw0e/NKyL/Yw7vcyY
         vBUcBfAWPws8RI1l+4OJtcO1YMJX0KnMsoI77xJchHW51pU22C22JaMQcPsdRPQg+haO
         S/NTvZ0boNW6SHZ9GjtSyHZ0a8HcKnSwksdaI+UzCI1CQOsLeeJAVeDFxybhmLjDn/Hl
         NHIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837355; x=1797442155;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhcdk0aN6UEPRLsDVagHK4AMU/2ndOcxI938D8y5ZDk=;
        b=A6am4KhKmc5gH0iwqvzJ5mjSBbKGP7gqkT28PsAucv2JvWle9PAYuSJqH91zFI2Ieb
         k/fPRscgFTfViyFgYt5Hi9pPqalhyJMPiwimviPmWDZCTiGJYlQAZ0Wehc8+mwRoc6EQ
         wDAgARcZYgUB6hBSqjJSN3toV6gj1O6MIW8RuIFZLHELVgHfANeaqZWInhlEAR2kkid6
         6w6XyiBaYMfppp0P9z6V38nAfYgIQRtvlq72NWghpeNAzzIK3uEygDPV9fk3CTaEJmKN
         7xYhJc8D9m7spmpf7I3RUKWz6FWHeuNC0Z+o7ZTV4Fwo335A8XILsh4JYHqXPir1wDox
         K4Rg==
X-Gm-Message-State: APuU4Z/8HYAdbPDYn+joO/5XQMWe9Hma5gkYVL3AwoF2w0O7bpl+HKKv
	xyieE8uu9rUECEmLLr9qCiBvTGULMSp0cnS+ghLNC1sOHaH7wS884Dm5je8WAw==
X-Gm-Gg: AZFdTZdnBd+qxn1xkda15ZlCwt5LYEVwYNwjug2RysGj8tVh0jUJnu87UzNnHxVbl1n
	uNrxGqYwKB5ZrL1wSbSpqAnEkQOGLIcmGEMMYlgjbCZEvd6DtKZFiGz1PqLUHZ4ICRR7XGmfB0E
	49MQiCFvU5GedqxASLD0Fm/HCwFnvtZSebcWQFvMJG2Yk0vKub2fBnBRr4eHe1I85RbVftXt/fs
	NA4zfHB03Z97sMOrU1J1GKtKYifbA0IfwQI7n3QGeSGaucFDb8iWkViecPmk3Q7sKLAHa8VnS3c
	TwbADTw+CghFQLU2qyT74UHJR7trUmRQLvL3Rge0CRvrRZmHUGYxZEmHi+WyG87gPJaD1WFIHKP
	nOi6BCIbBBDd2LXYf+LSgachAb4SJ7xT0b4htPmaTAJR2AsrrYa0VxyBI6jd5ro5NngADUYSKE3
	w2ujdIm/GWnWI5GU6OtteOm2BriOONpvGVqE+yGs4SrXKBnQnH9sq60ESovRpspPRKh0ZnwIUx4
	D42OyrsJD8TR4zNZlkh3RWOj7YzVmZ9pJkpr1DGSDM+4M66+GsajBTk8nbSwu1YuDwoeBk4jyQn
	pUF+U8+tsKmXtUm5Ez8LJSyrblRfmAUTf6h5MmqqEjiiNr79Kg+OqQ==
X-Received: by 2002:a05:6820:1c89:b0:71b:123b:9ac8 with SMTP id 006d021491bc7-71c29c977fcmr2497518eaf.84.1796837355015;
        Wed, 09 Dec 2026 09:29:15 -0800 (PST)
Received: from [127.0.0.1] ([20.186.238.36])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d47aa27sm3020328a34.0.2026.12.09.09.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:14 -0800 (PST)
Message-Id: <daed6147ec06ce1641cc135789114ee115868193.1796837344.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 17:29:00 +0000
Subject: [PATCH v12 5/8] branch: let --delete-integrated find branches merged
 onto changed files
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
 builtin/branch.c              |  82 +++++++++++++---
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
diff --git a/builtin/branch.c b/builtin/branch.c
index bb4c52c69a..d608132e57 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -35,6 +35,7 @@
 #include "hex.h"
 #include "revision.h"
 #include "tree-walk.h"
+#include "xdiff-interface.h"
 
 static const char * const builtin_branch_usage[] = {
 	N_("git branch [<options>] [-r | -a] [--merged] [--no-merged] [(--forked <branch>)...]"),
@@ -853,10 +854,17 @@ static int branch_pushes_to_upstream(struct branch *branch,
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
@@ -888,32 +896,84 @@ static void collect_branch_changes(struct landing_search *search,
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

