Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175345;
	b=a0ePQfIFeNSVqegMm2G8dhxfTNWgiKr1SpuU0Lc8OzMOM/VXgjXQUqx0T+3rkqhxFsdh
	 WOAMLxgK7YcIwPJMTHBD1OfEk/MiC/Gq7xwtqmkYLT2tVSyKCEwRRCiQUNdzG79R0S0UV
	 1fHtfdHIOB9nNvdgOmUz4H2cPmD6NuVP+9NiQD/yhjRbCuKFN8mgH7gBti2AfxxL6Tjjt
	 DLSc7f78z6Pn59Ao1JYBWbUd7kpGdjpM/bXWZYwK0sLHLQHgLbmhqzGEz57A9hfutV5nn
	 SnFur520lfD4YFraASmjRT6lfbVXzjKKiIHEtGshP5PJrDqOJxV7qkfGuiYHuBJI17Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KNeoKOQL09sIfb7yDr97uUlBxhtdcxpQ138cLx2OwIw=;
	b=Xj3eD4f23x37SbM9InPwg23JnNHh6F1wL3lTfGix5jTOmNbHQ7V9JU0xl155G/9aV3x3
	 DH8jRmgPLZg7EzyxSrZ0/syTifr59+kpFo1ooYPOJZVdXmCf7WhrYhRS9kL0nXRIcThSc
	 X4PYubW3qSMPHh4eot1oB6ltPXVtZm60sSkoxhF718+GH0W7DeejEfzmGnAechPdFUMx4
	 k95tK4gsB8JsR61HPDohC7138Boi574IqQrq1ZqK+wwSvjYHl5f8MCIe/cLv7JgoctoX7
	 cJi2xWwpxqsO41tNlX047QhZsfLr0rtUanGw4MpG3cj+8j85bnP97RjT8J35DtaIUxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kanamei.com;
	spf=pass smtp.mailfrom=kanamei.com;
	dkim=pass header.d=kanamei.com header.i=@kanamei.com header.a=rsa-sha256 header.s=google header.b=CZDZlQLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16089606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 01:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16089606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kanamei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kanamei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kanamei.com header.i=@kanamei.com header.a=rsa-sha256 header.s=google header.b=CZDZlQLp
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so90501eec.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 17:35:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175344; cv=none;
        d=google.com; s=arc-20260327;
        b=Rc+lqRWQ2+abojb7NSOd5CsM5A89pimSAR47/g9rsKTC0Qnm+pOpoB77QDWEWKhlTl
         f30GmAJTsmvNXOjsfywfM4gFgfXmEn8yexOPD42Bldv6dNyaeb03TBCPMYy23oCKiaz0
         ieCr6kciez/SW3suyagR9XYEau9a9sF4bSW7RQMluGdSbz9WHDFleabZiAvaphn38Ni7
         O2gwzKN+2UUYDtADUEh5ATHozy64HngbuBxF14eUn/aBi6+zYFB/tdEqTyE9/EuFefgO
         dxtFw5bXAJKpaYLaoe1G2jn4Pz/hABerINc+yv97BY7yqL3MajEx7gGZqS0sf7XWJEJP
         ff1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=KNeoKOQL09sIfb7yDr97uUlBxhtdcxpQ138cLx2OwIw=;
        fh=wCklcDyQjGjEq5wc9SWqAWKIRtf8u5tvLPVerVg68BU=;
        b=cRQl/GHdb7c85XW9FRzLtUM4sd6bniyP9JdkK4GGvmuoleP1RicaZyfjLTWL/Q4nwj
         PTaqms5oNA5d/mkP/7Tuz3PMTXY6wyfst9gkhfjsz32eJ343IzDOulT//mxnkrqZ/0I/
         O24sApTkUT8lSheIxCqfXe/A4LwmAELn4JfvJU1mTbd0Ima3RqE2jxNcX/UbEeaGR6e8
         bEhZ/etoZQiohVg9gwjDE5A+gmwUtGKNNmF3nVC2ujmtP3oGoYgu9e78seo8CCZUqdbH
         MkCLgb0sCPpizt7FYnuuSfrenKHTUCHhzLuH8PU+a9qcu6OEUl36f4L1R/2AFElUtavX
         lH2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kanamei.com; s=google; t=1796175344; x=1796780144; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNeoKOQL09sIfb7yDr97uUlBxhtdcxpQ138cLx2OwIw=;
        b=CZDZlQLpepA5K+Twx7CYBYDbIGKZBqZTUj4xBbv0z1vkj9aAX80klYADRQkNKqmk3c
         Y5tvktdUX4z+arXj7EYxKvitF5Jb6D60ukB1hwvLVm3ba2NRxPrHXT3+O1esw154uBfr
         ImALvCUyLatiTaf84wBIpFXqQmdhTAjlNydbAP/9dEw5b3mvnycMWhHtnKdKBAYywDnC
         GYRcf2ZXUAuQGhl7qAcKhQW79+Hp2Er14dvJmPCzrF6ja6Cco/nm/KKDaD/cA6M5wH3h
         +H8OQVbywoYMXLP5nPUfu3nXiBiL/Qn2oTS4Nzj9YGxGh2XvF8iBuoDB2xlJEiWoDneP
         shmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175344; x=1796780144;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KNeoKOQL09sIfb7yDr97uUlBxhtdcxpQ138cLx2OwIw=;
        b=SS3mRf6R35lVsc29tRYooqRadhLnYR/qtcZGPJkAomhCGjxNPPaHpOLXnvsi10odN/
         7k8kUpo6VXamSyCO2yuMtITg0nPaX8AIVP66fEvBQZjMZBnjZA+SwUlhU/Kj2GpqPpMe
         9lwA/B66gT3fjl8t6x3AOXi3o4NNYHuN1udtPfTZWjEYG+23W6uuSIpALl20nrlHoHj+
         oqOlWfUp6Rbz4vzkeUR5isNllKaPmkEC0+bNGX2LCQ7ufTCPQ2Z/dGT4DFOhEIYoOXRk
         y02J7G7MR2aNp1FjzvLWZb5mmbDIMfOpjQwBzhyDflvbU5mcUH3cFKn7PFWQP386Cjku
         Vr3Q==
X-Gm-Message-State: APuU4Z9ly4DTDkUpMVgGf3fNxUqUAYPN1/hidikaF+Yi5v1JEq05vp+P
	OX5Afuj3oIDW9KszfOnxilt6KhQEL/0D6OY1HbOYm675B6wPHNcn2UDAmxZXLHnJJ5QcnS4L2B/
	Bdi600zx6BxgkO4GWweMsOwd1HnsPq75wEtAfprkgPg==
X-Gm-Gg: AZFdTZf/2ezHuHLmzx9qrOmt3LPOUZhdQb+ywk0ERNQzUNVHZ8/D8gc8gafPsL04bEH
	O18ZhjFtHUuAT9YK1SYBOrFcm1prkej+12wiZ1yhil4g+djDirP8YzZoh5cBkEePXEn+9aoX59e
	/DvdK4GgHFRbk2hGEjNTllLfUdwi4oJdlsZrHUWc9Y69caU1s67BfIvoFvx/T3jzqyg/HcMsRYy
	9nvhmyhlCh1UDhFeR8N3ULKzUTYLr2VAZ4aaupbHqZCgfMi80hv/L3J4WWyrnLF6AG484n2nJQN
	YiuPl9zpffORCTJR1QacRnXvEeKXCeI2pMeCuBg5Ap+Rddq91E9aRzFCfMfaFcxqnmrOf3izGbX
	tlnKqUYXekyTj4MnSyqIlQjg0vojabSYABp0=
X-Received: by 2002:a05:7301:550e:b0:387:24f5:3c48 with SMTP id
 5a478bee46e88-38724f53cd7mr3170516eec.6.1796175343994; Tue, 01 Dec 2026
 17:35:43 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 19:35:43 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 19:34:44 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 19:29:26 -0600
In-Reply-To: <CANUHOw0iFxHC-sKmWbTFiTS0A_trgY=4OGpJ3Z8hTDEamTna-w@mail.gmail.com>
References: <CANUHOw0B3xeCw9TDBDV1n5pkwRLBgYEBuY4ZuBmTpeVgDU09Pw@mail.gmail.com>
 <CALnO6CC6dnwsMCSauO=Ky=h2uSqX4_zQ0b+_FNXG=jWTNoTNNw@mail.gmail.com> <CANUHOw0iFxHC-sKmWbTFiTS0A_trgY=4OGpJ3Z8hTDEamTna-w@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6YeN55Sw5LiA6IGW?= <kazumasa.shigeta@kanamei.com>
Date: Tue, 1 Dec 2026 19:35:43 -0600
X-Gm-Features: Aa3M54rxYGsaO4xKc5Svm9C5S4L7WJn_SEbgvYgai3yIRAwLTxl7WMg0hzazL-s
Message-ID: <CANUHOw0mMHERbTKhU41687B3qrWJoF3drEP_K0ngqVQRJf6hPA@mail.gmail.com>
Subject: Re: [RFC] stash: interaction between -u and -a
To: ben.knoble@gmail.com
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, I accidentally quoted the whole message.

Kazumasa Shigeta
