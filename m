Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257643;
	b=qItkA5oAhVUT7dp/3LWRWNHP/GReFFw/Eq1yFvIQTCaNoLFYw8bGrOrPNIwjcMOEQgHk
	 lP0SSh5tORgnoCIx1q/efVzh99rST7r07Nh9hPJ1TzfLvsk9pY+gtaDSlOnSNDIRyQPA7
	 Kg/tgBZY+zC6xertpNO5DnYadvMTygu46D+gZETxKr7PCHkWD72bRWLoilAS9+JJ0vhXz
	 wTlwJMXqmqas4riLk7VP/Cm3/C0zdRvge8EOrXa3+zaoH0wcwb8xCQbjYuwmu2OKkh+al
	 duW9zijiyVb2CD4u6HN5W5fqvocEEO+8MvheCBkj+e+4V6zn2M0/Kjh82B730qN39Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257643;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=2W7VlTifA7tkueZuXgvWj4aTx9mk6T8pE3PEmpdYbKo=;
	b=nm16uAPWXnG4pcmj7lL91RAiPWWCRXBo/Nnm6p81KgkMGSUu8ouh0qXRcq/lXFF+ed4P
	 u7VPeksmI5ERhSYyuCrRsks8kiOgNGoK/bjXFM6oHTCs309JM09e2mvdTAb4M0BH/eRHi
	 i/kESKXg25WcbKL+gCgPCOxaeDJw//ytPvKW4cJcl5VlmYNCJ125mGWBXjR59oTBEMlm4
	 d8hCrDNE5e/qeYZ0I+qz/lzZoJvFKGPEiG84VasGcAYdi7PCucBB77tS1XfPLok8FSlvG
	 qUVpyzVj59kRlJnp+tj2o7e+BnD05EOY2ITAl6WWyXyfW3xrYG5eCeL3/HnivAShMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fp82ovC5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NQhwFl1v;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDDA606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BDDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fp82ovC5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NQhwFl1v
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 86E13EC02C6
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:14:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:14:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257642;
	 x=1797344042; bh=2W7VlTifA7tkueZuXgvWj4aTx9mk6T8pE3PEmpdYbKo=; b=
	fp82ovC5IpZHmFEkX3G2VSPSGHczoqzHlu7f543mhA2dO7pB712MO0E6g+sISM+s
	TBN23rJA6evx+EeezNr9q8OhyYpZ6XDYwmiXsRLoUV8FDJhPgpeRBV4CzgurxOLq
	eP6nVXG820Hd9UI5mlLqqPnF9WA9So1nlh+n+Mtr4MSOtG90M3et8xtTyfbumpux
	otMKB67tok7qrspsRhJaeRZIvRChFUrwoyndBBnXVRJcEY+S4g51nzdcIpiZGRu1
	qhvXMoDAXzStklXZB/Ywa3dEfSyFnd6ncd0u7E5R/Bfk7Fi1+wT8cSsH36SJcKBA
	Oh9B3CyktN/aJPnktDhBVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257642; x=
	1797344042; bh=2W7VlTifA7tkueZuXgvWj4aTx9mk6T8pE3PEmpdYbKo=; b=N
	QhwFl1vucHnuH8y0PcoA+PsSwUZnTsbx9hJYBW1E6r33CltRrVwHhy83oKmzJL/q
	sfkTYQmb1bc27DypxeYfwECpf2ZZyIF/NfcOq5/O+S9cOwsuCgex3gBnHL82sFB1
	pz17vy++QCS7vePC7EceFlgm7Fio5wQO2JzbsATvKASk2baPFJ7hpSweNs1DrCG4
	AlKhH5X5iXb2pBs8g4e2+bCF4lpMro+HgasIUQCANoo3yy1v25q7wutbk1r+0U8y
	6CpsrOmvcnwhJTP28OGJIw+0BPkKHKhwNSCmD0d+5awCifL8wrX65NruJ/apn+W0
	86CnzoXGfA0pwqno3dp/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257642; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lZcwR6f+E9mXGmUCUQUdBMLb33VoO5DWXmgkAKTuVFE0Tpm
	c6PzwKHzaoaMZ5nWBUR42Cj+/7d/xjlkNN1lEJB9fSIu6JKWwwxF9jZQinwtgLR8
	Azi9ZHuE857Hg6d2KnGqDCxtJncE7j8acJ1IoLIImZ9Ik+JUxqLYdA3FaOLMXdcO
	AcEUyNdcNIr5J0hm9NGTtioUn9X9SZImfLr2R4PcSSe5bfe4vJy/PRVvvdANKH+r
	ujlCdpi+iJN8a3r4keqW83SpnvoG5aZ9i16MASxFuuVXvnVzzbsZo3Yct1mhuToP
	A77iiZtF0E1yATy4Ec1r4S2C75QhakrkU0lQGXQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4ZPBURnRfd5tgJRWmDhZzfNYQre8X5IDbIoky7/fv4g=:31ohdrNgdtqRYYh3e93RVsSGHk4GEmtbi1+RZjPh3vc=;
X-ME-Sender: <xms:qvkfa6van2K_5x4YgYoxDV63NhTTp9sRCKeRoLHnjSjmoFuTmoPLZA>
    <xme:qvkfa260-y1v0H-U4Z8uDA5QyEwsGPcF6dvUl4uW1blSMuSUBmxGi8RRILALbqr89
    ApRU4jqvPDN0PxIs-Gjjg0Fm4iswvugnVXga9RfdXwp8LfWSFHpvV8>
X-ME-Received: <xmr:qvkfazKvLKbh1PuBEDMpheYU-rE-_YI8SQWYEBuZqA8_Jh3FqK2peQ>
X-ME-Proxy-Cause: dmFkZTEAYSWvaZuXCJXcDw2sqjNF2vpOd5t+BeHYjmjbDqvSTJumjxZwFPXnCO25lly7sg
    7c5EDmM8ZQSXeqyYPLU6OwjkvKyi0SoLbXDRnKMhEMUlHXk6Jwyd3qLnFbQNxWMqYKKh1E
    jLdGArGY1KvnK4SCtRIAS/zc5lPoXMTzHihBlmmk6eNs59gFe2UV6ssWa2IgzFg6lMwC0a
    4L0XnriCM88sQgaK/hg2Ts7KyDpC9YDog7HJWau8z3QL7iFr1DdAaiZ0O+8tI8hyxm+rDH
    /0sOfEyPDjCMhGlhVa1o1N12PpaRD8qnDQtR+QGSMHELW6ha3yIOtEKjY3d6hE0SYk7FL0
    3m8D3BYplSGlrDfJUR23tiKiten7bPgaRBOfhwtGRwvmN+R4Hoim5ANIF98/R58lsZGDCm
    nsMytNFUh58g3fnokDWuywUuNgPMxCotTMsnB+8YP01V1fnAOUuV59bDTawbcYWL67Ycrj
    dQYdHhzrodam9GMbXXLRj7/oCDTgmQYChLhmoDwtJYaViMZqriydrcs7qp1ZH87dgJSKWe
    16NsU4qTXzXB6nJ1SNh5w/SY6aNd1ax3aoSbk3H0kHLZ8AJLr78ZrFf0r4bHQt8Hppt1s8
    B8I/tydyqHYybQufBaSjWSU1vL4qfxEecwPmKlyMn9KqUo51S3aYTrEgf3LA
X-ME-Proxy: <xmx:qvkfa-4HUK1RjwoFKBTKCz_X6pmf3RX9wp6ABZwwLUYGhHIdFnGRCQ>
    <xmx:qvkfa-yv_M_Cbrpws_LKuuqBbcdVzIJkMUztYdAaBWguRj85Y5TGZQ>
    <xmx:qvkfa6ZwxnR_M_bUQP-KFgBB_RvZ_eWhjyxHBzatdcGWvBdq7koXYg>
    <xmx:qvkfa4QkjjzrKt6K7YoWArjKNbQk65piosiYtbKxgIa4ucTf6FATJQ>
    <xmx:qvkfay70_1YtqdEIbifoXWp3LFNH7bXPqkEp0vfpyjdEf8D2d7QLf7bI>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:14:01 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8c11128d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:14:01 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:51 +0100
Subject: [PATCH v3 1/7] fetch-pack: inline `fetch_pack_config()`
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
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-1-dc9578082a01@pks.im>
References: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
In-Reply-To: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

The function `fetch_pack_config()` has only a single caller,
`fetch_pack_setup()`. The split mostly exists so that we can
short-circuit in case we have already set up the configuration in an
earlier call. But still, having this split across two functions feels
unnecessary and allows callers to accidentally call the wrong one of
these two functions.

Inline `fetch_pack_config()` into `fetch_pack_setup()` to simplify this.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 fetch-pack.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index 55d311c0c32..8e22bf2c89c 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1974,8 +1974,13 @@ static int fetch_pack_config_cb(const char *var, const char *value,
 	return ret;
 }
 
-static void fetch_pack_config(void)
+static void fetch_pack_setup(void)
 {
+	static int did_setup;
+
+	if (did_setup)
+		return;
+
 	repo_config_get_int(the_repository, "fetch.unpacklimit", &fetch_unpack_limit);
 	repo_config_get_int(the_repository, "transfer.unpacklimit", &transfer_unpack_limit);
 	repo_config_get_bool(the_repository, "repack.usedeltabaseoffset", &prefer_ofs_delta);
@@ -1991,14 +1996,7 @@ static void fetch_pack_config(void)
 	}
 
 	repo_config(the_repository, fetch_pack_config_cb, NULL);
-}
 
-static void fetch_pack_setup(void)
-{
-	static int did_setup;
-	if (did_setup)
-		return;
-	fetch_pack_config();
 	if (0 <= fetch_unpack_limit)
 		unpack_limit = fetch_unpack_limit;
 	else if (0 <= transfer_unpack_limit)

-- 
2.98.0.rc1.299.g237ac43ce3.dirty

