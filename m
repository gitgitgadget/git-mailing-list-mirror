Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112073;
	b=Sq1IQmdCLYM2iG31egnXjy4mIEb7jl4eKRHZG0kzwhcT3jMHBYU4yRMt5fRsNHmNHm4A
	 j1tXc3+2nJxMFLSVT2FgrUnrxh8q48RhbMIGfDmWa9d+i/zV4ppMwLSYs3l7H16TFAHxn
	 viNIcTSimgokkoY8iZgBX6BUzFB3i1Zzm806CxMaStkjjKp+5i0YiXO2zYOI7KUQf/5hD
	 VdZ9uLjGmdLjNkjJjiBzaPFOWWVEhvh9tOuGE7rMWS4TCCzTDOpzD2aAa7UG7bIdkkFY6
	 yy0x53+TmKAciE1BWRsQ6ZhGovbMNV1GaaC3jOqblCCAnhRDqoHmeiZHPk/lGCK7O3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=RJ2M8FhDdSVMb7M+OEB3jcgcqWcc48hW/sKn4eY3pQY=;
	b=mxyj33ZddxHce8uH8s1azp+1Sc0Ny7Z2b+100w/u+nDvd5FvWTI4cvIjga1NrhHlhlwt
	 dbGXsKTqKOKrm44HEcafrlIuGgIPvZyHBMetG33dh3E1kaVh9yx9DMCys6YK7PimcRcYc
	 vHxRgLGEUlcnDs805eG6SZ6G/ATZSWgFXKhOgoDxJ9/BVeUO4k1EtFVkV5lrBuF2Ddye3
	 dW5V48C2VCusbo/SOla5sHGASFN4QWmieDVDuNv4D8jkRl8QUvxtyUVBIxmMTabp8ooKj
	 3bF3KxJJrCOABhPXZhMvCdZVv8dDWjBEQ3SZAHno/ovtklusRwEjZiY4dw3Op1SvGIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AFfe/Y0L";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9671C606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 08:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9671C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFfe/Y0L
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70b875f6f1fso9165107eaf.2
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 00:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112071; x=1796716871; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RJ2M8FhDdSVMb7M+OEB3jcgcqWcc48hW/sKn4eY3pQY=;
        b=AFfe/Y0Lrmu4KWJrtf13IhJzBFDRIwXVlhyAEHwmZMrBMPUatNvQojlrgjtOY0hYv1
         b/9FF0XcdSY3TkeEGPMN0dn4Qlp/E8/EnsJg7rzPMXW8NAOH0NUVGadpix9gE3ULNfLu
         D22NKjdzKyADQTpjUmMQLkIx6SpHF9X75fGDIP/5T20UzF/LXtVjQLsfSecWx8chy7vV
         TN37SWt/BGQcCk9VvSz2f75yg2/yLob9wDOklXSOh05n96QIOfcPqgipeHUszuzaPA4J
         10+EeX26ro+an+u1OQi4vGD6eIuhL69wmIcZ4EC9GTuLoXST4FKVtUTqWUS1J3tzLiWR
         QzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112071; x=1796716871;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RJ2M8FhDdSVMb7M+OEB3jcgcqWcc48hW/sKn4eY3pQY=;
        b=W9ykPct1G0qOmSiBaT2aoUmJ2DANe2R1OgaaDWxQ6sSwbhbvO5Nf39B9AkBovlulzO
         7HLsnQDGfGaRy6c2PQ1F3Wwkg2eJ7DTr5wYzoFKdWi6ZTyrxTWCCSXiyHBUZAxNylk9g
         QS1bydfm2ASsbqZeOD9nc2TnooRTaNa/WUWJrj6iionxNqOMtACB7S3/UPNmz8wAOYNm
         daK3a5A5D1L+X8808G/ikzCzp3jN0lJSakzqmrDQZLqmjfT7bI2zfHb7Tbj+O97Ft3q4
         tTXNtU+gt+q0HRVBW9BWQL8cnYz1nlJDP+0XlJxcIxqkNuW81+ZmL7dYR5o1QnhDE4Cl
         qpcw==
X-Gm-Message-State: APuU4Z/N6lGLqv2w8R/6Mqpie3j4TBM+fXy0zinDbIODgLNSiWA9S/6G
	9HAUANnsWT5R1BJ4QG4U1AfGsZ2gfDtP94JcJFhUXfxz4bO9hFhaSwpcZV1SjQ==
X-Gm-Gg: AZFdTZe5iDv0AGmHOPqcgHyU19R1TA5UkDoN2c46r07upwaokfFOeodE989C4pGhWyV
	mnICo5zyK1ZmaTVnVXZHM+1LHpRQT/3gZlCXT4CLIq+/1CDbFaIQpjAFQpCALv77NIVAzzuvfHO
	O+e9P6pi5I/nRttGnqTOck0mqyDF0J1pp3sTrU+CDEY4ok2EcSn/xsuTZI4wxlCHw9mz4FV1LzC
	omTQrxLUervEPi44TLVi/H72MThSrPT0wRKxBgtWxX/trJwWBtOCDNGEtMSdKnztXL4V+OTa61V
	dk1blwDrZ0dn4Me4x+DO0NfzwpEPY8uyOtJH9sDXVRcHHpxNmD4NhgOhAi6I+JReF//xJw2ypm+
	Wpgf5v766wgZQmW4F5Mkd8dgP13ptlV9NP6qM4j1cjnKoiY/TaQBPEUHJBRoUaX8tWffcuzKkxw
	cOomPBSEJEYeebTR4qz6sr1D7cXMsnvelRl/vtqb4ZgbD11hY8VFlg191j5PvCV4samsoALt8ZT
	3RCt8DMOyaIdVyfxyyGUl8nIPGm6aiavXmE5tduLSPQQejoxzS8R2+3ZHn1UK3x6oyySBI+DmaL
	nG0W5x12+BYZdtZxv75f6hMnWhVMtJBV1BDHzRtFX/EQ5l9u8YDIZPU=
X-Received: by 2002:a05:6820:a65b:10b0:71a:ce08:baeb with SMTP id 006d021491bc7-71b394cf656mr20446253eaf.49.1796112071335;
        Tue, 01 Dec 2026 00:01:11 -0800 (PST)
Received: from [127.0.0.1] ([135.232.224.98])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6d9asm26997391a34.17.2026.12.01.00.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:01:09 -0800 (PST)
Message-Id: <pull.2345.git.1796112069353.gitgitgadget@gmail.com>
From: "blanet via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 01 Dec 2026 08:01:09 +0000
Subject: [PATCH] status: base the "results were cached" remark on the
 untracked cache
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
Cc: blanet <bupt_xingxin@163.com>,
    Xing Xin <xingxin.xx@bytedance.com>

From: Xing Xin <xingxin.xx@bytedance.com>

Since ecbc23e4c5 (status: modernize git-status "slow untracked files"
advice, 2022-11-30), the advice that "git status" gives when
enumerating untracked files takes more than 2 seconds adds "but the
results were cached, and subsequent runs may be faster" whenever
core.fsmonitor is enabled. But it is the untracked cache that caches
these results, with or without fsmonitor:

 - Without the untracked cache, which is off by default, every run
   enumerates all untracked files again, however fsmonitor is
   configured, and the promised speedup never comes.

 - With it, subsequent runs only read the directories that changed,
   which they find by checking the stat data of all directories, or,
   with fsmonitor, by asking it.

In the Linux kernel repository, on an Apple M4 Pro, enumerating the
untracked files takes 305ms when the untracked cache is created, then
17ms with the untracked cache alone, 9ms with fsmonitor as well, and
still 313ms with fsmonitor alone.

The documentation that ecbc23e4c5 added says as much: "While the
FSMonitor feature can be enabled without the untracked cache, the
benefits are greatly reduced in that case." But the code checks only
core.fsmonitor.

Give the remark when the untracked cache was used to enumerate the
untracked files, whether fsmonitor is enabled or not. Checking
core.untrackedCache instead would not be accurate either: the
untracked cache is enabled but not used with "--ignored" or a
pathspec, and with core.untrackedCache set to "keep", its default,
the untracked cache is used if the index already has one. So record
in struct wt_status whether dir.untracked is set after
fill_directory(), as read_directory() resets it when it cannot use
the untracked cache.

Signed-off-by: Xing Xin <xingxin.xx@bytedance.com>
---
    status: base the "results were cached" remark on the untracked cache

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2345%2Fblanet%2Fxx%2Fstatus-untracked-cache-advice-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2345/blanet/xx/status-untracked-cache-advice-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2345

 t/t7508-status.sh | 35 ++++++++++++++++++++++++++++++++++-
 wt-status.c       |  6 +++---
 wt-status.h       |  1 +
 3 files changed, 38 insertions(+), 4 deletions(-)

diff --git a/t/t7508-status.sh b/t/t7508-status.sh
index e10c961268..47fb48c9d0 100755
--- a/t/t7508-status.sh
+++ b/t/t7508-status.sh
@@ -1853,7 +1853,8 @@ test_expect_success 'slow status advice when core.untrackedCache true, but not f
 		cat >expected <<-\EOF &&
 		On branch main
 
-		It took 3.25 seconds to enumerate untracked files.
+		It took 3.25 seconds to enumerate untracked files,
+		but the results were cached, and subsequent runs may be faster.
 		See '\''git help status'\'' for information on how to improve this.
 
 		nothing to commit, working tree clean
@@ -1881,6 +1882,38 @@ test_expect_success 'slow status advice when core.untrackedCache true, and fsmon
 	)
 '
 
+test_expect_success 'slow status advice when fsmonitor, but not core.untrackedCache' '
+	(
+		cd slowstatus &&
+		git config core.untrackedCache false &&
+		git config core.fsmonitor true &&
+		GIT_TEST_UF_DELAY_WARNING=1 git status >actual &&
+		cat >expected <<-\EOF &&
+		On branch main
+
+		It took 3.25 seconds to enumerate untracked files.
+		See '\''git help status'\'' for information on how to improve this.
+
+		nothing to commit, working tree clean
+		EOF
+		test_cmp expected actual
+	)
+'
+
+test_expect_success 'slow status advice when the untracked cache is not used' '
+	(
+		cd slowstatus &&
+		git config core.untrackedCache true &&
+		git config core.fsmonitor true &&
+		GIT_TEST_UF_DELAY_WARNING=1 git status --ignored >actual &&
+		test_grep "^It took 3.25 seconds to enumerate untracked files\.$" actual &&
+		test_grep ! "results were cached" actual &&
+		GIT_TEST_UF_DELAY_WARNING=1 git status -- .gitignore >actual &&
+		test_grep "^It took 3.25 seconds to enumerate untracked files\.$" actual &&
+		test_grep ! "results were cached" actual
+	)
+'
+
 test_expect_success EXPENSIVE,SIZE_T_IS_64BIT 'status does not re-read unchanged 4 or 8 GiB file' '
 	(
 		mkdir large-file &&
diff --git a/wt-status.c b/wt-status.c
index 238bb48643..0070140f12 100644
--- a/wt-status.c
+++ b/wt-status.c
@@ -34,7 +34,6 @@
 #include "worktree.h"
 #include "lockfile.h"
 #include "sequencer.h"
-#include "fsmonitor-settings.h"
 
 #define AB_DELAY_WARNING_IN_MS (2 * 1000)
 #define UF_DELAY_WARNING_IN_MS (2 * 1000)
@@ -828,6 +827,8 @@ static void wt_status_collect_untracked(struct wt_status *s)
 	setup_standard_excludes(&dir);
 
 	fill_directory(&dir, istate, &s->pathspec);
+	/* read_directory() resets it if the untracked cache cannot be used */
+	s->untracked_cache_used = !!dir.untracked;
 
 	for (i = 0; i < dir.nr; i++) {
 		struct dir_entry *ent = dir.entries[i];
@@ -1993,7 +1994,6 @@ static void wt_longstatus_print(struct wt_status *s)
 {
 	const char *branch_color = color(WT_STATUS_ONBRANCH, s);
 	const char *branch_status_color = color(WT_STATUS_HEADER, s);
-	enum fsmonitor_mode fsm_mode = fsm_settings__get_mode(s->repo);
 
 	if (s->branch) {
 		const char *on_what = _("On branch ");
@@ -2052,7 +2052,7 @@ static void wt_longstatus_print(struct wt_status *s)
 			wt_longstatus_print_other(s, &s->ignored, _("Ignored files"), "add -f");
 		if (advice_enabled(ADVICE_STATUS_U_OPTION) && uf_was_slow(s)) {
 			status_printf_ln(s, GIT_COLOR_NORMAL, "%s", "");
-			if (fsm_mode > FSMONITOR_MODE_DISABLED) {
+			if (s->untracked_cache_used) {
 				status_printf_ln(s, GIT_COLOR_NORMAL,
 						_("It took %.2f seconds to enumerate untracked files,\n"
 						"but the results were cached, and subsequent runs may be faster."),
diff --git a/wt-status.h b/wt-status.h
index e9fe32e98c..894361efb4 100644
--- a/wt-status.h
+++ b/wt-status.h
@@ -145,6 +145,7 @@ struct wt_status {
 	struct string_list untracked;
 	struct string_list ignored;
 	uint32_t untracked_in_ms;
+	int untracked_cache_used;
 };
 
 size_t wt_status_locate_end(const char *s, size_t len);

base-commit: acba8bf9753134d9bde89f94369f775838a8c5fe
-- 
gitgitgadget
