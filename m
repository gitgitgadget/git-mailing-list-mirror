Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900214;
	b=W/VbvvlSZv9gyhvDYFLTpOKA1c/w+Y8+CGGLpPKg7GdaexQEaVh9YflOsy5h1HU2KrNB
	 hr7AoLRrwTzWbAUAKCuVRBXdCcH4+KjJMz0/K37+a3F9EdpWsP1ZO1KiSHQ+G7N24Gc/w
	 HUTX1IC72iwV5vYT7aOQ6Nh5+uLanf2tyF9I1YTr0MnP0Cws45GYqv8Sm90kAxL8yzVs/
	 BzRf0kxDAYETksNMulGZoJAvJFQ5CLDhL4ZPUXp4gKk1oGQ9IqlRJlTDdBmc78DCviqXY
	 2f0+VfCHNkFff8PTgc6s8WRTLFaADQVDq3O4iFypicuG9O83ATh8P9qfyNLDJ8OYZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900214;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=h09O72uvU7HlSaRSiy7sN+mDm/U7I4AY2odCOBTXvUU=;
	b=ohpUhlRT7/oJrvmtZx2uPdc/ZfQLlfcj10TY7qUHrn43i2TJ7U2pX0WCc5151Vm0s701
	 xvqBKbcuk2zkPyxLqwOtupmUrWOgQ0QgQO8fqMk4b3Od75PIqjbB22wFZQLkCCZRTI/Ib
	 8NWHUfUCPofA5lzmYY4UxFMSRnnZZh9hg67wfb69JbDXSD0+bK3hR1JyTqACso1bHKwae
	 /rAf/N4HVdDOaSdhyUyKdanY5zE+eSQ2+o0dfPYwS69sDB0G+3lZL52I5DWOxXijR/RAB
	 uNM9IXZXWJ3I6/z1B/u+xPuKDtIdBTk+jmQ0D3F/D3kQFxrR3K6mamF0QBS0CzN+/Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XKOrzKf3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kSKm06IV;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C775F606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C775F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XKOrzKf3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kSKm06IV
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 10008EC0312
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:56:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 05:56:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900213;
	 x=1796986613; bh=h09O72uvU7HlSaRSiy7sN+mDm/U7I4AY2odCOBTXvUU=; b=
	XKOrzKf3OWNEsvO4fzr8ikYiMGB5VZcCC1wl8kGXp+ecjM2p96moLZh0gUrVDNgC
	HJoRmkLgIPWCq/5jBnow7e+IYnsElN2p6ECGSmf98teVVxGlySaVmFtwOd18W9D+
	N2W/DNkiFUHg+C52XduMWl/MtctjnQo3E1ZQEXo29tofNIMKyURwIGL8Fg0CmtGZ
	B0eCtdtY9sQIywnaEWth22b10DLL6+1GQxv82XYitUa+vUPZEj/U+fHp4JtcAcUe
	EFF07uQV7PAJmIjsXKrL7kDlMOG28C8XL38/7ABLFsVvjIVfDrT7Xr4Pa93Lxcpy
	joGiZPCFdmRhguhIaBltnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900213; x=
	1796986613; bh=h09O72uvU7HlSaRSiy7sN+mDm/U7I4AY2odCOBTXvUU=; b=k
	SKm06IVx/eiiOrsz2KzIUTDjuaisMNWy6Hs9KbnM8DCF+l4CEIPiZUYX6aiO9yQ5
	dHMU8KhitZFYTxv5XC+BBNUEkNPKiBb4S0zUx2IytB3as+N7r8UTJGs8M6EmyRwt
	Y+9VEUmzh9N0UGAmQpK/0PFL+ZXoY+5QIjlGWtQHB8NIAcBwvzPlD08BcXCvl3cK
	VSD9MM7ITpvk8ezySIlIeMmJChBGAwVI7cIU914tnrqihx+jZL189Z79oV94qZMg
	AwMTfoQEbF+KaZcYw91agMH310v/XGv0ydwK4hoXF71HIbUnOjE8hHJ57JiwclSx
	rt/T25E1x8DjyOlsP1Prg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900213; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CGRzgoIuH/Sz3XT4yLSFhzucgUVozkm4z/v1gnMZfa//nw8
	dLWqymkyeHHNn7qf68hjGZ/W524hWn5cbiQPsWzhPrDHMIokwGhTi/JJkF6DMdYB
	HrBrtCpn0vTcY1HYQ08R5AlpqEcQzl/99xkousZWN9P4s6yLygDgoaFlRnpsnVqe
	FNVdmDEOxZMBBTVsoMW2Spzws5MY0SaJgFiSMv+K+bwAlVSXxFeiktxJ+7n5cvLv
	rsR2SN+2K229/ne/0h2aomDLndQVRGyAW2D1Q3hAG0uvpv9zhUIdD7/DOketj6oJ
	4eN1WHXjODXz+jJ75iC/0kP5GcdzZkf6CtgMi6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:J3qYslo5OArr49a1zdizxbAPNVr3cA9fYka+ajsHWfI=:+CXiirT2SxY/g+GAvqOVo+OYquLc3KFi8/qfjS4gegM=;
X-ME-Sender: <xms:dYUaa4iNpfk3cu4ssQX2i9YJ9XUEcvy24Z4DkUXaRCEYDVv-6UtNVA>
    <xme:dYUaa3ASmUoARP8JqazHF2JR8vMPiOX3kVHfNgqxpeYPkHz_xFk_jKBuzPCf31AC3
    f_qqyb0p4tH8m8BRMZ8lCLVWPsgSAnMpG8vnfa8GKyJ7BO7uapG6B8>
X-ME-Received: <xmr:dYUaa9tvRp3yFkhal65xhuKaC672Nci5MC20-OGsD9zgrETZ7pkYOeeflhko0ARTWFCVpg>
X-ME-Proxy-Cause: dmFkZTGbf44sEPS+tfu+Yx+rTZ01RTHqWrRwD1S7jh71rA2KUXGO9tz8V3dYC2KOhHrJUo
    jh4hY7Lsfraa8fl4s3uzWOfBcajna4kLj6ut7CNPkl+Lidj1mIp71rymVUbhz6g9mDlCoI
    pDo3b1op4zVTsywSGOZMaGgw+uGFPXtf5Ub79LmRKbc2Tm5ZglkfwfiQAPadM0+7mmidax
    ZhRyB83F8jUhOUYjoVRC5mjQbQXDJoA81AhIMWK7DSRwyXx6XNhr/ccFfuVzVr5p+F9WdB
    KxlEwumQPeVnSHEC8DtaVhYVdKMMdzPoImJjnzRF6AHsPpuiklLrqPw5lrU7e4fYf2VVp9
    kWtWHhc7P7pcMSDUKVsuFM61gMU03BY5AHDr1RnzGXkfNH8w1A5RxA+CcnG8rBhsxGGvDw
    wOHO+2eAM0RK/BFhehGnmBx1y9D3DYVYQ9tuwnpn+XGooafnE39xUuuOKuHpumG/hpr1x4
    lD8/trVMATrbf/3z+619JyOmG0v+UH3NdDnPMkbsY3KQGI6cXKyjfOGKKyUI7X/9La9YMN
    j36HxW21BwHgQNWt6tOsilOoPFCoVElq2e2GWtoNfkDlzeINAj/QY1WFyBTBVj1JGYgCv8
    1m8nlGU4ypIzJSOZfI6pgiiQIs0SGhzqcyeTfLQYZoaIrMN8jOwDuh1CSstw
X-ME-Proxy: <xmx:dYUaa0arOm9yK_u66VPOUIn-OCPmOmioRHifEF-RC0aSefbHCkrjGQ>
    <xmx:dYUaa4VOKpQTcLZx8UHwZbnflRQfR196Ja2_cP9VNhlpdGetTobAPg>
    <xmx:dYUaaw7Ywm4KDlL8g_M6J71auomw_44FxXueMmEo2WtvhMkufwPUUQ>
    <xmx:dYUaa7hEj2Oj92c0bzVhrEGqva6ON0MyWgnf6UYgN0MC38PvZwu-fA>
    <xmx:dYUaawQh_LdLkV-pqx50M6Agb0WtXic0V9Qt7vQXWE38uGqWR6lDZMIw>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:56:52 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 0688c521 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:56:52 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 10 Dec 2026 11:56:21 +0100
Subject: [PATCH v2 4/7] fetch-pack: de-globalize handling of fsck config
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
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-4-d6e98cb12fbb@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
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
 fetch-pack.c | 25 +++++++++++++------------
 fetch-pack.h | 13 +++----------
 transport.c  | 10 +++++-----
 4 files changed, 28 insertions(+), 29 deletions(-)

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
index 1299dc2794d..7d4274e62fa 100644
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
@@ -2123,13 +2122,15 @@ static const struct object_id *iterate_ref_map(void *cb_data)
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
2.98.0.rc0.336.g4424ad2c13.dirty

