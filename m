Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497512;
	b=f8AXdHZ8BfZQnZEQkAvEvS2CGwoKw/dtdTbHyJ7i7tmiMt1f0sjx0UNx+EgqU0ZkyI+e
	 WUi638+VyWQVTD9e7dGp0ZoIN6Wj76Sd0BtgZWqE4uqj2NfxfGRDla3QYYzsTOTO25ao4
	 Ez61Rp2Mzd9Hrkpyku9zg0H/gbTMk4nAcWNhkfWKDRD2LmnSXBjCD4xSqj+k152pzpKqE
	 oO4GNuIYA5UwzFMenslxViGnhB7STz3nfYqTcUKd5cxDESCo8OCG//UG/U/fhjiwZJQWm
	 jHHGxYKonjJvHoE6+5fHgRsgzhVgmFsZxVaxF5BmBdzO+wWOiFGglJmXvalvEUYGvjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i0vHpW4OvjVTmOZZWthA1IHzcoChLH3zsemWbmAFSr0=;
	b=Z8jZyXLcGR6NzUBRnKvQ+n6rWdID0XgAK7TPgFakorNnQsNYsLb8nyexahT4Le5L+0A/
	 LgsDvP0tRv/Rab/h1CflaWpyVAge+VnoyQJbbY+CMOzEC7/4+7U5oEqzXd4sA8MOqSwA0
	 QGLnV+5bSp5XdPSUM2c4ZU74FsmptNr9BC1dN54dQmf3VenexG8C3X5rXg0Aj5yUj4cto
	 tntlU7YJilOmpujgfMNKwW5YUgZKN04/mviSfCI+YuJsAJxCjxQ3gtU6D2WVUfI8vLzH5
	 MhCDCJLU4zrDvKHcU7HT1cRaM1MfellpwGxxO8qcz0P2k4/CwFW5ds0dukxtU8nLfCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehlnKgma;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B52606A681
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 08:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B52606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehlnKgma
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so4883435e9.3
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 00:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797497508; x=1798102308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0vHpW4OvjVTmOZZWthA1IHzcoChLH3zsemWbmAFSr0=;
        b=ehlnKgmaq3rZcr8gGpPupx+ikLGGQ0ekpOny+US9IS7s584CIONBJIa6aFxrRMTNtx
         IY+ZiErQqvYgBmXWeNk71MDhLHCuvqmbmebSyzHBAAbiAHEdVYymV923rd/yJvdIV1XY
         /avzKGtCyKBw3xbW4XxXO/VKzLm+dI0rSfChPOmwMId8+CWWN14EMc/Fei2kjkftMGxd
         hc/nWQZ5COFxJ3Zfxu8/Zj6HMPXy6g1vHNmMdBnqs5Nfl0iTYq0IAKNh4Uxw8oD5pTtV
         5nmtX8yVDB/m6+OpI+JnAF2aPGuTjIOAgJFl+FNIw2/2RQ8SFNdDFohxhfxux+edrLoe
         BmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497508; x=1798102308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0vHpW4OvjVTmOZZWthA1IHzcoChLH3zsemWbmAFSr0=;
        b=byXwvqI8grQGsArQFqs8oW5JqOyDCeSwOtRWtOzndh36CJz0vYsrrkxsEKdywEWkQW
         zG0/fGwmdFnRyL1xG+X8SXjoAymwhQSkIu821QwjQFFsgChT0bnLt3VevIoNyLX9GGJm
         KpjGu4wVeQwbDpirlFsJeZKblfGuyrZdSrqb7u0F/L2QpA+XULMDZcf3ogdLtEUhvFLz
         Nyb7CpBaFezMTHw6kzeh9DWqsnS7hUSIfGfLkAlZepDw8ZJ72kP3RcTR+pZTjUkXVqcP
         RgdmD/b3rlhh966qnW0p/fBlXWY2aq2btTcd6JWYhI6kkfTXqG7wPSK6z/E9voVqZjq8
         FxHQ==
X-Gm-Message-State: AB4q+uEbC8VL7KJa/vQMFXqJmAzFyIv0ZBQBdMzmsDkIRTrTpmuQcyIm
	a+KwxzUAqq+9hA7WouyaFeO59ZJnGdVuupq44cTK1xEiZACqdNix35///lGmfNDFHn4=
X-Gm-Gg: AZFdTZcymb7/7xrnfHJTXyXcRRimTOP8yR69ykrIb4UPjDI9VzZM6gOWe4rCiVeytqR
	GI97Ix2ZPKT3UHeFqwYeCfDagUsnLlv+2VmpQ1tPNUtEnqONMaNTykG6iOeYdulfmMBFzbdAE2k
	C6OZvostQbDomBu4BRT8ADKbr1pT3QfsXO+jc4IMtShAPo3/42jW37D/XrFa2jvgJqe+lgbuCSL
	f7ujd4074m8PcZChVK/YgL1SLBp9t83ypyt1PxE/5BF1/8hX4iMDFAe4yfEaFX3gsfS9TKAV1e+
	laXQjGT1ALpeeYtsYYBhjZ+UegMaiTEjF7I8CrVzNLacWVUJ0+bqvG5PkL082lg9797ObpdPokg
	Q47NSAr/7ct/1iCrX6qZTO27VFVoajX745j8/5G3mGaX2aUc8Zmj1D/sASHwXom82ZPKQtp88bz
	BhNV88oARMhET8PaX9/6Eo+oI1z/D/jB58rIw1la7MHIFka/X5539uyRLmLVdrCqz8Wy+Z7HX8O
	crocTKIXXk7AZhyPBueCR51p/RvRaczQOYD9pSqsY8LZCTBBb+FPhj2lG+wNYwyLI0KEG+oHJ91
	U+RihSoQA1tfReNyeUfG/2M2UhAlwMB7wnt4f1ByFoxZ6tZG/+rKY0jha6C2XQCElRPueKB0iu5
	s7hhHU5rHrYp7EXmflTp1
X-Received: by 2002:a05:600c:6216:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bd9e0ceafbmr20309395e9.26.1797497507656;
        Thu, 17 Dec 2026 00:51:47 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm185082035e9.5.2026.12.17.00.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:51:47 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 1/2] fetch: test that --force clobbers a changed tag
Date: Thu, 17 Dec 2026 08:51:44 +0000
Message-ID: <6e44fba0e219609298dfbf5ba72e06bcdbef4e2e.1797497491.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797497491.git.orgads@gmail.com>
References: <cover.1797430656.git.orgads@gmail.com> <cover.1797497491.git.orgads@gmail.com>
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

Changed tags can be force-fetched with a "+" refspec or with --force,
but only the refspec was tested. The test also didn't check that the
tag was actually updated, only that fetch succeeded.

Add the --force case, and check the tag after each forced fetch.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
 t/t5516-fetch-push.sh | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/t/t5516-fetch-push.sh b/t/t5516-fetch-push.sh
index 2f46ddc9ba..0c65d24e4c 100755
--- a/t/t5516-fetch-push.sh
+++ b/t/t5516-fetch-push.sh
@@ -1160,6 +1160,12 @@ test_force_push_tag () {
 test_force_push_tag "lightweight tag" "-f"
 test_force_push_tag "annotated tag" "-f -a -m'tag message'"
 
+child1_tag_matches_testrepo () {
+	git rev-parse testTag >expect &&
+	git -C ../child1 rev-parse testTag >actual &&
+	test_cmp expect actual
+}
+
 test_force_fetch_tag () {
 	tag_type_description=$1
 	tag_args=$2
@@ -1177,7 +1183,12 @@ test_force_fetch_tag () {
 			git commit -m 'file1' &&
 			git tag $tag_args testTag &&
 			test_must_fail git -C ../child1 fetch origin tag testTag &&
-			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*'
+			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*' &&
+			child1_tag_matches_testrepo &&
+			git tag $tag_args testTag HEAD^ &&
+			test_must_fail git -C ../child1 fetch origin tag testTag &&
+			git -C ../child1 fetch --force origin tag testTag &&
+			child1_tag_matches_testrepo
 		)
 	"
 }
-- 
2.53.0

