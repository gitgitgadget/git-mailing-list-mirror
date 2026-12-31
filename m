Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705512;
	b=A6K4Q97zdQDxWSfEWfCckAlTz5bzMDtedH4fcteKvydGDstQSgqTdNDgZs5/CvLXYuDd
	 WqI104hTiImU6ZeR6nBFhV3Py7hA4Vo7Pne895QX7Mo1k0ZFK9h4G+DjnhWRdHBmsiixz
	 BuwrxqKi+3/5fv94q58hItGFYoJhkXjyRdJXbIgm5d0UrnPyBTJ3Bld1K23bJdbxe1nGV
	 NKlWhwc2Y8+Yl5v0GpJ9vWT28+jk9TPv9AEgQlzXGXpIE8DzkGy7HVVS8r5WWJQqUNTLu
	 DaXOauDPmbDD43QoiEhvSLSk8w7TmsCEOKBcSBCyxvPVX3iUBX8YCRbKrSBTyg6ZC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AyHTppoHrqr2CrwZbPnPwAFkxhR22PWQZMRCqVvDtfs=;
	b=5Qf55JERZOt0G4KK85G924nKeAaPq6mRwxDolDt98k+2PMnm63H8nvRUT9cWFkn4wkwB
	 LDkAi0F8P70LyhDmebdFvwXc9/xfm2ihai5Y44xs6i5uV8DdB6K2hAcM+pugYjt9AHQHv
	 Ep+UqyC/g5Q+5PnF95ARw+AYJXThJeE2mxI0jPo+wJLk4c+jO4qAx+BJBbh5bBmOEvPor
	 WlhiL6iZomOFnUyWzXY5QU6E8T+TLwbp5yRcYO16e+TYQj0dUFIzyi3b+AsUNUQqr9nf4
	 ydWPOe0BXYMMqmiyeC0B1ANlGhD0AiKzZjQdUygUjmTHBNmb1FOWUiBmofO8qbCcFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H01EGPCi;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3C8606A687
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 08:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3C8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H01EGPCi
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f23caebb97so5250604b3a.3
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 00:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798705511; x=1799310311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AyHTppoHrqr2CrwZbPnPwAFkxhR22PWQZMRCqVvDtfs=;
        b=H01EGPCinzEH37UgH6DlyQl1B395nBdTaPCIPNshX+kw4b0aHLtoIwngSp0f888+T0
         bM9PKU644WBFbMozlZUnuPRMgfV8Tlenc927axOpB6d5snVY6r+uV/vqeKQA3MGGIYyK
         Egdf34gg99WZ0QVQ4irOWR6fYSBGAq2wa/6aWVGMxJJZb+e2GzcFfbq3HXSnGCZbhaXz
         1HZhdgpMliozwvFbSrInBlpjDApCF94WSHdEUmnUEgFC2xxJRKzmRYizlLG7p/hRjBzP
         rsFHB1Ec8vq6gh830DQjYU/xuZiE55j6LBCQ0l2P6Gkc89LoXftrj4Xz8W3qPOoDVvyO
         6Lnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798705511; x=1799310311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AyHTppoHrqr2CrwZbPnPwAFkxhR22PWQZMRCqVvDtfs=;
        b=AzwDPPLTTxIfW+v+OPD4iQgioBGOgUBy+RiuCiW5IumFfWHLbfGlc68L0TZMX10RxC
         R5Utbb/KvRODeg5U+dH9PuykksYRzcVNOxEdd52UAAjcDOLO5l0SsomJCcznjVGCVHz7
         Ng6p96DD3OlqtHQcmrJlniTJEVemuSseWjOmbZJnX9qzDum9AcjeOaiDwGzdQ76x+zWs
         BwUJQQ8v+xzbOHU+jxNxf+QCKNmGj6+PTKKCgp/XGkX/DrNhARJAJW1AbtUh8e2WHn0i
         CPBjqD2spdykZyJ80yBv9uyrX1OWqfExVjXuSLJRUmN/KA+VzVvaNWvy/DtFKqo032DE
         o2/A==
X-Gm-Message-State: AB4q+uFwA6hqTaxLfvCkw3RMUSv8srRMsq1C9LH6cCbcemTOKRUF5Z96
	OEsl83l6gAxOW6ClpIC9v9TqSKxATQOnR+vPxgnfYl78GNv9cBsa7qLXX9eBk6mp
X-Gm-Gg: AZFdTZe+ChwoilpaEG/QdjB9K5hmkOqMVexlUBJ4YrnSyTxW+3B0Y/Vj+Z5GwoB3lZH
	z9Z/AsPOaSnQwTdwMGV7c2fmmTLu72zD4fB6jkqM9paLQrbnxDO4usVHxkl4e9v1W8sVLlz2qNi
	3o44wmtiFipSc6NYFMfVyQGhkTo0fzSCR12q98M0PPE6+NsIMTRj/ozo/CInt+l4wdqCOTqXwHG
	5O4tRfaXNNoam/YflG8vFYBLnZe85o8g/WifGTs7AeqPTMUb7mCh/K6JmhD/0UzzEfJEr+2zl+n
	gCgNW4JO56jDPjggUoeI8r3dAIJ7GTKAIKBhvnXj6piJTm2oNeIPv2LAwFxpWLQ8nr0bYEIp5An
	58iVM+bnxmu9lhSFBXT7mt4o2Ov0JjvYshm96n2mqij3RG7Icwa66c3j8bYsncmvoNAPZAE4JtU
	BKSsGLzmzQ2yzPpNJQSeQpgsmksqeRU85KqqtnkAKBPw9/yM1KFVBMnLNSzww8PF4YhJ3i3ljSb
	SMZ6xozH3PdgGa4elnE8WuJTNrRdZrzWojD7t2fXS8IKxpff5WhtUsVgBKu02uEpOgNDZ37Wfgf
	TUJ26jG9QLB8nICYNq8NxoZnYZxAsVRZg1B66XR5mAWykPbmuhXrazolHlcHX4bJ1N4tJBroeBu
	PgT7FX0l9Mbe4K1CM4sfYmOinr1VS4OLWjcR70wU8FxOYpOcXMXX2
X-Received: by 2002:a17:90b:4a47:b0:3bb:f479:e26c with SMTP id 98e67ed59e1d1-3bbf479e358mr19923016a91.61.1798705511502;
        Thu, 31 Dec 2026 00:25:11 -0800 (PST)
Received: from VAISHNAVI.bbrouter ([45.118.158.62])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm30770183a91.4.2026.12.31.00.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:25:11 -0800 (PST)
From: Vaishnavi Jha <vaishnavijha006@gmail.com>
To: git@vger.kernel.org
Cc: vaishnavijha006@gmail.com
Subject: [GSoC PATCH] t3400: avoid suppressing git's exit code
Date: Thu, 31 Dec 2026 08:24:29 +0000
Message-ID: <20261231082429.30683-1-vaishnavijha006@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In a pipeline, only the exit code of grep is checked, so the test
could pass even if git log crashed. Save git's output in a file
named actual first, so that a failure of git log is noticed.

Signed-off-by: Vaishnavi Jha <vaishnavijha006@gmail.com>
---
 t/t3400-rebase.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/t/t3400-rebase.sh b/t/t3400-rebase.sh
index 0e7ef33eb1..f61784a293 100755
--- a/t/t3400-rebase.sh
+++ b/t/t3400-rebase.sh
@@ -81,8 +81,8 @@ test_expect_success 'the rebase operation should not have destroyed author infor
 '
 
 test_expect_success 'the rebase operation should not have destroyed author information (2)' "
-	git log -1 |
-	grep 'Author: $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL>'
+	git log -1 >actual &&
+	test_grep 'Author: $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL>' actual
 "
 
 test_expect_success 'HEAD was detached during rebase' '
-- 
2.53.0

