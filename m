Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666608;
	b=FCTXcHWto32YvwJSL8Y4ajPY4crAcz0Inr+K2bDROKC8DDCD7hCrFqW8kxsp2jJQwMKe
	 zw4reisT+qmqxlXdASYxV0pRi+Ox9PXKG+B+7o4al74lhzzMRdj8zOmlloeJK4abmPQHs
	 x1vHQCRbGrSJQM3i4ubnkPjSK0ljQzd08xcm/q8Htu+MIK2w6rbMVT2mvCeyKJ3j2PDiw
	 /zjf5a5KPMI0x1HZ/sEXblzcnxFP99hFLd8bMVhiWOiQvxXnrjGvgdhrt4WTwey6I6u4e
	 IoBV2TUQajKXwYYUZTctfPrR9uy42mrqHwq9vFsBj8yxNSrqDD1mOZ7VV72/Ns8kaMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFeIgNgr4EJudWxmv07Uz4SbGTHiG3G2MyDIO9NG3kM=;
	b=jpIcc5s6D04hl2wvzyDwPtjrSLHL69sisObRZDsDXf0b8tKONcekfH4DxSymY0MiYcs/
	 aGZO6g5Xkqs8CPxx4CCnuhKNAjmwsGgocUkUQdfK7n11ly1ncsrWYmKbJZYMQgvIYfsUB
	 0okxV5pKJ3l78BYG5PZlrE2E62BNFoQVD6CcFbQKKlKdP0XSzV0J6OI5gDpJJwmbit6Th
	 4Ckr1zko+4wKpPwbOC0e05pA2JVV/BYDCd8IXxkeHQzIRLc3wRV00KW9wcWTpGUxCOi3q
	 e+m5iw+UYofZ978COoJuoADnlOtxu5hWZl2rjo4cay+TrIkWP9GpYxGcIqyraRoFhTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0u9FrPcn;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF76606A68F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF76606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0u9FrPcn
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so5531518eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 10:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666607; x=1797271407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFeIgNgr4EJudWxmv07Uz4SbGTHiG3G2MyDIO9NG3kM=;
        b=0u9FrPcnhFpILNbSUlfInB+7kQ2kBSlCep049VapCDaXSbOhw7Kkj50p3pRtode72V
         IIuxOOQpHgS6zkacSkcAlwyaCI4B1+Gm5hhuiF1sGHaLUN4OkqZ9WYNkv9Ph41+82sRG
         i1aAOVbFZgaRdKzXOEAhYsSZMf0okuIcQU9Ad3ioAaVNtOr8NPZYnD3PxSZNC/Birrlu
         pFsvAaVqRQ5SG9Phr8eacT2Om7rzaJsSZW6FOEtU9Zi7oKckT7u5LDKvW64OJKN/qJqk
         VUWNJBR53N2Vxc3g/IGSbYCPnmvcr28IFV3b/NGalGu02wKecZ232WpZ0S8fxEh/BnBB
         GM6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666607; x=1797271407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFeIgNgr4EJudWxmv07Uz4SbGTHiG3G2MyDIO9NG3kM=;
        b=YcngmpLbLZ7eiH1tWjXq6tiTJA0D53cf2FnyNOzXjDAeZnPdpNhrV9YDCIoVyw+HM+
         qaQEk1FHxv4TgWCnv2kVfdzBT7sNOGIQ6VLcPAFo8gEK1fN043e5E1FCvGTVEvgwMGQq
         FaZxBeS5a64BDRtHgRazuTDO9fey7MwKOFk53qEJsDr/yHFiRXWfY2liNhfoZXmNiG9Q
         xR7u9iAm49yGvuLERW2lw4g+xPWsE8rpBy3Cvn7Ag/I7A2ZbyTCdU731jLyxboS/c8ot
         B1sXARPGaoBjzZMgBDtqt56J1nqRX2d2AZOvM+cM7NxB6yWFF4n/CCb36QLDig5TVvEQ
         LxgA==
X-Gm-Message-State: AB4q+uH/TjhxU3JefSEcF3WBwbWLv8JdxGdZKvqlSFn3m/VzTpVeMhli
	xN+1Go7V0UpM92XSw3Fbd8akGIhwkWNuqXD8VsdRK9abng5CMa12/5EIuYVwoiKqaLQ=
X-Gm-Gg: AZFdTZc2GE3SZdP5VcsOHkzhsDrA58Ff6mnqt+Wj/s/cQf2THQ36vMMQQe3grlOTvzq
	stEdbST34Map+OJNw6aBLP/w2BJM8PjNHWrhaCcw0hwFUEgfwNNT6/OJK74Pxz8ivzrUmPaC9aR
	baQmuZu2I9EtDUC3PNKMYWCoiuex+3SYvPmmIBkAjUs2cx8+e2b4jha4HGqNa+63egilf7vFvey
	JF1xfPG8Y7ru7yOE/mDpFRLKq8Pcgw3fPymiZIjNph0m/bzrJMWbqLj7NrSnFYrJml4QT1dReDH
	rI78ebrY73fothetocStBxb/O+V2ivPSsILv+gvK3X9BI/YwBUk4mVFQKNa6l8Ek3n1oQLl8rBp
	b8OsA6n6srBWWZqT9uZFVzDeskB5s9dArMcjACiZM0qCLDIui2V6oqcLo9XwfpJsMkWtrmR+Ej1
	ssKdgrCfclsGNYjzAca8/CqWpQ6XIXfRTcEPoKxpv6CNUqMxga1LzjXwCATpEOlD0A5G4F1kRYh
	QGeQi30Ff94opklIbcIHY+3a5xkYJTKet3Zh1lr+GuUDB8rAr5RMe8rVzpR//LVN319eOdZEQtv
	nx/Fov2yAGr4vfwcHWV3NwrgfsJfnqJ2Wv8ye9YeJwTbDjTL3kuvGKsPbr3gJx4kwOmwd/P7SIY
	y2fx5FlgWl/8KoRJUD5P7WQ==
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr12704826eec.34.1796666606541;
        Mon, 07 Dec 2026 10:03:26 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm46067817eec.22.2026.12.07.10.03.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 10:03:25 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v3 1/3] t: add test_trace2_counter() and use it for fsync checks
Date: Mon,  7 Dec 2026 10:03:17 -0800
Message-Id: <20261207180319.75257-2-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207180319.75257-1-amanganapathy@gmail.com>
References: <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207180319.75257-1-amanganapathy@gmail.com>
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

t0610 and t5351 check how many times a command flushes to disk by
reading the fsync counters from its trace2 log. Implementation wise,
each of them has its own copy of check_fsync_events(), which does this
with a sed script. test_trace2_data() would be the natural fit, but it
only matches data events, which have a "key" and a "value". Counters
have a "name" and a "count" instead, so it never finds them.

Add test_trace2_counter(), which works like test_trace2_data() but for
counters, and use it in place of both copies.

Suggested-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 t/t0610-reftable-basics.sh      | 23 ++---------------------
 t/t5351-unpack-large-objects.sh | 21 ++-------------------
 t/test-lib-functions.sh         | 14 ++++++++++++++
 3 files changed, 18 insertions(+), 40 deletions(-)

diff --git a/t/t0610-reftable-basics.sh b/t/t0610-reftable-basics.sh
index 01a0310762..60e62ea91a 100755
--- a/t/t0610-reftable-basics.sh
+++ b/t/t0610-reftable-basics.sh
@@ -368,21 +368,6 @@ test_expect_success 'ref transaction: alternating table sizes are compacted' '
 	test_line_count = 2 repo/.git/reftable/tables.list
 '
 
-check_fsync_events () {
-	local trace="$1" &&
-	shift &&
-
-	cat >expect &&
-	sed -n \
-		-e '/^{"event":"counter",.*"category":"fsync",/ {
-			s/.*"category":"fsync",//;
-			s/}$//;
-			p;
-		}' \
-		<"$trace" >actual &&
-	test_cmp expect actual
-}
-
 test_expect_success 'ref transaction: writes are synced' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
@@ -392,9 +377,7 @@ test_expect_success 'ref transaction: writes are synced' '
 	GIT_TEST_FSYNC=true \
 		git -C repo -c core.fsync=reference \
 		-c core.fsyncMethod=fsync update-ref refs/heads/branch HEAD &&
-	check_fsync_events trace2.txt <<-EOF
-	"name":"hardware-flush","count":4
-	EOF
+	test_trace2_counter fsync hardware-flush 4 <trace2.txt
 '
 
 test_expect_success 'ref transaction: empty transaction in empty repo' '
@@ -600,9 +583,7 @@ test_expect_success 'packed-refs: writes are synced' '
 	GIT_TEST_FSYNC=true \
 		git -C repo -c core.fsync=reference \
 		-c core.fsyncMethod=fsync pack-refs &&
-	check_fsync_events trace2.txt <<-EOF
-	"name":"hardware-flush","count":2
-	EOF
+	test_trace2_counter fsync hardware-flush 2 <trace2.txt
 '
 
 test_expect_success 'ref iterator: bogus names are flagged' '
diff --git a/t/t5351-unpack-large-objects.sh b/t/t5351-unpack-large-objects.sh
index 7f621c5331..f47ffcdfac 100755
--- a/t/t5351-unpack-large-objects.sh
+++ b/t/t5351-unpack-large-objects.sh
@@ -48,21 +48,6 @@ test_expect_success 'unpack big object in stream' '
 	test_dir_is_empty dest.git/objects/pack
 '
 
-check_fsync_events () {
-	local trace="$1" &&
-	shift &&
-
-	cat >expect &&
-	sed -n \
-		-e '/^{"event":"counter",.*"category":"fsync",/ {
-			s/.*"category":"fsync",//;
-			s/}$//;
-			p;
-		}' \
-		<"$trace" >actual &&
-	test_cmp expect actual
-}
-
 BATCH_CONFIGURATION='-c core.fsync=loose-object -c core.fsyncmethod=batch'
 
 test_expect_success 'unpack big object in stream (core.fsyncmethod=batch)' '
@@ -76,10 +61,8 @@ test_expect_success 'unpack big object in stream (core.fsyncmethod=batch)' '
 	else
 		flush_count=1
 	fi &&
-	check_fsync_events trace2.txt <<-EOF &&
-	"name":"writeout-only","count":6
-	"name":"hardware-flush","count":$flush_count
-	EOF
+	test_trace2_counter fsync writeout-only 6 <trace2.txt &&
+	test_trace2_counter fsync hardware-flush $flush_count <trace2.txt &&
 
 	test_dir_is_empty dest.git/objects/pack &&
 	git -C dest.git cat-file --batch-check="%(objectname)" <obj-list >current &&
diff --git a/t/test-lib-functions.sh b/t/test-lib-functions.sh
index d091e10aa3..da3b095115 100644
--- a/t/test-lib-functions.sh
+++ b/t/test-lib-functions.sh
@@ -2006,6 +2006,20 @@ test_trace2_data () {
 	grep -e '"category":"'"$1"'","key":"'"$2"'","value":"'"$3"'"'
 }
 
+# Check that the given trace2 counter was included with the given
+# count as part of the trace2-format trace on stdin.
+#
+#	test_trace2_counter <category> <name> <count>
+#
+# For example, to check that "git update-ref" did one hardware flush:
+#
+#	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" GIT_TEST_FSYNC=true \
+#		git -c core.fsync=reference update-ref ... &&
+#	test_trace2_counter fsync hardware-flush 1 <trace2.txt
+test_trace2_counter () {
+	grep -e '"category":"'"$1"'","name":"'"$2"'","count":'"$3"'}'
+}
+
 # Check that the given trace2 data event has the expected value and
 # appears exactly once.  Produces a diagnostic on failure.
 #
-- 
2.39.5 (Apple Git-154)

