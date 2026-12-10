Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900202;
	b=20omRAIaAWCg0ZTvBol3/qOzQChwlavd0fcWVkbnBuyfRe04aI4DjvpMebHD8tUhsUu7
	 WYEXrWO6QD7tBVtVyc2qiJjQ8SqfVpDkJEQMA46KRLxFdML1v6SyKQKmLm4qjhsvztZFc
	 YbEzXmvtYr6pcEej5Zl7EWSii+QhGLVWbRufxmoLqb7u9ViER7toDmmxQFo990SsOy6Cy
	 /EdmWeg1lSgExRLyXNj89X5OrqZJ6PQFvT0XxL8Su7rx2hlzNTnLe2ztCHikTR1cQNxKo
	 m4skAnJfIsTjTLGiT3psjqSfekMUHyGkbs7ZLZJ9tA8f8pigYlk9x0da90FAwMk4CGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900202;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=QY/0GI31QSvCtS4hsyPXsMymT03oLdS0YDQQqFnF6mM=;
	b=I7OZ82n3/6gwaB/lmoncjZsgF0PZPKQjJe6gg4zzJeSosBv3L67gBYdQZtuclwiTgYM7
	 IPANowt/lMienGrEsLrBqa9821xmwhfiMkhMoGW/fmZhbYjFijq97wAlm2yQh+EIL5q65
	 3f7W2ozChHSzBH17WhodPElc3u22G4rlT7cSJf2qDqWRw1WIIlKEizYjTKDf/uCBF97+T
	 IS4/OPlLhlYo60AKi9Va/HEJbK5JVs6oDLAKtCirDdzZ33J4NnTYFvn/ZzvtR0tXKS2OA
	 UeQcGcyiYELDDCSrCLludIU6hAO/wHlty56xMqyRLLfaTfVvUaI7d5LrlQ0xVYXUAaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OGWvcbyo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SouG7WHk;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C0B606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OGWvcbyo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SouG7WHk
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 9E993EC0312
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:56:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 05:56:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900201;
	 x=1796986601; bh=QY/0GI31QSvCtS4hsyPXsMymT03oLdS0YDQQqFnF6mM=; b=
	OGWvcbyo4ZAkNsGVy41IO8q3f7TmWmWY0sIpTCNLtQ8CkhWaJ2wMhVaq5pcgeoGm
	FVOiUH1YxObQcFkItc2m8oVa9p4ObsHUXy7DbKaHbzgTxxyvc1ccevN61gb6bari
	9r0cBAA6RMmmnmNhWMV5Pcg7NwdX1lwIAuMl3Upxi8uuCzdHput27hTkMC46T8Ty
	vZUYZNLyUCRusQcMeLEsmB1fz8/QygE/213awcpmzJJN9lbLyLnSnEPMfcAiJ6o5
	tev6pqRqFbK3Ekvu0d/cfxFFNPbK+dJtnutbgUYS5JYNqR+oPf+I6rttnej3A7Rh
	7kj8daBs6EsiqXt9nJwsWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900201; x=
	1796986601; bh=QY/0GI31QSvCtS4hsyPXsMymT03oLdS0YDQQqFnF6mM=; b=S
	ouG7WHkqoIBVD4u9VLM9pswv0oLH3Cl6hXXG7d38zsVckk7hm6rQT5/yyKuqptrM
	ZXy+LeFId/v4s4HbysfV3Pjb7DR1hWmwEKgi1+hn8fLbgREhPalb5s0PPwb83hJB
	LFhrcbW2gkViK1vaWMq+ASzwQhlx/lUW3s850cgo41VRgRRNKp2UzqrfDnu14wXw
	aZEDXSZPkThFclft0TXPZ/dLrv5G223bzurtMSnoBT/lHj56s3sjvRSUTGFpfNcQ
	eZdQEamtWpD6QnavaAu0SsJpCLik1A3g0oyXqEMA5NjRwWW+TxEPP0jFSpa0PmVF
	ufw/f1wA6VFQCeFojfKYQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900201; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hQidjyfe0rrHZqjoeCmPq4UYHbCttAeaNtb7l0VqVsQld02
	SHpDEYi2sws4TFzZ+OrnamRpV9buh9QSuiKPtw+7dWg+i2uMVJo1OE4iT0p3S7wI
	23FYM8ewbNPIYriXzH2LOVZQz0lCVf2O/8wQGiKKVX0NNLHHcl1ylpbBNkoyQwjc
	oSw7/cPPxWKUu3IYnAqaBt7U/o1gVQDzkV8sHgzYurnKsljKtx6WZy5CUeE6Z/Fu
	Z1R5IYWgTMz3H7ScVK0XHO8QP4oCNt7QLF/NUx4SAfYncSl4nzfgX09SefPn8MLX
	42forri7D9yLbUhetyojTmac6QsMQojgNKeA6Gg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FIt0lSLB2tQ6DVov1EFNqVFMSMwqiZyBkkOVtnsv4Gg=:v3k1ObcAvDi4atuVMArmptdBTZQ0b+8JcpvzJ94Vfas=;
X-ME-Sender: <xms:aYUaa_EbDkXhLUEKWn7zZFLDnTiFwPScIw_Rk34cBzZl8B5VtpQ9HQ>
    <xme:aYUaayUL3Kyap_OuzmvBBvNXxMs6vunIgtZJykSXJgpwASn0JZSDUjnb32hzvYZ5m
    2_FJDyDVUr3utLCKftwY387BOPJMtuVn6Y8b5yFhlvH_QPqncgwhDg>
X-ME-Received: <xmr:aYUaa-zyGNwK9SORHnh7Qyt0jJsVgQvQxDFgBj6bW1aF9lbeRtXDnC1mA69U8E5dzTncIQ>
X-ME-Proxy-Cause: dmFkZTGAxlNpDl+vW0n7h1Mri0fC7R3/bmo5I3fQOmE0gc6WeC97Uzm3C7YySnpUwPlgS+
    zjXLmDnzWeSf/x1ijbFIl8PbxwS4FWwfiq2ckuiV4K40hrHBq+WosQGEfAiy/K97/oqUv3
    JFQ9+CvxijyyRYsJGG0gg3eDUGaw3A2m/XN9+KVSo4oL9GW4VRXH0vngXI205bFg0DCk7i
    EX661ig7i6XxppFpvkf05SAYZI+qC7Jaw+APw4SZYfvXM4uKbk5FBF9arUeMsA2Hl/glrM
    coJcXH07mD7tsF5L6uD+IhTVjtGo4p8+vn1Ga02s29zVKkBrkrvePcryVM9i0rqtUWThtn
    GxTubdfedeXjuvyzPGerC3ncd+D+iPiTZl56IaTbrnFAWcYTJm5saucFpwwJ1fP5XcxDrs
    2neoSHi9pwcOImixuXdr+AYBKmCuFBc6tZy6aOma/9hgE73xXotxdlnZ3T9tjW+RJ2cJk9
    JRzTR/JKnx3+zx2cHDwlGXtzU/tnzLe/zASwY7KlKOiVR2uEy+Kb7D6PelVa1NVKYb5aYq
    qxC98YVUEbD+BaXWEvcm5Hg+D78JzvA5zidYGtR3ZKDEwaS6puSRFMCv0vMxu+Q4p6MB18
    p5oXPw87GGID1I4DVEG/sdgPYObq94AxyEjxe+Y1dk+3GVc+AQJIHt0IqM/w
X-ME-Proxy: <xmx:aYUaa4O_SeJMiCR4ytP3IUWTEQsptnX1358unhsn-Eit10Kvy1A8dQ>
    <xmx:aYUaa366AKzf45zS-snrrJ965EI5TdwpH4XNEQP6CDgKK9lMxRT62w>
    <xmx:aYUaaxOHnLFbyNLuHt67liQ4sgtOya8ezBzTN2H6HguPG3IK2abSbw>
    <xmx:aYUaa9lHGRztE9DBbnXOe_a_mgUkJ-aa2hWsBjPuajRetNMuN1r9sw>
    <xmx:aYUaa_2tqRIAKk1iznP_ZiG2AYvukmjOjv-Rs8-q6uDzR-O2JVkDqN-7>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:56:40 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 35418fda (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:56:39 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 10 Dec 2026 11:56:18 +0100
Subject: [PATCH v2 1/7] fetch-pack: inline `fetch_pack_config()`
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
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-1-d6e98cb12fbb@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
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
2.98.0.rc0.336.g4424ad2c13.dirty

