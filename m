Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827845;
	b=cbJe7qAJFBTpqmoh42e7Oo6xOYZrpGLtuejjmKbgrfUYknuutRt3cHTnLZ7Pao8SxrP6
	 rROHvhLdPj9GYrLs2ZVSlH6wTKkk1oYxXdUBix9yIctRtjqxkvF6ZzP9XC01EPV7p+D93
	 VZyGYpdGA7sJaYfP2hDon09KcKdH/C3UhzBnsS0dwC951dBkQOoPWPu0JW5telIF3wfMV
	 6t+E+dZDpZu6jq0gKl0JPSGcuDs7HvXwX/CPjlO7IJbAzbYGJXB5a3QjH/4kH9zJlVV04
	 HE68peyuCuurPYGSiuBjTToTV9b2b/9gAARHN8OZVUf9o00kuSAT6UL8lOl339P0SLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=lDu5tt7NFMi4ENYtOekEOBfmTCsTGXy6y1G6TUHOTiQ=;
	b=1iI9YmjU+Vs9m/miITC0vuArzACTamvDDnyMr5RmQP3CBgh3qBd8C1X0ASe/5pjs7uvh
	 zm6FcBmsAFUG9Z7a7JfssO2vSapaVi/7PzOdikH/Um0813ftYNGI7eDwL68K/8RLl0zqz
	 Mr6x3m8yv+spXdqVqPuxA4VwpmVnxlazpmCO+X2OuSHjp9VobEj5iQ3oOCXatUqL8ccji
	 3I54GNtraVDFtp7rGsi0zh8X0DhuY+BLii420LaNCLQY2s+Tpx17EDJ1AXkIyd9DS+mqR
	 pW96ZatxOXt5j7BA8eyyxSQVGml+bpBUCvI8KAFKOWa2N1TcYr/KANsb1nr8U4LJ1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pG/Ye+Rg";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A73606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A73606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pG/Ye+Rg
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so912102eaf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 06:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827844; x=1797432644; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lDu5tt7NFMi4ENYtOekEOBfmTCsTGXy6y1G6TUHOTiQ=;
        b=pG/Ye+RgOI9f/GEldWAj80/qGFYyYm1OwVXPnbqfP+vUJjK0QWadnggYu+i6v9Nqwz
         9JrqoA7BnDnAz3OdV1t9JxSkyPcaq+L5Wz45PMSWetad937ujN3Kwp4rOOUvoZq7Oqs0
         6LX+BlggcZqG4yEUJZ57oPBkzYAvGEw7Q9GA9LKpgwvTWvaOOySTFoW0Pc2TC6p6OXY3
         5C2TJTXLQw/xSauJcIZGkCQQz6kj4VZkGZsm/F1CHziXl0ZMwrYh60F3Zs2zLzP34LhX
         isyRcYYlNk41qSlh7akGyifk4R0kixPY7c+qmBaBSRqPJl07rbAWEYT4BtAjRqsyfYNH
         Fk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827844; x=1797432644;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDu5tt7NFMi4ENYtOekEOBfmTCsTGXy6y1G6TUHOTiQ=;
        b=woU0ow/VeBHzly1Hr6fuEsWfO70/kGzGnjs1rvZnOI0L+5gbm26Ry8ZTAhYoIUmorv
         fFYow/8eiF1Z8xYACGN8QuBip76xLEIno+ZC98dRmMUzf+Wt32aE/blZnQU0KtbWJb6e
         CTY4hsKgl0u/d5JBnhyMnwVfAYDV5mUPeXbW8hLj8PavIcSbxRFRl7Ny8QX6Ni6d8Fox
         eYNghqDXpi1keZUPHIWW6EfmbGsP5b5sa/Bopolc7+bWBkHi1COIv3Ah7QDWTs1AUiri
         Y6ycCbhazof51Zd1wgvt4biSod2Z6xsICNUvXVq6CTH3p6IscunnPmirqlbJsF7TBHxq
         35jw==
X-Gm-Message-State: APuU4Z+1vMcyi4NFnIoBDDhp2ZYLegTJnWYpsSoPFshiiCxhKnxJfFjA
	KYBkc2TfJmmmsVq67lOwvZvS2ZWqCtwFupq2/tHvdsY+CQ4lnrtb0EyjHfuI5OD+
X-Gm-Gg: AZFdTZckqtxCHdS7r7sLHgdtCFMe0iXCGodyZSBjxpS+j+mOV5YKkTXGaMseuuF7O4j
	YvIlx/g658d7EqkWemCSYOCRGWuMTfC61/s1uo9qFUk2lTw90IvbvvNOmYQRIqPIRjkLYuMg5bH
	bP9r/2+XglIdEiAt6ji0iK6EHmOxdI1Nc6UFPwOlB+PdDULTFYUA7Dtbi36rnopN++XoJQgXO9+
	a88tqDONGgFyWW6+KrV1/+cNQ4NFvMolsfL4D+s5hkEjdpIoLW57L+YC8EwcvhnlUdekLGauXU3
	fZdkXLhbMJlD+UyrCugpVhu274Ns3YVbs/BnEhdmLQHpVq62bYkWAe1FNLUoFF9Li4/vMPRugVR
	2e03vJ9S0CustMro2Jib4G2vnixIkpG2y4JIU6vF6qrtT1Dep/u6k1lpUuJ7kTdNiRCDpNJ1sTb
	fhq1ZrWrOSfd3DzILOeLZQgFqj1pvUxV024pp6yKe/zXy62KcfN490zkv2DLfsOPGUaweDyUiv5
	V77+abcqtvAhX+S4FLBGCALWcGXjqNRygwbIkDhG39GO7FGv9xwcQ+xihZ75yB4iT748N2MhuBF
	o9maP6laUtAdY5TvPy03HGGsDNc3M0dM
X-Received: by 2002:a05:6820:16a0:b0:71b:187f:21c3 with SMTP id 006d021491bc7-71c29a1adc4mr2288673eaf.42.1796827844083;
        Wed, 09 Dec 2026 06:50:44 -0800 (PST)
Received: from [127.0.0.1] ([20.40.212.244])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm2193718fac.10.2026.12.09.06.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:42 -0800 (PST)
Message-Id: <0f3b742865063956faaa7faf38ed3c48137ba4df.1796827838.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v5.git.1796827838.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 14:50:36 +0000
Subject: [PATCH v5 2/4] submodule: resolve symlinks in submodule.<name>.gitdir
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
Cc: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

When GIT_DIR is specified with a path containing symbolic links,
'git submodule init' and 'git submodule add' generate a non-canonical
path for `submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
resolve the symlinks in the path.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 builtin/submodule--helper.c                | 16 ++++++++--------
 t/t7425-submodule-gitdir-path-extension.sh | 14 ++++++++++++--
 2 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index 800950e2a5..2bfcee1d9f 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -510,20 +510,19 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
 static void create_default_gitdir_config(const char *submodule_name)
 {
 	struct worktree *wt = get_current_worktree(the_repository);
-	const char *raw_modules_dir;
+	struct strbuf raw_modules_dir = STRBUF_INIT;
 	struct strbuf tmp = STRBUF_INIT;
-	char *modules_dir;
+	const char *modules_dir;
 	struct strbuf gitdir_path = STRBUF_INIT;
 	struct git_hash_ctx ctx;
 	char hex_name_hash[GIT_MAX_HEXSZ + 1], header[128];
 	unsigned char raw_name_hash[GIT_MAX_RAWSZ];
 	int header_len;
 
-	raw_modules_dir = worktree_git_path(wt, "modules/");
-	modules_dir = xstrdup(is_absolute_path(raw_modules_dir) ?
-			      relative_path(raw_modules_dir, wt->path, &tmp) :
-			      raw_modules_dir);
-	strbuf_release(&tmp);
+	strbuf_realpath_forgiving(&raw_modules_dir,
+				  worktree_git_path(wt, "modules"), 1);
+	strbuf_addch(&raw_modules_dir, '/');
+	modules_dir = relative_path(raw_modules_dir.buf, wt->path, &tmp);
 
 	/* Case 1: try the plain module name */
 	strbuf_addstr(&gitdir_path, modules_dir);
@@ -591,7 +590,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 
 cleanup:
 	strbuf_release(&gitdir_path);
-	free(modules_dir);
+	strbuf_release(&tmp);
+	strbuf_release(&raw_modules_dir);
 	free_worktree(wt);
 }
 
diff --git a/t/t7425-submodule-gitdir-path-extension.sh b/t/t7425-submodule-gitdir-path-extension.sh
index 02123b8468..65a61edb09 100755
--- a/t/t7425-submodule-gitdir-path-extension.sh
+++ b/t/t7425-submodule-gitdir-path-extension.sh
@@ -57,7 +57,7 @@ test_expect_success 'manual add and verify legacy submodule gitdir config' '
 '
 
 test_expect_success 'gitdir config path is relative for both absolute and relative urls' '
-	test_when_finished "rm -rf relative-cfg-path-test" &&
+	test_when_finished "rm -rf relative-cfg-path-test relative-cfg-path-test-link" &&
 	git init -b main relative-cfg-path-test &&
 	(
 		cd relative-cfg-path-test &&
@@ -74,7 +74,17 @@ test_expect_success 'gitdir config path is relative for both absolute and relati
 		git submodule add ../new-sub sub-rel &&
 		git config submodule.sub-rel.gitdir >actual &&
 		echo ".git/modules/sub-rel" >expect &&
-		test_cmp expect actual
+		test_cmp expect actual &&
+
+		# Test with GIT_DIR containing symlink
+		if test_have_prereq SYMLINKS
+		then
+			ln -s relative-cfg-path-test ../relative-cfg-path-test-link &&
+			GIT_DIR=../relative-cfg-path-test-link/.git git submodule add ../new-sub sub-sym &&
+			git config submodule.sub-sym.gitdir >actual &&
+			echo ".git/modules/sub-sym" >expect &&
+			test_cmp expect actual
+		fi
 	)
 '
 
-- 
gitgitgadget

