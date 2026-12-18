Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582883;
	b=w4OY2AFDlgDWLWMcmVDZnl8PsTHPpPUs3VS24xp1Dr9WkvF93yL0yqc/Emkn/XNyfzIN
	 NNpp2lOPVUrGEYDQBekjRoHlx6t5aCS92qboT5QU85kn10H0oHVIYnvZCmaFuXw/CwhaX
	 iX5H7uKhgw8gsWTl0hBZox9GCA9ytZNIDodl1w5JAo6GxuFj5ylLW+YwpU82W4Oxouj+Q
	 MRGWUgWs1kjW2TZ1XQ/Ci6JZCLtHKXS5vGPq1xpHD3CIbPrgjEgE5RWKvpTf8L2QnStH3
	 83Q7CPau4FMnU1hwHQbO+c3oMTBO8zJ4chdXh9Bs/rbZo2wtfxZ77gN+/j5s9Mg2+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582883;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Wp+6BjdJtgUqcEh23dgfzqwOsvgV4eCoCX4DBQ4NovI=;
	b=sMNqeuIbedyiyjRf//aq2EBbTiKZDbEnHiEvy9MurwZkTFZjRkFiGPKTMbSMjdqwVtD/
	 HrfpXCj8GaKCJ12ZsUXNG8DGMlCvul6rRVERk/7gnsyPxtDMwjxSH2n/dWW3XgFZSGSor
	 suoRvVNQgCDwKQV1bL0eBDQlBjHLdXq1M2yRNQegUsu7wMPyRfDaXlYDaWbQHeyhIrbU0
	 bEePmy7ktYcSO3yCDda3HoeAj1VFjX2Fp7zcpLNJYtAd+zRqZO6rUktck5uCDB6UbcG1U
	 qqf3QvBaBNm+CxEZKb2jfhO5kq3TqaH5fr71R5EEcSrkmzWdSydwk2/tyeeGoTMSIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="I/dHUUTi";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FKyWbZNq;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E18606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E18606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=I/dHUUTi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FKyWbZNq
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D356A14000E6
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:34:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 03:34:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582881;
	 x=1797669281; bh=Wp+6BjdJtgUqcEh23dgfzqwOsvgV4eCoCX4DBQ4NovI=; b=
	I/dHUUTiIYyD3P+CdRYNeo9s5I1/TJ/FncysCKegpaoT2Rpdy1L17ssxQ+A223Kh
	WjtY7kETbeIddUb3iRCzKlTF9nFNCTGCzyZ+MXZc/3+3LfyJN4ECr/tj5NnwMklo
	VjuI0lP5rxLYm3otXntGlw5YN1YiOtst8ZVThYPzqzeJ6sBWJHdy6DOOwSnizgIn
	fgBZZVanmaNjMaTWk+Xwbih5Ya1j0yJA6TR3V7in04saCYrOs3s7X8uO+dJHkEUN
	IMH+Cw5idcmt37F62aYSyenPNzPN+QTR3vZ7beyb+MmFRYBEhdoHiTs2cLI1MfTF
	l5zd1s3hbAcN3qD90ERFQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582881; x=
	1797669281; bh=Wp+6BjdJtgUqcEh23dgfzqwOsvgV4eCoCX4DBQ4NovI=; b=F
	KyWbZNq9reTUlGLaESOdTHKqQXBMvlGlncE1SfzQEKeJT/yyeN0bCCKPRcygdn3U
	am87hy59pcNyKTAifWF1BeU4z34ov8LDWSrBMRr4hfDIBDyXGG6EnZ5q+vhiIHdC
	y0dPWgZuIag34ze8rNLTJVRexyaZMyWrzXZDk86MKhcI0NzrGsFdaPAwvm8KT8Y+
	vv/LpCFqGdykUi/2XLtN5WL1sccabiNKtNGKwImjNvWnuetHgOwNKwYPo6gFlew4
	xMN0VNqwZDeAP59qn6ZzVn+wDXdvZ1on2620+WVYcV2JFe8lGUHsQ8uoOE/QI9Rp
	QqjF4hPy0Ug9a/+5maL7Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582881; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:l13tV0Az0BNcoa6E9lkHoOwWKZMKk4e/tt23j9W/VgLmaL2
	FWyiAU9bAaJS+rYDUlhsDcsmlOXys9qSSWk0PhT2HH5mZKD5OoCTf614RkcfhR8f
	urU6kcPLFm+h2fek7D3cBuBRyqjerFa+SB5npomGKJHSx8tNnlm3doc7gSIVTg+c
	LmBmhT+9fTPndVtLTfr9PPBfcyHYosUS65UrknT689tJWSJOhMCQb+1wkKz2gyzN
	Gf7FL3LYRaWE9XxyHYqq9rwEUtCwdEEa4TYMQSyYGbXGN7+EIzpoFBv6knTgvU+O
	LyuAH3rcsW4jq5SpT2NUMH5tPjcFd7MZZWBTT0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QRecPHLo2Q+mtjmUJI1pg7XRrY5YOSZvEtcMMsiAg3s=:FH6wzehlVumXWIkvvoW4pgwM5ccZRe8FIr7ef6duqjI=;
X-ME-Sender: <xms:IfAka-JZZXekAdfcEcTSioWY5X91aVv2EytgNUqXxZpt1IhhsmUmeA>
    <xme:IfAka9IRbyCC5Ok1VxBCbvPAjf7Nh59cIkiWnRmGJ_GXG3A3_0sNMBnjrp2E7nDsq
    EetVoGnBApr9qb0SKsIiqwzY8bRjKu8cWH4LccxakaiN4ozsJeO3WI>
X-ME-Received: <xmr:IfAkaztQz5D1ggj7gue9m0HPgUrbPv9kJ9nMYcqKVdZ4L57P_NYWcy9N9k9qqch5iJ7boA>
X-ME-Proxy-Cause: dmFkZTFAiKHq8cmHXTe3UP3wNPpcSTncac1Zf5O62rGdVHM2HOyntQRH49tUVR+MNz9wFG
    l+3+9pLjG91tRHoUzUGRW29xdZ1u2FBnR89AcT3YXOm99BMfaZf7CN5pfV8IHJHG+7668r
    Gs/+eXDJzSOCNj+6tCospbdKj1QyLhBtj5VGjGHYDa4jAprHUkNjs1hQUQH9iQXp+4otNS
    bbu5M9RLEZiP7UdIyY/jvhD5nW/qSgd+Zb3GQ4rvHHH426iLW7950Qzo2LyOzyGaoR5eMx
    E2CPmvrVoUgfVLbMYQuNsWXKwRZTpH9dQulx/ldYyg0ehRvgrm2C55YirraBHVz8TZDFMg
    MnfBsQzZtiMMZNvvC/GdM9su+SrhQ1DRHcjA8cChtLiT7BTUs7fZvNFFuUo3bngMmncFxH
    bgvTuNtVqCWmaINaT+nMhAlWIq153J9xi2g61nsVA6O9jco7atrGWw7nOECX7W5w3aEe2X
    XW5m8Rv8ySjBNGy9gbhzQWO4bunAUSsQ4EeDqJ54ihTvnCo155xgbZi2WGA69O+CDHWpZV
    EUtaqO3jxB6yMDAcCzi+AdGuYaq9JfJj8po1+KOOnUyNGzx8N/2MXLdBYaZe98cNfiwKR2
    01YEqdYbq9Y5wJtfSKspkxz3xAoWDB7WuIfpqZenBV9VxwTc0K/6XFiumBew
X-ME-Proxy: <xmx:IfAkayQ53uPkrDJ3eJR5XevDGL-R5l3ECM8SBcyoakfxX-3ggm5Bzw>
    <xmx:IfAkaxPiZT-GzP4PGvh6mvFJlmh2ghBcpqNLr_7FwB4EP9GAvz3mhQ>
    <xmx:IfAka_ahmLmR3qYYIVB54M80Mzz0FtdByESTP_eATsSQA3RpXVFQfg>
    <xmx:IfAkazwNM1JtnSaOyLSuSnvi5zqoomQ9fuerKCfh6LFlf2Krah3-Lg>
    <xmx:IfAkaxe0NBfugK_B9DiexN6H7F4jKgaFcEmijMOLX6-1Xfdu-77FQdbd>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:34:40 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e5965282 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:34:39 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 18 Dec 2026 09:34:09 +0100
Subject: [PATCH v3 7/7] packfile: skip closing packs marked as do-not-close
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
Message-Id: <20261218-pks-packfile-global-statistics-v3-7-73a9df1f9d33@pks.im>
References: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
In-Reply-To: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

When closing a packfile to maintain the maximum number of open packs we
completely ignore the `do_not_close` bit. That bit is only set by
git-fast-import(1), and as that command allocates its packs manually it
wouldn't add those packs to the list of all packfiles, and consequently
we won't ever try to close such a packfile via `close_lru_pack()`. But
that feels like coincidence rather than proper design, and the result is
rather fragile.

Skip over packfiles marked as do-not-close to reduce the fragility. This
should not result in a user-visible change in behaviour.

An alternative would have been to just drop the bit completely, as
git-fast-import(1) is the only user thereof. But we can't because it
calls `use_pack()` indirectly via `unpack_entry()` on its written packs,
and that function will close a small packfile in case the mmap window
happens to cover the full pack. But we also call this function on the
pack that we're currently writing to, and closing that pack is of course
counterproductive.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 packfile.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/packfile.c b/packfile.c
index 5b1358182c1..6323c44c1b9 100644
--- a/packfile.c
+++ b/packfile.c
@@ -414,7 +414,8 @@ static int close_lru_pack(void)
 	int accept_windows_inuse = 1;
 
 	for (e = all_packfiles.head; e; e = e->next) {
-		if (e->pack->pack_fd == -1)
+		if (e->pack->pack_fd == -1 ||
+		    e->pack->do_not_close)
 			continue;
 		find_lru_pack(e->pack, &lru_p, &mru_w, &accept_windows_inuse);
 	}

-- 
2.98.0.rc2.307.g244b56dba8.dirty

