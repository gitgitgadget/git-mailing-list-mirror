Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535758;
	b=wQ/yqjpofg9dyEw5kdhQi4v7UEUASPwEJfx5E1P0BFApyejx4S+raKmi6fX2GtEKjW+5
	 Qfx5cVSAq0+EzmuYv13WDihOxvua9AGv6NM6FUywtYz2y8Kgcod2TcP7mZb/sNYd/bAQv
	 IHLwb6K6TCAwZ9b0Q5Q3g8UDGqvmNlCaYd6vhUvvzbMwzfX7mVoriUA29GLjaExj7Vbhb
	 sy+B455tUjVx2kZbVQo8RkcwqhFe/c9h0TKvQzLPPNTeUs03OLk7F+58l73AErl0FN7sF
	 xtLTjDKVmOt5noUdOB/v3dEYg3rrzoDthkFMXpOja8Dp5w/881SjbwSwTjcD8lRfwHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PkP4boSorOZYeldKXd+Gnp4SKK5ckC7HJTnvNgFLXgA=;
	b=EXeYWAhyUPA68xLQwYliDJSFdndEOJy5usf3kVyBrfPgo99eQvs2o90jrQCkX/q6kfT+
	 bqlHb0f6Svnyvgx5eDhLKohvv7+l/voEcOwtQmxViqt6ikrwmVOh5QPK21GFEgmc7DM1A
	 ShXTw6R+zbcOitfUOLpWGiz9uULreFUYbcfxnrjw2jFPASaAsSr2ulEJBOBfIvtR49Wsc
	 beN3xwXUfkkaNlWzh/IGDQsjOyKaLrQPgD9hMDncQxF5EpXKF3ipZ6a1cDkW6dDBYNbDA
	 SjIgrM9mqZORChZATRGrnFPvbq4vHgpL4utjyp5QnvHJ8qxxV0izPGpv/3FOJ0+xhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4ny0Gyb;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96930606A33D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 19:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96930606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4ny0Gyb
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71e022635e7so630436eaf.2
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 11:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535754; x=1798140554; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PkP4boSorOZYeldKXd+Gnp4SKK5ckC7HJTnvNgFLXgA=;
        b=E4ny0GybrrmApWdddrU9HMn43kpOHs6aPtIFQQfCOi+2Vh/jEbgsm2qDtZyaqQNeaH
         VQAwdE26iapRdQo0D8oVnu2btUXWdd8XynjB7oNOsOgqWtOmhL+RJIea2kNP/IJQqXqr
         aSgyiAJ7T7F3zxjJNWLeSYf/iS34vZ3tfTHbq+AKuXbYt90km3WMR9nBYkf7WwB90O+e
         XuKvbSee9sSpnXtokJJ6Gb2NUf7eXfV9cBcru9bUieSdz5fdxJ94CiB8DOVcFO4ItdUV
         DtxZtR0zz1pFS4x/ccjfuxyhjmSq/8vhIvDJToOuPprMMezpXLNKKd3+/R870jV4xX6X
         x0MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535754; x=1798140554;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkP4boSorOZYeldKXd+Gnp4SKK5ckC7HJTnvNgFLXgA=;
        b=Ts0Ts+o6YLPMloKZUAaMSSTqOdsF3/KL+g4hlnFIDP5+hdRCWouRRLp/Jf7gIcCPSo
         oxc/r+CH+TfyiwTUmvbi1/71xoH/xLcTarxtqynfAxzRahRot2Y/zAjLYcAU0DBNfnIV
         QESZ985bt/IPVUZ5vY6wyhpG+37zftNoV5rweZjiKHUlVqa4RN4B4Lq54QdCyMxPA1HD
         hSejRoGuukEpAy2RDoTvQFN+GgoJSllHTU203L0UCALGvBDJh3zdM4//+LMsxFAlyBmI
         qqrnUnelJGdDeEZ8S0djj1/vx2KsFVpVRbtqA5JAJPqUUBQB80U8i8i3whmIs8Btj1EH
         BLGA==
X-Gm-Message-State: AB4q+uHhKS86qbxwzN6B7sD8tZWFGPAFRYn6ePEQRDSRParJ8u824gog
	x0gd7GNCmM5Y+rUDXoOnFsF57m/jaOmfeYQRMTClSP1MPTVJSyLIf86vksMupg==
X-Gm-Gg: AZFdTZdmvbOLm7CnMD2tHZCWcZEmp2PL5yXHuGgkUwlTfbo4enxCNXq065u96TVWdZi
	cms/NZqfwjg0ed0Q7gVse9Kua36K/QSCEx8Uq5H+Ji+Hdn1APYMpyeLgBzyjaaTZS32wUSXpVLJ
	VEE3ysyb6fCVTt2cw4sb1YgnPrUCeawezfHRzEadQWuUnALFZXtJoglsXA+SJKoHJRs7C22Lt0w
	+rZeYiPzGJ/iTnxesPu+Rp8L7FFGhN079aDHUUkmuItpvAe0iWRprb71BRv+EgJCy3gzgt6vLS0
	dhLrf9oUYMvkGqaTex9BS9Y6tiQ3m4X/6sObEkIW1WJHSxgzNrIiDl3mQS8hPkqaZH0ny7OjvBd
	zeBa7ifCZGe/qbNgjFHFdVOkX47SVPjzas2bzGqZtAc+2vZXiSzBR4Xxai4Nzo5kRu7ayCY7Y7b
	wqRQDqca8fOcuCvmJGT/CA+D143DhYJtsYu82kM4J3MV5oetIO/u92JpwRfennWAHIzTewVz3x8
	6DrVZWoQtI/AtzSgTB2uFjJNDcbLp7KNlMBb3KHP33hWREwk1rHdZdjfR6kvopiCK43w0lenL9h
	hQ/aclkhbozN+hYa5PuUWv6qS2m8eajYzCL2w6ByJ1TtoCNKt13Wu9lNplK2rqWY3JsxZnw6FQ=
	=
X-Received: by 2002:a05:6820:200c:b0:71a:e645:ddc3 with SMTP id 006d021491bc7-725d7e58aa7mr2184862eaf.34.1797535754375;
        Thu, 17 Dec 2026 11:29:14 -0800 (PST)
Received: from [127.0.0.1] ([4.150.182.33])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm8354981fac.6.2026.12.17.11.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:13 -0800 (PST)
Message-Id: <pull.2367.v2.git.1797535751600.gitgitgadget@gmail.com>
In-Reply-To: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 19:29:11 +0000
Subject: [PATCH v2] diff-delta: extend candidate matches 16 bytes at a time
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
Cc: Patrick Steinhardt <ps@pks.im>,
    Daniel Lockyer <hi@daniellockyer.com>,
    Daniel Lockyer <hi@daniellockyer.com>

From: Daniel Lockyer <hi@daniellockyer.com>

In create_delta()'s inner candidate loop, extract match comparison into
a static match_length() helper that compares 16 bytes at a time via
memcmp() instead of 1 byte per iteration, falling back to a byte loop
for the remaining tail.

The generated deltas and packfiles are bit-for-bit identical (verified
via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).

Benchmarking pack-objects --no-reuse-delta --delta-base-offset
--threads=1 on git.git (33,440 objects in v2.50.0..HEAD, hyperfine
5 runs, GCC 15.2 -O2):
- AMD EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%; 8-byte: 4.823 s)
- AMD EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%; 8-byte: 8.245 s)

Suggested-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
    diff-delta: extend candidate matches 16 bytes at a time
    
    Extends candidate match comparison in create_delta() 16 bytes at a time
    via memcmp() in a small match_length() helper.
    
    Changes since v1:
    
     * Dropped patch 1/2 (ref[msize] != src[msize]): re-testing with GCC
       15.2 on the same Zen 5 machine confirmed the v1 speedup was a GCC
       13.3 codegen artifact (only -1.2% on GCC 15.2, +1.1% on Zen 2).
     * Replaced the uint64_t + __builtin_ctzll/__builtin_clzll
       implementation with Patrick Steinhardt's simpler portable memcmp()
       loop using BLOCKSIZE = 16, which beats both the builtins version and
       BLOCKSIZE = 8 on GCC 15.2 (-17.2% on Zen 5, -11.6% on Zen 2) with
       zero endianness or compiler-builtin #ifs.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2367%2Fdaniellockyer%2Fperf%2Fdiff-delta-swar-match-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2367/daniellockyer/perf/diff-delta-swar-match-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2367

Range-diff vs v1:

 1:  06a46fcb03 < -:  ---------- diff-delta: skip candidates that cannot improve best match
 2:  b13e7a2bfa ! 1:  05dca880e6 diff-delta: extend candidate matches 8 bytes at a time
     @@ Metadata
      Author: Daniel Lockyer <hi@daniellockyer.com>
      
       ## Commit message ##
     -    diff-delta: extend candidate matches 8 bytes at a time
     +    diff-delta: extend candidate matches 16 bytes at a time
      
          In create_delta()'s inner candidate loop, extract match comparison into
     -    a static match_length() helper that compares 8 bytes at a time via
     -    memcpy() into uint64_t instead of 1 byte per iteration.
     -
     -    When a mismatching 8-byte chunk is found, locate the first differing
     -    byte with a single bit-scan instruction via first_diff_byte(), using
     -    __builtin_ctzll(diff) >> 3 on little-endian hosts or
     -    __builtin_clzll(diff) >> 3 on big-endian hosts (gated by GIT_BYTE_ORDER
     -    and defined(__GNUC__) || __has_builtin(...)), falling back to the
     -    byte-by-byte tail loop on other compilers. The big-endian path was
     -    verified by inspection (not tested on big-endian hardware).
     +    a static match_length() helper that compares 16 bytes at a time via
     +    memcmp() instead of 1 byte per iteration, falling back to a byte loop
     +    for the remaining tail.
      
          The generated deltas and packfiles are bit-for-bit identical (verified
          via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).
      
     -    Benchmarking on git.git (AMD EPYC 9575F, GCC 13.3 -O2, hyperfine
     -    5 runs) on top of the previous commit:
     -    - pack-objects --no-reuse-delta --threads=1 (33,440 objects, v2.50.0..HEAD):
     -      5.294 s -> 4.708 s (-11.1%; -23.3% / 1.30x vs master)
     +    Benchmarking pack-objects --no-reuse-delta --delta-base-offset
     +    --threads=1 on git.git (33,440 objects in v2.50.0..HEAD, hyperfine
     +    5 runs, GCC 15.2 -O2):
     +    - AMD EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%; 8-byte: 4.823 s)
     +    - AMD EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%; 8-byte: 8.245 s)
      
     +    Suggested-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
      
       ## diff-delta.c ##
     @@ diff-delta.c: size_t sizeof_delta_index(struct delta_index *index)
        */
       #define MAX_OP_SIZE	(5 + 5 + 1 + RABIN_WINDOW + 7)
       
     -+#if GIT_BYTE_ORDER == GIT_LITTLE_ENDIAN && \
     -+    (defined(__GNUC__) || __has_builtin(__builtin_ctzll))
     -+static unsigned int first_diff_byte(uint64_t diff)
     -+{
     -+	return __builtin_ctzll(diff) >> 3;
     -+}
     -+#define HAVE_FIRST_DIFF_BYTE 1
     -+#elif GIT_BYTE_ORDER == GIT_BIG_ENDIAN && \
     -+      (defined(__GNUC__) || __has_builtin(__builtin_clzll))
     -+static unsigned int first_diff_byte(uint64_t diff)
     -+{
     -+	return __builtin_clzll(diff) >> 3;
     -+}
     -+#define HAVE_FIRST_DIFF_BYTE 1
     -+#endif
     -+
      +static size_t match_length(const unsigned char *src,
      +			   const unsigned char *ref,
     -+			   size_t max_len)
     ++			   size_t len)
      +{
     -+	size_t matched = 0;
     ++	const size_t BLOCKSIZE = 16;
     ++	size_t n = 0;
      +
     -+	while (max_len - matched >= sizeof(uint64_t)) {
     -+		uint64_t a, b;
     ++	while (len - n >= BLOCKSIZE && !memcmp(src + n, ref + n, BLOCKSIZE))
     ++		n += BLOCKSIZE;
     ++	while (n < len && src[n] == ref[n])
     ++		n++;
      +
     -+		memcpy(&a, src + matched, sizeof(a));
     -+		memcpy(&b, ref + matched, sizeof(b));
     -+		if (a != b) {
     -+#ifdef HAVE_FIRST_DIFF_BYTE
     -+			return matched + first_diff_byte(a ^ b);
     -+#else
     -+			break;
     -+#endif
     -+		}
     -+		matched += sizeof(uint64_t);
     -+	}
     -+	while (matched < max_len && src[matched] == ref[matched])
     -+		matched++;
     -+	return matched;
     ++	return n;
      +}
      +
       void *
     @@ diff-delta.c: create_delta(const struct delta_index *index,
       				if (entry->val != val)
       					continue;
       				if (ref_size > top - src)
     -@@ diff-delta.c: create_delta(const struct delta_index *index,
     + 					ref_size = top - src;
     + 				if (ref_size <= msize)
       					break;
     - 				if (ref[msize] != src[msize])
     - 					continue;
      -				while (ref_size-- && *src++ == *ref)
      -					ref++;
      -				if (msize < ref - entry->ptr) {


 diff-delta.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/diff-delta.c b/diff-delta.c
index 7cbedeb507..5917f40548 100644
--- a/diff-delta.c
+++ b/diff-delta.c
@@ -316,6 +316,21 @@ size_t sizeof_delta_index(struct delta_index *index)
  */
 #define MAX_OP_SIZE	(5 + 5 + 1 + RABIN_WINDOW + 7)
 
+static size_t match_length(const unsigned char *src,
+			   const unsigned char *ref,
+			   size_t len)
+{
+	const size_t BLOCKSIZE = 16;
+	size_t n = 0;
+
+	while (len - n >= BLOCKSIZE && !memcmp(src + n, ref + n, BLOCKSIZE))
+		n += BLOCKSIZE;
+	while (n < len && src[n] == ref[n])
+		n++;
+
+	return n;
+}
+
 void *
 create_delta(const struct delta_index *index,
 	     const void *trg_buf, size_t trg_size,
@@ -382,17 +397,17 @@ create_delta(const struct delta_index *index,
 				const unsigned char *ref = entry->ptr;
 				const unsigned char *src = data;
 				unsigned int ref_size = ref_top - ref;
+				size_t matched;
 				if (entry->val != val)
 					continue;
 				if (ref_size > top - src)
 					ref_size = top - src;
 				if (ref_size <= msize)
 					break;
-				while (ref_size-- && *src++ == *ref)
-					ref++;
-				if (msize < ref - entry->ptr) {
+				matched = match_length(src, ref, ref_size);
+				if (msize < matched) {
 					/* this is our best match so far */
-					msize = ref - entry->ptr;
+					msize = matched;
 					moff = entry->ptr - ref_data;
 					if (msize >= 4096) /* good enough */
 						break;

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
