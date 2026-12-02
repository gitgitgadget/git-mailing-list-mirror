Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228111;
	b=ESVxVJcFLI5s0CdCvSsamlJLSO8NwABi845KdPHGZGa00On9mY78hoYPIvbtWts4Wyh+
	 V4yZoV0l647JPa2+5BOHcgBcTI2jHyCytmcN+NPY1AfjrmEH2sOEbAqpYKKBch5PI59Az
	 YSrS38mFUNmnKZesW3GTVBkRfR7bnd/gr+Nr48yRIzpSWUpKicW77+XnVQKaIhyS0/osW
	 +87jrrEpkgJHR67BScclzzq9cBjAsyiS5hc03Y/YyQjBBWmVJcnI3OBoyeuoPkHeUKkww
	 o+sTiiqszX9y9SayLTlz/8mK30JbNqvbjdWy+S8kR+K+nhNVV5D6cKpM6VBbnX9Ki7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XMbA9d+TQq1LVT9wpaMAr+m9d9vnc+LSI51o1Tmyjus=;
	b=Ak/90+Q7lOhVOO6HDDCyNPzmPGH1OYe1TF5o4plFm2Er3lS3WguQ1LWIfltA8+BehquK
	 /VQQpdYoB196Az4Cf1PfAlD6vNKo8DD9hmRXnigrwSLvGvXx+75Lut1MdL5kCdhEpqL85
	 VA+TLc1D+w4amw92N9ToniFdEFKtEUCp+A4t4eUqainUqb7TXmBzXwlmwfuz2zOCBpOo8
	 3IXIw0UPjDGwlZ8fSZUChgp2Rd2QB2vJatOtotbaDPZRCN+ahvS8NPmEQ/CXcibZsdTvI
	 PW4F3f6bY6JkzsiLWo2v/BSUVCjbDfTPIe2cJIQ+v+2W4K4mLPTfhgIihidjg73eAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPNN4dDo;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564EC606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPNN4dDo
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so21427236c88.0
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 08:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796228110; x=1796832910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XMbA9d+TQq1LVT9wpaMAr+m9d9vnc+LSI51o1Tmyjus=;
        b=QPNN4dDogf7Ld0bvXwH0/1Ws1h8lVm6od32Pkt5Vh+4oT1i6AOAtzhXSMfvyhBoc0e
         aH0EMvXoSXJQEv914R9a6dkeQk2TUfbrh70azDel48XA5misfmOsfKtU6CfR+eNK0Lqm
         sorRTLfvYIDgFjWqb962tftFGvyE5xqdEROmxxdvgMctVcQZ6JkccqnpYos2M0mNBrJa
         xl8guwrvTX4KPOQ1Rh2aryW5u5UxNROGo0oy7fQQgA6o3wTvD8tBHiiZ30lGe8hcrf0d
         969V4e4edSQEorwn4xNvgmE9hgBZRC9jQfiPNIDBr7uEOTikJOUy2vkJUiXvBPIapYji
         uvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228110; x=1796832910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XMbA9d+TQq1LVT9wpaMAr+m9d9vnc+LSI51o1Tmyjus=;
        b=2JHZOqQRo1+I+wwuBDZA3Gpnp11ExrcVWogS/pFCv8WFuOUC0VxIm1BKRwlMCzAuwe
         fe5YI9JjznSdQas2HebkoiAs3zfKLMyQ3xlReRXlXrWU5fJM19tEkFuV02QwDC1Vqxuk
         qb7lWeg06Oork3db6mzRzQ5abI2u9fhY0eB4w3PBUdckGfznxuQ9G9QvyA6nfCybxUWb
         awttuOv/p3klfO3ExQjVn1DX5ojrZ60gnTZmIjvi/kogwzHPkI/id3DUi3EgM/zZmTgA
         PSqzfUMGPwse1qvSsWboLSvpYmpbBzITksFgCn1D+bdvj+e8xqoGbQ1w7gdXWEp6kj/G
         jzqQ==
X-Gm-Message-State: APuU4Z/0FKpj7zEI9QTkfCO3MMJVFOqTBDykX1MgwuniQImM5U9rFifC
	0Netq8tDzx+xTbCNaJ6DbaqnAZDVVVHOOC1l2D+njJtQ15hsGey7oKPB5HpLeZtoHcY=
X-Gm-Gg: AZFdTZdIa2dUmBpUqbc+CRRdhdKtZB5jWdpFOCeIhe1R2EsHu7TH8KBc1Ob74i3sLvO
	DcA1I/a3hkWcRyIg6ox4GamT0793vsl556eUgnO0hxRIrIYD7zjAETv36bhBNE2X8LbBdRW258j
	8JQ3oQEmLL2nIx2VBCWXvslzPTSJRfs+49ZWDXeskHxLHkksNIbo/B4l9dOq7e/6YBcn+MpBowp
	eSGLpRL/Ly9oz0+bcVfITc0TN8dStwvY8rUgtnYwIW/2WrBmxICH6yfOhsLb2l/8oRHRIx92bPk
	4RMLJQMn5bPm4Ro64Usn7k9MLyt7+KBZAVCIciD2SsYqIWKOtuveY/560nTr1iT49NOrcVo937W
	X4KmznpZKNTWhkrOfTZZnVmRZbmsgxQemD0Lx/nsq9ArS8ZFWlCBmgDcqryH2RfVgpkq4OJUxZ8
	BPFO66zNIB+XnqvMEhq6RFm0Pg5BQqQcj5DMT18jnh9wpZM2doNB7rOV7STeKORziPRsZc6Za2W
	xDkRmgDo/wl+WZeSU2cDB5A4xVvH3j3whT2431fUNK1hBTZ/JkcleH9ehGFjoGMsWhaObWmeNGR
	35sOm8bmcrtzFy4LtCvHZ4TFko/y
X-Received: by 2002:a05:701b:2810:b0:143:5cb4:30 with SMTP id a92af1059eb24-1b5567b3391mr33357100c88.3.1796228110373;
        Wed, 02 Dec 2026 08:15:10 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm91512049c88.3.2026.12.02.08.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:15:10 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: =?UTF-8?q?Rub=C3=A9n=20Justo?= <rjusto@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [GSoC PATCH v2] add-patch: use Q_() for split hunk translation
Date: Wed,  2 Dec 2026 21:43:21 +0530
Message-ID: <20261202161321.188024-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261120103317.160931-1-agab0323@gmail.com>
References: <20261110193804.76958-1-agab0323@gmail.com> <20261120103317.160931-1-agab0323@gmail.com>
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

Hi,

A gentle ping on this patch, in case it got buried. It still applies
cleanly to current master (566b6997dd).

In short: "git add -p" prints "Split into %d hunks." through _(), so
a language like Polish cannot use the right plural form for the
count. The patch switches the message to Q_(). v2 only changed the
commit message and my name; the code is the same as v1.

Adding Phillip to Cc, as he has worked on "add -p" a lot.

I know the release is close, so there is no hurry.

Thanks,
Abhishek
