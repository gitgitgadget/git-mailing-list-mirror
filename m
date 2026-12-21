Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856498;
	b=HzifjkE6ph8Qu2SrJClVqI7B3y3ztTxtcmDKegIdjiSPXTbCHRmf46F8YfaMs6rVn9Yg
	 ubHhFx3AQzmQzVTPFzWp89AEaQegDzoTkvY2KoGSrlZtJjGEiaHX2VP3uECuP2pP9bm1z
	 OVDKHS9m7hpOKSwnx68QuptGsFrh8zIh1QkbLXCzuXGTkRwPkeSmU75bvtxZzk6sOiQV3
	 g0m9RgTTCZIUF856+rW/L/deHzv6Y2v4qoANzNfHoQJHGBF2EdMQhXam78athlF10+AEa
	 8OQoembyvtjVG8HfE78ohNCjbfr90XFDw/P7KzvfNMh1CCrRx6D58N3aW8fD3+ZIN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FrYpbv2jX6+ybOZ78HYNmaB39R5JbSKMigaQiMt6gc0=;
	b=lmlV8gQ6GIL2VNpX5bNV3lBYRYsHMcjCv0l95J0fXTkJU8nr2Yh3GpXozFx6cVSNdEUp
	 uKlUTQZMiPvHBu5thZoz49y16Nzl1rdWO4vHODNrCJgDVbnUHcoqFs1mQ2tI39bZNqjz1
	 bCYW4KfSie/CgwMKwHSgEhNffFqefQzBmza/hPL09DSyl5zMduLlqTrt9yUsuecrFrIRp
	 /D0soYAYJSkYmxQQ+KFBHJQJiWjY4FD/Vd+ldd9KtTXpqm4aQsgcfUbuJqVjEiMxRRxFb
	 iapT+3C9PKEEnUtqBeFRE8XqlmhtpT2eQ3rcPvRw4xKd+j5JRYL2sUZtewMKZ/2Ql/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0ZS/HFz6";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E951606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E951606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZS/HFz6
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so681926666b.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856497; x=1798461297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FrYpbv2jX6+ybOZ78HYNmaB39R5JbSKMigaQiMt6gc0=;
        b=0ZS/HFz6Df1wBOfyDqP9qHO6rEEUF8FDuYdED/6qYYpYxXhlJtLmcgGzR9ZSNfQFeT
         NUPb4MjB3kzd/+R0H6k7zvI2naUfIZ0FUxMzT5b/9rsrCDBrkEueLNwsByXYJRFc4ZS/
         UlXPuwpElXKXfebE7IE+2SGpaRHe3AD6j5k0eeM2R6uc2/bncnxQsFpjO4NZvL7uLB04
         h55W0QgdH4SwDVPx/GXkGuA0M5YMO2pacY8BGf4BOzTMEryk/Tm8JVO4Wc2deyFKwd3n
         whBrkw/S282qHU0ngVw5Ro00t0nA0Nzc9heMYZ704ifRgxqGkltu8Lud+vSQ1d0frrwg
         U/mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856497; x=1798461297;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FrYpbv2jX6+ybOZ78HYNmaB39R5JbSKMigaQiMt6gc0=;
        b=w6gAm6b5UbsQAduu2FD6qqbzLuPGwXb2wC0+EA02bA4zXXpha8O+xySx8aiXMR8swC
         RK4/poGvpxJgJWKl0vOe8G6O2eGfYIOQKeBcCEHSwni5nuzoiZglV+qSnNtrI+HI0LRV
         i30i8akvajM/T4Cpj5OYll4zzdss/QW/Ko2PpXcOzqgGGoAp1k0qddEM3n819ANwNESC
         i7xZpAvNBLwQt76OO85p2OGsi3o8oYTBBKYr7Sy7Kol1Skb6a+O9JpdxJJuWIczdPQf+
         hlFrO8SfvbYGQPeBnRvlwnimVOeDocA9YHhOQOy38Za3w5dXb5YtRhKlFbaGVB77dDTf
         /0XQ==
X-Forwarded-Encrypted: i=1; AL+hErEMeUR7BNOu2dLjyU7TugDft6GgP9N58adYWEVF1PRQGRlv8MI0G7xKgn1v9PG5FcZB6H0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZxfty4vN9SCv26vw4ZskR77IlpaPge6QH/spErmqeSVBWcWa+
	IqIIpl1PA9cBjK2HCnKa/B5wGeO3AtIZx4zMNxrQ5EirgQuBbTJ2zm8a
X-Gm-Gg: AZFdTZeBHdtS9wCrmobLOu+Z68+9hcXip+XvHa00TMNGhCE4/XEwjSX2HcEy8q7mJlf
	wEXRbHhU5E/EM/OzhgXUtG1RuHjYhQRAc0j7yXqDOdBYMWnOjjRfbsvw7hZYZapb7PeJvqvFQAs
	tx4yXARPhFrQrdPmAQJ00Yv5BiXJhPUz+u44Bbnv7V8liB8FBZrph6yk7mNi3GbN5ym2t9SAKya
	x5co6kQRLaZqBUO/FOcPeKOos47YUb1joQxbAuKfR5FiiomkwbuuBFS9ee9r0uJUx1k2Yb24Xum
	LkwKrnMIVkGXu3+pvNSnAIy2EFJNsKMN9ths27cYsh76mJgT60LydQJqro0QDrnaZP5vxKZ+8U1
	hTTCEbP+2mEgxjVhcLZ07GEfyrn3osisxJvwRTBo3krapyCB2enOTIbMPkVcH2c2f8sr7xd0xBB
	Ib8rFiPpbXT87emtuMBSrUXWwVCIermnIO9vwjjbJ8dpdiG04yV6qOiJw9zdtu9Dbtiu6qBE/Ed
	DnsmZn6BfdXEL6y9nXJJ5xiiL+MBlPv/mVcl1QbDxfBuIXgb2uEdzgILb2CkUFHrEpbuE5rDDhu
	Maa2j3/gh5j6U3HjvrRehfFZYJ2hSDgTEcKowTqhZL/ItdC+rOJr2Cw3jFOoo99uTreZ4qtqibF
	plcRUHlsrDeoX1dq7fg2hces=
X-Received: by 2002:a17:907:7b9d:b0:c42:2f4e:522a with SMTP id a640c23a62f3a-c599c6835ecmr417235466b.25.1797856496401;
        Mon, 21 Dec 2026 04:34:56 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm175286366b.7.2026.12.21.04.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:34:56 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] upload-pack: fix slow fetches from a shallow repository
Date: Mon, 21 Dec 2026 13:34:53 +0100
Message-ID: <20261221123453.36142-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqsdzqdi58.fsf@gitster.g>
References: <pull.2455.git.git.1792275106640.gitgitgadget@gmail.com> <pull.2455.v2.git.git.1792503631364.gitgitgadget@gmail.com> <xmqqsdzqdi58.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> Looking good.
>
> Thanks.

Thanks for the review!


Harald
