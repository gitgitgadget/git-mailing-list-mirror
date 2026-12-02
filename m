Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201166;
	b=TOYUjBn3kyERxPjMwwvEeC12ETBvoB+y0iFyhYl5prcslcwSwr0JTvGYSEvjdqGg12Oz
	 F4qX2AWj43dVg0qNd/l/k3SN9ExFmcSkSYwPg5wIHfKZy3SA9Gb/1LRZ3vMnLYfZmqjO5
	 1e7HgqkKa3I7+rxYexzH6Ra8Cu8Fu3LaV3M9yg/gkqnKGsTZZG4Nneu5zbkX4Pvgt274W
	 Q0fRImsIIH9z17PWbsdnd7G5B3FO6BvcfTUGHmm9kWeIzeCXnw8jqWjEifli44iEJ3pvR
	 u1AdDcFirpaQTdzmswPwApb8TgCYNXyNccthNI31VCBNh1CE/tRGuRVNCtQ5kT1Wt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201166;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=gawbZP9seEQH9APNrBRvx3WysCIUeEWXzMc4d4Z7pdo=;
	b=bqEEfJee8m9ZCkONPyreWIWcjza+AdDKFBcy0IYIw2+iQAknauorUE06fOickxroCb/B
	 i7LjjcAt3kPGPDhXA+yqSGHo1ndRcQ7woEdbTyCRNID5OMEnSeQmB1+haLJwbo124lsKx
	 RUNI8MbqooIB1gBBOry6YoxtCK+dLI7FLyYfrZpwQEPLgaIi71aGQOftghCeN3j6Smc51
	 1gz307NCPWBYzI68x5CZ6g7oxKrszrpgdQ9rDm9sJ1z95+h017eBc9K4Stl57FsODXyJ/
	 TCxu1eMZQppUjYQ3wjOpLLKdacr3I2igWvCxoBH+8n/j45K4MQj6xagtRB1w7HNXKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b="FUsaE/Wm";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=G89HmYKg;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800B2606A335
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800B2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=FUsaE/Wm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=G89HmYKg
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id C2F71EC04D3
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:46:01 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 02 Dec 2026 03:46:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796201161;
	 x=1796287561; bh=gawbZP9seEQH9APNrBRvx3WysCIUeEWXzMc4d4Z7pdo=; b=
	FUsaE/WmnGg3zIHxPrmRVY5EfE0xlkcHJ4KFdtY0qno2qscCx9H79hA4KT10BpFV
	r/EkVXric+Pd/o8rVrN2NRpNWYfGJLQwnU8l8JNtA0LGfHyuTNaPFSzUMFhiJE+e
	E7a5KopQA3BwMcwVezVAlRmqjvtjKsg92EzFxQfn0YhNr3gx5Giff7odiNmCKkIj
	6WEgL6KeGHmt+kESbl7lOanDqXtf2meK/64Zg94+RLJfl8TvuTRdRQyeUzHcq+31
	U8QeWtsg3ZVrf996HH5HkHTLR3qOInZ0EicBCOzbOEPcQPI3P71OriUACkz4hnWC
	uLFYoUBKG5TGZTw3C/EcXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796201161; x=
	1796287561; bh=gawbZP9seEQH9APNrBRvx3WysCIUeEWXzMc4d4Z7pdo=; b=G
	89HmYKg/a1Vq5Szjt7CQ6bN6km8SqpIkN53C0TbvXIDOgK4C55BbtYZ2p2hXv/vy
	Bi+DqDoRdLbmhICTb3iqvOc3bn6vhYjSNgM6atMfCaZMiUCMxyPar8L5APYvjLbr
	Df9M8z0RuAeUW8vrOuL7z3M1AVm8BevxQrxgt73G+zJNWW+s9ZScPeaHZ5K7NhLM
	SUUDLr2qwBKU6kiLNX3MbH44ncEeD0K/ugW8FV0SE4snepGrQYjrkXiyu1cRwPD3
	SiWHGTFvxay9BoUVDaa7pxA1BVI6sR+jpRjuwILJ9FLuUifecoIZGuIQWyGXvwjS
	8dvSUnEkC2LbgVTGVUDjA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796201161; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:APhKfImVQuMWeZxhi3nRsJv+wLYti7qKpXzptj2oTHAceqw
	yRfG4Oajqtv//Hq8prwqhxbbIRuseZmtPG9u3GaFCdZZAQFlnCUifORsFJ3PE5Mm
	1U5rFYUKTAPzyYhqL09NnmpWcV4L4dmHV2Wty2/HxrxDE29VW4N82qId8Um0n47B
	02uGyhG2AzI6pm6IP0F/u4QgrkRip5NaiKlHHCIZeKCxl+5FYKnwvunrlAs1lAZ2
	zSCwd/+4CvusqJiZl/CpFRV3Xk8DLXKL6p7d2GAts/8ZNtAdEbUMlsC08w5QIlPO
	QLQFttqp8ieDUbNgYoa/j1h76AKDqKB0XdfQFjg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:45SRuIuK3dl5odKwCEGnhEpdYvJEYd5W7z3ZZQGtaws=:kKddmGdVyWZH8gcEcXsMUiLeQbFATAY1lO8xENYAgRI=;
X-ME-Sender: <xms:ydoPa-Qo2OgPEzGIxS1o3YSTL_p5u8QN1RcAhSkvi3H67wYZwDbbbA>
    <xme:ydoPa7M4yHQhPcPnAnF_AdBvqJ_9Yj6asn0ViE1GLFuGrlFIQhd85Ngga5DUJVHQX
    dKa3EdECmUpUb_nMmGnC_EJThKjgW_lXzvSzNIW01RtqKKbe9Dz6YmK>
X-ME-Received: <xmr:ydoPa5P-sk8TUvrEYmr0agDr4TDKJBgB5s1Sp-YNNn-xZGB3P1V-eA>
X-ME-Proxy-Cause: dmFkZTGlXwTZ13sZuvrj4Byiko6pnfYXh669YDy8w7Q760aKqCZOs83ffX7iXWhXpEcXae
    I0MsIWmeMCaPsXKdgC09bSaxiCRlCQUKpvFFfLq5EDF2/jMtw4vP8MHX04/Z6JyVjz3QRr
    wGmUcPfB61gcxlhKE6XwxYbmHi0YxaiqsXRMl/rqji6o66431N+qiI8z7oEOozGS9PGOmo
    z+znyqhA+PxbO2IJRD5QvNlSolLlrWXpb8K7MJRYfsgn8ANMyp3Letz8G1siZnfggfJ3q7
    dCoH3XYWtvAKn8mc4KB3fomALS7eOzUZGaYVAx8UJFiQL774iGxPqg5WsVx2lY+aw0wlh2
    uoD41UASdhWFCa+904zlgch3LtMhYv7kdlbSluPezXhR7fdipBWFYPdF7ddF5zLAJ9HZ0g
    H8j+qtL9Gm5r6CXLb4VZn8GGEWwEvxgHA7bbvC4Q1CsL9Ueaw1iLUwxgWCfz9cNn2ewY06
    O/do/GXd8+VXQSK+iFqln2DxPEtgvexRuey3lAaMrR5kM/4w0FLB43o5Rhkb+lDUdpyaWn
    zdKl7p9LQTbGUBlDotJlAsx4EoI2wZoXbXYIvgS0xat305DSirEtCBaJ2x/nTs+BVZBe7i
    ihvarTfRcsZuIwXgUvPapRHbC/fbnKtr1+v8cZKMAjVTKvyZUn1YynAliScA
X-ME-Proxy: <xmx:ydoPazv6PNLul0SmfcrKcO83N-IggdPHR4o7Rj9BClBrACAVwupHYQ>
    <xmx:ydoPa7UIjY_3Beb6zEC5rj8mTy58kd2vNzAkZcUrlA2_so90P_04Dw>
    <xmx:ydoPazvUTNwddsg27SuNAqvfnaEf2ucaYB3IhtxTJm04jiw2GWfzMQ>
    <xmx:ydoPa_VomhHd0XoZFZjbz-wtKvQYGeRSKTULgE0Ryn5GiYRYofIc6g>
    <xmx:ydoPa50Nk86TN0PHAdiuVr37GYwyMKf153wLCTTM4cvsYOhzD2NtcvmG>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:46:00 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 761c2ebc (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:46:00 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 09:45:48 +0100
Subject: [PATCH v2 1/4] refs/reftable: don't write new table on dry-run
 expire
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-pks-reflog-expire-performance-v2-1-17b2d6dd4867@pks.im>
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

The `git reflog expire` subcommand supports a dry-run flag. When set, we
print what would be pruned without actually pruning anything on disk.

But even though the expectation is that the on-disk state won't change,
the reftable backend still ends up writing a new reftable to disk that
contains the changes. That table won't get committed of course, and we
unlink it again via `reftable_addition_destroy()`. But it is of course
rather pointless to write the data to disk only to unlink it again.

Skip writing the data, which provides a small speedup:

  Benchmark 1: git reflog expire --all --dry-run (commit = HEAD~) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    414.2 ms  ±     2.2 ms     411.8 ms  …   418.0 ms
    Memory       116.9 MiB ±     0.1 MiB    116.6 MiB …   117.0 MiB

  Benchmark 2: git reflog expire --all --dry-run (commit = HEAD) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    369.1 ms  ±     3.2 ms     361.9 ms  …   371.9 ms           -10.9%
    Memory       116.8 MiB ±     0.1 MiB    116.7 MiB …   117.0 MiB           -0.1%

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 refs/reftable-backend.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/refs/reftable-backend.c b/refs/reftable-backend.c
index 3ba6a9ac0db..4216a18684d 100644
--- a/refs/reftable-backend.c
+++ b/refs/reftable-backend.c
@@ -2706,6 +2706,11 @@ static int reftable_be_reflog_expire(struct ref_store *ref_store,
 	if (flags & EXPIRE_REFLOGS_UPDATE_REF && last_hash && !is_null_oid(&oid))
 		oidread(&arg.update_oid, last_hash, ref_store->repo->hash_algo);
 
+	if ((flags & EXPIRE_REFLOGS_DRY_RUN)) {
+		ret = 0;
+		goto done;
+	}
+
 	arg.refs = refs;
 	arg.records = rewritten;
 	arg.len = logs_nr;
@@ -2720,8 +2725,7 @@ static int reftable_be_reflog_expire(struct ref_store *ref_store,
 	 * Future improvement: we could skip writing records that were
 	 * not changed.
 	 */
-	if (!(flags & EXPIRE_REFLOGS_DRY_RUN))
-		ret = reftable_addition_commit(add);
+	ret = reftable_addition_commit(add);
 
 done:
 	if (add)

-- 
2.98.0.rc0.245.g55e557da3a.dirty

