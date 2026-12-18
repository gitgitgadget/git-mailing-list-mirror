Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582875;
	b=ZnDxZ84J2SRP6DR6H1kP1LzquDzUA1w4s7AdEAGz+6GLhRDDOs/pIyeuzMkgL3vDdrJE
	 QytBlOSdApptXdiGVnxZcooo3qmJb70lYteOBiD6H5Dg2p5kI+vyqOnHxNHdA2WBtFH03
	 Aq7Hys2wKX8SuEW8+4sc75hDOIChxzzppvZun9GWG1mR0T/HBLopr+6Jt3kJZHroQJlD7
	 XP1Yc4pF+BH+UqpJntRXDU6/A2P8IEMS1WjexkfV/UBH7quNEYyljXv97z0Voiraxlzrc
	 IBwDh4aHrdHJnT6rTUMuEdTFAwbmAVj9g0u+9O+FpIFXT3K4wJoi3321v+KPfAVKihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582875;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=GJGZj3Nuq7xl7gerJ9KvelqjylRgeRd4EaoLUqbQCjg=;
	b=US3SbP/Q2GUnB6C24YpjguSZsuULLCOhHKYCmEdiFJMFKNeGDCGWMY19AEHCRrrPPTVZ
	 U+T1YofWrDC3ghJ6hmRTdNIxocTob0Vb42ZW0kF1ATns9Mv5Er8E8FAMwKtqvZwBOSO29
	 OvFhGTNJOn1qznWNC+lbcu5L89aBRR1/VBAW9GbhM2b7h3avltY8hml7/BU9kyOGF9Zc3
	 /nQ4idbtA6yhzUWnbuBN8bGkGyaIzwsPKY6VtDqD7+df00tvZR8YW3leLhYwNIl8lFSqP
	 l1jSE4qw5TTMTBTlbj37hzN7+AzCi6rGqqdoI0WSPzaNshaoHpRLj4B4KzW5wEzOD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JWZPc21P;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QsfstHCJ;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85402606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85402606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JWZPc21P;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QsfstHCJ
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B36CB1400208
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:34:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 18 Dec 2026 03:34:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582873;
	 x=1797669273; bh=GJGZj3Nuq7xl7gerJ9KvelqjylRgeRd4EaoLUqbQCjg=; b=
	JWZPc21PWBPBVK9WZ0OAlzL7LoafghLAUyQySSOehqmxBv3DlLHptZ+ejlfEaSHm
	1tKwIK6oD7ndEi2H8n9FuCotQggSbKCnKIty9+EydLtqXG54n4lq9Ufe2r97fKEJ
	A9IZfVL3741QzPVpgyaCV7wQRiv0I969rYR9mIl+KYOAU0fIqoM2piQVqZuZUqic
	1xFnzKE41Xtt1643hnSX4zD3TqnDzkCIYtraEhKc/LLSDmRZeHRl1ybMbXWG84I0
	4Qprunb1kKjn0+WmNzxsiZtAibmcy3cPDVtAX6ZRAbt20Pq5fqw2VxFqjesovujZ
	nczBHTeHr8APLR8KrKSFxQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582873; x=
	1797669273; bh=GJGZj3Nuq7xl7gerJ9KvelqjylRgeRd4EaoLUqbQCjg=; b=Q
	sfstHCJuSO6uDWD+4yLKcRv+2CRIIRLv8lC1c1z6IvRQ8wyATMumYUWwOxZ/UZfs
	5IQVEy47Qi9Y3YKgx/AfY39/TlxSfk5Pf8vLtbetOUePGPFitESzxHV4FtDOBD1v
	rjbIcjfZUbJ+/P66FaDeWaiVWIORlaw1K0pT3S6YTN15sFMy2aCeR4ivfkYELn8J
	Fn7lJyEEieDY724+97wNjINkdtU/FhmT9+xFsJOWVIhrpIP//Cy3lhhugDCqylYI
	iRaZsHcUooAtHIp4BVatriUl7ztKrDdAmpjyE/STPAtzqiqPPxGSvXh2nx0a9xGj
	QMHUWqIpWLItEz1z8EdeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582873; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jLJ/MrzAXxWpiwouulE0hrSzoJX/oSCQ9uA7rr71H/do3KC
	opx2GNygsBidi1uRxsObYKelkkcUUhFHf5sUu4fgRj8K5fC7zgghYn3e46RkAe/r
	pAujBBo1BEhD0Oe6TSHNYoXgwqaAEIX4GdgQF6SK9Zhu7stUc5XZ14ErrNK1CDPv
	E+/i4PJhhodbORCMJA3xdyWrZW6Vm7nOoELk5kxmcxyQyJdaftmHyUzbOcTlkFLA
	2k3NzWYdqXyEOJGAlV/WC8WcEZf78+byh97HGsrK9KXUM2svVfZcOkSozLQxFoDl
	9lXITuUZImYBsz8tBv7ndePW9o7V5PT0W3ZynsQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:r5cgL+Bh4FMddW7ZOt2leWiX1aODyrPZGQ7unUH3sow=:Jjn2W2fBPj86tkf/cXUsgm2VnADRRv85PyOAoME9RB0=;
X-ME-Sender: <xms:GfAka2cIPQOKgvpMLTDgWQVdTYeiMb4Pn_-zPCdFNgMz6tQdKDmgAA>
    <xme:GfAka3Peq6rp-QtIPhLtzk1H_itipO3_Gb24zBEFN8f12D3PcKhPYV1ZkFwG8ktML
    RcQ5oU26WBd3ubGrshCjJXhY0Tt7cDTtPxjDQib9CobjKUpGzUKJw>
X-ME-Received: <xmr:GfAka8gW907kcLcl5LHDt-9klTHQgUUpgUujdmKeyFRQqZRO7LPfMqYqBOEU7oqkzwhXOA>
X-ME-Proxy-Cause: dmFkZTFTJi6F3pF5GUrK8/71yMgg7a8ZSbQRc+66xR+ytk94o8YbUr8P4S0FJqAam01Cii
    M+1wtpTjRABsiUztbMyPLqgMN+bI0gvhSdIhgIdCcUTHvVxG/3/xknHTuo+DtBZUlCIVVp
    8/yeFfsCjG0HiWuEg6RPvVnwiu2JBzDM3Fv2FnXpPKHhJsvWOQqyj8iDDKHmsRoMfQnFiZ
    rkft9TCy8FAHOjlFDh6ksZ49J0RHXyqLz7t4yZqSrcbIYzzvmxQZ8HIqaVHKfzI7YJLrHL
    L56vuBmYakn6vQhnkl4Y6Tt+KLE0Kvq+5p5135zHYbOR+AP3hr7yZ0CvI0e73MYrs3Z4ZY
    C4iNJ7BvXsWNwdqysCnQqOyEfIbGKzIgoXhJK1y6J0totL2pn9tFNxkrjH3+2YNrU0FxFi
    WZi1MGz7hbixcVsD8ifKMUsf7wn1Z+AwYlyF1QU1BZr4tDSFInu77pi+yi/wa0qHpazuc0
    0TFvNoROZ8UpYNYeGfE8SxTzBOOj/dt1yReTWWUP4PQ9RHXMMNfpnCwlR/hZ6fSrUKVcKC
    KWvLkDQv4vg/33cNLSii1dw1vpeJxtvz5JO3fkWRAVXryz1GVkpBNWzGORQacVFGP/zT5f
    u9IUroXoQNXnSY2lQzX5jyd9j3RMekyxDIy/uTTKNPOw2wh9Xd4mAcD+pHLg
X-ME-Proxy: <xmx:GfAkay1xLOcsDxeHtjr-62PfL4ZxHIuw1WgvLQTZhRNLQs04R4hVlQ>
    <xmx:GfAka-jTV2RIVMZncFjAYNdfNp4rPl63tk1zcuddVE8_UCWhUSO76Q>
    <xmx:GfAka6f3PXqgYKPke7PuvccsghEcdSjNSL-3YK7fweL0WFxz4Qx2RQ>
    <xmx:GfAka5mPwWBuBsl28l-3q5-M0A4rjjDmZ9Y2fILdj7mAq2k8DO2lkw>
    <xmx:GfAka6zz2dda3oiqvDf9E2CsI3k3Go0dq661RokjbrCiGB3oYrR2CLM9>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:34:32 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 77cc2ee5 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:34:31 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 18 Dec 2026 09:34:07 +0100
Subject: [PATCH v3 5/7] packfile: introduce function to free a packfile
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
Message-Id: <20261218-pks-packfile-global-statistics-v3-5-73a9df1f9d33@pks.im>
References: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
In-Reply-To: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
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
2.98.0.rc2.307.g244b56dba8.dirty

