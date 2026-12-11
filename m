Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990576;
	b=dHaNNvAMc2PDcD76D24D6Q1U0T+2yFneCbBdm3d07PhMJYET0s38TWPyQlZ9M+YjQv/R
	 VWMOlc6cEcX8g7Mu8xyHhVyyFqwRMuDRx49EKvBSu95JNUJD+MF9Na7JYAciOz5I1T+PE
	 Ge/xMUz8fpUt/A/zxeLQ0px0HBKKsC0ExE8wB8cj05nFwL/ddPfCueDHgaLUamsSSjiFg
	 8QSTy1pHkP7IlHIU2lyDRkMkI4rgbJOpMuBBMTYCh6wMiafyZA28sZIE7G+9w044K5icO
	 5qVk4a315Y3zCmBwjp+FAdxIT3RklDlce427IZpuhC80WkUreAEoUNZFWn6XVSOeOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VIFOzKOxt3RWWAAZj/w1fRp9C17rvC8k7sE0KyDAHYE=;
	b=pSA2xOLqp4+QT2JO25k4bT4ehEtPykYtAMmBg/42mkpYFgWGfVJ3Huo6HSk1UnBUlsYv
	 tewg4X5oL0CdsrRhVambz8qH1xfsRzztdnBvxUpYKJtbo3TJWNAWifKtLkEo7oFLvUHcm
	 e6KuzmezyDV5Amp1IfMmg7x4mdo40bPiyhj4xil1bk+s7iHKPYxKdKkkVeTUtYcDdNhh/
	 SpjhCJn8SKNNkhmZiH9F5t+pLIWJDKzpNllaU3i15oql9KhrI9093ODE++QCBOFv4tVD6
	 k90a0tPAfislwRrg0qVn87X9sa6TvDb+EmBf1bW313ipX+kXGvgKLmhil6V2HLA0t0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BBf79/9X";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28297606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 12:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28297606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBf79/9X
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f052ae3c86so4574935ad.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 04:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990575; x=1797595375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIFOzKOxt3RWWAAZj/w1fRp9C17rvC8k7sE0KyDAHYE=;
        b=BBf79/9XXrIv84Uiaera7ghf1FADY61zNGUyMWTBpkhWI69T6mS1gcVOiewZTZ+iia
         lqbeRsnkbY3BEJ4XEhBQUH5qEC7lXhtaMt5bpOEWRu0f5RnKbgSYtiMxwTGu/hQWMN3R
         3vMYSXF94oPtCX8eGfmzDAwLXmDYrpujS9XKTu53f2omMJCyAS+Vzuvi7x1g+fqk1Mxf
         jElKfK4vheW8jOfqauaAHTepb5f5vqnEytvFEK+7GsbzE4Pko81f2F1o5TrwhT7yb5P2
         izxqmqHci9S/zVzqeWaxgzwzk/Fs4QKzcJR2z9tGenLopIBxikylByZyepQoaayD49ZR
         mlXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990575; x=1797595375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIFOzKOxt3RWWAAZj/w1fRp9C17rvC8k7sE0KyDAHYE=;
        b=MpiDfkHsIEF9mUKCcMe4C7fidCeYEWymvGsM02kMHs6dDBlw8iDr4moT/qlFWaHLEy
         sovQ9crCmCkdl26uzHmYaQcVpJEBjYTEXRTWkJ+wexBXU9LZ582bYhvRPP22S/2dVnLF
         +c1fvdD/IgqEn4+sVAsz2D3RDhd3G9fkF7NnzSKNsWQiaBDM93XehJ/+PNEYcIuIFOg3
         MaxczVOvxmukawRr5UG77qZInK2EkuvvrpEY0V9Eh2M67zDDcg6csp13dcWVz09hzs0V
         veF8QSfnT/J5wndxYsPvCgmSID2TQ0FyklAohPSUmmMbB3DoCPZPMvy0KgBh1i9xjfOP
         BpxA==
X-Gm-Message-State: AB4q+uE8c8iX8QzRBVPZztWrgzvgJ9s2c5Iv+AXil1po4Ldm7tVEWpfJ
	xezC43X4+OB6+ogbCRy/OhLQSGrOaXwtHXgPV7k6+U8CCSJm/vT6qoTb9J/aBsB8
X-Gm-Gg: AZFdTZfTMM8A3M4925W64rXBwOwpe1pAzcAQkbjkO4ruJEoGlUQhPncWCOyBl0JGP53
	ihZjD50OTWTp0aJLeY9nflS2WG6k8uiSxXJFuElPc4hk7+dAqA3E5H8G3saZIsbhTe0uRaq+k+2
	CICr3t0S3puJwy39IngQ1PErr8mA0yOzpNi+IsaMirPzW0i+z72zIXNif4icbsqXwOjAZRAcAau
	J4HEfH1BboB5BbDLCHh+c7YgwpMuMvA7g1sA9xPgkC5JQMJtNraFd0scIPAOrEMUfdFFItOKpFD
	vM60uqE3UiBw1hn6WF9aFmOz4vC3NWLAo5YTJ+cyzsY4ocUFCZvyMHVG+C1Y+MCETANxPQOTsrX
	Z/raFa2f5enXjHRlcOy/pYBGYC3dYBbOYdL5KnYJF7D35rN+4QohB9i32kTRkJaUeYDDYS9YcW0
	qvrZWwIS2ccSu7djL5NQzuehoC0y0zXCVaq5zDXtzEVqFfMMagyDDO8TvOU15hSRw2smUwdj3Oc
	n8DdU1p2iYEn6S+zC9vPjqw8iAipCTCgVDjVCYzGl1PfBzzKT9HUpm54tR5/ccov+ciVPt8HQc5
	2ORW116T6sz7kHfWQPj0xt1haFe6Y0f+Tew+A8yA9lz2P8n62aDcVcW2H2YfJrKtdScO+98=
X-Received: by 2002:a17:903:b50:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f47b7e7e4dmr24944515ad.11.1796990575362;
        Fri, 11 Dec 2026 04:02:55 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976410sm16434605ad.17.2026.12.11.04.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:02:54 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 1/4] parse-options: add OPT_JOBS()
Date: Fri, 11 Dec 2026 17:30:40 +0530
Message-ID: <20261211120040.266182-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axuzn2wyOznasIuC@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com> <20261210143938.1453845-1-agab0323@gmail.com> <20261210143938.1453845-2-agab0323@gmail.com> <axrDhIrBgtqSUD1k@pks.im> <20261210172001.9910-1-agab0323@gmail.com> <axuzn2wyOznasIuC@pks.im>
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

Patrick Steinhardt <ps@pks.im> writes:

>> Making it 1 would change what "--no-jobs" does today for clone, fetch
>> and "submodule update". I am happy to do that in v3 and say so in the
>> commit messages, if Junio is OK with it. Junio, what do you think?
>
> I'm not Junio, but I would bet that the answer is simply that nobody
> really thought this through. It's just way too surprising that
> "--no-jobs" means "all the jobs" for anybody to have designed it this
> way.
>
> So I would claim it's a plain bug that we should fix while at it, and
> ideally also document properly.

That makes sense to me. I also checked clone: with Git 2.56.0,
"git clone --recurse-submodules --no-jobs" fails with a BUG()
("you must provide a non-zero number of processes!"), because the 0 is
passed down to "submodule--helper update" as is. That only changed
with 5d6ad3960b (submodule--helper: check 'update --jobs' like
submodule.fetchJobs, 2026-11-20), which made it use all CPUs.

I was also wrong about "submodule update" above: git-submodule.sh does
not accept "--no-jobs" at all, and nothing else passes it on to
"submodule--helper update". So users only see the change through clone
and fetch (and pull, which passes it on to fetch).

For v3, I will make "--no-jobs" mean one job, document that for clone
and fetch, and say so in the commit messages.

Thanks,
Abhishek
