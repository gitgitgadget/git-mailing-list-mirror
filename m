Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167081;
	b=KFsUH+c08AUyK7x0wtjKVjd800/zp4igdiTDGFHW5WOWPazdEwiHolQKUTkxohpe+VhK
	 Fl6d9il5CxWwriE8JZkSCeqvTYQ+19e78QYMHvMVPjXFks5rpBvcHi3HIHLqhOZr4QgjY
	 Ty2y0NTGHlVzE29GXLhS+ti/Xi6qg24cjp+jHWmWaS37Fd+eDVpQbpYohqcFZ3pAFRP8z
	 73GY5y97F4UNTLAi52FGVpdPS2Im7KoRba2vCzlzGm0LrmPI9qM3lp8M1RE81xVZFPRl0
	 EgYH6XTyshwjplw4URJHWnGB9Ep1CSHAHX8NpzR2a8TQt6F0n+OttWEgywCEtOojdsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=4Uk4ipzMwijXbvoWfVNGFkaM/O1QetWbf1FJTD0PAxE=;
	b=Lqz+tMFb6PXaieHvkM46o8b6x8+yvXVquBuvvofYCXNPJSfm/hW/4xWD41fC7E8P+9AE
	 91qvEQHZDgOkbvfMeloAxoZXslDqZO3/Y1h9DeU9hmVO9khQAyjZZ16k4Jdowtn2AU3jJ
	 AvcuOfpW9beNdi6AGmdcyHbINJkcKMJv+Ga++eSnbw4hBscXKg8rbCABySH8UA9VGHe3Y
	 WnTERAYhM3QosbkQPHnGO4AoTv1y2No5YQQxS2U85to20tmf3iyGMznUQsVhPscF2kpT2
	 rioMxNzugIjFjMdLgLxvxvu718zSc4iMQ37zGwicrBk6llovKw4vvCit15ONtX/h6VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf7LuPd5;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36105606A337
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36105606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf7LuPd5
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866c37181a4so130611a34.2
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 18:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167077; x=1798771877; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4Uk4ipzMwijXbvoWfVNGFkaM/O1QetWbf1FJTD0PAxE=;
        b=Pf7LuPd5Z9mlaRWb6YM5DPUDtNQqY8mg4nAcx4TFQh5x0y6yDYqPNxx+xn33Keyc0B
         tfveBJ8qycB1qmsx4WVbKq3Lq8TsKG4tS8LtEu8TFe+8zs7kUfOREL7lag9Q+b8nlvSj
         S129XdHVYdbiLV8vd9WjZciVoyJlHehZRI/ejdzg9vmz/h7612+jsbAviLfnpQL6iFKG
         yzjDsdq7ym6CLa0fd2XFyrBFrr2iCTx+pl3y0gA29UGScWHI5pzWfneD88LBqVDkqqBK
         VzBtKlaiGpXXYSAVy7VbskB8ST49IhA5Kq+KV3jgx3LvWqweXvp/XIXcYDPeEz6PRZ0S
         mv9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167077; x=1798771877;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Uk4ipzMwijXbvoWfVNGFkaM/O1QetWbf1FJTD0PAxE=;
        b=RPFdhMI2jtsMckfO2vsRGZANObXuHu+3T1tJG/ogE8GT9q8sjSeyyFlnYQgp/AWVuv
         1ZoLaPnnboV3UwrkvM0Db6VUa9LfgdsKo0xn/VnO693erS7BDFpioZY36XEuzUtbJqbE
         4oJYMsbpG4w6LNDK8McKIH+4jKloeFathqXW6MxFfCJtvkZBsnDvyShza7wljK4+sZlp
         afyW17HC0/TGoxfu6B3URc7GuIP9207BZvb7yd2G74cPR48n3RFxhWecj3WIu/U8aMVs
         e4wSxPn3ND9tkw1rRxB/WdlVPhdfxNA8IEKHF+AIu1+rd44NlIq1ZpIu46XAeHtB/wi7
         MjQQ==
X-Gm-Message-State: AB4q+uGvdOrOqv9wWjHlREaFFTBkft5vtEKOEC1XV/O5xBkSn3IjfR2Y
	FkBxkrnP1+R+3dGLidxnAN4eCHLGazZto07RtqFrbUAdRe4LJq5lkxEhAGOe3a4A
X-Gm-Gg: AZFdTZdcQ9ZOCt8t+MLRMDxEYnToKffkqbMUfqXgj1xKCuaebgxltX6ivXttFpnkRYc
	VbAT4vn7d0JxexPFPlLzQxmiLnh5feNFeKwR+soCUTqdUob40p4XfVdjgmef55DYkNOOwwtC5Mg
	v0ToxgyhKKE0/j/EYC9UWXGH6ARq/di0bC0g/EBH5BKlZKuySEUU7ZJmiLCP5Ks+x4YSR2AJh5y
	oqYiI3lhZ7Y5DtWOGY3ORJUC2beBcwWGPNS/PN6THAbDS4yhglI305QnTh7UXKglDjftajQIrZj
	zPHSVfWLFoNULmJ9qTY0iHIvzVk9xwUVk96ncHYWY5Psg58GNquqqaMuKFBma1xzWekFApNmE1z
	FOfBVNjouDkUxzTw4InVUoyId+0cgStKmP1Dz4mqFUvUBATtxeYiBpKEpJjQoP9mBF2oT5qDt5/
	VbSljwPX5ciBjx/0SbxU2fY6LEjRzdcyLBwGoYkQVms1GNDxPrD0GtbliVxl16W/o/WR11KXkEq
	YawCuv/kV2pILjtPBcBIuIKLo04IRw+FU57dsxHuNvHB6IoR3bKC3Ni/9ctNBLk+fjyOolx5ti+
	Td6rGvIAYLVjbJstgk+18MtoQmPkItQNbYAjAKUNxKjhdsDQbM5OPq5zijuWEhMaHetEgMR0dSw
	=
X-Received: by 2002:a05:6830:7181:b0:81c:b9c6:16cc with SMTP id 46e09a7af769-8668402da0amr9390164a34.6.1798167077131;
        Thu, 24 Dec 2026 18:51:17 -0800 (PST)
Received: from [127.0.0.1] ([20.15.206.237])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm18526680a34.4.2026.12.24.18.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:51:15 -0800 (PST)
Message-Id: <pull.2386.v2.git.1798167074196.gitgitgadget@gmail.com>
In-Reply-To: <pull.2386.git.1797913158736.gitgitgadget@gmail.com>
References: <pull.2386.git.1797913158736.gitgitgadget@gmail.com>
From: "Nyan Helsing via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 02:51:14 +0000
Subject: [PATCH v2] submodule: respect worktree config when updating
 core.worktree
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
Cc: Haihua Yang <yanghh@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Adrian Ratiu <adrian.ratiu@collabora.com>,
    Nyan Helsing <me@nyanhelsing.io>,
    Nyan Helsing <me@nyanhelsing.io>

From: Nyan Helsing <me@nyanhelsing.io>

When a submodule has extensions.worktreeConfig enabled, updating
the submodule writes core.worktree back into the shared config.
Linked worktrees then resolve the relative path against their own
Git directories and can end up treating repository metadata as
their working tree.

Use repo_config_set_worktree_gently() on the submodule repository
so the updated path stays in config.worktree when enabled. This
keeps the existing shared config behavior for other submodules.

Signed-off-by: Nyan Helsing <me@nyanhelsing.io>
---
    submodule: respect worktree config when updating core.worktree
    
    Related earlier patch:
    https://lore.kernel.org/git/pull.2035.git.git.1756397539285.gitgitgadget@gmail.com/
    
    This patch selects the config file based on extensions.worktreeConfig
    via repo_config_set_worktree_gently() and includes a regression test
    covering the linked submodule worktree.
    
    Changes since v1:
    
     * Return die_message() through the existing cleanup path when updating
       core.worktree fails, as suggested by Junio C Hamano.
     * Tested on top of yn/submodule-worktree-config (bbf99fea66). The
       regression fails with that topic alone and passes with this fix
       applied. Both t2405 and t7425 pass with the combined changes.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2386%2FNyanHelsing%2Ffix%2Fsubmodule-update-worktree-config-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2386/NyanHelsing/fix/submodule-update-worktree-config-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2386

Range-diff vs v1:

 1:  1aa2bfd7ea ! 1:  62e84ec9a4 submodule: respect worktree config when updating core.worktree
     @@ Commit message
      
       ## builtin/submodule--helper.c ##
      @@ builtin/submodule--helper.c: static int ensure_core_worktree(const char *path)
     + {
     + 	const char *cw;
     + 	struct repository subrepo;
     ++	int ret = 0;
     + 
     + 	if (repo_submodule_init(&subrepo, the_repository, path, null_oid(the_hash_algo)))
     + 		return die_message(_("could not get a repository handle for submodule '%s'"),
       				   path);
       
       	if (!repo_config_get_string_tmp(&subrepo, "core.worktree", &cw)) {
     @@ builtin/submodule--helper.c: static int ensure_core_worktree(const char *path)
       
      -		repo_config_set_in_file(the_repository, cfg_file, "core.worktree", rel_path);
      +		if (repo_config_set_worktree_gently(&subrepo, "core.worktree", rel_path))
     -+			die(_("could not set '%s' to '%s'"), "core.worktree", rel_path);
     ++			ret = die_message(_("could not set '%s' to '%s'"),
     ++					  "core.worktree", rel_path);
       
      -		free(cfg_file);
       		free(abs_path);
       		strbuf_release(&sb);
       	}
     + 
     + 	repo_clear(&subrepo);
     +-	return 0;
     ++	return ret;
     + }
     + 
     + static const char *submodule_update_type_to_label(enum submodule_update_type type)
      
       ## t/t2405-worktree-submodule.sh ##
      @@ t/t2405-worktree-submodule.sh: test_expect_success 'unsetting core.worktree does not prevent running commands d


 builtin/submodule--helper.c   | 12 ++++++------
 t/t2405-worktree-submodule.sh | 14 ++++++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..a8c6481a53 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -2745,30 +2745,30 @@ static int ensure_core_worktree(const char *path)
 {
 	const char *cw;
 	struct repository subrepo;
+	int ret = 0;
 
 	if (repo_submodule_init(&subrepo, the_repository, path, null_oid(the_hash_algo)))
 		return die_message(_("could not get a repository handle for submodule '%s'"),
 				   path);
 
 	if (!repo_config_get_string_tmp(&subrepo, "core.worktree", &cw)) {
-		char *cfg_file, *abs_path;
+		char *abs_path;
 		const char *rel_path;
 		struct strbuf sb = STRBUF_INIT;
 
-		cfg_file = repo_git_path(&subrepo, "config");
-
 		abs_path = absolute_pathdup(path);
 		rel_path = relative_path(abs_path, subrepo.gitdir, &sb);
 
-		repo_config_set_in_file(the_repository, cfg_file, "core.worktree", rel_path);
+		if (repo_config_set_worktree_gently(&subrepo, "core.worktree", rel_path))
+			ret = die_message(_("could not set '%s' to '%s'"),
+					  "core.worktree", rel_path);
 
-		free(cfg_file);
 		free(abs_path);
 		strbuf_release(&sb);
 	}
 
 	repo_clear(&subrepo);
-	return 0;
+	return ret;
 }
 
 static const char *submodule_update_type_to_label(enum submodule_update_type type)
diff --git a/t/t2405-worktree-submodule.sh b/t/t2405-worktree-submodule.sh
index f5c94d490b..f444c85283 100755
--- a/t/t2405-worktree-submodule.sh
+++ b/t/t2405-worktree-submodule.sh
@@ -91,4 +91,18 @@ test_expect_success 'unsetting core.worktree does not prevent running commands d
 	git -C main/.git/worktrees/checkout-recurse/modules/sub log
 '
 
+test_expect_success 'submodule update keeps core.worktree specific to the main worktree' '
+	git -C main/sub config set extensions.worktreeConfig true &&
+	git -C main/sub config set --worktree core.worktree "$base_path/main/sub" &&
+	git -C main/sub config unset --local core.worktree &&
+	git -C linked_submodule/sub rev-parse --show-toplevel >expect &&
+	git -C main submodule update --checkout &&
+	git -C linked_submodule/sub rev-parse --show-toplevel >actual &&
+	test_cmp expect actual &&
+	test_expect_code 1 git -C main/sub config get --local core.worktree &&
+	echo "../../../sub" >expect &&
+	git -C main/sub config get --worktree core.worktree >actual &&
+	test_cmp expect actual
+'
+
 test_done

base-commit: 853bdae27a93482a3a1a93da3d4aff6e287877b3
-- 
gitgitgadget
