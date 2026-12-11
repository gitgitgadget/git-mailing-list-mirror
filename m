Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996135;
	b=OL/MgMQdEOkhkLt99o9MhsX4Io0U7jM6um+Afm8mrEm/sxSgT3Jh2TGpdOdzCtHuRSpL
	 fgRabSxY3BOZPBzTyOn6DN8vymZ8ciEXtWhg3NBnbKaUPTrE3MTeXRv9WlLizC3k29l5d
	 SkVUJLNt3kkBUZuh/QlG7U5/kotZjUxFofhayraVAkQvh7A7q+f+VfzR5DfMke2sWQf24
	 k1/LSj6FT1hHkXGR9NDRAsuLWQhxko4O6f6jxz9X9JHhG7LZ+a+fVNjZqrbsBww+El/Mi
	 VihB6pd1XYpR+TERVy2OyBIz4G1k5Es04xlj/A9OqRiuFpKO2unJOjBYYQLUzIv71+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996135;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=9Q5d8eMi9F+97hvO77+S3KQGyaoaRrbPOaEe4sKAJ8s=;
	b=bXfqo2/2SsQCto5ht8YlKUZr4T8jxpZVCtzYoMRmaJIhAuH0WIKCdoMoBkq0TushZn5b
	 KpNukIP9jxnQ9L2fnIj0MZXsNOYM9nXJCxLyCQl/G+l+3VeF5p0UncOZZthmVLMsKQYbk
	 Utp4RQ/o5aG2cJsrQziAEQheoATMWyOR7iD5cfI8Qe3Hizh1jq3tjzPphAKlpWkvcU+X3
	 pEtDaM44RepRQz7FxN+ltr6jKbsnIBRmGGXXEdYk1/6l2rgHF5avhs9HRKTJyxanS5H6K
	 YGqp2fCs8dxH8x/45oW6ivLw9nOyw9Kr4ohx5xsB9F2upjv5TZiLoShpLNdW85P9GKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=agjOuLrd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vQJgKIcc;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695DB606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 13:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=agjOuLrd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vQJgKIcc
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A3EEE140014E
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 08:35:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 08:35:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796996134; x=1797082534; bh=9Q5d8eMi9F
	+97hvO77+S3KQGyaoaRrbPOaEe4sKAJ8s=; b=agjOuLrdvtOydbmQM6oGAGsh69
	m+4jFY+l4TRoIMNCCDnrFLDWa328aPsdm7yotjN6T1pu0mj75HzINJTJha9rnZ6A
	UZHDUnCGVNz+DOtshqMFv8tm8OOC/a0AJB8djIKxoO10kU2C89+t4wlDaExQ8olD
	5PKYVq9zgmO0Dk319kyH7hq+L2d93NAeY2mTn0clv3vt0CubjwX8wJIXEnwscM3X
	0bqzfAe22aKILCLsGrg4Jy10EDLOPzL49UlNeFu+2zf8tvWKTX/ulrjAO+zNFC7v
	YUO82UBAciBzAxHI2gUGxBjitYpJ9sYG692uTv7qx54f5+YVcfBm4d1ALkvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796996134; x=1797082534; bh=9Q5d8eMi9F+97hvO77+S3KQGyaoa
	RrbPOaEe4sKAJ8s=; b=vQJgKIccv8qzP/AWppnCOVBRWVYHZBr6vNWuRhVtkNiW
	YzrydWJQL6PsSLnQT8yoWeHrQf3/b5Oe+djK8De2x4VLyKOV5zoc5O2D8UChCmGT
	438bDHlR4+LDQtcmUOu30bxHkYR8ykwzV66dlmcRcHnew8h57udKJLhUVa0HSHn5
	Z33YMB5n6oo++O+2t/BI4UYz6WSJqC/pTEdwVKLMpavmx0tQtqnstrwhAiwL4BdP
	Bs5JETNV5sMak5ehqSRuuVol/OxSSSzxIrmnW0cnrXaedqdRub8FZi/G5+9LVUgI
	RwIUPQ5MMQM1cECkqz/wlu0bvHLcajTPKGnlJl66yA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796996134; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:AXhgugfqFk+VjaG53yuz/JsytuS+F5EQZKww/0vuxEd9g46
	QVd0VIV/IeF/JtuMFSu4lUSP9Z5SBlvXeF7K5B+o2y5Z671BQI0DYNR4chnrYhws
	uC7iy6+RH1oUAlK8lu/7C0KzUzjbMQq0CLv/Jshcp3sYTyiPwp36PGHChkiDEBtx
	MdUnm7NFCh2ooM+mlxUtMfFR2RX1AkWl3e5MorMJ9jg9R/QE7QfUsDZ4cJS0xz/f
	mmk2bsEap7VpufwbD5zoGT7Uadx6BvkOy2jpQkd2AK4HBFZHj9TEoRtESu1aSdLf
	uPVHxRLYwRql5NOrUB6LkUDloxuI1BNISTqT0PA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:WCbvFyboQVAvyx/2ThRVg2b1aRTUtWohYBjzkHJfs44=:xO/UofT9Khn1QXe0me0FsxFu7Uew+Hdj6lwTnLq8Vmc=;
X-ME-Sender: <xms:JvwbawljKtnDnuoOHKsjKLZydFXl1EtVP4zS_u8IC8AvM-EXShBDQw>
    <xme:Jvwba2xV8kxso5RAmYcQVJza5rjN0BtxXYI_jYUOIwAISn10ozx_2bqJek_d-z44U
    bymuSHbLdGpHkQsfxyNtQBR6MfldgEYQXc841oWHNxZOI9OprNMDQQ>
X-ME-Received: <xmr:Jvwba0TSn1_xpO1ZVpXm7E_Lt9BbMrexklX1_uoFbDhTSDtKI_idAQ>
X-ME-Proxy-Cause: dmFkZTGh+kjXiQuEzYuCBBuAP0gA0FWgWyAW4kqvRgwI4NWVWI3yv45pXwdMPUe3kxD6Ys
    4CCfC5GXzgRyvlDIe4YenUbjrmSreExQ/63SSpQF2hAR0vxaxoFtDKdYOVrnMnyFrl66Yc
    RCcFoGfPQZsa+lSNY2SfsebS8sBAHADHbbBLWzrpeBw7oIeqmHbXWDPWCTDfoYaD3Q+Qhn
    6Xw0fxlsIMk2rL0R6+y8Wy4zpFtpH8FHcCxPTe4OgpbFSj9xvL2g+f6J/BTCoGIq6E2HVe
    ARDgg4fNP56yvT4lG5MCvKwUufXkIuNWTTBJDZNwSgeGLXdzKsET14sTf4FNGiEeVaa/TC
    kOfrogP/nVncupxetZxHAuFLGaX9wiXcYwKj9nnOAq85diTrJxls+XZ0LidGqSqiAg/cA6
    SVbukrdNQN04+QzeGlpCaW/V+AoK9/8RrtHaBrrGsmi+B9k2bLJj64O3GsfHf+fPLJM34m
    QjZIcHtkeKYHa27k5pVQgH9MkYlfLzxZk69GlZA0X4zebxlYUoutx3QDCKyu0pCCwkkETF
    pxvhDNQwaNzd2hivxq/VxtuYsbmPfgTPgB+e8wdr8fr0uu3lyWPdX7eCiQMVunwbfvQh/a
    NuapKn7m3SjGt7sRs6/tFmaLq+KeHMOedi0iLb0eov1/1P1mxDo/cZnm1YQA
X-ME-Proxy: <xmx:JvwbaxsgG4UNZH3NqXAUFNVajUC2ykACrqkGwmGKo7iEffkAeClhDw>
    <xmx:Jvwba-viba8nucb8n9b2tyqTtMi1K8y6FFpecNqrjSXlEW3ubDubhQ>
    <xmx:Jvwba_ys9yf33-YNZMfkQcmwA9zpNacz0dcGij2KGmFzzIAmvbTJBg>
    <xmx:Jvwba8gYLpmU4Jhe6FXAL61aSX_EMTaEFv6f1fhmaMOGqG5M5tw44A>
    <xmx:Jvwba02sUxBbCXe2WHK3BgbnB0lQmwCPbQIqU8ss1gI-MUbMx26fkjkF>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 11 Dec 2026 08:35:33 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6684ae2e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 11 Dec 2026 13:35:31 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 11 Dec 2026 14:35:02 +0100
Subject: [PATCH] t/lib-httpd: disable auto-detaching maintenance in CGI
 processes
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
Message-Id: <20261211-b4-pks-t-apache-fix-racy-maintenance-v1-1-1dbcd89d3081@pks.im>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNUQrCMBCE4auUfXahCVKrVxEftuvUrmIMSSpK6
 d2N+vjB8M9CGcmQ6dAslPC0bI9Q4TYN6SThArZzNfnWd847x8OW4y1zYYmiE3i0FyfRN9/FQkG
 QoOAe4vvdKPsOLdVUTKi7383x9Heehyu0fNu0rh/a0GCAiAAAAA==
X-Change-ID: 20261211-b4-pks-t-apache-fix-racy-maintenance-8ea287fa96e0
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

Starting with 09505b11153 (t: fix races caused by background
maintenance, 2026-02-24) we set set `GIT_TEST_MAINT_AUTO_DETACH=false`
when running tests. The effect of this is that auto-maintenance as
triggered by many Git commands will not detach, but instead run to its
end before the parent process can proceed. This has fixed a bunch of
spurious test failures that we have observed in the past.

One oversight though is that this environment variable does not
propagate to CGI processes spawned by Apache. So in theory, we can still
observe this kind of race when Apache receives a push. And if that race
triggers, one is even more puzzled than usual because it is triggered by
Apache, and because one would think that `GIT_TEST_MAINT_AUTO_DETACH`
avoids this issue. The result is an extended debugging session with lots
of hair-pulling.

That being said, as mentioned above, this issue is only theoretical
right now, as none of our existing tests seem to trigger this race. But
it's very easy to hit it when developing new tests, as it may happen
whenever a push changes the repository's on-disk shape in a way that
would trigger auto-maintenance.

Fix this footgun by propagating the environment variable to CGI
processes spawned by Apache.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
Hi,

I hit this issue several times today when writing a bunch of tests, so I
thought I'd just send this standalone test fix to plug this potential
race.

I was briefly wondering whether we should extend this to always pass
`GIT_TEST_*` so that our other test variables propagate as expected,
too. But as far as I can see, Apache does not allow globbing here, so I
didn't pursue this any further.

Thanks!

Patrick
---
 t/lib-httpd/apache.conf | 1 +
 1 file changed, 1 insertion(+)

diff --git a/t/lib-httpd/apache.conf b/t/lib-httpd/apache.conf
index 4149fc1078a..0706b772f2b 100644
--- a/t/lib-httpd/apache.conf
+++ b/t/lib-httpd/apache.conf
@@ -97,6 +97,7 @@ PassEnv UBSAN_OPTIONS
 PassEnv GIT_TRACE
 PassEnv GIT_CONFIG_NOSYSTEM
 PassEnv GIT_TEST_SIDEBAND_ALL
+PassEnv GIT_TEST_MAINT_AUTO_DETACH
 PassEnv LANG
 PassEnv LC_ALL
 

---
base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
change-id: 20261211-b4-pks-t-apache-fix-racy-maintenance-8ea287fa96e0

