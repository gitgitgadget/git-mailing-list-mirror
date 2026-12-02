Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217615;
	b=xymKOpmjQAYBxSXIrktFaWPapDphb35HB/zccISfL88du2jJy23f3wxXyh3CIvYPinkx
	 +vA+Sj025zBFYfehOveDQbtomXbuDVyuCMOOYIuO/0Wf/JfoZvqH8nGF/dc5u/1ql7s81
	 YMI99AGD39lydjpjJAP8XzX1vk3SdqK6JbYiHkqV+vjCaTIAVVjYT/pFJH7VpRYTkkwB/
	 dua7ZL8kH2EzJc/oZVLVpnvMzQVvezbc00GHObo9ywlZS99G54hveauuTRY4X7/920AYw
	 UTnKuJDBG3qSrhwdNgf7SaaNVVo4eJqwzTCvEUWtaVn4glyN9s74vFGh2Rygy4bIxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217615;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=bEzt6RjCMDXsWe4FUOUCaEeS+CKFQ2saqEiyfo6szf4=;
	b=ZlKovBjQECzRxydyU7DvkdjQRYkrnQIVrYHKvVG1+3wkQTF+bcL/jbekYEiNSkwwt+xI
	 B2T9hQ9cli5wuptiRymp6vY5PpzHQxN/0xC/4MfYlr2txpvj5+QsBYvuywwyeXFF08ZFK
	 RJpmOQME0XxIudnMVLyhMLyJe/JfPW1SYKolnjxZKzcWIRq0FuWZbXIXfgBS0K5eepAXi
	 6KByM4yIsc3iGc5oD+aLRCiFyuO77uUdRQ+GglG7k9eotbo22vu9tFzzm8fXQ4EoxZvun
	 V5AATtJMJ20q1IZVTKBJXbk3y2pMIba7xK9zOPfN+yZv3K+g9KoglGXY7T5fW4doMEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=ho+SIu+I;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kMCbcF5B;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEE2606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 13:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=ho+SIu+I;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kMCbcF5B
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3E95D7A0197
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:20:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 08:20:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796217613;
	 x=1796304013; bh=bEzt6RjCMDXsWe4FUOUCaEeS+CKFQ2saqEiyfo6szf4=; b=
	ho+SIu+IFvtL2C6vgIC8Xu1g7kqARdx0oG1aImF/2RHPjciGS9vpl3MNPk7SSL5p
	m4bXETA0oGgm+8Fo5N7E5I+KM7SUpUgVtWFEz7PpVj1aInVyrI5IS8D1J08ct9zK
	5JsWupPU7LuR1cQmhMu22jm9qDkkr7lR3A7asTb73mG0+VdvbNG1FuYnQ4LoivdE
	koCKPDyt6rEDjw1UnepEl/Jl03P7Q5k0+RoDHQpGwrNV9k2gbF49m0uCdHUWHIOF
	2jP2QwvBjVBAHonCUajT9YyzI6381HCuBd8MGcS+1OsLOYJvTIgDy6zLtetj/3X4
	4SS96o3Qe9Pg7Setf5HHQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796217613; x=
	1796304013; bh=bEzt6RjCMDXsWe4FUOUCaEeS+CKFQ2saqEiyfo6szf4=; b=k
	MCbcF5BXt5M06oodG+dWXml1Z+AU63rGxd5MvrZR9jJvUjaT0Otjmz1CJYHlDYPp
	cmZ36+nCgkRlrzD+CHjRYUzmLOiTbYCjgrOWaz5Z1+QE95fUtJKZ4vT1uSMWEhnb
	uvWiEYO9jlbIkEDll/gNA1aFrnUi0qMtGWTVJ9+EcgJDjfJ+8UVHhDW/5PXRZYtf
	56lgQ9k7798hAGr++9DeWx/cqKfR7QJN+9v78WKXbx3tNihYHMyx4thuw2ibqkLb
	czRGTZ4sx5DLPtzGJmMpmBnG2w8Xx/6hYQuTp66c+KGOt17yosqsHqLw6AEEURkK
	6VNNgaRoQvpVmOflduiBA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796217613; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:plik5JCfD0tuLCQh4qtBJ7G4mv4eXx+utKcJxBdYOBEwZYm
	gl5j8GBz0YFNBMNmQUE2r5sZYvIToTzVWdkxvfBfzOxKWHb0+D7aAvgXXgsjtSwq
	6Sm8wrHWR+8Tj3kF2pH/o3+x53VH845cWsbzQTzKgKseTdMpTmrs2uDx7/dRSiEi
	6GxioACvx/nCXIdjn8zP6NiFtZ6JFfe7Fyb+HJHwJXMRKnPAzgqRByww9dgqn34R
	3xUYhmJAxy3b1g9SQvcgmkTDdL8P09JiOD5ElimIMP18Xd/IUwk0CMD0FMbEDIsk
	UcERrCOaUjTIL4Nfnd+FhhbCa+bQdh07ShKlLGg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JSR34KFS9sB+RgT9wroiV2lCWwSoC5kSl5VZcumyuB4=:AGpVijgEgeCvr4zFZUuFHw29+JVG78+5wQ648F67wWA=;
X-ME-Sender: <xms:DRsQa1zUrMMY343dDxc353pOlT2qe73GFK9hivTg1glc5tKf9S3xPw>
    <xme:DRsQa8TTX4dhFgR7EarJrMVRV7N8PAL-9T5QwuzGAXsnEsUM5orncCWMC85YF9_gs
    zxW2MtjxlJICoAtT8yMfPvmeXwTbxRTLKRjiTkueTVf4quY9mNTciQ>
X-ME-Received: <xmr:DRsQa0VQqVpQL7IOihHZOl61_UEEzLzL1nh154bxDRdgM6J9vUpKHw>
X-ME-Proxy-Cause: dmFkZTFy7M/aUzdhLbkDMSvHLhqL8t5R4dZ/foLNfLaJLpy7c61gD+TGdXJimNDlCXAm0F
    6O1ifuUdgVIynEXu+thmQImcfMzjZLgoupIXa21JSzgABgPhwbgkoekjWtAisp+NJIgxc8
    MgbcQWklTCz1EAdEV4Gj8VDK7m+gByffIPasAsR4akfKlt6fFz1MQuZ2qpWvjUUxgXl3PL
    lXp9Mj56LwvKwZME1+StlyGOdEhkAg5bVWkY7f+Y/HOimtJDVIgkHOdrLvZECg5y+p4LOB
    V1lnuX/wgrmOswQ1xFPNyT2cKNckpZdo1QpkTxBsryWFvs+VBjpp1HHzOopt/v6q0X+Qko
    7gkM8YOOZfr1zFYxLNbnGxTeMDsCiGMTkGGqlZTKKgXrTe0ZpFOnn9/+zDfYceXFMtFnNW
    2PHAo3cttUsdCdND2vI01uFYY8xcu626+bn86m57tRIEh0iB750U0Gp0Mrs67x+9CLs6Wp
    f8N8OraDaz2mmRScwn5aBARccRRLAfPhAWjAoCuSsxBlxxHdaTORLnsuSqQcwk823hpXDe
    R2hMXsCoiDoI/m2OOwu4+u8RjHHagompBuji5lqmDbXUlltHEn5VBuJVKhbwCTfIw/+Qi3
    wbULKL7H3gljMGkt0Vn75ZiLCQBWsu15EmMbEfJJsxZo4iKPtr89vJ9oDllQ
X-ME-Proxy: <xmx:DRsQa2Y58WZG2bdbo89gfBsAGjMt-7TnYe85-HqFo2WnMjbc1E5c-Q>
    <xmx:DRsQay1KkJl1daabtymg5JiyinoZnmzx5E-29fwpTvdsZuvOgSglCg>
    <xmx:DRsQawhRJrsNalzg1zrBPhJaboHLY_vtBLGHL6oBUI2wUIO092pGMg>
    <xmx:DRsQa-bDaEc6nH8IkxkzTemMDAoRSNabuR25seEzKfXR5rVdgULoqQ>
    <xmx:DRsQa7GrKDTtauiggUhNzZlb_5LqSvzOv_TKGjshEHK-FPhPn5ujpuBz>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 08:20:12 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 026f3c20 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 13:20:11 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 14:19:41 +0100
Subject: [PATCH v2 6/7] packfile: maintain process-wide limits globally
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
Message-Id: <20261202-pks-packfile-global-statistics-v2-6-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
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
2.98.0.rc0.245.g55e557da3a.dirty

