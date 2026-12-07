Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687122;
	b=xPsuOzJF7G4TPj5t8UVY6Pq/j5UMYBgwtTSf+jVY6kkUVK7PhD9AnLpCJwgGoJsUjk2e
	 EIWK/FHP2XPbnK9deWza4jrGk5GbbnY+d/DV8vsntIyt78yXehHGzytjBwYmktLH5f2hx
	 dMV1j49h4aOEm7TkNI+zQozLmL3seGAv2i8dYavviQq5oR6tV2ZpnzYKEVIjRMmx1ftid
	 rN7jxk8nsvJrTLih/+7RXFlMU5Xo2qzA2XBPWOe0pslVKp8xmD820xEwB0KNtoyVI2c1S
	 yrf+cd/HTywZRSYXten38pcThlkF6asOJ1RrcqtYP0Oxz/nA9cjc7qggiKLZMKUEEaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=x+pH3c5bGgJiVYQgCJM5N3ksicLMxxX5Y4X6/M/sQ4M=;
	b=M/fd45ytzxXi+jAeIJpHCqZGMqbK9lIarTNz0h3aPO5IWaEhFpTZz1/G4pbqMHK6p+T3
	 un8j9vJm+r8HuM2gs83jEwjxHC4Bp5YYFncWHmuw1k4+eeMnFbFfVMFuc18iC7PvwZObl
	 5nISTScWSjq/aFXUAVSsZ+bN93rt4y3gfSLG9UtQ/SXypB5Gx98eG4JTYMPWX1tYCMSrx
	 UfnA9QzqiDp9xFqSRpDdBQ71AzwxiWnW8KNw8olSSC/cV5sthuKB6Tbnebw7gg5SHYX66
	 bT1uuU0TdmcowgppGFxjgJtbTpAqiy2l+BZlMe/LZoK0ZaUkYYg81gisVjvB7rr1e5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BW3u0Lqu;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B28D606A32D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 23:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B28D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BW3u0Lqu
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04f61282dso23462245ad.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 15:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687121; x=1797291921; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x+pH3c5bGgJiVYQgCJM5N3ksicLMxxX5Y4X6/M/sQ4M=;
        b=BW3u0Lqu81c2nCbY9R84vL1NlOjW1Ys9mNgn4ADGkdI4Dzi7wTPefwviwhwlkKiA+u
         BEpIjWV5lMPyPvMcpJA3GxWxaBZ6ERC0GoYirtKzCwXWki+iDJexJ50G+rfpqVGF1oQ/
         9Trm7PqIH+qOfgVQBp1kvHrZWXGuMQ/vAP0lMNDjWit0CFo/AR6ScHM/6kmoTHN24pv+
         yBUbfyRG6yezJ8qJa3WHB0rUjrD0a1hwuOFXK1/R7nPm/f7MQDrtDAwy2n2ny94HBAzA
         tx63WCtwVOVI9RezWCrf1K21sMF5KlAWJbDx5FlftS2owJbERJtF7jEa7wHjK3X1dOpY
         5jpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687121; x=1797291921;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+pH3c5bGgJiVYQgCJM5N3ksicLMxxX5Y4X6/M/sQ4M=;
        b=ZfIoJ+eMRwXdkT1O8wpyMne1tOOfyaAeOJ7KUwGyOZ05JcwRQqdedLZZRm0rkQ1CoJ
         tXNDK9lVDADd9LzcPOLTy1iE8frq9ghfK5wSG8Afxy8mbEoe2cKgwQAfYHY01Ruv3U2j
         n1BHyLXlcl0/17R7Fm5UPv9yO7NMSnAlTMvdt3v7FoH1szakIpFqe2snse1B80bjC4t3
         Q7uXTrewzNxqfwRVyR/IhjBSVW6r3aGx372cNJ0iId9hhFzjQqrRM9qz4eP9QHSLrVLp
         pbIHOVGg5cV2o+pSHrvolgqv91rBEFcjwPSasiCD53gWrmHkgHbE3TZDkl9DeB5x/NEx
         5MZA==
X-Gm-Message-State: AB4q+uGKBjnF7sYxdNh1E/Kbqk7Y1I3Qlq38hFZObPjyHWXHYliyzUtF
	GGndbDFFES/kyfR5sSJhGL0AyMyD4gQCAVe3NtcQWr4v6QlXzqXcwIcoXUISCw==
X-Gm-Gg: AZFdTZcJd4AjBeqdnp2oxldglCDmtbYEQ+VbebykGbL8ghiDIKWL0jd0jZ1WHG6vr44
	IPGVLmLhSiovxzrEK7Fa7SfvNE/EsLdQf64DTV3dRtVsZOCeXKwbSD1peJxEm/DySnY1bbxOV9d
	lmj3HkXzCVnVu+OxcwxJ3k8vqGKPptz6dKLaAMNGL/SVIvZS5kof6DbsSrr9oKCUSxZHcN+/+7K
	/f3WMVBUQLDkW1M/8mBFk2be18S235QwNBN+Wvt7Nt9yewGBwdbfv0NA/LsV0MobTaFPgMFveX2
	ZVivKx4GVR5VzUQabRMQhe76yBHTYqPzXHrZ52h545EbwZE4G+obKKvypTt1jVjKGHq2zdo3SGl
	M+1NSJ41cHuaoaY7l4u5R8FjOBFBBg0STNn8yfhL3XNU/UN5sDPp1pnlWz2fx/a7SnL6uJkjuBm
	iqcexJkOcybPxy4+npP0DvriEtwXCi7C1MZLYaxz8c/L14m6y7Fk63RvaIGievDnQBxjlYW9btb
	myBRMFUxgz3q970p8/Qa5E9jx+AHZbMwdaLBlZj4ptaUqagHohTeI0FwvWUJkYhlXmNGTL//F5N
	digl9Agsa6pNOqRz7x3zQMlg6WZTXz9e
X-Received: by 2002:a17:902:dac5:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f1ba1a4a0emr126778375ad.34.1796687121390;
        Mon, 07 Dec 2026 15:45:21 -0800 (PST)
Received: from [127.0.0.1] ([20.115.214.16])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm56545355ad.46.2026.12.07.15.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:45:20 -0800 (PST)
Message-Id: <pull.2354.git.1796687119147.gitgitgadget@gmail.com>
From: "Iliass Ayaou via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 23:45:19 +0000
Subject: [PATCH] worktree remove: ignore status.showUntrackedFiles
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
Cc: Eric Sunshine <sunshine@sunshineco.com>,
    Phillip Wood <phillip.wood@dunelm.org.uk>,
    Iliass Ayaou <iayaou@groupbees.fr>

From: Iliass Ayaou <iayaou@groupbees.fr>

Without --force, "git worktree remove" refuses to remove a worktree
that has untracked files or changes to tracked files.  It runs "git
status --porcelain --ignore-submodules=none" in the worktree and
refuses if anything is printed.  That "git status" reads
status.showUntrackedFiles, so when the variable is set to "no",
untracked files are not listed and the worktree is removed together
with them.

Relying on what the user's "git status" shows is not safe here.  The
variable controls how untracked files are displayed, and
git-worktree(1) says that a worktree with untracked files is removed
only with --force.

Pass --untracked-files=normal, the same way --ignore-submodules=none
already overrides the submodule ignore settings, and update the
comment.  "normal" is enough, since the check only looks at whether
anything is printed.  Users who set the variable to "no" now need
--force to remove a worktree that has untracked files.

Signed-off-by: Iliass Ayaou <iayaou@groupbees.fr>
---
    worktree remove: ignore status.showUntrackedFiles

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2354%2Filiass-y%2Fworktree-remove-untracked-no-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2354/iliass-y/worktree-remove-untracked-no-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2354

 builtin/worktree.c       | 13 ++++---------
 t/t2403-worktree-move.sh |  6 ++++++
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/builtin/worktree.c b/builtin/worktree.c
index 77ecd0f71f..af104c6a21 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -1360,14 +1360,9 @@ static int move_worktree(int ac, const char **av, const char *prefix,
 
 /*
  * Note, "git status --porcelain" is used to determine if it's safe to
- * delete a whole worktree. "git status" does not ignore user
- * configuration, so if a normal "git status" shows "clean" for the
- * user, then it's ok to remove it.
- *
- * This assumption may be a bad one. We may want to ignore
- * (potentially bad) user settings and only delete a worktree when
- * it's absolutely safe to do so from _our_ point of view because we
- * know better.
+ * delete a whole worktree. Untracked files and changes in submodules
+ * are asked for explicitly, so that status.showUntrackedFiles and the
+ * submodule ignore settings cannot hide them.
  */
 static void check_clean_worktree(struct worktree *wt,
 				 const char *original_path)
@@ -1389,7 +1384,7 @@ static void check_clean_worktree(struct worktree *wt,
 		     GIT_WORK_TREE_ENVIRONMENT, wt->path);
 	strvec_pushl(&cp.args, "status",
 		     "--porcelain", "--ignore-submodules=none",
-		     NULL);
+		     "--untracked-files=normal", NULL);
 	cp.git_cmd = 1;
 	cp.dir = wt->path;
 	cp.out = -1;
diff --git a/t/t2403-worktree-move.sh b/t/t2403-worktree-move.sh
index 69768c1207..fc3d4b26c9 100755
--- a/t/t2403-worktree-move.sh
+++ b/t/t2403-worktree-move.sh
@@ -175,6 +175,12 @@ test_expect_success 'remove worktree with untracked file' '
 	test_must_fail git worktree remove destination
 '
 
+test_expect_success 'remove worktree with untracked file and status.showUntrackedFiles=no' '
+	test_config status.showUntrackedFiles no &&
+	test_must_fail git worktree remove destination &&
+	test_path_is_file destination/untracked
+'
+
 test_expect_success 'force remove worktree with untracked file' '
 	git worktree remove --force destination &&
 	test_path_is_missing destination

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
