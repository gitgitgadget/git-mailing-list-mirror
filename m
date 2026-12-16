Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.70.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421452;
	b=N2vjRChwskL1EC0J+FkNa8Ct9CaLU2A4RSqBvN5wsUvTKhLpMyQiphFDD8uD0vuCPULw
	 1QOlkNZM8py0bkDxYpiVQl50BhiG8J6nkRypHvDdHAMLCMx92C0d0mUZTP5ixRsS22akP
	 cCYW8hpWLqMNPc3ZyeVd9Upxio8e/a0BKaediY8Sulq1WYNFLaDGuZ4/wIbIUGP8yoBkg
	 ZEnkkNTAttgr4D4R1z1OiiwANvnEb+d4V8sjk89I4FsJxPBwdaS8+eQMVZbtDXjQ8w5fw
	 Wr+nlTdHZYzA2NywwY6C4rVyfzxC9MQnvxlXUin78+WVNp9QDSLKzavz334o/euuM/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421452;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Action:X-Spamd-Result:X-Spamd-Bar:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status;
	bh=tQ34MY4wvqWMfy+Ip1ggHWiPwquBDl5wEbvMSD81opk=;
	b=o1e/QzHcUVsk1ou0bKeKQcThRqQWj1ezhlAg+TfSQf5o7sv7svX4OIXGaVJ+30Yqds9q
	 U/hSsGrooDAm4vSAaKgVMSMx8hBUiTIczfP3XtliIiEaC1av4vlcJzaEaZUIdhx3Qc1fW
	 YY2in9bG8LNxfsX6tGLASD2TMvM+D99SxDrTez5w67f3bD5oIkaDmGdf9Rs1TTddgiq8W
	 9YARDTkn2yQm+EOssGYmOQ5E7qB2u6jZ0LgdGJVPgRwxe++R6zvDAZgiFrvdlnlda7u1v
	 8ToE4PJDmBLKA4Y5EfuJw3hdqL1dCSKMaYgxpqdK7DtRPWJLmvFfqsfrC3dnr3G0Nyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eworm.de;
	spf=pass smtp.mailfrom=leda.eworm.de;
	dkim=pass header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=vjyZBiKk;
	arc=none smtp.remote-ip=46.4.70.188
Received: from mx.mylinuxtime.de (mx.mylinuxtime.de [46.4.70.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9731606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 11:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9731606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=eworm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leda.eworm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=vjyZBiKk
DKIM-Filter: OpenDKIM Filter v2.11.0-Beta2-372-gf9a1c0bf-dirty mx.mylinuxtime.de via mx 4C0A32E5DA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1797421449; bh=PrJhfB/KPZVjPZ2DAqQIUJLwbGix2EJinVHjqDzNGEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vjyZBiKkgrjAF22X9RwMlKoZbn1MS5OR9BfA7FoR45EVZwv9rtSly0eyBeFOGP6Da
	 EbH/zLe5hhAfmfclrgbWvMFSowR2O82J6W1AIMq7/iUgqGjQllCq0wFao+2DshATUE
	 AXDxyYgzvi0uQ8UiBWAjZYCj3tUDlv2mqG99W/Cg=
Received: from leda.eworm.de (unknown [176.119.150.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 4C0A32E5DA4;
	Wed, 16 Dec 2026 12:44:09 +0100 (CET)
Authentication-Results: mx.mylinuxtime.de;
	auth=pass smtp.auth=smtp-only@eworm.de smtp.mailfrom=eworm@leda.eworm.de
Received: by leda.eworm.de (Postfix, from userid 1000)
	id 1E592180619; Wed, 16 Dec 2026 12:44:09 +0100 (CET)
From: Christian Hesse <list@eworm.de>
To: Git Mailing List <git@vger.kernel.org>
Cc: Christian Hesse <mail@eworm.de>
Subject: [PATCH v2 1/1] imap-send: update for openssl 4.x
Date: Wed, 16 Dec 2026 12:43:59 +0100
Message-ID: <20261216114407.134036-1-list@eworm.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayJNmZ6m67Vm9WVh@pks.im>
References: <ayJNmZ6m67Vm9WVh@pks.im>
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
X-Rspamd-Queue-Id: 4C0A32E5DA4
X-Stat-Signature: t5cqxtq9wj9qanehogzn77ycibr8izzn

From: Christian Hesse <mail@eworm.de>

Replace deprecated function ASN1_STRING_length() with
ASN1_STRING_get_length().

As the old one is gone already we add a define for compatibility.

Signed-off-by: Christian Hesse <mail@eworm.de>
---
 imap-send.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/imap-send.c b/imap-send.c
index 392c6516d1..05623ca7bb 100644
--- a/imap-send.c
+++ b/imap-send.c
@@ -223,12 +223,16 @@ static int ssl_socket_connect(struct imap_socket *sock UNUSED,
 
 #else
 
+#if OPENSSL_VERSION_NUMBER < 0x40100000
+# define ASN1_STRING_get_length(x) ((size_t)ASN1_STRING_length((x)))
+#endif
+
 static int host_matches(const char *host, const ASN1_STRING *asn1_str)
 {
 	const char *pattern = (const char *)ASN1_STRING_get0_data(asn1_str);
 
 	/* embedded NUL characters may open a security hole */
-	if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
+	if (memchr(pattern, '\0', ASN1_STRING_get_length(asn1_str)))
 	    return 0;
 
 	if (pattern[0] == '*' && pattern[1] == '.') {
