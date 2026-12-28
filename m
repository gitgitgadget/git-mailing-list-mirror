Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454285;
	b=GGytVlemZI8hwj1hu/DXtKnPI8SltZEVdHMmxOSk/5roNB8hVpS6O3OwvIfuIMBy14ax
	 Xp0F3gp0pHbHiXlr/cysFv9EU2fK7Qj0S0zclJ9vVNBtrmeKf36vaZAR3X1GVsiGFjTsw
	 J9l/FuyMbwJ5hJywRBNyiW5grDrjM0GTg47JUQ31lwRvfMkWe+8nT52rXaGoBFcaxRIDB
	 GuDKOq3oyfx0y8R9yOWXDPGU6KHG2rZE7aYaY1O+9ebDN/UotmNImcO04Za+IBbqwz6Xu
	 QnuV/fuIVj0YmGOOYrp1k9xn4kn5jI9u3FpLFh/CB32Ok1mrVfIe9svMWqmZShyXKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jwJmyPuFdhPzVkhYhw/jWT6xqmFEapqW0vvHcBXQceY=;
	b=t+AurJW3aYNYdilEIW5T85z4yqzzSKo6PVWfmfO9u79LAgaeEw0B2vwchvYqi9LIxNjU
	 gYuiREiMOByB92981SOG1CqE75j3OtpfZYD/NQq3E0F4zj3lHhBr1UaO3tNy7L0izf2/L
	 sojviffwF3Nil8cIk832pEqOh/Hy9tfdfGNJhCe+0nvyHWtPPx3DN8gy51rTxNZzKPz9y
	 1sUpJiLjW38Fi56JLJs2o7C5eiyf3lYaximzGOij8lSGvURsnM/H0UCxSuuuhn3/XQQAF
	 QDwAejvPAC0P2b0XQr5/ungAHJJ8MoT+MHyZ9O2yz2RVOpsMiWy1qUrsae5aaTIIz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDhF47GW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E5B606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 10:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDhF47GW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so34318045e9.3
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 02:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454283; x=1799059083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwJmyPuFdhPzVkhYhw/jWT6xqmFEapqW0vvHcBXQceY=;
        b=YDhF47GWgISj1fKHhmNsrYsUMQkhNFYjHcu3KP9La4d7TXa/vWMU9CjQQkwOZlTICV
         K7koXdAWYZKqQcpiDp2rXHNnhd1iTGmqcWWbdfjHs99a2dyZcntV3yUs6FpDDZKCJ5WE
         T85Fk4woxtQSQepqLDY6RRWGawTpgttWmwSclVgBU6/DUPJv8wsi9KcRRFjAXoZL4HLo
         g8OlJt6j0sfQyknQcezvT2o5C+Dp5pcmOzb8eaR9mLyZA7Qs6uXNbGAkCJTVYCqVd8RE
         Qi3hh9P3cpHvM2FR24O7/sJp8duiluf4P6HOq9f1vF6TW4xC0Y/UIyPA4aRZ8/hnaFnD
         x4Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454283; x=1799059083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwJmyPuFdhPzVkhYhw/jWT6xqmFEapqW0vvHcBXQceY=;
        b=UVZuZwNQjGT1PeyqRz4TsGmtaFSAg4fx10wb1+jlNs+OXiBJR+1SQhHJAJCraW/KFb
         3WBa9IlrIEDXVZaZ+Le0mShYC1tpAw/ps8G8h4tLHehS1slejkuxW4HD0T6zW250C/4z
         cCAmrMcnDO+sShc9j1eBgM4hn0/lS05bVaKStZbt1h3q6PGBGChSWNW3xFH75vl4hpdS
         akwb6h/zkMyTkj7hT0ihTr27uFv16HnaMIa5dEOu7tww0jzs9tTQZUNLENEqMKa9u+HR
         FQnxtjF6UhFc0oYLVOu/2KBzVU17YHmociFW7bRd/Un+qX7v2de1Cqf/gGGm9pdjwT8n
         SBKQ==
X-Gm-Message-State: AB4q+uHbY6r4OJ1iKz/20PrzTBeVGmLMQQmxN80U91YBPdJlTIYQnT7p
	Cwb0it5nJgd8gcpA3TbfaAV/Jxw+wESQNxGvmdkqHwBTR2MJFFpleWEt71blPQP7
X-Gm-Gg: AZFdTZdca3jRLgfwbiJwdHUjE06cZBL9EBZtmfeTFey5qwZEKRVb8ibpo9diCO5+qEK
	n/aEiWd7LtVms9cBuyktqsqI92cVpyib4UvfB8uqNEpUz5lxhPXzF6vAvSDL5/zhR1vSX7STF1v
	Fz/iMtGwvddwNgpiTErS0KCh9RjzJ5GriylJlsgJ+sdpDl/706fVJlS8HxQcmmPfyAuHyqjqDJu
	7svSKkBWVyov5BZafTleKIr5hL9FEyvATsECJwGaGNECkeom7ing3N+jCUomKe3viz3euxmhL8M
	swm5S3H6UinlIzAV5GHr8l85scc6UTDotwbOhk6+dndyhNTFO/yr183MOdBmhWr/0icx2CM6i+d
	MBPie4MP0iRj3wX1FNsY+NAzswnV5Hl8jOAQj6SaZRcvxtKTyLl2eQabUsQMy8HLt1CBEBiiHwo
	mq1WaQIOtTq8hclIoPtDTRaVlH6gji0dLhylG1QvMjOu10dPS3oZ1ogd78hvtSwE8wAMBIoRIbe
	k88wnAQ3OBDZHurcXp8+jZPNK5s1khOxrWCl6HPKPpm5jKbs7iiemSuBRdrB1dVgnNPd00HVO/L
	op/F10qLR/bJYBkN9bLddTGUDSmCJnnIGL0kfknWF2sV7XUosq587IWmbDhlm9ZqAYSdhX65Zlo
	ioepyEU9wroSTojf9ZN+yjmG8rbEQ7YNwy1l3T1xwZGlpfmMubNeop/cr9gdKc2sqOjxelU5cP2
	jDtJB95vVWmqEOYnTuFYvmSJRWqDahkF5hUKSlOc05mvQZKR2x
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr298468075e9.11.1798454282947;
        Mon, 28 Dec 2026 02:38:02 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm549174075e9.2.2026.12.28.02.38.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 02:38:02 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: usmanakinyemi202@gmail.com,
	kaartic.sivaraam@gmail.com,
	Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Subject: [PATCH 0/2] blame: stop using the_repository
Date: Mon, 28 Dec 2026 11:37:49 +0100
Message-ID: <20261228103751.38465-1-okhuomonajayi54@gmail.com>
X-Mailer: git-send-email 2.56.0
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

This series removes the_repository from blame.c.

The first patch makes append_merge_parents() use get_oid_hex_algop(),
and the second patch replaces the remaining uses with the repository
each function already has.

git blame always uses the main repository, so its behavior does not
change. The blame tests (t8001, t8002 and t8003) pass.

Okhuomon Ajayi (2):
  blame: use get_oid_hex_algop() to parse MERGE_HEAD
  blame: stop using the_repository

 blame.c | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)


base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
2.56.0

