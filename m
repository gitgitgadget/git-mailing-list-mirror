Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399483;
	b=e0W0X/gxZ5uzMXw/lPdc+EjpVQootfgL3le43yMOpQqJI0l7QguXKQiNnh9WqqByjHVG
	 83VdcyoRXtmWWjpPb7/RN7/4GT6cnZMJd4KhrwLo8/e/T6Y+UWG5ns4+Yu1EVZpyZPRri
	 67HKzzo5LYL2z7igL/EZnEiNiqEN0u42HpU+IlpOSnrbuTr/WhTymnokUHFg5kYYPlkhh
	 2OQ4ivy5a1566DmTLfsH9PEtro58JOx7Wz8TwMWcbgpdZA/a7DT7E0ZKsP5rNYfA8Flr8
	 Y3Ot3FLNznBfzlNXjXQZdKkK696MbVXKiT/0BmmCc6N3BcprZg+UjmLWWXRB9O48ykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399483;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=r97m47LmYoKnY9By9agqvjjHzwzFxis7XcQBGc/KRqU=;
	b=f+W1JxXFASMs7CwK69Q3P0xv/ystsIeD3maWo+9SRsO8t6Fk63CM9/0CKnQNjqDbJgVr
	 dAhuzXflMdxoq3lj5cRbwhJaxlkPhOTc07fpXhdWRMbKFq7O3cGwKS7VaHowu+by4LLPt
	 XdteiPo6dDLtrNrArnZQQUid5XhWa9IkRuohlY9pcLHvtQ87a3qGXi9XJWseM76MgVpVG
	 nG9vWS6bR9ZAeE8FcfqBJhTMsTt5IvOYk7NCU67yV3+sd4ba6QWLmDXjp+WUpC1Fz7CaE
	 PjnbSkYDbXUtOurwrIbbwlIvgvfVPc2BUX8rD5AyZFQ5bdmuFzAN3VOJOpvy2rAwEbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fPwAX2nv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TcTPFbOX;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDEB606A32C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDEB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fPwAX2nv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TcTPFbOX
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 03CBF1400152
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:51:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399481;
	 x=1796485881; bh=r97m47LmYoKnY9By9agqvjjHzwzFxis7XcQBGc/KRqU=; b=
	fPwAX2nvpGSLianazNtgIJg1YVJbf1riAju3vDntmW/vNiCUO3oSayMuTS1wRWzX
	uSSlGVQF027P2EDqPTypqwcsEIm8XF9e/4L8s07SP2fUhzxiaVl+bGiHgZ8J5r33
	hnh6kSHa3y6f/dXukDTokA3A5jPqwiDqvwOx30Xv8EEsvbt/I8P5btBYBQAGjCQn
	IDEz75ruHAiamXfN97Fz/AdHO4B47pZru34TNA34fiwPFmxsXwT1MOsK3eihnQfv
	oiNQgSOGnPZngNIwTl8GnJZ95ZujSW/jTRU5kIW7vbql+SVTdFl/skJYU2tGFX2l
	tXl8z/n9BzdrYyAyP6Ej3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399481; x=
	1796485881; bh=r97m47LmYoKnY9By9agqvjjHzwzFxis7XcQBGc/KRqU=; b=T
	cTPFbOXS1CqxIaYxwlH8RU3liegjNufRu5U4+avV3jsdS6qo6GA18+4vB9QSNtTG
	qPXiPODtISO0dAtGur9oT5OOUIf7iSLvl6XAoUdzNv6aZDQ/l6a8a3MlIq/Hx9n9
	/z3IHfKCldxeo24PvImP6U8ZLfKET6bMhFn0IeAAhDneGnHeltcwXBwDYgw6+XUS
	3XEJNb2SAXb+AVHmPfX1gDTYgLUhdfOKz3tOGfpL5v8Y2of64ZG4AvizDpeyMyfw
	eSLr+J4lmNZWMrKXjyK3YUh+F1P9WLU7gfxYFO1TKp6oQtZ/ANiQJF4ddXWZnqp0
	itO1zr08XBHb2iimst3/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399481; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:DlxxABSV+acv5Bo/IG0EY7Ti1pe/C6hCgcjvJvpWnk5eYUk
	BIuKNtfG0p/2hpmL49n7BSjXJHKs5J5sftxDnPxsKLMshWw/ynm5mPKd7LTqu7F2
	NWqPG89XltvnFM1KETCK7Enw7pJvW3lpwkctbVEt9q2sG9SmBZ8lV7t52h/0zocd
	R3aVmxRdKG50tisrM1szTQp0PGbtpKSMPlwBTv8wh8PxDoAFGdHp/oQwy7qDex8u
	2lQhU2HG2oJQlKS07GQ9l56/jNP/RaJ5GHSxbsLrN0Hr0RfPsViliYz+/CsriTSL
	F3GbJeg0aCOpPLEqZasINhJuM1B70mZCwrdLUpw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fBSg5lE7s2qhwDQSNnJMoHmUNfnei5g8lXH+aNTpwBo=:h1TF5Al/lLEevuaD/NLOWhDHZLtvjV8MsTnlszNBpJY=;
X-ME-Sender: <xms:eeESa7rZLJ4WMYgYe4qB3swiuBvaE2IZY6FIXlea9n1Pi5-XNVmxxg>
    <xme:eeESa8nkzU5PyYjjz3jMKIoeeLT0iG-RyIOuJnYWFpWqfbBcRha9uXtZ74jdXZr9g
    AKFNbl8MF_HMM4cpRnoWB3lxiLGPFN4wxMpmDAvAg0n2LOReDd15Ko>
X-ME-Received: <xmr:eeESa91qpTw52kJ4xD2x5-HiKnaKzZTb3veP0qULeOIbXznZ4FFkxDmZefm9NYmILylSog>
X-ME-Proxy-Cause: dmFkZTGbgwO97OFZss+ItW9joxMs6k9UW3t7TUlqDGXTENznLbZxAD0j+o95fYKp3qMMoH
    na9sAZqzscZjALm1ba1vZjM3jeuYiTTZrg012Vm/ZSTbpZ5NeQ9B55oOjUw4LqJn7Zdweb
    SfUrqTf4krgF4Z5OM5HgJVjgXTLZyFS3vb9SflSGBV2JghUuIFIzsmZf2Hjqb8MU5eK3C5
    FXlN742EUdIAlcf/+/A+Qa/flKkGbyjpIuLh/i2OphhNn2ZcslIuFTZO6SL9vu2gJKjqCJ
    hYF+GFotnKadifC7j8CG4rE8kt3wQERxVk54z+i89Soslf57T4qm2OIdOPlPdXqFt5RAp3
    eW7VVGoeR0i8jC6cXLRzRym+WQITug5B9cVLYTK0GCmDlbMDKAePVjWmV990RvqdGuJVB7
    EgpW0JZJGpLlLfUNn+7+yZj6VHQN0+gHknWYpC5uuGPA8IgL789gAK7f2F/Wik9L7PCxex
    nZLHB9lx+mF7d9KfMd02w6l0pNhIM6UtXUaszAc477bc9DGs4C4xRXF/xYZedS3Mc/1nus
    L2UK1XnzqVna4HKJSqB6LrewEuVEhCJI7r6Ftsw2ZM+6dyksyyw3ef+SWRKwVux22r3Le3
    X3L6Z6ryR6BvA7xG5WGIU2yEPgQeL+GhtUwsuazJ5RC6g2aVWdP1i76uqyhw
X-ME-Proxy: <xmx:eeESa0CPogIJt7TVbXUTL8T_uaHekZlBgmHC0piMCWXAAsahKxtsjg>
    <xmx:eeESa6xzD1z8NVA1EmW41s5Cvfmn-9tZuiRSsMSmS4KbDgxWAR5osQ>
    <xmx:eeESaym1u6At2bP3ICAIDawta6W4DeQcVG3goIsKN8hRAkDtvOW0JQ>
    <xmx:eeESa_EBerOQKh-G7dgalmRuo7cB4jGzsDeNFrcnZRYtoN7iewFaog>
    <xmx:eeESa7IuWTsZ-q15tO_x4nOccq6brvN6RmPbLu2icGDgLCahx4UwT2Td>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:21 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id afc23e74 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:20 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 16:51:06 +0100
Subject: [PATCH 3/8] odb: add ability to pack individual objects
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
Message-Id: <20261204-pks-objects-builtin-v1-3-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

The function `odb_generate_pack()` is the backend-agnostic way to
generate a packfile. As all of its current users want to perform a graph
walk given with haves and wants as the boundaries it does not yet have a
way to pack only those objects that have been explicitly named.

Introduce a new `NO_WALK` flag to plug this gap and implement it for the
"files" backend. This flag will be used in a subsequent commit.

While at it, drop the unneeded empty line that we used to pass to
git-pack-objects(1) after "--not".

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
2.98.0.rc0.245.g55e557da3a.dirty

