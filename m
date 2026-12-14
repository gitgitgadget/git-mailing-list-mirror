Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257660;
	b=fD1NwgvzxwMAZCgsKGnVdx9gUDfMBsWABeVhYH65GRzvuaFi4hdJGiCnp++zd4pcfqV8
	 6Q/2E8dfKBFLyxZ6FHgkz+JBMmuqr1zmmRn200TMb+WKQFWgo/t85kSIwA5BycfVWk4Gz
	 hk8pFM2VTdAHbByacS0OQoFPEo5rL9fJsniBR56n6TLT3UojSiK/Tw5mnv2BeMuuRNlae
	 Nv87BRRFAtR2iVA1nNtovP6R5UBssuMwXIhikemUs3Wx7ZE7Weh0iE6NOy+FPxJkewZep
	 RaQb8qh3cw9SBe9vOxDWab6x2/yYXcE37ZONLeYlRbkKmMBJz5v0D2AKHKu7Re9XlLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257660;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=CfE5BqPy8w9hdE7F6L6powm6rAg4/fdONJeLb8uHY9Y=;
	b=uxmT1ENK0LFUE6PZzctvDM6Hvk1JwRQsGW8bDs6BrwGlt7ZICpocKg+HqowavfBKKZ1P
	 1fkvWnihkJ3qzzFc1dv1cyPe+IQjVQKDRAHYFhBoEPdTaOuVtpvl0CvsRvX5fQC4dNzdI
	 1Lc4EKBZz1PpbrtB9WYejaLV0A7hj9mM/RBMqhoyxULcP0JsOcj85UuFJHIIYviClV+MC
	 RwPATSOEEng0VkDdPrzh2FgwysQL2yF69UB7cN2dyQVDqjKvzbzXrj5rca55b4mqypZIx
	 GbbdDueCqRjvK/FfFbb8i1g/XVsTB6oMDtPZycR6tyFhynrqQy/LgfGzvrrvYpy1xUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ip4FAIaa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CH2mVLru;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F128C606A682
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F128C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ip4FAIaa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CH2mVLru
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4478614001E6
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:14:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 09:14:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257657;
	 x=1797344057; bh=CfE5BqPy8w9hdE7F6L6powm6rAg4/fdONJeLb8uHY9Y=; b=
	Ip4FAIaa2P7MB6fzNNn1yY6OsvfyCqgjbEgYSi0BBPa3fo9+qP5JtESpgYfyBXFq
	/c4l5/TDGMlxu5kLvHC+BXqP1sEtsdsUhHQplKD9M9xiwYf4V073840keOcE/nl6
	B9gqj5IDJhoudq0oux2GQq2dNvOHLVNwqwDpcRotXNmokur+PL3MlT+4BJPkMUui
	VAk63cy1aq5GhSZ4bg/bxnKdEsSG0e9YDKjDD+TmR7IsveppUPGgcO3Oeursojnh
	2Ge8J7QSq8kMukPU/BbIH47L4C7ulUhbVghB3nzmLMcufLLLnHgwdR5GHA2iD4wb
	ci23Vy0gLK1n4AJUoZDB+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257657; x=
	1797344057; bh=CfE5BqPy8w9hdE7F6L6powm6rAg4/fdONJeLb8uHY9Y=; b=C
	H2mVLruLRp8bw5SN8eATFrwWHkbMn+8jma8wIQMPOeH3bNoaro39RtKXwtmGCY2O
	xbeaL9Sg+h5+zMhWwm4rQev53gk1mIfRMwmbNTZR9Sl8DXk6tFLM1ifrHHGQknFQ
	OoTrx/EVr2TWJxOD8nyIdvezSHC7/AJ1YjJ3GSBtINMGDXeBK8ZjhImhJbVdrDz6
	3ANF5+OzQ0gmfLtfjzhqTT7BZHgiP1ahl80uoADZAEzOEuJOqJCuH1liglRKPF36
	YxfJQhXqJxPTRCTi8DCQ7hvNmhCuIoYznWL91+ohmXWnn0aNdW75/h1sDuXEBvpD
	ZstaCGydkjkM/ia7iFN9g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257657; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:msw5oJ7RHmJ1Yb6hkHyIGpmpGW1spWInYYfTITwGZG6MByV
	KaHWf2fZuMdqryH8SmcSmDcwDhaZBcl+vrJ4r3NwhADTrhERTE1y2d/iQkLg/dCB
	stAgSWOyuJseivkn83Gap6GxFlc04IG8pn8kmKpv+OWSFUsR+wUtSKPMv2UB0FQN
	+Ymknm+mXn7KDif4NHi3dG9RbA0BXGCweefKFvNn24Pwwuwp3jw/4g1SzKxr/MhJ
	1WXp7y52or4BzgQV1m7UTfE6X0KuStqSBSkaCnBDy8UJ2g/IHcmj/OqB9ufVyzD0
	5HWJlqCo/V4I7Jt8bI1i7VSLNRNk1+dpvCwiE6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7dQAAN6kuVnQUk6L5vyN/oUCyelRdIGKudo4bVXa18I=:QyBYNZJqUNYZblVhXqaicm8WsXU/c6bYc6GNq6zoQQY=;
X-ME-Sender: <xms:ufkfax-IXKa1NV4YqkBVhGPQLcP5NFBRM2lPo2d1pzW6chDCD_8pCQ>
    <xme:ufkfa9LGFwgTMR6MlV9vGBrOlfaWSzsrShINV4fSqb5n90jpHCrXW-3sbYX5JFsYP
    ZZsDFUrxODkx6Z2l6RYtwVKzCQTbIdd2mplrE50DI8uog-214wAV30>
X-ME-Received: <xmr:ufkfa8Zb1mjhx9jdKxRGwMXaxSiugBtprKv6NeZWNDODagzVz7QDxA>
X-ME-Proxy-Cause: dmFkZTFMaXb/wtvNOa6PclLjkhgU0MVPKoXdKgwzCPueRH3iX+AJcdJZZ0iUov/OYWyaFN
    LeXt5OHIf4bLMzFhQw4WaE2dCpM6vk2WQuiKNHDbyBmJKSs/UjLM+jbBKFc0hMhZnIW7xp
    iOueU5omePSyKb4HgH21eKObs7rJRRXrHxunfWNzFUYuHoKfcBCSHBipvr8Hj8Ek8nonic
    wmRqJ+k/cQKklfy/q5LdQ9UrsgZhjwdsRRi0kOID3lA+qxCT0lty37S/Gc/X9/X3Umzn2G
    QjIgvOz7vhd5f5SKFT5x52SSV1W+MEJBXwRO/8D1+pDgxa6pwIAewBzbN/rTci+L4E3xS9
    +1iEmjaogYIbL6DPTwo4vWZWR/whadysatd5rsbUi6S/MUfbPSaVdTxVWD7MN7LtlZSww7
    hVUtFDu3tswa40BlQFAfJ2phKTwiDai/fc41ZYc9UgQ2CmldwdB4+qGVwMIiNQW5VDZayr
    E6+z+FVExaLtegYcbkoXFpJq+J63Da7fmj2wE2Ljg6uDAOFMZJlP6R2+PAxJIUyoAT34PS
    zJVXWmSTSL8CLlqLp3B7UILLgZ8AOlEVmm1lBq5/KFZWKKFB18K+hOdXwDB5R4Z28C92yi
    4UVzdAKBzBsRSHw9mxNhfWSt3QIWdv/ZU/Bm4QyObNV4LGN9zw+mb8Sr8AyA
X-ME-Proxy: <xmx:ufkfa_J6C3EuvMwkKcFmZQCnNZ6zyxF9dcifNNl36wf62S_s04lLdw>
    <xmx:ufkfa6BA0g8BdgTgSY1ED93xx1koqYWlp_E28fDFOGOMmWhsKJzTyg>
    <xmx:ufkfa0rFpgBvXonWpC1R9Ow-oLVwWyDf9FexggbdF97LCKpwfxAg1g>
    <xmx:ufkfa1iGTZapR0jrMB1NBHSLFAszQ4Bkx4hLSwbDMJYOz8MSOSc07w>
    <xmx:ufkfa5JrIY3gyAx0KU3oCcQ4a5-QW06IdT0T00XHVWqfb4Wh19zR4GZ5>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:14:16 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 039e4d5d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:14:15 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:54 +0100
Subject: [PATCH v3 4/7] fetch-pack: de-globalize handling of fsck config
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
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-4-dc9578082a01@pks.im>
References: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
In-Reply-To: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

We rely on a set of global variables to store the fsck configuration,
which makes it hard to understand their lifecycle. Refactor this logic
so that we report the configuration via `fetch_pack_fsck_objects()`
instead, which is somewhat trivial to do as there's only two different
pieces of information:

  - Whether consistency checks are enabled in the first place, which is
    already communicated via the function's return value.

  - Whether there are any overrides for specific consistency checks,
    which is communicated via the global variable. Instead, this info is
    now written into a caller-provided buffer.

Besides allowing us to remove the global state, it also allows us to
simplify callers in "bundle-uri.c" and "transport.c". This allows us to
drop the external declaration of `fetch_pack_fsck_config()` as this
information is now provided via `fetch_pack_fsck_objects()`.

Note that this quite trivially shows that we're ignoring the configured
overrides in `unbundle_from_file()`. This will be fixed in a subsequent
commit.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 bundle-uri.c |  9 +++++++--
 fetch-pack.c | 27 ++++++++++++++-------------
 fetch-pack.h | 13 +++----------
 transport.c  | 10 +++++-----
 4 files changed, 29 insertions(+), 30 deletions(-)

diff --git a/bundle-uri.c b/bundle-uri.c
index 41c817eefbe..c8476f8f32b 100644
--- a/bundle-uri.c
+++ b/bundle-uri.c
@@ -414,13 +414,17 @@ static int unbundle_from_file(struct repository *r, const char *file)
 	int bundle_fd;
 	struct bundle_header header = BUNDLE_HEADER_INIT;
 	struct string_list_item *refname;
+	struct strbuf fsck_msg_types = STRBUF_INIT;
 	struct strbuf bundle_ref = STRBUF_INIT;
 	size_t bundle_prefix_len;
 	struct unbundle_opts opts = {
-		.flags = VERIFY_BUNDLE_QUIET |
-			 (fetch_pack_fsck_objects() ? VERIFY_BUNDLE_FSCK : 0),
+		.flags = VERIFY_BUNDLE_QUIET,
 	};
 
+	/* NEEDSWORK: we currently ignore configured `fsck_msg_types`. */
+	if (fetch_pack_fsck_objects(r, &fsck_msg_types))
+		opts.flags |= VERIFY_BUNDLE_FSCK;
+
 	bundle_fd = read_bundle_header(file, &header);
 	if (bundle_fd < 0) {
 		result = 1;
@@ -466,6 +470,7 @@ static int unbundle_from_file(struct repository *r, const char *file)
 	}
 
 cleanup:
+	strbuf_release(&fsck_msg_types);
 	strbuf_release(&bundle_ref);
 	bundle_header_release(&header);
 	return result;
diff --git a/fetch-pack.c b/fetch-pack.c
index 1299dc2794d..ca4cbe648e0 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -45,13 +45,10 @@ static int prefer_ofs_delta = 1;
 static int no_done;
 static int deepen_since_ok;
 static int deepen_not_ok;
-static int fetch_fsck_objects = -1;
-static int transfer_fsck_objects = -1;
 static int agent_supported;
 static int server_supports_filtering;
 static struct shallow_lock shallow_lock;
 static const char *alternate_shallow_file;
-static struct strbuf fsck_msg_types = STRBUF_INIT;
 static struct string_list uri_protocols = STRING_LIST_INIT_DUP;
 
 /* Remember to update object flag allocation in object.h */
@@ -969,7 +966,8 @@ static int get_pack(struct fetch_pack_args *args,
 	struct pack_header header;
 	int pass_header = 0;
 	struct child_process cmd = CHILD_PROCESS_INIT;
-	int fsck_objects = 0;
+	struct strbuf fsck_msg_types = STRBUF_INIT;
+	bool fsck_objects;
 	int ret;
 
 	memset(&demux, 0, sizeof(demux));
@@ -1004,7 +1002,7 @@ static int get_pack(struct fetch_pack_args *args,
 		strvec_push(&cmd.args, alternate_shallow_file);
 	}
 
-	fsck_objects = fetch_pack_fsck_objects();
+	fsck_objects = fetch_pack_fsck_objects(the_repository, &fsck_msg_types);
 
 	if (do_keep || args->from_promisor || index_pack_args || fsck_objects) {
 		if (pack_lockfiles || fsck_objects)
@@ -1112,6 +1110,7 @@ static int get_pack(struct fetch_pack_args *args,
 	if (do_keep && pack_lockfiles && pack_lockfiles->nr && args->from_promisor)
 		create_promisor_file(pack_lockfiles->items[0].string, sought, nr_sought);
 
+	strbuf_release(&fsck_msg_types);
 	return 0;
 }
 
@@ -1933,8 +1932,8 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 	return ref;
 }
 
-int fetch_pack_fsck_config(const char *var, const char *value,
-			   const struct config_context *ctx UNUSED, void *cb)
+static int fetch_pack_fsck_config(const char *var, const char *value,
+				  const struct config_context *ctx UNUSED, void *cb)
 {
 	struct strbuf *msg_types = cb;
 	const char *msg_id;
@@ -2123,19 +2122,21 @@ static const struct object_id *iterate_ref_map(void *cb_data)
 	return &ref->old_oid;
 }
 
-int fetch_pack_fsck_objects(void)
+bool fetch_pack_fsck_objects(struct repository *repo,
+			     struct strbuf *msg_types)
 {
-	strbuf_reset(&fsck_msg_types);
+	int fetch_fsck_objects = -1;
+	int transfer_fsck_objects = -1;
 
-	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
-	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
-	repo_config(the_repository, fetch_pack_fsck_config, &fsck_msg_types);
+	repo_config_get_bool(repo, "fetch.fsckobjects", &fetch_fsck_objects);
+	repo_config_get_bool(repo, "transfer.fsckobjects", &transfer_fsck_objects);
+	repo_config(repo, fetch_pack_fsck_config, msg_types);
 
 	if (fetch_fsck_objects >= 0)
 		return fetch_fsck_objects;
 	if (transfer_fsck_objects >= 0)
 		return transfer_fsck_objects;
-	return 0;
+	return false;
 }
 
 struct ref *fetch_pack(struct fetch_pack_args *args,
diff --git a/fetch-pack.h b/fetch-pack.h
index 04ab3bf34eb..35e9b88cfa7 100644
--- a/fetch-pack.h
+++ b/fetch-pack.h
@@ -104,16 +104,9 @@ void negotiate_using_fetch(const struct oid_array *negotiation_restrict_tips,
 int report_unmatched_refs(struct ref **sought, int nr_sought);
 
 /*
- * Return true if checks for broken objects in received pack are required.
+ * Return true if checks for broken objects in received pack are required and
+ * populate `msg_types` with parameters that can be passed to "--strict".
  */
-int fetch_pack_fsck_objects(void);
-
-/*
- * Check if the provided config variable pertains to fetch fsck and if so append
- * the configuration. This callback can be passed to `repo_config()`, where the
- * provided value must be a strbuf to which the configuration will be appended.
- */
-int fetch_pack_fsck_config(const char *var, const char *value,
-			   const struct config_context *ctx, void *cb);
+bool fetch_pack_fsck_objects(struct repository *repo, struct strbuf *msg_types);
 
 #endif
diff --git a/transport.c b/transport.c
index 516df484579..44995cb3770 100644
--- a/transport.c
+++ b/transport.c
@@ -177,9 +177,7 @@ static int fetch_refs_from_bundle(struct transport *transport,
 				  int nr_heads UNUSED,
 				  struct ref **to_fetch UNUSED)
 {
-	struct unbundle_opts opts = {
-		.flags = fetch_pack_fsck_objects() ? VERIFY_BUNDLE_FSCK : 0,
-	};
+	struct unbundle_opts opts = { 0 };
 	struct bundle_transport_data *data = transport->data;
 	struct strvec extra_index_pack_args = STRVEC_INIT;
 	struct strbuf msg_types = STRBUF_INIT;
@@ -191,8 +189,10 @@ static int fetch_refs_from_bundle(struct transport *transport,
 	if (!data->get_refs_from_bundle_called)
 		get_refs_from_bundle_inner(transport);
 
-	repo_config(the_repository, fetch_pack_fsck_config, &msg_types);
-	opts.fsck_msg_types = msg_types.buf;
+	if (fetch_pack_fsck_objects(the_repository, &msg_types)) {
+		opts.flags |= VERIFY_BUNDLE_FSCK;
+		opts.fsck_msg_types = msg_types.buf;
+	}
 
 	ret = unbundle(the_repository, &data->header, data->fd,
 		       &extra_index_pack_args, &opts);

-- 
2.98.0.rc1.299.g237ac43ce3.dirty

