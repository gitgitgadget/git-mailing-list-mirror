Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582870;
	b=k5JHs9y0UM0+H3bkcDu9ajO3+49VoSx/b9Ed8neWVgHK3oSCsT81Gz9VodebAfbLQNIP
	 I/P61ZkM/dcsKg/ii9Ie/zEJRGAgWy+dEPlDZRsR4nRqTd8gQcJwdJHZrDefSGlPXf3Ha
	 jFvMamzzLNIRhUne4PZrePNrzMbCANaGl9uLPAIlmQtbm53ApMOrJaUHeyAE/GK7ilmHL
	 fmaDnznZjY7J8iBMBPk7zYzNwSEmyrB38/Q9hS20/obyZA1aw6pmgc6HQ+Uj74dpJyWV1
	 Gmi0iPAFebbMVVdZeIn5XuQKGIjJXaOVJvbWQ7STMepsVRwqgoZXFy7PyJVr8ut79TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582870;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=iSekkkMT8e4Q0UJT74fIQUHm01dg2kLxaKoV4vi5uxw=;
	b=acd9qNlIhF05b+Fl1+Oz5/PjjdKwxlupYFFmcbI6pOmvZdnbLS9iedB80dTHYRNengvx
	 f9p85L9j++TVhYv1RRJviRY5kISVJsxktwu3B31P2USgtY3B59mDe2dlZF76wIntHuNt1
	 MUOTwqmJsbDs91tlfEghBIpk//I6VIIxLwXO1wjRaO89Ppu/KvOB+tu6cmv8YN2LXg7gy
	 hXUGa66OMO7qoulYIwux92tp2V4JfIYurljv2XbGrk1Q5AIjgBhM0qRSYVfWJFuy/PiQt
	 jVVBbFWyGhukzgQZrXJuIKhYx4F2lF2ZDjQamdHCR6weNiphSLmhFGMD7OVT6XNw3fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fdDSVzUM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e6QJiXsv;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E08606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fdDSVzUM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e6QJiXsv
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7CC201400256
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:34:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 03:34:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582869;
	 x=1797669269; bh=iSekkkMT8e4Q0UJT74fIQUHm01dg2kLxaKoV4vi5uxw=; b=
	fdDSVzUMq2KKaPhmnlgAtV76Jl9Qkd8zytgtqJNRe+R2QUIVWumyxI8ypHCTGNuR
	qO4SfJDi635me2bX4yO5ial7TExlGewxDMhvD4Z5zWmNk8BiINAv+0sZdJkJiyne
	nqp7UNIPGc2Hcb12+TWbqNRy5INdsaUyxHjxeO3hOuJI13doyZQ9c0TYdjXJv05Y
	AzqBgfi1seZmX1Kj1sgL3DFVkRjmhFuadbsQMG4TAFEDnwAcDq1JY8zDT7ojKO05
	v6uIRsD3dlMFlpZX70ZHUOjwDJxUI6GTnjkn1NWsMM5QlhWEedzp7G0IqQvN8/Dj
	MueyXdlgf5KoiZ8bXIvpOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582869; x=
	1797669269; bh=iSekkkMT8e4Q0UJT74fIQUHm01dg2kLxaKoV4vi5uxw=; b=e
	6QJiXsvdaYmYI1IWPw3nSzABN0WC1VdlOD8oEZfFbIQzMM63LG90NznvcxNCzpPv
	IK2De+cZ/KfqaMuriMrSlVOd/xTTX6zyGk9w5hmXc3EU9S2p8rh54bdp1exKwbu5
	dn6SsdKrXfYq9pLt6qrPTPVIdVx5vtGLuCxIrFLm+dHD8J4Zflh+QDdE9/tDKnxd
	AVmKwEbmgrhfGcYTUa3gGy7hNHZQ3eeJHzqwyCc/m32pRLnAZODkMIcCuv08Xogp
	xBtH/zku+AopErLFJ2PWeFYRu7bxRE82YcMFyMoSQiLxnXQ6djH8KbumN0Obk4Ns
	CahEu0e1hlTjjX3KpS9+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582869; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:k+9QylByahdWY4qKDU2OC7JpQtjGADIOPx6cHy/7Nc2Ab0x
	WbZ1hJQAuGSOfn97W9Yy9b/jtpPFHum827MSLpjJq6Au34izVtUMWzaUBlLvc3XR
	L+1zzK76Sqr6KIratjO4NS3szSgDW2EcbnL9gJvxs+s6Sc8fK2u9AYuSEO7F8T1k
	z/E3Ya/Jbwpttev+qOrX3gr8eOEBFyIb9vDryF9Mh+9C9VTZoDdCbh2ATSuD/VyO
	WOMCQrg/yCE+KToQEkOVNU0Z8mMLlyyEAaCPP72GcDZsiqIJ1n/mbwP0r0275MD6
	3CporDQgxKPxqF9YThRcxWj1aedI9vfeQs15f6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QnBeuAkqXy8oWGrHdeJ33s7Db3S48D86WaO11JkbV4I=:U8JFlITbr3sPAHbam3x4gj+4tINMpA42k6ZKis8GCxI=;
X-ME-Sender: <xms:FfAka30Hk2m47pyWoDRkFT31JanOesqr6SjRCSOT5QcUTl3-qWZ4QA>
    <xme:FfAka9E-v7yt7tFXmBT5MEFYXL5zXPRKlh8Q-6ImEz-ZS1Pik3il6-SjCNpqK9ieG
    J0n7oOTYF_g8keOCt1aUw4xe6Ymc2xdRZ_3jdPb4As2CJfMFksOQ1M>
X-ME-Received: <xmr:FfAka86Sc8QLtyY3d7PSRVD9y40voJAtjn9U8RChRkoVcTkwGyB63t2_hWODBEWMk1pqVA>
X-ME-Proxy-Cause: dmFkZTE/S5CCwmzJ1jI3zU/KGIjWYvIUxyb5TrFXj82e+QrgF2EzkfDN/5KIHeEpnozDGW
    /cdNxdYhcGJUPqmF0S6w5fpV+hZDXPKNJNhelOX7ZGsvE+htFDYwuh9OgFTFOADSySZ9nB
    GDk46A0fLqvImggFAI+nuL5QW0IBWOQOfAC2Syq6D8fksTwvUoYIYqEW7q764UI0G9wm7/
    RJuTvkBboxZsjFEgl/KkAZWhuMgJEseDK/BD71PbWcB37gZoxNYfQF+z18BTYcGXK4qA46
    wlDUowWOh6lraxVSXQE2QFCbZGF8qSLyRxlVeQqlrrG4g5ooiIe+fIHvAXfH9lPAzfHUs5
    3pVZg2xqeZnL5hQ7kA04bXCgrIaoRkQbYoGpfVOFddipEGwZpPgRFAyG6cziUW8S3GYhr8
    +utoRvDZCL/lMQgVOZy0EceZseHjrhPdIYiC6q26IBq/1DfMYWa2Vog01P2FPJPf+xFaS0
    uH9aYLEyXw/gdy5MNQrG6jTQgmfrp5txalKxoPCFXoXlk0pwjLx7o52DY/Zt1UyBp8GdsO
    6qLOfx4Ovnz+kFstWh39CtUBLNaDvMhjOMWXfqBs7RJOoNMi8SVjBdpdcUyOFmjZas/mJS
    9mS2YxvLmqV/iBarclj4IsWVIO8h24Anw2bII1Oa+h7uMg21EopEmm/SuJog
X-ME-Proxy: <xmx:FfAka7ujIk7xsG9AkSprBQdPumnAnY4j_d4ZG1rtvm0RYIti0uUIeA>
    <xmx:FfAka17ufiu6qSccha8otZ_LItvUMUv_vDsPBp_2I-Z8m4QUboxlCQ>
    <xmx:FfAka-U_ciAGTBN6l63jCkKuw3NRaA6u6U1PUfkWkB-At-TJ1hOswQ>
    <xmx:FfAka_8FFHspsBn6ywceufMUX2LpMP8QANAenwMvmf8yl1f9eFu68w>
    <xmx:FfAka6LKUz012sTBbjrIEdCI_KAPSwhGhZEiOYAAgQj5s2GRNZW6U99x>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:34:28 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 940c37c0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:34:27 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 18 Dec 2026 09:34:06 +0100
Subject: [PATCH v3 4/7] packfile: fix open file descriptor counter when
 fstat(3p) fails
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
Message-Id: <20261218-pks-packfile-global-statistics-v3-4-73a9df1f9d33@pks.im>
References: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
In-Reply-To: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

We keep a counter of file descriptors held open for packfiles so that we
can close packfiles when we are at the verge of exceeding the maximum
number of open file descriptors.

This counter is incremented when we open a packfile, but our accounting
is slightly off: we open the pack and then immediately fstat(3p) it, but
we only increment the counter in case both of these actions succeed. So
in the case where the fstat(3p) fails, we won't increment the counter
even though we have already opened the pack. But a subsequent call to
`packfile_close_fd()` will decrement the counter again, and consequently
the counter may now underflow.

This scenario feels rather unlikely, as we can expect that fstat(3p)
will succeed when we were able to open the file. But it's a bug anyway,
so let's fix it by incrementing the counter before calling fstat(3p).

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 packfile.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/packfile.c b/packfile.c
index 9b03258311f..accfd230670 100644
--- a/packfile.c
+++ b/packfile.c
@@ -509,12 +509,17 @@ static int packfile_open_pack(struct packed_git *p)
 		; /* nothing */
 
 	p->pack_fd = git_open(p->pack_name);
-	if (p->pack_fd < 0 || fstat(p->pack_fd, &st)) {
+	if (p->pack_fd < 0) {
 		ret = -1;
 		goto out;
 	}
 	pack_open_fds++;
 
+	if (fstat(p->pack_fd, &st)) {
+		ret = -1;
+		goto out;
+	}
+
 	/* If we created the struct before we had the pack we lack size. */
 	if (!p->pack_size) {
 		if (!S_ISREG(st.st_mode)) {

-- 
2.98.0.rc2.307.g244b56dba8.dirty

