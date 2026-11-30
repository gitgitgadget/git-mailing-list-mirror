Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058792;
	b=3PSf3NUvgMAIKYtaQuy6YQtmUZ/2HWU3OIb1pRJNew/UfFQTGYK1yxe6MKw2oQXajHbX
	 ahrmODGUC+ZVsoE7EAGhMaS0izT6rWzhIrTo9HQ0QDQ1pT5Bc7dXKlTUZWwJPyoma0shW
	 MqzilwZEwxNfcAgQ1avU11mN+JRW7y4ui1KLsGapJ4rtXS0xpMXWpBqcDO+LrqD/t2MCO
	 FbPrbFvkT/5KpfCmXD9bWe5mmstykcrik2SiuJbFAOJe/p8q57/4aFXzfcLg6/Wtlo8pi
	 9e6orCZ622Xd1DPSLumBDN5LhNPa09KUw4k9KkjVqhl3fvHHS0MCdTyYnZgKAOOJtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/HfSrKDvbrl+NTnTFlpxb3V6iJAbcYmFPwgQoKWxAmk=;
	b=sC4lrnlk+ov1MORHLIBEzCnhQ7PE++eJPAD/EOSmewFhseCtTuXL6WkyDt77NIEIIDhU
	 NOxJUSYegWJuFCNcEFqfgcnq4eLjItVfsPndDaEXxU1iuc1d7kewX6EfcxNo5Yi8Bvkpc
	 9vtQbzcN027avG6EfZlO5NhIygMXkK4n6AwMBCp8pxJMF6r7ctd7vOPPgXh6BDyH7MCk7
	 move9ytZcowy49cDUMT0syGSvkwd9U9KtlScU7EPhlk94YVt+569RzX7Hg7d2kTY5huJO
	 BwtioWQuTNx5o+hyYonef8A8q6KFBEivx2r8BstSe8/dNv5NZcuByiYCA6CNcraj8Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfbKvICW;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A13606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 17:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A13606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfbKvICW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so20269617eec.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 09:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058791; x=1796663591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/HfSrKDvbrl+NTnTFlpxb3V6iJAbcYmFPwgQoKWxAmk=;
        b=YfbKvICWB+nbAI4cP/8onz8TQlS1dBoL18NMRqqG+8TPSazTPuTN6tMF2Jhr4fAK1R
         4uhlRQ85oG7Z+jTlOy4ntSY/S5BjshzC8B/YQ81ZYaf1c8CBGRfjXEEniKXcsDTwXoup
         3lBhMSdLxMfeyzOEUtlbajoZhQ8sBJxz1RufaXi9qt7XS0PK7C6bMT02xyTCXLPncX00
         Pio55wegAoIUXUSSEH9aV2ZElPe7PLhrNKkiCtyYlwiZF5bzS+QVsxalxgMw3rBLfMRc
         pVJT21zhvZeVfuTYZPe/1ceLZ9B1veN0qfB/KU07llRLK5Cehjj5577LRxldsU/R3Aqy
         1T8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058791; x=1796663591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/HfSrKDvbrl+NTnTFlpxb3V6iJAbcYmFPwgQoKWxAmk=;
        b=k9mR1d69t2yk985vPgu6ZAdmPzvCpQ/yBMq8mIF1cc/qc3cm0YK96M3+UGBpOffYMu
         0il4mpFBP5RgnPVLkI7D0zPmAkLrrd8XmWpl0QCXTtz/btg/hdyR/XOYtKdfiYqGzi9l
         6vYTU7pNzq4/MZr6M587gJB3nKkSPTe1841zVGTg+mnLT/4kG6nLvdvkDnp0FzdNjGK9
         VmCDUJqaXmtSbHJS5vUH510R/sOctBsJdZu0coj6fydfwmCqTK8EGh0iffP+JTix6k/7
         RbF9xOx+67jqMFjprOz7dwSSduwR39PnaDsCvraPJ2m6T5RrZvdMWRWcRO2gVWIV7MtA
         E17A==
X-Forwarded-Encrypted: i=1; AL+hErHLopTZFQynbDJfde1GFSqG6digP6HkC2xjc3kPZ+yRrjiOypXjlago99EvpllqcwAUUn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z958PoHhj/lSBWFSbfreF5c8HoPER/WufVO8KakYhbD8W3jn4MB
	O4txXW5MGA2a4AWFSR1OLkNaF8zm4DaGqei967PY5tzihexlRfjEp5+goVyFD0OueUE=
X-Gm-Gg: AZFdTZeBiDhJCLmiwpb5AVU4Hsi9OJ851pb5DNKwleycIoU2Ggi+LQQnLElAMHdxZHT
	sxWPRj4nMQeudhoQiPc7FC0a9BGnKdd3HAEeOI+xW0dAwnp3RVZdtEyPyQwssb9xFQA4b8BW6Ep
	tHmZSqWJjf56ffdvsIdsQKc09aLS56+gQj9AUO+l6HWLMLpKFdW/GgcaAyjWRxRYjC8Ukkq4OMd
	9dxXDFxhr/jJ7vK0RjyTyCq5X4V/Kp3Fz1lOY3009iGeUL7uG9HChl0TYhcdzIZRBVW41zKgbTr
	i9h9MKQMdc2KDPWh90wCcJJdEkdemQ4SjMkvH344uAkYdTSg2Zd+ZwCkiTf0Q1myfK1K/q6tqRw
	r+qBJOsPENEiw9bY0WWu101NABmJhBUZf0ime2/7oOnxcmcFu5KwF39Zfw1D9D6RCzmS4P3cOn8
	cK93sRsFhwggqMYvm7NV1DfRjiZnHk45Y8zqLcwL2DsZIpTtUKo9KpteJJBDPahiGcmnkMhambr
	icdANgX9i8KM9CoYUZCX5t01bD3q44w+AF/257w2ZssMdTqOD27blmQDl6DAAcFwqckWL8pZFO1
	cIbRn781wdOZbaMUzaEUWaODH6/q0Djh2jMn2pyg5ewDbq/qAHnSue1hMXbdmUFm4kj5n8HT5S8
	VEdgJku+M7X2NMu0iD4SnFA==
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr25042875eec.41.1796058790838;
        Mon, 30 Nov 2026 09:13:10 -0800 (PST)
Received: from localhost.localdomain ([103.25.231.125])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113872578eec.24.2026.11.30.09.13.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:13:10 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: phillip.wood@dunelm.org.uk
Cc: Toon Claes <toon@iotcl.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Nikita Bobko <nikita@nbobko.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] history: refuse to rewrite branches used by other worktrees
Date: Mon, 30 Nov 2026 22:43:04 +0530
Message-ID: <20261130171304.65061-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <644b3ff8-7443-4887-9cea-b649a9382fe1@gmail.com>
References: <20261123103911.98860-1-aniketgupta3001@gmail.com> <20261127173252.7794-1-aniketgupta3001@gmail.com> <87qzg2r1wj.fsf@dev.null.iotcl.com.invalid> <644b3ff8-7443-4887-9cea-b649a9382fe1@gmail.com>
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

> I wonder if branch_used_elsewhere() would better in branch.c and based
> around register_checked_out_branch().

Good idea. I see that branch.c already tracks checkout, rebase, bisect
and --update-refs, so the gap Toon found can be closed without special
cases in history.c. Will do in v3.

> For example "git checkout" calls branch_checked_out() but I think it
> really wants to know if a branch is in use elsewhere.

Checkout goes through die_if_checked_out(), which does not see branches
that another worktree's rebase --update-refs is going to update. How
about keeping checkout out of this patch and looking at it afterwards?
