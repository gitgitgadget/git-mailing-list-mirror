Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900210;
	b=R7GPtz3RBG1A8mUB0+iIRd7QZsr4wp9HqaVedo+3+DBVBvuGKJmORacdJOkc040YwwVQ
	 yZeUOU6geth5guWJey+p7OkximR6L98Pt3TC2pBD+jvSsOj0R8/JS7qqugO1sAxRhRY6L
	 GwFZB9glH7mdPxyVsy7K5PshuRZBqqB4lgKZ4m/Xorzg/YyIDL5+QPrvxNjUGv2PvxkWw
	 mPBGhWTIIcPfD2+l24C1aicqHDByOq9juN6k5k07SVaPca/lYC2Aj3gnXQckZlDx2+218
	 WfFvEhmyAENPqaFUd7jhYF7wQ5Ws/TO98qta2ujHqRvxOCWZ+vUxDDz5dPrQvCGgbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900210;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=dhlbbBMpkvacCN79aou2JWdSqFuqJ5iPRwo8Be9pG54=;
	b=B5fYJuPyQAYIq39L+g7zXWrTPSBUHeX1ngyK2X2vDx9cdcWdq6QgIbCFGRm4+PknuMbn
	 03PDj+ZeAsOtzYEKxmnH/BTovNZNsfk4fh0DN8KR7iRn2Qyaj29jx7k5OqnvitJoQ6Hh5
	 EtQjMj4Fyd00Oeb4aJXE91sVs3S1ZuoTwIaiS7NZvfNRmhhSVSRWf/eblrYGw0Zhxwks4
	 CoP45xtt653I55wot/uQ3Kltcjytbzr9VyzkQHT7dAi4KO19ndNjVCtB+/N3mNQwxzArw
	 FNRkInn9uG3S8OYBolCemgGUUhDvAreJbvjlVakq+1/Xv46G3BwfyF86yv8/Bgv1ESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="W/QAULyy";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3x6e0vva;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BC7606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=W/QAULyy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3x6e0vva
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 44C1914000DD
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:56:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 10 Dec 2026 05:56:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900209;
	 x=1796986609; bh=dhlbbBMpkvacCN79aou2JWdSqFuqJ5iPRwo8Be9pG54=; b=
	W/QAULyy1KlNEKid5L/C2J7/a9gAPcAfWAXrAky1y0LaXAMdzHQtHZlQsGAUJoOY
	sWtfjLriilR1h2Cdlq+iZJ5KvtYlYcyPNkD7dWDd2NnRw3CLV24retZyv0D3pXPv
	qAOkQ8jbkCWH1MiHdFg8T3ZP5RialmF/NoumLITGaiNbg4ynp0tvj3wZwT4B5mQh
	Hz2F74aEEuWn4DYD73HY8qFZ+3r9rjvUGrmygkFrEEYiuS1AnLnXMVTLliWorsrL
	ij9Vjd+dmjAL25sJrV+OXCBAMEUP0LixDag/AI/iINEdM8z15+s9MprR80dRDFOV
	jstF0ZOm5/SVzdPELw+E7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900209; x=
	1796986609; bh=dhlbbBMpkvacCN79aou2JWdSqFuqJ5iPRwo8Be9pG54=; b=3
	x6e0vvaTilhD2DfpEEhM7YIM/ngH7HV3mw9FjpN5cAT3+ujFApMf/TDHShCZXK21
	B8ykCMewNcFU+hzFfhjBHPloZIgk1VmsugUxLEsERShccSo2S2klRk4QcfXuhpiv
	V0G8mtqVdiHnVBS4fv4CcWr5qfJbN2aiZR4fsnPCVLDl+ue3KULmZUgH/7dkiM+R
	SAKxnf9b1p5CdHuqGjIdSVCaHSKPfjPLUepT4ln5hFVx3UnomBOXr8XizWWR5se+
	0ZDySJk45iAWsHJnJY1OJZPXctldk/PT5r7ys+GC7vGJYVoRNfUXApx7yIkXqSQ7
	/VqQ7DuaShNmXiAlxNQbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900209; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lrBXfdj5RNa6XPFCqM4DD3EcTEsHdInTpC5yYCS/0RO+m01
	A0LmMObIRHFzJToepDh46AcH/3EyVRC84IFeqeatGa0u7HbZDtlC62ApO+r243qP
	HDTM+fA9DMCj4ZwB89XL3e9XkUTMeK+rDam444CijeFbIvkvllcMf693fqGX/Ou4
	TFMMhDvTAyXYNVe6Ot96LLX0iPjrQfnguwdEBisBup+CdXgoM0wMxrTWiI8ESLhi
	vp5PTEW7rL8miyHjSOsgLHgD6LsbEfNO9F189JW+htDEDTYzF+y187dc13SMYrt8
	4rvduJIQTyQhYFkXkbm+CFQRi8+fNuDfemDk1lA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:47tZhy4uZaVGGjSUPWl/Cx0bpfuy+2nFC0jn7soFpIg=:EGIDlv8sdJDSXFSF9daeusMTA2i28FPIr5l5zJCMOMs=;
X-ME-Sender: <xms:cYUaa4fBVv0pVm2u7ltovbYO0uCB1ASlWZnTROoN9xvxoWGKZ6JcbA>
    <xme:cYUaawNQ1yLctiflkTkwlDHWGPfMqLzIheYWMPvE7YqlA12vfGi2bU_CWemPPH2we
    XA6ZgzSSEhYvv7XGB6zziaqWbjY6Fv4lRzDgLPkoZDYFVbXJrZR6w>
X-ME-Received: <xmr:cYUaa3K5nNhzfnPeZn6dCjhdAVnk3RiO2BY2afeTMuwwWPCjYPoHwmHMRjj3CgApchqibw>
X-ME-Proxy-Cause: dmFkZTGbf44sEPS+tfu+Yx+rTZ01RTHqWrRwD1S7jh71rA2KUXGO9tz8V3dYC2KOhHrJUo
    jh4hY7Lsfraa8fl4s3uzWOfBcajna4kLj6ut7CNPkl+Lidj1mIp71rymVUbhz6g9mDlCoI
    pDo3b1op4zVTsywSGOZMaGgw+uGFPXtf5Ub79LmRKbc2Tm5ZglkfwfiQAPadM0+7mmidax
    ZhRyB83F8jUhOUYjoVRC5mjQbQXDJoA81AhIMWK7DSRwyXx6XNhr/ccFfuVzVr5p+F9WdB
    KxlEwumQPeVnSHEC8DtaVhYVdKMMdzPoImJjnzRF6AHsPpuiklLrqPw5lrU7e4fYf2VVVA
    nqn9Q3M8AgYU6ZlhPuAsDhCD48kks0YbiCMl/p1J6ON0gbH7S7y/6T1y61QvaByD3H5jsJ
    4BELpE5BIiUdWiCh/q8c0ctnj07W60d7PGRUMpzWb8QuYvdMTWtghYBvVkboEj5q+/iTcp
    kbty8VWC1evsiKHU501xVBWhDjL+ilYf8yND2EabaZUzKecPJ1JAK8JmZPkSvCHCJt+ghh
    +79V6VR+BdMgLfY7ZA/vIERbY+UcxqwhSdYt2NlXuaSkNwN7xzE7ZGZQ3RglSil2pvh1bY
    A5tHaUh2FvmUnON6o0OQV1kOpj+oxYaYin6+iF+sMRDuqCxulDnH4X7xVFoQ
X-ME-Proxy: <xmx:cYUaa5GqSQKLl032hN6MzITEOyT4Dne_x8FtOiB9nlqO9G9sFCwFSA>
    <xmx:cYUaa3RjDg6N_V-s922E92WshJ7N8OpQVbkN1oebglu2x4AI7vnHyQ>
    <xmx:cYUaa9F7As6GXwGpPSPl6Q-DaFB2ms5pxUVuAp45RMKwPIHdFZ7kgg>
    <xmx:cYUaa78wjTA9Nia_vRgA4NnO-v5orz8650WxmTlm5tiYpPUspi-OvA>
    <xmx:cYUaa_M8GMC94BMR_HkeVRDENIkLnBw3zqhxmsej7YksAw8iQacofh8f>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:56:48 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c844cbe7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:56:47 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 10 Dec 2026 11:56:20 +0100
Subject: [PATCH v2 3/7] fetch-pack: turn `fetch_pack_fsck_config()` into a
 config callback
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
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-3-d6e98cb12fbb@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
X-Mailer: b4 0.15.2

The function `fetch_pack_fsck_config()` has two users, both of which use
it as the only callback to `repo_config()`. But both of those callers
have to provide a thin wrapper as the signature and semantics of the
function does not align with what `repo_config()` expects.

Turn the function into a configuration callback so that we can drop
these extra wrappers.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 fetch-pack.c | 17 ++++-------------
 fetch-pack.h |  9 +++------
 transport.c  | 15 +--------------
 3 files changed, 8 insertions(+), 33 deletions(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index 0b70410f74c..1299dc2794d 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1934,8 +1934,9 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
 }
 
 int fetch_pack_fsck_config(const char *var, const char *value,
-			   struct strbuf *msg_types)
+			   const struct config_context *ctx UNUSED, void *cb)
 {
+	struct strbuf *msg_types = cb;
 	const char *msg_id;
 
 	if (strcmp(var, "fetch.fsck.skiplist") == 0) {
@@ -1961,17 +1962,7 @@ int fetch_pack_fsck_config(const char *var, const char *value,
 		return 0;
 	}
 
-	return 1;
-}
-
-static int fetch_pack_config_cb(const char *var, const char *value,
-				const struct config_context *ctx UNUSED,
-				void *cb UNUSED)
-{
-	int ret = fetch_pack_fsck_config(var, value, &fsck_msg_types);
-	if (ret > 0)
-		return 0;
-	return ret;
+	return 0;
 }
 
 static void fetch_pack_setup(void)
@@ -2138,7 +2129,7 @@ int fetch_pack_fsck_objects(void)
 
 	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
 	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
-	repo_config(the_repository, fetch_pack_config_cb, NULL);
+	repo_config(the_repository, fetch_pack_fsck_config, &fsck_msg_types);
 
 	if (fetch_fsck_objects >= 0)
 		return fetch_fsck_objects;
diff --git a/fetch-pack.h b/fetch-pack.h
index 6d0dec7f412..04ab3bf34eb 100644
--- a/fetch-pack.h
+++ b/fetch-pack.h
@@ -110,13 +110,10 @@ int fetch_pack_fsck_objects(void);
 
 /*
  * Check if the provided config variable pertains to fetch fsck and if so append
- * the configuration to the provided strbuf.
- *
- * When a fetch fsck config option is successfully processed the function
- * returns 0. If the provided config option is unrelated to fetch fsck, 1 is
- * returned. Errors return -1.
+ * the configuration. This callback can be passed to `repo_config()`, where the
+ * provided value must be a strbuf to which the configuration will be appended.
  */
 int fetch_pack_fsck_config(const char *var, const char *value,
-			   struct strbuf *msg_types);
+			   const struct config_context *ctx, void *cb);
 
 #endif
diff --git a/transport.c b/transport.c
index 4491443b28f..516df484579 100644
--- a/transport.c
+++ b/transport.c
@@ -173,19 +173,6 @@ static struct ref *get_refs_from_bundle(struct transport *transport,
 	return result;
 }
 
-static int fetch_fsck_config_cb(const char *var, const char *value,
-				const struct config_context *ctx UNUSED, void *cb)
-{
-	struct strbuf *msg_types = cb;
-	int ret;
-
-	ret = fetch_pack_fsck_config(var, value, msg_types);
-	if (ret > 0)
-		return 0;
-
-	return ret;
-}
-
 static int fetch_refs_from_bundle(struct transport *transport,
 				  int nr_heads UNUSED,
 				  struct ref **to_fetch UNUSED)
@@ -204,7 +191,7 @@ static int fetch_refs_from_bundle(struct transport *transport,
 	if (!data->get_refs_from_bundle_called)
 		get_refs_from_bundle_inner(transport);
 
-	repo_config(the_repository, fetch_fsck_config_cb, &msg_types);
+	repo_config(the_repository, fetch_pack_fsck_config, &msg_types);
 	opts.fsck_msg_types = msg_types.buf;
 
 	ret = unbundle(the_repository, &data->header, data->fd,

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

