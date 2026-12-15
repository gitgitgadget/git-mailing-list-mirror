Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332701;
	b=2HJfZKS1QsVTCCtNJMLBUUxTXJ3/EZd3cNjHTrSwgPdFDQ3zPG1N52CGf8uyjT/GtPMN
	 3TWm4VvixKl3CAE5CKYDrsuKs0XE8ivZB0OVkLDjFid+mYnT9/NhXp//Iwwk51FsoV/Ly
	 jafgA3fqL6X9PBOhKgCmlde56ff0qHK6tWoHK7+CCmLyyoxyPFSmPNrYVD+jFUcXRaxCt
	 im6d/XglpZkXGsltKN/C11qEyakBk4tOY+KLjyKqoZLTKpWOJ+n2CNs4QImFBP3scmWt/
	 HOrcFk7+ptxmASXnVtIK0nZ0KihyeCTC3IZdc1ySSTNFZo75DQBV7u6CqEKvSFIXWhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332701;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=uX5fGRtogfrX8LiI+HReJJ0Tt51V7PcAOhashQjG/ZM=;
	b=Pl8VwmO8FaaTUVHR/Phr9pGjMfKLOeSSYm436MdyKMUPCg7UrcBVPvT3PmxJF8V6q/vT
	 QbqRQAL/CFKfk10O9yAKLKy1vyY4e06Ujgzc5FtFdQEqdBh901bA15o2O/1tMacjrwyqw
	 VSUyDEcROd53fz3XiuVzhdpmqROoK8AzPNUeQQi+5GD3MPhMh8uCzT4j/eM6CftnDew8N
	 JadY1CiHTmky/mCDDQtjWmZdCyTtfGyEBbKVaWDQ8fNSRMFHE4f58IoYTBoglyTuTnkvp
	 AftU4J03IOJK2RCOQX4MZ/M+s9oOr5/1LnaSmFuCeX6ZRJVPtBWgc4i4RMxjh1cnZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="S/qtij+D";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UIhH+ZCA;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97AF606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S/qtij+D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UIhH+ZCA
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id E1434EC00E0
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:04:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 06:04:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332699;
	 x=1797419099; bh=uX5fGRtogfrX8LiI+HReJJ0Tt51V7PcAOhashQjG/ZM=; b=
	S/qtij+DzKE795fheYAQ8p/uLk77O+XvaJ//zsaovtF9KCOO6U9xxMtvjPHfei8F
	EwDRzRDKBeDebpviteLls+1QixvrC+Z+PwifV9OrnaeqsSdxKQDVZhkVkNA2uKah
	pAPjqYibF0NldQ5SfHOKbs4CDFBgpPONgumGah0VEHPfKTkqyRn21g2TpcrPjJzJ
	Fjkj/CThV6ewivCkexG+bhtFkKBwhTLZoc6QxBkTaRNa7gaJycQSTsOdQIhFr0v0
	HtceC+NDKLXcuUtHc33ZQ0KgWhT4jlftqGfrzQVKzYuAhuLgk7WMbIqIOwSnjCX5
	VQ8idoAvktkGYjpzrGZ7fw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332699; x=
	1797419099; bh=uX5fGRtogfrX8LiI+HReJJ0Tt51V7PcAOhashQjG/ZM=; b=U
	IhH+ZCAHLMBfyRq1OTlnf5Gwj7pfar9LXt+4kcN6Dvrrf7Zc3L5CjoZKT4Yvx/5H
	leO+0zcdqBm1+94YNcUzFFaivAliP+i5bqgmnx/Fo1xE1R6OSpMpsOuHybD/0KYy
	vyOTnU3R/vasw0hhVxo2ck+s0+1pPcTTb8SAB/da70WysJlITf6TCNDsHARIJ95s
	dfZjpGmEGcfvize32alQyboJLj187Hby/uLjWGTj9DMleTc1YoK6vZBBmIATSzu0
	55mNV+2ZjD35D8hPkhPyLVPTv0ZhGlrm4/0LxGLQw7u1/ESRCnlaWUt6p59z+uUc
	f7KVVjAqiyNhlfmiuNgUg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332699; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:niunyR3leubdorh+KzSNpbLz0KaATkFTGo38EWLQ4ElY38U
	GxUtJwR7PCZQPGjZPCQuYC0ZgqunI3oqObd26nhSkYb8heSH4ozDKx/npc/aG4Yd
	Px2JpfW8vl9OpSsLEiz4lOcjnM1oyL+fwAMO86QoJSH0CtNc88p6PBJxG4KuBakB
	jJLnNVPfgDNKYkeowflpOgV76R7xTSuQG+TuEXC9FZjqXJ4fgIYgiPKfLHwUfizE
	SqALYG35Rh54FqQ3V8XBuOU5ENr0IHvA+hXBG7jVWmAJ3FtamgAzJKBlCPJ6a/nN
	Wquvt5n0t/h2lTl+P2MAtthAF5LIyt38TlzQgQQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sBtuyxxFBZL19N+HUd4nqCesYvIDC0cfOWkb3IWbYF4=:trKxNAZ2SltSmJkLxeqiowYExtygvg+tOOmyNgL1daA=;
X-ME-Sender: <xms:2x4ha8uhy9e9EuJ4r6PnLCBtoBXfqfaOs9XDlQlnriLNSI-UszB0fA>
    <xme:2x4ha_fkx968QgdV-5KYiHjhDRL1a_ozRvOlBUQiJ4rCsBoVeulWg8xyrgCPqR3u-
    8Im4UcjEKdbEr0S_uaLaiYIGF2ENVFd9UqLPNbrnNBbFPoA5XKAOQk>
X-ME-Received: <xmr:2x4ha1Zdz-zUUs4E5qm5QyLjJqFeDmtBgObUS10EAmYifvVUOzdVzZMbY8dc9G7Deb6otw>
X-ME-Proxy-Cause: dmFkZTFvKSzOoFkS5RrgSg1Pa69X1G3ilXCmLliyIm5jHSX+reU4WpCyLbWeSRGo2mmEWY
    Kk1SRRAFMsqllSoylkfFnLL1SujXRVLDDhp6KdDgfi3WQxFPPZM+mHW0EPlRgmO5+Y+PlP
    H3EHlOT4IB+MGBIAIN9bZ9/8PbDbVdzcg0lnz9c+S1Wp1S9V+QvkNcdGJxOAMIob9BE9ei
    eLyep0J9HxxR7sU5e/ATFM3eiUhLm1BcX9KlSTZZJAFvDM1v/ffCkZapdsBKbIOv/5EDr0
    uYdaTmecjGtNMSJRA9Z10EG2iJ/aoM+2XZOXpl74sonaG0YA4LT1xQB0jGpdTOYkz75BK5
    HFuRfFIDYjCcnBvn1nePa0zZx6MBekaMCoxsVHXcwgOWNovq9bkr6i26WNtz2xbLm2O+yk
    QiL+KJySpjMT1mHRFVGeq/upHNK/6VGXhjtSbRu3pVJL39WTBPTlIPfGVBNeEZazntavl9
    ivZT/BundtxefOa9ID2EsL0ct+hK4syAoPnIa76m9/qP5rpROpU+/7NRF04C+7IXorMj1v
    PSnuKcOKI0n2qj89biHnDZZr5Q4YEx3zcaJoCxLTDMJesQCr4fSzO7YKzhKUQGGqyrIkPx
    o7C+oOQCv8TqthY0r4Jsglt8Ws+Y6A/3PZTxm26KbCcYpN6zlIKG0vpxxHTw
X-ME-Proxy: <xmx:2x4ha6VKSOnh0GjxiQyBO68VOSmsdOmV2nfFvVOuL3r4YyzztbRgNw>
    <xmx:2x4ha_iDuhbNo3Cgqsx2kKZS6rtPIMu9tuSmhrm5i0UJwKwNQjBxlQ>
    <xmx:2x4hawXsMpaKQha7fsI_rXJHfnfsxWxXoe-MJakkUhQmBorVS1sSUA>
    <xmx:2x4ha-Ou63mYMmdgx1VB3mjF-6l_Mjv6b1n7qj-BOaD3bgHCNHo5VA>
    <xmx:2x4ha4FxhEPsrdAOHzdnaPRpBlUr1adAcruHNvmS7Gg0KxCAGrFom5gq>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:04:59 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 282b1134 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:04:58 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:39 +0100
Subject: [PATCH v2 3/9] odb: add ability to pack individual objects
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-pks-objects-builtin-v2-3-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
X-Mailer: b4 0.15.2

The function `odb_generate_pack()` is the backend-agnostic way to
generate a packfile. As all of its current users want to perform a graph
walk given with haves and wants as the boundaries it does not yet have a
way to pack only those objects that have been explicitly named.

Introduce a new `NO_WALK` flag to plug this gap and implement it for the
"files" backend. This flag will be used in a subsequent commit.

Note that we also need to change how we handle uninteresting objects:
we unconditionally write "--not" and an empty line even in the case
where there are no boundary objects. But with "--no-walk" we now end up
calling `read_object_list_from_stdin()`, which expects each line to be a
valid object ID. Consequently, we have to avoid writing those lines in
that case.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 odb.h              |  6 ++++++
 odb/source-files.c | 24 +++++++++++++++++++-----
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/odb.h b/odb.h
index 72d322b3b2f..06ff7b8d3d0 100644
--- a/odb.h
+++ b/odb.h
@@ -672,6 +672,12 @@ enum odb_generate_pack_flags {
 
 	/* Do not use bitmap indices when computing reachability. */
 	ODB_GENERATE_PACK_DISABLE_BITMAPS = (1 << 5),
+
+	/*
+	 * Do not perform an object walk and instead treat the wants as the
+	 * exact set of objects that shall be packed.
+	 */
+	ODB_GENERATE_PACK_NO_WALK = (1 << 6),
 };
 
 /*
diff --git a/odb/source-files.c b/odb/source-files.c
index 8b1df3e559f..d0947a08e10 100644
--- a/odb/source-files.c
+++ b/odb/source-files.c
@@ -1124,6 +1124,18 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
 	struct child_process *cp;
 	FILE *in;
 
+	if (opts->flags & ODB_GENERATE_PACK_NO_WALK) {
+		if (opts->flags & (ODB_GENERATE_PACK_THIN | ODB_GENERATE_PACK_SHALLOW))
+			return error(_("cannot generate thin or shallow packs "
+				       "without an object walk"));
+		if (opts->haves.nr || opts->shallows.nr)
+			return error(_("cannot limit the packed objects "
+				       "without an object walk"));
+		if (opts->filter_spec)
+			return error(_("cannot filter objects "
+				       "without an object walk"));
+	}
+
 	CALLOC_ARRAY(generator, 1);
 	child_process_init(&generator->cp);
 	cp = &generator->cp;
@@ -1151,7 +1163,8 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
 		strvec_push(&cp->args, "");
 	}
 	strvec_push(&cp->args, "pack-objects");
-	strvec_push(&cp->args, "--revs");
+	if (!(opts->flags & ODB_GENERATE_PACK_NO_WALK))
+		strvec_push(&cp->args, "--revs");
 	strvec_push(&cp->args, "--stdout");
 	if (opts->flags & ODB_GENERATE_PACK_THIN)
 		strvec_push(&cp->args, "--thin");
@@ -1205,10 +1218,11 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
 		fprintf(in, "--shallow %s\n", oid_to_hex(&opts->shallows.oid[i]));
 	for (size_t i = 0; i < opts->wants.nr; i++)
 		fprintf(in, "%s\n", oid_to_hex(&opts->wants.oid[i]));
-	fprintf(in, "--not\n");
-	for (size_t i = 0; i < opts->haves.nr; i++)
-		fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
-	fprintf(in, "\n");
+	if (opts->haves.nr) {
+		fprintf(in, "--not\n");
+		for (size_t i = 0; i < opts->haves.nr; i++)
+			fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
+	}
 	fflush(in);
 	if (ferror(in)) {
 		error(_("error writing to pack-objects"));

-- 
2.98.0.rc2.307.g244b56dba8.dirty

