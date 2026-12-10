Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900218;
	b=5AbWxZ6SJ8o/AFneL6pZKV99b974Vz/5FwgIlutu8hEEaHHBbGSc+T/lL+llsB17dDCH
	 KvfRcyCUpLkcEqcM/YgXeGb/w/uxDTyxVhwNwWSfHNg0FRvm02KsFZIvTctoKqMyL30Da
	 UTKpwM7bELokWtBNg9ZgUs/PCXT1QKbr2nGyA1L/mbdzyoYEBBUIzJ5Rh72ASwfZ+MGR6
	 ZlOnABHQ/9Nzt4OWelZ5WJwwdP5Ew49o6UPERqEyv5FaoZB5agf37J1Yga61MdQJYyD8C
	 +s84uGxZiQf9AMCRiO0gaTP7YP+x63VB0qAmoZzv4PA1+X5zsJ2ibFbQykG/l5SRa/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900218;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=0wzPeKnwg0h4435tZgpvIJKO5iwSGYQYpGGwRQg8u2M=;
	b=4vfoNT5JzOTk6PNOLgvYiIwb7uhlmIFrxQg8bpF4CiaipT2jU9CMEvJN3t3KBKO6xsle
	 9FxPKqukwJbQMkO0aEp0tx1HWM+iH0qxVrPIgK+6PAptqtkQEGXS4wcUdE3Lcs7iqgcFd
	 aaNAR2RizjkcaoY8Ib2xHxXERvYWkdvH6HDLjXDcPOhxAoZjw3m4X1k5yhuzfJdQ7BDPJ
	 nS1Dy4yTIOJ/z1qZfA8C6jVz/y5eVYeU9FQ4J5uXyLLgjpUG31/2XRrD7PX+x5jRP96f2
	 7lMtevxCPqG1ezR3ITUzKSi4xq9Wqeb9d4MQb0jlawv4Z2sarXWtMae4RBbn275a08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="Z+/W+lCj";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dWDBLR7m;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAC4606A323
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAC4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Z+/W+lCj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dWDBLR7m
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id E0CD4EC0422
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:56:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 05:56:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900216;
	 x=1796986616; bh=0wzPeKnwg0h4435tZgpvIJKO5iwSGYQYpGGwRQg8u2M=; b=
	Z+/W+lCj2kTSJArc3TxVSpvMFXY7ODxh5RBtvePWPs3lPOcNgDoh3/D5T3WAkokX
	InRW3EzOtaHQHSbKLo/O5/k0MspB5rLt0h++7iYBpm+XY00IwF62xUnPVyQvnK8O
	0BBX8EWC9GZCoFAYEfXtNjI2d3sINFr+4zaO+WLGtri+S/ljRe6AzA25lzEAG9Yn
	YasikAXetF+2QMkeJE9op3Fy2Qp4zpeYE1qZ4mp8AEO/Y7aVMGUjWVGu5Jiy3qr0
	Jn1VF03tqCiHmTcUpSNFf6L6h8RLP7j56409OBKFmSRSlrR0fngI+b52iyGdWn+E
	Oo4jwmhp86P4vzSkwMzGYg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900216; x=
	1796986616; bh=0wzPeKnwg0h4435tZgpvIJKO5iwSGYQYpGGwRQg8u2M=; b=d
	WDBLR7mksZQxeKvs+D0/kwfFE4lvLDDiLgxbQU6UAVbV+0ahqQBQFX56CXn8jeGS
	191XKFAiDqiGw0cP8YrN9MJ7KDafMeDMeQLbnk+nCbG55YbMaJsDl4AWWwRjAOf/
	CopZCQ4Z9vuO8HsK4pMp6Dj7dfDPOFv5u7oS1v5MoikdyU8aunEyrW+u8wZJK52p
	/YvloqmuEhHxN2Z07LQWQ2GLlIVEYTcHyI02kMIAaqH012JMtkBl/Qf4crpdXGxo
	WmKJxMzAYVMSK3UlLY30XZXC7fDecUkhnu0N8IX5hjRnDSU4FfGpfK1KR5zm80Xr
	q8yF95FwqkvH3PpQGHYuw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900216; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:mw6Hpwo+DVV1+rpRactMrDoRVkmyvSQ4KQ5aD9PkT+7Mcr4
	fcPY2NWjpQCDaoTeb/oFQdpfjjBQK/Ss8PpAwxyDT6nVy2K/yeg0XLQzwbY5jEDY
	xLqz6xHbsStHNLq1e7B8vSaqNC4qktid9ffGl8MGtW8z9+cCE10elMMR2O7vzozB
	pEQH/Yr8QZnOp8pPXFpccNNX55/1X2ox4u3iRMQXrHZHxV6GuCed/6djQg8cRHEq
	YN5qOjbXOTcimWIun3betbgLrJ62YVdS+PRC3xKGIlRW/LZvYHPJVCdgk/8kpXCm
	CFHBZAEgdSJY58m7J92QoHFT+E0t8MkT08+IhtQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:STeBRp4YE8KVrj3flRG7z1V94T9EzPACBKvTgn7H5E8=:OxW2wqRZjvV44uqX8x4ozdLdx7OMgS3hUpFfQfqsd70=;
X-ME-Sender: <xms:eIUaa5WBTPXOznonLmVHdo1wDTPHsOVgy_vzmNzFwgN7KwC4JJJcbw>
    <xme:eIUaa_mp7rFb882GbZvYMLCCbdpqKpoC4AN473Cb05Y-lt8AOYTiB9kdQuDDvZSri
    JALkvsgeR3UoPIFu1bBeFOkK8BYVLYrvLv57Dg4O3Pju5usoNQLfuc>
X-ME-Received: <xmr:eIUaazALKQMqESUr8wvEBxiT53dRmZcDhDgG-7OqgHbU3iWdOZALYDqwM-hh5291dFENVQ>
X-ME-Proxy-Cause: dmFkZTGbf44sEPS+tfu+Yx+rTZ01RTHqWrRwD1S7jh71rA2KUXGO9tz8V3dYC2KOhHrJUo
    jh4hY7Lsfraa8fl4s3uzWOfBcajna4kLj6ut7CNPkl+Lidj1mIp71rymVUbhz6g9mDlCoI
    pDo3b1op4zVTsywSGOZMaGgw+uGFPXtf5Ub79LmRKbc2Tm5ZglkfwfiQAPadM0+7mmidax
    ZhRyB83F8jUhOUYjoVRC5mjQbQXDJoA81AhIMWK7DSRwyXx6XNhr/ccFfuVzVr5p+F9WdB
    KxlEwumQPeVnSHEC8DtaVhYVdKMMdzPoImJjnzRF6AHsPpuiklLrqPw5lrU7e4fYf2VVSz
    bZy2sdom3vWvH1kdHw1b3bMkrDXjfq54jQP+4M5wtuA3nlPPpAH2qWKZVYG1GbyB6Cl3pg
    Jmw+OzTR3JeqdvvD+suG1AGOO+tR+yAzR02fSLn11sL2JEB83bv9RBgopJ5Kgu+qk99hU0
    MdFs2UxFpA4JT1hXUFl0fjnDcKdmICk4Ul0ORdj1QC5lKMBe+21R1dOvqmPBeymf5eCCDr
    szYQjpYo01qDIHiThDZ6FxPJpdlZoaOW+sIud5Yb5hEjqPwmgFNj0bEPvbgV4uBC3qqKp+
    8CSkooFAwopq987WpaRZL23kE8x8CnYAdZquc4IMNyKPg0/Fj5c1rbGaKNpg
X-ME-Proxy: <xmx:eIUaa3csoVAH5v8d1QmCtk_rs9IJIlOGJh94eKjrVre6SEexjnoy7g>
    <xmx:eIUaa2JWDTzGAghWCnJc9RnIsXn8nQX3VEA0OJsmqvmybO9PhVvK5Q>
    <xmx:eIUaaye_OclvlE0xToFilfXEucD9GSb5meW06__D5QtTgH0fVMfXaA>
    <xmx:eIUaa10g3HReVhVQu3QCqzzedvCR-tkAQQG-Un3Hn4F4Wn1yA58pHw>
    <xmx:eIUaa11ur7JhXpANuO0r4LyAwuhDpbz7pqdtRZiB23Ifz0MxWPhTxtZ0>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:56:56 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f486fcc9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:56:55 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 10 Dec 2026 11:56:22 +0100
Subject: [PATCH v2 5/7] fetch-pack: respect fsck config when checking only
 objects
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
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-5-d6e98cb12fbb@pks.im>
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
X-Mailer: b4 0.15.2

When fetching a packfile we know to also optionally check received
objects for consistency depending on whether or not "fetch.fsckObjects"
is set. But there are two different cases here for how we perform those
checks:

  - When processing a "normal" fetch of a packfile we pass "--strict" to
    git-index-pack(1). This has the effect that we check objects, but we
    also check whether all objects are fully connected.

  - When processing a partial fetch or a fetch that includes packfile
    URIs we pass "--fsck-objects" instead. In contrast to the first
    case, this only checks objects for consistency without verifying
    connectivity.

This restriction exists because we don't necessarily have all objects
available to us in a partial clone or when processing packfile URIs, and
hence we simply skip those checks altogether.

This distinction was introduced via 98a2ea46c2d (fetch-pack: do not
check links for partial fetch, 2018-03-14). At that point we did not yet
have the ability to turn off individual consistency checks, which was
only introduced later with 1362df0d413 (fetch: implement fetch.fsck.*,
2018-07-27). But we only started to honor this config for the first code
path, and consequently we ignore "fetch.fsck.*" for both partial fetches
and fetches with packfile URIs.

It's unclear whether this restriction was already known at the time the
logic was introduced. In any case though, "--fsck-objects" did not yet
have the ability to configure checks as it did not accept any arguments
back then. This was later implemented via 0f8edf7317c (index-pack:
--fsck-objects to take an optional argument for fsck msgs, 2024-02-01)
though, so it's easy to fix this now.

Do so by forwarding the fsck configuration to "--fsck-objects".

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 fetch-pack.c                    |  3 ++-
 t/t5504-fetch-receive-strict.sh | 21 +++++++++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index 7d4274e62fa..0ab79d176d2 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1056,7 +1056,8 @@ static int get_pack(struct fetch_pack_args *args,
 			 * checks both broken objects and links, but we only
 			 * want to check for broken objects.
 			 */
-			strvec_push(&cmd.args, "--fsck-objects");
+			strvec_pushf(&cmd.args, "--fsck-objects%s",
+				     fsck_msg_types.buf);
 		else
 			strvec_pushf(&cmd.args, "--strict%s",
 				     fsck_msg_types.buf);
diff --git a/t/t5504-fetch-receive-strict.sh b/t/t5504-fetch-receive-strict.sh
index 75b2b87999a..ec236e43c71 100755
--- a/t/t5504-fetch-receive-strict.sh
+++ b/t/t5504-fetch-receive-strict.sh
@@ -337,6 +337,27 @@ test_expect_success 'fetch with fetch.fsck.missingEmail=warn' '
 	test_grep ! "missingEmail" act
 '
 
+test_expect_success 'partial clone with fetch.fsck.missingEmail' '
+	test_when_finished "rm -rf dst" &&
+	git push . $commit:refs/heads/bogus &&
+	test_config uploadpack.allowFilter true &&
+
+	rm -rf dst &&
+	test_must_fail git -c fetch.fsckObjects=true \
+		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
+	test_grep "missingEmail" err &&
+
+	rm -rf dst &&
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=warn \
+		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
+	test_grep "missingEmail" err &&
+
+	rm -rf dst &&
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=ignore \
+		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
+	test_grep ! "missingEmail" err
+'
+
 test_expect_success \
 	'receive.fsck.unterminatedHeader=warn triggers error' '
 	rm -rf dst &&

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

