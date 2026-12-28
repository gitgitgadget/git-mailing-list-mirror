Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482957;
	b=hvJ84Hwj39G6eIQJGmVpexmRcF8K/5W+NtFvote0h1/rCV1YOHa+IZYPLfptgnKW4AZ3
	 olG3VDWjg8aJyFpl7HYa26KaJmSUqoMGIfQnyIUCSF3MiN2rSGstfrRiCS2VGVmju/vrf
	 kYmutpOxXheu+icfuLayHSK4egEPkzSpXpPwS7ZU18wTx+ZUqkoeApkg1qbfh6ynuRusf
	 piVDvoYoSQZMQNhGLz+h98KsorWdKkxym/mqvZiRCtR2SjbIyKNRsGCnjDxY+ZVp3DmHH
	 P8RRw80hkuXTuOT8FFbIBQG1MX+0g6pRdvOXMRHUu01d2JozcpdAEVErLIdwWyahgEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482957;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=85sFLDzVePyiTnSAtNUoN2R9/kS4xHZ+Z0ThrWfAL+M=;
	b=uqiZ+gEKsX9WHtLWvkd1ivlINiSew3mP5ASME+E5d/nJqVsQxyWIGcuTV2/Ud8lW+cdN
	 uQgJyhdmKOwRu2nom2KPFWAvzBmOPFmU5/MD0G0iIw13lyTACa0WSNh1RBSEmCijEaVF+
	 uXGCt7qD55jge+XajEZM4Wyrp/ZdI3hrzfonAQDydMJQAi2CtjvLOn+bnz49RcZBc4pAo
	 caMdz2ktkmmmj3okbSfrOvIAoHtgj+/dRxMrY2dS4IZSj6C1lIW5U6/OPXyMeFtL7s0YG
	 6Z1Edeu+iSSlU1t3RsfSlu0nmvF7GsnH9KGojHVUcO/K8IleLJu9FrKAJRXhcdP4wyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=TgxExU3T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Xfo11X4g;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168DD606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 18:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=TgxExU3T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Xfo11X4g
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.stl.internal (Postfix) with ESMTP id 615CF1D00140
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 13:35:56 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Mon, 28 Dec 2026 13:35:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to; s=fm1; t=
	1798482956; x=1798569356; bh=85sFLDzVePyiTnSAtNUoN2R9/kS4xHZ+Z0T
	hrWfAL+M=; b=TgxExU3TvL4p3CXfGsREuJAH8rB5WlGoaoSqQgX9Not3b4EuPTH
	yG09WsMu0HsHL8TieS1p+6BmkBaMhox/Ba9c7YslMphwDjH6g+CKYxGPlxCl+xpR
	h7PFSX5x5L9IsNIrTOG8KoHZbqqk4ZTzb4ltl9m8rbG7+FoNzWUYkdXH4j9mujyS
	fY42KknFTpIZrN794YXzTSm+Wetp1UPwlPi9LHhV8zcxUMGU4YrMP3Azka4vh4aC
	IvnT+8SIGCE0R4qOgcFT4AYiQ7LZNe7TM65Vw8Vsh7d/5fGHhJ2ye62wUTUE0UjG
	ci6ZzTvkqzZ720kjZUMDMQ+Q7tFA0aU33Zw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798482956; x=1798569356; bh=85sFLDzVePyiTnSAtNUoN2R9/kS4xHZ+Z0T
	hrWfAL+M=; b=Xfo11X4g5JdZ/fDcBV9fnVEUPc4kI3gbeQeX0LGQnlkyPnfgZZQ
	1iy7cS+s5yFOgaJhAYVNbImLFoxHfr6MF/cWI567jmy1t6dRjNS6a1/iqTiVosQD
	iG1LhUoKmUN3WIkzAMp0Fa1cGPUWGjOXeFfFUpmW2+EJr2nMwegXyxtQ6Pfc8pjt
	FOt7t+cwn/3d2tlIkOk0kQSl1PMqtDLO0/hNpTs28/92QCjHmG5kkOfMvDCZLKjC
	UEUi2CeTVKwPZoUjVRZbmiHbN5lF3UPLT6tqZDip1ZDxKrQqgXgFbfAIVsLKrqJR
	JHZf0GNy2LCh3dP9Te3oWinTjvpQ75NMzvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798482956; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:P4h0W6F8ivIF2y9jeJMRtq/gsP3CYZcIZLsspnSSaS9YrXH
	bZPGgZDwaowBoUiq7iSNpOXbj+SFNf15j/tlYJ//Uzg/V82VF2rujA1BxBjMQebI
	64I6WOx0vh0pfnLdpJJX6lKFkN+vMZc1uFzsIEsyTsUihoI68GDCjzHlNEwRepxx
	7LMUhpwzOhcjjt7WulDMqtinHWiSKPHWfFH3AzyB3c5OGs+urkRAZG/Urjf4y0aU
	P9bJfyeNsbkvN/dfekqQuwHUm8obKVzlPc7Na1x229/nBtkVZF33w+wWFG329s+T
	u9Cahy1u5b3gAZM0wm5EfbHM6mkM/lkPDYLZ2yw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ef4jxASL1Dxc/tVSyXOMeXbdljHeWgRT5j/mpiDlWyI=:rPi6u4Duc5SD+E/iBUR04Ujv9Ej7+8hAFKUikJGX/ek=;
X-ME-Sender: <xms:C6wya2o53ZFNDry4LNHMy7QoWFsQkIexw_Y22_8BWAmw9FuwuqdWCA>
    <xme:C6wya_eBDZJ1SXOEB9GrfylU6qdIRsB2mtUmVxMFJlzfm-EB0_61ulKAKxlVWYzl6
    07tBHRSPYvWFkcx6YPardaK5F1s1qcEtOdbCYcXslkb4YsmNs6tdaLX>
X-ME-Proxy-Cause: dmFkZTE/0eCUgYYtzHvzpKRqwjChO1rBFSLa+1Luhqq7NXBPurbX8p2+y3fLDQzIGHMmzr
    rcK35/7TXisKJZx7YBTbPSPla9U/0+DsPD2aZgi0AGpKdIIevZv9beU6sad/gx21i/Kzr/
    IC1GWwLEb5o8wVF89j9pXguCrV1Y61P6cwrFiszNa1CmWWOtUX/CRA5342bdqYqElfeL0h
    TwxIZtye5lFdlQ2IwE+6dVYYBrXZkPeUfD7Nr4mAYTAoT8OnR6gTM1VBEcplw60h+RVr6h
    sX98yq/D5ZPL6idN+lc7OjGAfn8VsmYrfP0s3dMFRn35wjJOpWlLRqXoarb1zqjcK0CZWY
    G0KLdVI2Yz/K1OcMr/mKU6gzhMRAl8QKdOTpUMz2i5rH+bfsZ9IC+dS7RJQs/tR+7yS0cs
    G7b6ehlcNUvjLz8hmHwE3/DdL/BccHze11ZcCTU1o1Vc8mmyIijKJEJJe1b2Df8IQwmAWO
    P7m3fWP9ToSDbnQJ6nUywQgZvEWNUo6RKnWlbuXMg6rL2AIv5/GJy+FNY+iHjekg3iOGmA
    AwP5KgK77lbzFznQQ4zNvIueM4rRyE/k1HyiXGM+Uwm0Ukgzt0q/nAN9MU4tRBl5JhatsS
    XbtSevkJanGzjeIK/YDiQp8q9UT9KVNJbfEe9YFw97/qKFoaaHDptuB0YUDg
X-ME-Proxy: <xmx:DKwya46mFEL_DN62qGIJ7E3AYPzGCD3O3tObOvysB-pEggKQadqJDQ>
    <xmx:DKwya53_y8fw3JCsIBhhbBdZEEAizVRGYEML5DykbsDgIMELgWJuaA>
    <xmx:DKwya0XZY8UW8jygp3h6E-r7iv7xrb-5uCDek-U48nGLWmxvJ1tjHQ>
    <xmx:DKwya05t_qNcce6L4a0ZK-dac6T4VnPSU907yZZJ0lepIKNdTbASNg>
    <xmx:DKwyazPocKcSOlDECYZLIsNnPdM96OOqbyJe73MLK9Zcu1fgTrYvouE->
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id C36F51FC0094; Mon, 28 Dec 2026 13:35:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 10:35:00 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Message-Id: <bde0fca4-1e96-45d7-9f8f-b1383d1d9d52@slotsi03m44>
Subject: [PATCH] rebase: reformat and unify usage string and synopsis
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The short usage of "git rebase" and the SYNOPSIS section of its adoc do not
match. Enable the test that checks them against each other, then take the
best of each:

 - synopsis: space out "--continue|--skip..." per CodingGuidelines
 - synopsis/usage: rewrap --root form to show that it's parallel with
  "[<upstream> [<branch>]]" (both accept "--onto <newbase>")
 - usage: add --interactive
 - usage: add angle brackets around "<options>"
 - usage: reorder continue/skip/abort for consistency with everything else
 - usage: add --quit, --show-current-patch

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
 Documentation/git-rebase.adoc |  6 +++---
 builtin/rebase.c              | 10 +++++-----
 t/t0450/adoc-help-mismatches  |  1 -
 3 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/Documentation/git-rebase.adoc b/Documentation/git-rebase.adoc
index 2f0c6fbbd1..37ce032d28 100644
--- a/Documentation/git-rebase.adoc
+++ b/Documentation/git-rebase.adoc
@@ -10,9 +10,9 @@ SYNOPSIS
 [verse]
 'git rebase' [-i | --interactive] [<options>] [--exec <cmd>]
 	[--onto <newbase> | --keep-base] [<upstream> [<branch>]]
-'git rebase' [-i | --interactive] [<options>] [--exec <cmd>] [--onto <newbase>]
-	--root [<branch>]
-'git rebase' (--continue|--skip|--abort|--quit|--edit-todo|--show-current-patch)
+'git rebase' [-i | --interactive] [<options>] [--exec <cmd>]
+	[--onto <newbase>] --root [<branch>]
+'git rebase' (--continue | --skip | --abort | --quit | --edit-todo | --show-current-patch)
 
 DESCRIPTION
 -----------
diff --git a/builtin/rebase.c b/builtin/rebase.c
index 535db60181..619f8ea937 100644
--- a/builtin/rebase.c
+++ b/builtin/rebase.c
@@ -39,11 +39,11 @@
 #include "trailer.h"
 
 static char const * const builtin_rebase_usage[] = {
-	N_("git rebase [-i] [options] [--exec <cmd>] "
-		"[--onto <newbase> | --keep-base] [<upstream> [<branch>]]"),
-	N_("git rebase [-i] [options] [--exec <cmd>] [--onto <newbase>] "
-		"--root [<branch>]"),
-	"git rebase --continue | --abort | --skip | --edit-todo",
+	N_("git rebase [-i | --interactive] [<options>] [--exec <cmd>]\n"
+	   "           [--onto <newbase> | --keep-base] [<upstream> [<branch>]]"),
+	N_("git rebase [-i | --interactive] [<options>] [--exec <cmd>]\n"
+	   "           [--onto <newbase>] --root [<branch>]"),
+	"git rebase (--continue | --skip | --abort | --quit | --edit-todo | --show-current-patch)",
 	NULL
 };
 
diff --git a/t/t0450/adoc-help-mismatches b/t/t0450/adoc-help-mismatches
index baf3b1d809..0051860498 100644
--- a/t/t0450/adoc-help-mismatches
+++ b/t/t0450/adoc-help-mismatches
@@ -35,7 +35,6 @@ name-rev
 notes
 push
 range-diff
-rebase
 remote
 remote-ext
 remote-fd
-- 
2.43.0

