Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267073;
	b=kLKzjM86pGYWnYSuyPbcF+T0qImw3sZYNv4MKK7P1OP0/zBCK7FUdypy49Hgt+W4znFv
	 gWjAAhnE78j39UAPKmQYbkdv4SEMM9OD+yt/G1jrk/IgKt9udSh+LBMhovBBUtqkWdaiq
	 S3Sh23IUrSjNTpAmev68S1OPYIDIzHcYhLtLvsQ3Km4PI2Z90/AYyF86+2KAalqyho8eE
	 muKPCFyebhuUzjnzzDNcmWoghHVFoQw/2HM2kYKxjVugy0ueTRsDDcQSkGa4TL3l/yCV1
	 zeNd3cRgun0NVnP/3ei2HAUaVqdRRbkbzDhJT+Ytpt9DeJ5pq0Hxh9hHfsxAo/HXN0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ldXZRjjtdT6Pr0OZirsGFDy9PR4Z8C8q9IRRtkN6pII=;
	b=4BevhQoKx0oLTDNwqP4ldViK8v2QUOOVFNjP6JBYbgQhQmRPX85YsMIkXAPKzsmrizxF
	 d4MwFcQUjes5NQzsetQsEOIQTCGQ2fTxRVjOTzN3tAm9AwCeWhTtMFtG0zYX2LlqysFJM
	 EfJA4xoXxDZrVEPKvpY0K+HSaj9hLDTR61ibFiaou9+EVg17HBwjSvagiSP1555SQLuM1
	 zVQUlohVv6qIVCte4n9kG90L2t++FtfK2+D7aJxlHODLgHMJhZpmhqftwHzNCGwIsUwIu
	 VquDkO4DmaUaYRhdb9c8jZTLHAs6mT7EhsnwkWbNBNrgezxcTG7zee6378As1MX8LwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaPZEXZ4;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED716606A32C
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED716606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaPZEXZ4
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so30997205e9.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267071; x=1797871871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ldXZRjjtdT6Pr0OZirsGFDy9PR4Z8C8q9IRRtkN6pII=;
        b=TaPZEXZ4sD9z9VsHRUUQRLUO7O17sdkWYuFLhiVSEN5ada07y1xh60bUd/qoE1haZr
         X9ESy4aDPGjnwbXJelxTmQ53z5dUvjLN9QN+N7c4vqIBTOOnBRbAlnwEG9QP2ZP9gawz
         pou1ZQA8gCByXRFpsrfiNwZws/3cjBZQJVXm60B9RSkEyl5LMSu/QCg+D0uXE3yuqOOB
         o2OwrFmLNnmydiAyulyPkOgZxDEtnrH4/Oi+o25LdlmYTZMPVe9msJUTf+9zaPyQcL5c
         IkyzFCYO7HkiEeaMs/FwEx9uz1chtkrtcTo56aTI+tzu4yJTYTbPHNxUmn/iMPemQ8Bd
         khHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267071; x=1797871871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldXZRjjtdT6Pr0OZirsGFDy9PR4Z8C8q9IRRtkN6pII=;
        b=vUIWj+crfTbMGiELzUGRD5pFAZEktzfbSdDY5sRZMcrib+9lZ6gKSNuKppmOBLD9VV
         vfx3BACULiy1k5cRe49hIKqe4zr2XsmGZyUmadvNxqgrWuGdnGL5YEs0THORply5Nl4J
         HjLT1/zG7UROQVseH2J1+lSMAXNQF8wWNZ/tO7bzXsaXiGz+EAYI0+M1enoHuOaIovU2
         bSpWhNVAinqqRbYxh0nb/CC6xMiATFAA/btSumB5qk6UGYjUmrrKYQoLzpMHaCVDi7tK
         TuhKphXXqHMMTyibSwGQnGZbEmVVrRzifTAYJsvGgkMfG6FkDhme9t/tsPfTmEy5SeN+
         yqZQ==
X-Gm-Message-State: APuU4Z8Z5E0dGJLDvJQyohK6HaoFG620eH2GJmmD+iT8GAfTFcOP7wfx
	+cxKuj1BcZIM4j0O3YJLz3sFAYty4CxdGGZph6DZANyNQF+Gre7qSdUjYGIynQ==
X-Gm-Gg: AZFdTZeLkKGIcfs98EvdtO14g/7i+A/zBTvw+63Z65Y8gs+VJSMToL6tMK3RDcPVDHt
	VE+zo82Oy2q5IO97KzopPrFvSjU1A981sDCtnfEk3ZmUq1Sj6YSamDXFWHm3HfnPpi/yQNX8RUA
	FGYTaVlSBgUCO1iuC2mDMZh3few3jVTXhJpwqG7ZI8UFjH77coJ8VzJE3q+BLI6xjZE82zadpB2
	/+z1QwdOCIlci4kN+NxN8qSMORm6NVfCHzrzoGPnMXbiieg5AH9NbyDYc3tlboDCL9FEOEOhRqR
	ZcxDfQH+yS15QHfj7I8K3SGLbQ9lM7JQVx55RvSxkbLWpWzHkeLCQELQF/tktTh/8vRbBIUZbVS
	+qnUdEtHcuBpZobb0T1/9hj0NIq2ukg+5CFUYnovRObrIaSNT/BXQUp58no7VXTSDZMokY3HYWX
	RbOl6bB0oDG9J9onldg6VdNLLE1v5AUD0Ye05RL+RaF/uIYYylxTwzZaoyO+E6HeQjTR2QQW0Ai
	ce+8++hORkvfSZJ2sEpkuQB09jpdDjkMZ7f72Z6FVc4jS4iwBpGZihMbA0dYRz9Sd9RdLDh/kxX
	cPlIPrJKCk1OE0/1dTzBMBDCfxDPhXJQ7dt+LIvqvu8pa6URLA+HszwRQXPdLzEG8BXiNPrHNfy
	DuaxIqv0gm4VCsn/1Zt6lQS0R10hg7V+DN2C3t1By6Y0nQrh56XZHY1XR+rGqZ9yhpdhTPGopie
	3jqCaG3JZkMaejytiHv+/TuldddIzQerSUgjJ4471Z0GEUamF13VIAxa3LaVer
X-Received: by 2002:a05:600c:4e89:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc368a6145mr121637635e9.28.1797267071265;
        Mon, 14 Dec 2026 08:51:11 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm11134385e9.10.2026.12.14.08.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:51:10 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v2 2/2] xdiff: drop LONG_MAX check on merge result size
Date: Mon, 14 Dec 2026 17:50:50 +0100
Message-ID: <20261214165047.2377520-6-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261214165047.2377520-4-christian.couder@gmail.com>
References: <20261117174353.1158905-5-christian.couder@gmail.com>
 <20261214165047.2377520-4-christian.couder@gmail.com>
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

That size was still passed to odb_write_object() and
write_buf_to_worktree() that accepted `unsigned long` arguments, but
the 'ep/size_t-object-and-buffer-sizes' topic and the previous commit
have changed the types of those arguments to `size_t`.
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

