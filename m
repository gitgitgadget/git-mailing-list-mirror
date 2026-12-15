Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339934;
	b=26USKILW1fe53FqsSt+1eIhOnnH5Gzaeuo6xf2BKpG97PkrtfrjjUtEkDU3XCPQx/Jh7
	 pPtx8cVQ7mVgzqzmq1jtX8ut5d7SQH3WHBLNfL+0HTnMpA8Aabdl5FZ1F4AJ4uV4giHHa
	 BdUgtJOUXOLgz8YnYmA0o4X3XRW72nEyoJp6jyyVCPkh7mMWrGw/iBP0FdZ4HBm7Xo/Rv
	 5XSsQ/GKt/1GbkFsOh02xzYj/ktFBpFmOg3wwDt2BK/U6gcd4xH3ICa9+mlr/nKVdfMO1
	 9KHuAuE4flq0tAM4wlTqv9xFLtJG8Si2eIGEbboHbqprYdim0lKPLGWMOmElfKhP9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XnyCDcDjgRs9IGT1lQH3t0uWuIJJ7pVnvGh/I1izNVc=;
	b=mvi20vmYBkP8xrO4yNaej0AMhYKEK23kNijH0WBz4c/3wnbSkrKI7YYVMK+r3QSS+/OP
	 6gWvM5pueCFNGAAnTlJROAuFpRXjJqIIt9FHSJPUAa5U3jA7BzUmFbfxHuSgbms/FN8ww
	 vaoCO3DRm3Kpl9LsFD/T4RyeUEk16SZyfQW5Mm0C3yEU/Ec+YMqbUAoMMAzQ0tmDYFhN9
	 J0Dy5EZBaSatuNeAVtIq78Ix1XYfnqb2vGxe9/cX3U5FoJtnVCpbrghzVKIhSuK9eIzlo
	 WySv3cvhyAdsRXhunbSmq3fzvPfXZeru/zD7l5PQH1qDL4BQSm4myzzT0ZxCp4Od5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUc79oy6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9119D606A327
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 13:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9119D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUc79oy6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so4513025e9.3
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339933; x=1797944733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XnyCDcDjgRs9IGT1lQH3t0uWuIJJ7pVnvGh/I1izNVc=;
        b=tUc79oy61tPDoyXGBl3juQAO+6rapXtaN6xaSw+GPTx3cihbBTkVcx/BLW1/oj0dVb
         HgqxQC8qVV/hBN8BNlqpL5Zki5ygx9HgsJ3c4OHKaSXosmdbnz4tblmHdg8yy26aT9HT
         vNEfdGwBpRukYOOglTYw5dehEArf52MsOInuWww9L2vL6nR/vC0+L1G44M8dJd843Kta
         Qh0bBxkVUrQiHTQt4t0/zn3+Nm9XGp+p3H15Cv4bxYOeV5Ypnpy6z0bN3CgHPShoZ6FH
         JskD7XBz5Y6V2yhq4t0l3LOxufdJKjfcVolBHMFWwPKrR4u2Lx94as2rXLjQ12wbIm4w
         8/9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339933; x=1797944733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XnyCDcDjgRs9IGT1lQH3t0uWuIJJ7pVnvGh/I1izNVc=;
        b=afcvjNKvVz6o30wX0bVP4gUgJuBigBr4VG6iSsNfINYe7Bz7SG/SMMVnYpHWqAYjn6
         N8h1SyD4vKizCSTcMsV6cwrXBc64bNxSu66eFeGYA0Lo97vuyYRx54ijaqUAg4udhjCU
         x5CLMcN6jXdr/82WCJL37tLBFX9fMrVdVTHO/0Bo5AasimGTzjvTDEd+4DUAB8rkDfO7
         MGje5LMzkupGrEpAjSJmhiVn2oidCfVd4DtmaSauwyep/u6NeeQy860tzS+etNtVqd27
         AXoSZ8rOBKzo0/1M7ugQVbODoEHu2xqBWvu8q1xv5EjEXhFXFcXDoFl2d+52s5egqaB/
         lQDA==
X-Gm-Message-State: AB4q+uEAqzA1ELhoqzu9H6Qfi2hsXeISg/ETKIvSJcVKIpZkVZZpSqzP
	yZ0Aaudy9+xV6DzAPC7W2Tc5u9JuHGPmabALc+9Zaca+SQ+84UZnbgY4qxAmUg==
X-Gm-Gg: AZFdTZfoC+NyVMxNFeU4vUWkg5GRi0xN+EomwtEeO/xa2p86pXB5VwKqlZG6WPTsmlV
	Qwvo3pGeOPZQ3hpm4mqQuao5fsn8iMO+hhjsdm3huRocb6VQjTZ2gBONFTCmWJAhFWQQfoWrpEh
	RGCRcezT49dAvuq5GYIM3rfZQo21mERYWicLksAkL2ZLwlLqS647RqVIz3MEFZCaClCVuIRvATV
	bbVt1kpR/OEMgJlp5zCpcOXUr9HmTuhjLBZM8KOPX0bLynpqgCDKClTfo+MtMof4/ld5w4cOjRA
	/7MBPanOab0HBRh+38fUbbswFTgHgfolIpAShtkoZMTqawx00zS8nvrHYpg7l0xc1oPkl8r/RPn
	S8uQLH8BhriO7S7+CQZLSiUbCM+9itSHxIcsuTGGCYaWGhJa0eD6fe8+OeGkpoEffNcXnZCFHnJ
	K5XJGG4e9ywhXErPw1nCSLeXtkFK7DR3qf0PUUP7GTHzVqRNDPTHgTwRvajo9muJJWSlQwwzhu4
	WCN9Zs7NYetW1pszirAVdQ9stCKJRmUdSytRqkH06VFvsnGpLMz1GO8jhzZwVVbU37JPUbWh5cs
	QQ5VvhO8W1zt9MFKCxpgUPlAWInSkliAbHIVZDltpv6G5nFXYzdmKIF0LkqyKBpM2iudkhpG7fe
	4n78bYerDRCgIltxXT0ZkdIphRcswfbZAT1MCJ1TELRYks7WXR5g6n9jPY5GtnckvsPChN0eG4h
	Yi+30WGU2YvPfUnW0HmN9WQvJESo0UJxItTStJTSBlI6ZVjuyZd3njn5fyoLdZHg==
X-Received: by 2002:a05:600c:314f:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bd8c1962eamr37315325e9.7.1797339932988;
        Tue, 15 Dec 2026 05:05:32 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm69948785e9.13.2026.12.15.05.05.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:05:32 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v3 3/3] xdiff: drop LONG_MAX check on merge result size
Date: Tue, 15 Dec 2026 14:05:22 +0100
Message-ID: <20261215130518.2584405-8-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261215130518.2584405-5-christian.couder@gmail.com>
References: <20261214165047.2377520-4-christian.couder@gmail.com>
 <20261215130518.2584405-5-christian.couder@gmail.com>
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

Since 288266c11d (xdiff: use size_t for merge buffer size computations,
2026-10-16), a `size > LONG_MAX` check in xdl_do_merge() makes sure the
size isn't truncated on LLP64 platforms like 64-bit Windows.

This check was useful because that `size` was assigned to mmbuffer_t's
size which was a `long`. Since 81db32ddce (Merge branch
'jk/xdiff-size_t', 2026-10-15) though, `mmbuffer_t` has been replaced
with `mmfile_t`, which uses `size_t` for its `size` member.

That size was still passed to odb_write_object(), to
write_buf_to_worktree() and to create_file() in "apply.c", which used
`unsigned long` for it, but the 'ep/size_t-object-and-buffer-sizes'
topic and the previous two commits have changed these to `size_t`.
So the `size > LONG_MAX` check in xdl_do_merge() is not preventing any
truncation anymore.

Let's then get rid of this `size > LONG_MAX` check and allow sizes as
big as `size_t` allows, so that merges with results over 2 GiB no
longer fail on 64-bit Windows.

This also allows us to clean up related tests in "t4300-merge-tree.sh".

Note that overflows in the size computation itself, for example when
`size_t` is 32 bits, are still caught by the st_add*() calls added by
b1313872ce (xdiff: check for overflow when computing merge buffer size,
2026-10-16).

Helped-by: Patrick Steinhardt <ps@pks.im>
Tested-by: Tanga Joris <tangajoris@gmail.com>
Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 t/t4300-merge-tree.sh | 13 ++-----------
 xdiff/xmerge.c        |  4 ----
 2 files changed, 2 insertions(+), 15 deletions(-)

diff --git a/t/t4300-merge-tree.sh b/t/t4300-merge-tree.sh
index 41386d6025..54bf6c0327 100755
--- a/t/t4300-merge-tree.sh
+++ b/t/t4300-merge-tree.sh
@@ -430,15 +430,13 @@ test_expect_success EXPENSIVE 'setup: base commit with attributes' '
 	git commit -a -m side2
 '
 
-# We have LONG_IS_64BIT as a prerequisite since we guard against downcasts
-# from 64-bit size_t to 32-bit long (for example on Windows)
-test_expect_success EXPENSIVE,SIZE_T_IS_64BIT,LONG_IS_64BIT 'no buffer overflow in merge-tree --write-tree' '
+test_expect_success EXPENSIVE,SIZE_T_IS_64BIT 'no buffer overflow in merge-tree --write-tree' '
 	test_expect_code 1 git merge-tree --write-tree side1 side2 >out &&
 	tree=$(head -n 1 out) &&
 	git cat-file -e "$tree^{tree}"
 '
 
-test_expect_success EXPENSIVE,SIZE_T_IS_64BIT,LONG_IS_64BIT 'conflicted paths are listed without buffer overflow' '
+test_expect_success EXPENSIVE,SIZE_T_IS_64BIT 'conflicted paths are listed without buffer overflow' '
 	test_expect_code 1 git merge-tree --write-tree --name-only \
 		side1 side2 >out &&
 	sed -n "2,\$p" out | sed "/^\$/,\$d" | sort -u >actual &&
@@ -449,13 +447,6 @@ test_expect_success EXPENSIVE,SIZE_T_IS_64BIT,LONG_IS_64BIT 'conflicted paths ar
 	test_cmp expect actual
 '
 
-# Ensure we properly identify a downcast from 64-bit size_t to
-# 32-bit long on Windows
-test_expect_success EXPENSIVE,SIZE_T_IS_64BIT,!LONG_IS_64BIT 'merge-tree dies when merge buffer size does not fit long' '
-	test_must_fail git merge-tree --write-tree side1 side2 2>err &&
-	test_grep "failure to merge" err
-'
-
 test_expect_success EXPENSIVE,!SIZE_T_IS_64BIT 'merge-tree dies when merge buffer size overflows size_t' '
 	test_must_fail git merge-tree --write-tree side1 side2 2>err &&
 	test_grep "size_t overflow" err
diff --git a/xdiff/xmerge.c b/xdiff/xmerge.c
index 5a78b88fad..2ef9c049e5 100644
--- a/xdiff/xmerge.c
+++ b/xdiff/xmerge.c
@@ -669,10 +669,6 @@ static int xdl_do_merge(xdfenv_t *xe1, xdchange_t *xscr1,
 						    ancestor_name,
 						    favor, changes, NULL, style,
 						    marker_size);
-		if (size > LONG_MAX) {
-			xdl_cleanup_merge(changes);
-			return -1;
-		}
 		result->ptr = xdl_malloc(size);
 		if (!result->ptr) {
 			xdl_cleanup_merge(changes);
-- 
2.56.0

