Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257654;
	b=GXoDk02H2BUcgxwhxkgfxFi8TUz3P0oZYgkxhzbvTjbcwC+41lT/d/mi9QQMDpWqZqOY
	 Kw5xIgMmlCT6dtqC6+BliXljXPRtcrRDtVBcxzUeby8xMPm4PbsIMMP9TkAyoKNRIUuR0
	 gqsNQtb74CSL3OLO0fC/D+61Az1HBZQEsaAgoI62O27gwdWb3PP3RUuk4hNfHQiZ/5ZnY
	 c+OY+q1u8tQJc8YAwFWbU09lI3XMSe94+4kkL/5QbLEqqBina32+u0sAHi4jY5sm7+kZq
	 OBVgd6sf0TBbGb+buazRCwinofugzovVznF9zxUyKtWe8tQ8L0aOIC7Yh494DFgS2BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257654;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=cbmDcQ8BzmGNdBgvTVOu54NtjHxbJ7MPqZpWL5hce8A=;
	b=EVlMGiNtHVwRGdCdSjzhtJZItLpoXE5om6IND4xNSBuPTEz9up/5sPfwzPeUUvX6lt5T
	 uBAQZACJOy8ZShhsxl0B9b9ir1T6GB1OlP2G2UIeYSISRNrsmNYIbjcWXceCv2Wcxrd2Q
	 k+onXtf1skuepicqB/w9Nl94qAgEqyUrp/BxSC4g1fGN4v4nI40gCeX4eegoUZlaOFh17
	 fe9qulbHoWBMs6ViLLEWwoaws+MXzXI4MXfwCyqs8/JETaanfALmGWhnzdfdOci///PJb
	 u34LQZdrygdciK99aSplATxF+FkjxYejloXDhCut+ERaYObescpWYahNx9AlKDZr23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=ntQv+p6B;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HC0MKvxu;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136FD606A682
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136FD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=ntQv+p6B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HC0MKvxu
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 5AD94EC02D7
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:14:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 14 Dec 2026 09:14:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257652;
	 x=1797344052; bh=cbmDcQ8BzmGNdBgvTVOu54NtjHxbJ7MPqZpWL5hce8A=; b=
	ntQv+p6B7NS1ST+hXy5Zy495MQ8TBnty7Ubqt3iMiFXL0FizxeHZOfRNJiIkSFcs
	J/9l9d3QJ7zr1RFLpSGvHpigMy7lqIMatlt7ew6y0T84PxaERlW9eyZ8R99HVGgI
	OyN6d99LDK/aUjuwvgDfcd271pK+xf26y4VV6oGYIsekUMuh16y7flipW2QpYSs8
	Km4o1q2tCZxHNokO4ECh+xlcCFi4axW2Bst1zWSDc6wcyjH7P9NRm1NfE4wXm3KG
	xCLgDdKQ4n1JcqkyyDf2+qJrneUtJTjxhsFJcqR/QfgyphCphb9h/+1hYd8g4JWj
	i+rfLQ078r5dD0J7RuDlSA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257652; x=
	1797344052; bh=cbmDcQ8BzmGNdBgvTVOu54NtjHxbJ7MPqZpWL5hce8A=; b=H
	C0MKvxuCHa8yueDIndlRSqusuY0jJvIxIIHv9543aF8in9a4a+PA5WPEbl9cLR7i
	pwIL3lxbce75sjUyOhN8Noxp72GcRVZFNyCMWU7a4f+yOuiIrOCCJlfjy6SpHKB0
	Iej3SQsqDisX8eSzery3zexgd9mAKMEmJP+85oTmRkjCHD35W+79J2cj7fvGdE0f
	iOkDPwzUO+Ha2DtAibRA5oeUWFc9tsHzsEphocPN3pdKWaD2vcqYfP3TrTJaOQxn
	TPQ6nTqmBTsnNkXZlDfGSFkk06hLTdJ5LqkWmYk01mH7UZH8p41gAOhVzJOGOAlW
	8c2i3ixpwxNOT/Eb4YKRw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257652; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:coNQ35fv1mnIX3BulKIJ5ayABViPsJBke80bWnDUtLnzw3V
	qSwS0SOFlZPqlyK9sUdmjoqACzP4q0hThJ9cxUBnYfNypL3qxuvbqKeXG1gCmpl8
	c32NBpclA1j8Za4BFKNy4UMmZBxsdNQUvxp8urcE1bigKGR6o1NWjySBFr4/T5EB
	JQUeM9OSocsNHtMmaaGXiw52WT00fQ9g5CGTway51bbrIKCdeFJq6W+/OfO+F0k4
	zLJc6Vd2dRa0ZG9xjmATf3jgh/TdrVeUsDWDUQyo3eTTH5m/Kl5/fWLUmkm5qED+
	k1YKVGkJeIUHWyd5vp0TsRbjvKltE0+MYjpT+mQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BI29MtkJYnH1BPlrofz8kUOD7j/hyMtiQ9xAVbE1wVg=:gBv2Nn3mGMSsap6QDziD6TpgZMycz5nJFVBlCAOal8I=;
X-ME-Sender: <xms:tPkfaxOE68i0NovgJozLwxwZMQG8T1PkIpJdbmiTbN1KDtasHUOZ-Q>
    <xme:tPkfa3NW8pRpKr8B_turR6phpPgC2VhxlL6ii1bw2QBPPeEFLGbKq_06dd8Betmkr
    sq6IosIx_f93Qmu5VQZZaIRxRmryW1cn68qTcFW5_cRT7fKVD_awA>
X-ME-Received: <xmr:tPkfa5ukqHlvbK13s641l5ot82H0gY8J06dLY2QCvoLNg6KcklKt5w>
X-ME-Proxy-Cause: dmFkZTG34W9kRoshcUCHmAvEqTswawcB7OX6rjD2f0MfQzeKrmkUBUsK55TGtnDj+2zp1O
    08vGvC3T/EtEU1V+oEKPB/c16g3AkdC5gWYUu3Goy3x8xqLSjyJQaA4lXKuG+hN1efnRul
    3rYpIjTkyNSZM+6qYkFuyKnpzf8qH3Bp1BKQ1h5RJO4N7FahV50GuIHzvJfOXijfco0cGC
    z0e74rtyZpOzcG9dVR1yPAM7MG+UaY36JbihELDTSe3uBYATYz2i2cdBH4oqO5mNfM+JmY
    cogoep7s8DFmjNuLhkVXihdyOwZRks9rgRxSUkszJk5CCp71EmzJUsqLGzrDGz4ronYZFA
    XdMNUsY6wLO1XHyhJsp3mXWAFk0EDktdptqzaqJA8pFHfStP1zpihRe2gTKgBG/hx98+IP
    bvU3bqepN4O1KTVobNL+gHM7xjkK4l9S3xskDvs6DOXs4ipmJEKHXPWCyrheSnImabogmf
    ERc1O0um2Sw2uZwZkKr0IPysJ/ybOPiJlarO68oWKBIlL34NlIIpWWND8H7wiC6m6m/gg+
    RXTcfVmI1EkBOBODfFNt80OyCYK57VgJqDnN1/+r8t1IS40p4vuUy2FhLIc3vE2QNhOQAP
    Mf1qHRlG1T7JZUsW1OIijFRxJlAV9mR/5JpbqTzpOfcRhHFewOnsfq603vMw
X-ME-Proxy: <xmx:tPkfa5XT9uP2fP7Ov-0CMlh6YNgMqY7faJOT-_C5_b0qiJr93UZiVQ>
    <xmx:tPkfa5t1HSCthW4e43xIxFhlrVZ6KtXwIQfJolnCGLx-BIx3UPuvxg>
    <xmx:tPkfa9Ve62aDbkyemJvC7wtgwOt27yLmeRp9t4KR6PUqpB3F5joYrw>
    <xmx:tPkfa0l_9c4fX9vmVyFMvV-EarY-HSd97GFJ1PbU5DlE62mid96YyQ>
    <xmx:tPkfa704NQeK-ViNpWQDael9nXCWSnP9C2De6GeqtCWUVbCMxPJR1OeT>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:14:11 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c0b23fc6 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:14:10 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:53 +0100
Subject: [PATCH v3 3/7] fetch-pack: turn `fetch_pack_fsck_config()` into a
 config callback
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
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-3-dc9578082a01@pks.im>
References: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
In-Reply-To: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

The function `fetch_pack_fsck_config()` has two users, both of which use
it as the only callback to `repo_config()`. But both of those callers
have to provide a thin wrapper as the signature and semantics of the
function does not align with what `repo_config()` expects.

Turn the function into a configuration callback so that we can drop
these extra wrappers.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 fetch-pack.c | 17 ++++-------------
 fetch-pack.h |  9 +++------
 transport.c  | 15 +--------------
 3 files changed, 8 insertions(+), 33 deletions(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index 0b70410f74c..1299dc2794d 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1934,8 +1934,9 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 }
 
 int fetch_pack_fsck_config(const char *var, const char *value,
-			   struct strbuf *msg_types)
+			   const struct config_context *ctx UNUSED, void *cb)
 {
+	struct strbuf *msg_types = cb;
 	const char *msg_id;
 
 	if (strcmp(var, "fetch.fsck.skiplist") == 0) {
@@ -1961,17 +1962,7 @@ int fetch_pack_fsck_config(const char *var, const char *value,
 		return 0;
 	}
 
-	return 1;
-}
-
-static int fetch_pack_config_cb(const char *var, const char *value,
-				const struct config_context *ctx UNUSED,
-				void *cb UNUSED)
-{
-	int ret = fetch_pack_fsck_config(var, value, &fsck_msg_types);
-	if (ret > 0)
-		return 0;
-	return ret;
+	return 0;
 }
 
 static void fetch_pack_setup(void)
@@ -2138,7 +2129,7 @@ int fetch_pack_fsck_objects(void)
 
 	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
 	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
-	repo_config(the_repository, fetch_pack_config_cb, NULL);
+	repo_config(the_repository, fetch_pack_fsck_config, &fsck_msg_types);
 
 	if (fetch_fsck_objects >= 0)
 		return fetch_fsck_objects;
diff --git a/fetch-pack.h b/fetch-pack.h
index 6d0dec7f412..04ab3bf34eb 100644
--- a/fetch-pack.h
+++ b/fetch-pack.h
@@ -110,13 +110,10 @@ int fetch_pack_fsck_objects(void);
 
 /*
  * Check if the provided config variable pertains to fetch fsck and if so append
- * the configuration to the provided strbuf.
- *
- * When a fetch fsck config option is successfully processed the function
- * returns 0. If the provided config option is unrelated to fetch fsck, 1 is
- * returned. Errors return -1.
+ * the configuration. This callback can be passed to `repo_config()`, where the
+ * provided value must be a strbuf to which the configuration will be appended.
  */
 int fetch_pack_fsck_config(const char *var, const char *value,
-			   struct strbuf *msg_types);
+			   const struct config_context *ctx, void *cb);
 
 #endif
diff --git a/transport.c b/transport.c
index 4491443b28f..516df484579 100644
--- a/transport.c
+++ b/transport.c
@@ -173,19 +173,6 @@ static struct ref *get_refs_from_bundle(struct transport *transport,
 	return result;
 }
 
-static int fetch_fsck_config_cb(const char *var, const char *value,
-				const struct config_context *ctx UNUSED, void *cb)
-{
-	struct strbuf *msg_types = cb;
-	int ret;
-
-	ret = fetch_pack_fsck_config(var, value, msg_types);
-	if (ret > 0)
-		return 0;
-
-	return ret;
-}
-
 static int fetch_refs_from_bundle(struct transport *transport,
 				  int nr_heads UNUSED,
 				  struct ref **to_fetch UNUSED)
@@ -204,7 +191,7 @@ static int fetch_refs_from_bundle(struct transport *transport,
 	if (!data->get_refs_from_bundle_called)
 		get_refs_from_bundle_inner(transport);
 
-	repo_config(the_repository, fetch_fsck_config_cb, &msg_types);
+	repo_config(the_repository, fetch_pack_fsck_config, &msg_types);
 	opts.fsck_msg_types = msg_types.buf;
 
 	ret = unbundle(the_repository, &data->header, data->fd,

-- 
2.98.0.rc1.299.g237ac43ce3.dirty

