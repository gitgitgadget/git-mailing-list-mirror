Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609866;
	b=4jC+dV6+9J5iDHiXRzKX1Dc9rTdGfFbAuV+rmfE+TSI5bxAn0HQmtbcBgffMlTdqfDzW
	 /HveVYVMQegbCZye3SoQQ+WvfqEWeIjEp85QGIA+rFKNlZXQJM1Am2T3zmP138u252C34
	 3fYYYfCJkpnDYF54W8DMJm2BesX9iM2h/reS2mMyb8fJuzckM2QB5kNKj+BiWw/X/bLIs
	 7hUALnf1WvBygbs3uQG73vcCGj48KuyXQTJzX0V6+GM2cOTXbDiCNkkvbKFUXWEBGFTFm
	 YcwJ78e0lMOxSqXmkGDxcwqtxy20pbf7ACcoplb7aCgjrIEuS9Pu5hzsHbvJoeI/MiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=hDFdljLwtLkNbcLFIHBDLk00D6bCHPWkRA/28FQvTzY=;
	b=VYdADNd6ViK7bN0EqY9bgU8hSZPrsW85lI3BdmAC5N3IzwOQsUFqLfHfhsgOWAa3/1Sc
	 jEX/fEwKYmwZSK2VyWeOeHQjltFe4ZNrYFED9D9+XXSlRlnMKSj5UVUEtE02E1vo/eghC
	 uRoBWCiGPsUzGQGOQqEYtHs3jYlbJSt+MUNZ100jUGMoCl7eyVyfSiofu2OWa0fyjiX5d
	 2y5Y0etDAxSCyVVSStE18X1Sb7awukax3S1gHX9nQH27wi9u2FISdCqnePxeuvqJB5JvU
	 grkIIXTa/IYmr/bXZfTLFo4P3/B+ZufXw81ghaDjBocXYZQZb6WTcKrsfKAEbbemZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmYIZ5ON;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB952606A692
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 16:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB952606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmYIZ5ON
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680956596cbso1825028d50.0
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609865; x=1798214665; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hDFdljLwtLkNbcLFIHBDLk00D6bCHPWkRA/28FQvTzY=;
        b=LmYIZ5ONp34Hk2U2mDnuvcC/rEC6D7lm41hYeNKTnY9AD6hT+32qFE+bknc6fVTQLR
         q6ArcDHWDmHvJ2WqRxVHw/jobXQFsq+M8ABZyh7EW0tn/LjlrekwZ61KprCaXQ3qzDQt
         iJr0qiY4GNShQUKLMrAggPaHoBrXnV1japg8pfJYiQtCgBY5PX5sCYTg7Aepj30Wos/O
         5haU5xGG3jlgUYVVab6w6nFYDx3w7CQWZDjj+616hMMrLgo1+O0bVT7u1//W/zfdKHeg
         FReB5SKTMvVXKu2CwA7DVMt28ozQK9jaXhVkGFUbSr1dcXxRyWE4jwub2Q2HpixQR0em
         6L4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609865; x=1798214665;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hDFdljLwtLkNbcLFIHBDLk00D6bCHPWkRA/28FQvTzY=;
        b=W9OpAehyDQjub6MGjuiQb0pOhSwVtzzUMlPgDQMggjK96RAKXknS2Zx6c4Jsd5xZ8s
         6yLoVdzYuji4rplB+tvq+QMHW0dTTi+vX4hm0pwsrzFyGaypocKWT4dR0RadaNPjYT9p
         yP+3jAOZObIO5iQoqbGOapoXtlUDtq1jJ2QR5Em2tGYmxL34mLS+7gVPLvLMGkDfUtGC
         pHeM8pYzh2NCaRp9Tlf0EKQH4lgCz1r/3t4qlNj0Q33Cd4U2I06M0faN+kMMobEGnPzV
         etLj/x61Lt2bLDaFy4ZxGwv59NseykZjCPAzgQCFL2jdRVZX5RJDvRUiP8yh15ebmDeX
         LCow==
X-Gm-Message-State: AB4q+uF34o8xEibBDuCADocOcPqTwQWFQP1gfKoOPHR+ORVEZSlUNErL
	0tEzbfGpjb0YH+kVEaHbbSSGAmK2d8JXnQ0UwqiT4NvVMxuTPGB0obIu+HSARw==
X-Gm-Gg: AZFdTZeysYDe+qQ2bcOvYpBdjZ3jhMkwOrSsl4QKMgjM+jPdKi4SOtxnZjS0rbv3EJf
	iN6FI+JbfYnK5ptJ8USZkCxBRz9Dok/i/CcRbsjLncEvpvs37QyroVzl9ZFvU62oCtrju1e1jVU
	/1LmoZIw0BJDOFO7xFaqnjV5Luywq+m2QMfdkxvPVkqnUxTFf6Ocq7377YB5USXYSFuJyl8q6+4
	V6ZWGEQgVZM5c/js9ewFapZYwnY0IAiW8M3zjHMR7+kubinlx8ET1kH0M/qKQ+F8S8kd80q/iMu
	o7SbvWvrKCszKcQsFSmL5babPQFRJfB24iOyQOAsRIqTkeZP6HsI2Met3z/SxL+Tz16CwRS9Xxg
	qTOB7c0yNg3zaOAp/1XNWcWQsTqewdSZWCIZDFYRApOaHJDaf14uMCY7drsd29EnlfW6CpMkltH
	G1q/4eR3v1SK89VRmSi0R/VUSg2vnq3YtudcKjbtdGMZB1/38tl9raseWfLunkP3LePWzuslv+f
	1vLwZX7sLDP3XqtA0NEFhb2pOFiY0ZBhe09MismXMfBoWJsXkwxgi3Bey5Cq5yneJxcczVZfMAS
	ZAXLYJPggueQFCrmEq9C40UCFvI+s2eOPdOLnVdmTUVWbXCQuffqXQ7syg==
X-Received: by 2002:a05:690e:1c1b:b0:680:c218:7d84 with SMTP id 956f58d0204a3-680cf8f8f6dmr1180496d50.43.1797609864431;
        Fri, 18 Dec 2026 08:04:24 -0800 (PST)
Received: from [127.0.0.1] ([172.174.127.252])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361b1dsm4754709d50.6.2026.12.18.08.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:04:23 -0800 (PST)
Message-Id: <pull.2367.v3.git.1797609863263.gitgitgadget@gmail.com>
In-Reply-To: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 16:04:23 +0000
Subject: [PATCH v3] diff-delta: extend candidate matches 16 bytes at a time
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

When generating a delta between a reference buffer and a target buffer,
create_delta() looks up candidate offsets in the reference index using a
rolling Rabin hash and scans each candidate to find the longest matching
byte sequence at the current target position. Because this inner
candidate loop runs on every matching hash bucket entry during packfile
delta compression and compares only one byte per iteration, it is very
hot and a good candidate for microoptimization.

Extract the match comparison into a static match_length() helper that
compares 16 bytes at a time via memcmp(), falling back to a byte loop
for the remaining tail.

The generated deltas and packfiles are bit-for-bit identical (verified
via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).

Benchmarking pack-objects --no-reuse-delta --delta-base-offset
--threads=1 on git.git (33,440 objects in v2.50.0..HEAD, hyperfine
5 runs, GCC 15.2 -O2):
- AMD EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%; 8-byte: 4.823 s)
- AMD EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%; 8-byte: 8.245 s)

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
    diff-delta: extend candidate matches 16 bytes at a time
    
    Extends candidate match comparison in create_delta() 16 bytes at a time
    via memcmp() in a small match_length() helper.
    
    Changes since v2:
    
     * Added a context paragraph at the start of the commit message
       explaining what create_delta()'s inner candidate loop does and why it
       is hot.
     * Changed Suggested-by: to Helped-by: per Patrick Steinhardt's
       feedback.
     * Added a blank line after the variable declarations in
       create_delta()'s candidate loop.
    
    Changes since v1:
    
     * Dropped patch 1/2 (ref[msize] != src[msize]): re-testing with GCC
       15.2 on the same Zen 5 machine confirmed the v1 speedup was a GCC
       13.3 codegen artifact (only -1.2% on GCC 15.2, +1.1% on Zen 2).
     * Replaced the uint64_t + __builtin_ctzll/__builtin_clzll
       implementation with Patrick Steinhardt's simpler portable memcmp()
       loop using BLOCKSIZE = 16, which beats both the builtins version and
       BLOCKSIZE = 8 on GCC 15.2 (-17.2% on Zen 5, -11.6% on Zen 2) with
       zero endianness or compiler-builtin #ifs.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2367%2Fdaniellockyer%2Fperf%2Fdiff-delta-swar-match-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2367/daniellockyer/perf/diff-delta-swar-match-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2367

Range-diff vs v2:

 1:  05dca880e6 ! 1:  011432bbc8 diff-delta: extend candidate matches 16 bytes at a time
     @@ Metadata
       ## Commit message ##
          diff-delta: extend candidate matches 16 bytes at a time
      
     -    In create_delta()'s inner candidate loop, extract match comparison into
     -    a static match_length() helper that compares 16 bytes at a time via
     -    memcmp() instead of 1 byte per iteration, falling back to a byte loop
     +    When generating a delta between a reference buffer and a target buffer,
     +    create_delta() looks up candidate offsets in the reference index using a
     +    rolling Rabin hash and scans each candidate to find the longest matching
     +    byte sequence at the current target position. Because this inner
     +    candidate loop runs on every matching hash bucket entry during packfile
     +    delta compression and compares only one byte per iteration, it is very
     +    hot and a good candidate for microoptimization.
     +
     +    Extract the match comparison into a static match_length() helper that
     +    compares 16 bytes at a time via memcmp(), falling back to a byte loop
          for the remaining tail.
      
          The generated deltas and packfiles are bit-for-bit identical (verified
     @@ Commit message
          - AMD EPYC 9575F (Zen 5): 5.546 s -> 4.591 s (-17.2%; 8-byte: 4.823 s)
          - AMD EPYC Rome  (Zen 2): 9.236 s -> 8.164 s (-11.6%; 8-byte: 8.245 s)
      
     -    Suggested-by: Patrick Steinhardt <ps@pks.im>
     +    Helped-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
      
       ## diff-delta.c ##
     @@ diff-delta.c: create_delta(const struct delta_index *index,
       				const unsigned char *src = data;
       				unsigned int ref_size = ref_top - ref;
      +				size_t matched;
     ++
       				if (entry->val != val)
       					continue;
       				if (ref_size > top - src)


 diff-delta.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/diff-delta.c b/diff-delta.c
index 7cbedeb507..5eb3ac25ec 100644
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
@@ -382,17 +397,18 @@ create_delta(const struct delta_index *index,
 				const unsigned char *ref = entry->ptr;
 				const unsigned char *src = data;
 				unsigned int ref_size = ref_top - ref;
+				size_t matched;
+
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
