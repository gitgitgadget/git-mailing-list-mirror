Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900206;
	b=d47iEvvvJObUalN73Rbk7/92IC2QqHqAk1PJkOWHro80peVHwjEWP+4K131SD9yLRnEp
	 +4ILexTjsrNLpPHlfOmLAScHKfmVrih5NQ3SRlPrmnqMKXb1Y+1PQVbIxgvB1GzGF3m7h
	 xBtWTE9+46kQ4d8QHpedNcwBMiJMGVhOwJnpLuufLsmnXBxycJDpnunYYCyBc5/A3cn1i
	 2y6NYKHJESqBQ6wknwKXaYbVRl0pgbV8i/HbvvVXNbdG8QvLnamZsKvxwvotPO0Cdo/hD
	 hyIhwZyexF8J+D9mwbdFaD7UkDejg7mOMoo3ibysgFRBfFaITB6jiEKk7hH/bMgGprQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900206;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=NgRFtJ+pAMWUTiKZdMip+yMaS+urgcIvllauRy4GPT4=;
	b=gCJoTs/QFW8ymEVoyUAtI0xxKmYydhJrbjsV+izog+nF9Et1gtwQd2wM93uhTKGhXEjS
	 pdwmhD//d8ztODQjHP1zCAGa0FaDFXK+EZK+MbCYrfQhoyPTR7QuAoATem+bdIvGE5zix
	 vPFww9jNPk/YGbZ2B6YNk1/IhK7dGxZ2SVc9NQX0Ht6WSfmPg9G6kQE3mQcFZ8t8lzzPj
	 hE+smyqFmwHrGDgX7lbRUtFKsn+OaiGjHB9DroHbzCZ+lelBp65R9JfKKhY7ZbgV53L4u
	 uifWuUAbOLo/qin93elOANKKl976aOGmWjPS9pRG1QuvBotT/W9GTS9eGcQioFmtrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S2y943Iq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hfUqy6zo;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D233606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D233606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S2y943Iq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hfUqy6zo
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6C25D140018F
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:56:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 05:56:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900205;
	 x=1796986605; bh=NgRFtJ+pAMWUTiKZdMip+yMaS+urgcIvllauRy4GPT4=; b=
	S2y943Iq7PMxK/NZeoNRE4Ext/QDBuGWqZg3DfkNsikWYfSSal4PCCMqJA91iCKJ
	TFnVTjAzXsZXm6uK/QQBBQzLNAXf6GTuVxacHeIiy4jfP2G58A1+vi1YG0Rn/CdB
	py2ZnkfwaOtLK9tdJaZQ2oAqpdfqYdQAXfOq+NdBiYcQDmRk2nsZxi4RCBv3gByP
	b4a82drRGCoeAk7Ez7XbEiBostj+FqZtb4OHTmOzZiTBD7cwamlyrgJLXmA4VG9/
	uIETjzHIOuMf6LDdcJFTyfbvKDAhFV8ywgTiK0M549gsnfZ+3MxAakwG8fyjdgf/
	Y77qZFxvHc5WbMVlt1TpZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900205; x=
	1796986605; bh=NgRFtJ+pAMWUTiKZdMip+yMaS+urgcIvllauRy4GPT4=; b=h
	fUqy6zo+/jVmB8bJ5Edb9o+W4eBJHJKBw4QD23YBW4dlPmGPYmpwvtWBNu+0AXfZ
	wpY827le1dLm8yJXZiQqVPkAVkXVQSQdr32WO3BkLUKxWG+tjuOtSp6Nl3GAuFGr
	cD9xgw1kfI/g6YQjhSJH0BgOvLUAH/WxS6Llck45jQOZBT3cN8ARZRw2h+EbCi2p
	XWOA46Z1YLRhvfN7pyb9S6Ig54RCoCKFFYJloHj8rbdVBgVZbssAhlrte8MumqEM
	8XM2siN+fnV4YveWrc2LCZoM0XUDrUuzkC9nXj42zLnZFO0ScXEMrhlhLyAK0luF
	KVVuO/KzstvWvDhF5d/Lw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900205; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:m0ntszG3uXFv3Hal7a0EnOXEw9VDqFXbTnO06sIJ1jEZ0nG
	enCBXnU0Qa4fP2NvHX4gYyhA6uxIuQ7/LbzrqCjL0pb5EZssGJO3TZ+Lz3puuvcl
	mU1k+whLxGmIGzhyPQBeWdPkNpjIsinBSzHqcJ060xRMk08tq8advaH1a4uAgXCh
	a8uPzz1L58N2iJqQ9FXLDw0/v5m3TESl660Z1xsXIRAugp2fRugYLxAVRKkf04lK
	qHI4Ptj0pndp9hwsevbbEGwhcjpNKY2MTe5VYHoDOHBBIwUjIjp5XgeKteNbFguk
	bNMSmvc4/XyYOyA5aCUm86ydAdxgLez2RvHdvww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vPktFJwzoKURSlU7tki2bjodMXuLNTgEAFiKIOFMXOQ=:Yir5nTEbP6UgtG0DEPmS4zfq68AJpvaGg+W3hl0N0RI=;
X-ME-Sender: <xms:bYUaay-1PHEUSjvx-t13UETRMv5rK_HHilm0L_3zHS0K8gQOZz1ytg>
    <xme:bYUaa4v-iGMzBcXk8STWfTCXsrRhC5gcNtx27TazPKrOnlL5QgrxsRB-BGgTug2Yb
    1kECBfBkHHD-D1lekH76aHkAhw1B2rufyGHpyVr8HXtM5bSNcW9MQ>
X-ME-Received: <xmr:bYUaa1o5ctxlLQfE6zG8I-inXvmuuyp7DIbsLJOwp3EuBZtxremhWwIY7mizfSZOE5W25w>
X-ME-Proxy-Cause: dmFkZTGbf44sEPS+tfu+Yx+rTZ01RTHqWrRwD1S7jh71rA2KUXGO9tz8V3dYC2KOhHrJUo
    jh4hY7Lsfraa8fl4s3uzWOfBcajna4kLj6ut7CNPkl+Lidj1mIp71rymVUbhz6g9mDlCoI
    pDo3b1op4zVTsywSGOZMaGgw+uGFPXtf5Ub79LmRKbc2Tm5ZglkfwfiQAPadM0+7mmidax
    ZhRyB83F8jUhOUYjoVRC5mjQbQXDJoA81AhIMWK7DSRwyXx6XNhr/ccFfuVzVr5p+F9WdB
    KxlEwumQPeVnSHEC8DtaVhYVdKMMdzPoImJjnzRF6AHsPpuiklLrqPw5lrU7e4fYf2VVPP
    J77N4MBeyLOfSeCMxRgcFMhvTTD52CaG64f2lmFZO+DcvGU1GtGRVIwNUudMzYsnv9LPQo
    ijC03QabekA9u7VIizQpO/QMqAWoip2kS8J5k2mYlBdEoDT09YrPSlezFaBrW3QjapN3ne
    qrSYIdVUPjCi9D44WXRiCQkIbn1+1wMTrE/lWBeeCW6klEAOBcu3xDJr7pPuJ7T0GhkYPB
    qLQ4n/JnwzEQIBWNmFrJbOWMCsZ4VZVOgdJlusI6f3JrtkvsDystO6cbochjWMlQRBtN+c
    T3wDmAIAVvVfKAXG3KNuGE+alViNwgMZp8nl51euOztrUtxdpXQNluyZh1/Q
X-ME-Proxy: <xmx:bYUaa1mQ-47RgdXV9Ky1CCbXZPX1QM064CZD_AQCvHUidkaz2mqc0A>
    <xmx:bYUaa5zpng5NcvQJA1SU5u90IgxNtX4lMlf7nEZ_gvI16P-3k_O05A>
    <xmx:bYUaa9mK80ArKz8XW16Ezr3HwOPvY4AhWPY-ajHbREJVHWHHumfjvA>
    <xmx:bYUaayfHEYAREMDo47i0INvATTvc1FKbVtsmP966cIdwh9AcgaGR1A>
    <xmx:bYUaaxsrX--cZMPvyDm1YyMfwTN9LHTQEXLIqoUBOGdDl4fmvm4JZkeL>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:56:44 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 842f0710 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:56:43 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 10 Dec 2026 11:56:19 +0100
Subject: [PATCH v2 2/7] fetch-pack: split up concerns of
 `fetch_pack_setup()`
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
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-2-d6e98cb12fbb@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
X-Mailer: b4 0.15.2

The function `fetch_pack_setup()` is concerned both with parsing the
configuration that relates to how a pack should be fetched and stored,
and with how we should perform consistency checks for the fetched
objects. And as `fetch_pack_fsck_objects()` requires the consistency
checks to be configured it also ends up calling `fetch_pack_setup()`.

This mixture of concerns is somewhat weird as retrieving the config for
consistency checks is now full of unrelated side effects. Fix this by
moving the logic to parse the configuration for consistency checks into
`fetch_pack_fsck_objects()`.

There are four call sites we have to worry about:

  - We have a call to `fetch_pack_setup()` in `fetch_pack()` that also
    used to configure consistency checks. We already call the function
    in `get_pack()`, and we don't access the configuration anywhere
    else here, so there's no need to add the call here.

  - We have a call to `fetch_pack_fsck_objects()` in `get_pack()` that
    also used to call `fetch_pack_setup()`. There's no need to perform
    setup again though, as we already perform it in `fetch_pack()`.

  - We have calls to `fetch_pack_fsck_objects()` in both
    `fetch_refs_from_bundle()` and `unbundle_from_file()`, but these
    callers don't care about general fetch-pack-related configuration.

Note that this change requires us also reset `fsck_msg_types` before
parsing the configuration, as we'd otherwise potentially append the
configured consistency checks multiple times. This is quite ugly as it
is a non-obvious interaction, but this wart will go away in a subsequent
patch.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 fetch-pack.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index 8e22bf2c89c..0b70410f74c 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1965,12 +1965,12 @@ int fetch_pack_fsck_config(const char *var, const char *value,
 }
 
 static int fetch_pack_config_cb(const char *var, const char *value,
-				const struct config_context *ctx, void *cb)
+				const struct config_context *ctx UNUSED,
+				void *cb UNUSED)
 {
 	int ret = fetch_pack_fsck_config(var, value, &fsck_msg_types);
 	if (ret > 0)
-		return git_default_config(var, value, ctx, cb);
-
+		return 0;
 	return ret;
 }
 
@@ -1984,8 +1984,6 @@ static void fetch_pack_setup(void)
 	repo_config_get_int(the_repository, "fetch.unpacklimit", &fetch_unpack_limit);
 	repo_config_get_int(the_repository, "transfer.unpacklimit", &transfer_unpack_limit);
 	repo_config_get_bool(the_repository, "repack.usedeltabaseoffset", &prefer_ofs_delta);
-	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
-	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
 	if (!uri_protocols.nr) {
 		char *str;
 
@@ -1995,7 +1993,7 @@ static void fetch_pack_setup(void)
 		}
 	}
 
-	repo_config(the_repository, fetch_pack_config_cb, NULL);
+	repo_config(the_repository, git_default_config, NULL);
 
 	if (0 <= fetch_unpack_limit)
 		unpack_limit = fetch_unpack_limit;
@@ -2136,7 +2134,12 @@ static const struct object_id *iterate_ref_map(void *cb_data)
 
 int fetch_pack_fsck_objects(void)
 {
-	fetch_pack_setup();
+	strbuf_reset(&fsck_msg_types);
+
+	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
+	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
+	repo_config(the_repository, fetch_pack_config_cb, NULL);
+
 	if (fetch_fsck_objects >= 0)
 		return fetch_fsck_objects;
 	if (transfer_fsck_objects >= 0)

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

