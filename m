Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255735;
	b=F+G2wp7yC5vRvTIvERCuUgRmniM9IlfU6PbzSlHWCCyVo+P42hDNY2lRYhsiyV7IMkmB
	 HpfhqB8+8XMSLv5XtNgGeryDIRURnKcwFgwhEih1nPqziO95t3Flt3miSmzDw86CV/JS0
	 OcCVc3S6SXD0Q4qtWqfL1Y1B9jMf81xMpdgxy34CDh22oqwKF3AslnvVMjwbrN0qClhzl
	 Z8ScwGMgmoN8MsCq1KeRdwLq7glSoAiZgNix6A2O2M6+pezLj4pF9AUosSFk1J1cF+2aZ
	 u4xXE1mfJxSunkL7UbNIk7RAexH0fjpDlUeXjAjmPG8ZCUI95lQoiAkavVCU0SoxXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=Rl7jXfKh2/UOQevan6vZPh0wmI/noFj0fqdiVb20QQA=;
	b=s50zT8dLrFgj1Q2WZaawYPaHO3qpp/wzNmSP8rHfN+o8kEiFnuCRC5Y7LbZmHQ60cgyX
	 APN39j+TIHmg0AtHBE+egnf6X1JqKfGzA9V9SD6wOp4stS9LeDYTWVSzvDCFbK7zaW3+g
	 5CesC1Me3DfTLrGYfszLix8O1jBI53yvT6Sje7mgiSOuRo3fiMgA8Ba8woDxM4yRTrc+c
	 miqMnUA3LEQD3/22tW0eLTXJxxiTrT1XC8GEdJQLGr7OMMOPiguVAU1ZD5jFTRifZJ8t2
	 b/cAeUdMCbhP7DGnV92JrM95Qh2+5KhfQHSdBDfwipsJdJwcOft2NsxIev/vaoG52ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4uvVNrq;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEB1606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 03:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4uvVNrq
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56081eabd66so52987651cf.2
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255734; x=1798860534; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rl7jXfKh2/UOQevan6vZPh0wmI/noFj0fqdiVb20QQA=;
        b=Y4uvVNrquPFHtBVB7HXpbGxbjZhhKBgPLS/wNugNpDw4OXAkV9pKYv/Bm06V+J2vuS
         NbSiXIg6y9avqjET/Yts6ytd8rtdLFHD1RFsgrXCJ73FKh2ZbGq2AJTv86rWNFKWZ4ZO
         VGOt6zv3q87WTRaQIizKR2TbxIt5xHaALyF7P3417MH1zSU6RNiKgBhL4xFsBQmvJF4C
         bfQCfA0LhsG16tvpJqezPOAS0m2ii0wOEdDMlvc7Npo2DPDJJVHAlQ5HZ3/smtxO17nz
         8gIZ4PHFU7QF1wzlzSzYDxNS0IsGXSDgxBajBKd3Py5nFjvO4JnBInx29+P4TyYn1Bio
         5vxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255734; x=1798860534;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rl7jXfKh2/UOQevan6vZPh0wmI/noFj0fqdiVb20QQA=;
        b=YDFS/bB1vjvFTRN3/moSskuDzb80GE5N2oZzLKsjEah1Lfqhm4qRdApJieuXPKY7CQ
         +xnLSu/TlVjjAdusMZABNeme+JwcTiyZvBx26WccG8sPuU/YvaMLwkdhFEudoCR2tH1G
         IGZKGzeM5xgxSZro2qv8rQ160oRAdJaTJPuIJXHXsoF/UngQTQqLJ2Y75c4srIsF1kNQ
         3kWKSncPJJwf5YwFhhEevBMd6Lskhk1yIL8Hai7TqpWjdWOq1HQ6Sz4bz5WMrNS5dKkO
         cLxjD3MkAf/xTLQPg1PejP2iIR2W2/+n8BkfX1Y/hPWkOr8Dj5dEIIGJcdGVseXlx+Us
         ST3Q==
X-Gm-Message-State: AB4q+uFB9wO1OPUF9+tXgBuw8kVUmhfwUx1tJcT02gKcra9Wgp8WyKSC
	vGR72CxFrCqonxJ6jRMjd8q1C5f0Kw/ajy4M0z1KuxUldCDBQud53e0fldrMD/OM
X-Gm-Gg: AZFdTZfoFFKr+487MGyzS/2Lnw1bdWmh0F/r9FkBr24aCnVdZt0X1Phk9rKE6MM4j8A
	aT7nzon2LnTfiUVg3S8YKyfnS6Vsg8npm+03bTVx2poGC9oEseaqPv/ziWQUu5fOCuDE2eg8SRz
	8IAzbxx/1ahIvmXlBt8ryoPNITE5QevnWk/lASEcF1FyfRu9dbbYuHspy4Wh+X89C8AjHbqNFxc
	4UXtBmtuYmaa6XkpiPHbQpF/gRwoMDv9T1ODaJNMUocNm5k7NwTAMGzB6gKCgMv1y/1rp0gM6sa
	LrLu8I4d2fJvVGfJr7F8fCpRf9evtaAN263euTynrO5/xwiboB7XL7oYMibRgNKkPPqZNZ62Dzu
	2kJaI6hVNnQTjEVHJGqakZWX2UqbYVLSthaq2ZGQ7Nmh3sax9+h8r6/XbyihRs/043ePcX2TE3j
	NxRwZCWBLncPA/fI/bbyslJdpTjoaBMn5kHgIsl6z35diQD1Ercy7ojEGeR+jUzCmwgw3bcrWtK
	OsPqNnieOSaagC5Wm++O/DC/xW0ZCkCRY+Z32gatPy6O9xULLc7NKQKKWvFCL2spfBiMU2AcB6i
	g3xi8PeUzlPQAJLH7+tSghDCBFOsQvdWtL/kjSzTNFrU6zDSkbKw6A==
X-Received: by 2002:a05:622a:4cd:b0:560:2dfc:148d with SMTP id d75a77b69052e-5608f460006mr225790301cf.20.1798255733919;
        Fri, 25 Dec 2026 19:28:53 -0800 (PST)
Received: from [127.0.0.1] ([9.234.181.158])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm175312911cf.24.2026.12.25.19.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:28:53 -0800 (PST)
Message-Id: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 03:28:48 +0000
Subject: [PATCH 0/4] Use Q_() for four messages that show a count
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
Cc: Sumit Kumar <sumitkanpur2005@gmail.com>

Four messages that show a count are marked for translation with a plain _(),
so translators can give only one form for every count. Languages with more
than two plural forms (Polish, for example) cannot get the agreement right.

Switch them to Q_():

 * add-patch: "Split into %d hunks."
 * sequencer: "This is a combination of %d commits."
 * cat-file: "remote-object-info supports at most %d objects"
 * fsmonitor--daemon: "daemon did not stop within %d seconds"

English output does not change. Tests that look at these messages (t3404,
t3418, t3701, t1006) pass.

Sumit Kumar (4):
  add-patch: use Q_() for the split hunk count
  sequencer: use Q_() for the squash combination header
  cat-file: use Q_() for the remote-object-info limit message
  fsmonitor--daemon: use Q_() for the stop timeout message

 add-patch.c                 | 4 +++-
 builtin/cat-file.c          | 5 +++--
 builtin/fsmonitor--daemon.c | 4 +++-
 sequencer.c                 | 5 +++--
 4 files changed, 12 insertions(+), 6 deletions(-)


base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2396%2FSumit-Testings%2Fadd-patch-split-plural-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2396/Sumit-Testings/add-patch-split-plural-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2396
-- 
gitgitgadget
