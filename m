Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265589;
	b=l1PLddRmi2BXm3BjSiKXIJFb55I+CithlPJU0dOXFcaji/pbXCaPrgvT/ZR4JvAP5Zsy
	 ZXsweVoqk0J3TjdTu25FaV04OLluukxVzSJy3nnBZ2Ht7dxWK/VlnpaMBVH6axmOCxA7C
	 BIf92tdbr2qRm4msb7TCni3n4THXVyp5342SN8pEL+EjeKUVK7p5c/lU0mKzdoVfJO9ho
	 Nf89snaO3L0cJSKbWXDTZl9ONR7AupbbfFmAwB+PpQRNYMnyBWAVgl3R1ibjOdg6pEe5i
	 sOOV8s/jtd9FMdiCp/AZNjO/Tep0XIwewqw8Plmz/4TG0yLxRmZ8Z9XC7kMp+RzIIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MGXOpryMQa4YE4Xp2vf1V8j2Ik+tlEA+ewI4iBeeEXs=;
	b=OTUyLU7ZyM8QOoNc40+jfE0yduByFXhkalCCeqTpXrG811EUOy+TD0aeJ5AQjULuPJTc
	 Ib4cHAi5yw7IVWi3cHPW4TY3QJ1EEh4wtbM0qQo88upkGDW8828iSCkHlelEAMZZE7Ag4
	 XcIhsVR9cSztB4iV3/L79eLoKabLd2q9GHJGFM2jz2NH/5wu+UPvLHpoBjIZyAboDI0tT
	 mS9thr88vlP4Moysce3XZijXUszRMvpNr3U8YLz+WaOcF0doSFM6bGH1JFQSf7YF98wKk
	 TYNXkYNLGo2dPtovnsNUlevZM+MNKk3qFzIm6nMWEkk5Ae1dGs2AApUk3SMzpVCvYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqxjPwW7;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8F2606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqxjPwW7
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f066274caeso22819295ad.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265588; x=1797870388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGXOpryMQa4YE4Xp2vf1V8j2Ik+tlEA+ewI4iBeeEXs=;
        b=SqxjPwW76zEttyyXShNoSVp8M28pE5++us45YqyHcP/Eh7RpOzjQXT/cU9whVqMP1X
         HXEi5w22t4xuyVL/YTxA3axRk1fEDhkvDp7mPdlzihGwrQKplTh6FaF0NXBeK6xyGcN0
         HfKCL8CgcpYOziK3HWPmmzSpEwkOElBHQfLp1GKyzSKP9lKimC0JUk6JCWWOTpCEn2u6
         N9E3/v0lJrh/1LJ0YgBxiMZWe6EZvFZ0CZ6adoaHZdmnyJ0efQCwE6PNq2u9cj0IfUa1
         5WwApC3zvV+y+Z9P5L5lYwawKkpnva7louy9CW5u8DQyZIsOE0O2Br9TOsonY2D2PJsj
         zbHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265588; x=1797870388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGXOpryMQa4YE4Xp2vf1V8j2Ik+tlEA+ewI4iBeeEXs=;
        b=NFNwimhwP+ilGR381vtigDUQF1ODFXPpRakbgkIVna2xQWHDOeFUbfqW5dHb16C/p/
         ORNIn8f0ZacioWzw0A7j51QPqF0mVxcL9MCzUi8YGqNoQJA+4FGJN4jjBY1vzuoQn2K9
         3Thi8LqkETx0WoXkmnRQo1aCFp2RVKD86PrKnSOUq8JeZrwqhnDOM9/riZDZydb6wzVU
         eS7pTFtyX7h4gyg3Wtj59PfVEhOhdjn0y+nJN31maPfmadKvnODaWoUKGM6GExLlD0go
         PV7Cc6SqV5g5reMK5ho3WHfOhvMEm5goNuJeSNKjI+LwBQxV2ZHRSOkrCYKbHOcDp17J
         I0Hg==
X-Forwarded-Encrypted: i=1; AL+hErG4vUshx4yEOc3BX6ALR5319RdkLjTWw8A7how7u4wiOkh0rfmEJD79oJnnma+45S8zAso=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kOWUKQg4RZJ6MhuPEmU5Mj5yi8O0Vq2hw7ED2pEzI7A++Ur1U
	ruxwy7K1v7wQLvKDSTPJoFmCFHOJ2RDLftGSQwczCUxVS0P6h9HeKZwoPjnyTw==
X-Gm-Gg: AZFdTZd8qaT0vjAE5mfDYgzoYmmCIeyMHc6znKe+BMnro3h2G1Z10uuSt9WXZAMUaO/
	f8HmQRzoCeNa9xVBXyFw4SNT/wehswrLjiKANqdm8628vTjqD91+m92mXpJX2mNqUh97wx+4gwm
	Hp04+ejjyH4PhyjduJbr+JQ9ftp1AkbgCrLoshsF2wnhJx3nLoqHxij3PYnnmoWF4dkWG2qur2q
	26lkdjQfhscQNaakP8XBsChAT5IcqbTTQJ65XcSvf1jVvkJesSJi9WgREZR3Flu/FbVgXoiBflh
	deN47gTqWWt+q9w10vTnP0rYqrnuzHE9aPeLAVVxiF8eurDWtR1QiNNeSSJEMLmLVc+J/mqZaoC
	FD3TnQT7DGk7UojpfbdOrXWaIftpbYIaWZ+wlkNmLE4kAV8qcEXtZ+KUckoCjKLY/NrTWmo46v/
	MvUTisu4ZNqCG2kYHKN0u0lCU4sMY7/nErnyJZFx9aI1UESbSy3h5SxXq5y0EJrE52eAIe1Ll3+
	/9Jg/CqPcTEvPHBT7PO9wyCDdkDDha0Y24fal+wB0aL8bAKK6XsYZ/zpPeiInwb70vz78oZHH0f
	KLeIQvgRQIfoXZnjLxKZgTOHS+Ig8M9TuaLt/xl22siM7KQqnYRrTnIRYcRuy2WrUy20AjOqf4F
	ABSDXcQ018BjXdZPyM96xkg==
X-Received: by 2002:a17:903:1844:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f4a94f2269mr56136995ad.49.1797265587823;
        Mon, 14 Dec 2026 08:26:27 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9cf9csm49080765ad.58.2026.12.14.08.26.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 08:26:27 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	git@vger.kernel.org
Subject: Re: [PATCH] apply: reject binary hunks whose size does not fit in an int
Date: Mon, 14 Dec 2026 21:56:23 +0530
Message-ID: <20261214162623.69378-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261101172457.399774-1-gitter.spiros@gmail.com>
References: <20261101172457.399774-1-gitter.spiros@gmail.com>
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

Hi Elia,

Upon applying this on top of master (effcdde351) the new test t4103
fails. It expects "corrupt binary patch" but git apply says "patch too
large".

This must come from the origlen >= MAX_APPLY_SIZE check a few lines
above (55c54fd375), which already rejects such sizes first. Did you
write this against an older tree?

Thanks,
Aniket
