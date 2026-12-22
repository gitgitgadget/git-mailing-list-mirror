Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913165;
	b=rSDxwbgof2m59vPbJyf61z9EcYJUYGjlALmFFPIilTllZqCrivhHmEA3eKQakZC3BcaP
	 QG1EuydOKzyRD7C0uqUWE9n79+j6Ic7vMNtmlvdWLVdDy710B9gWJo88J77WOLUcTwXPX
	 rBQFQvIN9Bzy53RilaO3PG2kZ7c0RYSZxszGrOpQzBNzg5tmZWXElrbCVH0efLpfnl6to
	 1epGpy6eEqQNu402F4Ecfwhs+f9jAwdFLQAPKZkU9OTda+tTUHwE6INLBRpBTZS3NvM3D
	 SgjCyp2PbSURUZ4vN9zpWltL50h5OzMn1qw2zahrEawBDpWR3LwK7w76Mq8eGZtAyOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=Xdz5G1Fjura0TtkgpcVdPylB4esTubvI784EBgWsuPs=;
	b=o+g0QK+OHI+T1kfx7dCnIOWqyyzwcGf1khevgkgs9WxxSt+zjcZm2kjU0xHoCU6Nwvx+
	 /SoMJo5UhSCHT8E1AOgeU9BlG0AiamPMc+Wflcx8+iPcPBxSqDb10bKV+U0MCHQk76bDw
	 m3I2iLkhJkDvo7Ke18ayxpgoNZNkzec9m8lsXqQT+D/XTDkjwzaONcn41LcC86+Bd21iy
	 njWShBsK+bBofBBJCzAjMjdNN5ycT8j9X4B/A5Qmp/pAt6wfh9JM9U/3lgZV/jLDcbFod
	 cuMLYlxaDhuPJ2zSGXaW9AcKs7SQB+5UA4I2tVYdhkTWitl14/yOz8DQIadXqTL510A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee2JoWeU;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2B8606A682
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 04:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE2B8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee2JoWeU
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92489d5040fso2860206d6.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 20:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797913160; x=1798517960; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Xdz5G1Fjura0TtkgpcVdPylB4esTubvI784EBgWsuPs=;
        b=Ee2JoWeUKkyVxRoeQLAMsIYSSD5Ehn4bYt4H+fIoBGSBxGkVO6+hhz5jFye/8hNy0o
         0eOEVtqfHGELqeOhjaHVkGVrjurj/iXHaIyjsDYu6fuxxwOadPP7CUS4ZeZ1gWsWN8S/
         FWtWbBiAKqJXjlxw2jf6CD7PBBPK50Tf9jrbaFpBthlxx5UHaXesqQ0Y7TkCxAX2q8Mb
         HFG0CTLZ9WkKm77OMgwqDXdyr51A6ViXJlu2oiGNOxxpr966JOOLuG68Cy8Dsdmt6y+Y
         tQgX+JS9x0cNlqQVewSeWQaV4ll2q3GHYPCiGXDPXsFA8V9FUVnf5W/heBLCWLbwnPHT
         tn8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913160; x=1798517960;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xdz5G1Fjura0TtkgpcVdPylB4esTubvI784EBgWsuPs=;
        b=pbPWIyBV0evZKvtuMvKEhzZbMRNZ5aLshKKK799XmRDx56qkvxU7I2zAh9HbkWHvnI
         HfyWw4jJLRgRFmEn7zVT6hHNec3tFHK4Az/SDwLmUH1wjwLPf0BZYEYjsJa0Q/8tbsZg
         Y/AK+03PlMXl+EioYHfq82Z4tsdVQzmEYaIT3A6l3oR2a3ZYhtJn4YtBdnPKr1q2SUsC
         2VEx4lOvrOw02zPbTwaD7XQFbjqgX2hscAzDyCVEl76LbCmy7aYlqxBJRPVAFRpTWTG4
         peGE8EK8dve+Op1e8QgJ2x/9VNQ2BRZyPHM2NiAD9e0Q9mgD416PjWxwaWQ6AkzGBfU4
         Um3Q==
X-Gm-Message-State: AB4q+uFG0w39p9qSVvM8bdWdCjkdlSlZc02zCo5Na6dE5PR0Hda8ZyL0
	YriIaTvI49ZKugFFjWDzgXZadTMCW+0XPk/BfwvlgeGywInfI5SwzCr/M80zUQ==
X-Gm-Gg: AZFdTZfARNsQGiAC4bhIfwGGQEjqzQ7wPdS3GdTVayDLt9R6HkMmwUZMgiiWctGMFTK
	C+EdQoclk0H8Ug5RDsCuehZWjEt6neSbY71X8wfDP5gsUiVfJQ1ukRQW1AnII0LJMJe7LQ3BAgC
	SHlP6P6NAliqhsvSduLUBP0It1DGNx8X00Vg+5fl5XqFptHe9IMbg5C6OA39zInfpMaFEnKwzX7
	onXN7k5RdsR02iBL/IqZhnbLxD7YFCEAj4vINRR3PSQ+4z1vIto6ZNKfrvPV9CB1YF2P6rmpY+4
	3qJpD2Stf3nbPZtpgf+sGLLBDSPs10pDHT2A+o1x99zcfgIhZ2+/7ilDVidrPdBUZxEAJp8GbtI
	6AZT2H0A1NIwZSIZ0U8b7mU37itKq2o0uP/K5aRqFAaxZu1AcUR1cBxeNODEJhmmA9V1mSILFEM
	NLZn8l8tIvu2++1WXt9m5gHWMoQHugF7TtL37mqLlSgyfcMUOoAd04LU5+UyjGqgV42M2AuuJAf
	reXuJXmkwv9Lbt2BLCXNbMA8WWZ6JqqvtJMZm6Q34Awh1kk9PwsAqTMtB/IssOXOanyQ0yNbBmT
	onKamNdVvOK9SrsMiV+VKq6QkuOC+nt6eyGsl+QqMIMPP9HCqg2F8MEi
X-Received: by 2002:a05:6214:caf:b0:924:90bd:a7 with SMTP id 6a1803df08f44-9249fb7c5edmr21323526d6.4.1797913159681;
        Mon, 21 Dec 2026 20:19:19 -0800 (PST)
Received: from [127.0.0.1] ([172.176.222.106])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef160c6sm71729576d6.15.2026.12.21.20.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:19:19 -0800 (PST)
Message-Id: <pull.2386.git.1797913158736.gitgitgadget@gmail.com>
From: "Nyan Helsing via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 04:19:18 +0000
Subject: [PATCH] submodule: respect worktree config when updating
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

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2386%2FNyanHelsing%2Ffix%2Fsubmodule-update-worktree-config-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2386/NyanHelsing/fix/submodule-update-worktree-config-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2386

 builtin/submodule--helper.c   |  8 +++-----
 t/t2405-worktree-submodule.sh | 14 ++++++++++++++
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..244d6ef916 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -2751,18 +2751,16 @@ static int ensure_core_worktree(const char *path)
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
+			die(_("could not set '%s' to '%s'"), "core.worktree", rel_path);
 
-		free(cfg_file);
 		free(abs_path);
 		strbuf_release(&sb);
 	}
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
