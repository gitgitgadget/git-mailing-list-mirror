Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473583;
	b=jKdaG7I8cY1knt59qf8Wf3FbxL1rqA+RdYyggqpTsxQVVH7HAEBFYstc3WDQvt3+Wk7K
	 3IAcMAf7lsJ6lyWSaiXfsK0Esp33YyWXW2nCaBR03XffkQL+sakOJcYfs5zf3+48BzX9B
	 dheKr089EH1Twg9itdwB8J/tdhPHxWP5du6jXPS2EeWJhd8dKfd3DrVhzB0klhdZFXN7M
	 z76+ms07M1QhKnMvx/ZAT6WAeaUBMwErKALO9nVsWzcels1DSkw1owWunlE5fvGs/3PoX
	 zhPn2vYD9e8IswPcLKN2wlmRXdPXEYW+GXWp++sLzWzCE7fbe4RZfphd8AgV0ObYKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sdaNPAnNHuLzcdO+69SAJH8aJiRpwFAOlgIY0lNjpvg=;
	b=I9muY/dPiNVXZmisFh3EAKAM3myqkAJRQq3xKxhoOZZF0gBaroOlsXhYTUWislaJvkcN
	 XXwbWqIC3IGfBvaW8yaJURob2pOGxfE+2Qth9966FJL0NR8KsFLxuKbPVo+i2nanZuq9p
	 mZaRZNWriwb/LCDJmsZkSd32oY7CdPniZMcY9Gkdm65TA49AsBGH9JTnfWF5w4e7FTdPy
	 xWbxfkRu45MF70TDO+Dg3MnsxS9mYj5yFbWHBST54PRpwk6PR8pPHJ3cLzvTbH/ULvHP2
	 voLO5xqCcT8Cl4zQ9wVR1gt66BHXGSwQQZWWfcfccFcJPIoZ9mtWGRx4hPl92zAs37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aetdMXG4;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21392606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 15:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21392606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aetdMXG4
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so1305369eec.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 07:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473582; x=1799078382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdaNPAnNHuLzcdO+69SAJH8aJiRpwFAOlgIY0lNjpvg=;
        b=aetdMXG40e03Ev/QPP3v5o9LnTSAt6HF/GFUF7azzw7DpBqnjs5jiezzxShsR7BZ4m
         wYv7oDq5Jlb/cyNC82ohDaHRxLvv4p7ahNvdvlBICvrJ1g6y8VEz9yHFGP08IWGN3SUW
         ZtOs15G+2iGFx/Vh8anj2T25Mc8tCw/wX7IdtNIz8YNa/yuveDJMqOLDTZNnkfXCCdo0
         ly+Jr/OEpCeBe8ZVZ5jBUvOS1REs7YlyEN+iB1/bn+PDw//8YJYZkj5muBDpGRcv4iOg
         lK65tycjZzgpwr8BAV0Hm628KXei/JXw/27pUv3siIQPPQvoOL6522xTQMpdWHepzd6O
         kP2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473582; x=1799078382;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdaNPAnNHuLzcdO+69SAJH8aJiRpwFAOlgIY0lNjpvg=;
        b=Cpc8Cbg57ee4CzS4kQxNrJk/MVFiazL5BQvFcykNh8XFpWRcj65ZHnk9cQ4/l4ie5z
         tJfjNvlNRJgpC1MNR9MYrcJup8rdX8FschMhNfhIg23tHBsHfIqNPIeUI4FbAuA3B94A
         bjSQTQaUp9tdF7tl3qFqkV1YRZRTDc0/PqNZO1rE4/miB+q+K4PLb1u3Gx76QSe2VZdj
         WsnPUd+g8MyfuBVu1U8PydrZ9OfR+inD3ux0EbulqF6V76qKIaasve9rN6t/YfuL2KS4
         twSmOYDZXT3mk+whARgnMxmlQLobkdxJs0fbFQ5hKIpvGclKUf3QvTJ0IXGDDZCuJVK3
         +7PA==
X-Gm-Message-State: AB4q+uHLPtQDeg3KKb9MYKv0oNcRyszjlWEGOMnbKX/JyIf1gOh7Lah+
	WSLyHtlWQUjCsFnNuKwOIygesLKWWHKYnAepg+4AziXd8iq2IrgiZL0BMiEA4Bc=
X-Gm-Gg: AZFdTZcI9gUDXnRgp0wrbZ7J+5uefC2ABv2JL+L4DLTGDcOWX0Wu/R10/kM+mDK0MqQ
	fHA3wCSVf7UGkGpqt6l1FOs6vZD3UYX70whDx1BH6WBgxE8tyyC7mGY9wjniVzLA8zinaIj7z2L
	R9UjbVjPI9ua/U8oNAFfDg3cULjMp249DRTDZsgesGueXcz1sDURnKbYVOEbtyEc0uQPNxJfDk9
	snDR+PwGtImIDK3NvXiG2yULHmD02tp5q3CAxxWuIk3A1PyAeSwTIvQePFn8Wwft6obDIV90gk9
	ej86NbRZLEOIpURFZ01UjxXTyQ2g1tdHsxr0SE/inWAQHEmNs5pnuNMpgIQvrD8SXZ0+m0M0DTM
	9FIvoK5ge4oLCSnvSuhiOVChUE7nctxvf1yCjv2szb8NaqXRRqdb00DZjj2QrVj+EdXewky58Kd
	1IEiaPGeAS/LG0zEunSOglWuDcd0S277+fPif5t6FBeWsqdOXfLz4tb6oDFOkVJy2humeGudDHn
	eqPh9kTWKPYas8/Pqjh5VHr2AITPFzRaOHfXw72manQwuYSr9cOg0DsjC2JP7pD4pCTa8XB7PxJ
	xyrLODO6DnNDYjOJ2kJFSzjBgl8UJctzgtfg4kpi1SV6ia9RbZf+KUIMI8eQiFrP33iRQ29nGrn
	DDq42
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr27260536eec.24.1798473582136;
        Mon, 28 Dec 2026 07:59:42 -0800 (PST)
Received: from ayush-15-fb0xxx.. ([2405:201:200f:9940:528f:b9d3:fa15:7e1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm64630723eec.0.2026.12.28.07.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:59:41 -0800 (PST)
From: Ayush Andure <ayushyqxv@gmail.com>
To: git@vger.kernel.org
Cc: Ayush Andure <ayushyqxv@gmail.com>
Subject: [PATCH] t2203: avoid suppressing git's exit status
Date: Mon, 28 Dec 2026 21:29:14 +0530
Message-ID: <20261228155914.229622-1-ayushyqxv@gmail.com>
X-Mailer: git-send-email 2.43.0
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

running git inside a command substitution that is piped to
"wc -l" loses its exit status. write the output to a file
instead and check it with test_must_be_empty and
test_line_count.

Signed-off-by: Ayush Andure <ayushyqxv@gmail.com>
---
 t/t2203-add-intent.sh | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/t/t2203-add-intent.sh b/t/t2203-add-intent.sh
index 69fef7e646..ee8feefabe 100755
--- a/t/t2203-add-intent.sh
+++ b/t/t2203-add-intent.sh
@@ -70,9 +70,12 @@ test_expect_success 'i-t-a entry is simply ignored' '
 	git add rezrov &&
 	git add -N nitfol &&
 	git commit -m second &&
-	test $(git ls-tree HEAD -- nitfol | wc -l) = 0 &&
-	test $(git diff --name-only HEAD -- nitfol | wc -l) = 1 &&
-	test $(git diff --name-only -- nitfol | wc -l) = 1
+	git ls-tree HEAD -- nitfol >actual &&
+	test_must_be_empty actual &&
+	git diff --name-only HEAD -- nitfol >actual &&
+	test_line_count = 1 actual &&
+	git diff --name-only -- nitfol >actual &&
+	test_line_count = 1 actual
 '
 
 test_expect_success 'can commit with an unrelated i-t-a entry in index' '
-- 
2.43.0

