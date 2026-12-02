Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217609;
	b=AX65B/YkDlpgEbwRcA0CjAguny+pURuU8miqpMUJ7x3G3Mg8163dSlx8I3fMRCatejHT
	 +vOtQlC20ibaJpcNFATb8DP0VE9g+Tnkk2hipq0Tp9JlifKgDPbl1bKl08eflvTldo7KV
	 45M8mYcHlZpgJac659cs3HwJp3Nlch17tj9BQQyV3qpLtAfZ+SkGT3Cqw82SkQKu3idDd
	 TK6MYLpNLtDyYSfbVWc4QMzYYLv5eWbFbrS0jQDC9EaHq7nSeFoLYkKGXuO165pdVLaNA
	 3UC5LIpdG33p1fhIG22r/fOdICfL77HxYQazUtabp9bnWMiOm3xlXg4FKmwpCd4tyaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217609;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=EmnHYd/xNbn07emWuKN1dAgpRm6Sow6FBJTzt96dydo=;
	b=X+L6+JqTsd/Upn5ixopTQpvkr+87iMTIciHNiWkD1JzwHthAMEEBfILRcGr5ck/2CM8b
	 wy3HZ//WDQlhkn1xfGgrNfKyVHWZi0tddg9cwvmnh+p1yTRzCzK1AStfpW+wiBbU/n0DH
	 MOE5DurWYKQOXP8F2JMbfdghoZ1PG1JNrYHf/78Mr7CV98zJ7HX5+EsUjTCUV9o1p18aP
	 anOeL+yJpVcsB67CnQ+fDZ9gJFE73qH677ozYStXb2Rx91sxydD78MsJTVD3n+bBsolCU
	 7GfRYnxWfeUEF3I7xql4fQeTIwgZ3TIHGffjU3v9QTY/+bTlQOJ3s31aPG1FiO0HcRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=LJ0WGzfj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=r6qnQTLg;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05834606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05834606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=LJ0WGzfj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=r6qnQTLg
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 246287A0184
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:20:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 08:20:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796217607;
	 x=1796304007; bh=EmnHYd/xNbn07emWuKN1dAgpRm6Sow6FBJTzt96dydo=; b=
	LJ0WGzfj6sM4TG41q+RuLDm+0RuSZyOafXNVCVsfEnFOw1jDlIq3ADqBzCrZBF/F
	9QVtOB/2ydJ37CZh72BpNcGoCdb+XCz7ZRmAhwM6q7R1pGwPTQLW8rSVlmz4jAeA
	eVCzU3u2LRtjQA0A8UE/J4JuDaE72Rell/o+Nt1ktcLn0X2i2HClkizSFsgxQ+s/
	6tZMua50JvbIxqmzF7FmvYQNSZlT3np/ZxuZ9kWNDEDmIwyPjEbLuoALvfQ+NSln
	NKWoOtczsIripYhBvCQq3zPn7qpxd9ApDdvWEBm+t6yE1dVoXDW+LXxKaQ4SIriW
	h07GNsOzoC3ZDvbSCV/2yg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796217607; x=
	1796304007; bh=EmnHYd/xNbn07emWuKN1dAgpRm6Sow6FBJTzt96dydo=; b=r
	6qnQTLgzjpUCACQTkjyELzNLJ3ryLE41/rNQc3UuvLktH1xxRy8eM/IVb4xdVB8z
	LCHCyBS0B7MvrSA8zzV4BwpNBQMcXNH26rJKyBDUbxXCS3FLwtBzvtuA6BEU6DE7
	MKEiEl9h71WqHzSFG4mwXUOyuBr7QKGtnd6wSX3bPnF4V5PF4/mw4cujXbV7glPk
	YRSFVDTgLseXhvZSja7ZEcJhNLSjW+qLJK53r38csejNgmpV2awnS4+JBdBdO3e8
	UktMWJPlpbyytBLhPoopMzGHgQ3TNoN2/EEbKfM+ub2/wzFOMUUfkVxTSVTpJ+X+
	92OKgHnRPAzjr1XI9PfHA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796217607; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fWgWSR+fT66jFvPdsA1oUtOFAhPsGIYC7Ni5cDYg2HKyT5J
	6bxCuvF14TJJCRFiL/QrFEinp5mUA/eBLgkpZpr4LoJ8tp59iI4vbmyoI+P3HQgR
	1YxovdzO/ZZFcJ2Bnvf4fGuk6PUAvyczFBNJUPZADEMBNo3ZhuyvPNdz+zaJ/hOO
	1jzzFr7c1398xG8TaeALGIVpmxalkLaFI+5o2pPtEtp2Dp5mdBZKwvfo26vNvmg4
	RvCvbJ4KmzgvZ032LGsEZuhiKCJSfuW96CRvFJGFYxxfkmFkT9W4yJ9HnjnR2Y8Q
	34MpPMaUgtREWPaNdPoRoTMZufiKiB/FVlFUueA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:S/x672XPLEYyBDf7z3Xihn+/F19ulgV13TCxno0fKBs=:FL40sJa/ywRMjKv1AbFplzn9tYevxeovSG3YWzextf0=;
X-ME-Sender: <xms:BxsQa_COFqHEPyk1XAfn3yLRPRz2Oupt7D7k8YCJzdbXv_BQsWvnKA>
    <xme:BxsQa8g8dSP3ITSghNaGqE83n5iKz78el4HmBefqHMBXoVrwb3RZfDLQhGDCTKKLr
    qHIDu-AY4FJxBlMZGwViKXhMD-kFpm62l0SggsqUnETj70sPAI11vs>
X-ME-Received: <xmr:BxsQa_me0FPIA62I9w8XRjZhY5JNz5r1Jg7krOmbXz0mcIfd3I-RLw>
X-ME-Proxy-Cause: dmFkZTF50rnkgzi+eJ4MuPXKFpRARQlE6aBdhoXJW2o/tRkdgzxze6+aW6f/hugLKDbFaJ
    XKU8FW2iFWrt4Sk9PajRAgCNIViwnQEElS50OX3NGSAcoRu1Tmxnp6ePk1+NaKCEZ6jNBP
    YNt16dd2ZstSneeP1ZYk+cOOZj9tZmxVZMg4t3T+HCBpn3DX7MWr4IXQgDUz+jj/qD5NIR
    tBsk44X40xc+NYmUfH4VbmpXKCfZro/j5Z7ZVE0GYt81W9wEFB98WirBsaDJ9QJbafeC9W
    Q99Rc+kj50xS4cVgsw+W0ZIkIlDA6qXPkH8AEyNk4/de33Bs6ZJJ6IHTIIsy1uB82V2BMR
    Ie9mmrJNuiNy86sJHLeS+YDXwHmnoJ2dr5bLbxPiNvnrvBlSxI3xpL7NGtwqUW8EnKbQQ3
    jsoWix91MCwPJ3xd9ymhEPGS4yM55WAKxWPVn7rl5ZTz5tRFXjLEjUbMlf9JBzaLdZ37tY
    wJZiW8ze1L2x1sLhsguOyBOhS7+rhgrkwRFnUxuvBbXmaEow6DnOUTaB8o9kNzfNOhKqW2
    Fpwk9tyzh/edyFFnAJGkQdRkKQiSBt0zTjJslUXtEryPmqJg/x3RWHRRukmDQ/cyLw08ur
    gyxgIUvQPqWG1OF4fBTSwU5z1Mh3dIIMZpYp2slAZfsqKx8Fv5nNWWdrmjRg
X-ME-Proxy: <xmx:BxsQawp0U3P621YZ5cO25vD1q2HkoEpLtW1NVmfPJYj1cueMq5xktw>
    <xmx:BxsQawGaQmfocBvlwI6YLnmvSrWhq9RBUTgLnLrp2LWQyYSf4Hzh7g>
    <xmx:BxsQa0zGOvN7VMi_FJjdUcedVlKQUiV9lVaLObTwmBhBDMcWMNi_dA>
    <xmx:BxsQa9rJKZxGfdARsTT25KRN5wNsJEFQFUZxyi1TL7pHPvCVsZUWZw>
    <xmx:BxsQa4WS2biaGE6CbHDn8wtPCGDZKN_V0asZoGWwFJQOoXBe-cl865Xl>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 08:20:06 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ddcfae13 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 13:20:06 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 14:19:39 +0100
Subject: [PATCH v2 4/7] packfile: fix open file descriptor counter when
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
Message-Id: <20261202-pks-packfile-global-statistics-v2-4-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

We keep a counter file descriptors held open for packfiles so that we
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
2.98.0.rc0.245.g55e557da3a.dirty

