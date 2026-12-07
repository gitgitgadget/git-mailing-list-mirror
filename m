Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657090;
	b=Mr+IAD5cPWybDwpal7f/6qn6m3a723rIArfSqgelhZGGcztnauCm6qa9RF4bzZqpdIuV
	 6DZz879IOfKftpWlJhot+7iE0HCQidFEHW/CduKaeqaDbN9jBJrQluvavnDQjMYGzXF/Z
	 dfIzXw7i9XYY37Xv7TVXuSl0TOlgxHFCGeHEyRRU7BooSYmrekonOUT2FY14AYshbVyLF
	 FE8wbyFodmgM/1vFYvXugyZhLsq/cITRXVsxQ0DwZdCyl9NBLwn+NeIUyoVA+AwG0Jnjb
	 H99pVPvWVqsQn5U9tOV6KaOetmkelK7JiknbFx2BqzWchxbByoVZJvnx8Km59stB6nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QAtcbk3JGv6qPtlbO32LY/gaYhD17cY/1st9qM0eawM=;
	b=H4f4ERUpIotye8ZZkuK8y/eAyOHUZRENH+CQhegkH9BJW8ty/yThdpsTl0Mo7SxUenwB
	 l+3qFeXmQ2MErYVkj6MbmtHDEL1jOc/kEPY422+paQLads3hWmRvIO2SEYT2s3rOsU49z
	 KW2QYlO/ZYS/zNdSdzHVby4w0zfyHGusQ9YnVuxJBvrUDFxVrjElTAVhzEKYAtwMzH0C+
	 c7r4Mcs5gn1TsTJ+SRlAuMBzDjig5rmum8JmgPJq8pvhNHvN1ipPKyiH/y93AOhL1LG92
	 bMZUeEDyeA0XCzGxs7X+6xlqVysv8ZsZDdmbJuDsXYiap9kuQxbp7GUfh/GKMELgI5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKlRdndZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC38606A68F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 15:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC38606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKlRdndZ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce16016c6faso172696a12.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 07:24:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657089; cv=none;
        d=google.com; s=arc-20260327;
        b=UUUJDXFBM84pKwxxMiYjJaOZJ0Me0Rjv9Uy5IPdCr+VG1YwMjybpjNbJ2KxwiQudIy
         7rPZ5uGKTI7PhrkDo68/lfCf4YBFtW0lfjQz/4LQjgL8opGinxktMnNf7pQtO8yB3oKm
         9+65oqnPnoJaor8nfSIru1ptvwi9rRkt4K+YWSljDscxkFbhfd+4bn/WyZgFyqtyrJ1Q
         SVG8zqjTRBwlcuy9diO/QfSYkH003zUet5wB/JxDJzkwFI+EkO4dt4jBeRArwb4Fm/Iw
         Apu1nB+roPgJpfFINFaDmXU7de68ZMBV3Yu0XtzcBBkJa35g/R7K4ypqxJSBk2xMyKUe
         NhHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QAtcbk3JGv6qPtlbO32LY/gaYhD17cY/1st9qM0eawM=;
        fh=yuNrbKgiMuB5bOM+b5m4P6OZ8QtjtYd6JUhfOK08N1w=;
        b=hWBC42UUgO3T5trjJRQZlMZ95ic89AH3t+63spIeveBzdtydlH+hoicfebF1EDPRsM
         mytvhZe1ZBGOy4L24lNqTitIjvRdy76MZObK4T0jGj4Baz923mGrMCdn4ll0NXeb8jhC
         bsYYgGPqq2AfNhfssiPBsTqJH4HztV8t1FkUzqb+PuU2HUduRX359SyNTltSPBUAb/U4
         S8v0b8bwEVaDSN3Hpn0aimXegNy4hpgHYoXSi2uxbStzg3XUC2o4Nn/+quSvBSkPqYFh
         oIkGAgI5j/JWFgJu7FzWe+7i23ksDKLm1JglXvkLt3hLURXh2syhc5jAxG8xssb+LrS5
         et1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657089; x=1797261889; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QAtcbk3JGv6qPtlbO32LY/gaYhD17cY/1st9qM0eawM=;
        b=rKlRdndZtMNkAslGXVt8kuP9jCMK3jN4ievNEXz/HKDCZmX66/4nGjkrblqz2eQOdY
         ZkKHfuv5m0blBh2ql+cIjE/dMIC6su6Ln9zRwSxJxVC3xPdVPwLiKH8fYfB5GReFYfyB
         y2fe9qNa/+cKJFIdvMA/9VyU8P9d54sc3ekW1ivFYXuyWe68WEzqJuLaBVkuaOIN9dqo
         +XTRDtz7kC8LlRtWnJlPCdw1E1hbgwqaYpbIZ+XFKOCb39rGnF33DBYzfzjR3MgD/Ap/
         X4uHZ66SQr8Dpx6DC9uPJBVERzo1GNGUKWsseXP4pzSdmvKsoed/w9NK8eFhtvb3pp+W
         9ETQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657089; x=1797261889;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QAtcbk3JGv6qPtlbO32LY/gaYhD17cY/1st9qM0eawM=;
        b=0TmgGYH2dvtKgGvQiA3qx2Q9Ly4IZZWd3NpzRhB3sZJsS+Fbf+z7KrPD1LfEVwVLdB
         mHCf2P+zZbybfg1dqZjPNJMiD4IaVS/nigVsp0omg9M3jF4T4yTXoQLvSBiLKBOwXYDd
         iiAWpdM5dcJPBm3UJU74nWzJWsgR1i0lhb0VxnYVPuZmAz6lCFI6gNt37fwjj5Ife2Cg
         Ueq4fiRY3nrO8rJqtsrg4213UY7IAMTJIEme9pmlsJjED0HVElhJAkv2AeLB/GykxaLC
         QHLLdyd86ckjsrbT1wpLMTZ47SQLRqB2dbY3jtHV6AGK6qkuoQe/D2pddslrR0Uc2S8j
         nQ2A==
X-Forwarded-Encrypted: i=1; AL+hErGUubrGbj5E/TxVeWG/d3KyF4aSn94VImsvgcuUuVu3G0JqNcMlQuMw/uE5I38p+YthUAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lCeqw2i32WVw4utulhXA9as2ouJnCVbYuvrRCjW517Z3AKCPH
	xalWLJm0X0BHqkVs7s3Ms+S1wW/fKaBoWzA9v2KI0GgsgnfudqFPM03vFDcE0aBjSLcQzVdb3MO
	sxGasTpCoHTK0qmS5uRPXy2wzr9cwopn778te
X-Gm-Gg: AZFdTZevRdWB4iw3Z8fhe6/WkpB/Eopc18f2+hg4XQ9XkfhuxsxAqTlcnTYTdFDvs9+
	MjdPbppNRA8asHfGCwtSWrjcJU3EKatlLtYvSd3JVaWCvglkyyGtXxpMppd+TIf4+9wu/2HjLTK
	kiSLCbofUqtr8dzfCwqBGrHTfcU0vH4PQUOwDpABDJrmyKoa8yyOkloPrJc1OH6Pe9Z6LYIxLWq
	6BVVumAgN4HQeZ4r4bIZrID4yf6tUGwlWTrgo3yx9QkufXWqcsgRHyE8x7ldjvhnP2cJcPnufJo
	ejjm1k8MUV73gkqTPybxifbGAd851TQPjfzN2f3zshHQiAYzmBvjBgvk9VyD+KC5l91cHKt4wcE
	f0OqiPd4ON/gnCk/A8x7Fw99MPD5K1EljCOY/tYSky7J697UIUzAqmcatBK8F51Xzhii8ajU=
X-Received: by 2002:a05:6a21:7010:b0:3e1:8563:2a2c with SMTP id
 adf61e73a8af0-41561f327d6mr11225380637.40.1796657089376; Mon, 07 Dec 2026
 07:24:49 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com> <axafjZuL5afOfrhv@pks.im>
 <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com> <axa8tpQuG4HCM8lJ@pks.im>
In-Reply-To: <axa8tpQuG4HCM8lJ@pks.im>
From: =?UTF-8?B?T251ciBHw7xuZMO8eg==?= <ogunduz@gmail.com>
Date: Mon, 7 Dec 2026 16:24:37 +0100
X-Gm-Features: Aa3M54r42X0nMgRJBv81UjcxbKEW83DnFHR_Fvrncu_m1aqzpE_iHuLplru99cY
Message-ID: <CAPT+Zcp-OW5Hpdz7iUKX85Cy=cRDoFvMurR5B8nNT_aGtZBfJQ@mail.gmail.com>
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
To: Patrick Steinhardt <ps@pks.im>
Cc: =?UTF-8?Q?Onur_G=C3=BCnd=C3=BCz_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> So it is not intended to be personal ...

Thanks for clarifying, and thanks again for your help. It's of course
completely understandable to ask contributors to write clearer commit
messages. My concern was with the tone rather than the suggestion
itself. I've updated both the commit message and the comment, and I'm
happy to address any remaining concerns.

I am also reviewing my other patches to make them more concise.

Onur
