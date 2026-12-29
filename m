Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564416;
	b=MExFyEvtMzNDBXN0nGHf/f1N3Wu+PMIzt4Yi4Xb1urN1D7su1wa1HW4i6dzZuhBgpFFb
	 wbMKqVJVQiDML6iDjYxYtFjTWOqd6rDY2qKEgounHKtIuqaTerXWB+DZ46q4Joh9dldMY
	 g0c/gfRftGHDnMLu9lo93aFUYULNKjOzBCbpwIQcBb13gWldP3MXhCs30GgJhzTE0Blii
	 ZXFSfPxFRqTQ4Ok9wyhNpuFYjNitkiyAfMAlI8K8WGCTGlkpDgF1/adYq638TnVE2rqIa
	 4mnVP2TP6w2PWgbWYWK5U22o9XInGUqq/BrCBA2Bh7D8OE2l6acT+/ZPNjLE/gj7EQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScTESAXMWpyFp9C4wABZuVHbM7sxIvwiEH0gTk8gzKM=;
	b=muVX8Gyhj84AqGU2aWC6ObuS4zx+K0FU4Yh7gLdpleiDkIrR8kG1Us5EwUdbeV6Efj0E
	 tmS21DYbNcT+6AG7HNEg0z4xyKfayss36G1GxDvy3W6ukNPSDH6n/d21ancxdYGNZDPeb
	 PlTzNZ0TcQSKCGB6UH0mjYsnMkeuHD4Pw8p4DPtB09MwddhTL3I0BwtwK/xUNKx/PQvRT
	 VO4yUDUa46kTIEKNdzgLzjL0NopzQBmDrQy5bv7M3ve7pDC/KkejVGGGNLgK5nmZge/4k
	 nvAucaTBiB6Lf47ryKvjVbppwMv8GetFYoUznkSMacj0nHJ/E8mjmNkla58xgPiV9SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEJMDswo;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB8E606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 17:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB8E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEJMDswo
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so43729605e9.3
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 09:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798564415; x=1799169215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScTESAXMWpyFp9C4wABZuVHbM7sxIvwiEH0gTk8gzKM=;
        b=KEJMDswoqsXdLAOntJu6WnwOjXgZqlLlMnZrlNX490WTHR8BN/n+3EYTLHo1zN9uH2
         vKxQSzjTlAYKPHvMQQWRX7j6QpcIkNRf/pFSitLPFqkd2wNsBqfuSvlaB1SAwQFeGVQb
         MUw7xl0z6ovS8Xuny2wrR7bmAabBuLoPfw1yIY4Xs3KluMNfM+HpFf+AQF54+yYw6E6j
         9eDA2E9nHo8ZDW+IfYOX0pFBzY/8WVASYpH+Xy42FWtJ+eIoGj9jbCUNPdUyz7TFDW67
         ASQUd94+z/ctZjif9A94zQKSOVtdpIN84YaiKStFoB8PBOpvgwS5TyQGYH69TXX1i7hW
         zyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564415; x=1799169215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ScTESAXMWpyFp9C4wABZuVHbM7sxIvwiEH0gTk8gzKM=;
        b=GA+NgVv2IZFi3VUdeumpxZjSO97D28emvijSb72XuC6JIQLfxu1MD4apl+IlusIGeH
         N/McEpoQe5DINSiHIe7ah0TncPoa+wzpPS7ko8qafgH9EuhwcXW/s6UHXHTCfFebti/f
         Ui5iVGYdxiB9vRs/Nyt4t0bg/uiMRP7hdL5f35/EbQDx6QMKLH3Ro1Y4GzlOyc2wbg2v
         oGMF1grE4vstX8KcYW689XAnvkLDA2fgZd5hB30bDUqOGNT/Olof7k2U5omuf1IU9tp6
         rN19xL/6rJ1A6wu8TkgHE5khfegI2utpiVJ63mx1FBpoxeNz4YCe9W2ivJO52SXp/s98
         vDTQ==
X-Gm-Message-State: AB4q+uEvAyOai8ziZBY95iTFYxPXzDLgZS8EcNfuyET+2K4P47mIJ5aK
	75gi+2Ssz8YpncI6+Qs9ZTjhWznDy/EFYV7l3g5MZy++zNyO+MoebV7UiNJUYg==
X-Gm-Gg: AZFdTZcVUx+nOC7braiJ12OqBxDzh3wsHMBTRFwm1pRZGWMRCOLXbRzzImdaIZlclhq
	+srcAyJgi1JkWxrn/TMnQ6zPJCU2fB2HXvlSONc3Mc2nhgzhqrgRBj84Ejc6wMzP+gMyBR4Ua2l
	cxXZNz5/1ybDSLtxKvufshlzuwq8WjfMTFIMPtceVL90v8a+A7obhXePnXeyalOHnOyaopc09dZ
	AL4/HDH1NL7HAaWx7cW4VNt4tLAnDGpU+BpE2psaxyRQtoF1ftpxcrVsL/fTTZIcazSJi9rAeO0
	/9PwISBYn5cz6DXeP5SkjZDAPkUnGQ31tkNyarv/k9z3QY3KbbY7LyThlxH3k+ECvqyb0QcyE8x
	pWioTkEdrkL2nIYPf9z8JoAhvA+91nIaa9NsUknTLtjqosAYy/lpa0BEEOoQoodJxf6BdF/2U0B
	G7UCw/DGglO9e+WqVSZP7UUUa/zomv8nUMoCsc0qVBDjFeYUK2JLYH52uzrYROXmX+/zlF25YTP
	7qcf3N7uun9pwpQ4u0wQbnvv1uz2XrT6psHiLv07vOZ4piWOewNpxjj3xot1vflb7J1zJqy9IOH
	Cy4v9roLnV9Gm0oA773aO1TU6IIHUxDGhVsgEstgSTlK0D4iUBgH+WhjsrdnKaYbdAtZzwCjNAd
	kV8UCbJZVGWXlp8SRvcvY9jUuGkfKQfPKycPlZLEL9zxD3gEz69U1aUpqOguCup4Q
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr391131955e9.20.1798564414484;
        Tue, 29 Dec 2026 09:13:34 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm726222475e9.8.2026.12.29.09.13.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:13:34 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v4] doc: wrap emailed text to a maximum of 72 columns
Date: Tue, 29 Dec 2026 17:13:24 +0000
Message-ID: <20261229171324.5779-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261120224227.932-1-okhuomonajayi54@gmail.com>
References: <20261120110215.42209-1-okhuomonajayi54@gmail.com> <20261120224227.932-1-okhuomonajayi54@gmail.com>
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

Okhuomon Ajayi wrote:
> CodingGuidelines, SubmittingPatches, and ReviewingGuidelines do
> not say how long an emailed line should be, or that there should
> be paragraph breaks for readability.
>
> State the limit in each: [...]

I don't think the CodingGuidelines need it, as they aren't about emails,
and their bullet on log messages already defers to SubmittingPatches for
more.

> diff --git a/Documentation/ReviewingGuidelines.adoc b/Documentation/ReviewingGuidelines.adoc
> +- Wrap a review reply to a maximum of 72 columns, matching the commit
> +  message convention, so it still fits on an 80-column terminal after
> +  being quoted a few times. Leave a blank line between paragraphs. A
> +  block of quoted text counts as a paragraph, so leave a blank line
> +  before and after it, too.

It might be worth clarifying that the limit applies to your own text,
while quoted text and code shouldn't be rewrapped.

> diff --git a/Documentation/SubmittingPatches b/Documentation/SubmittingPatches
> +Wrap the prose you send to a maximum of 72 columns, matching the
> +commit message convention, so it still fits on an 80-column terminal

The 72-column limit for commit messages is only shown by example, in
MyFirstContribution. Maybe it should be stated explicitly in the
"Describe your changes well" section of SubmittingPatches, next to the
50-column limit for the title.

Andy
