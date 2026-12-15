Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.70.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349270;
	b=1SPfQFN6kD+SxR2WKV4vedmu5rU/5Uo+nI7udHPCpcfbyKG1qvqvQvTDRTkgPjYO4W6n
	 L8mSTwsKrs0W59UMa4Tp9vPOEGn56t73YNe7sfwtSSCOn3qe9qCfJ5nxFwOQrO4I00j8s
	 3anEnIMObilIIarCdxmNILg1Uoyz2SDllJcH+Ush1csxZYmTa/gz9GBKhkhzSPO3kRaYc
	 fysHri+5msczaltA4TepkTRbp/H0g+8cSQlbLwuiCCfe2q62I7suOlpiqbqbM8l1d4/GN
	 fclkjyJWdfjRD4R7+ctbijSGL40xt5vgUID3HPmitE7l47GBcZ6xVxjjBQuvUohGnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349270;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Action:X-Spamd-Result:X-Spamd-Bar:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status;
	bh=GDkaYycyz2tg01jpPTD0aSM6O2ZRcBfjj4yJobIzwJ8=;
	b=CY2bYIFZnIZghPbilfSOrufTPI6tSX7qfGedhmzMmk6L/P10uHZ7d91mtcpZtkVCQI0c
	 nTpqP790BssWph0AIqmdpIoTK6hbe00f6bDZqcz4UTnvhaiPtNqiLJZ0s1YnjlanQJKFB
	 kCtIQJGTHznHWsjOVU+zaSalBntSwcRxeL2iY7PMJiB0XIqXCXC2AlF17wydec/Bsm64G
	 Yx8T3MUhfwTE+SYbG2PJikMVe6VjQqifAK0N59W+0Edmmj5esESGiAP/tTMzDgwtBmLGo
	 C8RXKS6+5lkGLJ3SfuoqCQAHTILoJrdv3cnPDL0nPQn/EmbvN0W5/Jm8VDlsrsdt1kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eworm.de;
	spf=pass smtp.mailfrom=leda.eworm.de;
	dkim=pass header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=CLibBTzw;
	arc=none smtp.remote-ip=46.4.70.188
Received: from mx.mylinuxtime.de (mx.mylinuxtime.de [46.4.70.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D70606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 15:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=eworm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leda.eworm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=CLibBTzw
DKIM-Filter: OpenDKIM Filter v2.11.0-Beta2-372-gf9a1c0bf-dirty mx.mylinuxtime.de via mx 0FC2F2DDF33
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1797349262; bh=o2o5z1frCE+1iseNm7KHfIwdKh5uShMo9SXVO675hFg=;
	h=From:To:Cc:Subject:Date;
	b=CLibBTzwlvljReulIrPR5T3nFRcbil3MkjkLJWv2xHcz1Ss45fz7JhCiIC5fZbNCE
	 i//fphwByh+qhoFAuQZdrXcihPkttX96lI+o+62bIs4oyTgH2AJtTHovl1qDt4bnG/
	 JZw+Zi75cwxJ9kRtSRZA2atvGc1hZ5SJljm4Om5E=
Received: from leda.eworm.de (unknown [176.119.150.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 0FC2F2DDF33;
	Tue, 15 Dec 2026 16:41:02 +0100 (CET)
Authentication-Results: mx.mylinuxtime.de;
	auth=pass smtp.auth=smtp-only@eworm.de smtp.mailfrom=eworm@leda.eworm.de
Received: by leda.eworm.de (Postfix, from userid 1000)
	id CDADE1849A5; Tue, 15 Dec 2026 16:41:01 +0100 (CET)
From: Christian Hesse <list@eworm.de>
To: Git Mailing List <git@vger.kernel.org>
Cc: Christian Hesse <mail@eworm.de>
Subject: [PATCH 1/1] imap-send: update for openssl 4.x
Date: Tue, 15 Dec 2026 16:40:57 +0100
Message-ID: <20261215154057.157561-1-list@eworm.de>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [0.00 / 15.00];
	LOCAL_OUTBOUND(0.00)[]
X-Spamd-Bar: /
X-Rspamd-Server: mx
X-Rspamd-Queue-Id: 0FC2F2DDF33
X-Stat-Signature: 5pbsrifhyhko3mpi5egstroy99r56d6t

From: Christian Hesse <mail@eworm.de>

Replace deprecated function ASN1_STRING_length() with
ASN1_STRING_get_length().

Signed-off-by: Christian Hesse <mail@eworm.de>
---
 imap-send.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/imap-send.c b/imap-send.c
index 392c6516d1..e771b2260c 100644
--- a/imap-send.c
+++ b/imap-send.c
@@ -228,7 +228,7 @@ static int host_matches(const char *host, const ASN1_STRING *asn1_str)
 	const char *pattern = (const char *)ASN1_STRING_get0_data(asn1_str);
 
 	/* embedded NUL characters may open a security hole */
-	if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
+	if (memchr(pattern, '\0', ASN1_STRING_get_length(asn1_str)))
 	    return 0;
 
 	if (pattern[0] == '*' && pattern[1] == '.') {
