Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036663;
	b=TrjJA2NVf3zsp19b7i1uKruL/xQwv/0YheivdHzpoT+JDiG1Jzr8+720zXN8CntqMW9D
	 JxsIV+IzwbuEGrrZZRN7I9CvGztmvCWQLz/BTVkc1tOoBki/Ieac0aeZup9Mk5NI4yWkT
	 fEzKNh9zV8vvakigjJwxnCkGE4fdU6KWqo5uMoRh5i3riW8f//wzKPALSNDu1s1oLuli0
	 jxFN2ZllUQ3rvftj0yGguzh8hy1g4N5ugLDfQWC7ipN47VA+uC2viy69RSRxdsxbuKtyT
	 rx39GXldX2+QE7FeF0IcgLkN/RsSCsjt1ZKFR/CCcrqZu0BPX7c1R12G2pOdMAQvlMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036663;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Spampanel-Class;
	bh=8qUlXEJO7lHrlvTuHqFOjIl9xC95yJbs6tyYuTiI67Q=;
	b=F3nuAqvCQU/t3+tOnHeVEoESkhTElp5h3bWoba0hoiRxFIQ4xgmaWTIKTVeuG3haKuyc
	 9kGqMXiRvyLKVLbGi5Xu9jJJngVvCPb/Yd3WhVhUEv20HQiYiCwzh4ufUl4dC+KKWpAlA
	 ttriZ7pw5p5b9aWsaTFr0E7sRrFH+nmsqoqvHMCws1RV799nv8osxTdfwZ1bsqmOeJxUh
	 4fFJr1Z6ftJ2JbizVffMcvgX0lGG5Gu1DaPaJjuKKnMvGvPjFmrJY0vfoU3lXTOTTYUvX
	 VOKaT/ZAZRbQfVco9no7do9nkPRJ7Gp/b4m3lUyyUgP+ms5K1EDo2T3BQp1hl9dBG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=vzaqlQ3w;
	arc=none smtp.remote-ip=185.233.34.146
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AC7606A31F
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=vzaqlQ3w
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvZMy0JQ3zDcw
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvZMx5ZTKzZsq;
	Wed, 23 Dec 2026 14:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798036653;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8qUlXEJO7lHrlvTuHqFOjIl9xC95yJbs6tyYuTiI67Q=;
	b=vzaqlQ3w61e+jQOXWIAscuvthQ3+W1LcICdWxkS26SQl7DeSBwUbQThWtRGFEH4UjodO8l
	MWmzO1zeOAWLpO4ODLhSvD6+6mXiqnI0ioYse3LDQtkfiiJcmcPMamxl8kZVpsYMJKeFsf
	FUhn3mippoxu5fHOgeOXwVvQN/+KrOtwtJbpSTQ4d/mK0bqlHjeaYV5ifzCVjEkvyJIGL8
	T2vTf1h1R3zmjQipen+X9BOtfohJ6ts17itlojb4h5/N/0OCE+ZNWro2Fsazyf7pYY96vz
	4+0P5vMk0EGWT/HwuKPk2laTqHv7HogjImaNC1Vn5oTUQ7yS6Dw0D9zXL4/5RA==
X-CM-Envelope: MS4xfJfr9xFzdPDduPehUcg+dfkWrAi+ACDIevNjT/5u6itjsz5epn7FlaplysTE2Kga8q8d/ioRT7dUAZZ7Q5pmb3bVmjh8GiSbwFLcLZW4MHHGobmThWKp b2oLCkAXpSdb0u6fLGxoCh2kbDXTcGueZs0LrsGfb1tN81pyNnt6/jW+Eb681qgSEeKtbtDmxkmQVKnxj9stdXvBx5+8G2grxwn8IHedibPGSI0htNQLBcga sJ6jwBbHW7oHurhsNu4s6Q==
X-Soverin-Id: 01a2a356-03c8-7119-a8b1-be678e72e66f
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 3FAE71800054;
	Wed, 23 Dec 2026 15:37:33 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
Date: Wed, 23 Dec 2026 15:37:27 +0100
Subject: [PATCH v3 01/20] t9300: move 'fastimport.unpackLimit' to the
 required test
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
Message-Id: <20261223-kn-fast-import-tests-1-v3-1-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
To: git@vger.kernel.org
Cc: kaartic.sivaraam@gmail.com, Karthik Nayak <karthik@nayak.im>, 
 Karthik Nayak <karthik@nayak.im>
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

The 'empty stream succeeds' test sets 'fastimport.unpackLimit' to '0',
so that the following imports write packs for the 'verify pack' tests
to check. The test itself doesn't need it. A following commit makes it
run in its own repository, where the setting would no longer reach the
tests after it.

Move the configuration to 'A: create pack from stdin', the first test
which needs it. The configuration must persist for the 'verify pack'
tests of the following series, so set it with 'git config' and not with
'test_config'.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 15f511fb6b..4cffe43a71 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -38,7 +38,6 @@ echo "$@"'
 ###
 
 test_expect_success 'empty stream succeeds' '
-	git config fastimport.unpackLimit 0 &&
 	git fast-import </dev/null
 '
 
@@ -47,6 +46,7 @@ test_expect_success 'truncated stream complains' '
 '
 
 test_expect_success 'A: create pack from stdin' '
+	git config fastimport.unpackLimit 0 &&
 	test_tick &&
 	cat >input <<-INPUT_END &&
 	blob

-- 
2.98.0-rc2

