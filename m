Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562249;
	b=KE0x2zUOaLGxTfhKbBa6qh+/9z+Oejf1ONx9kdaXsHCJLoQXCLLr2WKua/+ShHx7AMBq
	 wVwpAhhuG9bhuIBtgNOSCLhqz2GvPJ3mvR+33tktYdkhPFNfII/5O/T89tzkwNRiLx0jl
	 yp/txIdzf9H2Qnab1mad5t1zlTf+zd9nFkBg8+N/EjvY0DEL5zXDRlgkQHSflwE5JGIpH
	 xlFgO6KHO85QP7mPFx0/rf7GSTRd0CZ6RttxyZewHfU3l4dmm2J7jxEvMZuYYnD/k5+91
	 vlKJcyebq0GR4V4g55NObweUNKZm4esIs9iE2LUJCE6lbJdGBCkpuKSGwi7k18Cq+6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T5qiZ/JTV45Jsg9N4QnQwaa4c6H3kYxIFX2sEJq+/RY=;
	b=iVBe8UEsA6w7SzKL9fXi5uTRl3XxWWVqua0aH0oWGtQC6LhdWNp1qthmSn0knta0Ps67
	 khbfeWNh9rcNJ/HVlBpHuhEvcD11hVYNdCf0kqfk1BnIF7wZRyNbqBW9Ue44wxiNolsQ/
	 /eBqpw5zOzeqPYYPZcvp9o0RtD3if+oNzA9TP6EC1PXPEuFjF9BjWwHYOBL9mRv+jOGhF
	 x58T/uaspkOGBEEZo5Bz8rp62hnEwrwqs8EPke6o9EcCNDAnj5POlLdgjjlC1oaLbJ4K0
	 e6fUuTduAWC6WLd2Cz19oAo1ZGUMd59tCaps/upzFqe4MYMpjv+QZo5AowBTJO6E7mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAkMEp77;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11962606A32F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 13:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11962606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAkMEp77
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-18818daa3e7so2307327c88.0
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 05:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562248; x=1797167048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5qiZ/JTV45Jsg9N4QnQwaa4c6H3kYxIFX2sEJq+/RY=;
        b=EAkMEp77VMqPLIjVRCur+D5Bfg1/K4VK7rFvQRPsZB/lHThColbF+MbeBSigRZdMn5
         Mhax6CmzfcRUawYkKvG5xZ5hZOtOrS7aSNVEUwZcrG9v6a4CHeX3qvI25YHjrlX15Atm
         Y2Yf7Y9RurAzGBt7ivKmc4CgfWqi7I0SqyG7AptYF8mu/h13kaVnLMPcsyZlrCAU4mLJ
         fLde5HOYfP1Xo5tKdMxPqUHg0ocO8rfcTND1Fo0Z4en6wPrIBuY3OmwmJ1KEg6Df9PX2
         4AuLSrWDmgNhTFCWN/wuJj14qok8TvoHBFiZoK1DEs/a6dDnPiBowjRgtct0k4SbXhDB
         HI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562248; x=1797167048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T5qiZ/JTV45Jsg9N4QnQwaa4c6H3kYxIFX2sEJq+/RY=;
        b=g85fB7QYWiSDJXAUfgts9u4NVKzylvPFud/VsElSWYEvkiT3OfmxNr5O5c+6die2Op
         /DnaURi6H+oaqh3dDftAxX9hCLuQp5bMMbogtkzHU22UZyHlbPRoTJ6LIG607W3rYzlc
         H2aVapzSH5LZB2kIcryiUdtGiAyQ3I0DeqHDnAnlFFjWPmMOCCBgCI8E/uCu7ZkkJlLS
         q57dsV8CMOFoKbvWvDeeMbgb4snbPeTEmCA6mlNkX854+Lci7DzhTxXvrWWgQQG3qgBu
         PV9uRl0d9c2sBR/Z0lzulMTMjx9ZaY2zXVKETqMGUravN18NOGArKEaZlvP1CYNJZj/i
         79vA==
X-Gm-Message-State: APuU4Z8UgcmVxclwgatbU5bUqwVsHog2HLWwKjp9PA2Of8p/xJlmAt+e
	ivaoBoi99E2vRMwSysroz31dIc1Vb/vQD8BRhl1RWiIYigkOajH6xCWla81/ozPAFzU=
X-Gm-Gg: AZFdTZc2S3IVS6jYlz4WUSpA7A9njkNcZ343r/wnIEOYDsGSUQ/IS48QuZrOiZIwjHx
	8Hyzs64hdUvBtmYdp0DHeukx3TM5AVf1TX9P/ULByhkPWbSYDs8na3EhmITdIG4sOgjq/QJWHBd
	YgwKapiqdU3KtPCsxvEtiHSYPy+Frf6F+KD/6HG0lhllg6s22WW74xnrADtdD3+L2gzeKXUsmGj
	+KEv/eMKQ34DbQI4vb+FLfTvXAxzqHJGWxLSBKzM0d5gzC42IXFc2RRAEdL4Fm+PIHaGxRM5kZC
	DkgbMwtQUv4OKZbcchjxQz8x7hqbY27ojkYXWOmG+Qfw+oTprTueazff1i6XORooXf4jOXZRIMp
	pAl01FFj7tbRSWDhM2b3gRX+1PMj26XPe5/azajc7f75eOOsjoZwM7toMCadPM9BImHTj0paRjX
	SZi5YLqy2CqparniB83tTMrlcj5JLKwMFFEja477WEzx1Bb5eQ0Btq6jMfSl+Wh1QeoeR3wKSYv
	JOUK4zNeFOmTl9xrtDZ4lgauDfGqTHB+BSiG8kXgWgZhCPQJWHt2u4frOXJWssbcDQucUA1IkkS
	bu4HCcIJtnhHBO8XuZdQnUDkCqBF
X-Received: by 2002:a05:701b:4205:10b0:1b5:a8b5:37e with SMTP id a92af1059eb24-1b5d70ee5a9mr6779403c88.11.1796562247522;
        Sun, 06 Dec 2026 05:04:07 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm23790620c88.12.2026.12.06.05.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:04:07 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Dirk Gouders <dirk@gouders.net>,
	Paul Tarjan <github@paulisageek.com>,
	Junio C Hamano <gitster@pobox.com>,
	Eric DeCosta <edecosta@mathworks.com>,
	Marziyeh Esipreh <marziyeh.esipreh@gmail.com>
Subject: Re: [BUG] T7527 fails with 2/70 tests
Date: Sun,  6 Dec 2026 18:33:27 +0530
Message-ID: <20261206130327.501973-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ghse0sldeo.fsf@gouders.net>
References: <gh1p8cmwxf.fsf@gouders.net> <ghwlq4lgth.fsf@gouders.net> <ghse0sldeo.fsf@gouders.net>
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

Hi Dirk,

I hit the same two failures (43 and 56) and the same BUG() while
running the test suite on v2.98.0-rc0, and only found your report
after I had sent a fix. Sorry for missing it.

The listener keeps a second map from path back to watch, and
remove_watch() looked up that entry by path alone. After some renames
two watches can share a path for a moment, so remove_watch() could
take away the entry of the other watch and leave its own behind. The
next rename of that path then finds the entry of a watch that is
already gone, and that is the BUG(). As you saw, the tests only notice
it because the crash leaves a core file in the worktree.

Patch 1/3 of this series is the fix for the BUG():

  https://lore.kernel.org/git/20261206070045.12607-1-agab0323@gmail.com/

With the series applied, t7527 passes here. If you get a chance to try
it on your machine, I'd like to know whether it passes there too. If
there is a v2, I'll add your Reported-by to 1/3.

Thanks,
Abhishek
