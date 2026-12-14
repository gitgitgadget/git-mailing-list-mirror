Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257664;
	b=Ma+kIdT/e6W95zRXMrbsGNF663/PyGPTvrXR8y767WfA21zn4+wrRvbNKef9zgK0/ji9
	 90erxbu6EoWOyPJu/qnsy6F1Q3hksv1qnn2GM3sEsVsYfzO63uLmJw6le33IW+GF2pREP
	 y8HHC8Qed12csHtmIcUpFSp3JG6iSn20kzed1J9QQBfEGofh0HFYM1mlH3MAbXbhTsVoz
	 chMdZMwZ3nfgtg+Jw8iEwTP6oxdgEEM0x7YNx5Uk5hY0TxE+KGdw2ZDbyOrj1ZqEIkZn1
	 mPVYiomnDZQnrCDDSXXgMD9C16bV6J4FizyDuVhYWFltq42HuUovd1CrdtKLjgJKauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257664;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=/hYbUNcaOa9TiV9VC66hOHARXxC8yLjmk7QKnpRnJfo=;
	b=FoHidP3U1aKIjtd89PaIbZBsdHpAuvA7JtKkJUhD9tTP6S5TnKTqOcb6/NK4WYlWvVIq
	 zBhz3ig0UJSu0BoPWfUUoMpWoBUX01eS6iP4+ewbou5mMFI4fL1g7LjH+3qnpKVph2nyx
	 wsLK3SnWWL8m0rsMuQPNp/2SeKcIOtfg7mHdSAAKBufoy6KQnijXBcM73QVqO2pXmD2HA
	 kzboDSRXAOZBrVrcXfB43MbVcd2GOfLZG+ZkwaPZOafCKuxiBURBhJrKtHyW1fw02UJf6
	 v5V47HG0KMbK5mAM1MIpgrNJOg+ie7INk5K5X6eFDVZ9i4b3pjJ6wvPZh2bvEoa7O6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RM1bVLvp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F51KSSNu;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01291606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01291606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=RM1bVLvp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F51KSSNu
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3546E14001E6
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:14:23 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:14:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257663;
	 x=1797344063; bh=/hYbUNcaOa9TiV9VC66hOHARXxC8yLjmk7QKnpRnJfo=; b=
	RM1bVLvpdicdvah3rXXSdnp95OYM46s67cq/qDHXQnwzS42Tm2axbkPfclmCKFy7
	4rz0MksDk4pxx0kJcwzUPB50Joc9ytxfc0N9CbIRKml30DvusW+2Rrp82PX3bRo3
	Qy4zXVxVskZgOPWzrN/R1QYkrE9JsxQnBUrbA9IH6jPMfV0TENir8Vjxr+nGZ4sB
	VTyOuXh4y5neM09ulw0n9pP7QNUEFpXg/CPxJKtOMJzapjofsKw0/ZFGyR3rnYio
	P5ZpS5mZVHzuCXATGjG8F10nl05F+irqT1Fa3rhPwXqEuaZ8/3CP9O/XSwGtSCjP
	77B7O+rZ1JLVISa/VVybpQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257663; x=
	1797344063; bh=/hYbUNcaOa9TiV9VC66hOHARXxC8yLjmk7QKnpRnJfo=; b=F
	51KSSNu+h7H9uA/BJIg53YMEYCuzNwacUBXYc74EkVt00WfYvajHSq8vyWkBMuuQ
	2yucME6q4svdpBIN8EXDYYUJfrYxi99IJYwoJTW6RPgXlQBbl8OV5I7GaOK9Y5Gp
	aBaTcCGAOoLJHoYB564YECKgVw+apAzBK1GV2XjY7kHijlVNKNR7IjHlxWpYjKVO
	wuYpnqispujhxVLHtlurny53Iqaq2++2tqKpJmzRfwhoYx1cdUz2WQTn+I4RENcn
	tuqwAsBcGb92q8XsyDjRIG1vh6wNClNBxBLlHuQScbd4lcMEEZdfdb4QhXCBauCb
	JK57uspurA/6KBUOxuWBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257663; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ZVep2h/57vT55CZYxXjsakdKPnmOCCQnvV6HXGfO4aDTASs
	Vf+o/TqMwWAhTVdEHVkEekH854lmcnbEUDER1xzCEmgjbUxrZq+FjgC2B+DAK7Nv
	eHhKcN1SRpmuG2ivWoAMUjg83l13Qo2GhOnWiupqagZ1H/sc+anf+pdvpnOX2L83
	OwBr+hSel2xWHsH7zhjDAAT/5pypStzTDYayEqBxTc/bbCO89aXcAkP5Yjz9Ge5R
	Gi8wd11iVDbS56PWh39ClSDWKNL9O3jqDelisAGO317njWMycee4K9RnA2G+V2ny
	2QpWzUcZociy9xjszv5rVvVDIC5oGJjRYDQ2X3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qZWTecpNaq99NUqvVlZyFqvL7OqFqjt1DFSMIkCbW0o=:DYbPO2WXMfatiU6t9RXO31HQiEZCbDlWqDeDnxsoFAE=;
X-ME-Sender: <xms:v_kfa7W129KI3bnam6-bg06YNOLnBFhFI_JwjCz7goQVStUw2_jbyw>
    <xme:v_kfa7DzeldCjHPqGTmz3kasNklmitvBEuaLfPzvWTqBXTT_V-5veTzsshz3rbF_9
    93jyibnQBV4S9pwwx1wurFnQFWHaaqtet-wVh-enkNsc-xsM9UmYxM>
X-ME-Received: <xmr:v_kfa0zqBzGlaPdGD4IkC9TfvTt1NNhcZnjdcHpzNtGHlGnvRCoyVA>
X-ME-Proxy-Cause: dmFkZTFQRn72m3hTK1KLj99iGlEwNAFQYLdotyGGKY36NYslqAkxftmoc5zVV5AqYX08+K
    V/2/FVNtXBO/MyS86vFx240JZ4qjYydbqPf38LwRVNBl3PCF5ZpFt3ZCzV6l7QGPdbifvh
    nW2KDIuCnuGqp0cbMQfsYAR9/w3OibhbjIZC+YLEqOEGszIeY94nHTZ3WqZuDp8u05cu+Z
    YGPS69kHc09SKliPFpy6A4pQ68lbDjyj+Pim1heftY+kch4dWEVYd8DRP1THMjePk3kj/B
    1fcD2ESLm3QTqxozhTCdjloMKfvizpoW4ZNYUdNhrtOkJcFNcvkFLGPuaBazmXrgWC4ueO
    Vo4M6dxNm2o7ccBHliCyzoQ471lMohAaexNGItDboWPcsk/KqtbSINWsEHVRMT1JQrGkMa
    o0o4yX0mMhTB/sK8Tote/iWkZRcpeEejJyC01s9eLt5TGaotykkQMPSo9rGCbWP4lHkAJQ
    BG172mFOTWRoDeaT8ZL0nPQkSNmKmnvQ0X9ry/DNLXKftASJdOCcxTOVJcX0LOoVV9Bh20
    HZ9UW84CdrP3Jtz3AIGrecjxJbVOwxf4bwRYjwIA+/lSk2M9wKiGtYB4QDgEM75snVLypz
    8jDQVrOCmooo/EuJXDvzaxHcE5mvGN7SzVK3cF7UhUmjFDVw/Fg9Bde0Fl2g
X-ME-Proxy: <xmx:v_kfawCOuctLf4Wyea5jcNfXSNKzVnF-mjlUB6pRM5aI5djoBbJTkw>
    <xmx:v_kfa5bx9sXJNzsVomSW00cyfys6rqiyn0_DcclPnAoU0WUviWlcng>
    <xmx:v_kfawgiC_zwUPy-WosYrQYGf9SvPNaNlFSFRhJDJnAQOiBnBiyDjw>
    <xmx:v_kfaz63gw4VRVQRlHEQWr6XkG_4LThUlaX9-UqjzWsgEDBPRvmwHQ>
    <xmx:v_kfa_AZzJNYcpOCUyjhGuCn92k0kTnBWJPRgTgxLPFf_XgvW3RL8RAg>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:14:22 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id a600fc83 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:14:21 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:55 +0100
Subject: [PATCH v3 5/7] fetch-pack: respect fsck config when checking only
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
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-5-dc9578082a01@pks.im>
References: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
In-Reply-To: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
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
index ca4cbe648e0..9a7c1880f80 100644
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
2.98.0.rc1.299.g237ac43ce3.dirty

