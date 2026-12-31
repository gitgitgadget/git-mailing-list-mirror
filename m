Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706285;
	b=vp9kRFrr1uFhsIwvi4a17Tnguz3NX5dPSetvAtR+NKW3SdMUVDEWhpc+vx3CDRoD1HoF
	 Nc/M4HtshqMt9SH7kxS9jx0FBV8jtkPue/hSDVhrhOTiCPwj23vOJ7hd5XW3OfuVv6ioE
	 9A2odusqlTHMDHcrVJVMR6FAaZcBApuprmZuXDHLWv7yiVyCptjO4MDMIfMbTZtmJanv7
	 vDfMb+0tPfkzxJj2BcIVonRRjywh3VQDPhCDUTPSnsOCH2X6EIQu1h5mBkYYSjVeeWlwA
	 lMTxLNnHF4ZnFMHFBNtsoQq5c0zuoJRZbTcy8qwap2+9Hqdd9xGUSODRMMyIfh8ezjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=jqdW2dB9nkInul1vLtLxG/ksotRPumwFVP1gggbIiJg=;
	b=ANQ6Bsy+74tKSeBbbQl9W2Eclt4fKIEG8/g0BlmTmDYZIDVL4BINQmPjMk68FdHHn9UH
	 LJZmZGV08xffqpyy+dQVaAYjCOFDs4UzO/PHVqiNCp4n0UCgUgEtY0izpiOaF8f9p4hNd
	 aIlweLwrYPBIXvr+bkVTSQM7vxHZW16N80sVWRjNsoxaTwWRxgNQ/XC6WSk8czEzlUlAO
	 bnG/1jR7ZmZJZ9uKXcB0qARlGLftVZ2plmHzCXYcGFsVcRTZKM8d/563mka5vfaVAEsHG
	 tRGFMUxvv/BUeeSmImh4cL/lcczyXgai1xxI+0tyOUqduIuk8SlvqE5Ne6Z6wAhCpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhb6uPsq;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F9D606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhb6uPsq
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4296603b3a.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706284; x=1799311084; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jqdW2dB9nkInul1vLtLxG/ksotRPumwFVP1gggbIiJg=;
        b=jhb6uPsqiMzA+xfXA0jAQuOuHsRwmdZ57SIFLueBKBrzs5BpBXhknJo1NMUEgdS81v
         eZevjljMcU2mQfNafkuOVxk6mAy6cyDqsquCE+ZMcpCMY20cIYrKeKbjjp1UgNqM+fBE
         zV2tbOQ/q7kQ/dgsIpkV2pSS1uNfUr5oJtv6UA8AMN13btVgBcsMxz6ivZur+V+Bukp4
         6jUtbivfnUEe/D/uP6pAWx2db6MHNUA9SMuhonFEBWbJ3cS5139e1HrQQZ2s2yGpnQpx
         NS5eTBqB7ljKsIPbAikvyXXcrouT709Aw+dTbCIgXP+bs7pe2QUXXl7cARBgWAiQZqPE
         AuxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706284; x=1799311084;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jqdW2dB9nkInul1vLtLxG/ksotRPumwFVP1gggbIiJg=;
        b=lQFoiEVfb1ZzdYWdS5qqGiAl4+IRNhAUgz41ymUu5fvF0nuFOO5hsj4q1Q1+dI+9/7
         QpR+tg7qvry8bK00CoBQPeuM80fUWXqF42g2OUQrHLHLJt/ZCrYJ2VVhvDpn/UOfGk4b
         c/1GHUjqbfnUfLddO1A7u0uklTM83L9vWBBeLMrYXseeGZ9Ch/E0bNo32I7RCXl4kmaw
         pjt7JmCaCNhZgFAWGCHIAxZ3QONovZ38H5Qh3o+QgalerAEbMnvdmK2GH4Y3bTfdkzbc
         62kNuzfO7EIkPMbxT+xt1rqy3UPp1zAoJCoC4BPtNPg2dgGle/dZ+LkYMfldzSDMdsZH
         Gpcg==
X-Gm-Message-State: AB4q+uFi5S9SxQ6juqljuRcblAMcvWZkR37YUdeMpsGemkdGt1VHM2Rr
	NDswe5tss2wXXKnbeLpi7LVVeO/5WmvAi4c/gRI9jIBhBsyTQwOMqcluM5AOoA==
X-Gm-Gg: AZFdTZebEr+MdeSpUeOZP3CLO40C1kf1ndb7bE0VGUpRuNt7AhFqDsmWQoaVtljuCTo
	W9NeFX7aXOZ8dmEgI43jQFj6/EYon66cIgJQDzVdWv0TgQld0DlOpWJA7gAtJ3D7ojFepUkw8Mu
	4+RR0CLKZrX9u3oXK7JNBF1oGTilykUD2QBANzzEEB4vzSFz6tEUwXfaTWR8H3Z+8gZ/WT3DNs1
	nUsuqCWi3qdM3sAnF6Bi2b71ChI6+/DSlyHLueaoSaJvT1z/E2oXdijos6e61wuiKt/JjQP/Rpc
	TAdKosCI03WrmHeKiZeckDt6aQzCBQ+kl74jgOt3kff1py//oi4HcrjjZ32STWAmXWFb6fnAliz
	xt1Vo9uOog8Ej7+mNG1hiwdc+VAJMl6NmHWotfpjXvluxVu0jgiZQCTMkvCjKADfuTpC/c3Toc3
	yzOCGMbr+UwYGLqtiRpJEw42O90+NBXFrFlYpmDBubL8tljitoyVkA99sc2z3dNbQVYNA2ZkgJR
	6tHkuOTvpw6y0QsL/U2ZQlEDyn87SR8277gRp2HJivDeLxh/UyZidQxb0FsQMj/PpGHG8+qW1iE
	2SSeX7JrKH5EXYh9k5pP3kvW2SF3+aBT4L/Pbi1lw+CqbXBT/gVzMkI=
X-Received: by 2002:a05:6a00:21c2:b0:8a0:465d:38ba with SMTP id d2e1a72fcca58-8f26fc1fd52mr16253771b3a.24.1798706284015;
        Thu, 31 Dec 2026 00:38:04 -0800 (PST)
Received: from [127.0.0.1] ([20.120.231.249])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0efesm26115542b3a.56.2026.12.31.00.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:38:03 -0800 (PST)
Message-Id: <pull.1260.git.git.1798706282902.gitgitgadget@gmail.com>
From: "cui fliter via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 31 Dec 2026 08:38:02 +0000
Subject: [PATCH] misc: fix typos in source and test files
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
Cc: cui fliter <imcusg@gmail.com>,
    cuishuang <imcusg@gmail.com>

From: cuishuang <imcusg@gmail.com>

Fix misspellings in the embedded repository advice flag, the
proc-receive version helper and comment, and the chainlint here-doc
fixture. These are the corrections from the original patch that are
still needed on master.

Signed-off-by: cuishuang <imcusg@gmail.com>
---
    fix some typos
    
    This patch corrects two internal identifiers and three comments. It
    renames the flag that tracks whether "git add" has already shown the
    embedded repository advice and the test helper that negotiates the
    proc-receive protocol version. No behavior or user-facing text changes.
    
    I revisited the original patch and used typos-cli 1.35.5 to check which
    misspellings were still present on master. You can reproduce the check
    before applying the patch with this command.
    
    typos --isolated builtin/add.c builtin/receive-pack.c \
        t/helper/test-proc-receive.c t/chainlint/nested-here-doc.test
    
    
    I reviewed all eight matches in context. The same check reports no
    matches after applying the patch. The patch also merges cleanly with
    seen (007e7417ce).

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-1260%2Fcuishuang%2Fmaster-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-1260/cuishuang/master-v1
Pull-Request: https://github.com/git/git/pull/1260

 builtin/add.c                    | 6 +++---
 builtin/receive-pack.c           | 2 +-
 t/chainlint/nested-here-doc.test | 4 ++--
 t/helper/test-proc-receive.c     | 4 ++--
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/builtin/add.c b/builtin/add.c
index f565d4d0bc..d310e9d722 100644
--- a/builtin/add.c
+++ b/builtin/add.c
@@ -326,7 +326,7 @@ static const char embedded_advice[] = N_(
 static void check_embedded_repo(const char *path)
 {
 	struct strbuf name = STRBUF_INIT;
-	static int adviced_on_embedded_repo = 0;
+	static int advised_on_embedded_repo = 0;
 
 	if (!warn_on_embedded_repo)
 		return;
@@ -338,10 +338,10 @@ static void check_embedded_repo(const char *path)
 	strbuf_strip_suffix(&name, "/");
 
 	warning(_("adding embedded git repository: %s"), name.buf);
-	if (!adviced_on_embedded_repo) {
+	if (!advised_on_embedded_repo) {
 		advise_if_enabled(ADVICE_ADD_EMBEDDED_REPO,
 				  embedded_advice, name.buf, name.buf);
-		adviced_on_embedded_repo = 1;
+		advised_on_embedded_repo = 1;
 	}
 
 	strbuf_release(&name);
diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
index 4f8f58950a..f5be72991b 100644
--- a/builtin/receive-pack.c
+++ b/builtin/receive-pack.c
@@ -1214,7 +1214,7 @@ static int run_proc_receive_hook(struct command *commands,
 
 	sigchain_push(SIGPIPE, SIG_IGN);
 
-	/* Version negotiaton */
+	/* Version negotiation */
 	packet_reader_init(&reader, proc.out, NULL, 0,
 			   PACKET_READ_CHOMP_NEWLINE |
 			   PACKET_READ_GENTLE_ON_EOF);
diff --git a/t/chainlint/nested-here-doc.test b/t/chainlint/nested-here-doc.test
index 9505c47a34..72c9ff65f9 100644
--- a/t/chainlint/nested-here-doc.test
+++ b/t/chainlint/nested-here-doc.test
@@ -1,5 +1,5 @@
 test_expect_success 'nested-here-doc' '
-# LINT: inner "EOF" not misintrepreted as closing ARBITRARY here-doc
+# LINT: inner "EOF" not misinterpreted as closing ARBITRARY here-doc
 cat <<ARBITRARY >foop &&
 naddle
 fub <<EOF
@@ -10,7 +10,7 @@ formp
 ARBITRARY
 
 (
-# LINT: inner "EOF" not misintrepreted as closing INPUT_END here-doc
+# LINT: inner "EOF" not misinterpreted as closing INPUT_END here-doc
 	cat <<-\INPUT_END &&
 	fish are mice
 	but geese go slow
diff --git a/t/helper/test-proc-receive.c b/t/helper/test-proc-receive.c
index 8eccc34216..7f54a0b63a 100644
--- a/t/helper/test-proc-receive.c
+++ b/t/helper/test-proc-receive.c
@@ -34,7 +34,7 @@ struct command {
 	char ref_name[FLEX_ARRAY]; /* more */
 };
 
-static void proc_receive_verison(struct packet_reader *reader) {
+static void proc_receive_version(struct packet_reader *reader) {
 	int server_version = 0;
 
 	if (die_read_version)
@@ -161,7 +161,7 @@ int cmd__proc_receive(int argc, const char **argv)
 			   PACKET_READ_GENTLE_ON_EOF);
 
 	sigchain_push(SIGPIPE, SIG_IGN);
-	proc_receive_verison(&reader);
+	proc_receive_version(&reader);
 	proc_receive_read_commands(&reader, &commands);
 	proc_receive_read_push_options(&reader, &push_options);
 

base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
gitgitgadget
