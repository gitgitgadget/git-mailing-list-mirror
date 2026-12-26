Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297199;
	b=UgsSgZ2mdtgXvuEUCo2fOPNrzqCFaO/EUZ/C1MZ/oZqcNjvWBXJDbvGe3fV9tPoWWmXs
	 SNHzJBnf2Fa2b9QVzorc+tnTFbJtYNJd/1aElJ6HFgTu++Lg7BeWprg/lylyA35aA1jpT
	 pj9c4NFXJmG4gkQQzkjTUtsQ2/O7TRESK74UpQtHLjqYEo5iA0SA8eRPbAnKXRw1T3eNX
	 Hgp+d8M/yzcZ6ybr/cFIxmUoO2dAiy/GRbqanhQYaYsefPZ1zk+mMRYoaUJop7ZMpssZj
	 3wCaeiM/pGnNx9dQXdGs617lP2l49FW+JX95USn4E5iXwLTznnVMI2SwekImWVyWFPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PlZKoZKgm9u0myEoHRdgMcc2uzzGaJthAo2TuXob4w4=;
	b=wul2IOkkG8ohjymIGMhdT68H8FaWQOJeOqzuxuRjemJRHVNuJrCub2TKBbh/LnArQcZJ
	 YKjEZCyDgUFciLVClr1d02lyTtFjKsTXkX4FdduGsQimhO0pwxL5GwclmCNKBm+qUzZvG
	 hAGRK2bh0o2pKBWoS1OxJk+zXlHWE4jglKIzs4DC2b29+R1sNuKBkM5rkEmfh9V7nG+QL
	 DrRfEo3fza8mmb4fdvLv52iD7mWGIWYvrm2LVTvgByowyKi5Zq7C+D9AVOoDccitIj25i
	 LgHhgqRv0ZPrQbaM4W38biWGDrbext7wvwllZ2aWRraMTZDj7vC2r4l2TEPwJS0vZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfYAPbOU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFEC606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 14:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfYAPbOU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso670043f8f.2
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 06:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798297197; x=1798901997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlZKoZKgm9u0myEoHRdgMcc2uzzGaJthAo2TuXob4w4=;
        b=ZfYAPbOUEjVsc6ho7vly+XEQtr/4SL1O1vTgQhF78YlYSjYHrrkqV2dGeq8W3noYmq
         9tal46ZYcI3k8Nmo5pda3QE61hZgdSz+vpn+ApxraUnDGkR16guUW+CNXvY0iTFh+dqr
         XeD36ro+mi7ceHNcZ0Ar8TZD9fG/OxBLBuKp8twBqbvAzc0DLSBc5vDs1Gqn6uOmeKtP
         Fil8WKtxdPMWljO4nI72eVpeXxkRqxJDS4FZnn619ApBsHXpu/mF0SzumCZm0bWEnrpZ
         szDZwBpea39bPhNPCVj66smgD0WNStOPxF/UGeLM/zbWwj4HK7nowCtHxwOGY7YZ0yvL
         4R3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297197; x=1798901997;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlZKoZKgm9u0myEoHRdgMcc2uzzGaJthAo2TuXob4w4=;
        b=fhMNV9F8/aT8vYjfwOL/H9i6dpPg1lOL+sPlxYHS5l1RvFC5rN61up+e2nwX3LBAsR
         ARwC4YHmeKME2pqfl6bNJli2KyB0e5sleAFfaodHayDde2zlv7n9bTmzoab7ZNbE+2zb
         M86ZPcRMvE/tqyOC/kkoNaDthlbPuAznvR9FGcWvSpK7jpz4FOHb9VzkiSzyfuafgvd2
         qJxLDnsfeoKU0odBipDrkE/b0qviUofd3F3us7k6vlXcCKiAW8YnUvcYTB2z2BCyWV9f
         izreoLjHtM9ADvSB+V4JNrbg6h8azfAKpWEymFG5q/6SPzYF9su0zxXYlGfidp2urlRo
         NaFw==
X-Gm-Message-State: AB4q+uEbEMVRr8VgPl0uq0DWw2H+AHQ20LL7kroJ3GQGQEavtPy7BlG6
	j1R0cd+9UCms586aS2pVwLufBYcQPKlR5j9C/kFPyKR7DK/4yAdvmdBX
X-Gm-Gg: AZFdTZedb0C0XztC5ZoOpmWvfKry8umNlj4NvZWJso3A8XiIH6C/hXd9LZtr1PKbH7+
	Nx8PA8jlrc9b7G/WYAV+SYKTX9jP+/TBm03FXHET5DpoOsw7ra9jjij3eAnWJyGx3CXM+Bj5sKc
	ZMr46ZU8cjY/WvBTWIR66ORniyR7LCm0KT+yzXVHxleg5RGd+ECjoqSHCOU/CBg0/06I86j1kCX
	7QKfo/XYUhOTxmMrPmTUIXwSR9eZb60GqFHDydfej3NntsY3RUlp4T8+T2ojRNutRXKFJmz/6AP
	PfsrjKmH8gGmAqiwh7lepXaVZfimLRT80IjkV8gUyV3dJzlNCIVSvcYD5Ybh7gC+Mqg6emAIguS
	BDWL5jaQ2T96ZFhira34ytj9suwCrriu9E4fm5PzeV5dKE/xe4vVMgtJbt9nhHJKRuyR4MhECgb
	0pSATXXSRawUJAC9Byx3koQ3+kaUTN6H8UJJjoCqx+7Y0Azum/wrnHdkCEs/90QzIDDDEAaie1i
	TgC7lSgkfOXuaGGmIbVAYB3qzeGeJnYGGD+W0+WlYJwI2R8ARLSGoLUKE3UgkCvsjY4okorHftx
	zMMK8vhT21mtucSXkm7l4z/6pQplmMYPBZtv/mvNha+kn0YNvyU5t72Y9wzLtMPshWhsq4E=
X-Received: by 2002:a05:6000:2285:b0:4ef:eee0:2486 with SMTP id ffacd0b85a97d-4f00def0969mr23266406f8f.35.1798297196988;
        Sat, 26 Dec 2026 06:59:56 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm40874098f8f.6.2026.12.26.06.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:59:56 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Paul Tarjan <github@paulisageek.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v2 0/4] meson: fix a few platform-specific build issues
Date: Sat, 26 Dec 2026 15:59:52 +0100
Message-ID: <20261226145953.28387-1-gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axuxzyIIu6FsKW-6@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com> <cover.1796971361.git.gitter.spiros@gmail.com> <axuxzyIIu6FsKW-6@pks.im>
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

On Fri, Dec 11, 2026 at 09:18:23AM +0100, Patrick Steinhardt wrote:
> Please remember our rule: do not only post a new version as a reply to
> review feedback. We want to encourage discussions and human interaction
> on the mailing list, so it's good manner to reply to review feedback you
> receive directly before you send out the next version.

All right. From now on I will reply to review feedback on the list
before I send out a new version. Thank you.
