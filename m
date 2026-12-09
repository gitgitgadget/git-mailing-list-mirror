Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810385;
	b=1mqvjeq8bSWJVAA22WiShpUUM9PIGkOOXlSK+LRh0eOzkl7CKdQPSAZoI43oU4IQ21nF
	 9Ssry+5/pX0lZ1mNxZO158COXiwW5Fr9h/nOMijbZplU1GyvDOeH57pcAuxnpOQ5OX0hd
	 qVmmvAZE9qtwKoZqazCnX/G1Ot3/oxOc0fT8r2hDyr9IlnYkVO94TclhK+xf6GBrEmkwU
	 sQzrQ4NKqtB11I89QIO7uJpkuYTktJ0eOPkveSi+HrSMZzG3Cm1oa1A1KpBjo+ELryW3w
	 2ZkL/RSFJJ9CEnnnDngFliDOHHO6aRyf+gd3sSFPruFe3Ng7Lh6Oah6EQdu835WWQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810385;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=b25npFtWgGW5jL/VBQ5Ng5F3QHn16Sjc5INTjYd59Jk=;
	b=0imLkcT/aKhU/W0BZKNHKDFYt4R7qRlJF9D82+mJ02ERPgLxAPxpJnxcAdAHfy5f1Ha+
	 QU3SGmpzMKp6OMOxtbpS5iMaCFbfhCDdqHNUXjhGFgE3IxePcm1D5hT/1joNO6KkMYBsR
	 m0RcC+U5mZyFZoM8boUW3j087LBw6oIzE26A66JSmaPylCqm+QeqG12dVO31W7QZxpBio
	 p9IlkLqU+3geA1l6x/I8BkroiXzycs9Vp+FDF19+X0rr4OPmPNAjV860NAbKm4GyuygR/
	 SwVzNHfM9618KwEU41fzPjZjQicYK8g50H3yB7hSEvFBftz3yaQ32aLfhSEU4SCW2wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=QpWFP8nb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sFMng1uq;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08736606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08736606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=QpWFP8nb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sFMng1uq
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5B54A7A02B6
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:59:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 04:59:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796810384;
	 x=1796896784; bh=b25npFtWgGW5jL/VBQ5Ng5F3QHn16Sjc5INTjYd59Jk=; b=
	QpWFP8nb2deudLvLJNI8m2BKPO4H7/Y3KZIR0At2CYcbFg1jftYrKIcz6GJrHNAZ
	0Ret/bZb6f4bt38+zhZP94Y3BqkUxPfYEBym2+EBoXRbnTjwK4M2AJceynPJpD6J
	VL+e/bNIac4CxldWQGKMWo830nEq5Rma350QfhRzqbizuHqwm8PrW2MPfMdMT7SY
	hCBgK4CfcXtzxXQ5/lgQRd8VcPfS+XFD+9x19LUGxtvDFcM4WfKyYCFvYdKiELzu
	tJBWtZeCquTwHhb+SoP97Vkfobsv9hwH7Zf/wwQE7P+qngT25/GkHeHNXtEBveJA
	TXqXp6URdBETjN9VLaEkXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796810384; x=
	1796896784; bh=b25npFtWgGW5jL/VBQ5Ng5F3QHn16Sjc5INTjYd59Jk=; b=s
	FMng1uqP0CvM8jdbIXliTh/0HgHbBZKiyy8KBy+yJn8d4wNQ6EEgLaCFThct84ys
	3VPV5e6Ddg71m8bojXGM9t1iyc06rj8Jlk/XcGHM7pcgGkKDpuN4Kbqn00kp2hmL
	tmKER86zkxmMLssuSOp9moXh1sTgiBL/hfCkWEw0cVIbKWrACJAKeMZdNc1n+WS3
	cTc2NvBqWj/TUROTl/1tSEmfb1WFrNmQVvdl+Jtunp2hbgBJofC7SCUBKyF0bl8M
	g0k1EI+3UgoGrsHgj5YWF6S0PyadMs/GZ4GXHJx66GUfVg4WmmZtGHqiJC1WUVwj
	Y61TT7Futmq61KGORCkfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796810384; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MaeBQ1+mtSnkVBKTDsxdipAYqsZUCaP8sM1ppbX5Gems9L3
	IbUgd4zCLpntDAgD4N8M2Z0Pqonby2pyE4A8fMHSROVTXL6uhcIqBFlceIk4WLok
	NjkpcOAKd944VLfat1Gb2EKhs9YquIK7wPk9UUzp814S+y5aBgwb+3DHJyFQ0TX7
	1Jz6FdSHD5A1AkuStMkrieSwa/o8SMmC3x0D/xLVYWLJvV36jClHRyQ5ZYfce6oz
	GnbMqZcImJ+rShKvBAMgkZ88/pJCssDOc5x9NQxBtfGL98n8DshSWz3sdtKWqtTJ
	WKIoNu1rgHd4oL1H4SFAkQ6Xbvl+gMkMQJe/r9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UBHVKXVF+dmCxBK6wmX0w25azlS+sidWG1zakKfjWJY=:EI7bYVfuebGA5iwWiupMi9KTsqdxDkG1PcsXuc6MwXY=;
X-ME-Sender: <xms:kCYZawWOlczujkEeQ_FYeq0cv7IUCDV9CWKhM6VtWGIMotom-nfZmg>
    <xme:kCYZa7gKgmIUMs_KrW5WDyI1RKZHHCrgPflTwYVoK1CFY5o32Im2mx2ACBBs9l-__
    Fp_3GPmLCdouSZxZsEAaJL1LsWFfRU50HXr5jJTAK7EwVB0aEmROXcX>
X-ME-Received: <xmr:kCYZa6BLwrRWFsUGxBVXu43_tABePPDVKl_9QWsYTQfDHIL29TFNBZwfKfhDtw6qYnWagw>
X-ME-Proxy-Cause: dmFkZTFFWS28sLMVrYgJiKNk8vb6/GherVJtWNH71BvesDZ0MiPbwms3jauZu9bs/695SJ
    A7DtQK/j/lPXqDnrgBykkdCEo7iKAFVVNQdkJpw29+wxz88Ome5Rzfr2Mfj4zeUB6QinBw
    fQAW62lbuuQagpvhX58GVNsozVN5b41Qmh1vtDVtQj9Gnu7/7Fs39q6VToBXUbNXGq2Iie
    HRBv8TQ+pPO1c8EHb5KX1J5H9VEaj9TkyCbnNGcoMPdlUrAtT/1OqOuFj3qc1SPpiuDG6F
    5S2KaN66ZL6fbIXK7TGRpC9MqD3XB56jyvE+CVmVPwAVe+/0oT3F/mi4nvd6nqMbM1DkP+
    IL1QkS6U7sRpNKG6ok8dCbdCfKT4ZmroH9rRPcUIHWeiQhjpIZhe6ChXLdTRND7uaYW99W
    9wZrENeujpr/7wIWWYrKQYfkA8t1WZuDE3mXBEF68pOOyJezdC/V1+v8fRW6atyXdcylpk
    WSRtjWHUWweugMsHxti8owpucV6LUSokhykYPlT8EakTZ2J7NiwN8vnF2nDVbsOfmnj1bE
    Aovk6mC7VdV0R8FD103z+nYJHzHkba6cxM/hvOelJl8gH153h9cbxokG8V3H4lHUsGhvO2
    Q1g4uwjZKLHPV/DNIvkJykPg8U4+ZFC5Z3is1gD2mAl779joqq96yTVkL8eg
X-ME-Proxy: <xmx:kCYZa0d0oWbaUl0gUcFpEr2GpYSeFxEgVT7su6u2lDcODDaxqXs5Vg>
    <xmx:kCYZa6dBzyW25S174EhDVbDjXY8AbBgFZTdOtxb7I6iTgvR3iz9STw>
    <xmx:kCYZawjr2We5HS9LgPEHtCIJkSLUE23BLxJvMNZ_Sy_UPkrujArodQ>
    <xmx:kCYZa-RLUasis8ut4mCqAGh_GzdsfVuTGNMX5YSY2FYXB3Cibit_FA>
    <xmx:kCYZa3ljBwT2vbmxbPdZyaHhr-bNgQ-elcXIJthkCYlfV1vdLpj8Ke23>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Wed, 9 Dec 2026 04:59:43 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id df5d1728 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Wed, 9 Dec 2026 09:59:42 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 10:59:31 +0100
Subject: [PATCH 2/2] fetch-pack: respect fsck config for deferred checks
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
Message-Id: <20261209-pks-fetch-pack-honor-fsck-v1-2-9d88085ccf7a@pks.im>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
In-Reply-To: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
To: git@vger.kernel.org
Cc: 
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
 fetch-pack.c           | 21 +++++++++++++++++++--
 t/t5702-protocol-v2.sh | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index a91fafb85c7..993db850469 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1130,6 +1130,23 @@ static int cmp_ref_by_name(const void *a_, const void *b_)
 	return strcmp(a->name, b->name);
 }
 
+static void fetch_pack_init_fsck_options(struct fsck_options *options)
+{
+	fsck_options_init(options, the_repository,
+			  FSCK_OPTIONS_MISSING_GITMODULES);
+
+	/*
+	 * The message types are formatted so that they can be appended to
+	 * "--strict" and "--fsck-objects" and thus have a leading "=" that we
+	 * need to skip.
+	 */
+	if (fetch_pack_fsck_objects() && fsck_msg_types.len) {
+		if (fsck_msg_types.buf[0] != '=')
+			BUG("expected that fsck_msg_types starts with a '='");
+		fsck_set_msg_types(options, fsck_msg_types.buf + 1);
+	}
+}
+
 static struct ref *do_fetch_pack(struct fetch_pack_args *args,
 				 int fd[2],
 				 const struct ref *orig_ref,
@@ -1264,7 +1281,7 @@ static struct ref *do_fetch_pack(struct fetch_pack_args *args,
 	} else
 		alternate_shallow_file = NULL;
 
-	fsck_options_init(&fsck_options, the_repository, FSCK_OPTIONS_MISSING_GITMODULES);
+	fetch_pack_init_fsck_options(&fsck_options);
 	if (get_pack(args, fd, pack_lockfiles, NULL, sought, nr_sought,
 		     &fsck_options.gitmodules_found))
 		die(_("git fetch-pack: fetch failed."));
@@ -1697,7 +1714,7 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 	struct strvec index_pack_args = STRVEC_INIT;
 	const char *promisor_remote_config;
 
-	fsck_options_init(&fsck_options, the_repository, FSCK_OPTIONS_MISSING_GITMODULES);
+	fetch_pack_init_fsck_options(&fsck_options);
 
 	if (server_feature_v2("promisor-remote", &promisor_remote_config))
 		promisor_remote_reply(promisor_remote_config, NULL);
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

