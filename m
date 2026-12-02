Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249718;
	b=S4OTPE4CXKGLMKALtv7rZLvbJMVJds+pKnFzESxYqfctra+iv6t1v4CUczgraUKs9/Pw
	 Hm4IxBHe2hgPtDx5hvtDAFXfndCOBvRgOdzCjcSEGjRCsrzzWnGLsPPhc+YxbyJVDqehm
	 ZNXIa9jpgjrjLeFInltGSAQ/D0kYT+54t2ptUhpor/mXjP20+HbrrF0MKG+ecXdfBpmhU
	 0PRYCAqzP+B/9qHXFagUexKgjhXIYgBG/BlMaBvP5H2fUebwcOs2DTEoddRrJdCbenDgx
	 mbExv30B7NwTktejNY8Lp6inC6/LZZlogMO2ljzN1D510tFoeE1iwX12eH/3adOpt6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249718;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bvILhFESKQUdAL0cXWDfoOaHFIMonVMERzllUUuw/XM=;
	b=pdDrgUw025LwXpdTmBLnyAJZEaUK0dKYVoN+BtbC9sVlb6LIol+cOzcjqm6sHEEf1dQi
	 h8nxfXzw4Ifz4/3GsHgAvDNlFYHc+mKwXstmo++aiBb6WptTgpZcoCPF7qYdRLam1icKJ
	 P6hnHvsDC5K0JD1DNImXT1/GnWwkx9tKK/PQTn8jr922IfGBm7N7feTQIpcC+WDbTX7En
	 GYcC0qOyoI2r8ltMHOJaXrzR5XbIpqQUiHc4SC6F4bzu9+Tj/bXWoQcWAh4mU9IGYyBnb
	 Hkmh96vgyy+6QLBPb3G2+lB/wuCr/5pczdpu6A7GlHMhlnFlY7fKYvdUn0uBDSV2aXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=E8Zf2XW6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BY4+hoJW;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD34606A32C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 22:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=E8Zf2XW6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BY4+hoJW
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 641E7140012B
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 17:15:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 17:15:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796249717;
	 x=1796336117; bh=bvILhFESKQUdAL0cXWDfoOaHFIMonVMERzllUUuw/XM=; b=
	E8Zf2XW6XHSMS6BWke/3w7z4L3C8JN5p4sf6SoLyPwLi2T2jZVuNMUfWH8wjd4pN
	viQSyNR4Rgrp+R68f+8XOqAD8wCd/vbGPW2txlOHx8yangZ9qucptV2dOIPjQH3w
	PTdWkt7qVNXOgMkPZSTlTPixrZ/lWZcGNonn8aB50IrdSz6xiDZ93IPnvTT9yyMX
	ahhNiGiX8+dq0hRkSGR5mB43r6MaWxY27J2LQVKrzYrWOIi3lDHKRFQSf/oLL09Y
	dl4Yxh35t6fAPwFbSgFwS8DDTsgYr/Af+08g6bxoNLSDF5ip0jYH1Z74AwazaDuR
	fxJcyagFC0TMFoqLdsvfBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796249717; x=
	1796336117; bh=bvILhFESKQUdAL0cXWDfoOaHFIMonVMERzllUUuw/XM=; b=B
	Y4+hoJWavIyh3Uf1qjQaThPv/uXKAGzACUvWdI679+euRbUdHf4BSDtMdDDB7lRE
	0XoWVU8o2NW9oBAbmPaoJekAHRu/iVC9whYBfGNEyGfFlJX+1zDLsh9U3YSXR1Sn
	2dsEImQwyC8xytWwaVG0jkSXBiT6hswDTnAgf7lagPOLQ3vBZtCCYhkPdtd5GR/0
	XnER9zEFCPpfkvjJusGHYu9tMKnTbLtgI4gfmlD6OGvmURqSC+5dZG/cacmv4iJo
	YSPPeoMPupzkIDP+mU3gDyZT+U/7zNej+Syl9OhP5RbNA3yRDcKe68u4pSGECVgf
	p2+IlVhzEAwl0bW6hu2cA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796249717; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:QLoJwr16NbHxYBCUBwcpjwUyUUNGf7wQlSJAEhUdB7TTtPp
	TY+Y0+SsLo43SvElESSg5D0C96LAJNsvnleM2cYnv3MUu+PHoONEbAIGkA/Gb9hn
	tx7QuzU2o+PhMjSXE+rhQiYF25YGAnrE++G0mrQWCkExXdCKxfquIDwSOIirbVMG
	1y+yOUOB6rhFMmq8IbUosbwOrGxQk612VwukYroIpQ3Lv+0ROO3GJkd5TA/iKbQr
	hZfNo/nNoajpBIbj9I9eUj5zJbXtjCWLfGtEoIezFm52teDwCbLufjqwjrLxKnoz
	ex+rQAdg5xNNF/ZF3BX2NeCKBfGIYsQ94WV3o/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LXLT1xBYOTj4qx5TrhRffQFQXmvMQsSRKQkDma2SGLE=:9Z69joUj+2J1ZCeV8wzHrV57Hg8nP2KMWDIWVG73MGg=;
X-ME-Sender: <xms:dZgQa8_u59igbc605pfN9IupcvYLD0hl1NLrTSucxCnEVWvWyBW0dWw>
    <xme:dZgQa6tHtjzjGmUuj4cQY_ubaI7-wEUfpF1UabMYCXgT1aeBFQjCHQOyALf8wx64h
    cedZLwQMqz1uNgc9Uuz6-UKD88Umha5jrndV0cRBkFxXwkRZX5ewQ>
X-ME-Received: <xmr:dZgQa_ob7S1VJO_3Jw60Nphi7Lehe-tA7s33P5J2Y-HE4lVzWrkksUsBMb8NN3msWC60tRFyza6HjdCxQbt_96kAhrAjF8CRVKuXLKGQ7b3OU7eA-m4SaEw>
X-ME-Proxy-Cause: dmFkZTG27Ml/YuSbYnCd5JfQbPXRQsveRIRnRksGK3W/LMKAsg7tBv5xwlO8/KksamYNW/
    iaaKP3oAF70H25kF13D9XP9asC4mTz66qiN2ekbjQni/1V5SKngH7OykbafzvIp2k1txrV
    iU2Qlk79MVlt+UQ40uFaD+dCjKdzm8vWS7hBPA8UKTNOHj3RAEHslasbvU5RgbvhkgQLon
    2fsSERldBhZsD1m3LtSz8q4M0mwlkdxCA2aPR53P7NphBgvwxbeWt1QfUWXhL5S8eJlG0z
    0aeceOPhfOEXVtZ3+b7l6rUjx5k2E3z8PEH7ivaFghW5xw/Qlr2Sizzk3XlIm8tlPD6CIr
    tO2MmwhUUdOCMCWkrkb/ofynKgNmr5QYFayJSn3ErYHild3Pg118Ya9p7FSKuhQJPkbDZq
    KtjY7E+16mycrCuaxhi56/utKhCRVvtXupcYrizH9rn4AsxVolczCF+8p4pCJ2KtzSwccD
    dubtYSdZsRh+x8zz2MuicyQRhgIGYVQYJfFRt8r+QMu+Aqp9ywW+St7jLtsatTZS8LDW1W
    F39xDNcquDYgmXif2mR/0c/v4HVBKP0Y+DNN06A3gisYE6bPtxEbEjYXr2Hz8RHCK7Iyh9
    1eXpkH7aH9+PLNgnR1XUx3IFAg75zManp0hkib7ZiHihlDcnHsqSrO9QVaaw
X-ME-Proxy: <xmx:dZgQa3nOaVMW01d-ySFN2LMkxckVYRAYGHqGByRMz0t19-8hRplvog>
    <xmx:dZgQazwd4MI4Nm-d2wZaOMVNcG99Ao4Na1Bu-YK5G89KOmlzSSoNQw>
    <xmx:dZgQa_lFmOxzHvkGKoGHE1IBv5bUEz3f5iAeV46d4Ry3vAlxXMl4cQ>
    <xmx:dZgQa8cz1NaNHYIbpgcHMZg3tQqLyZw7eVO-4aqiv-CuXRF9gDBvRQ>
    <xmx:dZgQa4WQf30O--evu2LGKx4WX_hf2Fy6Ls0dg0Hseby1JpI3mBXisJKd>
Feedback-ID: i8b11424c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 17:15:16 -0500 (EST)
From: kristofferhaugsbakk@fastmail.com
To: git@vger.kernel.org
Cc: Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: [PATCH 03/12] t4205: test blank line between commit and diff explicitly
Date: Wed,  2 Dec 2026 23:14:11 +0100
Message-ID: <blank_line.df2@m5gid.xyz>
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

This comment and code in log-tree.c:

    When showing a verbose header (i.e. log message), [...] we would
    want an extra newline between the end of log and the diff/diffstat
    output for readability.

is not directly tested by this file. There are two cases:

1. Terminators
2. Separator (--pretty=format:<fmt>)

Case (1) is tested by 'NUL separation with --stat'. Let’s add an explicit
test for that which doesn’t use special flags like -z.

Case (2) does not adhere to the comment above, though. There is no
blank line between the commit message and the diff:

    $ git log --patch --pretty=format:<fmt>
    <subject>
    <diff>

The reason is that terminators are added after show_log(...), i.e.
after the log message, while separators are added at the beginning
of show_log(...). This is how newlines work for terminators:

1. Custom format is printed; missing newline
2. The code below this comment terminates the commit log
3. The terminator newline adds a blank line
4. The diff is printed

While the separator case is missing step (3).

That might be a bug judging by this code comment. But changing it
would break several *other* tests. Let’s just add a regression test
at this point.

Signed-off-by: Kristoffer Haugsbakk <code@khaugsbakk.name>
---
 t/t4205-log-pretty-formats.sh | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/t/t4205-log-pretty-formats.sh b/t/t4205-log-pretty-formats.sh
index 5048c3b4c39..b03dd647ee4 100755
--- a/t/t4205-log-pretty-formats.sh
+++ b/t/t4205-log-pretty-formats.sh
@@ -118,6 +118,21 @@ test_expect_success 'alias loop' '
 	test_must_fail git log --pretty=test-foo
 '
 
+test_expect_success 'log --format=%s --patch blank line between commit and diff' '
+	git log --format=%s -1 >expect &&
+	echo >>expect &&
+	git diff HEAD^ HEAD >>expect &&
+	git log --format=%s --patch -1 >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'log --pretty=format:%s --patch no blank line between commit and diff' '
+	git log --format=%s -1 >expect &&
+	git diff HEAD^ HEAD >>expect &&
+	git log --pretty=format:%s --patch -1 >actual &&
+	test_cmp expect actual
+'
+
 test_expect_success 'NUL separation' '
 	printf "add bar\0$(commit_msg)" >expected &&
 	git log -z --pretty="format:%s" >actual &&
-- 
2.56.1.5.g155936fbb2a

