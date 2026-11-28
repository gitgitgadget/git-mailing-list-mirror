Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903563;
	b=qU8JZO2MD3zwuvryd6RKL2pJMAYc63Em/2h9ZNIN2M4tSHLQXqe0eWnbzZSG9ltoT0iv
	 znwW9TXRKgC7o5RDZd5lIjY4LU3LsjtQfwQfaZABXVjyv+9is/o0CnEraOINE84L2Py0v
	 Po0+nY4gRGN5F/CCZdKB/rqAlZscM+0yPYwcw/lNf7EHTSKoqf0Nw12lU4zBDPctCLELL
	 G30wIVjOXpDDlHQ74pIObNVNzZxMUa1OGTMB/UQleGfJCyWb9VsNP/jD1gUvPsUliC+Vg
	 F1L9M+3NGqMM0yA8gjRLy4hySNVgdCYKnlEguD3v2RtqglLY4LxU6UkIiqBzWaURNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=wfd4yjBtygJ8e9S7Mdartwq2gRxK0/tH3f6ytffYzfk=;
	b=T0BtPC6GNT3J7aWrttG0kiGVDGkN1VwM5YcbgbC/5YcrhlzTFsECTacI8rbxV+SWtRmu
	 f2fCnmHkT1mgym33aQTXVvR8Omu9r3dgjYzQTnw7PNUo5+Y+DE0N7RmIRv1Zmf+z3FkLK
	 98O1RSDPLPVoQyXODI32aByDFkUr0GVS2Wd62JdP2GTgv1bSPPpbE5Q1ScPAWkPdSQ/gL
	 t58Eh16PRJYsONZee2RbSVjz1hhn4nk/yzsXLZB5usTimZtyErZPFX6kwtqJ4pq0peG7C
	 Kn1AE/SRkDWF3aA+VOqMVtqJBjO9danQLYD3ADvWJ72xzZZKxlcuq4kgeF1v/BC/Dbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0HNrAIa;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C983E606A335
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 22:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C983E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0HNrAIa
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so8484277eec.0
        for <git@vger.kernel.org>; Sat, 28 Nov 2026 14:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795903562; x=1796508362; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wfd4yjBtygJ8e9S7Mdartwq2gRxK0/tH3f6ytffYzfk=;
        b=r0HNrAIasX05N6s6Ud8aRpYNXpKeJqjd+H8Ta1QFLw1rjaXDcQ0oOpzhrZuvp8G1z0
         +TARTip1JxFnv30u/qiCuhPxI/f9bwx1kj3LbaQNEYVckP22gtFyzdirB3bRyBwTqnSC
         aeR5K9Z4hMhMiu4YdzN2YjlOPxwbzNABNQCVW/EbHq0FsTSYsQ+9mRN/sNz5jjgKcx8x
         oy16ZalPmmAEQbIq5wzELPt1UBdz3+dgoxfQL76iV8JSYrNDtKuui9cbJyfFk6xR7HZr
         SIW8i4nfPtYLgRQ+6thgPreBNbq/Wsv5TGuawFJoxvZLrgCKrDRPNWxERGVeF4e3H4bF
         ZbqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795903562; x=1796508362;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wfd4yjBtygJ8e9S7Mdartwq2gRxK0/tH3f6ytffYzfk=;
        b=Zsu+jcOZ4BTJMsGS8sgA4qhxhBUVfw8zBVKE/CQz3oNOKyRGdy2GZAY19WYSIQDPvn
         3njz4ABrk+kOfPAD9vkZ8LBxhJ8MJKEdBvs/edZp+fsY+8GnGey3YMVt+0dUfjRlEqPi
         j7JhHAU9o8Mds9d+rXC0gGMy1mijkb04HyBi1is5b4Vce1hZ5XRcyWA0Mgv41Emsk7zJ
         fL7MOjtphXJbkYQcdgwLGBjIa7E+xECwEvb38QyFy8oSfcHYT7wYuG01M78mMIwbt3f+
         MxYByGSxVCGxZ6F+qFPJnWhN+nvPl8amURp96dgaJTDgbMEkcBp/y8qihyEiJfzXw6QA
         nC1Q==
X-Gm-Message-State: APuU4Z8WkMQlY7xAtIfxQb6xiz13sgtajDkpKM2oahI2xTqF85Jf4ACF
	W0aSjUBDwfhSI7fHx5Tq9NYtTRcN0NIO1lfo+bheNdwV/UgH5UnCsa9xjGHWBflJ
X-Gm-Gg: AZFdTZdaPFyxSBlRFr4xVoHyTrEwaPGAZnvg/c/bpPzf4nSsBKlK3S9i6Zk9IrZayrn
	iIjneg0y58NXWd2fJJ6Uik4nzItE3IrgFM9bXamnnpmij4Vq9yZKMWj0KyMa5+yh7PGJqcxhBo7
	2PBMH4mbktLzymwgpVyydcgYXn9F1BBR4zQUuletf4FB17ROu8l1SPf4VPOtm7gOQ5qHYPgNOZ5
	opHmoQjrx1oBWxFb1NzJO2ZbiVL4wcWSt69h58mWW30pdu05ZFEAyIFAp+hYcwsyKio3d+qbuho
	7fOPLQZJrt7Vxo3+by/32LBzg0bLNdk10clm1+O7Jtt7tTel4iMKlk3fVa381JE3MaVCKQdCR5M
	tQRYqHxbqIQLAbBL1UcZWUaEvRekFvH8e4iugzaF7v6bNm8HoomAcgzBz0oDjVEmJKvwqW9ILaE
	9Cb4KloDnh7XdbwgxQ5sM7/yDqQXSTc5PgQqUA9+XO2W3Opkjy3bleHuz/Ub1+EF69sbSSsX9Ul
	SNjomV8Yq+7qVbd+VCldiL3aHF7U0rz8opx2P9BEZ2J3Ou95Fip6T6ldnm+HQ6+Hm3R/+8fkbPs
	1Edwp5WWLZF/IKgBZQLQCl+Qqw78td/aDw==
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr21719563eec.37.1795903561843;
        Sat, 28 Nov 2026 14:06:01 -0800 (PST)
Received: from [127.0.0.1] ([52.160.138.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385665f21aesm100029654eec.4.2026.11.28.14.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:06:01 -0800 (PST)
Message-Id: <594eefeceb153141b84585b7a0aa318631fa6dba.1795903557.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2306.v3.git.1795903557.gitgitgadget@gmail.com>
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v3.git.1795903557.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 28 Nov 2026 22:05:55 +0000
Subject: [PATCH v3 2/4] submodule init: resolve symlinks in
 submodule.<name>.gitdir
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
'git submodule init' generates a non-canonical path for
`submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
resolve the symlinks.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 builtin/submodule--helper.c                | 15 +++++++--------
 t/t7425-submodule-gitdir-path-extension.sh | 14 ++++++++++++--
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index c20540497b..9faa532854 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -509,20 +509,18 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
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
+	strbuf_realpath_forgiving(&raw_modules_dir, worktree_git_path(wt, "modules"), 1);
+	strbuf_addch(&raw_modules_dir, '/');
+	modules_dir = relative_path(raw_modules_dir.buf, wt->path, &tmp);
 
 	/* Case 1: try the plain module name */
 	strbuf_addstr(&gitdir_path, modules_dir);
@@ -590,7 +588,8 @@ static void create_default_gitdir_config(const char *submodule_name)
 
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

