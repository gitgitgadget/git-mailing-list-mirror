Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249736;
	b=XopFMV+StOcPFo7qp+StHmsyhBWdFT5dF+RX9jruyoSA2GwE8TrmWCBrfZHlrTf3oSvG
	 QGGLOQufPkVGzJOZo6GxUPLPXe0nxrHPyMx5jb+Vr77ahLz8iQq434RWjVd+uSUV1ZUwL
	 xP9vlf5Cpsin4PrGGlrJFAhdGPQGnlhgjM4+WoWZ5f/DsMqO3dIrpRZI11rgG8jMcHWqv
	 OX+AFgmYMmIHPkR4P6T7n+3GvUt6r/hpMtyKUP3ZSR6XtGPT5YPrHM+EmzA51dDg93gzv
	 9+cXymAjvPMD7/LAqf6tX6FosFI16467LkFVwY0E2v14/VdbhH1Q4ENN0gBYFiKJqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249736;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OLZu6tSo+q5M6xz1N97Ei4TB/RfiqsK6KztXcQzshdU=;
	b=f4KoQr5wCE7btz/mXoZrI6/zLpV2zGYkTaovAOwnasPqYh3N6Ce4zhwL/0yhbcMmQ8nQ
	 DDWMPkt0fckbI9bfQdpNzlN/GG/SxyAehkDCbNteVH09H+x21I8VwH3GqdULtCECeFQO/
	 CQARFAZF9/ojJOBYLmULClRW0ghJarYLt0gnLIZWMvmeOCy8XT6x/uqjww7/jORoDh/YF
	 UWV1bVXUBIpCSx5cj3kdit9X0h/MBtc0w2/t/OSsCG/gL+bE/2rZ+rh7XP68CJYSEVrDu
	 iugJGZXmhYAmsCjU8S/tTBfVh/W7bvLz2O333+LMBYL9m4QidOTCsuCTryodi0J0rwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=MWha083B;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ujSezDYX;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE7C606A32F
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 22:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=MWha083B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ujSezDYX
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B3FCC140012E
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 17:15:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 17:15:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796249734;
	 x=1796336134; bh=OLZu6tSo+q5M6xz1N97Ei4TB/RfiqsK6KztXcQzshdU=; b=
	MWha083B+1MPumSzKRkVLm/CCgYTamVysiaYXyabkpjQ9wj9a8i43dQcZT4CmVhs
	0eewp7uc81PuyQ1E4/zlcbiQs+f/c1iwLnMB0WeIrSquZX12+f4JgiZZ0vIANktC
	OFeY3kVzblLrALUL0eNYEgDHdOmYATbKsffny9TkOkMG8Kwa9K2D9oWes+cqRZ4q
	/CmjSNR7nhh2NqZ956byXKEMnNtGoy1dJjdDVl7qN78EF60Tv3IZEUCcsUkcK4B3
	9MCiSyZWm8upYC1nNs4MKfGygoLRyoCTF3dwLeYGStdJHcnFEx4g0ZQcMh4rlOdG
	Ic1SLpFZf4ri0uYHy8Cflg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796249734; x=
	1796336134; bh=OLZu6tSo+q5M6xz1N97Ei4TB/RfiqsK6KztXcQzshdU=; b=u
	jSezDYXzFP2xDJmSZs99B90IpmhNrYdbByrfbsoEyQz16LOmyMQ/RkQX9jCttDJU
	j/YP/0ydyMBq0EocshokRXRp1LNsN8tFTifFGi36RGgRBQ/zFeS582aDRsxvjhxa
	eAMdgxIDOgBnULKYRwPlal8hR4YjtEbERjyHLZUmzJw3Ph1P6otypYPwDoZC8I51
	v9VdC2N5QmuScIxQUrbGiJtBtu1EaqMW5YpttyeFl1HKsTp49Y3jk7eRRdgucWcQ
	DSWKY6bBjt8Y5BXc94friaymbycylax64z0mIHDyKiZmY3QUs7uxZt1WFweI3eTu
	dp3DyF68BUIQeklTohUoQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796249734; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:L4CxO62qWiDm6UVAM+C1MksG2XRqRge26NRHrh3WcAhyclk
	aIq0igT2OTGVuMYWN1q4AG9Y6ilNvSGL2zNTA6WL0kKBJGjDvMixXTmtcU992ovp
	jMZa0e0c2S1kFNHcDupm4/qknarwBpTYLApmmbclS0RcBczw/1m+UM6fz3vfMS8g
	zNEa82QYo47IdOe81FJRsm+njWBYPrkj2+kuUzphqXg7pBWaQQXO1JxTPV+3JZa/
	iKZa/skOUTw5SFOLjww98ypjJGFM7VqCquYlRPpsTlkWFyBb2U9Xvnh04qaRoh9+
	/GD9fs1tD2wNnmI/6toUTon8T5vriS6N/l97e6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uRIEH9AKydRwBZTWMFsxEPcuwnTROK5XKAcNeyhcvpM=:eyxLpm7SDrnyfURI8c9piLfOiHafyuKdywMifXYX6ZY=;
X-ME-Sender: <xms:hpgQa0sJ8FMVJFXA3fNhnAVldoVATWp4WdwX0mk8T1vbyFw1UA11ue8>
    <xme:hpgQa3f2RNlHSLJJHz86OH58mQ-TnW1LyAP73iR1EODcP6B88tY02lLYWSYTH0Jme
    il9wAkk15lnQ_vdISqQjx5cmFB_0KKv1KQT7-xbw-m3qHCA0S9b138>
X-ME-Received: <xmr:hpgQa9bQyBPw_slBJafoI4m-o-ZV_2Dk-CFVhmeiTI4KEFfBhE-Pbcxxt8DXCSf-BV8DVE3ySVqFPbitdbSlupIj2mtWQQWSJQfneGfKpgIYnaAvq4_3ex4>
X-ME-Proxy-Cause: dmFkZTFyI8AEwt2uTvm4hakUQpwCpSQkdsWDMpX6Tqn89jqWeEsriG+LSBmao9eqvvuOWB
    1hpDhBxm2gNJVVuVu85drDDF4LSHwIdAGkGUpLoDCy2AbJRUzJy2okfv6yi00AxG/atZD7
    5BoIUubY4iUyDiiqsjDy+1zCcIhK1EZmPOmCs/+6d5WoZbx5YBrEaflyngmY1fM+7k1oPI
    Bz7vYeidn8/j6IL8KTUZA+BTe/Db02nLMfRfdsLrS7pRceWCPptWcofPdph/LnJgK9e/J+
    ONgU9nN3iLb4iXhN5IM+pta+FqPeQj6uge47udsKb4XezHTzlocizNC1uSd4mhzQVnlrCv
    PQBeOGyPPLnU38Vo4ntpOwQ6Xp8uEeM2IblWTAJoGA0YFoebgGj3TE6tMtsReUn32pHok5
    e/L2e6DsHz6uHlQ0JqQXgg9c/G5QMvb5x3s9DpTkcdhpsHzM4v8M8cWS3Yt2BnGWsOoWg8
    WTXX06QR7uQ0W8eJVgDhk4U40K4FULu7FPheGlEl0lmdEVuG2mGvvyt5oMFF22G/C27JUu
    sLAgEOdLdx2Kp4K/cgfFp1NwGm+OuYXuN1HV7UUmcVuffEzOUaK3V3BG0qZjRtvx4mWQPC
    drE7P/erWyjw/+fPmvq4D0m72zP6UMCLbiXuB1h2ypJAB9LeYLp7tk64Jw1w
X-ME-Proxy: <xmx:hpgQayV4QxmuL70o2YD16pdtqKPCzcUEb0W9o8pKiTwV0JsGYgwbVw>
    <xmx:hpgQa3jjjSEE7QwoddGR4ISPwk379PdzSuwhIT9Os5eynI09h_ppmw>
    <xmx:hpgQa4WV_yOzFeGQ97Pa9hGKLa4Lgq0ncC5PDhcZIYRA2jehM5XNbw>
    <xmx:hpgQa2PaWPxz61WvxdVtEjPat9vk8uOZl3_UeuX-XPdQGY5JfPwv0Q>
    <xmx:hpgQawGZcntbGBZDc3uiLHJLpWW5rVxazPUwUE1-iSMQky3fYGbVjulg>
Feedback-ID: i8b11424c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 17:15:33 -0500 (EST)
From: kristofferhaugsbakk@fastmail.com
To: git@vger.kernel.org
Cc: Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: [PATCH 04/12] t4013-diff-various.sh: test --stdin -z --patch
Date: Wed,  2 Dec 2026 23:14:12 +0100
Message-ID: <test_--stdin_-z_--patch.df3@m5gid.xyz>
X-Mailer: git-send-email 2.56.1.5.g155936fbb2a
In-Reply-To: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
References: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Kristoffer Haugsbakk <code@khaugsbakk.name>

There aren’t any explicit tests for 'git diff-tree --stdin -z
--patch'. Let’s add a couple of regression tests now since we are about
to change the log-tree.c code path.[1]

† 1: Upcoming commit “log-tree: terminate cmt+diff when -z --patch”

Signed-off-by: Kristoffer Haugsbakk <code@khaugsbakk.name>
---
 t/t4013-diff-various.sh | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/t/t4013-diff-various.sh b/t/t4013-diff-various.sh
index 21c9ad7c5d0..928a07a91bd 100755
--- a/t/t4013-diff-various.sh
+++ b/t/t4013-diff-various.sh
@@ -590,6 +590,42 @@ test_expect_success 'diff-tree --stdin with pathspec' '
 	test_cmp expect actual
 '
 
+test_expect_success 'setup: diff-tree --stdin -z etc.' '
+	printf "%s" $(git rev-parse main~1) >oid1 &&
+	printf "%s" $(git rev-parse main~2) >oid2 &&
+	cat oid1 >commits &&
+	echo >>commits &&
+	cat oid2 >>commits &&
+	echo >>commits &&
+	test_line_count = 2 commits &&
+	git rev-parse main >commits2 &&
+	git rev-parse main~1 >>commits2 &&
+	test_line_count = 2 commits2 &&
+	git diff main~2 main~1 >diff1 &&
+	git diff main~3 main~2 >diff2
+'
+
+test_expect_success 'diff-tree --stdin --patch -z' '
+	cat oid1 >expect &&
+	printf "\0" >>expect &&
+	cat diff1 >>expect &&
+	cat oid2 >>expect &&
+	printf "\0" >>expect &&
+	cat diff2 >>expect &&
+	git diff-tree --stdin --patch -z <commits >actual &&
+	test_cmp_bin expect actual
+'
+
+test_expect_success 'diff-tree --stdin --patch -z --always with one empty diff' '
+	printf "%s" $(git rev-parse main) >expect &&
+	printf "\0" >>expect &&
+	printf "%s" $(git rev-parse main~1) >>expect &&
+	printf "\0" >>expect &&
+	cat diff1 >>expect &&
+	git diff-tree --stdin --patch -z --always <commits2 >actual &&
+	test_cmp_bin expect actual
+'
+
 test_expect_success 'show A B ... -- <pathspec>' '
 	# side touches dir/sub, file0, and file3
 	# main^ touches dir/sub, and file1
-- 
2.56.1.5.g155936fbb2a

