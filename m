Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326989;
	b=Zsp/pMk8Q1nh2CJCGujQjb1B86zLv5QKNJCtpXvjFF59zX7IF8/qyzHwnXEb845OfV+w
	 P+CJ5AE6qz+ANSqR9CEGEm/E8u5FOA1SeKUQam2NsTX/LvO0CG4p/RvUth4vVsGvRhT62
	 /JD2RFgB1M6B+Mp81y9vEEu7h+Cd97Eg0CrpUv8XrWh1IL6DMN8WPn/nmuoCC/dxuNxj6
	 7l9r1GWqnS7o+e5qD8I4+eitf/xJ0dBUpOan5Ly1vZ1aZTqxTDNrPFGHctbMiYEqgov9m
	 16l+w/D7j+JU0RfEbIVej0KXjiuWWLl6VEDl1jGkEGJqVVdLfjeQKw2vTWvxcK9L/+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=So4OeX+bQtHBZuXwt7zpyWhCb6W4QJHFXnKdQFAI5Es=;
	b=wVqFQrJl5dpVuVGJfNmNYFR4jKeWb2Q1rsQ7IBRrtEd5wbrDiQl1ga5O/KwxFTusF/rP
	 KNrhVxt25mYJn14ZfmIKM7HVhsQbCG2IalSmQmC6hSNlCNiiLknNlF8EpBYSWcnYYrY4v
	 VtTZ4L4+zioQtaTcrRsRUsjDSDHYO5gy8D6QRfVMNikEbEhrFb8aiqo9nD7G2M3NrEd7S
	 nLEzdjvInIbxauEQr4CeOxl7Z67vikjuLPV99e0YIwmcllQlHQbmczaaBLoNo1LSwBUj0
	 u8w5JxJGM0aEMXPNlPrzCxYtVf75LdvvE+5DaP1xjP8fc2xcQ9DU2M1MvKEL1EvNUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPJNGnb4;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370CD606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPJNGnb4
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so238527a12.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326988; x=1797931788; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=So4OeX+bQtHBZuXwt7zpyWhCb6W4QJHFXnKdQFAI5Es=;
        b=hPJNGnb4XWBFO7IIGblrbebL0UqNPNusmYizL21z1udjP0gyJUvmJyFR3L3Am2MiK8
         xKk4RQiLpmu09l3Gi3VyEbRZGl+j2iWgwIOJeixSDvtugaEfR/ulzNPmlSawfjS2OPFg
         RBv85nBe3R6XcNTtseb8Cl0fvgXMrAWd98Gifid8bgYiaVz8+wo1EcberQZ3kXCoTsPT
         LzUmkHW3wIIPNYRcER28+cm1XmZZoQqPssWHTkra+2ry1S3Y8H5XGPWyjF/gvvQ0g8MT
         48H4uvtMFD4yj4iNQmOxLMiTshpYsfv9WlZJalIfgKgLweAky4r8o3wZRfPfcR1SaG+h
         F92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326988; x=1797931788;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=So4OeX+bQtHBZuXwt7zpyWhCb6W4QJHFXnKdQFAI5Es=;
        b=T87/UTgs0heRZGCHubRIPDzHCqjmNohh0xLxOtq6Qy/D45Fhobvd24F9/L0vGHoPzE
         9RScUzzpQhpfT6AvIb/C8RAOAa1V/7Qk9iBvw8UyTapHWSaxdXR0u82OKgcJE+f9S9x6
         JcmiY1Dg5Cg5LrTKeXpt0YfwVwE+bWpzB1HPZXRLtiMWRVoxIDYdPcrGAAqnG77BWZCg
         UEtjwPuLpPWRxDQg6MZQHnqWIi6a+O2sih3hODR6+fe3ygDm+uTVZrY6KweUOYodFRFv
         aPe7kwnbFuhLZGYekWGCz8wgM/yt2qDGEsMs8E2O1SGdcnWWMdI3nZl0H9FGWkO4/AnG
         M1IQ==
X-Gm-Message-State: AB4q+uGv8AoR+oBOi1YG3acqh6ygBHaH+ItUWdEEsZWkEoO5OPMZEjgC
	Cre/Ct5rCmR+BCHPdEB0lDgcqtjq4T+agTAJ1hQbxGhgpl6hVJhRYpeX3eW41Q==
X-Gm-Gg: AZFdTZeD1eGtrDwBlAKdegLUTEZHqUwmuoXlqH0y9PloyKny9+dDOJJPVx5c31dxOdt
	SgVX5a++YNybTLd0U/A914ErD8SwQmGXa3nBhrxv3BWY2hQPtezEPtz9PYKaVRPB7J9HD523XBL
	HmbiNu2L6/bIBvThb/fWU0qJa8qbg13OIS/VKgcEU+06LBBaqxvAmzDu1YUSyqVFW+O0QkNsxjA
	aqe9qwR2rFKJSquRnGs3CqQJfGiF8P2jjdl0eqgoDqq582BtzMd/U9pFHjj1ruwkIOswEKbd/FY
	G21v5e0XAsZjq4A35k1Nas6r6xC/BXcuQK/8PUj5Czh3u3cyCF8sNX0aZt4QUkOwnEyTKsDEyi9
	8kbnVAO25yDTv7Jh+ziDHk7k9aOLO/rosZnbcSN3zbaWWA8TezfmRw6wAi4ednKGfvRZSEZ6QAM
	UEPcI6EPPC28VpVUNrT/BGTu1FW4gDPbmC4DsWmVlBjAL/iwPNOZlK0F9aQHRnE2k2nbitK1Mj5
	QiBWkyWFg/Pf3ByfoxzNpGzey5zEuf9hZ6SPvTmBrZrDuTxlUIktcSSooe843cYoMzghHZE601e
	vjM6bVUyiznVVqcnoGXgRYsRARMlzZC1WaLVkyjkIeiCZ1PEd9Pa9Q==
X-Received: by 2002:a05:6a21:ed01:b0:424:dd32:93b5 with SMTP id adf61e73a8af0-427080ed115mr1570406637.68.1797326988297;
        Tue, 15 Dec 2026 01:29:48 -0800 (PST)
Received: from [127.0.0.1] ([4.154.183.185])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1044132a12.23.2026.12.15.01.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:29:47 -0800 (PST)
Message-Id: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 09:29:45 +0000
Subject: [PATCH 0/2] diff-delta: speed up candidate match comparison in create_delta()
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
Cc: Daniel Lockyer <hi@daniellockyer.com>

This two-patch series speeds up candidate matching in create_delta() without
changing the generated deltas or packfiles (verified bit-for-bit identical
via SHA-256 of pack-objects --no-reuse-delta --threads=1 output):

 1. Skip candidates whose byte at index msize differs from src[msize], since
    they cannot beat the current best match length.
 2. Compare remaining candidates 8 bytes at a time via memcpy() into
    uint64_t, locating the first mismatching byte with __builtin_ctzll() on
    little-endian or __builtin_clzll() on big-endian (falling back to the
    byte loop otherwise).

On git.git (33,440 objects in v2.50.0..HEAD, AMD EPYC 9575F, GCC 13.3 -O2,
hyperfine 5 runs), pack-objects --no-reuse-delta --threads=1 drops from
6.137 s to 5.294 s after patch 1 (-13.7%) and 4.708 s after patch 2 (-23.3%
/ 1.30x overall).

Daniel Lockyer (2):
  diff-delta: skip candidates that cannot improve best match
  diff-delta: extend candidate matches 8 bytes at a time

 diff-delta.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 4 deletions(-)


base-commit: 2b8f67cf026274450a444a363100d33b45040298
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2367%2Fdaniellockyer%2Fperf%2Fdiff-delta-swar-match-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2367/daniellockyer/perf/diff-delta-swar-match-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2367
-- 
gitgitgadget
