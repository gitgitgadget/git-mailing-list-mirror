Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900226;
	b=yGJIugPc7+ympoX8tsY5ANmes/7F+jsAbLk/M6Y86HeRdnNX7g0plcbYx7lGxtLQ4xiy
	 hXyJkBL8gUpbcFzw/OVtpa1xNEDk8j052pGHUXs5JNwADALjE6jN13zUjfQGa7Zih0TvH
	 kzfytM8dmDO3TqO+UZlAgQRLaUYrNxJ7XuJUSCFz4XG4C8yJQ/CezVmGQk9tFSurwtl2w
	 7tPn2pD2s67aTXgx97HVwdSBckRsV6+35T5jV+/kU6SGCJ1Od/fNSxQrGNKWZ7oDtJgNm
	 jRLAEzXX+dZb9U1hNkMrKIe2LAAj8m+qpA3rRghoePZLSLZ8Ja005+YUyqvBNstzNVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900226;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=k1HA/umb/F/qHkETwdGUm+/OtBbLAGC251vB8mlgtZ0=;
	b=PXvxm9rsX47Xr128a59hv6SLJnJAvjowhsWUgbVuIjI/Y3W4rdCwhmH3GxH3Demky2ck
	 ZYPlwsHkfe4x6sridrQ2J/jM/LqzhveLuo2W8PxRbSRIjPusZddkoiJu2SLPMeR3R7Kcp
	 QIvLZOlbCz/f9bB3igJIQjZZva6gtDzxe25qbEW90ntq8j+mOvXIYptVOYEdGBZUFfl2F
	 9kS8TaUxLpr4IgEgIf7UzgpqTjQaeA0hp2vlVvm0/LFgrbFmeXYnLgrmVRbsDknNlLPaz
	 dhzdargGqaM9Xl33Ha6iNpswdn5aolBkTcGvupNHDSwJ1TnCt7ISQxZnWezTGx5Gq9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Axb+YaLW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tnA1fVyx;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FCB606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Axb+YaLW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tnA1fVyx
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id A9175EC0436
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:57:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 05:57:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900225;
	 x=1796986625; bh=k1HA/umb/F/qHkETwdGUm+/OtBbLAGC251vB8mlgtZ0=; b=
	Axb+YaLWjSwQzy1pa1CcQpZ17qCw3g+wVGJL6mQGPOfJ8iCuRrNY9pJnPI8wt9CF
	184EJx80lvFe/BvtJ3OeAB+7D447tUvIUUrJpmyzSBQIsi1O8Np/qQzij24iyYr4
	Z0uRYY87uW/LlbXW4eHgbCb/SLFLJbzI2jHnAbkfzoPpbw7jV2Kl0lYt+IFwbJQH
	ofI8dIsXYElsMvp+vLIAWShylX8yGanDATR/r6YdfmR3l5ud9Qfb8mciiWCcGZRd
	yqtrIYmC2HXpDJ1y4KzRQ6W/l5zPerJCCBdktArZbs6cXxXfzbY78nGvazitwjii
	VblnVmy6tIXT/Adb2qqZsg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900225; x=
	1796986625; bh=k1HA/umb/F/qHkETwdGUm+/OtBbLAGC251vB8mlgtZ0=; b=t
	nA1fVyxSB8tp2/BFVrb8mU5tUj2SIXi8pEpJ1Dxy6B3m4YsarwOTlDNmzVDRUwvR
	+7ienzo7de4YTJy3/Pwzey17uO/msk6oWd9gov14r+Y/8pueUXmyo/662helUe+s
	YtfFkeSRNTJIjbtTNZIic30JYfnb3BqSrpWzj0DSc9nUdhEOVxnkXV4UUnZ92jxk
	+FrtbkNQJE7XvewxriKbgtN2k9uPpoqB0gQfIXohIsRJxeT0cSGzmrjaIUy5msT7
	CiBELRXS1YIbL85HdyYUSiciEvqGwqle5acrbBI0qBS74/Xh5/rrG0yAetmmRYXV
	J46pitLqyLC4Xhtw3n0mQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900225; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XswdrnAg51ZyQi+XkPv7xyus05ib3Eli73DsutzU2cxdRDt
	euBjakUn3Ov8iIEV5ch+qc8RUCtJ/++8DDOrJ+934Wg7PZj3c/Fl3stbr3NJg+xi
	6SiOXrpll4staOGutskaf478YGK2LThmw3sNG08zcGU5FMoWAY0wtCbtmJe8ky+I
	TAJXQaOyT1Te2RpYiYVxyVithW32ykEe2gdvFbHkOmp+lLXBVi78tj8Had8HS59c
	mNuzes1UaCo1UnlqSnTL8Ah4xvxo5Tx5x0igB2vGKT+RwmZgiQc8sbqVWqzh3OMQ
	EXx4wIG/fChiGfxR0rL4rJIt4uLgRtKukMqPvzQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rnapwAZgfrt235qjgD06eENWt9pbPkAFDj9OVprIqC4=:PqkLOuk/olXqhcEP02Nh+sBbSrGOEL4qKCKcCCe0n5k=;
X-ME-Sender: <xms:gYUaa12U-V_82BFZz6WDTWydYanD36Gjxy1P9LNwMXJcD8ZnSi7rGg>
    <xme:gYUaayFZ31zKs6E8R5yfeqe3VJqBaBUh88512j7C0YWH2pQApD08_38bqlqpHmd-v
    bCCqlqWtcypFm3gM3nOzil2u35RRLI41oLfOttjLF7NtL_TCZwAXn8>
X-ME-Received: <xmr:gYUaaziP4THuGp0u-QKV1VoAYGyTqwiVw0ZG885vZMcWi-_YhBsuMAIiAUhmQqjWNaEKdA>
X-ME-Proxy-Cause: dmFkZTGtMcBT70+DvTILJGa/AUHp4zlbuFPXhXzbSA7btUGI0aWOCLpOkcymerQXvSiRD/
    IN7W/HpSH3B1+nUhMV/EaSNDk48XnI8GK4EwI6h5aWY0DJEAVMYW/WX+F9wRhr9mrpbgOW
    PaLKQFvvrQJ2t0bnMfTk5mo/pCO0YSQSzEscWpH46Vzl0NW6liIt3ml/CWGH87RZY6SMuY
    WN/9+zKlV4gp9mjPS/3B4Do9sHYJAF5YYhbajWqHnrhR33q8WVAeooAkt4af/Lg9R4LThI
    nqwBLvfEMH1YtRvQxaZP5QOMKhKNQW1wtvfARx+tP31tNnlq3fgX+W7Pjmq+VOUnsE3GHw
    bh6aasz/12jOCjJU96oeI5x7HlZwzbY/V7jx5aOFd7XAN3ze49opLvnx0r/eIncV8Vss1F
    ZyvM4NBy2lbbHhPfo4Et7SrancE5oUP7aDpwc9+t/+rN0bXmtoY27KmzoZ0kP+OVwHqiNk
    XZRp2zR9lbKFwpZmozc5npxjoK0IZZJIzcUq718oloYRkFwkZFEuRe8pa7kyn83IKOTXay
    vc3TWkL3YroPc7laAvFoqp5tcqnLGUMR5213ehBYM2kkWqlVgqSJSpzgB2smnoen/r4lhc
    ldoKRMh0vCkUKsAlPp7jPJ1N5JHKxXLjmkpPdappKFuOPqwJScbn3/hU1eNw
X-ME-Proxy: <xmx:gYUaa9-TMKPfVKpr9DVusXiYswaePUkwLNnkt1IyohIj2RVd9OsLJA>
    <xmx:gYUaa6rN471Luo5cFRm8nKdIOQHHJIN8jBqiMosneD2OGGaeaRXe7Q>
    <xmx:gYUaa884FSerRJPfJo2l7nsQ3rDFH_rwi0D708ZDXPqSQgDiazKWTw>
    <xmx:gYUaa-Xce3EiCaKuLPxx1QyeoHtqbS3n9vb1z3mik3NROrax-dlt5Q>
    <xmx:gYUaaynNEcdNW0VDv1VD95uG_reEXlgWDJoWD_wS9r4qpzcOztqqjCjf>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:57:05 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 59105375 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:57:03 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 10 Dec 2026 11:56:24 +0100
Subject: [PATCH v2 7/7] bundle-uri: respect fsck config when unbundling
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
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-7-d6e98cb12fbb@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
X-Mailer: b4 0.15.2

When fetching bundles via bundle URIs we optionally check the contained
objects for consistency, depending on whether "fetch.fsckObjects" or
"transfer.fsckObjects" is set. But similar to preceding commits, we
don't honor "fetch.fsck.*" when unbundling.

Fix the bug by propagating the configured fsck message types into the
options that we pass to `unbundle()`.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 bundle-uri.c                |  5 +++--
 t/t5558-clone-bundle-uri.sh | 27 +++++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/bundle-uri.c b/bundle-uri.c
index c8476f8f32b..287e851be49 100644
--- a/bundle-uri.c
+++ b/bundle-uri.c
@@ -421,9 +421,10 @@ static int unbundle_from_file(struct repository *r, const char *file)
 		.flags = VERIFY_BUNDLE_QUIET,
 	};
 
-	/* NEEDSWORK: we currently ignore configured `fsck_msg_types`. */
-	if (fetch_pack_fsck_objects(r, &fsck_msg_types))
+	if (fetch_pack_fsck_objects(r, &fsck_msg_types)) {
 		opts.flags |= VERIFY_BUNDLE_FSCK;
+		opts.fsck_msg_types = fsck_msg_types.buf;
+	}
 
 	bundle_fd = read_bundle_header(file, &header);
 	if (bundle_fd < 0) {
diff --git a/t/t5558-clone-bundle-uri.sh b/t/t5558-clone-bundle-uri.sh
index e86ed7d30ca..8664cf18900 100755
--- a/t/t5558-clone-bundle-uri.sh
+++ b/t/t5558-clone-bundle-uri.sh
@@ -90,6 +90,33 @@ test_expect_success 'clone with bundle that has bad object' '
 	test_grep ! "refs/bundles/heads/" refs
 '
 
+test_expect_success 'clone with bundle that has bad object honors fetch.fsck.<msg-id>' '
+	# Unbundle succeeds when the offending message is ignored.
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=ignore \
+		clone --bundle-uri="clone-from/bad-object.bundle" \
+		clone-from clone-bad-object-fsck-ignore 2>err &&
+	test_grep ! "missingEmail" err &&
+	git -C clone-bad-object-fsck-ignore for-each-ref --format="%(refname)" >refs &&
+	test_grep refs/bundles/heads/bad refs &&
+
+	# Unbundle succeeds when downgraded to a warning, but still reports it.
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=warn \
+		clone --bundle-uri="clone-from/bad-object.bundle" \
+		clone-from clone-bad-object-fsck-warn 2>err &&
+	test_grep "missingEmail" err &&
+	git -C clone-bad-object-fsck-warn for-each-ref --format="%(refname)" >refs &&
+	test_grep refs/bundles/heads/bad refs &&
+
+	# Unbundle fails when explicitly configured as an error, but clone
+	# can still proceed.
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=error \
+		clone --bundle-uri="clone-from/bad-object.bundle" \
+		clone-from clone-bad-object-fsck-error 2>err &&
+	test_grep "missingEmail" err &&
+	git -C clone-bad-object-fsck-error for-each-ref --format="%(refname)" >refs &&
+	test_grep ! "refs/bundles/heads/" refs
+'
+
 test_expect_success 'clone with path bundle and non-default hash' '
 	test_when_finished "rm -rf clone-path-non-default-hash" &&
 	GIT_DEFAULT_HASH=sha256 git clone --bundle-uri="clone-from/B.bundle" \

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

