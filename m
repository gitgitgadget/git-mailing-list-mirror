Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837428;
	b=NwR70Cx1ekc2s9uxRn1Pk5myYwWdwqnr4mausS2XpdT6c9G/81/RfXB4/+GivH1ks44m
	 zzRSug0QS63nMFIPwnpJdwrzXZGp6+e/vcvxQbMBcYbZnbyEtn5Sqk1vc5plcqdIPbm6r
	 z8b10pgOx2SpaCjYin9iqYJEcXD7r7axwmb8kSrXAmga9YJYFrBNyGU+odfka77FSmpVB
	 4ZHN7O6nHF3kBUlh7F5u1EgbcqCV8cx3JkPi0aTO9FCkP2B1K5oeLWaWZHGo8KlG+x3qL
	 WJX80KCDbI/owFgKDRFGw1JDifATgE6gb8X9wsePUgsx27u8NzhKVIK+aI2+zzl7QAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t4BzAGFwBU1A0Gnrumz/nxU+C217OeJvR0+XlmeVHTg=;
	b=YMYvPYTrKJiAocBSixHeOhyARKlkHm7FCrHVAPKsAGwERf9nJP0ma7kxCjZv4Zm5O0QS
	 G+HNL7WFkV7LrzuKMK5BjcNsaw+LabRZ+c1L1bEntPk1iYvm8XP2HA3RT6IZMsCSP5rxr
	 YHFujsIGp/myMQF7DceFokFJ+yWXATp/UCK007FzrqXjPqWa++5IlDP/EmgaKhZZcQrYx
	 4utWAIanIPndU05pUcwS6aZ21s+meNyCqWqogXX4WCjWjvAUpzyE0wfb5QRVSwxPqenQl
	 rvOrY38ojvzIKBysKkPNMYYN+4pv+tSbRF+n4ln+fN/dSDjb+Eh9hPZW8X/vzfQ7nEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEqZrqvM;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE04E606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE04E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEqZrqvM
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso12480591fa.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837426; x=1797442226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4BzAGFwBU1A0Gnrumz/nxU+C217OeJvR0+XlmeVHTg=;
        b=ZEqZrqvMToYNp5/WMU6Z7Iq72tvOp3ay/OwHinNPaVWxAuIdcmCzW5vkoE3HY3DVyz
         a4jSh3FDMkt0Ux0/+Di/7TtQNj6CY4TXolLGUNbJ5RA+U8GaaEnEYTnPcPrYn7EORiGe
         MzorE/+xPdjK4rIQHJCQZsX2SALn/o4nbum0t2y24WgHM1gAhNzpSMfl31085kwuE/vu
         ixsUuxsDcSndCJ8Lwrjmv24eSfJuvHlELnquV9cm/SUXU9vsXVqzxhM16eYim3jTH+IP
         bSLFmRdOefYr1UNSWWVg4uIVTn4zZdvflSTzWeDD9Lurh0DG6TeQ6PPlKXekb67YjFbf
         /gcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837426; x=1797442226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4BzAGFwBU1A0Gnrumz/nxU+C217OeJvR0+XlmeVHTg=;
        b=UtGit4jTfIXFUXtZ8HXGFpp1p5EMNyPNytxkThdf3UKai77miLsm9E8GIGFa1j0G3X
         eAZZR5XOu8GHpmWIqFuYuKts9wsc4KSUc6OIXATUMY/ItjYr6gUI6vIyDtaMWSSMwlNQ
         fBXt0B52dA6JcyOTbK8ZJICq4QFkStr8naj5LEFmqufnCmbVy1VwZrG82qfrHObwIw8H
         PavCUVS6QZMnVw3sF+ncIjFnFuiuzBVNqWYabSk3vsDg8ObY/CUQhvLMo3Qzkj9IiBPZ
         ZIOaZq4jiWN952MOco79ARD4Dqwli1bSWM9uuR7NsNW4NqagdcAryOq41mmfocIOhCGu
         FB0g==
X-Gm-Message-State: AB4q+uG/0tVKfm5mSAENcFLK0EfCTQ5eDcQOwZLqUjb8e1KsIEtTyotP
	TAm4Gscph1SX3jLrDt5KDXyUVt61NZahUcR3YEDmVWUvQcc6MLeou05o
X-Gm-Gg: AZFdTZeQz85ADDRwAG7aHw1w1PIjLw+CoT/xChkqwqxboCeP3cZiuPhRcmJ5OfmkFT7
	5eC81CHSakurPhoz/8GMPj6mDFDVw9ztc233f/095FkGemEiLOG/Zkc2EotKJB9VJv80puTIInH
	nUSrZ53Qx+DLtMBOw0tbY8Gr4h9fS/xh5cgn/YVYVCe+hxkUXJRM7GiQTo6GIPLCPSeNnnv22Fp
	nJdMIidZM2+3XjDTFsuHLY4Y+1FIbbquO8SXTmZHtWNSBwnJxF+75fOFRGlGeH8NFm1H0r/US9/
	DKmo39Uu8aThHR64xK8tKBCQW+9SQipwmNZ6jBwS3K8ORRzILlcgxGneqWVmqk1DY6Lm0Dp4SvP
	GBRa9kIWOARAkw02ou8NW/V40J5ThTK42u2L/GLUZliyTxUbbH4eS4W5xpdZ6Hk/JpkWL8NwZR+
	ZVkl+mCEnlenmfCTIWZJ/3gWSCW0XFgLXub8fNLTxiK1khlxYD7RG8w/fhJs8ILsCR8uwrXwN/m
	/9mfdSeucJmvP3hYGM5EGtIfRnctQF5Wq/1DMUuK2UnwMgv6ZgusFGpnnPN08CD9veF6fewcS1I
	zAlTYQ8dJBYii7AzNxp1ul0gkdO15ONyv44STgIGXea8Nw1Tbo31GFr5Chqpz4dJSYVYqH8caYj
	q2lrszZ7jzTb8vAjY3dv+lJ4=
X-Received: by 2002:a05:6512:1093:b0:5c3:b25f:2c36 with SMTP id 2adb3069b0e04-5c3b4c4d820mr969015e87.66.1796837425843;
        Wed, 09 Dec 2026 09:30:25 -0800 (PST)
Received: from Haralds-Air.localdomain (h-85-24-230-197.A753.priv.bahnhof.se. [85.24.230.197])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4596350sm683787e87.24.2026.12.09.09.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:30:25 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Alessio Attilio <attilio.alessio@protonmail.com>
Cc: git@vger.kernel.org,
	Kristofer Karlsson <krka@spotify.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3 0/2] tree-walk: preserve large entry path lengths
Date: Wed,  9 Dec 2026 18:30:24 +0100
Message-ID: <20261209173024.211-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.306.g8256d84032
In-Reply-To: <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
References: <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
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

Thanks for fixing this. Until it lands, CI fails t1600.13 to t1600.15 on master and on every PR built on top of it, so it would be good to get it merged soon.
