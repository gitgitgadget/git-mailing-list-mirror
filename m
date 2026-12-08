Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771815;
	b=y/5jXQQ2xTdM3nDYV0uK2Vm7EHWlCXZIO+G9JnIKfejuYsaRuHFJ6FNrlbnzSmqHBNJt
	 pyWffaIAhWUwgq6J6c/NY+Mzme4BuzKl1Pfo1eCKY2toJYfsEx60TonA+VKqFT4XEVAa3
	 FLTxasRKOG1kcvR080yGp/5VgEI1nRnJ5RmBuenQjrZSAdiMp4VQRSFKtsJx/ns6RdXMI
	 DURXv/NINtpMzCd3TmL0/5AbvdK7IzJ8wGBvLqBg55r3INymIarl7SVd5de88ZQOTmiEe
	 JAsYhIkRkjUmxLNjqLleS05ty0p8fGVCORiJ7hZA/6TXu2D5UH1V9D9DnPE3nkUl0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Fcc:To:
	 Cc;
	bh=7bQPSyTVDuhObNUOL4gSWMsqrOU0+JAZGUCROPRr2/o=;
	b=ftRmfAURz1D3/ZXX2t041Hrsgi/Kpv5sXsI2zBJHOyt1BKONzYCWAy2b8N9YtbosjbtV
	 q+EbfAaXjDKXk+jNKYEG7Cf63NFfk5yqa7FqjRi/kJvB1hrEO2Zctm53bRiGO/oH39S88
	 IAs/Me5+3G0jjAXi52tzjqeAK8GppCavDh4kTccTDhFVPXnQvn7rr82we9yScXnwmdQ7N
	 Ts8MCfU8HHO6Nt+eBoSitU4XLapd5oaTG327yCt5SgKsZBAgjb7yZEGN6Y8TC2s06032j
	 701dYny4DTll8xrCyMDRIMhCCoqYZY5IayuEoLw0Ze2mYQq7iGJDrM4+7XiLUCU80+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWFl1uGJ;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA5A606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 23:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWFl1uGJ
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86288992de5so254272a34.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 15:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771814; x=1797376614; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7bQPSyTVDuhObNUOL4gSWMsqrOU0+JAZGUCROPRr2/o=;
        b=JWFl1uGJtIQrgGeAjlVKo9lf9M0ToNc6muVMgbhoRtlmkF7UG5EYdGy/h28szhqAfh
         8QM0NLpmKBE13tOQZ2EebH0nYB+2qpndGoZYD9KkixeP6N3pe3TZA2eIJME/W4iqCTUL
         coeNk9tzKw8Y71YQoL/64TvV/HLVca1HM1R5oQhNZFeEfp5cEwWuqRpftTgsVo2fHuq1
         sje+lmSKO7763vZWOe6yigeSyLed0hAQ7BBbW/9bjXpKWV9W0nVgiqrpfC4nwpigU7V1
         b4A1ZFPJwjFt3pkm3Xe0IntHPOvuZLUZLKt5kU4aW1qU6QRo45mFbBNK1frSaUEdImGG
         gL0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771814; x=1797376614;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7bQPSyTVDuhObNUOL4gSWMsqrOU0+JAZGUCROPRr2/o=;
        b=DZZWRRNKAFLPoq5/Br2Un82VqY2PHTIRwQDe7ufVMXoajib0l6vfD34tjSFCJaOlCO
         Yq7PqPyQG+jSqZ/e4eNDhXBbI+fpklqdaequmdLipCSrZELgGToEGwr6lchxNTDhRNe3
         RM4WekqTL0SylO8/3uLoQy5ckVsO+lKsSPa0SVfJQVTvG5k6s7NWLzictENBb0eZzwn1
         gqvE9vB/VzFLUK7N40F8Mm+jhT+1UBalcABdNUAI6MO4O8yY7i71brZ2dWGji+HA8cYi
         Nj4YJeGAZpD/M36ygKQoLT9bzK4fvvN04Y8HCS45qc19yk35wFwVwOkKqqprPx7VbuGh
         P0fA==
X-Gm-Message-State: APuU4Z+RjWhDu14IJ/MwNfy5MuJWPHjo1hoC8oxI6o2EG7fWi8ataJJj
	DYTSTOUPVLTiKpHFGCt8vSVY36eOJiekICPxw71L7yquwgfNqD26qal89y6u1Q==
X-Gm-Gg: AZFdTZe0ofBxFuQ7KrZMmNS5dNGANO5nNP5Ta+VTTvM4tN+VrOTIFD3OY5KJoZFaHxn
	W3q/DYDjMyNSGhuN4iLAieZ6meb+R1zlXzi0RILdS2rLKzsnsb7EEfUVl0YM+ztgZWLnJ3+AkNV
	ysq6KPPsuCahgBisnq8VNswR1KhlAUClNPtWSfs1H7cch9TvnIDsPSODsbAnEosmGvQydaIC6/M
	XAbAlmocZnErSw8uPiY2VgENmDSLUHwSVZfI1GKLAFdu4kK5ZgD9z5N+ABOLz2aDVy7966c3Ppk
	J1kioOx1fCy8E1wbUyKC4Dzndgsdv4T+HQDwxVqsM+h3r6tYe9QafrU/a7lNPvEBuc5grufVPD0
	LjJ3oxre7jOMkgyqPeTCrQKu0c7zoEigj8SmNDq+sGFzyFVuNpOiwUbAll5uiyxTY6uf8hFwa9r
	wMrofBuxcBL7+vRjxDvLjgb0Rh/vvAq1zhsAg87l7HOUjh5B1Gj/SDHr2JTp4rJgVS5Fdffpob1
	acChKzoP2rS3N+iM/HVbM8LgaiV75cdpIL2uFMSaMKj5Gmi+LmNvrpLu8UvRmRqgNLcm+Otk9Y2
	rUJMqtlFd5dQL/8CVJpKgHXJ4WjlzO1jpmI=
X-Received: by 2002:a05:6830:304e:b0:862:eaac:1738 with SMTP id 46e09a7af769-8642a29e2c9mr2733873a34.10.1796771814031;
        Tue, 08 Dec 2026 15:16:54 -0800 (PST)
Received: from [127.0.0.1] ([172.212.206.142])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm508536a34.22.2026.12.08.15.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:16:53 -0800 (PST)
Message-Id: <pull.2350.git.1796771812818.gitgitgadget@gmail.com>
From: "Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 23:16:52 +0000
Subject: [PATCH] object-name: reject trailing syntax in reflog dates
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>,
    =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

When a peel fails, get_oid_basic() can interpret a final closing brace
as the end of an earlier reflog selector. It then passes everything
after that selector's opener to the approximate date parser. As a
result, HEAD@{1}^{tag} can resolve to a commit even though the tag
peel fails. A literal tree path ending in ^{tree} can likewise be
swallowed by that date lookup.

Reject a candidate reflog date containing a closing brace before its
end. The earlier brace already terminates the selector, so the
remaining text belongs to normal revision or path syntax.

Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
---
    object-name: reject trailing syntax in reflog dates

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2350%2Ftetsuo%2Ffix%2Freflog-revision-fallback-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2350/tetsuo/fix/reflog-revision-fallback-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2350

 object-name.c              |  7 +++++++
 t/t1508-at-combinations.sh | 24 ++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/object-name.c b/object-name.c
index 4eda8c8eac..750ac2c4a2 100644
--- a/object-name.c
+++ b/object-name.c
@@ -715,6 +715,13 @@ static int get_oid_basic(struct repository *r, const char *str, int len,
 				if (!upstream_mark(str + at, len - at) &&
 				    !push_mark(str + at, len - at)) {
 					reflog_len = (len-1) - (at+2);
+					/*
+					 * A closed reflog selector must not
+					 * consume trailing revision syntax as a
+					 * date after peeling fails.
+					 */
+					if (memchr(str + at + 2, '}', reflog_len))
+						return -1;
 					len = at;
 				}
 				break;
diff --git a/t/t1508-at-combinations.sh b/t/t1508-at-combinations.sh
index 87a4286414..026bf91081 100755
--- a/t/t1508-at-combinations.sh
+++ b/t/t1508-at-combinations.sh
@@ -115,4 +115,28 @@ test_expect_success '@{0} works with empty reflog' '
 	test_cmp_rev newbranch newbranch@{0}
 '
 
+test_expect_success 'setup reflog peel and path expressions' '
+	git init peel-context &&
+	test_commit -C peel-context --no-tag base &&
+	test_commit -C peel-context --no-tag "aa tracking" "literal^{tree}" contents &&
+	test_commit -C peel-context --no-tag tip
+'
+
+test_expect_success 'failed peel is not a reflog date' '
+	(
+		cd peel-context &&
+		test_cmp_rev HEAD~ "HEAD@{1}^{/a{2}}" &&
+		test_must_fail git rev-parse --verify "HEAD@{1}^{tag}" &&
+		test_must_fail git rev-parse --verify "HEAD@{1}^{/missing{2}}" &&
+		test_must_fail git rev-parse --verify "HEAD@{1}^{/a{2}}^{tag}"
+	)
+'
+
+test_expect_success 'reflog peel followed by literal path context' '
+	(
+		cd peel-context &&
+		test_cmp_rev "HEAD~:literal^{tree}" "HEAD@{1}^{/a{2}}:literal^{tree}"
+	)
+'
+
 test_done

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
