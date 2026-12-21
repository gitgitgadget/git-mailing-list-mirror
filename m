Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850142;
	b=dqAe/jKxidWV/X9WUqqKBP0U7FwZsq7OzdQGlqUo/++gvDXuv/rCuDmgb1PaLHlLlNKf
	 7tn+9RFUUGj8ca0aOuKVW/B7uO4481wv8NcBJqFUNVaHGfrEK9k763E8E1s1OMHsS3B90
	 JTokqTtvHjqKSMcCTAclgmzIrHy3e1I+cTr6p/JH6/qJWFduPDphQyNhCztzYRYKY/me0
	 25bmmu5Ks3GglipsNI4aDtJbvmgRfmSmK9VgWyVsqrOT2Ym5hFqaBr7jdYs09ffDrQoFb
	 D6ttLPZJLm29zecncbJwb+fBAMvBuG1zldy7gmCESWXoY01h/JI7Xcc3M/BG7eWeByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TcNDzFQrFw6/l1be4SKrwB8fFf+UH1pPEcwdHR5b82s=;
	b=WUwGIqNkTjTrxy7jYtG/D7Cvd38Z5QasyiqeCClDOeDOgc0CoXOx23yfjlD055xvxrcu
	 0NLNlzN54nNaaYTTp4wUVRrQHUVgUMfBZVCoGFUiVQUmG4rVtEi0Od9R3cAaznx6yVtWZ
	 VtdeHaF7NbKBUXS6h1ZVFSu2KEmf9+/jSe2/HQVMoACxaFZmVBM5hfN+eOFXjw49/i9nN
	 qFxAmbHybetNYfx+LcZwBZTd+esDAAoM7kyKbjyURfNJqD3FC0VlJJ0JRgJ4X1KCtfTna
	 IralAaYKRevt7lhCZIWR2xqDcknhoFww9pjFU0Ovx+iBDclvIpEqvHAXryFxIZw7qKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mq9s0pf1;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D46606A689
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D46606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mq9s0pf1
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so5120618a12.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850140; x=1798454940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TcNDzFQrFw6/l1be4SKrwB8fFf+UH1pPEcwdHR5b82s=;
        b=Mq9s0pf1xosoM6/fsSpKw+LRf5471ovhxSD4BrhtEFhbIJeGbMm1bieT7L0vRukWC0
         RPgFRq1J/Ru/9hbu4T55TiLS0URsUz2CP7QtDffFLv6ekWpOkzOwL4HxZ2HrzM0EdsT+
         j7qhnQI32pnRxitcVcK+s+Yz0VLahsGr0zV+hC7al8v0iqJoYeS0w9ez4wxrbILyQd4H
         D6iWkamLr1xuHTzlItO/AgyLokhFbjHaL0kE8whEIM/ENIkMXKmiiNvNJnArskq74AYS
         gXGyk8U01CZwIff0Kc1yIC63h9kl3BszXhXnirpVhIhTyCQg49/W0z/8EyTHrZQ1uKoi
         Ng2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850140; x=1798454940;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TcNDzFQrFw6/l1be4SKrwB8fFf+UH1pPEcwdHR5b82s=;
        b=ya0XdCe/BDOE8xtpwdxIH90e4EVQ7lc5msqglR4p607055lxNX0yTZGUFX/YzDzRL+
         n3Fk8p4R54ubvdbKJPUXxuYAanHJBYxVSeeecmGLIxK/M5nwA3G2Fm1IdpZe9PhWWTEr
         jip2E8fY1tEK6OoZnqFxeY+S79mH067z8tqcNaCxYhxHK6ufsXuaO6hpiQV0d4z6jW+I
         yrXIBR3xj5+9XyU5qRwEazalgNuL5zwSQAzK+kIEGE4vBf9IpBrg7V0DS/DjsDg5Te4d
         z9o6a1r40TG9RlqkTHU1zIvX/P9Q2qf15/fi/BvtqFrrHy+RqQ1fdE5fOUPNAYlEbt4D
         quKg==
X-Forwarded-Encrypted: i=1; AL+hErGmtt0NtKUNHzbhuGcH+Cchj/6E2L81TlnTp67B19HpwhJUzjrWYLpV1/6kzicX2ORv7Zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhbVOERDsUHsv+iTH+k6L/bEu/jjnt/qR0TT4hy9+4qCT1LUxp
	6ok522KaH+BN7ler3zjO1jVQZOALa6EvV5N3Jn1VDlKkZXcHnKe1KCIN
X-Gm-Gg: AZFdTZclGUfrjaoIiV+T1G9Q6GO2UnHDVD+ocKrmEjusGaZK8V5R+0tWgmGPYLRKbWP
	5MqSO/1vN2wJUqW6LLXLd46Rg7RyEnuxJs74eSRUbnG1ESlTzdI5t5vtLPJfzehPE6n3ejF2Yoc
	jcjvoMtvkG32xcjK5yZ491bFf/LlG9jzC5QcnmOYYJzjFxKi+1c/EjxCYhXyhMX8UwOnwI8DISL
	KrLbOFXMcFwuwVeVuZm/hT2ZwL9V8nurYW4/znlZ9HLQYy5aG6AQCpBYmO3GaMLhszXmEet+aqR
	oYJpO+Svk/h9EhwPaNVfy18pvn+hpI8DkklUIw2mn6DndJ933st8R3gNTNZvjKVCjlR0h+l6+/z
	QrUuEnSfdMEDWGdmQDnhbU2En+XqMfSTCsxILfNCI4pD9Xj6fr59YCS4YRYIT6g+TWark/Qtf9/
	xD2X1MlIY/icUeRHLaTlmikjVR3nfKBK/ALdM3wSnBZ5Ro356QMoFGc05D8tudWjs/eYM+0yvLv
	4cuAlYVQWM2DALcMK3WxznlLy5qjJjlf9RR9XVSqH6FZ/tH/nMiSIo39boLlqNlgMdyzlvlqIeX
	cN+kq43Er+i5n3iviS+z16rl4Ef6v8yWhzV2mnX1b+k8DzXiW+MHDC3G7q6B2eV8Nqs2rBqy/ko
	KX7MtLELnVjRroCZqsVKixJ2VU5X4/w==
X-Received: by 2002:a17:907:2d90:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c599c0798f0mr414177066b.0.1797850139958;
        Mon, 21 Dec 2026 02:48:59 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm166326366b.50.2026.12.21.02.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:48:59 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Phillip Wood <phillip.wood123@gmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Matt Hunter <m@lfurio.us>,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Subject: Re: [PATCH v17 3/7] fetch: add remote.<name>.fetchRefmap
Date: Mon, 21 Dec 2026 11:48:57 +0100
Message-ID: <20261221104857.51817-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqwlp3v8fw.fsf@gitster.g>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com> <pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com> <937e756a39fdbb659c0e0f50d4b2f8f37c3a4543.1796046376.git.gitgitgadget@gmail.com> <xmqqwlp3v8fw.fsf@gitster.g>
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

> But builtin/remote.c:mv() pays attention only to oldremote->fetch and
> the .refmap is ignored, no?

Yes. After "git remote rename origin other", fetchRefmap still points
at refs/remotes/origin/ and the refs stay there. We can let the rename
update fetchRefmap and move the refs, the same as for
remote.<name>.fetch.

> While "git remote show -n <name>" calls append_ref_to_tracked_list()
> which uses remote_find_tracking() and lists branches tracked through
> fetchRefmap, online "git remote show <name>" reports none of them.  At
> least mapping destinationless remote->fetch entries or tracked refs for
> get_ref_states() may be worth considering, or noting the difference if
> intended.

The difference was not intended. We can do both, so that the online
output lists these branches too.
