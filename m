Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850041;
	b=G398PZ0lXHTfYE29SjcfQHoth/Zi2vPmpu4YJ0nDLEDKGAu1AeH5aFyDt9VzhXU5u1Ts
	 wZ8XlEZ57LsckDyv/cBsHQj3mqp5ij4SZTLQzHhbmkZ7kPe9H6O3xdqljSBf261TsXZT/
	 lznpHdpghgV9uQeQRTII3DuwddpylYYtXs32dKG8JPFZ1k5fuED4OL4q+Gj6tQ+42shQV
	 3aRNSqYLnyVRbbq7DwbaOCkOpRJKUlhJ6x1/DyDt5AJ6H7FXvZUCoB1IFsNHo2/i5VtSZ
	 RU5+SVkJvJ8DJYzYrbneSM4lNnswin6MNj8sIVoFFMuzXYwRwkGC+nh5V7b5P8PEE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=b1//syPKaxZN/538FfdoIsK8cXbcR/q8QuZ9Wtrkr+c=;
	b=AoR+F4sHeNWBK6BZt7gWN+Equm3giSM1NnoKHeNN+ck1D97fihJGAOaTqx/XL3vaE26q
	 ZNy0aktOQP7QUQPo/Zmvb+DYUv63QVM1aux7Y0Os20KVr5AAB1Bpr9rGaDK94ZSZWI5UX
	 Ci9BIp+4+DCiep1fi2VruxBwAMqkXEKjQYjD79qGaWN95J1PkUzbghRC4Rty00VB7cSon
	 cjBVeVDF9JmuNEMnBpdDcoYPPC7Gix7llmZUPKHM+TJ17Ae4e1D698aKRyAjo3jmsCBEZ
	 sU2jie9ZPOKATJX3senZrlXu6nOcYCmWNbTgJpdAH7rDF4pfOxMT5ixHzqMNfmFRt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhoGMMBf;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DE9606A334
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DE9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhoGMMBf
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1133255a91.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:47:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850041; x=1798454841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1//syPKaxZN/538FfdoIsK8cXbcR/q8QuZ9Wtrkr+c=;
        b=RhoGMMBfZVURr5JuSrkDv3qVqut3+EY1obvEUot1cpHabqrNQSS5WwNj1VtfBpLw2I
         k52ze+C92E4Qxdw26q7E+THbGv+1ewnGJKUH6gJN6dszfixx07HL155A3tNcKc0cCDjV
         75dJ8LefulPimMsZmFH4oKnxYy8ipFO84iQ7s96Z9moByophy0BvoC0hagcrC/Q96M7C
         512uOh4gyxPK3B/qhyY/IC9NcOx5etKI4XmZqLNuGRIJYKvPKOul4OqEHyEHs/Tdk+/g
         GNvtP+b3N9ZjmZZ7j+oJvD4fYrJd2FF4IOILP7A/yiPsG8YLPT+m56oGWeoRF4R3oS7C
         oqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850041; x=1798454841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b1//syPKaxZN/538FfdoIsK8cXbcR/q8QuZ9Wtrkr+c=;
        b=dM0Obuo34ZPX5v466KeBhD9vzQeUhxceF+at5lOS9j/V5SQLmdf8elnetL6QlBP4Am
         WuaSz4wBbFkS7hjW3CCbomztC2VADUltkuNyiGnIDe7VxhS84DGURXd5Dg4x2b1WpJnP
         tgOWnVbQciL0IKBXtNOinZUENQBKDI4AjBg+eNbD8EYVn1lcozxF044pXLnWitp+jYFd
         56TBSlwkvfaVGq9W9F/88TTbHDjNR3GWPf1tGeyGnUgaUL5FWshPeKRsZwb0h7VTZQs4
         WSNC6TGeQB/ShM5cLBF7vUf720J3BjN5GMCWd66g9J+xi8ahsBTU0JGVShRno70KeQqx
         UlpQ==
X-Gm-Message-State: AB4q+uFnD1RQmMIbSjz2wXOwGzve1+rxDZrnYfgEcN9hdcxo9e8ZjpIK
	4SiWhmboeT1hOAyJmlBn0dQDAsYVX86p4K3RhCxCiXDxsGdznOusiTC2uxcnmQ==
X-Gm-Gg: AZFdTZdBvcD5IJ+n1G23pLtXn57TvAfaNC/Q7ZJ1+f5FPhOnwhyslq4b9h41xArpgXO
	eU9ZK7cho1CVjkQJ12RJdQHLj1q69aN4uNy6KXFDQzSvaQ9VXv+ZHBfMuOBrH+oi73e7R7ts4zM
	1EeFB5otOCqrFGT/Sv2zKZ2OEGTriAw8gO3vZ1dYpasSIymghjLS21S92O3FyS6r/SRwscVp1W2
	22NddWgsYCQXOeUgMn8l5xIqOkFja6NjSVFtOthEmou3/s46+oLXxCkrJfRreP8myNrCXp1SIZl
	259lkatcsh9hd80EAAdkC7yN4Tb6LgDG1FXHYnv4MtohCJv9H8z/XIYGml461mAKi7ZejeGZby9
	5A/DmOIMqb9C+pMpyo8x9AJEo5D1DcatDfmJhaF2EMB9HAkRrBAtoUadIBYsSVrA7NSdPEh0f7m
	grELiy2mL6mmJfWG7gSngAKaalc+AgIBVCBd7HAF8Zl4YiEcySlS94Ve4nnhB1cy6MDYgbVgCEe
	9GBLQf8TQLqiWljH6qwq3n/ODTzM7+BTrFPCbfoqQW5pxmOBmc785d2mDH53xVeQwzGR6Wr3pW9
	faYxv/nlUf7KH1y9q1bYlXprJD0MXSHITEmLcepvHAzSO1VU7HEovJS1XpPu
X-Received: by 2002:a17:90b:384b:b0:3b9:c455:eddd with SMTP id 98e67ed59e1d1-3b9c456025bmr4714095a91.55.1797850040491;
        Mon, 21 Dec 2026 02:47:20 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm5279197b3a.8.2026.12.21.02.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:47:20 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Date: Mon, 21 Dec 2026 16:17:04 +0530
Subject: [PATCH v2 2/3] t0000: move EXPENSIVE lock setup into its own test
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
Message-Id: <20261221-ks-expensive-lock-setup-test-v2-2-1884aa0b429e@gmail.com>
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
In-Reply-To: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
To: Git mailing list <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>, Jeff King <peff@peff.net>
X-Mailer: b4 0.16.0

The subtest that plants a stale EXPENSIVE lock carrying its own PID
did the planting at the top level of the generated script, with an
&&-chain that stopped right before the test_expect_success.  That is
valid shell, but it reads like a broken &&-chain. Further, if the
setup failed there's no hint at the moment; only the outer test noticed
it later, indirectly.

Do the setup in a "setup" test of its own instead.  It still runs
before the EXPENSIVE test takes the lock, and a failure now shows up
as a failed test.

Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
---
 t/t0000-basic.sh | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
index ec9b0a2afc..f8954fbc0a 100755
--- a/t/t0000-basic.sh
+++ b/t/t0000-basic.sh
@@ -771,9 +771,11 @@ EOT
 
 test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' - <<\EOT
 	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
-	mkdir -p "$TEST_RESULTS_DIR" &&
-	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
-	echo $$ >"$TEST_RESULTS_DIR/pid"
+	test_expect_success 'setup' '
+		mkdir -p "$TEST_RESULTS_DIR" &&
+		echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
+		echo $$ >"$TEST_RESULTS_DIR/pid"
+	'
 	test_expect_success EXPENSIVE "takes the lock" "true"
 	test_done
 	EOF
@@ -781,9 +783,10 @@ test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over'
 	pid=$(cat expensive-lock-own-pid/test-results/pid) &&
 	check_sub_test_lib_test_err expensive-lock-own-pid \
 		<<-\EOF_OUT 3<<-EOF_ERR &&
-	> ok 1 - takes the lock
-	> # passed all 1 test(s)
-	> 1..1
+	> ok 1 - setup
+	> ok 2 - takes the lock
+	> # passed all 2 test(s)
+	> 1..2
 	EOF_OUT
 	> # removed stale EXPENSIVE lock left by PID $pid
 	EOF_ERR

-- 
2.98.0.rc2.309.g53c45e8dc2

