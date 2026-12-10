Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900223;
	b=JQZ/CU3D6/DTbe92ELYYvE3ys2ZUaFELPxu6LKx0QVVDuSwn5c28cx9x75rIzu75embV
	 6VN2VaZrsdYtNUa3UZFPdIXAcmFFrMpurL0P9VwWxvfgmexPM2A1aC4LkO/tpJY9u/bPT
	 MSVqR7B3MGRtlCQRzS7AjjY/4fh6QsG+iW6ah4+IO2qTRtxHfW49OfbgCIa+tE8Xo2Shz
	 9JN6XRpFPOXouJhey4vEmKFGImMiu3SwIN0oySXEOlfcNxIFzok1hsgT18TUw5H7sgbNN
	 npF7zSKlrHtoiZxYYoIxqpYRUW09mNWukaI4UCpXiDeowDG4jw+dBEWA/15z5MYP/mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900223;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=24lqmtzWP0UHz9ighDXX8V8HWmjvRh4Y6yYtxwr07Sg=;
	b=Fj3YqKb8gprDo5BORAuO7MLnZGLZ+9sA7jPzrR0KPf5/eroajRqP1hUUIu4VlcacbldJ
	 K8JvZIA6EIp8alJTFXpOR/ABCzBOf3NI4TqwVfDZJWh97wrWOiwf4ItrLO8Aez850d13y
	 DNqcy08axbEqvPZ5SwxJAr6PXRJ1wDC+CkNqjlrtHu1CbThqqeRIvRMUIR30ix4j+ZG9c
	 atZ2mDeIE/PICsNvSss1xULAotczvDAwSNUHNFTrH6IfhzdwMKdXTBb6z57EsB1tMA5mc
	 YYuEz4ekwBzcy81yP9r7HVisqLBbbFKt/aKZDheRI2JTvD3VsJ1AwUTcyV3RzrEv1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EPlHFHwf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nak7WUsX;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E034606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E034606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EPlHFHwf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nak7WUsX
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id DEEF7EC01C7
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:57:01 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 05:57:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900221;
	 x=1796986621; bh=24lqmtzWP0UHz9ighDXX8V8HWmjvRh4Y6yYtxwr07Sg=; b=
	EPlHFHwf55KarDz0K8Mi+WfCbCkFBF2/Ven21mRydWSV6rNJTi7L8kzGRUSWicNL
	km2VhUrP2VbQyWYDwWxBxLmGVYpGQ5V19oQe6//7pQchuJfdMheiexhc5I7q7jfL
	LJEi7Bnvw4LE4cPWhHFtK8DsMqHHqQd/JJifVp3ebSVEHOZAD2KQDI5SCmk/vvGC
	Jzam1aRsttifHMFPyC9IEfcrGasfBpGd8czA10gLfDF/GuiP3Gus7608QWuAAiLi
	yihiQcZeIh07wL8MAdjX4aoJ7GBVjslP3rXtW3wDSbuwkuISPti8iqlJZW5CYo0T
	NREIVjNQmzC6dtkU6V0rag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900221; x=
	1796986621; bh=24lqmtzWP0UHz9ighDXX8V8HWmjvRh4Y6yYtxwr07Sg=; b=N
	ak7WUsXuybTzxi+2E1HszIC7UURfPDbfYjjV9YLHanjjZ/B9CGoZcbtIGsNHHgd/
	dqec/cXjKi0JeqPSFAqdt4xYEN3Z6Ma03IkYU4X5lXDwAOoz6l8FSB8myroq1EJ6
	Sq5IZTdYRo7L3igyKpzbi3lcfs28gUaqD5hnzrxKE370r0mhOj4rgBDzjn83y7B+
	PovKPKec9uCXMfS1NoOpUyRpHF6twBV2jNho83HPtG29nkNGwKRVeKcOmxxMgLxw
	8xcHAk6qZ/FpjX7gxsnnePxXig+Z7pKu8c8tJ/wqlyHf17uMtiBxmcFrV+525PHG
	xh+ALBYwZfxKruHgneHfA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900221; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:d3YbaofyfOqAbIV28crE3u+JEDpLYoc/1H/MvR9lFe65tER
	04pnalcgyuRIjT56+6wjKmxY6tMGaGUaz37I4zYBKd7DByjm3p/f08wCbs+rDEUH
	wnSrsCf9iuBEtwiRRzTjQLlul3eZ7FYbgUxP0kb/9RYIj28tf22kIQ0Bi5pDuJmY
	3lKQ9lKIm429DgcpLswzQj4WOZnAs8x4r+dQBoA10l0XRx6R4mK3Ye87HrLJarz4
	MbVLsVhOl/0+jBtDkDud8AIimrxF0fC8y7aV2CEjHdSERNWqYORzzQ01QWUgYye4
	ZqfxlRP8vNhkJC2BWzE5csGsC7LPqoXxnCz6EJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uQTMO7L0RNotmwNy0ccCexEftD9ujSKzW1EueesFhxk=:/r67KvNFevc3rcbuuU0t2yrELCw05F0t9q1pBDyjuj0=;
X-ME-Sender: <xms:fYUaa7XAhYeJOfHMPrk7Px_lUBYf_RDQ1ZM4TUXIkAOhszkIF3MFlQ>
    <xme:fYUaa5lKhVTSLvHxE8FD47XfgTbOIw-dgSHKia-jg05l1tGkYJJz_FTE2zb-y7bM1
    JWWcc7Xd8uJtkksgC9cxkp3mmmq_QzgQBrLBkMLSKDmGFW_obrIdNU>
X-ME-Received: <xmr:fYUaa1AvG2UA4bGejjB3WrjWe0PETiMPjSzhuspy1MqjWfA2zx6nr-F7W_laC77HLiF8ow>
X-ME-Proxy-Cause: dmFkZTGMzUQ4EgtOhAOXmJSofyiCw4ulYukgkaLGOyUZjcjVQ86r9YitlDw2Gu5x7orvz9
    PTbGqOc68ROmSMQaY6Tq/95IK/gQqxrLLU6jkaCxQDvXTU2i6cqXtArqr4NnlqRZup+dbD
    niuOVuOtNr0raAoW22BDYbOabzaZMQT2IZpI3P9bF4BU80ioFE6AbRLL656RXYmJeoziiM
    g06m07EPs0JD8g6ENrLpwb0Gl77Bt0Rc2qt5bNgSDY1HifY3RbleDEikBV2xympzA79Dzs
    Z5qcKPb66ZSkwb6n3eHGoK1tLxhkoW+y+b9v7tE+RstEnV9FZwPQBRWv+DwdVnE6zOoAHi
    LOtweDvZi7Tw56uYdB8ppC2i57oMyrxMUJoO10zCpnoaDfbJc/0ii1Uj17kiY4HL2GANEp
    t95pZF2cJMmXh3J35xzto8URc+uRw72r15FdWcvBQ9CTwedhia84TxW1tEqQu7YeyVq2k9
    DY0pjsCAqMd2NakhHWPtamCDDFiiBnsQ7TXBHxzleQ1TCSpCjxnibxi0CoEzLNkOARERBW
    SWmFDRSCruhl4XdUkA+1sqkQw47ISlCuQLeO7iDbjarVjTEWckXArHkuCu2DrczqVR+clW
    Jw0JeQ6+WVO/+RDOJerQUK5jf0QWxsproAVwy5sRT41qn1jJX1BRfo4605yw
X-ME-Proxy: <xmx:fYUaaxdOr55pvua-nbn3f4ExxsVvJay5avBsVPGs4c-98ncIfm6HWw>
    <xmx:fYUaa4Jnx-n9e4Q0c1kx96LMwevAiiaF3iSveVGkxRcpGMqE3fW77A>
    <xmx:fYUaa8fJVXaUMlCv35nQIMmHhC6rBrOx42RZna35iU4gzZqFn6dpxQ>
    <xmx:fYUaa31m2ObZ0FwPKl-meBX_8Y-ZJHgEXz6zC2vvvtmpUlPkS-H98A>
    <xmx:fYUaawH_XiUIQ9aXPvLadqpYCjYFqG70BZ3NlnL0ot7vrWGNoFAX7tRZ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:57:01 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8979c7f4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:57:00 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 10 Dec 2026 11:56:23 +0100
Subject: [PATCH v2 6/7] fetch-pack: respect fsck config for deferred checks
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
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-6-d6e98cb12fbb@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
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
index 0ab79d176d2..180984d7496 100644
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
2.98.0.rc0.336.g4424ad2c13.dirty

