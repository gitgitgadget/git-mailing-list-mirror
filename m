Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645582;
	b=eBZnSPu4UgTF0Aei1vQjVXQ0eHauTdnIZfK/2p2v82rvTq7U1ZGu9LC+xMkR0L8HuyJa
	 qXF1M5/kksk/3/KzuBSXtNgBPyavKkcNSLeGJedzepN21YLCpgRomWxwbiT8YPbUT+s64
	 KH494E7JM6pjJgFmr6oK+t/ELunmvTdzK88bJEQEcVLAWburI4YaOK23jf2DOdm3joMS+
	 DHiRdugDf+sD5bri1inQdgoLB+tuwEk+7qwPm0Kzc7igNnzREHtb3zwCvAEJdzHOhrqN3
	 ki8KZAMZcFTzVKfxY4rEER3GfhjeOCNLdJh3qolcKjsDFUiHpN2BbGRvQEa3Irm/HQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=uKILEPb9njYdfvatfd2woU/rRjgLvDmen+RbF67YWM8=;
	b=frfC/Hy5wMsA/fT6ogBf3v1zMcd3pOkJt2jUIn8BtvIeq3aNZ3Os7WKHS/5iBO2SXIIV
	 FMcfdeuEs35wbjqVwt0Xc+nhliqAxXthpG675fYKOI+3hmToalr9+8xTcaxTi98XwRe9A
	 OKJW1WPAgM88zKUO/4Zsdp5j+aECKwxDHUqBKt6KJb9OGkuZRtRodOPXpsx58AlfE1Y3i
	 hfRqRaFHe/WA4WcSjZtxUtgZC0aAv/TMAxsJVR7HVc9tG0LbOEnZFbeAYL3YbIwbE7oZ2
	 BdyevEWf11mG7ZJGAiz4RTtFMHmsGlj0T2JLTb5YHc/5yxm/qf2q6EPiAJFXjRrQs4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbUG6ey9;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692B3606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 15:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbUG6ey9
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56073bddeb9so77657741cf.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 07:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645581; x=1799250381; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uKILEPb9njYdfvatfd2woU/rRjgLvDmen+RbF67YWM8=;
        b=wbUG6ey91tawxDPwb8FEkwfUMK4UxrCWDVBIsnJ3BiX+Wv8Qg/aE+3eVa6U+Ix2Ov8
         Uhu3a21V22J67BzsCy1p0Ke4p2R8yimN/vGoaZVdxwjw5P6V8fyn73vJ7RkSBdV3izT4
         i5Hk8p5Wk+QNTkoYhYSX8yohAB7ba5aWVG+zHdazXwu32HRECMnkI5eeP8hJp2JLwlcy
         T821NguWpvJeUtZkmHFiZMatMJZRaIxBOiNs+P4un2xW3uP1FDnPo2uDS0OzFb33xRUL
         Tip48Y0WuOQl9JibBiT91LkmP7CzMBJUA3KdHPtwFr+b2V1RoGWqJkhXeHQfJE8W0/4G
         1aeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645581; x=1799250381;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uKILEPb9njYdfvatfd2woU/rRjgLvDmen+RbF67YWM8=;
        b=mEcIgfYzoDllowfmjINxj4OypO8p3bc2EQj3LGCztiepH//GWmt/kWpEGExUbyoR6x
         Ms+qL5uN2z2A5gRDE94T0S7QhnDefYOZUpJDDQgnvsIYCGajS1GtjJK5jhKp2HqlMJ03
         gih4H98X33KCNwyl4DDlG41bofH6d7tl+dy2ltGzA2UNMUk5I9Rrz8r0sFZpJZ65gcF6
         3QFLBK7p8e0hXb5Z+EUVII/ccYigpTcdXPYhHl50ce3Ms94MbxjK/q4kGRCtmyldRvIO
         sXpdPyxTHo218ln0UFSWs+Evss6bmnKEcbL+ejw8gRc1k+4jtQMXPYGYSJ/iL3yVarh6
         z/oQ==
X-Gm-Message-State: AB4q+uG1Hcf/1T4zqa56l7dnos9pjhpxhSEBXDavtA65UdiCQ1FNQiYE
	vXIyd2EooyM1OIkg3m7q6Aq0krjc+yHBhPY7GjYJqBpFWIdQ2VOxYY2Jzpx0X+go
X-Gm-Gg: AZFdTZfRl4fyMxJyaOfpRte4P2WUiHsLUdE1L0JwOKfpcabLEIyCytf/4QadpEc5Fqw
	0yiqWwd504HtqeT0TyFDHtytB5bKafdvlkhWZZUchzJKXw9igBRy2JOPqfZJEojTaE8pEq14M2M
	LsA5R2UMoXMpj/kqhl8d/4W+ot1foaZFU1QzHFVgweo3vmygry549bgM0VDUXTgbYly2PG0b9e+
	DeBCBPK277fy8HryvhiGmWQgGoXCTF7VfNNKsfgmfFceRzhsQtfQYZZyhFaHJyvVLxweb3LoEQc
	b9Xy8zayZtFZWJTlLnBeCfTR0QCC+ss2J62gm8gEgz0Y+kI2bJMmKufG6r4O14YXDa5I4VFVXov
	0BQNhAocxinw9RVZ/7BgigLZy61uS+NI41uFTB7H38ff9ZsPqRj+rRycYR8qxQJZ8xyqQcXooib
	Wr8SXx7cwQLJcexRuO9Ge/HEo5fetXGtZi020uTmoD0yNNS/9sxtCeRo/VkXcTyF8+eYUZsxW7Y
	buOLi5Re+slzP2TRrxTBecx8qyXk9spynLBRSFP9zwdA07f4hmP6sfhznoIidR04U6ziopfYuuf
	Pcjoft+Np7Dg4uhWabuF7Zgxdbfmj3PBgwNBvDN19BIl9qeXQxhjhWFqTZLqxEFt3Ve3lm+UZYq
	Gs1x5rFRVHNt1sB4KkhURLKg=
X-Received: by 2002:a05:6214:4106:b0:924:859a:3b59 with SMTP id 6a1803df08f44-9249fe03fabmr457865376d6.20.1798645581249;
        Wed, 30 Dec 2026 07:46:21 -0800 (PST)
Received: from [127.0.0.1] (ec2-18-233-87-154.compute-1.amazonaws.com. [18.233.87.154])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm148322946d6.7.2026.12.30.07.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:46:20 -0800 (PST)
Message-Id: <pull.2537.git.git.1798645580366.gitgitgadget@gmail.com>
From: "Anton Kesy via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 15:46:20 +0000
Subject: [PATCH] midx: do not close the file descriptor twice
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
Cc: Patrick Steinhardt <ps@pks.im>,
    Anton Kesy <anton.kesy@intel.com>,
    Anton Kesy <anton@kesy.de>

From: Anton Kesy <anton@kesy.de>

Since 6c7ff7cf7f (multi-pack-index: close file descriptor after mmap,
2020-04-24), load_multi_pack_index_one() closes the descriptor as soon
as the file is mapped. If the hash version or the table of contents
turns out to be wrong after that, we jump to cleanup_fail, which closes
the same descriptor again. The second close() fails with EBADF, or
closes an unrelated file if the number has been reused by then.

Set fd to -1 after closing it, so that cleanup_fail skips it.

Signed-off-by: Anton Kesy <anton@kesy.de>
---
    midx: do not close the file descriptor twice

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2537%2Fantonkesy%2Fmidx-double-close-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2537/antonkesy/midx-double-close-v1
Pull-Request: https://github.com/git/git/pull/2537

 midx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/midx.c b/midx.c
index 6d1c548e3d..194ab47487 100644
--- a/midx.c
+++ b/midx.c
@@ -137,6 +137,7 @@ static struct multi_pack_index *load_multi_pack_index_one(struct odb_source_pack
 
 	midx_map = xmmap(NULL, midx_size, PROT_READ, MAP_PRIVATE, fd, 0);
 	close(fd);
+	fd = -1;
 
 	CALLOC_ARRAY(m, 1);
 	m->data = midx_map;

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
