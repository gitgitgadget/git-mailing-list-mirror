Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257648;
	b=5QNa2Hvzkb3FxjBZq1yxXBs1yNeOzia5SCwxZoiwrpHO72q4RHQOQQXwYID9RYdnaUB5
	 cwQZeVMUybVCJzASMGBdDK3fpDQrTzKU/2wlaMJcdsrJdyoypI40s7quRuM6+ZqGzPMdy
	 IN90+Bjjatnl4trVl0UsR4ax1hVqbyIeMI0LD9i9MUKaYK3VKfQLsALsf+v5M7XvbwG3v
	 +W6edyRrw4oTQVjvo9u6pzh2subxkhLbjtI7jL9ZoCYejU44LgZ1p5zXJw7wKfXGbyM13
	 TOL/aOsAQzq654PHTKfX52nhFOzCNinq+wyW8bgfYL9NsdpMv+L8tt5dvxt8rMNhLWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257648;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=j6GwsRwJHe6IiVeeehtdiA48qH/Rbl5KJGzoAr7NU98=;
	b=zpAbq/4uDyA37rFwiIjHbYZSUxcfHAHzHg4/GZDDr8OH7l1et4f2bqb71HZERNOoafoo
	 26JOYhv8WdKgpd8qfz22pQvlqfZIwwWW8X2yf3bv7mpLKXGCfYhTZ05798xb4H4hPcAQc
	 qYqbIzlfn3R6RHrkVbZq6kQsxlQ/ho6U/0R+K1kY0Wka+ebtoZ2l5vdD36ZMzeBXBxXp1
	 7X+nMGZyuIYdbKFCi0ln/fkIVQZUXOPj8YfshWOr3X24wO6g5uMD7tHFEQmpbv8Jypa4e
	 5pbyP6qEizV2gqD/2RdeJ7zU5wao/Sw+5vsBmEC4QCfrvawnM7plaNIHpAUi5j/7Pyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SJ8sxchf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wT9anSWM;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B447606A681
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B447606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SJ8sxchf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wT9anSWM
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 764D61400270
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:14:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 14 Dec 2026 09:14:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257647;
	 x=1797344047; bh=j6GwsRwJHe6IiVeeehtdiA48qH/Rbl5KJGzoAr7NU98=; b=
	SJ8sxchflI4wKU/Vvl1Gm8jYnWlFoh2kV8BHgbZ1l+sVNpFFoH/9A5xy948s1V1U
	EKyaOnS5cNBqEEp3BLxuL3cqj+b5vTeSqjbtk2m5xkenoINQQGx9FrN0y50SlzQW
	fh9Ash/tx8tBKzc1rajUVg5FugD5kkQ6dXUYTZQq0jMsc0gOYEVOVEqi3f0/dxbz
	pH1AcoEWUNHOnIarODTQWvGhrokeMoOk2aGZjLvOHuVRfvUmtzFHMhLZNoX4hRg0
	DAI3BaIX6Nu/TF1Zj3RX+vI4QLzXV182QFMCNoJcXA4UchfnVcbLrprP49qofiG1
	2PixRf61ipSJMjXbykvPzw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257647; x=
	1797344047; bh=j6GwsRwJHe6IiVeeehtdiA48qH/Rbl5KJGzoAr7NU98=; b=w
	T9anSWMc4UVV7Qlbjxi67B/+h6EK+3gGOcaYN9Vh6qdZhnhiUilYiWl95A3/kuJX
	r9wpaHbcjRqIXTE+erRPtkKXOis6NOz/GWzlUszCDpYIBq3TV+5RBCJ8+wTIrFr7
	hmd14U+lfLPwOlN99Tiasu5jcWiKGL+iV4LMPQyv0TnUTf2hRAW7k4aHWq2u9oa0
	SoKPDWzwIV8dm9Mnd3L53gC3Q2RhAYEdtq9fDG+5bb+z66ZSphbfvPzu45Cqzjs2
	KUP93L358Q68wJKqeqK/nSiIUzdqouyiyv7h2iPolClpq1Aj9YfgW4mLp4P3pZl1
	HMYrfSSsdCFm8+l59ZQXA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257647; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:H/M2DE34v2JaMvVr5u9nFoV+unTgXQLfXG08tgLnEurX8FL
	9ZkLTIyjYPo3OzhR3XdPy701Hot1Z4UE65zdGfqUyC07kzecYS1VK5nRfCy9xSAR
	X03ckHIS0NwGyznlE+fSVlVsoFhSny1e8tb1VOhInBsEhKIqvCBBxWIV4Ze17Chq
	JnYPuqzaEgKu9XpQQLO+8iacRWwdOIFoQAw6SNaCGYTMVOLDEhcQz9Ze/7w33tlr
	rgBBRxC1jrb894JRfLTOoQl6IxMPTjlwkASeh1m6re9wTVMG5Nt9/X2p9KIg+ekW
	T43gxlO/j6DuLIxdH1aXrHtJoSQSMjtgXOrKkgQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zmmGBwho5Mp7aLWh4P/7ivcVWE9CpXL7r4Dr/n3jxWw=:fK6V6JyqaBn/H+XBCB4vuy5UQskXvr6Jm0nzOHqImRg=;
X-ME-Sender: <xms:r_kfa9aJX6aTL-Uw-TEUAH8mVD2BBN7DH039c0YyMZUE5qfETC8fhA>
    <xme:r_kfa73rnQMcyzcn2rsZlGq1REfw2kypxSF5ERrpyFn6Zl_V6PYUJlZuwp2ErM1fM
    xXFgkd36Eo65nl7ral4bomBwWi4Wm1LjIENzyxznfWT_-0q39D1Uw>
X-ME-Received: <xmr:r_kfa9U1w9hlUiZIQ1Hqcxi-cZ93ElIwci3mJY5D_0McWZWjsGdd6Q>
X-ME-Proxy-Cause: dmFkZTFMaXb/wtvNOa6PclLjkhgU0MVPKoXdKgwzCPueRH3iX+AJcdJZZ0iUov/OYWyaFN
    LeXt5OHIf4bLMzFhQw4WaE2dCpM6vk2WQuiKNHDbyBmJKSs/UjLM+jbBKFc0hMhZnIW7xp
    iOueU5omePSyKb4HgH21eKObs7rJRRXrHxunfWNzFUYuHoKfcBCSHBipvr8Hj8Ek8nonic
    wmRqJ+k/cQKklfy/q5LdQ9UrsgZhjwdsRRi0kOID3lA+qxCT0lty37S/Gc/X9/X3Umzn2G
    QjIgvOz7vhd5f5SKFT5x52SSV1W+MEJBXwRO/8D1+pDgxa6pwIAewBzbN/rTci+L4E3xlW
    OHjOoLTlUuGhUv5x4TbU0313J6u/7PPp+SPyJ4SMu437dYp6QfezoZF3ScxR8BOmP3yqDV
    W+X7JqNScIJmgybF52OvVszyzYUze9Du3hqR6puC4jZjFzOMjGp1IfjiSsCTf/63OPf0/o
    sj8gDOLIxe2pa3+KrLqVIuIlv2lTNIH1x3LwYYVrS6vRyW2E81GOvhp9mAoqax0BBD12iS
    blAAx4lldQQeaQb9KS+6EpjU/kZa3Bta6feVPCZbCHoyNTwsL8MaWGmeOKuVGvvu+RB7X0
    9P6nRQRdCkjJBjjHPdKDEwDyxUkIfvZLHpqBU33PcNEbsvaHO+H+5fQzOeYg
X-ME-Proxy: <xmx:r_kfa1XNoezEn2zvFoFLb_B0KfquU8kvaOQAlIl33MMXxnAfLC04lw>
    <xmx:r_kfa8dGHIr13PgH6BBG_e-eEPvj90sTZLxjqu-48wIHvkMxeB040w>
    <xmx:r_kfa-VtphFEeZC08VYqWSU3irfnjVz7NVV9yJkd-r3l8hFa_Va6Fg>
    <xmx:r_kfa1eSh10GvNztATn-BDA35jgmOC0y26J8UWm4YBDIpuWpLAYq8w>
    <xmx:r_kfaz3EI7Jzs1R8tbMXEBp1kKxx2_otw3eoBNsN8V9QHJt_485v9bOJ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:14:06 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ce89715a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:14:05 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:52 +0100
Subject: [PATCH v3 2/7] fetch-pack: split up concerns of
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
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-2-dc9578082a01@pks.im>
References: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
In-Reply-To: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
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

Note that this change requires us to also reset `fsck_msg_types` before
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
2.98.0.rc1.299.g237ac43ce3.dirty

