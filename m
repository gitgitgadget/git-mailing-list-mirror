Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261539;
	b=QlmY9fw9oTq9CTNHQ/6ne95GCvM/zcDh2B9IR0RmhlNBK44+wuyPiZD4JSKMztZExFoM
	 jb/F/sAAtSrgW1+GDWOrY+s2O0BkdGARZ/g3sFyqPNy7OFMSO+kbRu7jzQbvXMcrsNMEj
	 Gga1LWU1pthl+dFwmiwf3AqDYw5cDQRZF4QoXZchupuLrW8gy4BrJLrjrYPhxcycMtxPe
	 O5yELzixrTHKiew3sh8vwc9BFIc+FwK6lWJwPbqy3soBbr27E429TDcCXOSBVERDrb4DV
	 DRob/djuiG7wK4Ho+Hou4qG0duoc6c1bkWDHJxGqZbGaxbwaTAgwySUJH4jA1YHqE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gtF1LOy9CyzZKeHn3qsKAltWWU9VMlHT2bqvnIY6LHI=;
	b=coYnM8ykI73TVbvlExjUcqZwxekwamXnmctQMV5j/G1srVz92NSyehpkyoBsG75zrHqU
	 oBwCcWv1/woKT7FoVd5gJgnhKk8gJMaXpUm0yp75spTVUjtYSwPcBGZABfRly9fFUn1gq
	 vJa6PP974PCI9ntPBUNDf7mmmN1SuyKD7QDDiewLcHFce7WoaxusBw/zaOcXJeVxmHuVF
	 aCJAuIhg4DcdFIIw8aSnID2wb2k5riXY5Bbt0eSsrzACukVd+5S0VljLTFUt5u3T76/u7
	 6p10T0CdyX1YvTqvAa6CBpFc2vvc5lrHd0Mut3pso/ObMxrFoDF3tTXMN+SDVhhjCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzRzIh+s;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E288B606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 05:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E288B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzRzIh+s
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so1727354a91.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261538; x=1798866338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtF1LOy9CyzZKeHn3qsKAltWWU9VMlHT2bqvnIY6LHI=;
        b=mzRzIh+sBv6XXd/95q1+SQZyPEd4wbBxJatC/iJqDIjmyKcRNbAmOyJYTZFVjoDW7B
         aR72IolEovNDu56M2u9tdhKepFUDH7I7NrGgj6Hn7ph+B2JzARF+ZYcLwz7waWG+kXbz
         OGhyTfS8y/7vqs7nRbM4l/sUbOfH94DvBARZGxbhoBReBv4+3+j5yfYCM6vq24Cw+a34
         unYhr73hZnKNOHdyVN3/SsFDwiHgxdENTKwOSDXD92ZmLsS3EkCZN/CQFIVbbCn/hmTr
         M9IKrSHa+Wuc0vpY71svprSp4qV7F5y+qs9h/VGZqS1g2SDjCN2J3LEPub2OqjbTpfRR
         EqPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261538; x=1798866338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtF1LOy9CyzZKeHn3qsKAltWWU9VMlHT2bqvnIY6LHI=;
        b=zTd4BNFJdYV9VJvMy5nLi+5KYhDcK8WONfjh5OxMKq/R07aGesJQP8YsH0W1Zbu16L
         wTQlHWiUTFN3tbAUdytlUbr4ghCGrTjWFxKonLxeoKGhczh1Z8k6HZ6Xf/ELzFffX0WV
         RoxINJudCOAIRDxHcXVScs863BV5H0KjsB8+KoSMKrY59tCrGLaG0DTksdglpqBmTG1w
         yv2hHt/8rhJQE16TV6GUUD5BiL+jNLXK+Ra+guwRhW+8uFusLdwIBIGw0/Rrz5sdgU72
         3ZPHHW0Clj2PF0E2z06t8FyID3O1j1b0AcEVg+uxC2y/hj5hVoCMsI/5Bpi+tw/SG8RI
         OCVw==
X-Gm-Message-State: AB4q+uGxkzzoRa7e8ZPIBS4EUdkWXamKEm+4oG0wYnYVMkmUOhDlUnSv
	2Yak00rk0+aUQZiW674ICgLMJPNKCTH3uT0zsrTRHn/WW6pq7EMqy7Rk
X-Gm-Gg: AZFdTZflJ8tNWZWkzhuvQc3nXX3eUF2RiTxUk8S3e3q3kcZP04hQJB3sfhv6ZOl5qPf
	VyIYnnJb3Y2z6QJX3NSM800Y9nwnN4BOi7EJ6mAMn6iZeRSDbHG1GwgzAoLc2HHrihtdeSLotZK
	PIyzaXf59n1xReE6CNu+l9TfmxPVwz+NAU/qlZUrw23exmeVc1YkDHSawh8yWo2AUpvlw6+v8sz
	rdIRNBs+QJBACa3eg3P/+iF+k3ZtAJ5Pqe/JQ6LccmLSJkP5Pf0oCLtts6bbQk6prYZVaXcZnBn
	jRK8G0pz6GsL6pImcTZLNj+268D2E0YeYv5za3TzUc6UDtCk4ffmo/+0b0acwOWxEUBRBp4/zCX
	5oog21CaOj4zCpYlUcciJ8INV8LhSWoxPzKIBbiAcd2/vuz/OPsKH7N4FlhSU3xVKB0/YrbcYwC
	jS2YpGiGcmUU9Y6l2c+ocpquyc/an8gPxjG3sVgP2fgjz3E5raFMp69+O6NRp4ftGuIBB5ah/Iy
	ilPZ27amiebv8iL875srviN6a3tuL7vlKakrEo2gm4GuVD+fWSn123iOA6kz0bQ3NRjm7CGgsl2
	mJjw39FszthaQAia130sWzoU8WCxj/XQ8tGgASNc1sw5wvJ6LA==
X-Received: by 2002:a17:90b:2641:b0:3bb:8bdf:e30c with SMTP id 98e67ed59e1d1-3bbbb48d88emr11726574a91.14.1798261538182;
        Fri, 25 Dec 2026 21:05:38 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm7810427a91.3.2026.12.25.21.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:05:37 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: Sumit Kumar <sumitkanpur2005@gmail.com>
Cc: git@vger.kernel.org,
	Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH 1/4] add-patch: use Q_() for the split hunk count
Date: Sat, 26 Dec 2026 10:34:12 +0530
Message-ID: <20261226050412.88941-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6b2ff2f29ff01aa2968432be9a262a471f4855df.1798255732.git.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com> <6b2ff2f29ff01aa2968432be9a262a471f4855df.1798255732.git.gitgitgadget@gmail.com>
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

Hi Sumit,

I sent the same change in November, v2 is at [1]. It is easy to miss,
as nobody has replied to it yet.

It is my GSoC microproject, so could you leave this one out of your
next version? The other three do not overlap with it.

And if you have time to look at mine, a review would be very welcome.

[1] https://lore.kernel.org/git/20261120103317.160931-1-agab0323@gmail.com/

Thanks,
Abhishek
