Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326991;
	b=vu+FUiqlX6PziFY1vLH3gbX/rVkIIGZupGr37RdVoorgtKT6e1oDAlI0M73wqEkCN7Kd
	 mtVrITjD018YTVb9fiN8bpMZqsuvNkIdK3BLT4KF2VcuqmAgf0NOug690mh+26T2SWJ50
	 DcX9bXiLWdr4PclZugIge1E13cNOzyipTf0U0LjGh1uj7gUsye+JgSqGhz8IhwlrVkF+W
	 G89vO6V0TI3zUW20mmDIZvn7wt8ngTXhmbxB5tCqtn4KBMEIihvXMHVShxMKgICEg9y5u
	 XCzdS9T9e9IjuTaJtuncLOYV9lnKcNGPvmiNr0dTIL3ZAu81kZN+qTrDAh06rs3HpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=R6npM1w6UpMS7AdEm9wxiUAai+tByJVpzu0ifT1U/G4=;
	b=QKB64NwKGg0GBAhzNZIsADWivUwc1U6uiXm5+gU9Dzp9hiAtAqJ7GKefK3iNX13oyCZw
	 jIASMUqMimcIFaJh7Uulj2tq9frSz1EVEJSkGOG1VhRpQcjdkVsJs8hAFzPGvUtdbf7+T
	 8HXdcefvGfLwGpTSXoK/Wzs33OqMNIVyjrvTuA6LaFHQWGn6PVMQ/lWZXMQAbbryjnLaT
	 OofAZcrimtY2HPqTkIcd+c+wnjhKH4375YNN0Sb1+9F0z/0bX0WgtJ26dBtxIw+jbJ40Z
	 MHQ/BTo802jMZinhXN4u4gAU0akbbVUQLjOgMCHvmMAGl/MVqMIsJJNjeofGuG2+aJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noagaRdh;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3996E606A681
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3996E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noagaRdh
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce150734d53so254330a12.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326990; x=1797931790; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R6npM1w6UpMS7AdEm9wxiUAai+tByJVpzu0ifT1U/G4=;
        b=noagaRdhB3Tr/8eB707XydSvnauD8htBhdUguSau/Po2NikUnt6mrheNZkjPUmT5qN
         i8oJzpfl1fR6XBZECR43WqFiso+hgehRSXeMmjKBK6x3U8EIv2Vuu9DYWFU2ZIy7f/Ub
         AGFwPSz1dT6VSU7+1WnPtr8x47cezB/3Rer8BJS/F1mfC7JWKM7TIkf51jeGdp8bK0zE
         gxlJAtF7QvRM9KGXe6y+MYt52JahNgQSQcm2ZynTspNlwYrkF+UOAG1e6LQI32KC/z/R
         bq8Qd/rcNFM7y45BFITA1pH0sQftgpXstBMiY6IP3CJhxZlWLcea/hQ9CjRWmbsYpygs
         SRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326990; x=1797931790;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6npM1w6UpMS7AdEm9wxiUAai+tByJVpzu0ifT1U/G4=;
        b=ELJrowM7X2WjHfQ01UzgVbNtoyETM40t0sU6W4KdN5lHxwbHwarn7pFD1aq3NgXkma
         wOVwafjE7p4/wRHamvLOiukXYzQkZwRPS4qOcHg4Ek6uxqn4FKcLErFubN6mvObmmKmm
         pIUq89KMlcy9r9LY1oqVt1PlZINSaP56XeafJP7uZlPSzeYhvFhjJge+VHjPZX1Wz1Ug
         Gzg1NizgV7jSSfD654gg1xlz5TkxauK3R/3+n+L0rbZwykbbhohtiFiOkF3MKDtWw3hf
         1BUfZf32V4Bpbcwiom38lwYJgXAfavaAsIYYh+fUU3xfVfZYxI0VJNVCg0xS3NLQxtGz
         v35w==
X-Gm-Message-State: AB4q+uHXJ0gXw721HKv3gfsjdffyOWI3Dzt69khoQybLUgWJiCIgJOna
	GeKjn6T6ntcFmgxZ42FRm6f6nDTY+4loWnmnipFuNmmChYdBVIIsY5JJIssazw==
X-Gm-Gg: AZFdTZeK2aNL23O+/xrSCwRVMLp2bE+sGWs2LowVZAsXsKy6dNMzCLBs+3TsTjUkAaL
	ZktzVgQzWYkmdjb2Jkut6cwCuEfmTGktekRBvaaMtvSJ9Hlum8qLPJ5/+MLu2TwTmEjNnAh5tTR
	Q/yCcg2EYy5gCSjf6EfW2mU2p0dzUXhdVgiQzrAzXN0Yh/QOjWd9MT5yDntTx31/zLokr3Bakr8
	D5BPbTRQ6HTBwLJLt3ht2StBDCntzcHkax2bERj54QrNVEz0p2sfWalSfH8KpRWyCiHYzn2RivY
	O+7zx0Hd2powmY/AQJMphH0TtTajMxu4kwqs+1UPPDc1THr5KJnl9CeF1wkcqAEPt9rb7+LjrZe
	GFysnhsxsv8aAW07ozRXPtowMOAsBA/3JiGFFrAFByk/yCpGRxc1gzqc8qL3b7DGfs4gKKoOJ4B
	pLsnUsaroqlg3cf6PACHd9YfRNsXOykyHJ3UVQK2o0eY+NE+yH6B3NLz+Uj24ZjuMRryGLLD8WB
	cwyfSCr0BYPS3eM6EQG3F2LDwDLysuRBlVIt1EIWOVoi/O6s+b1+DqmXGDofxjr/DvE8jd8+ItP
	oImyQlHOy8sXuaQ0UFN6YoK/LoRuDDfA
X-Received: by 2002:a05:6a20:c894:b0:3e2:86b6:9be8 with SMTP id adf61e73a8af0-423426f543emr7898272637.35.1797326990487;
        Tue, 15 Dec 2026 01:29:50 -0800 (PST)
Received: from [127.0.0.1] ([4.154.183.185])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8487ecesm1170854a12.27.2026.12.15.01.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:29:49 -0800 (PST)
Message-Id: <b13e7a2bfabe8b31a34ea4d4f8c4e126242bed5f.1797326987.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 09:29:47 +0000
Subject: [PATCH 2/2] diff-delta: extend candidate matches 8 bytes at a time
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
Cc: Daniel Lockyer <hi@daniellockyer.com>,
    Daniel Lockyer <hi@daniellockyer.com>

From: Daniel Lockyer <hi@daniellockyer.com>

In create_delta()'s inner candidate loop, extract match comparison into
a static match_length() helper that compares 8 bytes at a time via
memcpy() into uint64_t instead of 1 byte per iteration.

When a mismatching 8-byte chunk is found, locate the first differing
byte with a single bit-scan instruction via first_diff_byte(), using
__builtin_ctzll(diff) >> 3 on little-endian hosts or
__builtin_clzll(diff) >> 3 on big-endian hosts (gated by GIT_BYTE_ORDER
and defined(__GNUC__) || __has_builtin(...)), falling back to the
byte-by-byte tail loop on other compilers. The big-endian path was
verified by inspection (not tested on big-endian hardware).

The generated deltas and packfiles are bit-for-bit identical (verified
via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).

Benchmarking on git.git (AMD EPYC 9575F, GCC 13.3 -O2, hyperfine
5 runs) on top of the previous commit:
- pack-objects --no-reuse-delta --threads=1 (33,440 objects, v2.50.0..HEAD):
  5.294 s -> 4.708 s (-11.1%; -23.3% / 1.30x vs master)

Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
 diff-delta.c | 49 +++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/diff-delta.c b/diff-delta.c
index 08017bb703..c1cb49ef69 100644
--- a/diff-delta.c
+++ b/diff-delta.c
@@ -316,6 +316,47 @@ size_t sizeof_delta_index(struct delta_index *index)
  */
 #define MAX_OP_SIZE	(5 + 5 + 1 + RABIN_WINDOW + 7)
 
+#if GIT_BYTE_ORDER == GIT_LITTLE_ENDIAN && \
+    (defined(__GNUC__) || __has_builtin(__builtin_ctzll))
+static unsigned int first_diff_byte(uint64_t diff)
+{
+	return __builtin_ctzll(diff) >> 3;
+}
+#define HAVE_FIRST_DIFF_BYTE 1
+#elif GIT_BYTE_ORDER == GIT_BIG_ENDIAN && \
+      (defined(__GNUC__) || __has_builtin(__builtin_clzll))
+static unsigned int first_diff_byte(uint64_t diff)
+{
+	return __builtin_clzll(diff) >> 3;
+}
+#define HAVE_FIRST_DIFF_BYTE 1
+#endif
+
+static size_t match_length(const unsigned char *src,
+			   const unsigned char *ref,
+			   size_t max_len)
+{
+	size_t matched = 0;
+
+	while (max_len - matched >= sizeof(uint64_t)) {
+		uint64_t a, b;
+
+		memcpy(&a, src + matched, sizeof(a));
+		memcpy(&b, ref + matched, sizeof(b));
+		if (a != b) {
+#ifdef HAVE_FIRST_DIFF_BYTE
+			return matched + first_diff_byte(a ^ b);
+#else
+			break;
+#endif
+		}
+		matched += sizeof(uint64_t);
+	}
+	while (matched < max_len && src[matched] == ref[matched])
+		matched++;
+	return matched;
+}
+
 void *
 create_delta(const struct delta_index *index,
 	     const void *trg_buf, size_t trg_size,
@@ -382,6 +423,7 @@ create_delta(const struct delta_index *index,
 				const unsigned char *ref = entry->ptr;
 				const unsigned char *src = data;
 				unsigned int ref_size = ref_top - ref;
+				size_t matched;
 				if (entry->val != val)
 					continue;
 				if (ref_size > top - src)
@@ -390,11 +432,10 @@ create_delta(const struct delta_index *index,
 					break;
 				if (ref[msize] != src[msize])
 					continue;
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
-- 
gitgitgadget
