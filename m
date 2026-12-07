Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628365;
	b=YHpBRW4LIEeKWsi37ePJY5PyQ11iP8ERsuG/+78S2Tuwj9VBnUHBSR51IFBhnpm2BNpF
	 E0MbQGRrNkNmeHk+jhUybSz93eUK573KbyTk37oSIMhiHfd2oSUtRYDwKb/TAit/uD4LC
	 LDTTp00/4oNHxZC/rp3DGNLuvqFUILYdKExyxv7EW0ulGJda6QebXFuC0NIy9jN+9mvdR
	 R0LjXJWoss0HLehkvDtn9krNrbIMwIXxNnrT6H8JNF771B0afCB77YsF7RYRw+EFHuRxQ
	 WFTXyJnfx2e2yUdVmHgw2IsFIntjpyDcEbL2Z7mIhBFkACEkLH592yWJmW65zC2L69g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628365;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=5DGC5sCJwkD1NCZpZlTf9O9b7UcZAa4EctDnwffGhm4=;
	b=u1ui9Br0F1Q+EE39IqNgKjQA0j5wqfnzbrhpZFOnN276tj1pzXE7tqOgrSa6q3I2Xbfe
	 uYjrjXZdAuFXjrKeJvKupBszTNc86dnagfwqf5O1TL/JcDSI9WAO1zqzqKiY1l0ABWwW2
	 W/mQsykNi5PjPxUqaSEECdbSsL0aEXZZq7XyOfmKOVxfQzP4Wv5lf7wtfuRFzZW7Oor92
	 GmbkDKA/C1rEED70oPifYD6hKJbv2TB5nuB0apnJU1CbzZo5qZnWaMc79acCvlV7Xr5gp
	 EcaJBPsfVLhnQAAHt/D/v4rW6M5NpLenLejTYkL+SZOpKPFg2T0SuN8WDxpXLSh5bBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=g51mHgdL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eMnenJ1K;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF07606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=g51mHgdL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eMnenJ1K
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 0CF401D00113
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:26:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 07 Dec 2026 02:26:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796628363;
	 x=1796714763; bh=5DGC5sCJwkD1NCZpZlTf9O9b7UcZAa4EctDnwffGhm4=; b=
	g51mHgdL8E8cvkcsNmP7IHREATHVZu0s6kOl1GKxZ9PErOv7W4dbz+q3cTG6aU6/
	fUjy49JKX2aHWbTyo60FKcLuczpEbIjxFOnePAcOeE2XEAEb+tEfZ9bLyGOgEi5/
	yxkZwK9zanYcfw9lbrho4TWEVnQ6RKegeUx6u1UY80KJIYpkOHbNZs/rXq9dnnGZ
	+A7FuUqHrbxQfoWbB5xD6OBQgEM8LIICgQiAY9RjBfPcmWZ8woks8lNf6h4ot7JD
	5sEEaem/qQ1Jf1eIk+nJ5NwFj4fszpFKYvuhjCJvZBga30Mo+GIS3j/naWL/KSAm
	YnBqBlRENmJCIwbFn6OEbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796628363; x=
	1796714763; bh=5DGC5sCJwkD1NCZpZlTf9O9b7UcZAa4EctDnwffGhm4=; b=e
	MnenJ1K9a7crDpJE8rX8HvILgAIefYtEDNwyy+o8jIvRQ9E01yi7dinp4FKrsj8Y
	7wR2QXEUup6ICFV6h7Ug83WPjyeWLUYADFkp5Hsm/cXkkQYAby3H3y7nvoUZphsv
	XDN9qEYXlaTWLx7NXcERiGwPBDZ9UXDtE+NAlZcUNO/DKBM1195oFUd1k8dRABGe
	tk6zHgC3q31kDU/OFxzb+26lMsbXztOD+o0jJTIMDsZ2VBCXF24hxodM25O9LS63
	8YQqr1tMy6o37LddEWLU8Tk6u0pcHPZVk8t7A1a+Y5HsSMn5zdbJPhPtw6ROmVYp
	HVmOj9Qy5kX1v0y7/yrAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628363; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:J9NKn0kvz5jE/Z42Zv2ujSVHIZbysaOK3ytFZZUlNiiWPDd
	Jc8iWsaXhid12m9+lJMCbW9btdH0Xb7eC+A6rynAS1HrCkZw9ELivhWyBzXb2Wdc
	zP9z3Qa/VSHP7yYHgAZoTFQfTn3GHNaedrHgzz/QXtE+HdTbRhnVTI9Q9MW6L2SV
	7/2Uc8wgI3Idnmk7TJuSiujkaB1qa+sDurYwNYmlAIKF6EVbiGGvzfNfIMyheTZB
	e+c+8gS6tyd291fCQ6to/ydW7VoCgeb9c2Me6tRK54CbAuKtwKumC6qvhkiaBOWI
	KZVVXUf3XBPaluzj1rJCoh8BoPklpAhMHmOUZng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jmbUDIKXg0sL7qjiUgr5dzt5leGkughXRyVFMiMOoZo=:lU5V+J62jiYbKfu7O73LEx2sl3BqBvtCpB9+t7N2z1M=;
X-ME-Sender: <xms:i18Wa7y5bXFQXpEalD358QLeJWNbFSlsMg390u9hNvBGkIxYVlae_Q>
    <xme:i18Wa5ScevrFv0Gl3hF2NEWmuiWrwF2nP50pyi11haFHjmxuEo3CMqj4pYoVLA5aH
    7yErCRksRMgyqusNft1un7p46QQ7SymKdLAyuEdB5O2thpUhg5Z-go>
X-ME-Received: <xmr:i18Way-ZmrO_sXepm6pD-ZfoPvw6BLkpCDFObjanWopR4o0-xetnlLB9ogat1RdLOvg3CHU>
X-ME-Proxy-Cause: dmFkZTGgFDcevO8yWPNGnOi8/SItlb/FMeVLVk25gkikubIEcRn+hyE+5rNGZAR3w0giq9
    aMeVMLyqObuRGHxqF2AOfsPLP5h0UX8vOYgYnShgWKQAQ5MTnYhPiQwSJDNoAdrXml+SYU
    hgoI38FQDnJimlhZbgQRjlCREc/WDo/P9A8/KDoF1npvhIAk/5/e3vLmMkAJxTPimyRj6e
    wQzhlfCWAhx4SrzL5qzU9UXzh/F5w3eAGWUXLoG3/Ddj7mxrmsZD7aQ16MzPe38EmTZ9QI
    Hecd+VrQOZq7IpMmix96nLHLBva3Uu5TzkKXC4gKEsKyiM2831k6oyLHiLe4ds4unjENJZ
    SmhpfZTvv+iOau3aKqdWwx0jBA5GJ9sYwmo8+CUb1w6od1TXTIO4gPvzT8OR5sPqWdieib
    1lzhy/cGecxCvmGa6KxJR4wtAd29TfSUq430UAMPjwR85a5EkPDSQxmfYM/ShKOlbL1Bea
    tHyaETqtAXmdJnS5WTqKTjZLcDYA/DsXU1qvCF/ydEmxfM4G4BnAcop12+YIKhxLzy8Ks5
    /sGz2FEnsvYfQIlzA+v+sHABDz2mE6rfrYN3nMZv2aPHmDjWl2Z0WHqp+/WkpmQ4oX+HzP
    /0t6m8ZyHqWHnGhWs4Nd8tKl31y2T2DIr9A3XWQFSf36klenW2IXyqISKhFg
X-ME-Proxy: <xmx:i18Wawq8oX-0bgl5hZqKBbJf1xG3pWTFdU72VAYAXGYPBY23MAPI8Q>
    <xmx:i18Wa_mJzJUNSim2QtSAVaWDGfaf3ykWrSXZpuIp92UIvrxX3K1zUQ>
    <xmx:i18Wa3JgMEkqFJeZkiodgXF5Z2e8CqteM0y5fKeZWMQartrZmL6Wmg>
    <xmx:i18Wa0wv7ECauRBU2LyZVSgIP4ZGyI1D8xQ-Th47I8ENINZq_KtFhA>
    <xmx:i18Wa3jwGPexIqOx4uZcGOh5xwQvf5rk9en-akT7EUoBiLnjTu8GF8Bd>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:26:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e13bf5f8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:26:02 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 07 Dec 2026 08:25:49 +0100
Subject: [PATCH v2 2/6] object-file: move logic to derive loose object
 paths into backend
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
Message-Id: <20261207-pks-odb-loose-cleanups-v2-2-7783957b8d65@pks.im>
References: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
In-Reply-To: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
To: git@vger.kernel.org
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

The logic to derive the filesystem path of a loose object is contained
in "object-file.c" even though it's an implementation detail of the
"loose" backend. Move the logic into the "loose" backend accordingly.
While at it, inline the call to `fill_loose_path()`.

Ideally, we'd be able to remove the externally-visible declaration. But
unfortunately, we still require access to that function for use in the
dumb transport so that it can derive the target path for downloaded
objects. This will need to get abstracted eventually, but for now we
simply continue to expose the function.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 object-file.c      | 25 -------------------------
 object-file.h      |  8 --------
 odb/source-loose.c | 21 +++++++++++++++++++++
 odb/source-loose.h |  8 ++++++++
 4 files changed, 29 insertions(+), 33 deletions(-)

diff --git a/object-file.c b/object-file.c
index 07351dd6cd5..980fd18659f 100644
--- a/object-file.c
+++ b/object-file.c
@@ -43,31 +43,6 @@ static int get_conv_flags(unsigned flags)
 		return 0;
 }
 
-static void fill_loose_path(struct strbuf *buf,
-			    const struct object_id *oid,
-			    const struct git_hash_algo *algop)
-{
-	for (size_t i = 0; i < algop->rawsz; i++) {
-		static char hex[] = "0123456789abcdef";
-		unsigned int val = oid->hash[i];
-		strbuf_addch(buf, hex[val >> 4]);
-		strbuf_addch(buf, hex[val & 0xf]);
-		if (!i)
-			strbuf_addch(buf, '/');
-	}
-}
-
-const char *odb_loose_path(struct odb_source_loose *loose,
-			   struct strbuf *buf,
-			   const struct object_id *oid)
-{
-	strbuf_reset(buf);
-	strbuf_addstr(buf, loose->base.path);
-	strbuf_addch(buf, '/');
-	fill_loose_path(buf, oid, loose->base.odb->repo->hash_algo);
-	return buf->buf;
-}
-
 /* Returns 1 if we have successfully freshened the file, 0 otherwise. */
 static int freshen_file(const char *fn, const time_t *mtime)
 {
diff --git a/object-file.h b/object-file.h
index 364b77956b4..d43cc4714b8 100644
--- a/object-file.h
+++ b/object-file.h
@@ -23,14 +23,6 @@ int index_path(struct index_state *istate, struct object_id *oid, const char *pa
 
 struct odb_source;
 
-/*
- * Put in `buf` the name of the file in the local object database that
- * would be used to store a loose object with the specified oid.
- */
-const char *odb_loose_path(struct odb_source_loose *source,
-			   struct strbuf *buf,
-			   const struct object_id *oid);
-
 /*
  * Iterate over the files in the loose-object parts of the object
  * directory "path", triggering the following callbacks:
diff --git a/odb/source-loose.c b/odb/source-loose.c
index e7816df4147..977c7143005 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -18,6 +18,27 @@
 #include "tempfile.h"
 #include "write-or-die.h"
 
+const char *odb_loose_path(struct odb_source_loose *loose,
+			   struct strbuf *buf,
+			   const struct object_id *oid)
+{
+	static const char hex[] = "0123456789abcdef";
+
+	strbuf_reset(buf);
+	strbuf_addstr(buf, loose->base.path);
+	strbuf_addch(buf, '/');
+
+	for (size_t i = 0; i < loose->base.odb->repo->hash_algo->rawsz; i++) {
+		unsigned int val = oid->hash[i];
+		strbuf_addch(buf, hex[val >> 4]);
+		strbuf_addch(buf, hex[val & 0xf]);
+		if (!i)
+			strbuf_addch(buf, '/');
+	}
+
+	return buf->buf;
+}
+
 static int append_loose_object(const struct object_id *oid,
 			       const char *path UNUSED,
 			       void *data)
diff --git a/odb/source-loose.h b/odb/source-loose.h
index a6ae808662b..8d4cdac0d50 100644
--- a/odb/source-loose.h
+++ b/odb/source-loose.h
@@ -49,4 +49,12 @@ static inline struct odb_source_loose *odb_source_loose_downcast(struct odb_sour
 	return container_of(source, struct odb_source_loose, base);
 }
 
+/*
+ * Put in `buf` the name of the file in the local object database that
+ * would be used to store a loose object with the specified oid.
+ */
+const char *odb_loose_path(struct odb_source_loose *source,
+			   struct strbuf *buf,
+			   const struct object_id *oid);
+
 #endif

-- 
2.98.0.rc0.245.g55e557da3a.dirty

