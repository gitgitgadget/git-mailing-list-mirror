Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354000;
	b=2sQpkPSnrlbQfacNwEiso5k6QdsmUPEWtdPndAIhZAForHfgjnATcDFNhQdl42lDdeP5
	 9BTr7X/+jtm8O94acWw/kH26qljshpAn0hU9tMGsJlQxyKDRP0E6C4TCxb2UoEKxrIU1/
	 6ro9i3jqGOZcQaCqINR54eAPKL5f1TPOhbZr8MQI7if94Nr3XTyKW0vQwKUMgEGNhSBVv
	 BlBeDj58WZH1j0lUAXeYO0WS1MO8u1PSViUBvpneJa34oUFK6NL8Y4TQXoXZ8vCmVbNE9
	 6H6P34+HRk/2VoZNOc9DcOjMbAebqchPeF98SEkwX8x+L9nwx+fH11VsBy7g3oYX/0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=90NuyNdfcqjBzLFWgxBVLXXbI1cfei8L0EYE0xdFH8s=;
	b=HER9hH9CV2V+1A8cxgkm8y+cNNhEqMUWbKH6rI4HBPjCEK3K2TgztFJ/8J9HyXcHwSEt
	 aVveYuI8Jvjm+enGN9ipp1pjhQDdoipxTuA8zNr7N7MChfLtmjqr2FQ+LsP80xgCMtgub
	 +gpZD2KBnTlNHv2JIGX4vCEoaZCGq7PtOSOrqAl4Zx1JkmNOLcOIaXMsNRWE9+RfRlKz4
	 00JeKyOoS2q0T9Je6J4Nq07oHH0eGSJKf0q7ZziU5FwBnm7ds2weozdAqw5WlIlAfxaIs
	 n4YORl9b16qJMfic7hvcpq1Tiz1xvrPguslSZFs0COS6NqFE41gni8GtbPmo/q6w16A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NTOG4/gM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F85B606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 17:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F85B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTOG4/gM
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfe501002eso677481b3a.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:00:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797353999; cv=none;
        d=google.com; s=arc-20260327;
        b=H4YxLs3+mjShEXcW1QO2Kjz7/2hMsSCcO8uMa3fIXa4hh2hg8NjV6JDxyI7S0ZeeQe
         D3MFgrg4zH4ccqRTfs7rwjOfoMFS6duM4Skjz2Ufv2zoC6iT7eAUx7wRa2dqfaE7KXcB
         y5fR96ezPyOMXL0cp9SGBSFpANLEcJgUMHyreRukfertmGHIoMQrK/MOoj22z4SM4l2a
         uKakdV+p0WN3crOtYP1Exnr91K5xJt44KjXj7oaEunh+Ckvq6SYEDKHTRzTup8sbQawl
         S3rvu1fPstVsMZ/uVo4XHUtHOz+I0ij4XKvnXatd+4SbYlLkj779vvgR+gz7DPXYm/IP
         5+2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=90NuyNdfcqjBzLFWgxBVLXXbI1cfei8L0EYE0xdFH8s=;
        fh=G4FQ/jS2yl8iVMqq1kIRFGGshWi7izdNum7Vk7lUJNU=;
        b=OaKYM0ORSSftpZpEwPaekBKgjU3R9DOJo/9hHLU6NDZaJQsTK2SbHuj/w8ROWO54lG
         MH/CB0S2P3hTvFIVEuN/YUKr5sKwIOYQpnAQ9L9JrsR3HCxQbKbGQx946Bqx4RXz6YGp
         qZlqn2kw1P+rwXmRfll09RcG/nAaxkchyir3eqrVPm8atbeJYfXMfYve0LZw9qxzNStY
         DzAZOA6ZRu2kUp6Jn0hit/Y71y9/gU6nWpKzukwehLAC9tpGo87zka5vNMow0CWYFSNY
         myn9A2reNq6AMvc0XW6UcCdYVNQDuhY3g6lRD0hHYO0/4B0bjRVN1EYvyLv1zozDcXb1
         3gnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353999; x=1797958799; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90NuyNdfcqjBzLFWgxBVLXXbI1cfei8L0EYE0xdFH8s=;
        b=NTOG4/gMMZbcg5A+RZr/Uiv8gXvdBh/Hcu4tJ2iCXs4zToUrA277wRDvK3Ud8zREas
         SJoqQNT5bdwMUlG5eeE6hzRc8etBhm5WCMO8amSb0gEx/znwEqoAKhXhLbBjknr2lYFH
         AoAAwAMdQNP2dU4Lti4nZ8NNceMu1dxvEXu8GhHJoC1gVTHAmvnXLZHGl7tFConBgMHY
         9RSnElid01b6A2E/hi314QC4/lXAyCtPqJwE1W6WB04CEzdrnJFi3Uuz55pDqfRwDODJ
         6qDbkCJ34+rGCmz+/dYe5McKpM8sgo+pHzhVUpwgQBhFcjEJu9nhbp/8b0iDJjbzI5Sm
         Kldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353999; x=1797958799;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=90NuyNdfcqjBzLFWgxBVLXXbI1cfei8L0EYE0xdFH8s=;
        b=E20WAQqXR7U29aV6P+NsXaShN67OAyf9/kF8NbmYENuUcyhjO0ymPTXiL55RYX07c9
         GEWonwmKjqjpCqgvK0OX5nM+Uz6jX4P5sht0dvrvXtsSQucayrYztQXYe+zaHD4U5Gf4
         bjU8fMiitK9iccnGMu+PVDuv4XnbNPRCNJH+nz1y2MjKY91hucP456KCxevf0+GllESA
         FMFTnSs2fzwSZJpG/xlmA06W4Xn2sfCNzFNzYmbrWG1QW95NBoBD/xqNOrHXni9gMqL2
         sXaa3VXRETW1WNHtOtdYIXGqtWDLMlFUHyCE+KauEt4/XrdRw4Vl50ZvbGKQwfhx/Gz1
         TM4w==
X-Gm-Message-State: AB4q+uGQJTnyoIwwttNphXJR6sZznoUo+iDcavLCZwFkU4CYOFSWSdyD
	pQblvO3vUoXStq3iPRhxzrOgW0ADJVzKRRq9Z1/94lSWqz2yrkTnIT1LMiBbcme25LYh6Olq8w3
	9p2fSOXX87k13OqLmG1M7zkGxeind9AUyk22/
X-Gm-Gg: AZFdTZchZmpC/osMRWmBL5uoyDoGJMYHFVTVX08jonQ5rVwPxzaussvKIiPgjLnpeuJ
	mfVJ2Ykff8ntmYH3YdMgc1mrBAotGVHLnl1SGCY9vq0SNtuCzrV3FOegRhsVHWocc7gtnb60mRn
	fRXjNGHq3p2oQwpU88sUKn4wwr+p+XeAUHZ1DV5q/nngRHkWUzF8vFxAH+emp7JN6AtpcZvURec
	0OK9dvfqLnQAsAXQQU5LFWFgMZlZ7MhUqTeI+60k4bvkCvjthKaqRLgRVKqm5Rj8/P4GbV9slAq
	UIEGJ8SoujDGPgfBuzG4cXNUs+BUUBcUZlORqxXY4g+Lwp0ke1S6HqeHu6PxddQMALqdTTvtlsE
	qouQm3WJMUfbrpjE+uiz7bS+0e4aVH0RFouSreiNG+0ZMI1lOVJH4VZuGusYx7/3ULK1fl4zZRD
	LQBNj86xmTLdapJSc7fOroqEjkUEaPlrEOvrcYFmbG0MduehYbtE99rMbFLO5WeLhu6SpkOdgA7
	kA9
X-Received: by 2002:a05:6a00:1a09:b0:8f0:6731:1975 with SMTP id
 d2e1a72fcca58-8f067311b46mr67467b3a.14.1797353999367; Tue, 15 Dec 2026
 08:59:59 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2364.git.1797353182653.gitgitgadget@gmail.com>
In-Reply-To: <pull.2364.git.1797353182653.gitgitgadget@gmail.com>
From: Prashant Wadekar <wadekarprashant733@gmail.com>
Date: Tue, 15 Dec 2026 22:29:47 +0530
X-Gm-Features: Aa3M54qXFrH_4NBzMxa1ol6WvRPc7THeLtYhiZcYFc012SNaTq7_bwEmsPgiyFE
Message-ID: <CAMGYrsGGW9CGcpstUm894tt4_9Lys3_8S6UM2cmp2emjYSABOg@mail.gmail.com>
Subject: Re: [PATCH] remote-curl: use Q_() for messages with byte counts
To: Prashant Wadekar via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

I'm Prashant Wadekar, a student at RMIT University in Melbourne,
and I'm interested in applying to Git for GSoC 2027.

The patch above is my microproject. It converts two error messages
in remote-curl.c that print a byte count from _() to Q_(), so that
translators can handle languages with more than two plural forms.

I'm now reading Documentation/SubmittingPatches and the code around
the transport layer. I'd be grateful for any feedback on the patch,
and I'll reply to review here.

Thanks,
Prashant
