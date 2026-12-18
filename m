Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582508;
	b=pluaVTdgyHGNLZoWwMNWBHmo23E2ap9ZJ+doVKFrnwP0eWxWNdPi2PtANXFMa+jLMoJV
	 PLbc6jZyAC4mIUFiFz3AEvMi42wfuBH9klmsFcVWWso2xM8Ycg8fp1u1SiDx1N6pQNlQS
	 Ak4iXmuo8m15bZTeI57mL/9ySIeYwykVlt7IpsvMXddnyvns0u4FyCsl/005tWVMvniQW
	 NTFhLPn+Tf3MhRCb0Igy2IGf5+ycC2YDR1UAMztBonKz+VbnmSWmIBdJIuuHRy2UAxb4a
	 eB+9o3FuKUE49wJ3+630t1kH4TyxCASU2t4JGtMwwKhuVpt6P545KKmuOeNZtcqur/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=nSjEdoDGtcxKawaFO+OEekf3AYu9eYDXmJ1b9e3jCS8=;
	b=BU3GFT3LUiSOCD6Dpt0R2f9IlnRmtMaIOdV5gnALUhQRPcwLjFHsXEUPqCd5zqaVKEBk
	 SODfIZx9IQBL4Dj/I6tM6gDY8BSalx2wcO8l1v1Wjacy/SPcUaEPFgRt6gtn4H2QpUffQ
	 aji9SM5sQZh1EmckfhQMF4dNhmH3Mvnjehpzi45Fwdjck31VmNNJyJxtvx1dx6MVB/HsK
	 Hz0NOGFFIdCsFum+4inmAtsE2ankWpecXlS35fSU7SZNkDfh/Krdc1lyDAwtpvPaqZSxt
	 rvbUtgxZpnP+MktKpM4fHORFdfLz56porO59J8pjILOe3YYwRRm7cqN/l59NqM2ww7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcD0+8bT;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD7D606A338
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD7D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcD0+8bT
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f533bc59c2so11148015ad.0
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582508; x=1798187308; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nSjEdoDGtcxKawaFO+OEekf3AYu9eYDXmJ1b9e3jCS8=;
        b=EcD0+8bTOVuAXuknrpr02pws55l5KzFg/EYN94I7S6tojkb8GDj093ONHmro69v2MZ
         nQIBM+BCxS8JsUpNAGrFfjY5kgwMDKmJl9b8Avi7yRBVnLwpnY2x+D/TRqyQxyH3U/V7
         f6U/r8WgwnYaRyD9WXBprmQNhKYxd17cQQRAQvlMxoGvk7FF2LqmGDHB+hMEAULy+/yx
         TPGZKBkQbxVDIvhYrV9eKnUhhbaQRiF7cTUpwYHNybWXxIAneAL7NCoIFkcUiV6gCaja
         7b0m/Z0nx6tKsVTS3AhNUzwkTBHZ6fD3fzQtFKFEGblZ7vyUWazhaGPRKRtfSKbwDqEV
         5+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582508; x=1798187308;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSjEdoDGtcxKawaFO+OEekf3AYu9eYDXmJ1b9e3jCS8=;
        b=iYb9V+t0hU+Wy1ea4glItksA8pUM9mBEsE9TJKZSurqc1jgaQ9f9vlOPYNjVGbGoAF
         Xo5QIeX6XK8nED59TIrUneSEkBb0jbrk8g0Az2KcJkTvWfX4f4i00X7R6LjaSpI8dWL8
         f4MNy/k4wgG0AkjRoJixwIBCp8j1iDItW4LKg3o/uBTnort44XTWAic5p97P0jK5U5PG
         GPob0hwNW6UmbJWXHRd+qH92LYobTG7DNf0KxOeFCVsSAkzeuMv6IEAIDvqenlhC2cYq
         CBx3enfpIM4U8pOvqiLDWx+gQAmROuD/ZR+k2RkELjo9+J/mdUHzlnWjmNbsHJZLRzC0
         VBzA==
X-Gm-Message-State: AB4q+uGRUyM6Sejc2+VxOCIeAVsR29JJJP32FZL704U2UIFzbDY8V4RF
	8wxZ/RnKSfKeOYJAaVJ+yIs03h3FfhAcGbuYahex3cQrI8x2zv8epHDJEdoA4Q==
X-Gm-Gg: AZFdTZf7DZYa7lX1pDavwEOJ/PlVCopJf0zUHTfr0Yd/n9PbYKslHVdCCPL3ivkO+JR
	2s4EM1BqOTHETTbAKShU4SZjCZb/c4JMwOVOUjvgj1mrWulhKbbCaUKooMgAZen3gjXs707RbIe
	2mgBGDvGT/pEALBQ5UyKk1Y8kWrCPU1erOYg+IKZiUetBV5mk4YEhideQpj9gYVK8kMTi7bGF07
	OYpjQ/ZNczyXo9Vne0wK7rlP0v/gYMqAMJatQh5Lcodio117ftJyPrtGbYBbh+QWeWbdDWBizyW
	h3EQRpgQQwf+3e77ix7z1wy/pqX/Q9+Mj+uFfed/2m4CwS0bi77Dd7/NqUFU40UxSbFMtHHmxv0
	tH4wCfIOoXTY7vL59g97yCAwPmgwlrJkoHHIOviUSrDlkMmWPuhCsIWJMcmkSCixovm68WuUfT9
	goxyDDYCOopw34aQvFABz6pQNLgWopY85tmBc2+kzH6+EPImpaMYZj/tYLA+ThNFM+vSiky8hjs
	ICRcHIjh+JWBF6qGeDxGHGxdNNbCTkbl+pwsY/9Dt4V/OnC4V91PY8n/5geLy8V34Foypa2dyRp
	4lGHMOWNwPk47IQa+xzdl3iMPl8yyLEKyc1SzttbGMMWXuJrZkHyI0G4xyHvUQt5Uhlf0tC/HmT
	oOBZd/y3t1Gakxktcw0kDE8mNhRAsnPU=
X-Received: by 2002:a17:903:3bcb:b0:2f0:3c38:914f with SMTP id d9443c01a7336-2f56b684349mr12555535ad.45.1797582507841;
        Fri, 18 Dec 2026 00:28:27 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-139.us-west-2.compute.amazonaws.com. [3.42.157.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm90676225ad.29.2026.12.18.00.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:28:27 -0800 (PST)
Message-Id: <0daad0f56dedb9cdaa8cf7a2d8a65b59582ce99c.1797582504.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2429.v2.git.git.1797582504.gitgitgadget@gmail.com>
References: <pull.2429.git.git.1795632934.gitgitgadget@gmail.com>
	<pull.2429.v2.git.git.1797582504.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 08:28:23 +0000
Subject: [PATCH v2 2/3] remote: reject invalid branch names in set-branches
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

"git remote set-branches <name> @{u}" reports success and writes an
invalid refspec into remote.<name>.fetch. Without --add it also
replaces the refspecs that were there before. Every command that
reads the remote configuration then dies with "invalid refspec",
including "git remote set-branches" itself, so the remote cannot be
repaired with the command that broke it.

Check every branch name before touching the configuration, so that a
bad name leaves the existing fetch refspecs as they are.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/remote.c  |  4 ++++
 t/t5505-remote.sh | 14 ++++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/builtin/remote.c b/builtin/remote.c
index 2296ec7178..7cc478dde8 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -1777,6 +1777,7 @@ static int set_remote_branches(const char *remotename, const char **branches,
 {
 	struct strbuf key = STRBUF_INIT;
 	struct remote *remote;
+	const char **branch;
 
 	strbuf_addf(&key, "remote.%s.fetch", remotename);
 
@@ -1786,6 +1787,9 @@ static int set_remote_branches(const char *remotename, const char **branches,
 		exit(2);
 	}
 
+	for (branch = branches; *branch; branch++)
+		validate_tracked_branchname(*branch, remote->mirror);
+
 	if (!add_mode && remove_all_fetch_refspecs(key.buf)) {
 		strbuf_release(&key);
 		return 1;
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index d38ebadefa..2bd8709cb8 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -1461,6 +1461,20 @@ test_expect_success 'remote set-branches with --mirror' '
 	test_cmp expect.replace actual.replace
 '
 
+test_expect_success 'remote set-branches with an invalid branch name' '
+	git clone .git/ setbranches-invalid &&
+	(
+		cd setbranches-invalid &&
+		git config --get-all remote.origin.fetch >expect &&
+		test_must_fail git remote set-branches origin main "@{u}" 2>err &&
+		test_grep "is not a valid branch name" err &&
+		test_must_fail git remote set-branches --add origin "@{u}" 2>err &&
+		test_grep "is not a valid branch name" err &&
+		git config --get-all remote.origin.fetch >actual &&
+		test_cmp expect actual
+	)
+'
+
 test_expect_success 'new remote' '
 	git remote add someremote foo &&
 	echo foo >expect &&
-- 
gitgitgadget

