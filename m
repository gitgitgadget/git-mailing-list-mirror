Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582866;
	b=dR7M+hZEkI51k23LrDKZ9fbYDwdugCdOCsOcyhy56Dqb8183aC0t7nYHqz0qH0LoV3hv
	 Iw6X4RPcsOjMcHpw5xataQL2dsx4jw5NDy3u2P9OhIUk6slWZ1vQOq9ZdlZA2TjRE8jBA
	 WasCW5mmn1b1uwNVC6xUs8JoVp3sl9Q21V01ns/OITMvpLWZX4pjlsxbJWnNheCF+7HQY
	 Akoth5Vq0Y90OmepaSInohRTj6/i4z+zdiQDluRiks3jDRE3Tlp8Kr61nGyapKZ55ATFY
	 zhVtphS/zYMMcUytNdKCbadgHDueGXfNmOSVMzhyVEa61tx/YZGj/w+ctifvxaCvFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582866;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=9eGKVnftHxa9z2zxhGPW32cpT2jHnK7YlQiiLlXDY9g=;
	b=HHWQifTn/m+v30r9jnweZUS553+4zn638r39b3tbW9iOOO0aHDUrQTkb5t8LWZNBLRYO
	 g/YFX/TRTzN8GkTrblf80J+8YsOO6jIK5ltm81ZmGK/J8kkt4J8nbzf1lOyTI3tHjGqdt
	 GThan2QH/nzwlbD8s2hHtNj0gI+RbgaDLC2i68qm6c2NXYCJJxOEozcL+Fsjn7EJjyWt8
	 OERKWpNWumy1slwVLFO4pyF3aLhv248tlTdbCDW6L2ypABVQOBI3pfPjUguSimwDcuOmB
	 FmYygHnstXy+OMQ6QhLXbWZJlEXEBRQ0w+D+bnBH3w2qo7+Nu/ENqjdjE6uoEWTsYsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="YiG/VOKB";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2NP1Or8p;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0E3606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E0E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=YiG/VOKB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2NP1Or8p
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 5770DEC0265
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:34:25 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 18 Dec 2026 03:34:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582865;
	 x=1797669265; bh=9eGKVnftHxa9z2zxhGPW32cpT2jHnK7YlQiiLlXDY9g=; b=
	YiG/VOKBsEc3ZgHWiWX2DnRuPQbIDMbnphMSXyYhw9BLvKMwSL5+J5ci4SYfvLv0
	z2etpCD/tWglItOPKh0e7hnJzREbW+lcjnmKjbT/KzGbfjG07fJaUxSXOa+f5AJl
	v7RrzRGILDGaGIcS0BcZiMeXcLSpYCxP6IETie+zib+dXsRUXEcw0ew0ciu1nGOl
	LRu5eliPObRupymzOgpG26/RXl3q3cvTwQaEkV19lVnSedR9ABMrWxLYEirLNqkn
	BV5WjpWWEm2RKJzy1Ik6sI1FnkEuOHKFinMpm3CCmrBqe8U1qmSCPc/lUqa/EZ6p
	BqoEX5VnesJl1ub76uPyMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582865; x=
	1797669265; bh=9eGKVnftHxa9z2zxhGPW32cpT2jHnK7YlQiiLlXDY9g=; b=2
	NP1Or8pJv/c+TRJsPsxra5UzBmOANsH4DhM424aM+7bVHysdlyh3rLBRDMJ66/X1
	Hmz6oblgPn4ehF0GbrBQ9+tZbr1ztcUWuDKxmcdxFAtyCEwRhbk21N62oj/rOP8b
	lmCNWOL71slQ2KLcWplgZxMZlIxO400AT1VQRXVT1PMOUe5DCWUCIHO6z7gBa0iA
	dbDPk821LmK9Ua7kobfhK7cIrQfRt46UebeCOGwdNvavwcT69iS7cBlfE/dJ0x/X
	FBXSfc9BYgfmVuanjIhdAy/vR9CyBzYnL2RIiQtOGGyN3oaveM7JNewJmOEnSk9H
	/QMuKNldlCKD2nld6Aomw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582865; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:njHqUy06qtvni4rElRiSkqkQht+9R3UyPM9DvwSgSarzSir
	gf/v8I8d2a+j6i6VW59NvFHjlIxeI6sriNT2r+ztLniNDsweMeML4RMFOv3XA0t8
	s1kjXyOP+2R3HFd0A3OE1EjIgpImE5FdUz2d4jKCeQ3YITSlfgveV9PpOaMok3p5
	tRzEl3RJLjVSzZkDZEMCeNueDlkS6nPtjjMET2Nfoh2Tdmg4hB03QlAu9gUYEhUl
	RUqWsQt4xPb7o0XTumZPJz92J3XmWFayABi7j456GLBHU+XUELwxLdbAAxcDXiwy
	txMxpUe2fRroRLYVyHSmod3ifNJtfL7GVo6QshA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZCwz6IpOq94dQawetlvGI6fV0gP1XR5dU2UtTC0Lh/o=:h7NP1qdR9FkC2JVh+anK+wyD/JzD4WI0l1k1KhxSqT8=;
X-ME-Sender: <xms:EfAka3XkVwx6bQR1mkbArXEax6gh0h1LRWRFasKt6uzufVAWol4-uw>
    <xme:EfAka2kkuK0CGEV65mrBpdhaDPmGyPFISij85c6opcfGWSva1tg-kkGiSMGJGHRG6
    HZ1C1oOml2yGVgfxGK2iG9iQPvnwHP-T9oLNEkLxJzPQDgoNUMcOQ>
X-ME-Received: <xmr:EfAka4bk03QoXVmLbGODbSqXhHVFUh-N8D9g3nvwz0B8bkCwbdTRLLoClWZVmH7p0XzrnQ>
X-ME-Proxy-Cause: dmFkZTEnIoEECVtRFBsxiQeo7yhVviRTyne1RteNqYWry1DPpj/IjzFhM8RYIqNWR6iL4f
    qfaQkcoEOc/md3WatupAJihFSt4pQisfffqXfAc8y73QnqABEIcEAOAEMXEo30QulIzquY
    wxjXDrY19IxfhVaEkSgyP/1ERfnb5R75/+fpKItoAIJ4cSsDLqyrYTCR0Y4EKyW3G69vRf
    rYG15zJ3DGJAeiE+WfyDWFXm5CMC0RR7jkNwFCQT5e8fkck2ebKKEwrqha5ENQmaQ5XZMh
    XGx+U/U32aNCgfvtfK9aeRKZnr8Hdf8Ba4TlSyPo6Jbm73nGaKADO/kCpX8K08uCe1mMMn
    sDfJhV3tsp0Idd8R7yOcSMpJ/o97OHeQY7bkjkbF1Skf1r8FNQPmctOsHmmkI24LTUPK3T
    qumnTIjVPR9L715oOKfQg6bjJTrTymXI7v4t9IxwnfOD/7RO9QPhbdbjQ4CisG9SyN2qyo
    +R7R/u3gz2zUYZze+NabG3w1yBRYPwWHdeIp6H5jDmjn2+u8neytsKB1GhaPj2pLNq/aDH
    XUFGnQw257NSWzMtqVUD4Kc4cOMaZ2wrBXfNC36bVInXlOAzaJ6zm4EIzXjLuAbd/wEVDF
    JPtd9rhVCTQwB2CHvElS9VfWCbhjehR5nJ0/j9SctWiy3PN20bBE2nd4hQ+Q
X-ME-Proxy: <xmx:EfAkaxO_MNYwtl1aY5VGKD3NGWlomw0bL4YCumYnd6VO3RUagH82PA>
    <xmx:EfAka9aiMUsJBSNavsEpdf7HxSOvsmQuC1cQyGXWx2wZSOfinwu4Jw>
    <xmx:EfAka_3mTJyzx2KdBaMukgtTHkbmZCj_6PkDykuPWD4nG5kBsZAkxg>
    <xmx:EfAkaze7bINtxBDHV-CYZrEYTWXfG1eXeOAQ2N_CbUVjTnPFgdeUxg>
    <xmx:EfAkaxopJ3JIDVwqntML7c3FWY1IVdgrCy7RJbWqg69dywGcuTK_tLDL>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:34:24 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id dc3ebc95 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:34:24 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 18 Dec 2026 09:34:05 +0100
Subject: [PATCH v3 3/7] packfile: inline `open_packed_git_1()`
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
Message-Id: <20261218-pks-packfile-global-statistics-v3-3-73a9df1f9d33@pks.im>
References: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
In-Reply-To: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

The function `open_packed_git()` is responsible for opening a packfile.
The majority of work is not performed by it though, but instead by its
`_1()` sibling. But this sibling really only exists because we thought
it too hard to handle errors properly and close the packfile's file
descriptor on an error path. So `_1()` doesn't handle those, and instead
defers to its only caller to close the file descriptor in the error path
again.

Fix this design smell by introducing a common exit path that knows to
close the file descriptor on error. This allows us to merge the `_1()`
function into `open_packed_git()`.

While at it, rename the function to `packfile_open_pack()` to match
modern best practices. Besides that, it also gives the caller a better
idea of _what_ is being opened, as we also have functions that open
other files that belong to a packfile.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 packfile.c | 115 +++++++++++++++++++++++++++++++++++++------------------------
 1 file changed, 70 insertions(+), 45 deletions(-)

diff --git a/packfile.c b/packfile.c
index 95a97c302c7..9b03258311f 100644
--- a/packfile.c
+++ b/packfile.c
@@ -480,11 +480,7 @@ const char *pack_basename(struct packed_git *p)
 	return ret;
 }
 
-/*
- * Do not call this directly as this leaks p->pack_fd on error return;
- * call open_packed_git() instead.
- */
-static int open_packed_git_1(struct packed_git *p)
+static int packfile_open_pack(struct packed_git *p)
 {
 	struct stat st;
 	struct pack_header hdr;
@@ -492,9 +488,12 @@ static int open_packed_git_1(struct packed_git *p)
 	unsigned char *idx_hash;
 	ssize_t read_result;
 	const unsigned hashsz = p->repo->hash_algo->rawsz;
+	int ret;
 
-	if (packfile_open_index(p))
-		return error("packfile %s index unavailable", p->pack_name);
+	if (packfile_open_index(p)) {
+		ret = error("packfile %s index unavailable", p->pack_name);
+		goto out;
+	}
 
 	if (!pack_max_fds) {
 		unsigned int max_fds = get_max_fd_limit();
@@ -510,55 +509,81 @@ static int open_packed_git_1(struct packed_git *p)
 		; /* nothing */
 
 	p->pack_fd = git_open(p->pack_name);
-	if (p->pack_fd < 0 || fstat(p->pack_fd, &st))
-		return -1;
+	if (p->pack_fd < 0 || fstat(p->pack_fd, &st)) {
+		ret = -1;
+		goto out;
+	}
 	pack_open_fds++;
 
 	/* If we created the struct before we had the pack we lack size. */
 	if (!p->pack_size) {
-		if (!S_ISREG(st.st_mode))
-			return error("packfile %s not a regular file", p->pack_name);
+		if (!S_ISREG(st.st_mode)) {
+			ret = error("packfile %s not a regular file", p->pack_name);
+			goto out;
+		}
+
 		p->pack_size = st.st_size;
-	} else if (p->pack_size != st.st_size)
-		return error("packfile %s size changed", p->pack_name);
+	} else if (p->pack_size != st.st_size) {
+		ret = error("packfile %s size changed", p->pack_name);
+		goto out;
+	}
 
 	/* Verify we recognize this pack file format. */
 	read_result = read_in_full(p->pack_fd, &hdr, sizeof(hdr));
-	if (read_result < 0)
-		return error_errno("error reading from %s", p->pack_name);
-	if (read_result != sizeof(hdr))
-		return error("file %s is far too short to be a packfile", p->pack_name);
-	if (hdr.hdr_signature != htonl(PACK_SIGNATURE))
-		return error("file %s is not a GIT packfile", p->pack_name);
-	if (!pack_version_ok(hdr.hdr_version))
-		return error("packfile %s is version %"PRIu32" and not"
-			" supported (try upgrading GIT to a newer version)",
-			p->pack_name, ntohl(hdr.hdr_version));
+	if (read_result < 0) {
+		ret = error_errno("error reading from %s", p->pack_name);
+		goto out;
+	}
+
+	if (read_result != sizeof(hdr)) {
+		ret = error("file %s is far too short to be a packfile", p->pack_name);
+		goto out;
+	}
+
+	if (hdr.hdr_signature != htonl(PACK_SIGNATURE)) {
+		ret = error("file %s is not a GIT packfile", p->pack_name);
+		goto out;
+	}
+
+	if (!pack_version_ok(hdr.hdr_version)) {
+		ret = error("packfile %s is version %"PRIu32" and not"
+			    " supported (try upgrading GIT to a newer version)",
+			    p->pack_name, ntohl(hdr.hdr_version));
+		goto out;
+	}
 
 	/* Verify the pack matches its index. */
-	if (p->num_objects != ntohl(hdr.hdr_entries))
-		return error("packfile %s claims to have %"PRIu32" objects"
-			     " while index indicates %"PRIu32" objects",
-			     p->pack_name, ntohl(hdr.hdr_entries),
-			     p->num_objects);
+	if (p->num_objects != ntohl(hdr.hdr_entries)) {
+		ret = error("packfile %s claims to have %"PRIu32" objects"
+			    " while index indicates %"PRIu32" objects",
+			    p->pack_name, ntohl(hdr.hdr_entries),
+			    p->num_objects);
+		goto out;
+	}
+
 	read_result = pread_in_full(p->pack_fd, hash, hashsz,
 					p->pack_size - hashsz);
-	if (read_result < 0)
-		return error_errno("error reading from %s", p->pack_name);
-	if (read_result != hashsz)
-		return error("packfile %s signature is unavailable", p->pack_name);
+	if (read_result < 0) {
+		ret = error_errno("error reading from %s", p->pack_name);
+		goto out;
+	}
+	if (read_result != hashsz) {
+		ret = error("packfile %s signature is unavailable", p->pack_name);
+		goto out;
+	}
+
 	idx_hash = ((unsigned char *)p->index_data) + p->index_size - hashsz * 2;
-	if (!hasheq(hash, idx_hash, p->repo->hash_algo))
-		return error("packfile %s does not match index", p->pack_name);
-	return 0;
-}
+	if (!hasheq(hash, idx_hash, p->repo->hash_algo)) {
+		ret = error("packfile %s does not match index", p->pack_name);
+		goto out;
+	}
 
-static int open_packed_git(struct packed_git *p)
-{
-	if (!open_packed_git_1(p))
-		return 0;
-	packfile_close_fd(p);
-	return -1;
+	ret = 0;
+
+out:
+	if (ret < 0)
+		packfile_close_fd(p);
+	return ret;
 }
 
 static int in_window(struct repository *r, struct pack_window *win,
@@ -587,7 +612,7 @@ unsigned char *use_pack(struct packed_git *p,
 	 * hash, and the in_window function above wouldn't match
 	 * don't allow an offset too close to the end of the file.
 	 */
-	if (!p->pack_size && p->pack_fd == -1 && open_packed_git(p))
+	if (!p->pack_size && p->pack_fd == -1 && packfile_open_pack(p))
 		die("packfile %s cannot be accessed", p->pack_name);
 	if (offset > (p->pack_size - p->repo->hash_algo->rawsz))
 		die("offset beyond end of packfile (truncated pack?)");
@@ -612,7 +637,7 @@ unsigned char *use_pack(struct packed_git *p,
 
 			window_align = settings->packed_git_window_size / 2;
 
-			if (p->pack_fd == -1 && open_packed_git(p))
+			if (p->pack_fd == -1 && packfile_open_pack(p))
 				die("packfile %s cannot be accessed", p->pack_name);
 
 			CALLOC_ARRAY(win, 1);
@@ -1810,7 +1835,7 @@ int is_pack_valid(struct packed_git *p)
 	}
 
 	/* Force the pack to open to prove its valid. */
-	return !open_packed_git(p);
+	return !packfile_open_pack(p);
 }
 
 int packfile_fill_entry(struct packed_git *p,

-- 
2.98.0.rc2.307.g244b56dba8.dirty

