Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257669;
	b=Q7Ndb8aeTr9/ibVpNnrbJ9YLyOsWT0EDu0mf0nz73PrIQdBfhpr1puyLT5bsm+4vYIIG
	 5lLhtp+BD9qh1pnN+YOl+NFkQXFLT8ja66/k8QwsKqCy0YeDkoeplT7v5I7F7v86rKFBm
	 XptCLxutkiX/ClSMUmkNXHStIaIucRZvu048Y6FtyU8UWXCie/pfgU8rNv47TmUsme0kN
	 J14afHeNtdwB4E4p9mZT5Wzz8PfMoxjx0sKEjJCdY1LsXqcstTgjrP1D+PZyGR8JkKQ4u
	 XqsL7oI81rcKCmg6x+iFoeeTSsWnDEXSiroxjlfYQ64EhwFgsFi3ytcC9yJKTMZ7+7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257669;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=A+iVWGIF2IZOwgU3gI1APc+crdmFSgqOZoJsjZ46o+M=;
	b=0l7G7lECWzy8a05fr/j12YictvTasZIGI1hwlLKgQbP8FDk+QEQ16Cx8CcskQW55M+WP
	 NZZli0v/RyM1Wr24qXnjbQ+JLCAv0tZ83k+BnZjhQLxIdl1b0FslrMq7tLLf+zphmSxie
	 b/DqTXRvSR/DXOomaraPwy+2+tcedBkg15UXqxbvKe908+EO6qBwh26GF2VeVPx26Y6kY
	 ZjIOT4z3Z4mcBCnVS6rm29oqJDDudBoTeEkS4MbEF+zRoIvtLigSgwpbnI1dwkGsSefwa
	 wAJlEQAsgCt9nE8Fmau/F1FIVm4ys9Z+V5UV7wxcgAsHzOnQj0JSNOl/K/iUiRZ50Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aCP1Y+b0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iYjM3Bvi;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2134606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2134606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aCP1Y+b0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iYjM3Bvi
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1A32B1400273
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:14:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 09:14:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257668;
	 x=1797344068; bh=A+iVWGIF2IZOwgU3gI1APc+crdmFSgqOZoJsjZ46o+M=; b=
	aCP1Y+b0lJq+ND5nMAu1butnwgRCCk/+W+f3sYBlg/dxw42k2KAiR+46ZJLPQk/M
	po1/KFsxhp5jllFd8ioEjWv+pn5ufFdlYiu2TP5OLPapnOE/uVi4k8agIJlHLDbX
	W9bHJGNzVYJpq8Ds89pxF01Op7+yjyYwdLEcTiq5H3NpOPorGrNc2XKZ5Qd5zim5
	EIbSVjgz3dAAJSJTKPfuPMtSvpvxLNZb6O49i4SxvAlopKBmIcKFSPlVPeaXD5T3
	lh1wlfAQxqLWmp9y2Y4guNJAF0bJXEJkpK0/Pw6X4Vnu04u1N1kXvcue6TtuYOFL
	XtZMleq+m+pr1Zq2Bv1uiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257668; x=
	1797344068; bh=A+iVWGIF2IZOwgU3gI1APc+crdmFSgqOZoJsjZ46o+M=; b=i
	YjM3Bvi8HXBbVZ9b293yhEJAUNkYrbK7jcjuoU4nq5AVaRBYOe0DMk0jlSfXOr7F
	LAuqtygJZw7tavpbvi9K3NOfnsn2CLElCcOcTcp97gYB14lSY3qbgzUWH3Z31CxU
	FSTxYx0mGIlkwYOzv7ELO1DmKWmssVTEy90E97og0bqX7OZn4Q5XMBM/POefQpyd
	lkOam5aRF9Dly2GWupkfqkFHu/iSiyPInzAQ4DGlrLvY9b5tpgSDDi6PlfARkyTa
	q1EA/TkANSwc8ed2wFaXOORU4pL1YulvE7Uo+9dTHdxofEim/pXwUAscoNT5QPn6
	yOY8bCu0hu0KCI9W7wOOA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257668; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KstqY36zuqSm4/3iruT09T4AYtcNPthbIXRarFLpDUo3sWN
	6MPEAZNhkHVyNBK/M2KZWGeb5A5Pv6hFhGr1rqi8ifLmB03XI5dOTJuf25Dj2E5h
	uOVs+Y83eMo5ZvuobWWjI2QUIXjk/kHn7Y9rgWu+qY3zrTlB6ozPRUH3HUd5dtRD
	H+/+OMbzkAhPnXqTjRXUnjsy9Q6aUr3LOAlzGRM9qUPARN+agexcrFh7OG1ZCk+E
	WhZ29wmZCECDtWFvcSRi+IO+R7EfeNp99OSbWMDNernuOOSP9vDlSCEV069ZPuSO
	LtsiEaYpalfEBibU4gRSgO/c1LswDPfOymEd/jg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5Pmw4uCIR4dwyVpUnQ+xLKTetH94tBhEWACToNO6fz0=:5VoWA1fmCE1P0atLEBnkNahxTXvks0y4zbwNBYI30b0=;
X-ME-Sender: <xms:xPkfa9_aTOeiSbm0xzASTJisw3NDasLUStNieds0KgPpOTvaXXQG7Q>
    <xme:xPkfa5KCw2EeSEtnHUErrTNMQsNGqyYgLqLm5CV8EGnhsUEPvCLyG5CsN0ocmw_Nf
    YEGQYh_I01Gn-XjrQJ-CYnS0vKq0tBhq0KmAzB3EruxkhWUF10o45k>
X-ME-Received: <xmr:xPkfa4bMo3ZhWmh6dZC13KHUGBiGohqeSFB-aa2la--16b46vkXt9Q>
X-ME-Proxy-Cause: dmFkZTEpG0/2rZ1nHZ5aVhzDrwrEjYfFZA5jQpWHVme+TonEs3PtfPcSn+1RTEAMpr317P
    0SJAMOje/7YVWyq5SzPoUUFFgfDoGvAFPOT1ZQdv9Jm+KvLkFRtalKq8nIw5GTSLPQrHJL
    lDA3ngPpRmzxwzkUq5RfniFrD8+Z3WQ6BCPAqp0aRG5ZWJ34z+lhjpKTDJmzn0ZesyEwgK
    fPCDM+N37UEAkOgVQc8v4BuWVuPOC+/4mk3kmrSe2dS4bSs/bkz2K2cjhKqE9hQEnhPuUE
    Ypxv3j39DGBO8jCIg5xJj3IHttd/doZt61Jk2E24o3eIKZQ6WdMQK1TKZEQnri8ZibNZKh
    nGgkJi6tq+IY1Su9/H20SC09PQp6NVAlWpMIcvEOpU0qoUc1Bh6jsib7OQeEWipTB8hZtm
    Rd+02UeIQaNo0ki2LbTAIYgr/VDHmRXEgFpPWhVMF2V8XGQAmfy5+ks299SZcoymYiqWLX
    +Mlc5r/PsFyALtsVVdo066PryRrpofrTmR3mGaRO73lDKdOxFHBKg/byK35GR4ny8XQCmH
    I2D9vIluvUl/LIY02h/t6KsNHaHr/OxHFj6khx/r8tgBtHZ+1loK/srnYs/xBb0LCuzmvr
    PVwNdiXUd4ZGh0FwwCd3S5mpWBkeo8fYbitufHwQ9+TR5g0Mj4tSPNPnHD1A
X-ME-Proxy: <xmx:xPkfa7L80FUOW0wM0p-cxu8bcKSOfmrHVT06RgyIrrFyaRGNsa6NiQ>
    <xmx:xPkfa2D_fAcqBAVxXSslXZq4mhZH2OuATr_BulWiV1GU_BFp4y8g6A>
    <xmx:xPkfawp9ujQsFWCh6k0u96intx3qkyXF6brDRtbgDW9dX2yMM38iRw>
    <xmx:xPkfaxhDyV6lTCrp_AnPR5vMQIQuojI7Oj2Oku_WQmzvOGNeiyqqZQ>
    <xmx:xPkfa1JXpbjhQhFmmhzEicgwT4oDY7RN4fMOT9Dtbp6TC8aynPNR0One>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:14:27 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 890f7430 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:14:26 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:56 +0100
Subject: [PATCH v3 6/7] fetch-pack: respect fsck config for deferred checks
 with packfile URIs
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
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-6-dc9578082a01@pks.im>
References: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
In-Reply-To: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

As explained in the preceding commit, we need to handle consistency
checks specially when performing either a partial fetch or a fetch that
involves packfile URIs because we may not have all objects available to
us. Another special case though is that we may also defer checks for any
".gitmodules" blobs: when we have a tree that refers to a ".gitmodules"
blob, then we also verify the format of that blob. But same as for the
connectivity checks, we may not have all objects available to us and
hence we cannot handle those checks in git-index-pack(1).

Instead, we ask git-index-pack(1) to output ".gitmodules" and then
perform deferred verification via `fsck_finish()`. But similar to the
bug fixed in the preceding commit, we don't honor "fetch.fsck.*" here,
and consequently we may flag ".gitmodules" files even though the user
has explicitly asked us not to.

Fix the bug by propagating the configured fsck message types into the
options struct that we pass to `fsck_finish()`.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 fetch-pack.c           | 46 ++++++++++++++++++++++++++++++----------------
 t/t5702-protocol-v2.sh | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+), 16 deletions(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index 9a7c1880f80..028099b4613 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1134,9 +1134,9 @@ static struct ref *do_fetch_pack(struct fetch_pack_args *args,
 				 const struct ref *orig_ref,
 				 struct ref **sought, int nr_sought,
 				 struct shallow_info *si,
-				 struct string_list *pack_lockfiles)
+				 struct string_list *pack_lockfiles,
+				 struct fsck_options *fsck_opts)
 {
-	struct fsck_options fsck_options = { 0 };
 	struct repository *r = the_repository;
 	struct ref *ref = copy_ref_list(orig_ref);
 	struct object_id oid;
@@ -1263,15 +1263,13 @@ static struct ref *do_fetch_pack(struct fetch_pack_args *args,
 	} else
 		alternate_shallow_file = NULL;
 
-	fsck_options_init(&fsck_options, the_repository, FSCK_OPTIONS_MISSING_GITMODULES);
 	if (get_pack(args, fd, pack_lockfiles, NULL, sought, nr_sought,
-		     &fsck_options.gitmodules_found))
+		     &fsck_opts->gitmodules_found))
 		die(_("git fetch-pack: fetch failed."));
-	if (fsck_finish(&fsck_options))
+	if (fsck_finish(fsck_opts))
 		die("fsck failed");
 
  all_done:
-	fsck_options_clear(&fsck_options);
 	if (negotiator)
 		negotiator->release(negotiator);
 	return ref;
@@ -1674,10 +1672,10 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 				    struct ref **sought, int nr_sought,
 				    struct oid_array *shallows,
 				    struct shallow_info *si,
-				    struct string_list *pack_lockfiles)
+				    struct string_list *pack_lockfiles,
+				    struct fsck_options *fsck_opts)
 {
 	struct repository *r = the_repository;
-	struct fsck_options fsck_options;
 	struct ref *ref = copy_ref_list(orig_ref);
 	enum fetch_state state = FETCH_CHECK_LOCAL;
 	struct oidset common = OIDSET_INIT;
@@ -1696,8 +1694,6 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 	struct strvec index_pack_args = STRVEC_INIT;
 	const char *promisor_remote_config;
 
-	fsck_options_init(&fsck_options, the_repository, FSCK_OPTIONS_MISSING_GITMODULES);
-
 	if (server_feature_v2("promisor-remote", &promisor_remote_config))
 		promisor_remote_reply(promisor_remote_config, NULL);
 
@@ -1842,7 +1838,7 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 
 			if (get_pack(args, fd, pack_lockfiles,
 				     packfile_uris.nr ? &index_pack_args : NULL,
-				     sought, nr_sought, &fsck_options.gitmodules_found))
+				     sought, nr_sought, &fsck_opts->gitmodules_found))
 				die(_("git fetch-pack: fetch failed."));
 			do_check_stateless_delimiter(args->stateless_rpc, &reader);
 
@@ -1894,7 +1890,7 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 			die("fetch-pack: expected hash then LF in http-fetch output");
 		packhash[the_hash_algo->hexsz] = '\0';
 
-		parse_gitmodules_oids(cmd.out, &fsck_options.gitmodules_found);
+		parse_gitmodules_oids(cmd.out, &fsck_opts->gitmodules_found);
 
 		close(cmd.out);
 
@@ -1921,13 +1917,12 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 	string_list_clear(&packfile_uris, 0);
 	strvec_clear(&index_pack_args);
 
-	if (fsck_finish(&fsck_options))
+	if (fsck_finish(fsck_opts))
 		die("fsck failed");
 
 	if (negotiator)
 		negotiator->release(negotiator);
 
-	fsck_options_clear(&fsck_options);
 	oidset_clear(&common);
 	oidset_clear(&negotiation_include_oids);
 	return ref;
@@ -2151,8 +2146,25 @@ struct ref *fetch_pack(struct fetch_pack_args *args,
 	struct ref *ref_cpy;
 	struct shallow_info si;
 	struct oid_array shallows_scratch = OID_ARRAY_INIT;
+	struct strbuf fsck_msg_types = STRBUF_INIT;
+	struct fsck_options fsck_opts;
 
 	fetch_pack_setup();
+
+	fsck_options_init(&fsck_opts, the_repository,
+			  FSCK_OPTIONS_MISSING_GITMODULES);
+	if (fetch_pack_fsck_objects(the_repository, &fsck_msg_types) &&
+	    fsck_msg_types.len) {
+		/*
+		 * The message types are formatted so that they can be appended to
+		 * "--strict" and "--fsck-objects" and thus have a leading "=" that we
+		 * need to skip.
+		 */
+		if (fsck_msg_types.buf[0] != '=')
+			BUG("expected that fsck_msg_types starts with a '='");
+		fsck_set_msg_types(&fsck_opts, fsck_msg_types.buf + 1);
+	}
+
 	if (nr_sought)
 		nr_sought = remove_duplicates_in_refs(sought, nr_sought);
 
@@ -2166,11 +2178,11 @@ struct ref *fetch_pack(struct fetch_pack_args *args,
 		memset(&si, 0, sizeof(si));
 		ref_cpy = do_fetch_pack_v2(args, fd, ref, sought, nr_sought,
 					   &shallows_scratch, &si,
-					   pack_lockfiles);
+					   pack_lockfiles, &fsck_opts);
 	} else {
 		prepare_shallow_info(&si, shallow);
 		ref_cpy = do_fetch_pack(args, fd, ref, sought, nr_sought,
-					&si, pack_lockfiles);
+					&si, pack_lockfiles, &fsck_opts);
 	}
 	odb_reprepare(the_repository->objects);
 
@@ -2193,6 +2205,8 @@ struct ref *fetch_pack(struct fetch_pack_args *args,
 
 	update_shallow(args, sought, nr_sought, &si);
 cleanup:
+	strbuf_release(&fsck_msg_types);
+	fsck_options_clear(&fsck_opts);
 	clear_shallow_info(&si);
 	oid_array_clear(&shallows_scratch);
 	return ref_cpy;
diff --git a/t/t5702-protocol-v2.sh b/t/t5702-protocol-v2.sh
index e5e73eb4077..36ac62c78f8 100755
--- a/t/t5702-protocol-v2.sh
+++ b/t/t5702-protocol-v2.sh
@@ -1537,6 +1537,38 @@ test_expect_success 'packfile-uri with transfer.fsckobjects fails when .gitmodul
 	test_grep "disallowed submodule name" err
 '
 
+test_expect_success 'packfile-uri with transfer.fsckobjects honors fetch.fsck.* when .gitmodules is separate from tree' '
+	P="$HTTPD_DOCUMENT_ROOT_PATH/http_parent" &&
+	rm -rf "$P" http_child err &&
+
+	git init "$P" &&
+	git -C "$P" config "uploadpack.allowsidebandall" "true" &&
+
+	cat >"$P/.gitmodules" <<-\EOF &&
+	[submodule ".."]
+	path = include/foo
+	url = git://example.com/git/lib.git
+	EOF
+	git -C "$P" add .gitmodules &&
+	git -C "$P" commit -m x &&
+
+	configure_exclusion "$P" .gitmodules &&
+
+	sane_unset GIT_TEST_SIDEBAND_ALL &&
+	git -c protocol.version=2 -c transfer.fsckobjects=1 \
+		-c fetch.fsck.gitmodulesName=warn \
+		-c fetch.uriprotocols=http,https \
+		clone "$HTTPD_URL/smart/http_parent" http_child 2>err &&
+	test_grep "warning:.*disallowed submodule name" err &&
+
+	rm -rf http_child &&
+	git -c protocol.version=2 -c transfer.fsckobjects=1 \
+		-c fetch.fsck.gitmodulesName=ignore \
+		-c fetch.uriprotocols=http,https \
+		clone "$HTTPD_URL/smart/http_parent" http_child 2>err &&
+	test_grep ! "disallowed submodule name" err
+'
+
 test_expect_success 'packfile-uri path redacted in trace' '
 	P="$HTTPD_DOCUMENT_ROOT_PATH/http_parent" &&
 	rm -rf "$P" http_child log &&

-- 
2.98.0.rc1.299.g237ac43ce3.dirty

