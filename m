Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243940;
	b=XFZ584S+3ldp/7IIXSofd1UvEr2WHik8Dufbch7u+lYkXUlfcHOrf3qN51sl9LDMdaEp
	 HwLhB145nkmt14JBXmCDoqJ4vqH6RN/9Ux9/HCCzQ9XBS/1LJBW10y8mBKP/3sHjSbdLT
	 b6GTyPleRqSnBlsScEwindd+mrlQyrCSS9ENRzcFGG0lJjH6oqa9cmPYRmUmE/0Wj+vvj
	 2mpT9clofkjMHGkcSiMRYljnnGZMJD7SQUkf7UXsqf4YhIOy44ruofBN6PMHoQg7NWeSm
	 z1+ChH3F9RS7DF1yti2faZi34uax2sHjwK3KdMtGBgW8g6uofEm1hhF9aaBMvwPs+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=K0IKAvKxhTxaSg1SxzLQP1dWVmQIk/cxDxViwu6mhtQ=;
	b=LJopkP+mWmPPMDtZm1QsxZwhYoRYYHKthYzBe3wYEZCEgDAGBN4Ag1Jl1zLRsQzqyt96
	 1/9PWUUkU1P6iUrAusRnbvNEanKfpQbNkS7kulPPDpDPFMxxtO7tDNNjEjKN+vQstu/t3
	 Ryt13tfZnVh3KySFGD7z4WpLCm9LB1MnirXNZlPp8owWscguSA4dzeo9CVk6lHjfzf1a+
	 1ggKOpXN/jrFor54U8pZwYH9f4oTo83p81IUTPt76GrzXHkCDyNkWKOwawbx1Z1MdhIRz
	 jf8O97NJq2dcFBDKOCv1RLIB7ciweEwMgbtJnoCGPnPDe8NlP6bU5eUSKpC686V2sCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3QCzggo;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A3F606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A3F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3QCzggo
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so3342361a91.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243940; x=1797848740; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K0IKAvKxhTxaSg1SxzLQP1dWVmQIk/cxDxViwu6mhtQ=;
        b=w3QCzggo/N4W8eZLnTdNpJf1aFgL4fMYnnabV6GLaFATikBdvtpLXRr24m9TODL7EJ
         mRsg/8Tu3MuJn1361MM0zMi1BZX5rmPLEfUICeA5ydGwErFvJnlO2P+6lBMboq95Pfqg
         vVEIcO+YfrluV+2iWtCU9I16PT5InjREoRRgi8XI6iExg4pTwkyLPFKr7a7g40yH+Vt4
         PWoNgz8ecouiM96hpu8pbKeO6k643ckZtbtgr8QAiw2aY/3Mo40czfdGNXavifUHMlxY
         Xgtoq/v7fRQaUCw8lzMlFvrjPkDvZotALIrjFyHXCRumIGH7akpGoFANQZ9ZqNLrzX6r
         2oFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243940; x=1797848740;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0IKAvKxhTxaSg1SxzLQP1dWVmQIk/cxDxViwu6mhtQ=;
        b=r2Nrv+z5jxIaybQPfMeHxWWEht7XsebyIdjdsQUTuZHysTQ7P0BFrUoP9ihdM+Pl35
         fmnixG6JKdmD5D5kLF+ABlZfHQ2fJEgH0lSOk5ZAnq5szL3pknb80PVYakp+B0RgO08/
         lMuNaHoL9zicj2kccK5vuwJQ6io8qgLRqMWdk4jKlOOX19PehEkBIoS3Z/8tl7IScQQ5
         VUV2cbxLmP9LnBJS5vzGY32UM3aQGEGu799Ij4o2sjQu5SIQM6Fr7kOL8zwv7rMhjBfw
         73kHNRlklFbDBH/oHXXfzx/ZphHJMkR78KLmgdjJOEQ1dPxjogPbWkbR2/evZ/P31jld
         jdLA==
X-Gm-Message-State: AB4q+uGOwo4fuF4DI4U5O+fF5Zu4B+hSRHl6av/gDi1cI3Awe5nqo6rj
	6tKjgtGuIaEqjFrqWnCuOif2eDdCzRliTDK5Wl5AIZTbwfwxcGD8EDGdXpznRSo/
X-Gm-Gg: AZFdTZf7Xr25GrfsmO/XZGGYpuy1o4seUQassUSLOr2OpxVYoKa/eqNvduQ/fOa9jRz
	wdiAUU3zev2RAA4coECtAQHORdHFbpsi9UVF76JjNePFfXa+ZIM5alSe713U382bSBJijIRo4rO
	wbBD3BP3tstO5fV/Lq0CfcA4XXVo2l6mrv5UMxXO8+QLStRgH3s9v75yfHqnyYv8GMdi4o2KPAO
	A1v9T2VzQ85cFZS70ZUKBZ32SAypOT9DcrbUzWGlgXnuoyi3bT1RWQP25NlIZHf9/V7NVb+zQCy
	8e57XXbtllK4BiZ3rYUTPg9Bl5qOrW2z53t/DTMjlBsQ67kIXk5u829NBqN/82Fbzye+1+fWH7q
	tzA0i0xrb4gptyyB0hRS5CKEXynPLSvoL5HeDzwMrcdxocCHPnYBpoMtQbr673hyVLGG9chpapH
	vTqv0BR80sFUwDFj+EFqu5IdeL9BB1MTw54kzHWxDR3JoYOAwjweeg+6O7ZnApdAKtUH/YovZWe
	2s7xkSTkc2AcNcxPo1R/+lCBBv2xJEPrleGe2rVXUcsIJMli6PgK5aG1rvcdK2GTwUInDgb5Kvp
	V37EHMLY3dYc68FHwLNpqxPrzHcKQHTj
X-Received: by 2002:a17:90b:1648:b0:3b5:29e:11aa with SMTP id 98e67ed59e1d1-3b8dd8d9782mr3630616a91.43.1797243939471;
        Mon, 14 Dec 2026 02:25:39 -0800 (PST)
Received: from [127.0.0.1] ([52.190.141.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f1f9sm16893352a91.14.2026.12.14.02.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:25:39 -0800 (PST)
Message-Id: <234aed6b0e4e09167ea0a31e6e45a42a69a1307f.1797243932.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:25:32 +0000
Subject: [PATCH 4/4] rm: stage .gitmodules removal on --cached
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
Cc: Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Previously, 'git rm --cached <submodule>' skipped updating .gitmodules
altogether because remove_path_from_gitmodules() modifies the working
tree file.

Use remove_path_from_gitmodules_in_index() when --cached is given so
that removing a submodule from the index also stages the removal of its
section in .gitmodules while leaving both the submodule working tree
and the working tree .gitmodules file untouched. Update git-rm(1) and
t3600-rm.sh accordingly.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 Documentation/git-rm.adoc | 3 ++-
 builtin/rm.c              | 9 ++++++++-
 t/t3600-rm.sh             | 9 +++++++--
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/Documentation/git-rm.adoc b/Documentation/git-rm.adoc
index 67061e961f..1db0363ec1 100644
--- a/Documentation/git-rm.adoc
+++ b/Documentation/git-rm.adoc
@@ -159,7 +159,8 @@ still uses a `.git` directory, `git rm` moves the submodules
 git directory into the superprojects git directory to protect
 the submodule's history. If it exists the `submodule.<name>` section
 in the linkgit:gitmodules[5] file will also be removed and that file
-will be staged (unless `--cached` or `-n` are used).
+will be staged (unless `-n` is used; with `--cached`, only the staged
+`.gitmodules` is updated, leaving the working tree file alone).
 
 A submodule is considered up to date when the `HEAD` is the same as
 recorded in the index, no tracked files are modified and no untracked
diff --git a/builtin/rm.c b/builtin/rm.c
index 081d0bc375..c3e092f7e1 100644
--- a/builtin/rm.c
+++ b/builtin/rm.c
@@ -410,7 +410,14 @@ int cmd_rm(int argc,
 	 * by then we've already committed ourselves and can't fail
 	 * in the middle)
 	 */
-	if (!index_only) {
+	if (index_only) {
+		for (i = 0; i < list.nr; i++) {
+			if (list.entry[i].is_submodule)
+				remove_path_from_gitmodules_in_index(
+					the_repository->index,
+					list.entry[i].name);
+		}
+	} else {
 		int removed = 0, gitmodules_modified = 0;
 		struct strbuf buf = STRBUF_INIT;
 		int flag = force ? REMOVE_DIR_PURGE_ORIGINAL_CWD : 0;
diff --git a/t/t3600-rm.sh b/t/t3600-rm.sh
index a371ea690e..f773ef8970 100755
--- a/t/t3600-rm.sh
+++ b/t/t3600-rm.sh
@@ -301,6 +301,7 @@ cat >expect.modified_untracked <<EOF
 EOF
 
 cat >expect.cached <<EOF
+MM .gitmodules
 D  submod
 EOF
 
@@ -382,7 +383,7 @@ test_expect_success 'rm of a populated submodule with different HEAD fails unles
 	test_must_fail git config -f .gitmodules submodule.sub.path
 '
 
-test_expect_success 'rm --cached leaves work tree of populated submodules and .gitmodules alone' '
+test_expect_success 'rm --cached leaves work tree of populated submodules and .gitmodules alone, stages .gitmodules' '
 	git reset --hard &&
 	git submodule update &&
 	git rm --cached submod &&
@@ -391,7 +392,11 @@ test_expect_success 'rm --cached leaves work tree of populated submodules and .g
 	git status -s -uno >actual &&
 	test_cmp expect.cached actual &&
 	git config -f .gitmodules submodule.sub.url &&
-	git config -f .gitmodules submodule.sub.path
+	git config -f .gitmodules submodule.sub.path &&
+	git show :.gitmodules >gitmodules.index &&
+	test_when_finished "rm -f gitmodules.index" &&
+	test_must_fail git config -f gitmodules.index submodule.sub.url &&
+	test_must_fail git config -f gitmodules.index submodule.sub.path
 '
 
 test_expect_success 'rm --dry-run does not touch the submodule or .gitmodules' '
-- 
gitgitgadget
