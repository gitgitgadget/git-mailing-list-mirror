Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351961;
	b=4yoxrc8EvqU92wbtkX6Ij+4b+hBwdHlbN90tatDVMBaWdxs250l9SWB0Xl3pD2tao76t
	 2lxh2167q2k+3sUYtCzLQrTGwWK9tSmDkznjHJM1lvqEA13yfUbPE8HEbjnfJ/SkL2pra
	 zKfKATRNK6sim9GZ2TQ7W++KQ2kL5XMA0kOBPW5Bohr8YAqk1BlSCOH4+CtpdMwEkIDMD
	 uhYjAZkhHBFooqVCEb8USI5G3dSMV5GCQN7Z256qWLPEH01wUpieLq6GaxezNRCaWRDTT
	 B/HityC9bXYIjjUAEw/XlGoAbASbMtTqlxZ8/38GcsTi1BSAjxpPNQiXy1MNznBUnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f7fvVpgxN7YKbSXKHAHzhaz/6ya8B56jdnEdBObCzk4=;
	b=jbrd2/oQLTiomvMemUppPy5zakKUVK7S2zD+nLCcUKsIWSefuNRy3eIDzwYWN6q2AOXg
	 Cth63o+MsW2ggbv28vAvFFWy2nhKB+6OYaV/1up3CpcI20E3gAxruefeofBPlYvM3qRsa
	 +QcNVVnNS0k+SvYiSEFv/RR9W51dFNUIlcP3lRRSrdYNnBn6NcnP1t6J8Zl4+3hAH2GdN
	 4vD2kK5iUquyMU5vKpFKQnB7qBCcDWdccUx7hrstkbtVuvsNrVG8RX4Uu3c87l/pOcUWG
	 zcWzKJePZSuXtYDJqHDQws3SWAGym0Me4WQdNRqvXwKHUT+NQnnbByMjv5TiahQ8vuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arvGWbd4;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4121606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 06:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4121606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arvGWbd4
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9248fbc20c1so38199106d6.0
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 22:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351960; x=1798956760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7fvVpgxN7YKbSXKHAHzhaz/6ya8B56jdnEdBObCzk4=;
        b=arvGWbd4dDs2bef8rcsWynNKJEE8NjyfXcjh42bk2u93brYWorit45nbNZeMs4IPGf
         y+6tELmyv5TGYn4jxgTu8cUjLHOAQxMWiGYToG9ivE+1Qo0Lz14oDmO6K0vkXLP3aqxy
         rx9Z5zyXTzI2si3aB2ZRsrJLWW3SoibxSvLADWD859RqL1RDfduTr4zMST8Zwy/V9ugN
         TIXB434K6hHgz3UqA6nPIU/MfV6fDf/NSJgS5Rl8niaXNMk2IPT/2M323zg8UNe9sbVo
         UT8Mu1jY2km7B6/sMfaLgpF/tZ1yfzjdGzeQ6v85RMHSabQYU4kIrjoZZEftbvRb1HO/
         6w6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351960; x=1798956760;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7fvVpgxN7YKbSXKHAHzhaz/6ya8B56jdnEdBObCzk4=;
        b=gAxqpzUkWA1ZLA7HjMLplXXSuiMzFBTOIkvMTeUNDhsxgMEH6Ao7RR7rI6xHvj3632
         WCuLKlXN9Xqb0CiQcK+JoWwmYGnAiGnhZYQAvw987fxS4+ODi1vRSCUuLy+0/Bc1Zc34
         uNtFKZhZCOSRO0z/oHpAIZ4/dtCRHCa+Dowt/h+S9ATnLim9TasNj93NCoRGx2TqGKvF
         r7sY+m2mX4iboqLz5QoYElcT8VSPFuV11d+FTjEBTYN0fKB27BKvLxvSvWK/SrX0t5Ak
         GBSL2bNsjXTUmbXQcgl6sCsPzb3Sz78ZGqfIAB9FGdphVKm3YRtiQkfDAjQyWmycwemX
         TLkg==
X-Gm-Message-State: AB4q+uH6yC2l0O92jS+erYnbl2ywx+bWVI65FXbvT9J87oknaoP1c3Wg
	4JkaPNZrCDitSrw2dNThQ6QI7HzvbS1KUduhQfsjCfyDtwohx9mO6N3yPAEK
X-Gm-Gg: AZFdTZdtAG+BjP1klOf5hmEXwvBQGMOgLB71YJnkEEQ1AyjsdaYXcxU8nASmLnj30Kq
	6m5AkkVVqEftUvxIXoMlzn68pLWVQWVCLC4IScoFIJdraDxC5xuj7CHykuZw1YIkU1KfBOCEJgO
	2ob3MmVHqUkru6J78115h0bPPO/VOzGrObf89o2w3CbiZOBxzixkyptWutSCw9AjLFpJ109D4qB
	5gjlUgNM8kZQRKQf2NC5t5o5ljAGotMZUiqVArkCY9RMDLZJKq5L2KKPlaDZ7aPirV508XG2LNq
	mubE+CDMWDMv7ZFohG350gU1ugnVM15zYvexOFBIzWDCSFoPgCVPGxLTH48iagM8WBlcUzcn7r3
	h98a+3unmpyZWliMYdEA2FjZBqB5BVD9kkirI0aVbZwoBsDJ230l+am4f9QgiLvkSNSA9pZbovZ
	mmdzoqzIc12F0fdvBOLR2LKOLKIeTAP3xo7e+BP6kAmcsgJw58+YEfvqnrI+96vKVK2A1Kj/mYx
	9XusB87hvRVnD3fD/XZQjiuQxjUksf+SxM9j/l3y4ttUmcA+pcyQ8HLjVDmEiwqTslDWKrpdZx4
	yrJWT4u5q4xRh/1cw3IqruhlCWiLxraigytTWuyPBDEp+PohlGUE4iwywZghE0vmLqVyvTdRQhE
	2S20XAtBRrRbtsu3h7+0DTicUm7QaGZEN9qvnLC5ClMTAaPtEbiE9QNNcBHaUvtMtLJ9nBbydTp
	ZJvbu6SmrUdIAYx6JMMtW3p3Tn/QDQ+zJQo/VkiPXJv9LGU0N+nQ==
X-Received: by 2002:a05:6214:1250:b0:917:bfa7:2598 with SMTP id 6a1803df08f44-9249fc66c9amr287205676d6.18.1798351959647;
        Sat, 26 Dec 2026 22:12:39 -0800 (PST)
Received: from Darkbattle (pool-98-116-248-70.nycmny.fios.verizon.net. [98.116.248.70])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm88958596d6.38.2026.12.26.22.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:12:39 -0800 (PST)
From: Ayman Bagabas <ayman.bagabas@gmail.com>
To: git@vger.kernel.org
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 0/2] chunk-format: stop using `the_repository`
Date: Sun, 27 Dec 2026 01:12:06 -0500
Message-ID: <20261227061213.2073-1-ayman.bagabas@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

Remove the last uses of `the_repository` and `the_hash_algo` from
chunk-format.c. All callers already have a repository, so there is no
behavior change.

Tested with t5318, t5319, t5324, t5326-t5328, t5330, t5334 and t5335
using both SHA-1 and SHA-256.

Ayman Bagabas (2):
  chunk-format: pass hash algo to read_table_of_contents()
  chunk-format: stop using `the_repository`

 chunk-format.c | 10 +++++-----
 chunk-format.h |  4 +++-
 commit-graph.c |  4 ++--
 midx-write.c   |  2 +-
 midx.c         |  2 +-
 5 files changed, 12 insertions(+), 10 deletions(-)


base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.54.0.windows.1

