Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036662;
	b=EBeCU6QEAlrUqVf0HCpQegc3KGDD9tC93Tp1eMte3PexbQSwuMySFtWzvS+g0cr3iadC
	 oyvqM09LxkumUQ5pYSWa49KRFlKfnpWAdOwsTZ7rCkzGlhDf+sgvyoNYF4wJA2uE+QRY8
	 ConD0V/Z0cHlu8OzE1kthAU+2I1OlfjNtRRfw43q9nLd7WA24bCJaT4wGwce6CpjGEd44
	 DOLDL6kxwQ0u6diGjaeb5BnXH1OIdWuhscQxXAOfOCOVHHWBPEJP8hdOSUBok/2whgVeQ
	 F4A9Dk5HBTFKgQGf3AbNg+ArnyiPqzrRxZQLqRCXUlONJf5GIO/64dEUDFHT1IdkVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036662;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Spampanel-Class;
	bh=6hg6HufUCNHpH9YlC1597v/7PdbwH+JURLgNv6pglbk=;
	b=M0/GJNcdYHfj0dT2EFXaGASC5oJRqYln0927IT1R9VXq2qtphIipmJJOOCK4Drh6IygS
	 zE51fk+WIsWq9y5gGJK8bJrT3IG0mQrWaFrT6ZuBXqL3wK+/x+BlkuaONoDBWbJiOWjzV
	 E4d/azg3NVdc+faoQtP1zpgAntqyEAoV9L7c8ktLm7shAOc4yPHCBwLPHvDbJENYawL7A
	 nmoaL+Indzx4fmSNbTSDA+oOfJLRJIRieuIoYMlCheWwa+hMR8rzrwmb42fFNcXU4vcex
	 HE1X47hR02wTq0Wko9JkdQvft9qUaL96tJyAOUfE1qiBSz7p1q0cuybUKVGvIDZ4JTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=rWx4G+5H;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A2E606A339
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A2E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=rWx4G+5H
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvZMy0K31z1hjZ
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvZMx6LJtzZsr;
	Wed, 23 Dec 2026 14:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798036653;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6hg6HufUCNHpH9YlC1597v/7PdbwH+JURLgNv6pglbk=;
	b=rWx4G+5HN9uZ1BhTjROkRrNtQoJrHhw5TBm1PS2nulvQW/y+Hl8BEPUwsJd2ddnutCZ5Kj
	lUSw8V4jCD/loiSUbOIbnYAREVBT0AotPXs0nwMLGfBnX0XdlbewCTclg1VD0fT+xBOLkh
	A+R2430XQ4y+bsI6OwGDVaVz/ixwZkMKVIB3zkScAP2yX/6cvCTNrBa9Bzn8kF82UigmH/
	Na+azwIRqlS6Pr7OhCuocKJju6RJbTyIEcUo3KbLLtVYW14HDDEDfWw+Ahm1ynGuuxSltd
	8HbO9NuzzMihpL/9SLr8EeZovFA9At3kuZh7Mxkghd5GpOzSPqd6aAmMh+gVhg==
X-CM-Envelope: MS4xfJfr9xFzdPDduPehUcg+dfkWrAi+ACDIevNjT/5u6itjsz5epn7FlaplysTE2Kga8q8d/ioRT7dUAZZ7Q5pmb3bVmjh8GiSbwFLcLZW4MHHGobmThWKp b2oLCkAXpSdb0u6fLGxoCh2kbDXTcGueZs0LrsGfb1tN81pyNnt6/jW+Eb681qgSEeKtbtDmxkmQVKnxj9stdXvBx5+8G2grxwn8IHedibPGSI0htNQLBcga sJ6jwBbHW7oHurhsNu4s6Q==
X-Soverin-Id: 01a2a356-03c8-7a50-a187-d9cc046e91c8
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 5788F1800462;
	Wed, 23 Dec 2026 15:37:33 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
Date: Wed, 23 Dec 2026 15:37:29 +0100
Subject: [PATCH v3 03/20] t9300: make the series T tests self-contained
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
Message-Id: <20261223-kn-fast-import-tests-1-v3-3-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
To: git@vger.kernel.org
Cc: kaartic.sivaraam@gmail.com, Karthik Nayak <karthik@nayak.im>, 
 Karthik Nayak <karthik@nayak.im>
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

Similar to the previous commit, modify the tests in 'series T' to make
them independent of state from preceding tests.

The 'ls root' tests list the root tree of the 'S' branch, using the
marks left behind by series S. The expected output is derived from the
commit itself, so any commit will do. Run them against a commit created
in a new repository instead. Run the branch tests in a new repository
too.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 62 +++++++++++++++++++++++++++++++++-----------------
 1 file changed, 41 insertions(+), 21 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index e2cf0b7a22..a0e322b866 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -3602,38 +3602,58 @@ test_path_eol_quoted_fail 'ls (without dataref in commit)' 'ls ' path
 ###
 ### series T (ls)
 ###
-# Setup is carried over from series S.
 
 for root in '""' ''
 do
 	test_expect_success "T: ls root ($root) tree" '
-		sed -e "s/Z\$//" >expect <<-EOF &&
-		040000 tree $(git rev-parse S^{tree})	Z
-		EOF
-		sha1=$(git rev-parse --verify S) &&
-		git fast-import --import-marks=marks <<-EOF >actual &&
-		ls $sha1 $root
-		EOF
-		test_cmp expect actual
+		test_when_finished "rm -rf repo" &&
+		git init repo &&
+		(
+			cd repo &&
+			test_commit one &&
+
+			sed -e "s/Z\$//" >expect <<-EOF &&
+			040000 tree $(git rev-parse HEAD^{tree})	Z
+			EOF
+			sha1=$(git rev-parse --verify HEAD) &&
+			git fast-import <<-EOF >actual &&
+			ls $sha1 $root
+			EOF
+			test_cmp expect actual
+		)
 	'
 done
 
 test_expect_success 'T: delete branch' '
-	git branch to-delete &&
-	git fast-import <<-EOF &&
-	reset refs/heads/to-delete
-	from $ZERO_OID
-	EOF
-	test_must_fail git rev-parse --verify refs/heads/to-delete
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit one &&
+
+		git branch to-delete &&
+		git fast-import <<-EOF &&
+		reset refs/heads/to-delete
+		from $ZERO_OID
+		EOF
+		test_must_fail git rev-parse --verify refs/heads/to-delete
+	)
 '
 
 test_expect_success 'T: empty reset doesnt delete branch' '
-	git branch not-to-delete &&
-	git fast-import <<-EOF &&
-	reset refs/heads/not-to-delete
-	EOF
-	git show-ref &&
-	git rev-parse --verify refs/heads/not-to-delete
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit one &&
+
+		git branch not-to-delete &&
+		git fast-import <<-EOF &&
+		reset refs/heads/not-to-delete
+		EOF
+		git show-ref &&
+		git rev-parse --verify refs/heads/not-to-delete
+	)
 '
 
 ###

-- 
2.98.0-rc2

