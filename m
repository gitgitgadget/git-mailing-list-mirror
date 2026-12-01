Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137244;
	b=ezWJAtqQm2lg4c5Jcs3Cp8BMkWTf0dk6FSQ5kbAN4ZSx/ZIaZm/PWcEstpc5K+bGLyi4
	 0+QHlhi/scsCEvA3nzKktjZvsrIUIIEVZl5ML/LOwPzfT5VewxMQTAeueiGdb52effsM4
	 i/ktIO4ine08WNy2nkALBJpnyd0gnBDehYrLaJJM76iurxwZvXG1Z66I9GHob0f2D4Qa4
	 mOVGKsZwDWGuZ+Y9T+j19J5bt9e3e0LdPZCtB01gDGOMRX4aJacA+sc8gw948myBMwLB+
	 bdY9va5l2O8suyBQD0ThBi/iKYIB1aQZB4eXWby6yFLQ5UEsGLm2yiSYmtyQ8L6JqWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=jurcHE1urn746v/Vv9S0RfhDzG6cZkJbg7GK2v7PvlA=;
	b=G8NOOlwrypoXYE/WDr0dmp0AoPAwbZgYjozHZMHOAIFMzc7TKOEBM8Iw/G5sczR97vC7
	 7aWy2q6WDNu3ztV5Mspq3CIyHyjo/fUrr3JBtfnusMXb6FPX4ieua4+iEIchmnWUm9EDS
	 poe7Jl+rM7hexX7thBY9nRkjjJ/aYJFES5YuYC0X11ajwIJxguIKaB+cfYlQCnFaYtgWf
	 wOlAeML1OZSI5ZWizkbW+uBCmyikLLHp4fOjTffcshZhGVSG9+09evAlEvfbAPdoIkhM6
	 OAkMorcNaCNw4Pc8bS4sXVgSB2byEHZ0+baStMYkRtdxxbyhREY1qySoAYmBTy8EfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoP0qB+B;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD03606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 15:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoP0qB+B
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a06e79e152so5756691b3a.0
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 07:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137244; x=1796742044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jurcHE1urn746v/Vv9S0RfhDzG6cZkJbg7GK2v7PvlA=;
        b=ZoP0qB+B7RYUo6QhAw4cA7Aluv4mz8am4v2fDCXCwctXxS+zgB45nVj1JLH4rMy/nh
         mLR3a2xxhOHA6uGsv5rEsGaYFNn6K8ZFntAgPnV/C6TdTfbKNqzgmp8TPvI3DOvJTBts
         XTgB9Ce1MRvDcFIK5BfpUFNKxR0gxRr26GRazNVXrsb++mXGvoV7SPg08vOX0aOzQCZe
         lyiZYV4pUNEDxqTj/pmUGhOZi+ZrO477Qun9Vb7ITqjt9rv0s3QFM89cLU+39g3EZdaL
         dsSL9C16/WY/BFrlTjqea0nOP3jzHGklcxjpLRV6gvwTEGa85Glbt+BF9Q31F0oKLbSb
         tWgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137244; x=1796742044;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jurcHE1urn746v/Vv9S0RfhDzG6cZkJbg7GK2v7PvlA=;
        b=JyBdIGtpgfxsvanuJ5VruL8pJB37RXqIjzktkKOt8XIu/YrA4jTxME+UEQiazSvwt4
         yskuZ5q8E3iemxFtDyJVSUWqvylv0jMJvCn7z1PuL2LeLDczv6ZTFuiufJVz1/D+pW3A
         8Kbo+Cgsn2ANltmt61UCCWs9iAZR3II3t7Elbx0drvm/BjD2+S+HNTNNzYr8ysTNc1fW
         s8wRhDSGTmqLJCoI5K7rxK44Uxl4LR72OLOxf17RUbH6pV2DQ8NCmOaW19o28MOUjDEE
         jx97gPb/t5X7MIusPCgFiyaoAM+8Fga0JLv4ApLwV9w2qwMsw00U11/zoCrapl++xgu8
         gAwg==
X-Gm-Message-State: APuU4Z+uZcnYHGdCv9WVeP/shc27L7lFvABn3ro6BXJLmG9s9m/XNf8a
	HqWTx59d+fO7IqiPQM8yO7dpiQBEPmjOYI5nrbGJ5nmnO8eOVt1gen0YW7eD+g==
X-Gm-Gg: AZFdTZdUXXyUVme3UrS5OiOdnL6PhnrH9mh3Y8AlJorZdPVQk4YwtqaXs/S2m2gfyjf
	LLfZryvQk0OE+VtszzwBAnnLUhLfJxrQtEruGVqVSaf9F2oVGPQQdGSUh6Hcu2xqT9NSeDUzQ7a
	E9ZSpbqe/OLhaRB12vIAcQGInXQbnUCP1EyNuPgT7ZlTYgd3oabeB99Fwlo11aS3JEDOnw2RjYU
	6Zgdm87m5e6AwITjfqn3Z0lc17jAeN87Lzeay/YKlfsAtO5ovqMXwEQ0vnY+6eAjgcIEqER8oZr
	9S9DPuFEw8nDRBQobQHZ81t5d0iPhOIpjqPvrLljBlOGxSUk4CpdeXEpRrpHdAHFrXooywgRad5
	XRPLEfs/HVQjSaQ+1fU+7w2+6kzDd/FhRIqE/Z4ICqB+VoTGNT25TehCctzItnBZzFOtf8Xgxb9
	re3Pn6LiBv8kUBC9628WTz/qrBpBFQEP9UEaiM2KvfoKi7i9L6Dte1pl0e6/JklTTuc0+NH/EfV
	UqtJKsa0pnYDymC5r+8daMBfybp9xYk4DXuj6v6WJBdE0P8K5YOhuWXuBTSSWqpKJ3ODtMg3k4M
	brTmPecj5XxGrEmSRL3dOglr8Go93L9SAxSPMc0MMw==
X-Received: by 2002:a05:6a21:a92:b0:3dd:a196:30a1 with SMTP id adf61e73a8af0-4014e255570mr36662891637.81.1796137243595;
        Tue, 01 Dec 2026 07:00:43 -0800 (PST)
Received: from [192.168.1.34] ([103.215.237.185])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde84cd5ed9sm789490a12.10.2026.12.01.07.00.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:00:43 -0800 (PST)
Message-ID: <404de366-7e2f-4fe1-837c-03ad9302bba5@gmail.com>
Date: Tue, 1 Dec 2026 20:30:39 +0530
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Git Community <git@vger.kernel.org>
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
 Cynthia Uche <herroyalpriestess@gmail.com>,
 Christian Couder <christian.couder@gmail.com>,
 Siddharth Asthana <siddharthasthana31@gmail.com>,
 Usman Akinyemi <usmanakinyemi202@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Outreachy project results announced
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi everyone,

As you might already know, the following proposals and contributors have 
been officially accepted to be part of Outreachy with the Git project:

   - "Reduce Git's global state to enable Git's libification" from
     Okhuomon Ajayi will be co-mentored by Usman Akinyemi and
     Kaartic Sivaraam.

   - "Improve how command arguments and options are scanned and parsed"
     from Cynthia Uche will be co-mentored by Christian Couder and
     Siddharth Asthana.

Congratulations to Okhuomon and Cynthia for their work and dedication so 
far!

Owing to limited availability of mentors and resources, we could only 
select contributors for two projects this time. Unfortunately, we could 
not select anyone for the "Implement promisor remote fetch ordering" idea.

Thanks to everyone who worked on micro-projects and on proposals with 
the goal of being selected! We really appreciate the effort you put in. 
If you were not selected this time, please don't be discouraged. We 
strongly encourage you to apply again in a future Google Summer of Code 
or Outreachy edition, and to keep contributing to Git in the meantime.

Thanks to the mentors who accepted to dedicate time and effort to allow 
the above proposals and contributors to be selected!

Thanks also to everyone who helped review the micro-projects and the 
proposals, and guide the contributors!

Thanks to Outreachy and its sponsors for organizing and supporting this 
program!

Looking forward to another great Outreachy internship!

Best,
Sivaraam

