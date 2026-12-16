Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.70.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433578;
	b=B0zLrIUrWUQvWaglXZ3T6VXHyfvzwJ9e9JCpC2W4bcBo2xoGodm5JLH8yDydYrOI36WF
	 zM9LH8behgEuFF+hyN2V4SPrD2nYjEoULBHe75dXzNTeYVQkQifmL5fsxbsyaYAGqu2fP
	 +EoNIWxQAchXWavgDmY/xzaJXOTtfsMoDui6DTSbzcMMGgQ4tFIRFhGbsFYiuKRaneDG7
	 T8A8JjDyANLIe3qmoVkM5PCld9ADtKgarzRI/AnBS30pi3dv5e/a6nI9CPUCgTgv3hk8m
	 bKl7jhAKASnYKO7UEzLORReViRKzcV4ECi4gP6P6bz+MPss8+PyRt1gX7Zx0UuY7b5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433578;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Action:X-Spamd-Result:X-Spamd-Bar:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status;
	bh=mHsqOaxy3w6pHzAoizFalQu9EFRob2SGc4gWuXKLTK4=;
	b=1ZS4Bp1PzFFTPBNbkaNAn0JWznKA/iWZsFklNxh5cQH9I2ZKcx/u0VR1tPzhDG+wpg30
	 te1AaDaSNnHdt2iLxOmHNLLdL7bKGLR6n55Y0U//n1undI+q9YW48b7gMelOiTqHUS+D9
	 GLLyifbrL4slGMUwfPpNd5HtnbulxBAZ0ebq3feWgtJonEl3vvZY7KoCVUO/D1NKURDnx
	 vwWmjKfg4W7+gGxYQEZ6DmVF41hSNuPDYiCIKx8Bjd/kd8ete8CZRxR1Vmi3F4ox3IT1b
	 B7h/3xvN4qLDR/bKhJIJ+XGeM96MvEPxfxQS60LjnVtwehvJ0E/s5ARG6eNdXpbaVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eworm.de;
	spf=pass smtp.mailfrom=leda.eworm.de;
	dkim=pass header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=RdnI1IM5;
	arc=none smtp.remote-ip=46.4.70.188
Received: from mx.mylinuxtime.de (mx.mylinuxtime.de [46.4.70.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55604606A320
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 15:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55604606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=eworm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leda.eworm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eworm.de header.i=@eworm.de header.a=rsa-sha256 header.s=mail header.b=RdnI1IM5
DKIM-Filter: OpenDKIM Filter v2.11.0-Beta2-372-gf9a1c0bf-dirty mx.mylinuxtime.de via mx 0188C2E9A58
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1797433575; bh=PS3o//ig/8uAJlK8x2AAfMnRdo86BsdSdMzy/1K0XTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RdnI1IM53RDTZUmf6fMICXumUlxblLSaGI09NAwkY67qhm4/t3FaFBngTRWEipViD
	 NQsDGv7XI0S7rz+h/SKy+3vo45o6JeD8ZCe85bMh7vo+Hp8q4/ZBqt/l2dAh0wjan3
	 jI6byb/plE0NSuxsc+s0NtORzrTEaqffF4tn5Xxw=
Received: from leda.eworm.de (unknown [176.119.150.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 0188C2E9A58;
	Wed, 16 Dec 2026 16:06:15 +0100 (CET)
Authentication-Results: mx.mylinuxtime.de;
	auth=pass smtp.auth=smtp-only@eworm.de smtp.mailfrom=eworm@leda.eworm.de
Received: by leda.eworm.de (Postfix, from userid 1000)
	id C4A53180619; Wed, 16 Dec 2026 16:06:14 +0100 (CET)
From: Christian Hesse <list@eworm.de>
To: Git Mailing List <git@vger.kernel.org>
Cc: Christian Hesse <mail@eworm.de>
Subject: [PATCH v3 1/1] imap-send: update for openssl 4.x
Date: Wed, 16 Dec 2026 16:05:58 +0100
Message-ID: <20261216150613.161763-1-list@eworm.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayJ-KK7QlCB8UYFg@pks.im>
References: <ayJ-KK7QlCB8UYFg@pks.im>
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
X-Rspamd-Queue-Id: 0188C2E9A58
X-Stat-Signature: n9dynwic4pimqrmk6humrrfaxipt1f5y

From: Christian Hesse <mail@eworm.de>

Replace deprecated function ASN1_STRING_length() with
ASN1_STRING_get_length(). The former was available up to version 4.0.x,
the latter is its replacement.

As the old one is gone already we add a define for compatibility.

Signed-off-by: Christian Hesse <mail@eworm.de>
---
 imap-send.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/imap-send.c b/imap-send.c
index 392c6516d1..120e67ad7f 100644
--- a/imap-send.c
+++ b/imap-send.c
@@ -223,12 +223,16 @@ static int ssl_socket_connect(struct imap_socket *sock UNUSED,
 
 #else
 
+#if (OPENSSL_VERSION_NUMBER < 0x40100000L)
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
