Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810585;
	b=HZXXUt1rGLDKlL0Ukm6abukRaSQSy3ZCpXGrRN36vh9xezeWtIJTTbeJeu7XpriQOA78
	 GJmkC9ryyh1Y3y8xkN6LNv//AncPrJFPH+M9BMk7pRUFCDtQyc4BcfJ8iqFVy05vbpw+J
	 4AypxRO5t5lboBb5QOAAdu20H2tO9elwRT3S/MRf33MZ66CgPSPFEJKdOBZYmK6o53iA6
	 nIw80Ca+erUSSQ4jL3GaGvoqPbgnkPxhOpa0DynULjNLdyXUDRWEHYOH6dss99bvsuXQZ
	 7J7OpCE+RWK+d5QJPvqpYVwrIlioY1faKAyo4ttgsK+nXoGkPdqUNj9FUblPqKg3bhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=pAi1HqT04Zh6sVR2J4rrqBJNhoTECb7bfEWj+xIPmLM=;
	b=MyQHzscyPh3DmzohqmMQ1rS+/Grzx4mDJOlYXztHXk8rlzJcPJ8tJPpX7a9Uoazt+xUz
	 x6CNXzkCWdRs42MEJ5W1tKRV/ZOtSabPC4Nf8gVN/EML+C0GefceVNBVS2/kvKyR/9D/M
	 RuCwrhZd8D3yLD4jx0IUgDH67Xl5lAsPOSL1fFVr0hwSbEVhMnErTiIOs/39t0M5SWd7z
	 VyUQcIlcHfxzPQmKAGWJq5j2jUzYX5JM3aGkylm7n2Lsj60tMXYGULQ4164SBEiaytHct
	 SJ/TMzskGnHvZZtpGr9K+giJYPot7xVjOAgthmYsfpqu0zwsMCHsYLA9LzpIBcoP14Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ3la68z;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0106B606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 10:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0106B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ3la68z
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-847ac7ccd85so446447a34.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 02:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810584; x=1797415384; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pAi1HqT04Zh6sVR2J4rrqBJNhoTECb7bfEWj+xIPmLM=;
        b=fJ3la68z/aaHdg9gxsc5Bi9c28eMskdccf3Z7GtwGwSxSreD9JRkMkuqWkc6whLzFz
         JbR5udiGf9yfGTTwaiAq7OJLBDcMsdOhzg7/T3lNp8j5fwXv74ikKnfnfEZy1EzJebKy
         x2lLORqf/KHu9IeIwMtup44Ptd0FMgWXF/3XI0xg12lw0ocQyEPVrEcszguMX3c+BpJg
         O1v93v9JPmWItmBF/FEoldhl8hCCUmJx+o+SS8ecyIH519iLEnYsBZVBYP7bGOfeIjDW
         eECeCAfCJ4kf/hFqpfclJ5g7/HeyxDF3gl2JxIU4aw1ktdb7feSzwmUfrSCWRMShh51f
         uItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810584; x=1797415384;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pAi1HqT04Zh6sVR2J4rrqBJNhoTECb7bfEWj+xIPmLM=;
        b=NI0l/zUrS911tof0nZdGhn/DQXcIk/KyJ+3MGO45LKcu3XgbCTIxIrH/oROR6qS8Tv
         f1U4OThVw787GmNxI09wJJJl09Coeyh3ZKGSwG9bWVx7tUMC7Wqo2DuAsymVp3wMKrOa
         cXncvNPHivXXazd1fzGSJUzUQ3EiRjeJVPHN1KqDI5/qfOq3bJMbvcHUUylYQOylJAfV
         avUuNNlSz+PqqPT7ZYGuzox/E88ORigP6vBWFJxVStvcsiXu1xLR0bLzBL4AyDvF6W9e
         qUm5p6szvLyi/gRC8zvcQW8rH5Qw0eYTQCPfDhF5oQ+BxbShuWfWLaamwsAJCpLIpSZ1
         yhiA==
X-Gm-Message-State: APuU4Z9K6of3Ek7fWpd8rEsaRuNHby6skJOwTEVx8tKeQFiSsnAm8yMB
	xRWNwHnYH3XjigRxBO0BAkKzGAv1aCiIaD9/VSGOMsCu3Mz/DS+UWBzSqGn6XA==
X-Gm-Gg: AZFdTZeAlmVg4Em6CbL2ofI+G0HtMgbvYx2Ce+0y/6y2keh5yC2RScDQ/5ji2CMmjij
	JqwTBzWKzd24eNgqbC6uOUKJA8DPcrzDan3xRDvw7ObChq+XVB8YR4VhTrVROjAaVg7rVlQOyGt
	gjpcc6dW1rCBsRV4Nw8tJZo9Rd7Ze73yH57Ederr2fA3Y2O2kwWJlmpydnGoNCbviyThX7g1WMz
	coEoGPt1M8jrwoj4tthCRlsEEfkiE2ygicbsc6f9DT1vtuXs2yfscxUQxYga+jLLxKSSidhW0mk
	sAqAaXezGSpE5a5IXSEcNQcCWNAo5RGes0o29haQ2+70aSj6AvOwXfk3GHPSsYynbapIBVsfhwW
	kGUUYOd6ohdJqb6rd6rG4QcC4ba1t+5dQQuqCd5eb7N8rM4ClEZoPYfP1pG2oCknr30pi+a/Ko0
	iYDYGtkFHGaybyd09ulOW5R8BvcO9GTBWTYA+Ligz9OROp3/ChLxvBzmFK7eCg4X+hfeDWoqaxU
	nAmyDRdqE1J056xWnVkLlKg07ZgBEfZ5by2iD6KpckRla6FXXjP75lnazhcXaVH4AOVjxXVaYHQ
	YoB40A/luwiIAnXkM761sqTZDWRRc8VoG3jJoQY9ZqXdQVnBS1i7GR0=
X-Received: by 2002:a05:6830:4106:b0:862:ba3a:f064 with SMTP id 46e09a7af769-8643be85dc2mr1870774a34.0.1796810583771;
        Wed, 09 Dec 2026 02:03:03 -0800 (PST)
Received: from [127.0.0.1] ([135.232.216.86])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d965b9asm1757883a34.14.2026.12.09.02.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:03:03 -0800 (PST)
Message-Id: <pull.2513.git.git.1796810581.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 10:02:59 +0000
Subject: [PATCH 0/2] ci: make Ubuntu container dependency setup reliable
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
Cc: Alessio Attilio <attilio.alessio@protonmail.com>

Ubuntu rolling containers use HTTP apt sources that the GitHub runner
network cannot reach, and their minimal images need the runner CA bundle for
HTTPS. Switch Ubuntu apt sources to HTTPS and mount the CA bundle as a
separate read-only file.

Retry transient apt archive fetch failures and use the canonical Git LFS
release URL so dependency setup can complete reliably.

Alessio Attilio (2):
  tree-walk: preserve large entry path lengths
  ci: restore reliable Ubuntu dependency setup

 .github/workflows/main.yml      | 19 ++++++++++++++-
 Documentation/gitdatamodel.adoc |  7 +++++-
 builtin/grep.c                  |  6 ++---
 ci/install-dependencies.sh      | 25 ++++++++++++++++----
 fsck.c                          |  4 ++--
 tree-diff.c                     |  2 +-
 tree-walk.c                     | 42 ++++++++++++++++++---------------
 tree-walk.h                     |  4 ++--
 tree.c                          |  2 +-
 9 files changed, 77 insertions(+), 34 deletions(-)


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2513%2Faattilio%2Ftopic%2Fubuntu-apt-ci-fixes-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2513/aattilio/topic/ubuntu-apt-ci-fixes-v1
Pull-Request: https://github.com/git/git/pull/2513
-- 
gitgitgadget
