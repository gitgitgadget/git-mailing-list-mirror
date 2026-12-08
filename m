Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739064;
	b=A8Z+1rgP4ZHN6JVXXPv0tU22DLbK6za8ZradjxSi4iTXY17bxj+4u0EP/VcH/8LnFf4f
	 dDpbzgxoeExpw98u/BZsKyxrMWqDxi9NjwPJ2hvLajdavaNDaN1C5VEQVvLhbs7200bIa
	 WYjIm+HmjiqSNJLhTwUWd+1NE4OtamiiJPYP3Aua2x8ngdNeAzxd2nWZ/i7I0JxgNmQwK
	 RY0VDepWifQsSlLdCqLsIjv96FNr2IG/PdX+DCZ6vCUXI0A371iQyqFlcbmgxBz6FG8nX
	 xeBPJdSbipmBNX7IrrH8yB+OlANC/XTSC6drVjtPKUjwlD7+KdERUANVlEFYXg4Z+Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=crHiJnIWECOojqszjQv9hYqhBgFsualQ/PXDhR/5YDM=;
	b=1WQQuF7kEpEsltKt/6z4W4I3J7vOh+BSt+J+b2dnbWG55xfN6YGonLMg35ZEbJ8g2hxh
	 gSauCNso06CzbARNbeQCKWox5b1Q+wg6JcsjpYeBnFnOPoUOOgo/HMhY7ODPL8YMos/bw
	 PVy8M4pTQDPb6khCIORPGfyPl88lyFFEfuRR9Q00mxE7hkZkWyxOMtCibSs8jRUaoV4Jd
	 q/HJI5JyLrTh7dTwGD3aR7jgHS9empV2EjUDnlLlwhsmdBs0DWn+gb/I0Tbi1fU8SDitT
	 6FvKXRaC7SF9iZ3gDzHLYsXpZMnf+UsP3s0G19H8zVVVkhw4cfj5T69lDIiJJZGiB2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iq+kxJmY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3517C606A686
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 14:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3517C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iq+kxJmY
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so936331a12.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 06:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796739063; cv=none;
        d=google.com; s=arc-20260327;
        b=KEly1pI2IhbP//mIu4Qjn+jxfcIuNTAsXtIFPvcAd1jekVIsuFO8U+ITVmO/SuNZWX
         cFmn2Y8BQ95qfmG5q4ClmLktV3PixKQB8jXJdC0/Mibwi/nALuRwLI2kzu25ZgQYZorH
         pkd/Tf3q2iyo8dw8NN6Y0LQcsZKe3aGn9+D6NZ5k0rzX3nUkkdJ/P1vEzGDOIosijEkH
         fS7sCKmmnTz+REXxQX+dtPtf3pUh/ay3LlURopPxWKhHNtCCGpw/pZCk0aTe5V6/iYUb
         OTAHgDqVxO9QPgM+wqwZBgfPUhs4Vqv3vnMcTKuT1ksXEZTabaPIslSB4k5Asq29LiOX
         5dUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=crHiJnIWECOojqszjQv9hYqhBgFsualQ/PXDhR/5YDM=;
        fh=GwbWeIw4Wlz9Ab5jVLbHKS1USPtAlKP0aaOpJENeXN4=;
        b=Kt2+srx/Uj3rXxjMl16l4WAPKga0HJIbGxc3Bn10xA5LiVcPOdg5akE1zkUSVAsJfq
         EL8kOvlnMPaarHHFks7vio3UenDJShUQGH1nnQyiqAec2XqjsWmq3yvfeQgh4GIyhgfY
         bb//X7DOarYY/SJDOdVDsuREWIaKpTu/FN+3SfBLM0Qkev5wo+e5Aw3qPC4VnERx4WTf
         BVoHw0U0QO3SqpbSsJtgZkXwHMlXe+jhi1yWKBz00DV8KZwEzuKvlRbK8kqV901OPrux
         rf2sLscJMY2541sNzRzs4IXBFYQLNmk3Sn5Rt/bLnI7QykninijguDobFpNM7fY2egrp
         tPUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739063; x=1797343863; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=crHiJnIWECOojqszjQv9hYqhBgFsualQ/PXDhR/5YDM=;
        b=Iq+kxJmYf4vOSyVYWUhFCTOuvWzSxJSvSw871s/8HZt8AgU6OrdqGItw/h1+Q+X4lI
         lLCfTpPAGx3eSGy1vp9dsBDKvDN5RSxIrvmhcoCCKsOQWYmIbSdrk4Ukv1XzISZ0YJ9O
         d8iNNGKM1x+0XGrACLUf9AgFckkZzf95vXKDUGT3usnON0zj0uVFIMk2VZ5dKxWoa3PF
         Hl7dEkCC4G0uaVSyg+IQz9iMawkT0Wrn2O6CfaBR5wglhRHnWZxIYIFf/6wNFsJbmRt5
         IBjSMsmFFNyz6Gl1WKCmfeQUzur/n+bhDAqGeIUrf6qIt0b1wBkBsggUS9WJ5/2qkBwO
         EI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739063; x=1797343863;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=crHiJnIWECOojqszjQv9hYqhBgFsualQ/PXDhR/5YDM=;
        b=vozYel+0rNC5oSYa9fB4AFQ5zxAkvKxbGxvyQl/4NBISRtPZqHzzPlxABz8b7Al5/I
         7nzrXveV7Wd0r0IRetcrcl39XGe2Q2PprLITcTE6ggRqguIhSkFZSz2sxwf1MEnYeldL
         sHCWqPoqGWFek6e/MkJSjp2+ExJ63Ki8eOaPkez8V0K+UqlL0XloSlE/JH/VwBNjBH//
         OKyso7EWPP2FyGU+nv0VHCCxHh6cr58i5L712Qlf8LAr+Obo+CVrft6NLbcArib1WTPR
         RrJHui8G3YKrj3C13FgCN6QNnAyAYXUNBIPxJbo7zjwBIzsqyrOUnatI887eUPpsvoBS
         Fkqw==
X-Forwarded-Encrypted: i=1; AL+hErFs6kLczQHc/OvXLy2oXt9Gpk/KawfGL2kkd4exA3qyFONXF4RgEpC6GgXHeKieJFaAcX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z98hvY4N4yFBDgi8FJLFGEX/a2+ey19oRgYxQHFf4UiODi9Lpsp
	PnbIgMRh6WYF1LQJA76Pn52trFOp/8CRZJekTxfHrH6xFx8n/hweS7VmO7b49r4tpgWjVm47Kep
	SviKzK1nt7OJ+sAuHulizF0LeRI0xa7GukyHr
X-Gm-Gg: AZFdTZeDVxr7Bbxck1+hrb97epE1mAJiGTpcdEURlk//rUhyH3AyB7gDLeb0ho3J6Zn
	o6ErIt0UnluiudChnhW8LcwTVWrMYde4bNDgDhxBbzojukmWYtkT9yDRcWkFfr/tx3NnyxtiieE
	PfcDnxrQgP34l4pRVRfUwULNpDQcBX/C4JD9TnEkl2BPlLhgJA8lXh9fTHZhu8n4YRpfdwPr+8q
	yXyC5samfje5xdy/hJvReLysHVfta9NpeD3q+HLv8FKCt4508IFKyYEht8Cr5VrR6u3QdbXpuAQ
	DFN58fP9Aj0GyhKRAvu1Hj6X73RkFgmLy2rX5w2v7F/GrLmhDHxli3oWU9XhFU3QvQefHkiT3mn
	oGlj9bVfgD3uFivUizy5rQmourxUe2Ay3lCJjMhAs3AZEX1I8HBzgTJMqET1ehGjSK9Ysp0dwDn
	SgE4q9nT/KtOgJWmjW
X-Received: by 2002:a05:6a21:7794:b0:3dd:a006:ed90 with SMTP id
 adf61e73a8af0-4156193ec66mr11217626637.38.1796739063459; Tue, 08 Dec 2026
 06:11:03 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
 <pull.2332.v2.git.1796639646249.gitgitgadget@gmail.com> <axaxvPPYzRcA9Gn_@pks.im>
In-Reply-To: <axaxvPPYzRcA9Gn_@pks.im>
From: =?UTF-8?B?T251ciBHw7xuZMO8eg==?= <ogunduz@gmail.com>
Date: Tue, 8 Dec 2026 15:10:50 +0100
X-Gm-Features: Aa3M54ocv8Q7HeEe8sCFopaK7qgk2F02UgzHzFinD8c3ZxjJXOxoMvCVrO_6Eig
Message-ID: <CAPT+ZcrqHTBor6n18a8rCR0=WVa3V6ye7-xAeoxoEQ3D1Wqm+A@mail.gmail.com>
Subject: Re: [PATCH v2] refs/debug: free the wrapped ref iterator
To: Patrick Steinhardt <ps@pks.im>
Cc: =?UTF-8?Q?Onur_G=C3=BCnd=C3=BCz_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Nit: this paragraph is overly verbose ...

Yes, I completely agree. I've simplified the commit message.

I've also shortened the commit message of the related ref-store cleanup patch:
https://lore.kernel.org/git/pull.2331.v2.git.1796738832277.gitgitgadget@gmail.com/

I'd appreciate your thoughts on that one as well, if you have time.

Thanks,
Onur
