Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824075;
	b=VIS4KMt4njFJEi1c8VlPOu27kULx/Kxgapx1kFRP8lPBNkoPW7Dwsro///lzXJQymE6K
	 rDhcA3govrodBMHvoTKh+j2U2j4pOEmog2KCSqsnpaQBww3qIxMj4Sxoyx+WmuImfK7wa
	 rh4B+jOX45HMWS5J9WD1GQENOIPZzzd1ZhaZYB/viR5pW++3BpeZcI2NHLxGMtkvLL/fw
	 7FL6vCQClAxTo2+2Jh3v4VBV/k+b2A2zjRCYT9mvVRv4CYKgHHIyJJIefevP+s69mN/yl
	 1jeP+jNs9dWQTfbQDlPxh+DGvagDd4DEAWtW/LlJikcX7odFPXMcpJ3gsoeZK9/wU5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Zbbc87GnKqaCnWt0suCOrvjzS9leiDHTP6C+n5NpcHw=;
	b=cRgCLFo6IfKiC9tTa/4KuWlSmUKoYyG4k5Fm/ePW9N+BOaNpr+G8eHD1KdObUqWeperH
	 Uh+hBHjMG700286yk4ZP3zk+nXSSiYhFAW8WileHozrNklQ3a4IFcoCA3bnCxZNEnICAb
	 D3TJNS7RjIukjsjZiai6vpnnvex6Mr9oGutlAA2+NVEc6ayfyg8PkR/gANaGj2c/IuNQA
	 UqeLwIPo1/oSY+MJbiaXHD0sNlvna/iyoieDEKQqcXUJClF0SA/FckF8N38d5tlLFww2t
	 tHX7Hx6fyCjEAlHug+nQEq/myQlDqfLNK2cp+tFnmyP0tn2s/M+bqy2RQaMMt5WMgVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfMmbNt8;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EDC606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 17:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfMmbNt8
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7607efdb3so78283365ad.3
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 09:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798824074; x=1799428874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbbc87GnKqaCnWt0suCOrvjzS9leiDHTP6C+n5NpcHw=;
        b=RfMmbNt8uiv8QbB1gwjkkVMtMmGmTudrhMgXYxe0dwfwTtBW5PWRRMsuWbbOPPDqz4
         411POrsWH2hnOeLtfhnxDKxAyYAgJcTjiTaqCMIIyHeC5CBgKCCgf1EY+XNidgCv/DJb
         K+Bm18ZScvpeii+DZi7P/zKpicL0FJvg9NHYUS3QllyHucVDPo8A/xkk5WIbrmMnBgce
         er7dt2zjlA/rGKKZE17VlmlBNxDJsvoB/4h7p6alcUkpjfPEE5gp/C6UdrELTP11u8Ql
         kIW/n8SCOuhETpPuyRx/GA6aknbxocAgbk9Mfexxk2nHdxb00L2BFhdv5Bz1uMhh/0WZ
         W5Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824074; x=1799428874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbbc87GnKqaCnWt0suCOrvjzS9leiDHTP6C+n5NpcHw=;
        b=m4HpPBiWzSibS2UpbYb4RBUTNqkEvc2yoNm963CZhyUHx7bDW3wqaVXTqJF2DwFQ9s
         pMIVoY1eKTp3v30zvDM770/xMMzKKBIwqXEZ/9o48zdmg1zphfLdf8ZLEMKekgPBXbpM
         r3BwHG+TMl8WO1FlsoKer/ym3FgEYoBL9ATOTudbvQtWoI309yL9cHBIFdQJ2zVQeAkB
         oIKjxsIBivQSj8F2HAph6KU7Fg6y85Q0ord7t/ccz95QZFvxfX4+Y2KMh0I1ju0uV5+h
         qnRE16b6oxQk+LKH0YKt36IM1SibSaeWeYxS0+OsJkQAUabPjsLW395NgKNLmhG9v6kn
         Jogw==
X-Gm-Message-State: AB4q+uHlSO1sDH0Q5yImbxu9TpFgNpX9d1UPH9KjJFF7sYY5kJsyLkVV
	2DILG/NsGD9VWAJoqqtv/gdfhm8+fpfjQ2rDFWMgu+wsNHT5ampnq2ODN1bEoZPv
X-Gm-Gg: AZFdTZc/3FFV0gawq339816oqq8mJbHpbjU6Z874LEXfPGPZv/rE7zotPllj7idLmoS
	tLfZWgVxZuQdYUDzng2O1EI2lZq4i+Znz+lW/bldwMtgowwuzJy5el8xv8V7KjeVzNT3GRsiTop
	XL+UH257RRy//xypmwsyh/Yk4FTu4+lg1cSAUYzgmQz0knwdzc3IO6tpyQLPLpVSCGbV8VgOJUY
	lZH7gfzk6ViTGEQCzcriYaU604rgxDsoRF/YKbmxQwY0XvSMJr/WfYp5mLCeC/7I1OXuhX7ROzX
	91cxU05XTG182aWoWXOISVy8Ab8bcw/1X/7OckwQz5wTq1E54CIAg7t93KBdTvQ1H5ZipfStAqK
	SgSyYLUcEezanbj2GpL7eKHXsaQqGnF8ZNLjcB34Hmw8egJCmuzg7TVEtu+ib4mXBqG6l3L5i0D
	gEyvIHZ5Mf2BLjuK86y0vGDKSGlZW5/vhHJyL8UtqQPidrptN20Q97bLV8QmwzBG6AComThIfwZ
	RtgPYiTrYNXqbnHhkJiOjCstJf5zBgSWWix6qHZyL+1Gmiv7KRVDIpGAUl8JR0fdIpWeX6CtVGm
	o5ZAQpw0BWqsXAJ7H/2ICnOdfsUhM0Mzh3grjzSJqCTX9JFyROSrTKyJFfGt
X-Received: by 2002:a17:902:db0a:b0:2f7:5605:4f21 with SMTP id d9443c01a7336-2f77236fc38mr264081695ad.41.1798824073771;
        Fri, 01 Jan 2027 09:21:13 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm275901855ad.73.2027.01.01.09.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:21:13 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] history: check index lock and untracked files before updating refs
Date: Fri,  1 Jan 2027 17:21:08 +0000
Message-ID: <20270101172108.1119837-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"git history drop" does a dry run of the working tree update before it
rewrites refs, so that it can abort while nothing has changed yet. The
dry run does not take the index lock, and it does not look for untracked
files that would be overwritten, because unpack_trees() skips that check
when "update" is unset. In both cases the refs are rewritten and the
working tree update then fails.

Take the lock and set "update" in dry runs as well. unpack_trees() does
not write to the working tree when "dry_run" is set, and the lock is
rolled back without the index being written.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 reset.c                 |  4 ++--
 t/t3454-history-drop.sh | 37 +++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 2 deletions(-)

diff --git a/reset.c b/reset.c
index 71254bde93..4ff5f15a80 100644
--- a/reset.c
+++ b/reset.c
@@ -117,7 +117,7 @@ int reset_working_tree(struct repository *r,
 	if (update_orig_head && !update_head)
 		BUG("cannot update ORIG_HEAD without updating HEAD");
 
-	if (!refs_only && !dry_run && repo_hold_locked_index(r, &lock, LOCK_REPORT_ON_ERROR) < 0) {
+	if (!refs_only && repo_hold_locked_index(r, &lock, LOCK_REPORT_ON_ERROR) < 0) {
 		ret = -1;
 		goto leave_reset_head;
 	}
@@ -163,7 +163,7 @@ int reset_working_tree(struct repository *r,
 	unpack_tree_opts.src_index = istate;
 	unpack_tree_opts.dst_index = istate;
 	unpack_tree_opts.fn = reset_hard ? oneway_merge : twoway_merge;
-	unpack_tree_opts.update = !dry_run;
+	unpack_tree_opts.update = 1;
 	unpack_tree_opts.dry_run = dry_run;
 	unpack_tree_opts.merge = 1;
 	unpack_tree_opts.preserve_ignored = 0; /* FIXME: !overwrite_ignore */
diff --git a/t/t3454-history-drop.sh b/t/t3454-history-drop.sh
index 5b21078a7e..44928e08fb 100755
--- a/t/t3454-history-drop.sh
+++ b/t/t3454-history-drop.sh
@@ -608,4 +608,41 @@ test_expect_success 'aborts when local modifications would be overwritten' '
 	)
 '
 
+test_expect_success 'aborts before updating refs when untracked file is in the way' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit base &&
+		test_commit add &&
+		git rm add.t &&
+		git commit -m remove &&
+
+		echo untracked >add.t &&
+		git refs list >refs-expect &&
+		test_must_fail git history drop HEAD 2>err &&
+		test_grep "untracked working tree files would be overwritten" err &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual &&
+		test_grep untracked add.t
+	)
+'
+
+test_expect_success 'aborts before updating refs when index is locked' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit base &&
+		test_commit tip &&
+
+		git refs list >refs-expect &&
+		>.git/index.lock &&
+		test_must_fail git history drop HEAD 2>err &&
+		test_grep "index.lock" err &&
+		git refs list >refs-actual &&
+		test_cmp refs-expect refs-actual
+	)
+'
+
 test_done
-- 
2.43.0

