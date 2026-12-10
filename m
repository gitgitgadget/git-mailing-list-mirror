Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877487;
	b=nI66ObruAmcNL5JEK1cTsLCTOwRuBUKLe2kFXD4oi8z2b9lMXIkmwiiFt9PI6YghxBde
	 J04qX5uxdd+8D8HYjJXPrejmuWuVqqtkmEd2MGQ1+k3FXeSTkaeyAEzwW/YVRb9jELdV4
	 OgsW2UGCa1kuU1eoVNCXrMkIY5+juFh9bZBnEJML+hMIn/YfmUGAh+YDVbSxBrsye8xu1
	 d4pu1h5iSjjN0pxJRX0j7iST+CV6bVczmf5rc/sn+0vJhtPHJKItEpzGdMUYsCIj4vGAP
	 2RtErTrnFdv3uWsE+8APkQMQCpZ7bahB54bOVoVgbqj8bHq+mN9KKJxLRtjxNbeU13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877487;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=XnI2fITXu8gqHf+uusrjnlPhz62fM9WMi/1CBE8ZvSQ=;
	b=rj38U8nIpblH9cfwvFG3Ol5qmpcUHGPn6MzZ1QaAuWIRKRzTRnPNEn16pW6RqrtaPaZX
	 I5GuxXLP80cwiD/YkVXtvXCBOik+dBLHvXp5poAwBtnyHsQFoVKFzahlERX9UmsGlw2c1
	 fXWhWTqjRXL8fW+fvnBqc7is5DudZhCB4Q9oLBxf801XbJ8dKQciOC2FJeV2qlenH6r1U
	 lXiMSCChZDuPLAY1pzXJqSmOdtP1J0oIKz2A5IOuJg05+i5QRJP5zo/AkbDzstzG6yblL
	 nzuPnV7SCDOgU3OXjudczLM/hAUc4vUpBN49NKX70xFWtXpuNzJuabW+/YPbEFR0QGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="caSLvcD/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P3CzRG8F;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA80606A334
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 04:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA80606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=caSLvcD/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P3CzRG8F
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 1F5451D001BD
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 23:38:06 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Wed, 09 Dec 2026 23:38:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796877485; x=1796963885; bh=XnI2fITXu8
	gqHf+uusrjnlPhz62fM9WMi/1CBE8ZvSQ=; b=caSLvcD/sVlkv4egLbL10BBIeu
	XH5mEOLscOQqqq8P9H6+qdRDh9W3g+1hMxvvoxEpsozEob2yK/opsg2+CY9AlMTm
	mXTrYcS4c8+e2CORTJ41fB0gYQBEzWM4MYrWfpO3HqdzUbodDl2ZrJio1tUKhQMJ
	yNkQNlIrfZM3ud+ui7b4tel3SbzUlMwpCX7JtvbeSqU46efbet+iqfs6sfvLdbrM
	KJe0IZktAXchE89WUge1j53t9oMQoFfmGL9NXSGzVui/p1g5J4+TNFHVGJg0OkXd
	DWPYZx7hokzL9hzJarCxtgd4SFb40YgZCVkPgwt6wtoOzPtujPh+vPE3uF0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796877485; x=1796963885; bh=XnI2fITXu8gqHf+uusrjnlPhz62fM9WMi/1
	CBE8ZvSQ=; b=P3CzRG8FmvYIMdq5Um5PPJINTcZbtl4ESgcuuo6yiDaCHtoKuFv
	3A3WugEH0kc5mCKPHHRoXMj9mnb0fkR1nLD2zmkTIKtDvqa7yfpqJdGRlBwPAxgI
	wihiNA5wcF33U52s8yqSVqOA21zdJPrZeU3XDD6XyQrtO0B721fmJOyExLykonOT
	1P+ogAhOBJLtXlUVKyMAV7d21p2Ykn7DjQY6oPIL7tz3F4AyAGWE+G/hlJspBKm0
	T9dsFf68D1HBCMPRH7fVslQ/Ay9nwynDgLgtny6tg63Y13N01FWWV6p4HHQUB+YL
	RayIe01AMC5wEi8mPriCCZo9xvSfdNr7ewg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796877485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KzfWXngR/UKgQU0nxhwt7EFwzhXPeMZAcrYiEMeTzL0HHhS
	xzIaT/BzReCyrdZ8Uo/Z+m/s2V6hJFFI7V81/Xae5PYXAvcBpIEhLIyA/gjGvDmQ
	/XPBuJh1d2ukV+s76YvSQfzKqQhBOVa2QeZEuJYL0ANHKm9QFyygOsJvfMUfx97o
	IOE4fxTD/da7pPnLHIIe6jy1T1QKgQ1pKkJXzcNtAHWWrX7E1iBzNY9+K/BhJUl5
	2mE60TJjt5fmiS89Xc0Ezm1cb7NhbvUFK6k9ccllQjmOlVvODTyEQcw1t3afzyfi
	pCnTa39RaypxPYn8WCoRQOAqbLAvs48thT8TCyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ayab3uGkjVznEsGh6tWEDLYApyDt80qwyY+NdWS8WEo=:KkNxxS2SUI8qT96Lmaw4vhmYFYRDYLaLv2sOUN+nENs=;
X-ME-Sender: <xms:rSwaaxGnSy5Drza7g0UisRsxAG8E_IQx_e2y6-_i_U5CmDPOEcN7_Q>
    <xme:rSwaa4lsyW4ysdli9Z4y9HKtothv40ocJnj7cjvNRR7whTEHadtdov1IubBr3Vmq2
    SmFqwPprcSqWlTopRfhhuddvur_1drikiIq1K11Djj2O5zIHE6fKvI>
X-ME-Received: <xmr:rSwaa1Yo1uo6WKxdTruQd0CUqebh9DMG6eY0V3LlqIvrHztjPplKPE4qG_jkXvRaM5XtVG0_ncqHt_amWSDWIy6Qfi4k3g8U2UB9>
X-ME-Proxy-Cause: dmFkZTFjTl5xIPaeO44o4qtUQEHWMAym/4gIPkY9kyy3Bjjx79sHhqv5Zyz0XH+X0dZ+13
    HizqPDkVmQgEwul1iReo55+Im0JDSubGEnd9e1k8Y7h4ZnRvEz1zHW+MfaujO+WEkPL1nn
    yv51iKYCy9Iz2zafA2pUlBCQoLFbUQv2HZn/ZVHCGLy/KgkrDM77gBYPWe05VSLuee4YnR
    0lt2XdpFFO43DzM3f4K4r/T224YfCq238RBkcxT8x6hx6/FMIoWUrYLe6uLU7/OODzUxHF
    51zH9lGWrRW41U80cVO7L8/qJ7oDpXlMAKeKur3S5iJwpjoN7o+vrkPoWbSPUDE8gI8RsH
    2J9jj75lphSMuuf9+wk+NwpG3bnKyFFkF3uHJDg55dfE/U2Om7SfQtstL9Wiy1gWjlZVMw
    LD9vzN2EC145dsJuSrXpnOAkBd4EhN300L5jABjniIn5F0/Wev3wL1Fy8TyhuDjVp2YgZy
    CM8nBFbC4FaeS5/6HqQbbKBY73vcknMbP5bK/shzJm0kRNA/36f6PkR/BfoGgT30TWlVbI
    Djpie0ejlFwKI9jsHfvwqIP4aYotEz8g2U/vrkG2EMaFfZWi7X2ItqGp7pE1m37amafihY
    19b6N8fiuRrmXsJnOoiTQWkW8+0M/KkiE1IRiB923cjA8WwrlPifO0cDSrzg
X-ME-Proxy: <xmx:rSwaa9HeY7cWhPGCE89hPUJfnU_vdieQCd5vwUAU1BJyVhcRmpBh9g>
    <xmx:rSwaa2J5Fr7H1Bfb-a0rd3l-hGdYImEHQES-gI_ujyp7eIbSB7nrNw>
    <xmx:rSwaa4MaRVW8RAE37npA7zfSrmhzN0_khVLD6I8fVMBAgXu3up3Apw>
    <xmx:rSwaa2lX3OJ4r0v0dupHuMBahgBlS9pZLMzj9Z6jTEcbBTsU0j-QVg>
    <xmx:rSwaa4bwpf7dMabnjKaGgsEUwZIiA_ZA4cnr6YiuU7p51KVh5ig2UnDh>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:38:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Phillip Wood <phillip.wood123@gmail.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Patrick
 Steinhardt <ps@pks.im>,  Harald Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v4] Makefile: let ccache cache objects built with the
 precompiled header
In-Reply-To: <5e61e9c3-b7f8-4775-9041-6fe56ecbeb39@gmail.com> (Phillip Wood's
	message of "Wed, 9 Dec 2026 14:33:30 +0000")
References: <pull.2464.git.git.1793104847288.gitgitgadget@gmail.com>
	<pull.2464.v4.git.git.1796723016575.gitgitgadget@gmail.com>
	<5e61e9c3-b7f8-4775-9041-6fe56ecbeb39@gmail.com>
Date: Thu, 10 Dec 2026 13:38:04 +0900
Message-ID: <xmqq1p7poimr.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Phillip Wood <phillip.wood123@gmail.com> writes:

> Hi Harald
>
> This version looks good to me. I tested it with clang and DEVELOPER=1. 
> The cache is now used when switching back to a branch that was 
> previously compiled, even when the other branch rebuilds the precompiled 
> header.
>
> As we add -fno-pch-timestamp even when NO_PRECOMPILED_HEADERS is set, I 
> also tested that combination to make sure the compiler didn't complain 
> and it seems to work fine.
>
> Thanks for fixing this
>
> Phillip

Thanks for writing and reviewing.  Let me mark the topic as ready for
'next', then.
