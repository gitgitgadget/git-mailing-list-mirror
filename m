Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575207;
	b=jXZMszeAt6xzxb5Q4QOpk54GhljwCMziKRnkrGhonXitUDVI/513Jd9PlUs+quexi2ha
	 J9Bn9jfIIwWERPUtRT0P5u3gagJV1LEuVENHqtTF0b3DUMGYwJ/KesJGZsT4gtGKPdgDe
	 3BfnA7yVFaWGWr6sK35N7D0/iJRJjdheYsGYfN7bj+XAQardFyAF+YqlxT2h9845EeAia
	 8MrA2RypkR2R13iUifQnKRW65/nw17N/WdMmsS+TGBmY7XxAw2z6VEF+FAsMTN9RDkl5I
	 onFZgWgcwl3zzCWvmNSD2+xuwD7VTQBWz1BSkH1oHkFaITosLH2hQsy5GqD0njwYGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575207;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x7aiwFM9djsTB/v1qseZ4qZwRmipQUwTCjaUILprB1A=;
	b=OIgi/mAENZztByzfhF8U9tJWDEYZ+Jo+KPXD9mIpgQQVcejHgOYBpW+DsmkxDmh2jBVl
	 hIceiUeL2FFmFJrrmW29/WJWlYX3tcurJfTaYNsbTBKJTGEnLDadiPTa6uGHZ0+6z9JDD
	 fl9RC8PEnmr4Xd/UT2OzN3saUYhKbrqbzAwLMzTWUdosc/qpKOfyrjGF7/jIW62atvPxR
	 RDAnkSPJeglt85ZL2L6Xc45fx1JV6Y8qent1ZwbkGdJobSKAYR9QSChLcF9cIlINUv7es
	 55z7Bp19mXND8nHpKJembkRcIHii8D9hkyYjWXpnADpSRzXcDTGiUmNTOjIa0F5hnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=DTWvuRfA;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C79606A697
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C79606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=DTWvuRfA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=m8r439J4hQK6s1ZpsaRbM4O2rGHa+szr2Sbr8OHjMs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=DTWvuRfAkYRSm+dRqLbdAijRhyz9BqBlhaqGJqz+eHGV9GkVfqORxzynJttXhMr6y
	 y16b3P9VDc5xaSGWP6yDeZpO5iN14jK/VH2G4e8B4KTvO6YSeWkY+1+Rdb1mTYvGjg
	 cIAmtPWkEXvInxd0kYDdZOb96/SOg4+x0y8z1YZaVM/Cinv8YtdJnU4k2s4CVlWqeD
	 I9JLydKleIUBMAp+PxWIw0GKrHE1zWvWuJr4ihwX1b0DWnXxwrlrNjkvmcgVH2B40a
	 dWEz0/928tnXn+j9o0zBJlB6k0Aht4CMJ8Mk+aLJQU6FRcpa11sdhl8bzxZgmI5Av6
	 qW87moRPGTMWU2i9Zewy2G+XUe4idXhzkbBScStjLKiKVXJ6Q8vceFrn39cYE5jihw
	 YDSugqP6yxvA+Dzb73FAOb24hcqXAEK4NLsTUErk0yLDCYJu/mShO8iCEOwJiCj8Vr
	 GAAu7+OYZ6a8pvSXyUnZUjAGNkPgc+KOOH6IvdcWLfkI2+S3p67
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id CE28942AEC;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 6/8] tmp-objdir: switch to use hex2chr
Date: Tue, 29 Dec 2026 20:13:01 +0000
Message-ID: <20261229201303.1310038-7-sandals@crustytoothpaste.net>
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

We'd like to centralize parsing for object IDs in a small set of
functions.  Switch our parsing of loose object shards from isxdigit to
hex2chr.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
---
 tmp-objdir.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tmp-objdir.c b/tmp-objdir.c
index c3549c2e8d..9211918887 100644
--- a/tmp-objdir.c
+++ b/tmp-objdir.c
@@ -4,6 +4,7 @@
 #include "chdir-notify.h"
 #include "dir.h"
 #include "environment.h"
+#include "hex.h"
 #include "loose.h"
 #include "object-file.h"
 #include "path.h"
@@ -292,7 +293,7 @@ static int migrate_one(struct tmp_objdir *t,
 
 static int is_loose_object_shard(const char *name)
 {
-	return strlen(name) == 2 && isxdigit(name[0]) && isxdigit(name[1]);
+	return strlen(name) == 2 && hex2chr(name, HEX_KIND_OID) >= 0;
 }
 
 static int is_loose_object_idx(const char *name)
