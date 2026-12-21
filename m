Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875900;
	b=2wN9bjxT11TcZCwKaP+omYCqJTuVRpXazVm1CFOo10VI9xm+w9W4IqcZdjx1zLhWvu+d
	 kKSHPDdGgpmcEWAa8vz5SPi1+E3c4MhxJANeqerHRT7djVw801fF5vqGLD52pNfdQz2qH
	 JWRQWdOttotrQIHjHmSe4aJhakIRpjjRCE0FZdTtkaeM2VnSNMtFno37U7674Mjv0wGZ7
	 LHCNNLmW0zelNLj0oU0R3q2pDfLbuXuns4DlCsECkyA46jmRJ0wzQjuSCkL7I0FkV766a
	 1/GidfpzVdYI+Iw0yZRZK77mPKDtUvD3ReYDVg43E38UqfCmgLfaUvwBkPfhqhctkpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TLNjiOsOzIaq+lSbvnllsjNu/uchqtS6KfwrkWi500s=;
	b=N33bPN2h3DcknFLVB5iQih+hclNMtzcttQbIhtoxrAoqoyhw71TiCheklFYMIEgTghrB
	 53lagw9hd3J7ZNFIMcek/8v7fG6Mw1RKO7cAxWdvHUjc302YcosjShTn4WrYvOsiFh6Hk
	 54GZ0Hc79ev4klf9eNuETN2exG3YXYnO/7u90gFjh8v6sjVpdrrGvAvMQHHBcheDNuj8Q
	 eLUWQf9/JEI/bNsCZhjJAnR+jjPbrZ5EwMZtgg1lvi1ymV8zrSycmRILtO6Ty3JTRP0jj
	 FqKENK/7G8qoer94f001mdwJLeOPMCOhvSnB7bJcTpScygW43mR3h0I2zB6mhVQrVYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/G8DcCO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78E0606A692
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 17:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A78E0606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/G8DcCO
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-55650fe1f0dso2763750b6e.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 09:58:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797875898; cv=none;
        d=google.com; s=arc-20260327;
        b=S2p5bkZk7OKPIT8cRApZf+ERpoxBMD6UZfWS4xx4foTSPzl/Tt/hPU2+bFFD/Q6vtM
         XNFEXaU1xxpaOBSsCRWn55zd9uYgYQ3WMy3gRdG1D9lJG7FuLGThJ5o4KwKwiDBBdxj0
         XxHPsgSPCJXtzyiA67vpcLZWQk3ov4xrU2RleVg0MOv5FPmUThMfpfIhESn8bX69Nr80
         WhYM8UOFd3obJQ781sdnqcwUv51R7BZDKdcvxHEfgEprw8hyLuGPESkbC7gXiQLo7dtL
         WcA6lUVNMB07ilZXLNdq/tMeYeKx9zECosLMo6oDpH4iiVAz3Jr+iJSLJRmOPSsH9R1/
         mg3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TLNjiOsOzIaq+lSbvnllsjNu/uchqtS6KfwrkWi500s=;
        fh=h9Y5/k+vfmNDV+e9u5AtGlOHsxkojnNQ/AMMDDaV+NQ=;
        b=o290mjvpn7VheOFwsq/KLcqBoNPomvWixHnOGfPxsgWjQnxxXJYC47WKBZrzrymN6+
         Yv1S9VCCDbxSg5Hu+uMqfu+Q4HeLjxT7u5aM/TVfJENElWhvg/U7AijSQpDFdxe7VUBL
         yPUS+FUsJPw2RB5H98MRNvrGCfxNgH1dHvmylmdkAqZo16tlMqKrlJPqVZXHYmMwu3Az
         iApPp0WAR1oF/2t+iWHQZ6ItTDyPYqGw69om4dmzIRasOKN5vLn1Zt/79dJOqZvU9Vpr
         6qlLGTl4/S9XVUJr40aQuotv/xbxptB8Fc8G+jp/6kAsZLeQLXjuoEU7UD5FV8gLTknM
         wWVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797875898; x=1798480698; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLNjiOsOzIaq+lSbvnllsjNu/uchqtS6KfwrkWi500s=;
        b=m/G8DcCOvjE8AOFE7CytRoUzsE1L3QirnaB6mQb2EjhnvB+dyDl9AM9kus/lJWXOiA
         vamwTAR7SSjFFRm6jqDOk8fyQFrJi8EXYm5Dqj1xKc0XwtSMKQafoxhlejZQ/dgVcLej
         Ktjx6IHiPy40inB7Wng/2nVCstwqXja2tKjxuZY049vp+BWBMyLiOV0XZIvG9Nz5RU40
         OSMOfFSLFXixNHpYmSzMEJtmZKfMgoTcU6jpfkAZSVJ0eeZCvJhY4Rol4CXpl4t0De9b
         o+7v+jhh2yaUCkx9IjMGl8CsqM5uZ/PS1lF12NsjUnpCz2bVZHsSHglXaGjaGfcgcAsi
         BOyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875898; x=1798480698;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TLNjiOsOzIaq+lSbvnllsjNu/uchqtS6KfwrkWi500s=;
        b=pejXdorxtyx12DdoU4cmR+trNLeXJU2Rlr6eETLL81/Q8kI9+J/r0QZ4sF5Oxgt0QA
         LFEHhJcO/I7MsrCj3gqfQAXayoP0fIbTNtrxgZ8AysPti/Qo/qzHJ4gn0RJWp/Fd9J25
         zyRWoKMgyQNWLRibTq5DB0wS9VWwBrNmNE32Mt2lJLt4ZO30Bw6R+xELOswPidUqZhlf
         43NSfXZxU5QiiCSenzRaJKi8LNMn3Rn1sB8twScdkRiZ2+IR/JjsbutSLiHkh+9mzSYX
         DCepP2JkemkrbcM9q/++2VbfnuG615GJBAzymdXoDyyVtOj13IDm6dwlvHpP4ZyiExd3
         XVHg==
X-Gm-Message-State: AB4q+uFIVbPE2G+SOep83nGDi1KouhzDYD7T+e3UbHex8EblYbmsN1Hj
	GUQgcV3eM5rVhgiUq4wH5U4rHk+YJX/CgPxyTHQJHbALoGvoMqREbKH31h9NVcl2nbbfUIrASLr
	5UfUiqhYsZmTFZsgEwsjJ8K8WtPXg/IR5Mg==
X-Gm-Gg: AZFdTZc2/hIOLdeG9iVoKR4LIiygO87BxCYwLkLj6S4QbU7pFFEYmfpfmRO/3yBPttg
	j6m+B9tlOQ6OZ89aBAdlzuCSIFXolW3MTczcQPTpk798iIx39vrWN71mxzk+MYmWpCCR2HwaLTz
	P7IrC4i6D034YkWZFr+5g/kfG5XvojxYM+/u+dR+CSzACTetejsIbfjBT1EjfZOx7jIrwjUycIs
	s1pxqffGB6uedFyKjZXl613rBeLJ7bpjzQ0VAU7wEsKt0OeV9jaGKpD97LA673JJgfm30iwiNgI
	LuZhgi62J6FvDBXmPH2mPfV3JCoD2bfrj4wzYEQSpt6DMHKEijKvX4eqLnMkINl5PCWviXJ+IMi
	RZ5X0CCRsCCLrLSnh4m7vXXrwGjrooAVIYFLr/NQI/vqU9BPh0dId7cLnPRwIE2Rnly34RmDrjg
	ABL9SiYN/I2HFPysSplfg2NP9tOTT6vcLd8MiJO0p67v7Dqj2xX33wGgwD1mQS9ud17EZxbS5vY
	zE=
X-Received: by 2002:a05:6808:4488:b0:571:4e99:7942 with SMTP id
 5614622812f47-58542f1dd03mr6546043b6e.48.1797875898591; Mon, 21 Dec 2026
 09:58:18 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107121119.2995843-1-andy.koppe@gmail.com> <20261108234235.1594316-1-tangajoris@gmail.com>
In-Reply-To: <20261108234235.1594316-1-tangajoris@gmail.com>
From: Tanga Joris <tangajoris@gmail.com>
Date: Mon, 21 Dec 2026 20:57:42 +0300
X-Gm-Features: Aa3M54pHP3CkS2gfZIk2WLM13G1QT62_oFrVyFcbz98biq0RvZycB9pDD4GbEdc
Message-ID: <CAKrRMNryy6RYzytLMpUr4P1VHbtTb5yuZ+qpB9NWNmzQqbqH0g@mail.gmail.com>
Subject: Re: [Outreachy PATCH] read-cache: do not skip the hash of the shared index
To: git@vger.kernel.org
Cc: andy.koppe@gmail.com, gitster@pobox.com, stolee@gmail.com, 
	github@paulisageek.com, christian.couder@gmail.com, 
	siddharthasthana31@gmail.com, kaartic.sivaraam@gmail.com, 
	usmanakinyemi202@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi,

Xing Xin sent a fix for the same problem [1], and it's now in
'next' as xx/split-index-skip-hash. It also updates the docs and
removes the test workarounds, so my patch could be dropped
in favor of that one.

[1] https://lore.kernel.org/git/pull.2337.v3.git.1796616017202.gitgitgadget@gmail.com/

Thanks,
Tanga
