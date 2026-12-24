Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143464;
	b=s+k7WDtwjBlPzdt9uZsqEXrh9zNsPha9vGJkueSYOWZ1WEbxrGWPQ5xl/w+gtONleyso
	 nFuoNA3J/qFRZzzYch3vEXdYA+zF4mgm3y/OvPKMvFYbFXFBo4Rpm493wbzh2KcWrzRoY
	 laMtqWgcI6TL4ptHRZJye+FmiCSsEDMnUIxYD+qO+Z93gNERrpKoYLE0TDNNKWh8yOVn1
	 EelIMW47POXE5PFmxNK0mNo59V7JiKCGsN7EFfjcdzJedz1AU5hzl7/Q2dLrvf6H/y5UP
	 rPDwEvFTu1oZgNZz1Hgw82vIZR8O82ZmISvHaIU8dBngah5BDyJiiH8FJ3xuIU6cIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=epyxRUi3ErusRrXG5ETOCIxOTHEgLsGEM0eavszYLco=;
	b=srckCSMunrkwhGMpp1VmUnDWEd6tibw85fcZfTt2Cr6t40UsA5zl/nlgtx5Rkrdv4w1s
	 WZHA7layD2NzwJ7TG8RuP4Xc/qvBJbNLWpbLvzavHrCao6WtccX4TB9fmT4mOd3lH2hpb
	 gl1xKsZfRwMuZYT9mDJMajpkxLTAUwmCRb/wFVHP7EQ9+z9ZSX46sBBJ3eNQEgWcHlxS1
	 rtqQY+LIQj9bEdnBE2WEzhZABOJPJTk7H69v/3MkRhRzPCuTiXojK+LHn9Ak3L84+DGT1
	 Hmyp33b3S2nKkdEjrwlx9Fh3UjaNe+whCxWKFe+luhISirKH2tKxt71/aMhoCD6G1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnAwWjnP;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4713E606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 20:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4713E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnAwWjnP
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1085857b3a.2
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 12:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143463; x=1798748263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=epyxRUi3ErusRrXG5ETOCIxOTHEgLsGEM0eavszYLco=;
        b=CnAwWjnPccbm09cGbcTvbeEeeDoO5Ei1N72RxEQkQbgSY8K5IPG9kYNPeuxgWrRD7u
         59vaa8YMNRbOZAX/9S+9G61c82Rl8ThrXF/vW3ySSjc+AlkN+fNywjd6EHBkYDFV0/K4
         /g2/n8OrMRkEqrB+NqIzKDiAvzHMe2yc59qtiMWBDoJjRrLc2m8Tl/kKWzkeUDf9X6f0
         Ec68bjOlKvWflkmc04h7jogmewl9DscpYKTk22WeJPHAbUWwreJn5L+pNxuCMyK7Baf1
         euU4gHDq6PozqN8vA+u4RhCbrW8mdXivVMTVXHPLX1cds42/O7VctcNYbjv0L6YgvrRW
         Mm7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143463; x=1798748263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=epyxRUi3ErusRrXG5ETOCIxOTHEgLsGEM0eavszYLco=;
        b=2G/OiXBJII9TGp2JnSaUokbkQrMfbkM9ANCa7XfxqwY0JFrQYTLRd5NCdXy1p+i/aM
         K5BbFJ+y+0VHUHmZYz2tIcMo0kL8cA3hp2h5v/p9wge9Rd7VMvf5fpxz00xPlNXy1qS7
         TNL1MkI1lOBhu9AJsO3SbTVY1nD6VIL0MccDnzy6ORzna18rM9UbPcT3djAs58J4h+xH
         hEZIp6F4KM8M72mrBZVEfjRGQlCStn5/x6/K1tAiHpJByJ37j6AzOcRefGCLW2PrFlTz
         Rey31QLeIb4ClLI3ppgw5NZUoqPCQ5KEBmFSJus1s0NwgyThiSxAoSfQMt14xEs7j5gE
         NSkQ==
X-Gm-Message-State: AB4q+uGXv0hPlI9azOewRm+0qDidQfhcanc9Ze7TapLdkNtPQPg1qWJE
	oQUsun8MnORkTXtRCqPd4TppcDvzg2oYy5Pr1o+caiGa4jAWbEerVm1ntfcViRi49Q==
X-Gm-Gg: AZFdTZfF/HoW2LrEnT4ion1Zq84bpMmyJI61WlsdkNJ4h3v3fSeG6wDYLbvm4QZCki7
	CHxNcAE3P/IftLbsANBX64FJOFP0GhEDKg/JszDIzihUf5XRPutQPIp0ivJYt7rvLOLEeIw4t0i
	O1JUD1MsnJh6CI0/K/jHxs4jy/wB3F9mpoPnl110YviHuE0D0zI7tqEOk2NTgw1t9RmxbvMrgo4
	lrD/jt13zxQItcSm7tBqNs7hggqtRgWFuGXvyeL2xa3cz05sAh5sWhgHQc/JvFsR8oVQEmmjbxQ
	LYnG4GfgKllXw/xMkxFOHYxaYBQPg4i3aD9a+38FNIFg2FnYkLN30KEelwGADbGag66ej7/eI4q
	heS4bZyxUr4OIcCbTKnh4iWcstmwpM0H493JJhSOvUhl8hjK36ODXbZeKe2pzfxhwdJtpHyq0YI
	CJDIhUl04xycAIRUAV4cgdAGq7YlcQ+MKxqjiMOXBucJlBDgOqGFWDIH9VTSol2NRrRSFuts1yy
	QS7tnh0G9XAkW6il6Hf2tjCvJEmrbKNc43LuvuhT1T69+VYG50KmTBdHp7WaLZG4Wj0HS4XQntU
	eIjhoihFqII6/ErPGANB5Zue1tmYa24DXqDc2Rs+BMAoA+cTBYS6kbuacn5+cGlGNFA3U0HtCOE
	hNxAOX4bSyhIV9Q==
X-Received: by 2002:a05:6a00:98d:b0:8f2:3e59:6fb6 with SMTP id d2e1a72fcca58-8f274db0378mr8597226b3a.20.1798143463370;
        Thu, 24 Dec 2026 12:17:43 -0800 (PST)
Received: from elmon ([2401:4900:8856:8223:a3ee:f220:5a91:25ac])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm13910559b3a.45.2026.12.24.12.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:17:43 -0800 (PST)
From: Ashwani Kumar Kamal <ashwanikamal.im421@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	Ashwani Kumar Kamal <ashwanikamal.im421@gmail.com>
Subject: [GSoC PATCH] t1006: use resolved OID in %(rest) tests
Date: Fri, 25 Dec 2026 01:47:10 +0530
Message-ID: <20261224201710.40758-1-ashwanikamal.im421@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The '--batch-check with %(rest)' test in run_tests() feeds the raw
object name to cat-file. Object names containing whitespace cannot be
used with %(rest), because the input line is split at the first
whitespace boundary. This forced the test to be marked as
test_expect_failure for such object names.

Use the resolved OID instead, which contains no whitespace, so the test
exercises %(rest) for all objects. This removes the FIXME and avoids an
expected-failure test.

Signed-off-by: Ashwani Kumar Kamal <ashwanikamal.im421@gmail.com>
---
 t/t1006-cat-file.sh | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/t/t1006-cat-file.sh b/t/t1006-cat-file.sh
index f2b24dd278..461bd79ce8 100755
--- a/t/t1006-cat-file.sh
+++ b/t/t1006-cat-file.sh
@@ -183,18 +183,9 @@ $content"
 	test_cmp expect actual
     '
 
-    # FIXME: %(rest) is incompatible with object names that include whitespace,
-    # e.g. HEAD:path/to/a/file with spaces. Use the resolved OID as input to
-    # test this instead of the raw object name.
-    if echo "$object_name" | grep -q " "; then
-	test_rest=test_expect_failure
-    else
-	test_rest=test_expect_success
-    fi
-
-    $test_rest '--batch-check with %(rest)' '
+    test_expect_success '--batch-check with %(rest)' '
 	echo "$type this is some extra content" >expect &&
-	echo "$object_name    this is some extra content" |
+	echo "$oid    this is some extra content" |
 		git cat-file --batch-check="%(objecttype) %(rest)" >actual &&
 	test_cmp expect actual
     '
-- 
2.98.0

