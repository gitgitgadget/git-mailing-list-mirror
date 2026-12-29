Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575206;
	b=gLvQCfF+NkOz8zjYgsz9UurqaVs8XxUmnrUKtc9/2yI7RlB7BNDYjMS3x+TU7LVrSvxi
	 Diign4qDd/3od552qU/slM2Ft28l3zj9fNkXbdFZGNUgXkKr+0TaEAysOffEHTSHegeDz
	 WhpTjnSK12Rmwgzpnss5Zlffit31KKq5evo+RtiElN6UthziWDC+PTcb6hFKyaRc39W+s
	 8141y4CIt1E/omzv5XkwQAJKiMnSS0Nrvpprc0mFDPODLKENSZ7LKw801wxsLJ9dVkGMW
	 /8iZg8Yz87xQhlnxgcYO4y/cCt8o4x7wLkGbwPPasnzvM6M9yUhBriWrtm7ojhX04Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575206;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nMljNdj/x3V7r6E4G9AXEkTat1JomYkjblP+I8Y8Ouo=;
	b=p1vgQQB+1jL9OurFEu+MvDnzYB/qJbjAgLa/tw32HfGOX6AK2jbc20Vde/k/uev1sMIX
	 qHkf7KaUNCVn4iuJ3pZgS2s8cdjhhjyS8p1IlmG17hpxFo//IDT4xisXFTVEn+xLAPL3H
	 iicP6g0unU+Kvcxw97FfN5XA623CqvxMN1hhUNnqzOQZV9sqIk+jek77Oe2QRHKFrUQpO
	 5FNiQ18IqpQx6foS8+WQUH0xdaqkC9eoK1PAU+n98qQmNKjZM6jZCJUmE3VXDCrYugIsy
	 bBJgTRQcAFuvs3PV2zeBrBXp2Ha+GCA/2TGGGhRoTUEyeZCDYVm93ZqjkgDkk/Dn2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=waSrrGBW;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BE0606A693
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BE0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=waSrrGBW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=T64QF8irAwzplX+emfcb6qQp301L//RYi6ULLedpBsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=waSrrGBWCVBFHdl75rpj9LmNKIfE5Q5qFW5uNsur6U7hzyRYsuZyMajAsE4VqmEXw
	 h3OEpItlCOaYfxv+yF4vcy/ymRFNo5z9fQFa+AEkpvncRQTWwQ13uevW3WRkFzgAOZ
	 NwzUEiMZtyEfOA8FlY+3t00YoSUXAqvri6JuRg442Wi94tgNsnbUmNDr0Whg0IOE4r
	 neoaQV8jLFlnOkEXN7jRmxnKYQxu3zyygt+D7fi14KQaaWZA/7e/NSpwh/1onvQ4JW
	 PgaDb+QC4dYsHQELmdlytBf748DJ0HZUvUpD8UYuU1Ilj9WfQ+iI98sTEEjmQOKPbU
	 5e6lBchIEkfRukzlUQAw4oz4WYvfFT5tq6CnV4pQRCRZI80+yvIvP0bu7ENyqZNmOX
	 pilPnrPiTspxfa6t1tSJdIyJhhDB+H8Vh/ZOQaW4SRiEUUjAt6f8g1KMDOxFsMnbEs
	 CyYjAnc2vV/Qw7eKKtCMG8Lq6f19fLKf3Xwa8Doa/7ItvzTvy3I
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id C342442AEB;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 5/8] object-name: use hexval
Date: Tue, 29 Dec 2026 20:13:00 +0000
Message-ID: <20261229201303.1310038-6-sandals@crustytoothpaste.net>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261229201303.1310038-1-sandals@crustytoothpaste.net>
References: <20260907195941.1024289-1-sandals@crustytoothpaste.net>
 <20261229201303.1310038-1-sandals@crustytoothpaste.net>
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

We've open-coded a different implementation of parsing hex values here
when we already have a perfectly good one in hexval.  This
implementation will almost certainly be slower because it isn't
table-driven, unlike the other one, and since it's not constant time it
has no other advantages either.  To tidy things up and prepare for
future work, switch to hexval in this case.

Because hexval returns an unsigned int, check to see if the value is
invalid by looking for any bits beyond a single unsigned character.  In
addition, be sure to continue to force the hexadecimal value to
lowercase.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
---
 object-name.c | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/object-name.c b/object-name.c
index 6546685760..bee0513707 100644
--- a/object-name.c
+++ b/object-name.c
@@ -236,20 +236,13 @@ static int parse_oid_prefix(const char *name, int len,
 {
 	for (int i = 0; i < len; i++) {
 		unsigned char c = name[i];
-		unsigned char val;
-		if (c >= '0' && c <= '9') {
-			val = c - '0';
-		} else if (c >= 'a' && c <= 'f') {
-			val = c - 'a' + 10;
-		} else if (c >= 'A' && c <='F') {
-			val = c - 'A' + 10;
-			c -= 'A' - 'a';
-		} else {
+		unsigned val = hexval(c, HEX_KIND_OID);
+
+		if (val & ~0xff)
 			return -1;
-		}
 
 		if (hex_out)
-			hex_out[i] = c;
+			hex_out[i] = tolower(c);
 		if (oid_out) {
 			if (!(i & 1))
 				val <<= 4;
