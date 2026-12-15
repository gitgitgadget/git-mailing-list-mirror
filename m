Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355032;
	b=RL5+OlZKAER4R34/VXx1D4Dz8yBqJoiX2K7qPwOYt7BNEAlB4DP41qF1jJNuF/0PyUqI
	 oUuok361fb0HZj5LC5Darfi0Kjk3mekNiyzZ0WJaYV+RHFtjF1ZaOVf6Y7puh/oghkYg3
	 eKJDqsmMojpMcYpvWhaF7SJuUl4k0lXNVfFAI6DG3miWCDGi1CHeXol+WyIOcsYrmgrKS
	 28ZQjV5tOZkRMn4d7thn1AWat1z9U7TkYXgADUjs3J0YMMDPVnxzRBtAKpmXwzeVl0b5R
	 g/1is1+U1UsCtAlvvGCtBYKOnJ+uD1bQjt2+ANWKqJgnzSaKJDCISR8RPA1pu35YFhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=3M0sxC7XBFU84Dj/mw2dHc9gBhgKRp5rnDjU9GSN5bY=;
	b=dtdNyYRgg6IUm673UyBK/+uJITjmyujvs7eMNsgQ36ZtXCCai3AFZwegxtgei42AO3GC
	 16UYl32dZQaMJrEuq6Ga/BS9RcssjbfAu3Haf/5ma+Td2TCoEDYtttJcDpCY1Ubjp6WEk
	 JfBnzmN++l7tYqfjOZmfDW4wAWw7nh2ujtgcqZYdhSeaueh/vy1gcVyaa3J2dWEmH1BRG
	 74fqstNGyRqOwaBJO4zs8lmd5VF7QZFzmQTIJM+kZvkx6yplNqLHPp+0DBT5W/n3tiVAo
	 mGsZlhNhdJd82jMa8BfAvB/Vdvld81HyxXG0GUTRyJYBXPFi/TN39v0gjNDNZ+CEERQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqehGTgk;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987CE606A327
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 17:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987CE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqehGTgk
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8643e92736eso615435a34.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355030; x=1797959830; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3M0sxC7XBFU84Dj/mw2dHc9gBhgKRp5rnDjU9GSN5bY=;
        b=SqehGTgk1weedZsDIKjdBxo0sqglsPSPoNXdXtE3pQj3EkAxrglMyDajsAl3YuniON
         P+uDH6xpeI68dIhr9rgsEVPdabF8TBqGv4xp2gCcz3DLVdPNZGndFgxjijALFIOoSV6g
         Fn5/x2O/BSKOTdZ5GO0PGGHKcmZgUI80Ws+lDhbMWV0h3poM9mgZ70gQyUiuCEbshth7
         lGmRFTREBZ7xyEU9lOZMU7ZuGXthy7mO5rSb5Ox9E7Oay3fBgeDV+0O7QZbY9SQL2kvU
         mj+FYEg9yfrD2xsONH4NXhA9qCziIk6+u/+lOOqnIjl7UC+KzHVy+rwdT5p9qT27IzS7
         KfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355030; x=1797959830;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3M0sxC7XBFU84Dj/mw2dHc9gBhgKRp5rnDjU9GSN5bY=;
        b=HPMMvJch+srl8hsex+/qZE2srBpONInkFXtrOSK/m+MkQ88Es0h8Mi+OdvJRpRiu16
         6U7YPDAtivw13QSFSU0FhwJjNO5OK84y3VrUs+p56ydWKRr2uCuEKBBd9rGE1ngGeYy3
         U0qWw6gjUyE89H3yQHAUJ/HEFr4yd4VVEtT6IqpBu+qCgg46rJLuaVcak/gugJoush3k
         8Ejixhpfl1D79bBnbzAlcGDvMr2JjEloY4mNX8ng26eSFDDZKHAdUagPfD5cg+83DeGc
         fCCvhdavZtoSPNzrtfbWULoM2+xoXQBqDG2OY4XmEN6JwKZVrRmxZnRghJ7p0ifvHJAd
         2DVw==
X-Gm-Message-State: AB4q+uG1e0RJak+ne9L8BNarUngekKHSjmHbcEBU1CoIpLaZVZjddzCu
	z+ELD/h3pcb4oMNwD26hOtf0OHdvAhXTXuSq5QEzFGbLi2lv15lMcAv1XFo545BO
X-Gm-Gg: AZFdTZdGY7mlZkYeG8bdbGOpNgcWEhd3+wVMNtqknjpNDPEuSKvx9STBoGUPzz6VlyN
	e8i5wTGaXSd6crUsW73LcO6NAV5Rf5w/m3w8MJzkNORNNvOMAUoP/Ql13i3LyBhIbwyM0LGM6+d
	i1Zkxni7+myVdbJ0lh7DtZgSVoj8F2vU8PWz5C5IRYoe727kvhQULBShNaFf8F/QHqVJM/iioj+
	73FHU6m+sa1B4TSKddRdyhI2tozGF8J0XbJss1X4ffMDmAp2JZLTOKP5gH+heHnW70Aimq3Muy8
	oPef82t+b8n9UPzAt5PnfiE22/+jiCSkTcZHZdcOxD0SODOLZAcVz1/GOrOK260q/IumbOK+LUJ
	TcNK/w/knN9d4W4hXZBIovlqugPJB6Lgbug/0XfXIcivW+RXab3Pnxcyy89W3skb/5iJzmBS7ob
	hFD+7+PbS7fJuZmtzmmPpHob1tuBvHzrApDACRB1Pw48Ts0R32rO/+VUGegzwU297fEJSEQS3Rj
	GJa/Q6tjkrtZ8jR1ikHX24uCDcviiPFKxNgjDwBp02G66Cb0C8yiEv8TxPcUCIaGryR2Z5fUq1s
	8OYMANPid+kykNpCbRE0YJYnOfcCPg==
X-Received: by 2002:a05:6830:916:b0:80c:6371:21fb with SMTP id 46e09a7af769-86579927825mr2446347a34.16.1797355030504;
        Tue, 15 Dec 2026 09:17:10 -0800 (PST)
Received: from [127.0.0.1] ([20.83.39.98])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm2569657a34.22.2026.12.15.09.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:17:09 -0800 (PST)
Message-Id: <78184163313a544b76afa8568b8f7d2160f077ae.1797355022.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 17:17:02 +0000
Subject: [PATCH v2 4/4] rm: stage .gitmodules removal on --cached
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
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

'git rm --cached <submodule>' skipped updating .gitmodules altogether,
because remove_path_from_gitmodules() edits the working tree file,
which --cached must leave alone.  Use the new
remove_path_from_gitmodules_in_index() instead, so that the section of
the removed submodule is dropped from the .gitmodules blob staged in
the index and the index stays self-consistent: it no longer declares a
submodule whose gitlink has just been unstaged.  Both the submodule's
working tree and the working tree .gitmodules file are left untouched,
and the command now also works without a working tree, e.g. in a bare
repository, instead of silently leaving the staged section behind.

Update git-rm(1) and t3600-rm.sh accordingly: cover the no-working
tree case with a test that runs the command in a bare repository, and
check that a dry run leaves the staged .gitmodules alone, that
sections of other submodules and comments outside the removed section
survive, and that a staged .gitmodules that is not a blob is refused
instead of silently ignored.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 Documentation/git-rm.adoc |  5 +++-
 builtin/rm.c              |  9 +++++-
 t/t3600-rm.sh             | 58 +++++++++++++++++++++++++++++++++++++--
 3 files changed, 68 insertions(+), 4 deletions(-)

diff --git a/Documentation/git-rm.adoc b/Documentation/git-rm.adoc
index 67061e961f..c64eb01b13 100644
--- a/Documentation/git-rm.adoc
+++ b/Documentation/git-rm.adoc
@@ -159,7 +159,10 @@ still uses a `.git` directory, `git rm` moves the submodules
 git directory into the superprojects git directory to protect
 the submodule's history. If it exists the `submodule.<name>` section
 in the linkgit:gitmodules[5] file will also be removed and that file
-will be staged (unless `--cached` or `-n` are used).
+will be staged (unless `-n` is used).  With `--cached`, the section is
+removed from the `.gitmodules` file staged in the index, leaving the
+working tree file untouched; without it, the section is removed from
+the working tree file and the result is staged.
 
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
index a371ea690e..7f30805382 100755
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
@@ -391,7 +392,60 @@ test_expect_success 'rm --cached leaves work tree of populated submodules and .g
 	git status -s -uno >actual &&
 	test_cmp expect.cached actual &&
 	git config -f .gitmodules submodule.sub.url &&
-	git config -f .gitmodules submodule.sub.path
+	git config -f .gitmodules submodule.sub.path &&
+	git show :.gitmodules >gitmodules.index &&
+	test_when_finished "rm -f gitmodules.index" &&
+	test_must_fail git config -f gitmodules.index submodule.sub.url &&
+	test_must_fail git config -f gitmodules.index submodule.sub.path
+'
+
+test_expect_success 'rm --cached updates staged .gitmodules without a working tree' '
+	git reset --hard &&
+	git submodule update &&
+	git clone --bare "$(pwd)" "$(pwd)/bare.git" &&
+	git -C bare.git read-tree HEAD &&
+	git -C bare.git rm --cached submod &&
+	git -C bare.git ls-files >bare.ls &&
+	test_when_finished "rm -rf bare.git bare.ls" &&
+	test_grep ! "^submod$" bare.ls &&
+	git -C bare.git show :.gitmodules >gitmodules.index &&
+	test_must_fail git config -f gitmodules.index submodule.sub.url &&
+	test_must_fail git config -f gitmodules.index submodule.sub.path
+'
+
+test_expect_success 'rm -n --cached does not touch staged .gitmodules' '
+	git reset --hard &&
+	git submodule update &&
+	oid=$(git rev-parse :.gitmodules) &&
+	git rm -n --cached submod &&
+	test_path_is_dir submod &&
+	test "$(git rev-parse :.gitmodules)" = "$oid"
+'
+
+test_expect_success 'rm --cached keeps other sections in staged .gitmodules' '
+	git reset --hard &&
+	git submodule update &&
+	git config -f .gitmodules submodule.other.path other &&
+	echo "# keep me" >>.gitmodules &&
+	git add .gitmodules &&
+	git rm --cached submod &&
+	git show :.gitmodules >gitmodules.index &&
+	test_when_finished "rm -f gitmodules.index" &&
+	test_grep "^# keep me$" gitmodules.index &&
+	git config -f gitmodules.index submodule.other.path &&
+	test_must_fail git config -f gitmodules.index submodule.sub.url &&
+	test_must_fail git config -f gitmodules.index submodule.sub.path
+'
+
+test_expect_success 'rm --cached refuses non-blob staged .gitmodules' '
+	git reset --hard &&
+	git submodule update &&
+	oid=$(git rev-parse HEAD^{tree}) &&
+	git update-index --add --cacheinfo 160000,$oid,.gitmodules &&
+	rm .gitmodules &&
+	test_must_fail git rm --cached submod 2>err &&
+	test_grep "staged .*.gitmodules. is not a blob" err &&
+	test "$(git rev-parse :.gitmodules)" = "$oid"
 '
 
 test_expect_success 'rm --dry-run does not touch the submodule or .gitmodules' '
-- 
gitgitgadget
