Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217612;
	b=AMWYzis7VpJ/V/ZT8/5YOPvtqis6ai4ys1SvBEW+BqoFET/+3QfLio7m0+qtiP4IIMn+
	 sBu+NMCgO9k/Xnq/My6K8cLxvYZbtbKhN10IOdqWVGwD5LbPADSuA7sLFkEe9zo8mq4lO
	 GWzMQkZcq3qipmaUjxviiNgaPErmMbm3o4kCFdq0SbVv9NN6roMtM4O86UoXTW5FSYqx9
	 JiCi1G5dsKwxP5+I7nv44eqlVvzrzJ3ANMjKamjwfGSsVj8nHW8n7Ux1Xz1A4BjK0+RXq
	 Cw/Vm1JIJqDSN/YGgVUblSs7Vx80IfjhUvAyhXIEHrnsyPkMajlEXrSmG8WT2s9hi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217612;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=odxRryFXzIWPXgboC64TvAbY1XYiSS33gflo1mBPWXQ=;
	b=gZQtC5suy8dL6tNlCb+3ucp1+xYAznltMryEBi4ofNnX/6E1LPX1ZZNgmWNBcHAmWa5y
	 4IuvZXFc4WOi6cu/g+NSETBGKFW9DeS9ebKEvSfLnIxDxif26SA38VxXxEBl4YiK3b51Q
	 jlW4/NM7Manl+0EMfv5d24TQlhGpxeXuofWOYzAZI3B/k03VWri9d4K/FmOxdigYasNK8
	 rGA1OgTIDBkgMzb000ks/9GIOwMJzbq2dnJPsfaYSXqdykl3Owv+y9Eer4apZ+8HhRRoF
	 4CWra60n49ylUtx+B1RGR/gGBA3ycZyJZc3qqCBAWFH1o66PFLdRWIEdesRoQc9mQ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=XOQugfQz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=pQbBU0XK;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25882606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 13:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25882606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=XOQugfQz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=pQbBU0XK
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 70F0A7A017C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:20:11 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 08:20:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796217610;
	 x=1796304010; bh=odxRryFXzIWPXgboC64TvAbY1XYiSS33gflo1mBPWXQ=; b=
	XOQugfQz7UPBKdoaJhYyXxq3MtsA5QtidlS9Eor1GiW6QQQbXJHjWAk4BffOEiyH
	7LaytiS4bcDSf4b88zGIQ6rK+szyWuP15Q4G5WWQ55Cm9hNFTcPwwwoStApMnudJ
	TZ2AuQceb6JyFAJpMim0HFhoJHmFj3ni+ta0l0ThYqVapMXzmmkgSp8fc5OzBEgm
	LKV87Smrgvw96R5Ak7+AQX2c2QYOpDfrpuQ13cc2ig/DzTtjssHnO1CeS//Q+Pse
	hgPsIQTl330sUjbS+hfavIaWPAa0JdiahP3ZCmR8pjPIx7gdPbjpXAX/Y5v1neC4
	N7SDyF6saAx8ClwOJN9N9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796217610; x=
	1796304010; bh=odxRryFXzIWPXgboC64TvAbY1XYiSS33gflo1mBPWXQ=; b=p
	QbBU0XK4P7FrSV90YOp3XR9dXAJjyaPZWs3Kray2jkTr/tFr+863O8YfSLF+r2hL
	SdR/LLm4gy4rOMlSECFWPaQXOi8BCF3T+UkGeAvF7dg8m4F3YM6cf1tjb8G6HdKh
	ltITZ+IH2nk9HQbbCJkn6pd5l5xxiBegoGevxPEtJaGwM9H3aLV1mnIidvo6b/x1
	0hKG+hVXYV58AOkGIMSk2FpL7WLevd/MNbGHtOxX3aQ1gZUfnPY82o1DCVhrD4tB
	cxy6+ByIIsz2xzO48Yp+2hWQRCcoKfWfBQhVIbDWJjK1fW/CEuu000N785yYtwi8
	1qWbx8dXHWoXiu+sRk7zg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796217610; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:GzUMbxVuk65LXg7wrXq3ns6DN8su3u5f1lf9GdT8Rp5TGyO
	Hr9hy5lesjpLWuflNYYf0GJAQSZqh7n0dY2PBzaN13TNHphxZoeWIHn+9EZZMWYY
	UCfbICQu6GLDMQHGx4r+uhfPnlcEQDZDgxI3IhPjyb1K88zvYDpNhtWtCeyS61Q7
	Om1iKBolffXfUldBRrrUljTkyfAw7EiMWjT/nVP5s+2ZM2SCkbiODMrPPvw2tNLr
	caQw0H+vyss4q1/OO+kY5smHfHu/ubKxMM+nPxGwuInrEeIGJGEQsUBdeRzzhV1d
	pnueEfMu9Kqiw9/LE7kU0ivclxhsRiJsmKgbBUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jh+N/pO5VQEL3jYXeMOhqUZcwgKLf10DLHxQyOeQNUs=:3vtPSZeDlitmXKbs2doys0ou2uqGITQyQeYn4JvWMn0=;
X-ME-Sender: <xms:ChsQay-C28IKYnUx5AFmLzZEs4G0O8vIhl2Fhe5OU4VUe65ncsVM8w>
    <xme:ChsQa5to71ZUs3iIlHaz5zfLHLIjnM5O_-2rmSSu7eaRxE5cizxiiuvgxpcBTRsyz
    I2yWN1zP2PRzeAjmg0kTe4SbF8u9TblctR-fpbN0eWHG_drTQ1If2s>
X-ME-Received: <xmr:ChsQa9DZuGKuIXkg1U71tzN4KBTA_72pnkhxdQDOeAH7ErjK9kULWg>
X-ME-Proxy-Cause: dmFkZTFk20EDMwO+LWyt9wB117u8+IEPMcbwz4V5yjPKZkfNbDONfz5BIjSuj2VIBN/9Cm
    Hilvjf1NHjriqObwsUSFv2KYEhYeC1y6hJt4dd0IE0wuioHqJh2oCTxWn8J8ZINHvBJEla
    nxI/TLirJ/6+V5C/LoDlCzo4QPFoWVrvrpw5uhavk+88gMQeBpU6sHQI9AznT2rpjgGpZJ
    iiIoamdItW+edgMxak22BIX8Bn8iYz/iEL1ldeIwL/GIbS/a9NsKIIZySF2VpgSBJ7lOKR
    ADYWtk7UNe6b133YzzkHEik+xLOUS3Q1w9lcfcK/19DJpRtOt6P7F7mYwNvSzqWPZOzhYG
    /UKzXbBkQAMXDaobzVpdXpzYiqtki+g6EiMkaOdtIMgz/rc/qj28MBsfYgGmDEeTv46fX5
    JB0Yx4ycKpqPF7jM/lSAwFE5MOokcSaaN1Xi1Cr8PfdzXrVDCtjibBl2HthFU2wZJeDrqi
    GZk2fDKcnTQMNiQZSvkk32ltc+PBLQlIpB00MfZbaLKM4htKB7ztmxhUMYK69y97urcmnm
    9QfvsewSayh7qXEM60sygzfNkIJIle/vlGKGF+WeQvpct7GqJL0rb0kxtGfKZeGbgns2WS
    z9j1n1u1XIfsNagaWfZBD9Y+k6k4ykTY0vBayBaN8VkFiY3X5OyGaEuWYrRA
X-ME-Proxy: <xmx:ChsQa5WrRSHlTAoyw4BUQGOXjkyMLNLVyX0Yg4Xxhi3ebCjg3IBSLQ>
    <xmx:ChsQazAib9OBO4UcDkwwIM9BRgcabk2EmUjE5qjPjbCmBBW0eIGYzA>
    <xmx:ChsQa0_83lGyO0iJC65QrDCE0kHmW81HfsG3A2ZMzSrLzHVltwx8_g>
    <xmx:ChsQayF7X9W2OP3CDRVMCkoRnLEAqdtCzCUhFsw8-iISVr7XuFI_TQ>
    <xmx:ChsQa_QnJ59s6RH9MO_1AaF4rIluXsp-KSvP5PShy-su8Vkex7bPqSys>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 08:20:09 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c5a9ef6b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 13:20:09 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 14:19:40 +0100
Subject: [PATCH v2 5/7] packfile: introduce function to free a packfile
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
Message-Id: <20261202-pks-packfile-global-statistics-v2-5-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

We have a bunch of callsites that want to free a packfile, which
requires them to first close it followed by a call to free(3p). This
feels rather leaky as an abstraction.

Introduce `packfile_free()` to handle this properly. This function will
also be extended in a subsequent patch to maintain a list of all packs.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/index-pack.c | 10 +---------
 commit-graph.c       |  6 ++----
 connected.c          |  5 +----
 http-walker.c        |  6 ++----
 http.c               |  2 +-
 midx-write.c         |  8 ++------
 odb/source-packed.c  |  2 +-
 packfile.c           | 12 ++++++++++--
 packfile.h           |  1 +
 9 files changed, 21 insertions(+), 31 deletions(-)

diff --git a/builtin/index-pack.c b/builtin/index-pack.c
index 71048a5a8af..663375fbb36 100644
--- a/builtin/index-pack.c
+++ b/builtin/index-pack.c
@@ -1755,15 +1755,7 @@ static void read_idx_option(struct pack_idx_option *opts, const char *pack_name)
 	if (opts->version == 2)
 		read_v2_anomalous_offsets(p, opts);
 
-	/*
-	 * Get rid of the idx file as we do not need it anymore.
-	 * NEEDSWORK: extract this bit from free_pack_by_name() in
-	 * object-file.c, perhaps?  It shouldn't matter very much as we
-	 * know we haven't installed this pack (hence we never have
-	 * read anything from it).
-	 */
-	packfile_close_index(p);
-	free(p);
+	packfile_free(p);
 }
 
 static void show_pack_info(int stat_only)
diff --git a/commit-graph.c b/commit-graph.c
index c3b04e8c1f4..03df5fb7c1f 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -1958,14 +1958,12 @@ static int fill_oids_from_packs(struct write_commit_graph_context *ctx,
 		}
 		if (packfile_open_index(p)) {
 			ret = error(_("error opening index for %s"), pack_indexes->items[i].string);
-			packfile_close(p);
-			free(p);
+			packfile_free(p);
 			goto cleanup;
 		}
 		for_each_object_in_pack(p, add_packed_commits, ctx,
 					ODB_FOR_EACH_OBJECT_PACK_ORDER);
-		packfile_close(p);
-		free(p);
+		packfile_free(p);
 	}
 
 cleanup:
diff --git a/connected.c b/connected.c
index fbacff734b6..b42c1ab453c 100644
--- a/connected.c
+++ b/connected.c
@@ -238,9 +238,6 @@ int check_connected(struct repository *repo,
 		err = error_errno(_("failed to close rev-list's stdin"));
 
 	sigchain_pop(SIGPIPE);
-	if (new_pack) {
-		packfile_close(new_pack);
-		free(new_pack);
-	}
+	packfile_free(new_pack);
 	return finish_command(&rev_list) || err;
 }
diff --git a/http-walker.c b/http-walker.c
index de43d9cf673..616a5fd234d 100644
--- a/http-walker.c
+++ b/http-walker.c
@@ -587,10 +587,8 @@ static void cleanup(struct walker *walker)
 
 			alt_next = alt->next;
 
-			for (e = alt->packs.head; e; e = e->next) {
-				packfile_close(e->pack);
-				free(e->pack);
-			}
+			for (e = alt->packs.head; e; e = e->next)
+				packfile_free(e->pack);
 			packfile_list_clear(&alt->packs);
 
 			free(alt->base);
diff --git a/http.c b/http.c
index e86bebdffb2..d518683e15e 100644
--- a/http.c
+++ b/http.c
@@ -2661,7 +2661,7 @@ static int fetch_and_setup_pack_index(struct packfile_list *packs,
 	packfile_close_index(new_pack);
 	free(tmp_idx);
 	if (ret) {
-		free(new_pack);
+		packfile_free(new_pack);
 		return -1;
 	}
 
diff --git a/midx-write.c b/midx-write.c
index d5be4e40843..715d50e4d6b 100644
--- a/midx-write.c
+++ b/midx-write.c
@@ -182,8 +182,7 @@ static void add_pack_to_midx(const char *full_path, size_t full_path_len,
 		if (packfile_open_index(p)) {
 			warning(_("failed to open pack-index '%s'"),
 				full_path);
-			packfile_close(p);
-			free(p);
+			packfile_free(p);
 			return;
 		}
 
@@ -1827,10 +1826,7 @@ static int write_midx_internal(struct write_midx_opts *opts)
 
 cleanup:
 	for (size_t i = 0; i < ctx.nr; i++) {
-		if (ctx.info[i].p) {
-			packfile_close(ctx.info[i].p);
-			free(ctx.info[i].p);
-		}
+		packfile_free(ctx.info[i].p);
 		free(ctx.info[i].pack_name);
 	}
 
diff --git a/odb/source-packed.c b/odb/source-packed.c
index 87e2dcdf52e..866b4e890b6 100644
--- a/odb/source-packed.c
+++ b/odb/source-packed.c
@@ -862,7 +862,7 @@ static void odb_source_packed_free(struct odb_source *source)
 
 	odb_source_close(source);
 	for (struct packfile_list_entry *e = packed->packs.head; e; e = e->next)
-		free(e->pack);
+		packfile_free(e->pack);
 	packfile_list_clear(&packed->packs);
 
 	strmap_clear(&packed->packs_by_path, 0);
diff --git a/packfile.c b/packfile.c
index accfd230670..142dc448551 100644
--- a/packfile.c
+++ b/packfile.c
@@ -217,7 +217,7 @@ struct packed_git *parse_pack_index(struct repository *r, unsigned char *sha1,
 	free(path);
 	hashcpy(p->hash, sha1, p->repo->hash_algo);
 	if (check_packed_git_idx(idx_path, p)) {
-		free(p);
+		packfile_free(p);
 		return NULL;
 	}
 
@@ -737,7 +737,7 @@ struct packed_git *packfile_from_idx(struct repository *r, const char *path,
 
 	xsnprintf(p->pack_name + path_len, alloc - path_len, ".pack");
 	if (stat(p->pack_name, &st) || !S_ISREG(st.st_mode)) {
-		free(p);
+		packfile_free(p);
 		return NULL;
 	}
 
@@ -757,6 +757,14 @@ struct packed_git *packfile_from_idx(struct repository *r, const char *path,
 	return p;
 }
 
+void packfile_free(struct packed_git *p)
+{
+	if (!p)
+		return;
+	packfile_close(p);
+	free(p);
+}
+
 void packfile_store_add_pack(struct odb_source_packed *store,
 			     struct packed_git *pack)
 {
diff --git a/packfile.h b/packfile.h
index 95e91e48864..c6bf26aefd0 100644
--- a/packfile.h
+++ b/packfile.h
@@ -221,6 +221,7 @@ uint32_t get_pack_fanout(struct packed_git *p, uint32_t value);
 
 struct packed_git *packfile_from_idx(struct repository *r, const char *path,
 				     size_t path_len, int local);
+void packfile_free(struct packed_git *p);
 
 /*
  * mmap the index file for the specified packfile (if it is not

-- 
2.98.0.rc0.245.g55e557da3a.dirty

