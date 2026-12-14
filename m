Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264869;
	b=jII6cBfY/xf/DXoNSTmZ4sR4PNS2M4GNBaoi2lETbzc0VOikaviCsKEcFX/TNkSI7V2Q
	 jzddYYKI86QSyqTQi6ZugeV+QudI2lD+TyhSH5CLrSO533YlQmPBJqrLEmJKiFI/6ysa9
	 gmORAEi0DiNJX+wGlLBGo+YFyh9YcC8SA9Ub8JgzlOTNCnd5Z7GmM+h6azxCniNBWwlrB
	 ElrsWf8kjNjk9wyxqarIiCnZXFythoFGueryfrGh1ggsbyv6edPoH6gSBTL8EDZoAFaWi
	 h7bcbGZ0AFAE6aFwgopDnLEUU9sQyWq+r8uFbQhGjzqoPfnVqFQNJdkGKLWnLrPd+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Fcc:To:
	 Cc;
	bh=OQJ2E01YVwLwbAEcg0N/fFxF0u6sUUWvrgRMLNt2hTc=;
	b=do/UZkZSmGtJxbfzahLZaADEAcsnS6hPLAZVL0SqXflH1fpkaJG3tKVn90fd0xmlHIhk
	 prwA40gnYzaeuj4/hsQNnY2tq0+WkjtpWQv84Uxl+lTxA8n+biY5p1/BwdjIT7nZtBy04
	 rk34DtbQd0/DWKFzcKZsJj7dyz87sWeTGa5JOktOAIiHAJlXCDrzyAtQgf/HcuJeVO0W9
	 A7kjWKRLs9tXn0otpcAYftNf0hXl7kjUP93Xwlh+Q8odaYNb5x2KjfWJZ60SRoLrGwUXD
	 vKA1oFRrzoembHU/gMu553KY4g2Kr9qRjl3x+IU1eAkCymezVeYehvu944C2LdwUxVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpaYtU6u;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C346606A329
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C346606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpaYtU6u
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f06ff94acfso17740675ad.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264869; x=1797869669; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OQJ2E01YVwLwbAEcg0N/fFxF0u6sUUWvrgRMLNt2hTc=;
        b=dpaYtU6utD/YdbnY9s4ju3xhGmsqb3V+7kRqbTqZT0bJV/gRRFKnL1ZJJcONzciJNv
         Npq8B6nI4ytFIy8h9EnEwwMl5iazJC0sg5jO0xPjLQ3l62vZtl+KoA6GSs68FtgxKzr9
         5wPUjQD4f+n3R+BoIIZmLSTdJrV2+C+BfNjWKK9SiWmq6KxsLFWdZIuaFp6dphFdtI5y
         6PdL+tzEYPI1Iw5oN0nGc4II9bz7N+CsExekZEg59LbfKvEttqBWc9csmtIrLBTNJRaa
         2Rk1RRKiSKaQ9UClcCqc3P2cPvp0PbYueiMd3sAdiB8j6UpwtfBt/J5SuzfXCJ6EaiLt
         47wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264869; x=1797869669;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OQJ2E01YVwLwbAEcg0N/fFxF0u6sUUWvrgRMLNt2hTc=;
        b=m2YYNhipcpDV0ygWtCAgS/C5SPoPVrMQrRkW+9ZZmb2J3cwonLiR8Ah1mN1aPiufMh
         fjD+0D00G6QAAeCqvbKab9lv2Qi9hyGVi8ibd7sKniIPQtDhqEx5MavbYts6QFSQVVT/
         FmlxX9vqIvio6P1oitCpG6aTGrvYgFlj1lpL68y+uHzDep8NBSanF3vL8unuDIsQibdB
         LgQChdJFSL4WielIj1GJ+UOdg+sBhmArQpZQcdjw4sF0HQ/XB2aofSM84Hvzct9sf9Lu
         whURA+gyYwQAdabJcITc9k+RS9kDbFj5WlX6XzglfURB/JChBva5MEQBsdhQNQmHXkBw
         gKuw==
X-Gm-Message-State: APuU4Z91oO3jkmCsntfVwyqiTcgeLu9lPJ6yqDHczUi96GlUZ37uN1Ii
	/ZHT3DApotWDYI7IuZkkwmmZAXI4Au+oefRvX9l7R1N1iwU/COSE+YVkeTw+Ow==
X-Gm-Gg: AZFdTZdO/FjIhitW3NsnTmE1C5G03O4gS3IEEkdFydNv6ZMEzPK+VJV4dA1OxG1Vvvq
	VJ0drzc5DNxB0sMgEiwXxuPGVffK732rW3HkyzK6asV9K1j1osr7k9HJVNxJ4I1QrEfQjJy6eAa
	55Rtx1c9OzFwpVNFe8c1AUsPWBE94u0lVWK/lNywVqWrZnHLiR/A0K+MZBvR3ArJVKlY9qbR+3W
	cmNrKq2JaWKz4sXVB5GosPXo/CfOwkSqyJyaQd049bSOrThlyxN8t1Etf6kkimVKf+iFfOKIokT
	w8KySTIUQpf7i4qnfYY4zcvgHwe+U+w3mXX2+CJ7/OozdaVUMSzxuGBUSR8ldbVr1L5aHykEByz
	4DJNt7jHemDfhKhYpHG2eGA7cuon8+y/ob7A5IMpf0IjV0bO5k5BkG4V2lcRENm/W5PK6A96Cj+
	p7wsPRnsHYtHi7NCzomtmzdLNsFzhWEfpAgsRSL/cMRi+ax3hIfDmF1+WDhmHG5M66ICwdZvSrC
	DqUxPpstN0066ONvDn3iRUVnioOCnZxVdZ2ubbJeuyHXlOBxffVeSl582jsCYALj5jZN9F4GHVI
	0/m6aKO63XwauvT0cCr0B7Ud8sLxosf+tKmAsbgOa5gXvQWngWVAYUZIl87WIUD8vkzOT5yN30X
	KsqOYGA==
X-Received: by 2002:a17:903:19c7:b0:2f1:8f60:3b7f with SMTP id d9443c01a7336-2f49f3891c1mr56099985ad.7.1797264868781;
        Mon, 14 Dec 2026 08:14:28 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-91.us-west-2.compute.amazonaws.com. [3.42.157.91])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d6138csm48376385ad.8.2026.12.14.08.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:28 -0800 (PST)
Message-Id: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
From: "Patrick =?UTF-8?Q?L=C3=BChne?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 16:14:24 +0000
Subject: [PATCH 0/3] commit-graph: fail instead of writing wrong parents when merging layers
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
Cc: Derrick Stolee <stolee@gmail.com>,
    Elijah Newren <newren@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <me@ttaylorr.com>,
    Patrick =?UTF-8?Q?L=C3=BChne?= <patrick@luehne.de>

When git commit-graph write --split merges layers and one of the commits in
them can’t be looked up, Git currently either aborts with a BUG() or, if
base layers are retained, silently records a wrong parent edge.

At GitHub, we’ve run into both. The wrong parent edges are particularly
problematic because later commit graph writes retain them. In some cases
that we observed, such wrong edges formed cycles, which later made git
multi-pack-index write --bitmap crash. Wrong edges that don’t form cycles
can silently cause queries such as git branch --contains to produce wrong
answers.

This series makes git commit-graph write fail cleanly in both cases.

 * Patch 1 replaces the BUG() with die() to prevent a problematic write from
   dumping core and leaving commit-graph-chain.lock behind.

 * Patch 2 adds tests that demonstrate the wrong parent edges, one for each
   code path that writes parent edges, and marks them as known breakages.

 * Patch 3 then fixes these tests by rejecting cached parent positions that
   point into the layers being rewritten.

The series is based on maint. We’re running these patches in production at
GitHub.

Patrick Lühne (3):
  commit-graph: die instead of BUG() on a missing parent
  t5324: demonstrate wrong parent edges after merging layers
  commit-graph: don’t write stale parent positions when merging layers

 commit-graph.c                | 15 +++---
 t/t5324-split-commit-graph.sh | 98 +++++++++++++++++++++++++++++++++++
 2 files changed, 107 insertions(+), 6 deletions(-)


base-commit: 03b41523c576f26ad34085378717a0c1b287470f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2361%2Fpluehne%2Fpluehne%2Fcommit-graph-fail-instead-of-writing-wrong-parents-when-merging-layers-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2361/pluehne/pluehne/commit-graph-fail-instead-of-writing-wrong-parents-when-merging-layers-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2361
-- 
gitgitgadget
