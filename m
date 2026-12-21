Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857412;
	b=PMMxnfTS4U4rq9dtFOuCJC1oCmoxyH/CurT05qx3aHcIE4/5mRC5GDYdnEKtOuiOZ+U8
	 IuUlG8cHXmLOp4A9+W4dPqmolf0h2MITx8qVC+jZBFdXC6N3ZEffCQ3Zs9TfaDLfuiDbn
	 bwcGGwH+2jmXcDye4D0lp+8nF0i4PmiJ2v8azjtlf8SDp8w8CtXsOsINTXxMXovfF4vRd
	 paH4bJKswsTND3pMgItGA1tf9ciYJfinX6f0VWV8mAzbAi26bB32tGAWe8ThsS/K94Fii
	 6ElFn0XHtb3upta9Rc8sg2qvWBgcyjMi7VmhnIvKLzA/puWGD0IKcIBbiZ70f2C6gXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857412;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=wHqFUL6LKQL/BkH5ZuA0tNe7Ynpyc4jgf8ecFucD6Zs=;
	b=XCpSbkLAIXYgnIfvTHaHFlNSrer/91HDslYcjthLXu3ymqFfalCdqoO/7/BCHUt9U7y3
	 Okhj7DZJw8RTYxZf29nIs3G6koYf/0GHBduXyKK16c3MucR0YMp7JmCyc5PBE/suR9UCC
	 qA8DtTg8pkxTMvxGe5SFoF5LmHqW8krhFtuviTOmLU0ycgGNcLckmItihMNwOJpyCjTUb
	 NxDCeMp/SjQxrxn7a8fPMhcvBd9rQQ+3WQD0dNFb2bjqm3ZqJE1iD6QLs+N0ZspNsrLHI
	 etco+t+0TdsPxhcHKUzS22VniIgb2mXie5Uib9tjE41b/UBzE++7MPge+me4DXmEWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OE9n7HkP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="m/E+vO/r";
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E0F606A336
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E0F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OE9n7HkP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m/E+vO/r
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 98EB27A0158
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:11 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 07:50:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857411;
	 x=1797943811; bh=wHqFUL6LKQL/BkH5ZuA0tNe7Ynpyc4jgf8ecFucD6Zs=; b=
	OE9n7HkPT+/uFuqwqVlHnh3JPiTtX4pXRXVpmH8FfNm46xY9wJlpUNdHxWF33B3R
	uTsCzl0jviBbCWOv90rVs2bex1/xd+7mI0fLtUU4XTtnskDy7+bvUfmiivvtARMD
	dTQlESk1KKB8WOUXPur7ORa4Zeb/HZSVHZ6cNHmeBBl3fRQJ3iEax8lhvmDwuxXM
	YgO+BP7diRWuwx3WE8ABM1tBnaD3SNZyv9iXqhJlVPu/MRAJZ39WFqzXwEPgvHxR
	gKleovTskU0Gh9sD5WU5Q7KPj23nvVXY7xIlm0pmNTo/byF8O6mc6dTICCIrkL6+
	Fnhd5B+27IHxeI0baSuq5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857411; x=
	1797943811; bh=wHqFUL6LKQL/BkH5ZuA0tNe7Ynpyc4jgf8ecFucD6Zs=; b=m
	/E+vO/rtgXKyuyq2zQy1YPzC4iiZ82sET1Ip75JGcR5gVzPW0XgwU5rWb9Sewy51
	RCsD5WLSCFpy/Po6UWA6JyoI2VcR+l4YFoqM63irSKRqR6mfx9+1wgbbkEoF/IAl
	km2N3yrcX/X3BKrhY7/ai4FvA92osojkiKNJnfX740oVi1iB36XyOuKBEJfk+mAD
	hKEpdd5b8s6BdCpSKIryBvKTKrCaRnXsSVDyhYY13JzTnZNVPjIe1OKrkQy908cw
	qnBmp/Jnv0OdBdFNYDpSqrILf7iDA6FPG+XNnIqOwrKw+9FozT70dm7QADaqVUSU
	p9cj1EHzP6szHk8UjzRQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857411; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:c/nrsq2KTTkmgeaeVXGMlexMXNP9RD+FU4icinaqw75b8Wj
	6iv+8kCazDJwql9gfD2WMSqZBi9w0Vso+uknuk+g/GLS7X4C3KxCu0DPHI0n2kpY
	PY+jY2LLGONWuruSzp4iF0yIVVv7ZCvm53/N/zVVoSW3fVF8OOW8wDXpExwnhrfk
	4KkW7sSJHsxLLG0HpId2SexEYYYhaKQKNSHqKPk2JZoKz8hK9+2N1FfjkBfrxxcJ
	VLaQuj8Pc+DPVNL/fRF5zFXDXhlo54Lt/9wSgc47pMpjKGFWeQWCjGuegpxZVReA
	h214RAFI4QK2ItJwKY8D7/VzYaW9sswo61Plzhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:teKWX5Oo8YYERFM3NAagn8MD11KqRYOe2HuB/F3Lcbg=:E/Sg7xVx7kd3kbpeXRMuv9iIn3EoTkbLTHl9fvXZ7ek=;
X-ME-Sender: <xms:gyApa57Bjd2sHF70Wy7K70lTHz_G8PMm6iaoJ8sfXzPrSqP20bt5sw>
    <xme:gyApa-VbyeQfHyrhiwiS5_3nu7N4etIcennqf36s5ijsoiF-BRFSo3Knl08HQQCc3
    njbgO7KgqWcLJ1YuMmyw2E8czk8zfExUREzco_vvxzzjAtTxItJ0w>
X-ME-Received: <xmr:gyApa93m5dPcN-6olUXWA_ytalSCBLcfMIAVxwdcHgm55WTSd8VuDA>
X-ME-Proxy-Cause: dmFkZTGSMfxmjEil2ABkNaQKVlW5I+fJy2rRquCWDVcCD0fJNcimDD4/GfXvDV+KoRrcPi
    rY5MX66FipZ0q6HW6vSNVnXRBxXdA4miTifeA1TNu1+PSqvaSc+KheVtPMWJFzJV5tTjbP
    hV3fbidpXKTB8aeK8+2zmxcEGo7baYcC4hu1XBRzqXXd43uWRROqsbluJ1Kmyz1qDp0Ld+
    r5ZsxgtovjrkF9mh/8BlAQhdM/xjE6A94+O42P4TFlxkxnsqfjVkIJBDhzEfj8RKc2kf7T
    5jjLelfMirerWoAbN8/WlJAKelV7fYAxDunG22ZboUapftj7PNeeSIgUis4dqfwgIXahNv
    69ZUtMM9Wd+rvNCp3eRV7WYtBxHFRZlQKba3sN6yECyU1/fZi3ximqSty9HKJKqlV99drn
    /76e4Xfgjvwmp6r+GJc0NcCEUrKw7AtthO/r8c/PPKy3aNdemG/pzT/oDVMBKJyEaiVsI8
    bykmoYmkZ1zlzj8eBE6U/ylO4OXZKTSS9x5uLkfE49Vmeuva2mVDnabV/3V58UXDxYH9CE
    M63f92TzEPwZuhBq42zo2snciKBbs1pAQRZ5gLy623iOVsX5PrOqeb56xLRqkBNyMktBLs
    0ty8HxLeY5C31eCyrq+YIK+HU9hGeT4iCNjLvuhqlsoyUpPzDo4oHhPT/DPg
X-ME-Proxy: <xmx:gyApa71d1ChTNYUp68n0Cxe8YMdZKdybcehS8cWX2OS5yzjVd_h6xQ>
    <xmx:gyApaw8zQeliA1h7OjcKeHOoFJ9DkDfOZDvcFJujN6E636gR8DLzVA>
    <xmx:gyApa424BwOYG6vAEpTSP02DAaLyPpjbErpKCMAV1aoRRSbePx3t5w>
    <xmx:gyApa99L5w-2peRLp-Dpkbkp39KaF5cpvnIIApro35v6QtNKQFA16A>
    <xmx:gyApay8b55zm6_-iGb9MRCMeTpRzYLqpqaldwnKek8Y9Hlgs3WAlFJPd>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:10 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 78ad9112 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:09 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:52 +0100
Subject: [PATCH v3 3/9] odb: add ability to pack individual objects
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
Message-Id: <20261221-pks-objects-builtin-v3-3-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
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
 odb.c              | 13 +++++++++++++
 odb.h              |  6 ++++++
 odb/source-files.c | 12 +++++++-----
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/odb.c b/odb.c
index 4d4fc4a571d..361f790799f 100644
--- a/odb.c
+++ b/odb.c
@@ -775,6 +775,19 @@ int odb_generate_pack(struct object_database *odb,
 {
 	if (!odb->source->generate_pack)
 		return error(_("primary object source does not support generating packfiles"));
+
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
 	return odb_source_generate_pack(odb->source, out, opts);
 }
 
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
index 8b1df3e559f..ce2a70c73df 100644
--- a/odb/source-files.c
+++ b/odb/source-files.c
@@ -1151,7 +1151,8 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
 		strvec_push(&cp->args, "");
 	}
 	strvec_push(&cp->args, "pack-objects");
-	strvec_push(&cp->args, "--revs");
+	if (!(opts->flags & ODB_GENERATE_PACK_NO_WALK))
+		strvec_push(&cp->args, "--revs");
 	strvec_push(&cp->args, "--stdout");
 	if (opts->flags & ODB_GENERATE_PACK_THIN)
 		strvec_push(&cp->args, "--thin");
@@ -1205,10 +1206,11 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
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

