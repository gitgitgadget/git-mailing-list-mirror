Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540482;
	b=wPEYGPzR6skIbqUAp37W6XlyPHPmpdL0u8GBcBA2Je9F66ZVUPog165OwD03CGnqo+sm
	 PWpKdgcLm0esAalFaZYTumskxYP2S8SQw18wGYRk0IhzNpxxLsMkGLJN8sn1qY8JmH42C
	 5HI0Pl7DekDxVxwEernbJopXzonxzZ8hN90hRselh9N2yJMVxNnwEux/GF08F1ylfRPcz
	 nYvelCyTCtiI4yWBMfrYLVkQqrEXgwjKPMMdy9a9hWtI3m4OcI6qnD8ZNSq089IKu8Lge
	 LkzWx0x21p0SFamXjfTGu38q1mtcMFlO2CzOW7hLDPzEHvS4BT1atYWvoCDzko77tgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9KzB3TNrFryBthJxhw29nMjqH4oP0QtAXGdbloHTX4Y=;
	b=zHlrRpWamQNyGcijcytgWAmPiSxpoTdwPWfk30ih55tjE4gbGhMEGm6F561LFXG5q911
	 TOyyookK3/KfwsTyAXaflAIqAVhDucci98WOXN0LqAmWbHilcWiivKY/DXDjGy4QDEVlK
	 v73bF6x5W6BALfSZXDXY2i5yz+lFEUS/BsF8e5eLiqPA6e1vGHsdZ3A1/XwDnqRKCtH4k
	 iBa6v9jAP4ejxcYEBPgdPNNFGk+WsP3pG3/oFS4ATFR9qcMIWmcPL02EI9VGQIdYNhkpZ
	 tqxLzvEyoXKv67j+nBGDyf7X4JmOP5YwO4VeTb37/I5skx1DZImazt4VhadfvcZgNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtQm0e55;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFE1606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 07:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtQm0e55
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so3757742eec.1
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 23:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540481; x=1797145281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KzB3TNrFryBthJxhw29nMjqH4oP0QtAXGdbloHTX4Y=;
        b=vtQm0e55geMwV1bbW0eqdvPO3pIWYP22ONzUCq5hxuoKUuM3lZCOZt9O/fr1wBz8Bj
         Bm3pNfwCAnQd3am6757zMGuq20Upf7SutfLu9tsLq8YMBXBnr82l2YLlnqqfJSGBd1T/
         iIJcQ4y71rIS5MQCqNCC22bEoDnpccgrAjFY5GCKOmCJPq2mN4zj1T5QDr5PT+sFJpi8
         wkk/S8EJPUc7CuHsD/GeByZ3MC2Af4zg+LoXQbwRs09hxYA+y02JsPTPZa+9BEKoqZQn
         EKK2q0KLXZsGcDW1uBt9rsPnQbrF4rla7LS3Tia7MuUE/EW153v4qR2Qi0NFUSXCSCQL
         uFMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540481; x=1797145281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KzB3TNrFryBthJxhw29nMjqH4oP0QtAXGdbloHTX4Y=;
        b=y64hXEo+PM/AQw6kHzgaOT8HmMMCyuvdDk0hsQIu8rUE7WjAPw6qj1LN/oWQLKo+06
         p8o80LmNX0n4Ec9OsZYbLKyou2seKvl1UlDnY4JYt0P1TdbqTSIjZtDhjDvZfR79INgZ
         b80Vy6uulE5x4XipClkrmSV2Ys5Ch6nNieuYAN2bwmmt7bPoOqOm2BgPMhsY1oTB47HU
         wJVqPtoB9XcumRkreWjsIf11AC8T/xjm+iecvJvI+Ew2YxjVoKqVllXxXBL//34gRnG3
         jsvsGMbVXOOr79VWVa7AjLASTmjetQfz4eVanzZ5T5BUgDA2xfCdgJiZu1FmoLc0599a
         oc+A==
X-Gm-Message-State: AB4q+uEY6ZNaaxVLW4G2wPmIyoUqYx38+dOrIPog1RdLSNy7S5vX5gAv
	e9gnxy6RgBA7Q8mx3C5Gswr3O3w0g8Fpvm/Unvo4g4M1fKjguj5fo4kzDq9BQNOj
X-Gm-Gg: AZFdTZdF3w4oLIZk2s6znj0GgwQ59DZSKCwwWwSGiho6vjmwHTwBSVBrCKHNb7snerK
	UAhuXdZLgPoyOn/HxaaTG5bwhNsPp4z5zEdR1kFY+RpZjRryaxazC996k9qVoT5ZscfBxpjWbFW
	RMELfDbFeYOzsehqu4dH4YsQ8KLyLh2kVxjH+RAg14oirNIl5GOU3ffhWcTcSNIRIXqdf9Tpu9H
	T5spaPWh4E0a2tPmQL8bN6cYlrUesqdttghDEw1GphTe6kJ6ls+uyKV13XcPVGtm7qYWy4J57T3
	lD1GE4T3a47DwSZI9q0gnp3ZijS9yr23Ck2tomoiVJCbiT5nOvOIC4H0/EcNammc1Dv7G8jKb7l
	mTLzsSu3A+M8VwwzT8eM1Y+cUqaoybNzSdDRslJK9Uy/tAI1pXCAlgcez1av59OwhAdCYMpNFBK
	iEvXzSQHDy85WX1EkkWnELVfWIlw1iEOh18wLP6znKYzh31M/Z5/T+UUSHkLYa8F9vstHqwND2l
	nliVibqTOV28mTgzOUFY6/aaKxxWjTdJC7lt0XTiynHlcDQSjFribOR7dlx61f3lXkc9swM3vRO
	rx8Leiuwp3yOY0KKV8qYeY63xytWTwOoGxDk1FvX0f4/e2b5nA==
X-Received: by 2002:a05:7300:a506:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-38752169f20mr7429808eec.37.1796540481172;
        Sat, 05 Dec 2026 23:01:21 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm41675801eec.10.2026.12.05.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:01:20 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>
Subject: [PATCH 0/3] fsmonitor: fix rename handling in the Linux listener
Date: Sun,  6 Dec 2026 12:30:42 +0530
Message-ID: <20261206070045.12607-1-agab0323@gmail.com>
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

The Linux fsmonitor listener loses track of directories in three ways.
Two of them were reported here and have not been answered yet:

 1/3 Two watches can be known under the same path for a while, and
     remove_watch() can then remove the wrong reverse entry. The daemon
     later dies in BUG("double remove of watch"). I ran into this
     because the "move_directory_up" cases of t7527 fail on my machine,
     which writes core files into the current directory: the failure
     is the daemon's core file showing up as an untracked file.

 2/3 Directories below a renamed directory keep their old paths, so
     changes in them are missed. Erik reported this in October [1].

 3/3 A directory moved into the worktree from outside is not watched
     itself, so changes to files directly in it are missed. John
     reported this in November [2].

None of these are regressions in 2.98: the listener has behaved like
this since it was added in 2.55. I could only run the tests on Linux.

[1] https://lore.kernel.org/git/as4z1SskiPyrSKIa@vader/
[2] https://lore.kernel.org/git/CAG_kaUYEjQhiPMatcPXr00q3oO77BM2Mu7KUZyP0aSGGwKTsJA@mail.gmail.com/

Abhishek Agarwal (3):
  fsmonitor: remove the right reverse entry of a watch on Linux
  fsmonitor: keep watch paths below a renamed directory up to date
  fsmonitor: watch directories moved into the worktree on Linux

 compat/fsmonitor/fsm-listen-linux.c | 119 ++++++++++++++++++++++------
 t/t7527-builtin-fsmonitor.sh        |  94 ++++++++++++++++++++++
 2 files changed, 188 insertions(+), 25 deletions(-)


base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
2.56.0

