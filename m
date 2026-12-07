Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628374;
	b=pavV2XoMc2ahE7KTOuXYaseYjTH2WPYQmcPfYPpJFMAwCwMZKaPBzCCKZshXcs5E1Vdv
	 F8rDyzJ9i2AmCH73vd8ZJ1O3yEInflkrG2Fw7ChqiEPa7sWRpBgPOjZFBOBv3amZ168Hd
	 w6VdcjHd8ap1rX/mBGvb6pepm4CVzD43K1NMS/we8a9yAgyYACyxIEFUyDPuIDF57M3np
	 6zTXKBzKAZUROT2ZNHfVh3ESf9BuIyr5qeijpQgTIFLdpZXUGTLYsUGlospjhKvlS3PtZ
	 0w7+qbm/6khW4DrOLlSHMkemwthi6wXgszNlDwP8fI1BGPbeozn+WiScv0h7G6jmRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628374;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=bQhJvetm3weNxmOzcxDzGl3IahUy/DmDuy/wGqZkYrE=;
	b=J1aFRwSgQCj7Uzzu/NwofF2C1J+GdHvkEdeg2FgKzEvJqCgu+MTgVGaONPTi9z0dSrmh
	 jNPglRt7P8AIJhX3Ye6uS0M9O4QHa5Gu28b5GcEYu+M90MWJLoDN6J+dR3qVmzR0AQF4d
	 mqbO8WPFjO0lguxS6bCcNtMzYn9zwu4CjseLBYibE0c7x1+uK+nezV5RKt3W8mXJtMgt9
	 5ODwfG6HBkTp3WombeBzx0BXro08pP7+3PwjOyVEF2XOlFNDi1iB3nBw461oG/7B7TA70
	 eqhP95Cga7AnxGZ/VCEEh3EmxdXbt8rnSEaOYQFQUhUKMQk2L76Lr85RtO/q1gBfY+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NyixQ57L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x9v2HTze;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462FF606A33F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 462FF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NyixQ57L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x9v2HTze
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id A2B721D000D8
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:26:13 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 02:26:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796628373;
	 x=1796714773; bh=bQhJvetm3weNxmOzcxDzGl3IahUy/DmDuy/wGqZkYrE=; b=
	NyixQ57LjMd7Gf+CipDyf8MVgrJR8YQfZQi3uiympeTXByz4RnjIcgAGCNJekjYp
	8TNQqYGO0+YdjykFfMRF8Rgh9cOHi6O7t8my6McBIHVnSqxQTNm1XWo21LNkVhXn
	0uFRjMfageT/ONJB1qH3/J5+evt59t1V9LR1J92wDx+1LTtkNtK2xN3I6vIdevsz
	j5t7B4VnlE/TOVQVH9yNtGv42fjEj9WY5BciUZTUHGS/bncAXi6Gb+mH7Foz1oHE
	3HQlNuSrorp3XCVo9MStGBNrbeBAHLd5SlB5T0BtRTuLVbF0RnYgJ+a3Vgg5wRNl
	yGYR+wJ3yv5mPkI5K9BgRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796628373; x=
	1796714773; bh=bQhJvetm3weNxmOzcxDzGl3IahUy/DmDuy/wGqZkYrE=; b=x
	9v2HTze23LRrvkLRH6pR297Ipd7/xT5B7Br88L3gWTNKogkfbGFAPG16OAJvjo2b
	fMnuZ7KbjxXKCzACNGiathiqRYwT1W1HmIx8bSYxaeTQz5zTIMk4NZaDxsNueIg7
	tqqI+2iDAnQENFz6abj9e5f9papCbG4WKCJ2BJwYPa791o3jIp0e55yPOIP45Tcx
	4IaP4TbLTwW6p4tgf/MmXtJn704avnLu6WgDrnnf6OifbuEiqUXH/ysetEOPwZty
	/Re/7JwDVoFPuMqCfIzDmLJsHTJBbn7W38oqEwtBQT0N2kh/kOZuXjkgCmS1WwCG
	Qmk40TnBhUuiZAdRZTB2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628373; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:m97+ajsaZb+EudMsyytbFXpffgF/eVyYn2CU9+vJJehpHgz
	lRL7c2dvEJpmiuFHamb8eJzTiDGhvFW03dmSV8i3/8nPoxAzUk2WfCLexHEscgyc
	+oC345YXxfn/LouoHvx2Lvkhj8GAoaHBvuoImaDDo98z4v4txTou5DuON/eyUxU8
	c7NRsqla8dUQs+R7H2GmJBtoenywevSedxaic6VETu+h1sG1ylFk6C3OEwmmvZPk
	nrVG8BDcwYg3ZyqBBIGVc7Y2eg21peCVbbxW8sQ+/+YWsDaAh72Gc9zW6fNpvrYl
	lcrHO9AedZC9qSmyIu5ZoK8yPTzrBEpCuM2se8g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:goRvX3XWRwpmfDH7WDChgpTX5uzRkGC8lNwqj1fctU4=:aoxIYYZ6/m2lDanjk7c96y/eIo9AQ1ADNrjKxWqoYf4=;
X-ME-Sender: <xms:lV8Wa-2CzeV3s3HbbMJ3TL8GFNC19aJxJI4gohuonAHV60O3F16uEQ>
    <xme:lV8Wa3FMMY1_LgEgVY_IqBUTGh8LhCcSWct-g14m5gVz7Rd1AmviXOxoeuuQIn6ks
    GmAy3fP1sVwCbyk9JbmYRvb938yLptPCQgNhNISdlPuAT_CTACYA8U>
X-ME-Received: <xmr:lV8Wa0gIIBMfhvzQP_KGKYXo_NGlLB7uXTylVbrUic9HYSUV-w4wHT5QtD-ls-pfFkCRc0Y>
X-ME-Proxy-Cause: dmFkZTGgFDcevO8yWPNGnOi8/SItlb/FMeVLVk25gkikubIEcRn+hyE+5rNGZAR3w0giq9
    aMeVMLyqObuRGHxqF2AOfsPLP5h0UX8vOYgYnShgWKQAQ5MTnYhPiQwSJDNoAdrXml+SYU
    hgoI38FQDnJimlhZbgQRjlCREc/WDo/P9A8/KDoF1npvhIAk/5/e3vLmMkAJxTPimyRj6e
    wQzhlfCWAhx4SrzL5qzU9UXzh/F5w3eAGWUXLoG3/Ddj7mxrmsZD7aQ16MzPe38EmTZ9QI
    Hecd+VrQOZq7IpMmix96nLHLBva3Uu5TzkKXC4gKEsKyiM2831k6oyLHiLe4ds4unjENAi
    b2Wlkv0FiqPqEG2HjEIyOwUlNx3MkRw8IPehYlyJJQ/nwxW1A6GrdY0OGz381p+CF8yONq
    bbiA06Z41hx3uv5GIGLE+t6cEb5milLUUQ26nowKLhaEKE+qG53La9Rzjg22CYZMms+2ds
    IchbngKSjKOPiiJ4nKcHLUeSGJJ7Zfv5CZPTVmezhDGWaE48mom/hhnFs3HxhfFe4lpBNg
    rDy2LPoL18NRZMqZb/wD0rUg/zyR3TPAPkACvGnkdKA+ap5xH05XrED2DYno98SjQEJ7AK
    /4APyUAGqkJDSa4KWPdbvbmkGegSm9cGW5x+1F4Bga4TJpax2GYsSLlxFliw
X-ME-Proxy: <xmx:lV8Wa69_TiamrzxaeaFEYeXW1dHsOeWhy7fPlbdn-Q3Lr7Kk1vcApw>
    <xmx:lV8WazoVPjfntWqPybW3ZnELxK6VgNRyF39BwiB1O5Eus2_gB4Ax5g>
    <xmx:lV8Wax8Rkcf5KDba8PKGdkU_w0skvBY49Z22EWulSOuz94uOCm2hKQ>
    <xmx:lV8Wa_XWTtRmOR5bLEz1R8AO5XApyu4tzNk-JfAviVqAM6lvbsgW6g>
    <xmx:lV8Wa7kkpkA3TFmLF9Pzzx8ljJY_CGOXlxlloVVKfItCGH3yvD6nIR0u>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:26:12 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 94cae32d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:26:11 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 07 Dec 2026 08:25:51 +0100
Subject: [PATCH v2 4/6] odb/source-loose: deduplicate logic to mmap objects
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
Message-Id: <20261207-pks-odb-loose-cleanups-v2-4-7783957b8d65@pks.im>
References: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
In-Reply-To: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
To: git@vger.kernel.org
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

The logic to mmap objects is duplicated across `map_fd()` and
`odb_source_loose_map_object()`. The only difference is that the former
takes an arbitrary path, whereas the latter derives the path from an
object ID.

Deduplicate the logic.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 odb/source-loose.c | 23 +++--------------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/odb/source-loose.c b/odb/source-loose.c
index b84e4424a96..8df04e89b7f 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -579,28 +579,11 @@ static void *odb_source_loose_map_object(struct odb_source_loose *loose,
 					 const struct object_id *oid,
 					 unsigned long *size)
 {
-	const char *p;
-	int fd = open_loose_object(loose, oid, &p);
-	void *map = NULL;
-	struct stat st;
-
+	const char *path;
+	int fd = open_loose_object(loose, oid, &path);
 	if (fd < 0)
 		return NULL;
-
-	if (!fstat(fd, &st)) {
-		*size = xsize_t(st.st_size);
-		if (!*size) {
-			/* mmap() is forbidden on empty files */
-			error(_("object file %s is empty"), p);
-			goto out;
-		}
-
-		map = xmmap(NULL, *size, PROT_READ, MAP_PRIVATE, fd, 0);
-	}
-
-out:
-	close(fd);
-	return map;
+	return map_fd(fd, path, size);
 }
 
 struct odb_loose_read_stream {

-- 
2.98.0.rc0.245.g55e557da3a.dirty

