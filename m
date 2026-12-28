Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463608;
	b=0OMPALvkVCJLlO3VhY5i67mUodpElkqqiWc1hQsgodsrvJHhCrHO/FEoej+G9wwqtVwN
	 2/sCOUTV0tJZ3ytjUslAp/2Pxo+5Cz5levmZI5gc2S2+dH6UmWjF3nIp3Fuf+WCViQlHO
	 s6I4mg7akcsnSRg8SdKe7oyEMAGAz6uelhBWFNNRXd+W4L4tgetqT8a5VuBuB06ZM9R1M
	 qet5KaIrGhPbYBIMnn2KCmEzBMMUZncFf3yqNHiSQne3Lo//cq6md464VCgztQySV2KB5
	 GHy2uZeEkXMCwmIYdgGj6zYG8ieFY2IJG0o2qX2upu46lw6QxkmVc6w6nncM1R26obQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hOALDRnHUuSZuucRfUFl75tBIHF9tyMpgkgy4k9Z1HY=;
	b=aiUaEZKhUj9KsonC5b9gKUTeBq4ZFEB9v81eS1xyML6SxrFXo7NsUDnV9X9URZ06onNJ
	 eufKlYcRSVpl0sLMo3ozuxQpkSbO/Z4zpRHX7aPKRcIfb6ZAt7+ET9raSkQefwwMyvsYo
	 1QyjlU6YHw8pk6cD3aic2hXhhq77neySnZHjrEOrdYCMLqkqMyXo27C0pKuLzFFS73B1Z
	 gZ+IFeYSbo0z+bVWXM65Q8RNWX0VJSRd4CsJsqP46+wOdrlTXJizm2d4h0v1+RI1lNscf
	 y0Ywr1v+FT799GS9zFWqBMQ+w1htTRWrMSJ54rXSjR11+WyEtXaTF4AYkgm1Yd87fbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hlYUBNd;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E22606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 13:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hlYUBNd
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so361986a12.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 05:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463606; x=1799068406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hOALDRnHUuSZuucRfUFl75tBIHF9tyMpgkgy4k9Z1HY=;
        b=0hlYUBNdBRtC8G1oO8XtBKYnWsa/+o2PZG7jnRW0I6+bAwEjUMzinpbt0VZdonoMnl
         a2cp7BHz9MdjEbkd1gtj1p105xULOYCVlsvJPsEiE/furg4rt1hKuEomIhqlXqIdRfpy
         kZ/fs8l1hqfpe6ElrV3MksuhYCCjY5cH1pA1Dz7rMm6GmUwlNFlPhyvNUtWaQibWU+Nn
         9R+2JThQGIPy/hcU8hGa7Bp1/4Qnh6I7M68V0GgQZKygY3CL8KAoYnJeD753yWIyGVc8
         iXj3jDJ9ZJHsgcQIfCHrxWWy5XPf28FYG7W6+nnY3c9Hpcoy1L6LElc8O77cpl9KBMLF
         p1Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463606; x=1799068406;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hOALDRnHUuSZuucRfUFl75tBIHF9tyMpgkgy4k9Z1HY=;
        b=DnmfFdajRhijjjU3nsFztTdk1ga+Vn4HuKJmCDd9G5e5yiJikWH931goGa64gTKTjz
         aj1U4hQkduLFqXAKA8+hc36Fd5sxvSk6eWxVZD9upTLiTR04I0oQNXVGdwKYPuTmwtCC
         0PGftfj/wo3jEVcBgCQiaC6O6YXeRVkOZ+cDVM2FQFkkF4nis7FBwNF2VybFQBhMmjwi
         yPnL2g5HIQgSlBy6bKEUPEUyjGjBwddH02dIIcarRY51aTaMIsLcLIJap7O2bVZ4mXPv
         ZdlRkMGtMEWVY8EfwMKPwvuqw6+5EX/yLLIFM9ZXXe6ldeSAI/tJ8DisWtFzXYImdI1k
         /0PQ==
X-Forwarded-Encrypted: i=1; AL+hErEdyKY5CjJRzywk1neRMi9SBnfxjkn7VbI3nvl4rnwSBFGPuDSbDYDltVrqGV7uLPuCGEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQbxOMq2S0WgCeE278zeLz7XGx+rZ9ZuaMItTAzHUIyPq2Lmdz
	tp1ZMbMORrVC3Jsadu82Dj6aK4feIRaJRJ8E0Pw8/ne/HUm5Mc9ocVuA
X-Gm-Gg: AZFdTZcQIgnWezgqf+jkwNZwCzzhmsjb27kT55NYyfocuTUXEh56jY0Qa6pqWVTHCiP
	/dBLzisDj9gfQed+j/whb1ApXze1ukgNj+RRroMEW3RDgK5St9g/NMMH6y6tnC6FbDrF16Yn5ON
	AOCHtGK/ZkYeajjx876H3BCEdBzyBUuwsz8ODXY2fOmlc/2QNKxH2IAom/uf5M/LIp5mrT5XGPd
	MN9uPIww9DPquo45LwQie9xlf2EPY3/gH8plv4XV1w6T2+bTpgeOkA+PhsR05ybq5tPDCyC9nS5
	lrAyP474ssqeEnk/AgamEAnL7K8UZjt9lruY/ySfGF+91UprK9M5rzXHW/gte3Rub6enlJPq26G
	sQRvIcS1Pck47+nKr36fkSgSwIhFePk3WKng/M7WHCF86KRbqLRiE6CxdllBtAwkW5RcyPxNfSm
	IOmKZ6GVGZyHU6d20X2OwabQNRq/JSai2iNEcqpeg/Cx1ZP4qkA/DJKizhpprUzoHXckVdPDdsj
	CIYSy1WTPUueRkE2oFJAcHmAPuet9k+9j5Rts5CQmohgAynaX6LfCCEpPN0d2QZuN9ilTlZPVat
	DLRM9yuKw+OHMMRch1kKS0TlgaIhXcFPvMOPlAKwJs8tSDfRd9ccXPW4e0GkBFRYdQ3PdlAuj6p
	xpiZckEv+6dtkh4tVGvk3DVk=
X-Received: by 2002:a05:6402:2101:b0:6bb:1309:f0b6 with SMTP id 4fb4d7f45d1cf-6d2fcc61b1bmr9765615a12.1.1798463606215;
        Mon, 28 Dec 2026 05:13:26 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm6796880a12.25.2026.12.28.05.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:13:25 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Aniket Gupta <aniketgupta3001@gmail.com>
Subject: Re: [PATCH v2 6/7] push: offer a force push after rewriting pushed commits
Date: Mon, 28 Dec 2026 14:13:21 +0100
Message-ID: <20261228131321.41988-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <xmqqmrpwaqp8.fsf@gitster.g>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <1761d4d525562b71e6586003baf97a86d40b6da4.1797980313.git.gitgitgadget@gmail.com> <xmqqik0kfj8k.fsf@gitster.g> <20261223102919.86577-1-haraldnordgren@gmail.com> <xmqqmrpwaqp8.fsf@gitster.g>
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

> Don't base anythng on 'next'.  I already said how to synthesize the base
> branch in such a case, I think, so I won't repeat it.

GitGitGadget does not support merge commits, so it cannot send the
series on top of a merge of hn/fetch-refmap. The series only needs
remote_tracking_refname() from that topic, so I will include a copy of
that minimal part as the first patch here, to be dropped once
hn/fetch-refmap is merged.


Harald
