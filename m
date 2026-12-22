Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922556;
	b=z5kNe2eTt3cER7xgMzuMXQPuG4xdhvnx7kiHxONf2IOhEo7rrd9AJdAjdP+LaVs+ZuC3
	 3gHBqSMN3OgFRqITh8Ee6dK+MM/WUUMA1SnJYiOxf2BZIZp99AXZPIfSGU/UijxMfgViq
	 LQ+BAtwyddiCD1Y8XZG5fThhh37YT+ZKgi+JLn7A52SS0Y+GvROhf1cvzhI1EZ6tUTMyo
	 p60to92o8/hnzFrRnNVXaQVUPOFmQ3kvwIJZlbACFXZjsSQQfXdp5lY2Nl7X6h4SIgjhH
	 DZHXc0pMzTUBkeWM8N5W8OjQnsqjiakUOz/AuLSCXQW/srduhb7WmGn96oHm96ZYlIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ldywhwzLzln9j3ySZiqjlea8t2NsPpJn2ZJr3E8LiNk=;
	b=IWsejxaCJWhXv1mDWD2jcFLErwxwQTTjOSZUiMGRNx9KPQKQ+b8bVOw6L7Wbc9GULJ4c
	 WHLDNCSz7sqRlBB6HA3HCYZOnk30T5xtn9WWyejvDz0VSU8FuoFrFofausct9liVm+auL
	 0p1L15AcJkQS8hBIPhdimFBFLn5XCLXGtGeUBNdD06Bmqw9oajhiqQb4NwFbs60NMwE9s
	 H2A1OQh0fUpL1EKPN3VhK+oc66gu+5+HZvARZLMmxyQAGmZAzeMVFuPLGCk7fgUSsuLpH
	 xt9Lk+U4Fz7cobaCLadqCLe+UEqoC5mRoIXXPIwBQu15Nkugg6HL67GAep73tA6tAdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTao4Bty;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38C3606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTao4Bty
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f738ca2b60so2747355ad.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797922555; x=1798527355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldywhwzLzln9j3ySZiqjlea8t2NsPpJn2ZJr3E8LiNk=;
        b=wTao4Bty0uEnuVzeuYp2AQ5wxOQSGpPsX3agn9+q6KAZHUvw/twC93tmZNNEXjSWmH
         EbC9fDMgPRUwtJDnuozTesqWt8uAvOpIGGk6Qio37Pz/ucHzj4rzpWvrgKKsVMnbB0/P
         yX7cnp+0PmFPHrrw/La2+eEkedp9Js2TL+W9B2oE+OAlt9l9gUxXwwzLAMWPqmARZxmE
         Ly239knGGrq3s2Fwuadf3HzHhJsfmkhN/9hXzQ1m0m9tgNe9gj34K/kuJ5x5PADjSOdW
         0FGvctfoU6Z2ltinGsYg4Z0S9ecAwh0hxB20ORhPCuygIGgOaFLNNWv/XQvO3dIbpheA
         PpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922555; x=1798527355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ldywhwzLzln9j3ySZiqjlea8t2NsPpJn2ZJr3E8LiNk=;
        b=cuitDiTItnXlwdZyBn7LhkuUZJezlvaJG6R1Pt2JVKydohSr2fpfWwqMXRsFjLrKGP
         vA8ukL+NevZE4UgM13FxPJkBEFcZ4W+XEOCUcoIkGOWd3XyD4v/rfnphzi3RDzUAJGQo
         yMBa+fe7jbMDonQJoMPbmyrWawZM6hwVGB54L89uDdQPasQs8gfg0Obv6K1EM8oDofpW
         /EAfirsltS390PbHH3PzFKCZ+SEWsQFL6kt8atBTV8s+36p/ObqYYK3kqhNEj9t4/cY6
         2qjwSyy47GyzbX7cCDCVRih5h2TL8EP6wm08x4DpZwS778Fgg9WGw/Lus46JW7Wp000y
         0hgA==
X-Gm-Message-State: AB4q+uGFaXVgik6rOE2lKMNvDOwTv+hxveGoz8o2UfAQWmp6w/ICr9Pd
	ZY+ovwji1KXck/1WBmCEANQkzQ2LWj2KHnyq+PShClKULaZfq/Rp7tYyN/kUG6tb
X-Gm-Gg: AZFdTZeT/9RlE+1OemRBNCiKMB03Sn0eIwp7rHMCryqTSm0qIHLBRawPBtqSL5dd9UP
	J+LLGWo1DVMJHKy0mKplj7yE8dV+cHt3ROsRBwW8BIS+3+6QSa236m6L1ksz0WPQj3UW/GAkMov
	Bn4tedIGn7LUObNfUEWaWkHMoV/tmXYzjxC0rXBV1aDi2yGVMHYmLvfGp29pg5XKzMeaICoFYOp
	rNYp+SmjC38xl5vVN2sPQijANWmxpHM6SRtilTkaPPbm8miuQ6nwgfJXA0SX6CoxTjgYPiTEOya
	cAS4ZUrK9/TeSR/AztaWK1HVSYi07WmXtcGWB0TuZPcGWddisgt5R0lcaPKrwlbOya53DZn0IO3
	izNy29/ye3g0Mm5HnifFLkVV2MQqfUSsxqY2B5dXfdfclaKYGMeD7ztCif/r6AtbmcxHb4MHVlQ
	J85ITMTB8MY5oyGd0r/dq9pg7a4KztMJOm6ODRi79M2zr5xF3gN6nxdHNeoWTRiBEyVV6hVsy9C
	QsoMva9wKROTCr92nM+vuAXkPw84sE1cHsSEcHxc3UBvFyXuJ1K2RjBqApjvt5mD9SNFcUF4P83
	H6AYLPT1B/S9cMsvxrqby4p/VuZHWRUCdMlqPNi2fDj5iOal1ESJ6L+UpEec4hKp8wkIy9M35+y
	96o0e+lwM9VsmYNOZEKHSxG6YJw==
X-Received: by 2002:a17:902:ce82:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f7723f1e87mr9408425ad.67.1797922554987;
        Mon, 21 Dec 2026 22:55:54 -0800 (PST)
Received: from localhost ([14.99.126.172])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm60261365ad.37.2026.12.21.22.55.54
        for <git@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:55:54 -0800 (PST)
From: Senthilnathan <ssenthil1490@gmail.com>
To: git@vger.kernel.org
Subject: [PATCH] rev-parse: accept --glob as a separate argument
Date: Tue, 22 Dec 2026 12:25:51 +0530
Message-Id: <20261222065551.238819-1-ssenthil1490@gmail.com>
X-Mailer: git-send-email 2.34.1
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

`git rev-parse --glob=<pattern>` works, but the detached form
`git rev-parse --glob <pattern>` does not, even though the revision
machinery used by `git rev-list` and friends accepts both via
parse_long_opt().  The test suite has recorded this as a known failure
since 0fc63ec4e (revisions: allow --glob and friends in
parse_options-enabled commands, 2011-04-21).

Teach rev-parse to consume the next argument as the glob pattern.
Matching parse_long_opt(), the next argument is used even when it looks
like an option.

Signed-off-by: Senthilnathan <ssenthil1490@gmail.com>
---
 builtin/rev-parse.c      | 6 ++++++
 t/t6018-rev-list-glob.sh | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/builtin/rev-parse.c b/builtin/rev-parse.c
index 25a1e0571..dce24d5fd 100644
--- a/builtin/rev-parse.c
+++ b/builtin/rev-parse.c
@@ -969,6 +969,12 @@ int cmd_rev_parse(int argc,
 				handle_ref_opt(arg, "refs/tags/");
 				continue;
 			}
+			if (!strcmp(arg, "--glob")) {
+				if (++i >= argc)
+					die(_("--glob requires an argument"));
+				handle_ref_opt(argv[i], NULL);
+				continue;
+			}
 			if (skip_prefix(arg, "--glob=", &arg)) {
 				handle_ref_opt(arg, NULL);
 				continue;
diff --git a/t/t6018-rev-list-glob.sh b/t/t6018-rev-list-glob.sh
index bb55c7e3c..641b659df 100755
--- a/t/t6018-rev-list-glob.sh
+++ b/t/t6018-rev-list-glob.sh
@@ -78,13 +78,13 @@ test_expect_success 'rev-parse --glob=heads/subspace' '
 
 '
 
-test_expect_failure 'rev-parse accepts --glob as detached option' '
+test_expect_success 'rev-parse accepts --glob as detached option' '
 
 	compare rev-parse "subspace/one subspace/two" "--glob heads/subspace"
 
 '
 
-test_expect_failure 'rev-parse is not confused by option-like glob' '
+test_expect_success 'rev-parse is not confused by option-like glob' '
 
 	compare rev-parse "main" "--glob --symbolic main"
 
-- 
2.34.1

