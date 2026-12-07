Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658670;
	b=vdoc4ykcK2v+61H8LabU1mY+QmwK/m4761cpn4N7xut2k2fProwLA12veUREGxYzcsPo
	 mHMWfsalZmR9qm/0SRMbH82IAYIUPqvMj7ruLJ8J1BLOPBSgVWSDxZXTmnbMRsVR+nRhm
	 PbQXBE0OTg6f3vpjYeKzrC63MbYN7UA6ZnIHPTUZ6ALXumgTB7QyGPy71yNt6dUPnL6/3
	 RcDZHjPHcfprj/iikf5NCMALF7OPQG1+O97K7HVpsQ6bErrHfXlMNwjueU/GUclqlsnFE
	 0hrRy6Y37nKvTPzytHd64JMnNEvyXJvARuId84pq0iZaAizUdeIwzLXLrTKlFbR887w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VLyMWJpwSbE5pz+pcxcnt/C6vz3WE4XOfX1sdp10rBM=;
	b=uRHIxXHqM83kD5MinbLoMHwGaR/BRaofwcAWjC8gBX5O+P2Wcrl/95ie73O6Jytu0RWu
	 NnZ/n2LHqOc+jXAS9/o+8RZXe1JnRvmsxJ91laRqZCGLoYI0iZ9yoHdg9KFohj0PWw97d
	 XtaKGqm6PCO6xT2v+KkIqJ4NGxGjWjKT9dlTzW61zl+16jg4HFa6outdsJKpA0QqwjtSz
	 o6TWMvi28sHvv/OOZYxhW+oKgniAbWrTLMBWEevZCfg7AQ/t4Rk3SsAHbumN5sj78CGvq
	 JxQPDIbn/nnOpSxBY64TMz4qL2kkp89zXxkHP3/jbMLd3ssx6Z7pjZ55XZF4pi3FlXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t82UB+7M;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D427606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 15:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D427606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t82UB+7M
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so5604058eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 07:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658669; x=1797263469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLyMWJpwSbE5pz+pcxcnt/C6vz3WE4XOfX1sdp10rBM=;
        b=t82UB+7MyL7U5rdWBL8rOq2NcHGKBlXO+TQkT+leEyR3poAQIL/ZMve0eXWfQ7gbVU
         cjHGBG/Y5aVHhsPU7offwLCcjCWY3JKesFMeXafmPXku1bnkJDjJBSDZWq8tFEAI7tIp
         5wLgTigwvxcRH19UGRIBr7iz7R0NS2wV3GSqWIW880CdkJaVL2HC7ktNWkSE/9RiiqA5
         vazHiI80zKBOgBg0TzQZHnspWZCjHzbRGlsFfTni822bXM8RGk8ZhP3IQJA4Wah8PPL6
         ABc3X0qYrNbUgDXHSY1SM/6n7GcDHKUvnffd/bNuU/oRbDiA3ZIJyWxHcplW9DTC0BvR
         cfhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658669; x=1797263469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLyMWJpwSbE5pz+pcxcnt/C6vz3WE4XOfX1sdp10rBM=;
        b=LZsR2QrtZP5dibudzH0diXWLq4bt2oKsOueHjLgsO+5qZoVVqlgW2GOn5eqB7a5v6u
         oeGr8E5+rEtMqHogRBxzaBHbN8xW63Xdq5yjoV2dB4KUMdgVXOVJH3+B55QoOQGmIbX9
         R7nZ5Yx08f/kuD0uqVmgKMzzjEz7sr2sqFw9ql66p3BfjKux1tbuuaBHli10otpzzee8
         LYjNIz9QasA5o3M6b6rf/vzt4qlWjpm4ipHzy3GDTaUlHOpEiFJLsYPp1GQIwiekWtIg
         mqeX96NDoz1ctU4ITqw/WEnDWJ0Oi8v0W15j03kFL7GlJ5mv4BgWq2fJU3GZncJW4h8v
         W/GA==
X-Gm-Message-State: AB4q+uHGX8h7GsqiGE/BThrt5BvkjUogj9SGayzxmEqySwIcebthBAIE
	qQeC4EgweLuu+tTNOWYDxp4dtBz7KB7VB5MBtJdo4vI/1j6cOB9x4n+a8s4/HZa+
X-Gm-Gg: AZFdTZfHgj1+Ekwg4ixBkd301JrO6CQp9LcVsSipdxaYw4BcXO38uaWBLqasgHZmhq8
	S0yuQRtuLhuYgVVHr/vnpgGq9thFPfLbyVNn8kHGm8xEtWWBEmjm5SY37lxTHCcx80+4RxBrCuJ
	eeFITDuW38XBnv7C1AfADlBZy9tZ405ZGy3bsd/AZs8gWgXWdMC5DU9SWROh3AkXdl+p/SS4U+E
	nITij6UQRylQJ6NoQqg6p8JkChoFcOQKCE/B95S1K+G91pX6z7MuM+mSJsg/Omi91b+OOl3f68W
	KFrNjJ7YVYG5ZT0DqSfSZJb86BKHOCZekVgeUUbu7tXJUdV6HYwKcpw5nHtr5OzRuePqrJNuaEw
	PikB2auSCB6hB/1oQK1sXE3Y858gw5yG3wfItkHqiS3xILgKYXBAGooAx6gKxvnf0wCrmQ+E4JM
	U/RPnVsgmFzOrOaCOf7AqZ3FY3NjpfpudqfqB9u0If0NyeMdLyDDMRQMXbY/FA9au+BKNbbRpoM
	xqyHmJFPc5x9XOOW5wB5LKVC5ztSzkp2w+mYGI2dPlscAtzkPTCQmdZ6SgmJ9/oW/P0UxtHNbi9
	tksMoU47xSTn0ACWTIofQ10Lzs15
X-Received: by 2002:a05:7301:4b06:b0:383:50b7:1d78 with SMTP id 5a478bee46e88-3875221a31amr9613968eec.40.1796658669053;
        Mon, 07 Dec 2026 07:51:09 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm71345630eec.18.2026.12.07.07.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:51:08 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Dirk Gouders <dirk@gouders.net>,
	Paul Tarjan <github@paulisageek.com>,
	Junio C Hamano <gitster@pobox.com>,
	Eric DeCosta <edecosta@mathworks.com>,
	Marziyeh Esipreh <marziyeh.esipreh@gmail.com>
Subject: Re: [BUG] T7527 fails with 2/70 tests
Date: Mon,  7 Dec 2026 21:20:56 +0530
Message-ID: <20261207155056.24446-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ghzeuhzf2g.fsf@gouders.net>
References: <gh1p8cmwxf.fsf@gouders.net> <ghwlq4lgth.fsf@gouders.net> <ghse0sldeo.fsf@gouders.net> <20261206130327.501973-1-agab0323@gmail.com> <ghld6218es.fsf@gouders.net> <ghzeuhzf2g.fsf@gouders.net>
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

On Mon, Dec 07 2026, Dirk Gouders wrote:
> I'm sorry for the confusion: I read Dec.6th as Nov.6th and
> thought your series was sent well before I reported the issue.
>
> Please excuse me.

No need to apologize at all. And thank you for testing 1/3 so quickly.

You did report it first, so if it is all right with you, I'll add both
your Reported-by and Tested-by to 1/3 in v2.

Thanks,
Abhishek
