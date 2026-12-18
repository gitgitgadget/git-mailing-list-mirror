Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582877;
	b=WkPdP3R+v14WI5U9x/pZqNWmCogzVh/hgXbXdIcNJwB/URi/AIA4xOJXYnULs0qP8qyR
	 mbkFkld5OHsHPOoQEHy+dYfVmliCAqjBne31lhuFyGYhmYje/Zmv7hS6mtMoJY3959pEm
	 3Vv1o/my1l9PyPsOml2gdNIQFJkAoAiIawtZ+emYa0cRQA+4GpLaN57tPhtsZUSSwgP47
	 fvhhMH/5e6RelGlHki/QommnYOJWab7IRTnE6oMrzw27+a/Pdv79/dDT0AyWTaMMCkMFW
	 04IgzvRGuwj0gC4lV6HRrF8iyTpaEaKomZi/4s6+JO53vp/3V/DAU3lBLli4hlFOZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582877;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=S8Ocy8a9uhYRaK3LPgTU1tyfARf1oTmZCkLL8n+cPtw=;
	b=fHT0UBAdfg5/ZcaqzKSWa/eJfko7Nm1KYWOIy2+kRaPQH5wdivhaj1LMLDcgRm2pCmEe
	 gEuv1bl+tii/jBrOjSxpIiBuvQav4QHxxQERHyT+SyDB7Ae4dBDPfTAbBoZjMsYf460rY
	 31ilQDmHjU9NZmANRU49lMrAFkGwPN8yxnwZF5ceELRl62FA0u5grD1JDMlxCyOV/xVYy
	 QKS1W048+ONehVa4OIB/cvYqafCt0veJ0TNbOEJvNOdhexbQMdzLXPE4Ky6dAwDzc5R1J
	 HIYdEiLLCCLR2VhUUH3glORQrntCEH8friHmFiWZsG0DbgpZt15t7d5ofo1adglPgfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kH1Kxpme;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DHIzIHDk;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A77606A33E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A77606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kH1Kxpme;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DHIzIHDk
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id BDF82EC01B8
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:34:36 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 18 Dec 2026 03:34:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582876;
	 x=1797669276; bh=S8Ocy8a9uhYRaK3LPgTU1tyfARf1oTmZCkLL8n+cPtw=; b=
	kH1Kxpme2V2o45voShB5n4fZGbndgACt0K6vsqAqEaN977s+ifSr4t6yFQ/fSQzB
	1mm1YNmx0fVRihJgj4hbrI3ziYLOBig9rcNJYexkW9XPdLcnf78xiT3FOHvmBQct
	xP9gPaLTaQEptKpFcluhzZJSx2BxGCSvHyF6jbCzEonoEd6Ikcoo/mojROH59WfZ
	xlwTQGdIyQwhW3iV+SDE2MMqi9BVGf+o4ZMdiTu+yiTE5sM46gyfmRbA4eaYlmz6
	QQxe0A4V5FOh2JGE7DIFXxXXlWOErieVn1dpFIeI5RdGpaEfaiXfGGEXFRLGIpbS
	QuMizkEcn14npN0yehlxuQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582876; x=
	1797669276; bh=S8Ocy8a9uhYRaK3LPgTU1tyfARf1oTmZCkLL8n+cPtw=; b=D
	HIzIHDkTAM6RQSJwL2dXNVmDZ2RJhoUbgVNUgmQTJpsk4Wzc7/eenfkPBrrj0P3J
	2tQRj9hk1yA1EXBXdHqk7OgRdnqsOzMWT/E+0uvYoOv6P1yBRajbJZvQLCYWyiCY
	RPRcqUsBKzOjvGHskhMaMI+lJ/6RR/PtCDPs7cSRnooWnlhtEEKWBW+424lAYXr3
	tKl74Z9dR3ZXhAmxl+b3NzLUxtVvWR8fAiV6weu/6t4uY9GrnIEzklMM/5Qm1I9b
	OqXJEyA/8cIMksXrld0QWc5xE1vqg48EsvY/QBOYrxzQO86yqRMtkiy7FMvhnrC9
	XfkBgD1/IwxVZeccS0V1Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582876; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lpOvZuOQLNSjaK85AnE7O+1N0d9d5PmytbyPLz9H3GGYGyS
	ncAjfby3F13boiasu2H0BeVdNH34x+uwVNXTJWKVUDxn4oMFz+ANKQgBG94VQsSr
	UrPglJnuABG9vdIM7XLY+QCoQ0c2aisLGqtKqI8arlogzw4wF2flsvKdJ5gnZWKe
	VYnG6s/VMzuFfplPanWpkgd0KJHYgYprrmaS6ZZcwHXl+dowuUoapAv0zHuhrcd3
	60OKha3FMPsQhySxln1qX4CxewX2+fsxWuXpLWug980OUrSYyN91iPjH3TAHxFIg
	/oCy6WOTQLCS3vswZBJkb3HMcwtwSQtejWVRrCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5OHezbj35WBFcqP4v4dCQrmKrPUADHWzlF77T2aewSE=:GofKRAtbCQq4Lh55m1Nbdu5gQ+8Ri2AMUEYEEVh0GZo=;
X-ME-Sender: <xms:HPAka6vH-JqSyYuq2A57O5eo9KxoljkRxlZGMGrNRDLKN-Q5jIguuQ>
    <xme:HPAka2dmIz73dsC2tz3Og5ZHXfigfpCBbkt5rwnCKhAjiaH95_-ewakA2nbbEixpv
    uh77Zph6aWaAaZVswheGlcRpsM6GshwkOiDwhSo7S13erUcse5hHA>
X-ME-Received: <xmr:HPAka6wx8WnJn23ze1MDlOCw1ZTyPAd1IRXLgc_1PgdxAy1S7l48ZafcQAe0nnJjWxhhNw>
X-ME-Proxy-Cause: dmFkZTFTJi6F3pF5GUrK8/71yMgg7a8ZSbQRc+66xR+ytk94o8YbUr8P4S0FJqAam01Cii
    M+1wtpTjRABsiUztbMyPLqgMN+bI0gvhSdIhgIdCcUTHvVxG/3/xknHTuo+DtBZUlCIVVp
    8/yeFfsCjG0HiWuEg6RPvVnwiu2JBzDM3Fv2FnXpPKHhJsvWOQqyj8iDDKHmsRoMfQnFiZ
    rkft9TCy8FAHOjlFDh6ksZ49J0RHXyqLz7t4yZqSrcbIYzzvmxQZ8HIqaVHKfzI7YJLrHL
    L56vuBmYakn6vQhnkl4Y6Tt+KLE0Kvq+5p5135zHYbOR+AP3hr7yZ0CvI0e73MYrs3Z4X8
    2jZ3sgqVmlVaheMGWn7M+azsdYe4rKEJObGnlwdfrnlM06JT3tzdHbc0tJNng8z62OtcMm
    m4FITssBpoiH2Q8B26XNugH9CW9IqFdboZOl+R+jk/HLCsStkzPtHudbmva+3rt2ptiUMZ
    YB3yFzeAnXIkLKXJxzA/VXAXSwk298VaU7re2VKeEYuoAtGqRWf6TRwH8/aeTQ8t5lm/L/
    fyrWWXOzBQg66V5iAP3gb3x+CP/mYD/vD6Htx/SoCz+eieDDd1GC87WBRiuTf42D2Gqf+b
    UQplyAEsCmgzJSlbZwI7UIz0XTSIb+7ELfbhU2T4ALM7d2peCU1ZGBHWYM2g
X-ME-Proxy: <xmx:HPAka0G8AprvOiwT6tINg2nfxP9uCGXHLfeUSRsTr-nLx4IGdxcbmg>
    <xmx:HPAka2zDeZ-ieeJKRTLJnmhATrEipjAPhza5m8CAWhQLO8c5gIEm_A>
    <xmx:HPAka9uKkWqPOsUJ2V3MhX24s_VVw3ybiu3EJePImiNOOznv2j3lbA>
    <xmx:HPAka730h5aXMrpL9cM1MMPE4s4SZXosNoIz4n1hqZgbiRb2g_hB7g>
    <xmx:HPAkazBesWgezUEpf4UQTHLrkuIpuipDeUb_iivRStaAClBHapUvqwUv>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:34:35 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 9df2a132 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:34:35 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 18 Dec 2026 09:34:08 +0100
Subject: [PATCH v3 6/7] packfile: maintain process-wide limits globally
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
Message-Id: <20261218-pks-packfile-global-statistics-v3-6-73a9df1f9d33@pks.im>
References: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
In-Reply-To: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

Our packfile subsystem has two limits that are supposed to apply
globally across all open packfiles:

  - `pack_max_fds` is the maximum number of open file descriptors for
    packfiles. When we exceed that limit, we close least-recently-used
    packs until we're below it again.

  - "core.packedGitLimit" is the maximum number of packfile bytes that
    may be mapped into memory. When we exceed that limit, we close the
    least-recently-used windows into our packfiles.

Those limits are supposed to be process-wide, so even across multiple
repositories. But our current implementation will only consider
packfiles from a given repository or object database, which may not even
have any packfiles open when the logic kicks in. Furthermore, the logic
assumes that we're using the "files" backend and thus unconditionally
downcasts the object database's backend to it.

Introduce a global list of all packfiles. This list is completely
independent of the owning repository or object database, and it is
agnostic of the actual object database backend that's in use. Use it to
maintain the above two limits.

While at it, rename the functions that close the least-recently-used
window and packfile to better indicate what they do.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 packfile.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/packfile.c b/packfile.c
index 142dc448551..5b1358182c1 100644
--- a/packfile.c
+++ b/packfile.c
@@ -35,6 +35,7 @@ char *odb_pack_name(struct repository *r, struct strbuf *buf,
 	return buf->buf;
 }
 
+static struct packfile_list all_packfiles;
 static unsigned int pack_used_ctr;
 static unsigned int pack_open_fds;
 static unsigned int pack_max_fds;
@@ -195,6 +196,7 @@ static struct packed_git *packfile_new(struct repository *r, int extra)
 	memset(p, 0, sizeof(*p));
 	p->pack_fd = -1;
 	p->repo = r;
+	packfile_list_append(&all_packfiles, p, 1);
 	return p;
 }
 
@@ -243,17 +245,14 @@ static void scan_windows(struct packed_git *p,
 	}
 }
 
-static int unuse_one_window(struct object_database *odb)
+static int unuse_lru_window(void)
 {
-	struct odb_source_files *files = odb_source_files_downcast(odb->source);
 	struct packfile_list_entry *e;
 	struct packed_git *lru_p = NULL;
 	struct pack_window *lru_w = NULL, *lru_l = NULL;
 
-	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
-		for (e = dir->packed->packs.head; e; e = e->next)
-			scan_windows(e->pack, &lru_p, &lru_w, &lru_l);
-	}
+	for (e = all_packfiles.head; e; e = e->next)
+		scan_windows(e->pack, &lru_p, &lru_w, &lru_l);
 
 	if (lru_p) {
 		munmap(lru_w->base, lru_w->len);
@@ -407,20 +406,17 @@ static void find_lru_pack(struct packed_git *p, struct packed_git **lru_p, struc
 	*accept_windows_inuse = has_windows_inuse;
 }
 
-static int close_one_pack(struct repository *r)
+static int close_lru_pack(void)
 {
-	struct odb_source_files *files = odb_source_files_downcast(r->objects->source);
 	struct packfile_list_entry *e;
 	struct packed_git *lru_p = NULL;
 	struct pack_window *mru_w = NULL;
 	int accept_windows_inuse = 1;
 
-	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
-		for (e = dir->packed->packs.head; e; e = e->next) {
-			if (e->pack->pack_fd == -1)
-				continue;
-			find_lru_pack(e->pack, &lru_p, &mru_w, &accept_windows_inuse);
-		}
+	for (e = all_packfiles.head; e; e = e->next) {
+		if (e->pack->pack_fd == -1)
+			continue;
+		find_lru_pack(e->pack, &lru_p, &mru_w, &accept_windows_inuse);
 	}
 
 	if (lru_p)
@@ -505,7 +501,7 @@ static int packfile_open_pack(struct packed_git *p)
 			pack_max_fds = 1;
 	}
 
-	while (pack_max_fds <= pack_open_fds && close_one_pack(p->repo))
+	while (pack_max_fds <= pack_open_fds && close_lru_pack())
 		; /* nothing */
 
 	p->pack_fd = git_open(p->pack_name);
@@ -654,7 +650,7 @@ unsigned char *use_pack(struct packed_git *p,
 			pack_mapped += win->len;
 
 			while (settings->packed_git_limit < pack_mapped &&
-			       unuse_one_window(p->repo->objects))
+			       unuse_lru_window())
 				; /* nothing */
 			win->base = xmmap_gently(NULL, win->len,
 				PROT_READ, MAP_PRIVATE,
@@ -761,6 +757,7 @@ void packfile_free(struct packed_git *p)
 {
 	if (!p)
 		return;
+	packfile_list_remove(&all_packfiles, p);
 	packfile_close(p);
 	free(p);
 }

-- 
2.98.0.rc2.307.g244b56dba8.dirty

