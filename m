Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339750;
	b=4m7OqDy6vmRJEgC9saywNim3i4vmVtfnjxb/s5Qorxye/4zPXOM2qeJ7VRrvJcYHWw3E
	 ce1rQdwbSBzz1iPzeutbebuRiTU2AXoeKAGCuYnoT/86FDyGR0de7XpAtx8fBeGGZtWIo
	 8j4K3llH1MN8RSO5QNUO3VwDcKvs3pQrqZin5UsSQ+K0k8tjkqkNo5Z8BNjlsqlM1sna8
	 49G+413ZIR2fP1DpMIHdd/7pj84AA61S4T5+WlceBPnQWCPy6EQho3W3c1efG7z98nBxi
	 QFNcthKn6s/6eGXEkhiEj+NEvmAbfN67nlSbBWR9Xcsu30ADlC1pTqOnoLzRBD90LcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=eQOZMqg/g7RDEorXVhlPbzNHQ9RxNuEPLVuoCeMpRMQ=;
	b=j3+T6l8om2ivDoJbIFg15CFCrib7yD789+NWkofNSurqVAraJCB1IPZ5T6WixNsx8mUO
	 42VxhClKZdCYLn9qGB6PzacVTKuOXoFHWRb321ckg8VfTUNYlG6Dq7x8s7aBzmcoRLBkv
	 45EJ8jUXcF1gSz9xKmAhrOAWa7iXmoJMW9ISHDEp5X6MFkK8KviCTWGxeXSIK9Fv7Y8Fo
	 pithNpQyNVROuzBwTJKGtU15wXOKm2LUc/viynghUqP0keEqukMF0LOYHEBteVEndvglm
	 nG3WW59lbkQDsfYp3ieEI5PYyaoR1sgu6YUvtH9xktKpneEhZAEx4w4HcRVtw25aR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2BGC0hk;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E79606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 13:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2BGC0hk
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-844a8bf7e25so356537a34.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339749; x=1797944549; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eQOZMqg/g7RDEorXVhlPbzNHQ9RxNuEPLVuoCeMpRMQ=;
        b=h2BGC0hkCAGXDc6yvM9Tuw1fzTyzUhMv/TN9C/YwzAbgD++0cZ0Q9fRgbLfyhA2PYe
         gUAvzJrfZ+PHRjingoaAqogTGPgdWVWdcGluRtzLB5Kg+WeXsJ0vLkL8DXwsJAbS1TMa
         mqUGrQe2SH+ibON4z5LY+tXGLoCEE8lnv97+JZK7oyU2WQUubQSoMfMol4uuXBluSGuI
         uSzJwjmSm/Qnxsqscy+3p+EXU55XYhs+mCegYqiQPyYmEpbgFeMuJSNqqnI2EiCdM33R
         Nbx5/TpP67zKzbPwSqfAkLe3Fl5E2RNeNcY7YVNlb6XlwDZiZsjPGrOMnC6/Lhax0OAE
         016g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339749; x=1797944549;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQOZMqg/g7RDEorXVhlPbzNHQ9RxNuEPLVuoCeMpRMQ=;
        b=XTs8rPmkGz2P7S4o3eueyZLaE0jffrRj4JeKanrl2wvOtskUpgV2UAW9rtS/zbK7cx
         QZe2x6HA8LUK40aR7pmcvZtzxeBvSZ52H3NZd34vspaP2d0ZIBuUCvAwfw+UkSxcLwd0
         u0jT7NAMN3EOJ6cOHlXJCV88qph3NSgbX/nqvW/TwEAjVHcgSTZCvGwgKKN4hqDs5+h2
         Z60SHoljp/wDTJVSVBHEVUEbePTGxCBDprlPrjqQAzrZy4Uzrrf4XthJoRJ7wzGEMzv4
         fCASDMliLBjn5umNen8j9SHnBPBluz0iMunQBr44nHkEYOQoQYFav2EM7TrqaTH/BMT5
         9RaQ==
X-Gm-Message-State: APuU4Z9LhH0SKyOLQ6O5lBRgwIq3UTmw8MDjDY2q2OhuUKU7q3vpyr7O
	H5lz7DU+cfwrvJ64gjAYJVgdxSr5UQYDQi845cEVMgN2OkR8I2DICxzLAUykjw==
X-Gm-Gg: AZFdTZcH2wrOZxLfeDfvWntmDCLMl3SXi9fNkBBXZew71vdg+vRV3NCYlTQsVUJnAhb
	IQTnWLvpXF8t6Y++uQxgNreNY7XzGFP3eOYS5CDVDQQ5Gtr79QNgciSivLpfsHylZE3LWc5JeTV
	QSYxY6CBsLcAd/XUx34MvAStXtawMW1YoCxiac5Qn3vckdVW+9LUAWJE5mgFcs7d74ghXZV3Nbo
	v6LGgZWj4Oli8/iugHbTsq4WhyEV72i9Vl2xLBBOA4YA9AzelGfk7pqnlXLw5sykcsz6ORwBnbI
	GmtrI4lJDBamaY5ySM/h5SAh2Zm1ZA14iR3hQurl8l0tIAm0pFc2Drj2xNuC3eVRI5DnmXJV6Ro
	KIC6yLlv0sbMen3sGJgh1KJdW5850kfl6c2ktK7Sq2bACYM3fnMUHKbSv/U4o5Fa9HxunWkUeIM
	N5yZe5ciwYyrlifxKVk8iyFBpWqbhK75mj3n/slX0yacee7foi5zBQhmN3ucDEhRr86IsDT11n1
	Np4INH2lB0G3jIEU/Ic+dnPfHrgztD9lrDt+RDIA0Pm7QUGm9wDd3bnxSdyNCo3DVCKdm7E04Pi
	3kG9OBgJCjruN2dfiYy2eIusmEQNybk=
X-Received: by 2002:a05:6820:3405:20b0:71b:7a02:9597 with SMTP id 006d021491bc7-71dfa19c4edmr1131439eaf.50.1797339748784;
        Tue, 15 Dec 2026 05:02:28 -0800 (PST)
Received: from [127.0.0.1] ([52.173.11.68])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fcesm1794668a34.20.2026.12.15.05.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:02:28 -0800 (PST)
Message-Id: <pull.2369.v2.git.1797339747609.gitgitgadget@gmail.com>
In-Reply-To: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
References: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 13:02:27 +0000
Subject: [PATCH v2] pack-bitmap: drop redundant offset_to_pack_pos() in
 try_partial_reuse()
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

Since 519e17ff75 (pack-bitmap: prepare to mark objects from multiple
packs for reuse, 2023-12-14), try_partial_reuse() calls
offset_to_pack_pos() on the delta base unconditionally, ignoring its
return value, before branching on bitmap_is_midx():

  - In the MIDX case, base_pos is never read; the base is located via
    midx_pair_to_pack_pos() instead.

  - In the single-pack case, the same call is immediately repeated
    with its return value checked.

This appears to be a leftover from splitting the original checked
call into the two branches.

The call's only side effects are lazily loading the pack's reverse
index, which load_reverse_index() has already done for every relevant
pack before try_partial_reuse() is reached, and emitting "bad offset
for revindex" on a corrupt base offset, which the slow path reports
in more detail anyway.

Drop the redundant call, which also avoids an extra binary search over
the pack's reverse index for each delta considered for partial reuse,
and move the declaration of base_pos into the single-pack branch that
uses it.

Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
    pack-bitmap: drop redundant offset_to_pack_pos() in try_partial_reuse()
    
    Drops a leftover unconditional offset_to_pack_pos() call in
    try_partial_reuse() introduced by 519e17ff75 (pack-bitmap: prepare to
    mark objects from multiple packs for reuse, 2023-12-14).
    
    In the MIDX branch base_pos is never read; in the single-pack branch the
    identical call is immediately repeated with its return value checked.
    load_reverse_index() has already loaded the relevant reverse indexes up
    front.
    
    Changes since v1:
    
     * Move the declaration of uint32_t base_pos into the single-pack else
       branch that uses it (suggested by Patrick Steinhardt).

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2369%2Fdaniellockyer%2Fperf%2Fpack-bitmap-dead-revindex-lookup-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2369/daniellockyer/perf/pack-bitmap-dead-revindex-lookup-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2369

Range-diff vs v1:

 1:  12c16cf9df ! 1:  63070d7887 pack-bitmap: drop redundant offset_to_pack_pos() in try_partial_reuse()
     @@ Commit message
          in more detail anyway.
      
          Drop the redundant call, which also avoids an extra binary search over
     -    the pack's reverse index for each delta considered for partial reuse.
     +    the pack's reverse index for each delta considered for partial reuse,
     +    and move the declaration of base_pos into the single-pack branch that
     +    uses it.
      
          Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
      
       ## pack-bitmap.c ##
      @@ pack-bitmap.c: static int try_partial_reuse(struct bitmap_index *bitmap_git,
     + 
     + 	if (type == OBJ_REF_DELTA || type == OBJ_OFS_DELTA) {
     + 		off_t base_offset;
     +-		uint32_t base_pos;
     + 		uint32_t base_bitmap_pos;
     + 
     + 		/*
     +@@ pack-bitmap.c: static int try_partial_reuse(struct bitmap_index *bitmap_git,
       		if (!base_offset)
       			return 0;
       
     @@ pack-bitmap.c: static int try_partial_reuse(struct bitmap_index *bitmap_git,
       		if (bitmap_is_midx(bitmap_git)) {
       			/*
       			 * Cross-pack deltas are rejected for now, but could
     +@@ pack-bitmap.c: static int try_partial_reuse(struct bitmap_index *bitmap_git,
     + 				return 0;
     + 			}
     + 		} else {
     ++			uint32_t base_pos;
     ++
     + 			if (offset_to_pack_pos(pack->p, base_offset,
     + 					       &base_pos) < 0)
     + 				return 0;


 pack-bitmap.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pack-bitmap.c b/pack-bitmap.c
index d3c7997fb3..171427d36d 100644
--- a/pack-bitmap.c
+++ b/pack-bitmap.c
@@ -2299,7 +2299,6 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
 
 	if (type == OBJ_REF_DELTA || type == OBJ_OFS_DELTA) {
 		off_t base_offset;
-		uint32_t base_pos;
 		uint32_t base_bitmap_pos;
 
 		/*
@@ -2315,8 +2314,6 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
 		if (!base_offset)
 			return 0;
 
-		offset_to_pack_pos(pack->p, base_offset, &base_pos);
-
 		if (bitmap_is_midx(bitmap_git)) {
 			/*
 			 * Cross-pack deltas are rejected for now, but could
@@ -2335,6 +2332,8 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
 				return 0;
 			}
 		} else {
+			uint32_t base_pos;
+
 			if (offset_to_pack_pos(pack->p, base_offset,
 					       &base_pos) < 0)
 				return 0;

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
