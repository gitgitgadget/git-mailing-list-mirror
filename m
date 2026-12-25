Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211955;
	b=xnoUg3u9Rdfy+4r/2s/W0SKaJsVpxIYfvcHGPZx8AvTqZF3pj7wjucOI5aA8MyGING6e
	 Bbcetp+QtCuHLL/cNsyLz/sO2nRl31hahSnEBNyMxiKEXvnbtujKb3XJcgw1EPBi4yw/v
	 wRTUhlrm5uOqj8V1C2tX+1F6eIrFmiYT1TTSx0FX5bAadttp55uvr1SP/K4PHJUb7QIOh
	 SXwg2qzmXpiQAHKUtxHwSJU6i/MPKvmk1NENu3h1bw3zgukySgrl6LWxFf64KpGKtrnEV
	 deb/jHNvIQajWg5ulmckfQoheLEIrj0iRbE0Dd+ft9l1RLtm9EplxJK9vrRsy6Ijssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=acfX0bjll/sKRN8aQ/L4OH2UPPVk+kCK7sp3JTFGBRY=;
	b=EmVPX4Ck8MXe5XUH5fcVXHnxhAhY6+/bQCWW7ifj5BO/chHcEHWZnCIG0UUavgvhORmz
	 CC6Nrwc1VwZzrCPO/gACEz9+49jUJX0tpCl/uLMOnalvPWxgVyM3XFmDnhPujq+xDqkQE
	 wD+QcvhsAVTs3pfJQRh4upKZWr8mawOLWqMBfNTRNiY2Iqn3qSqhWLCKZXLtSsGVNY7ee
	 iHoRUNPDrvK/2bf4uCdr8s7mYVfJ0/iLbi8Eq85oGuDn2X472TPmEdln3lizeKAp4jzb5
	 AQ//XsWAiKKjAi5kHlWT2q6A4vqTu9rnKq5YTvyFYZBWEvbq9Vm01MSgEtgF+J4owUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zg4HJh0H;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC231606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC231606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zg4HJh0H
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1849149b3a.3
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 07:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798211954; x=1798816754; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=acfX0bjll/sKRN8aQ/L4OH2UPPVk+kCK7sp3JTFGBRY=;
        b=zg4HJh0HEoq1K0gaEsZC6I4fmxJpPND0QAE7gtGJdwGQqmmjE8Ga0d5OmLEIFJzYAN
         tK1fQfh7xjUCHcME/IJ4lkQPqXZpmeAn6bMhF8wJJfnbx8Lap9DJHH5OIVnStQpoTqtA
         PEw2nL4NojoT5ZOuQpQ5SzbPAKHODFA6F444CWA83TkbOxmiqqPLtNkbm2kzN/DwcTyj
         2c3c9s7igefF1VCGWkHf51qsvF0mq/+9PB866O5ST5ApizLdskBRXSgg5qG5MCFiK3h3
         PX5krwxptvOOY0wHORrk6Fb+RbQvzWmOztewYZ94N/UuQXSPDFNMYqYxOOcckEBJrL2u
         VKrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211954; x=1798816754;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=acfX0bjll/sKRN8aQ/L4OH2UPPVk+kCK7sp3JTFGBRY=;
        b=Osd3mjrvGMlJwXhMkG9R+MlwoQ9TuRhRjhxKWWoQqhph7CbV7rMEoh18q75S0l5I8U
         1+OKC7igRTT0tH1pnlTmR+gGS0qevdE+xTHucy2bDnq0XXYtZoe4a9UtN33F/AsNtJkw
         0EuP19JG9TMbo3Sxqo6XFF1POOwAmctcTqfW0o1YefyYghxojCgfSSVo92OV1W5OF6pm
         eh2uaBHLz37WWRcTSqoB3weWtAYX8lHN9Ek3PeE9u8Tzvl5sFOyecJBYKWao5Zo4lFfg
         RnhvA1SeopghDR+dA9adGK8wIn6Qt81zLXFkI76tYNyDiyW302mNoD3Cq9b9dj/5GMJY
         iLng==
X-Gm-Message-State: AB4q+uE4VjYfiEfG0t9ASAsysSd7Mp3ysr0vpd/EEUQEEVfIu6Qkg7o1
	P7N/mHsYv1etXaZYcCkKsAw6SjYukiT2XKFhPzeQg6yY3WeDcMT8kJZorLL0Ug==
X-Gm-Gg: AZFdTZdmxC/Nql7WvI8urOE71iiWJRKj9C2XWF+DvY4tyJEO62soujf1SWienbowYXE
	5AmVbq713SjzVLLiB8R0XVcYkuhek6aROYPsM/9Wsimo9ZlnuLZRaTi5Q6gzcZpWZ1R8eezBKEj
	0ALKs/GtEEAdUd75sdVWtf2pXFhJEGb2nlFPNXdxIXNW+mnhq/zTsk01/kUcnsT52zOLHX3g9CO
	nPEN+hJJCEcn/x7NSiH4FkjjSIsI4FBttbwys4c4PBKwo9hXt5H0uedDVt9z2LFqjWFlJQ+yfqT
	fr1oIG3MbihTRLmr9sRnmmw/2ZVoRG0VkE9/S5iNReUj3gspVMi7F0yq93JMLQ5Rw6798Klrwhu
	QuZJmXSRHqPNrbGOztfAw2khgu64gKfjHi5uRJz11H4ApSAwsYLA7gdRubwFmhxOfGeF5BAdjxE
	PJ4Yj7lnelbWWkCIc/B6G6DiAfCxrQWlBvHotQRsvuIUvT7ZaZYO2UWkhbRg2T4QARdMujhAaef
	JD6UsecRxZrkOiXi5ive9vf+c4KXPTitibU4y02f6F/W0x/A8VafJAExjGyR7naRRsPd4N/roqW
	Qx7qZ5DrLw6jn5As+H/6+F52nR0zQVxLHVoYl6kJHBUO01usMjVDnA==
X-Received: by 2002:a17:90b:3ec7:b0:3bc:188f:d875 with SMTP id 98e67ed59e1d1-3bc188fdbdfmr4143971a91.66.1798211953906;
        Fri, 25 Dec 2026 07:19:13 -0800 (PST)
Received: from [127.0.0.1] ([20.83.230.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm33334768a91.6.2026.12.25.07.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:19:13 -0800 (PST)
Message-Id: <pull.2398.git.1798211952902.gitgitgadget@gmail.com>
From: "Iliass Ayaou via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 15:19:12 +0000
Subject: [PATCH] t2403: use separate worktrees for refused removals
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
Cc: Junio C Hamano <gitster@pobox.com>,
    Iliass Ayaou <iayaou@groupbees.fr>

From: Iliass Ayaou <iayaou@groupbees.fr>

Four tests expect "git worktree remove" to refuse to remove the
"destination" worktree that the "git worktree move" tests leave behind.
If git removes it by mistake in one of them, the next ones fail as well.
If that happens in one of the first two, the script stops under dash:
":" is a special built-in, so dash exits when ": >destination/untracked"
in the third test cannot create its file.

Give each of the four tests its own worktree, check that a file in it is
still there after the refusal, and create the untracked files with a
plain ">file".

"force remove worktree with untracked file" keeps "destination", because
it is the only test that removes a moved worktree.  "remove locked
worktree" is the only test that locks a moved worktree, so add "lock and
unlock moved worktree".

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Iliass Ayaou <iayaou@groupbees.fr>
---
    t2403: use separate worktrees for refused removals

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2398%2Filiass-y%2Ft2403-own-worktrees-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2398/iliass-y/t2403-own-worktrees-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2398

 t/t2403-worktree-move.sh | 39 +++++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/t/t2403-worktree-move.sh b/t/t2403-worktree-move.sh
index c227797655..75cf2a3b90 100755
--- a/t/t2403-worktree-move.sh
+++ b/t/t2403-worktree-move.sh
@@ -98,6 +98,13 @@ test_expect_success 'move worktree to another dir' '
 	test_cmp expected2 actual2
 '
 
+test_expect_success 'lock and unlock moved worktree' '
+	git worktree lock destination &&
+	test_path_is_file .git/worktrees/source/locked &&
+	git worktree unlock destination &&
+	test_path_is_missing .git/worktrees/source/locked
+'
+
 test_expect_success 'move locked worktree (force)' '
 	test_when_finished "
 		git worktree unlock flump || :
@@ -159,29 +166,41 @@ test_expect_success 'remove main worktree' '
 '
 
 test_expect_success 'remove locked worktree' '
-	git worktree lock destination &&
-	test_when_finished "git worktree unlock destination" &&
-	test_must_fail git worktree remove destination
+	test_when_finished "rm -rf locked; git worktree prune" &&
+	git worktree add --detach locked &&
+	git worktree lock locked &&
+	test_when_finished "git worktree unlock locked" &&
+	test_must_fail git worktree remove locked &&
+	test_path_is_file locked/init.t
 '
 
 test_expect_success 'remove worktree with dirty tracked file' '
-	echo dirty >>destination/init.t &&
-	test_when_finished "git -C destination checkout init.t" &&
-	test_must_fail git worktree remove destination
+	test_when_finished "rm -rf dirty; git worktree prune" &&
+	git worktree add --detach dirty &&
+	echo dirty >>dirty/init.t &&
+	test_must_fail git worktree remove dirty &&
+	test_path_is_file dirty/init.t
 '
 
 test_expect_success 'remove worktree with untracked file' '
-	: >destination/untracked &&
-	test_must_fail git worktree remove destination
+	test_when_finished "rm -rf untracked; git worktree prune" &&
+	git worktree add --detach untracked &&
+	>untracked/file &&
+	test_must_fail git worktree remove untracked &&
+	test_path_is_file untracked/file
 '
 
 test_expect_success 'remove worktree with untracked file and status.showUntrackedFiles=no' '
+	test_when_finished "rm -rf untracked-hidden; git worktree prune" &&
+	git worktree add --detach untracked-hidden &&
+	>untracked-hidden/file &&
 	test_config status.showUntrackedFiles no &&
-	test_must_fail git worktree remove destination &&
-	test_path_is_file destination/untracked
+	test_must_fail git worktree remove untracked-hidden &&
+	test_path_is_file untracked-hidden/file
 '
 
 test_expect_success 'force remove worktree with untracked file' '
+	>destination/untracked &&
 	git worktree remove --force destination &&
 	test_path_is_missing destination
 '

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
gitgitgadget
