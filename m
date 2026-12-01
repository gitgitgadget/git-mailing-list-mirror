Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140249;
	b=fUwapVZPosv0Gb1ZliqgJfpjTaMNWpTMFw2hqlnx2gDtnT4fCo3+vEbrx7ihjpiRpzAG
	 W4oNRzjFyJmrD2soep0Lkt7R0VGpHkENCoiuQUQl5PLzNVwd6VEdyL2/cgVUuVxvASzty
	 JjbBA00lSx7nWd92NvQ9CJCZclw7UY29DGqqRv8l0N66jt+l8Z4G9RMo9kbvjkHTabuLk
	 YpvymBetvOTMboMCWshEAwpGdBcchfXPcXO2wDcb7IJ/vjDVg4iUrj2HKHoHK4z+ydRhL
	 dsltBV7Lk74wxj9RmY+sruRzW33h7NKBpt+vzNefVZnJHp4pccv9EJH1dFHtBSIKK4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=u+J3YT5k5bJInkIQ9sL1Ztmt6ytqKy+RL8hX/iUjDSk=;
	b=spyHGQokdrQEAkXVv9jZHHNgpI4jEj6hBmd5OIuc6ZLQMuOFXzBodp/EjBeGSFGexTLu
	 2OOaUKVpu4Dg7VmE/2jGzqNTNxcXoFG37wdlJ3GL2qIr/Z25xsbL3IupAlLGYi4vodswZ
	 W2V3v4QpSK/yqfg6br/QnGpFJFEJlU0mPTd2eJ5mG+4GMXR5cLvvBOUDGrEaXpt33O0A2
	 zHPnfGKwaqtdx2iEW9rCmN3Kl2d6VChASP7JWIW66VBJ6pVABZ6P95CsRdiOl3dcaCxE9
	 J537tYW08pSM2KIAKOoDN5apgoYkfvBV1aI7Hm7vKyApQG9iZqScL6OW3E1qIVGPTzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwGoemh5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAC0606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 15:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwGoemh5
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db35e7953so11997856d50.0
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 07:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140248; cv=none;
        d=google.com; s=arc-20260327;
        b=qRrULzhy+cuJ99AVdDfDT+gETSLhYeWdpIggYNHbbq66DNc++FuzblnJKJ3pW8HqtC
         0dG1jsGEm+/JkE6QCsoHJqKfLhtdzWGsLJxUhrllTjwWhXcT3vqtd1bGfOMxPM3jxrDk
         XzS1S+EynpSUbg9SmhU+oTxm0KAyfeKnRLb14+XRgGmqCnRTuhUspbAdl8Tmwp/rx1cY
         G2psUps7VtbTssaa4V76T7oGfy9PUAIxbczeHfGXdzEpQvRb8+/f7E2FqqZ30WXH5oxY
         e4iPr9XnHYFH9mNG21T1D7N4qGdFcuVQtQgXEuUQeK4zUmUDx39uQMq4mOtHH3uRC2/k
         O6ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=u+J3YT5k5bJInkIQ9sL1Ztmt6ytqKy+RL8hX/iUjDSk=;
        fh=WdnDNyWltmCCUdAELejV6rRjTs5VDiUGYkdIibqKiv0=;
        b=Ek3H2HB2AWs1j4PXIfM/5C0i+jLH7Wpixg61soLCM98pUABHYbcxC5pyYfjRnEPs8O
         RFBhCdPOjqKCYs0b/DjujAlIbNtTE62+1gzWs9B1+2C5ZXS5eJMNcWKpbKBmzqHJ2BZl
         pmeCl9J9FGDQQ37vkcafLW+7KPLH5XlS0H/6Am0oO0KKhTPj52WKwB0e+oXQz6ZWYSAy
         UtcDU4wiBXI6NZborSMt3W8n71C5UXlLQB3yEdVh00zBWDEZ+p/Ju8Q93a0F8ds+lp2Z
         1F8wvAonx45bz7wvmaHi9w+fA/RE5WADXI5jBby+CihR555zklq9uCzVujGAMv5y5nMw
         ULPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140248; x=1796745048; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+J3YT5k5bJInkIQ9sL1Ztmt6ytqKy+RL8hX/iUjDSk=;
        b=BwGoemh5cViLTFHsLY5IEDiVPce/NG5roOscAke1yqe7syviAN4JLeJq8gLN5HXN6s
         cjPBn9QB17a4nwhJXCZA70n2PYl9bGgLOnFEa6RTZUH8bEaQH+/wlw7YUmhgcsA1fbsy
         zFySc2iA2/m2FUJtTKdi4tKr/NSJnFTnQjNudLVPfe8CLaTtGyDKeiPzB2rEVDDk2I2m
         pLcrgHZRMoqTCpkoKoQ9CHFoCgTr4au56sfrjDfB9caG3wntLd+XPSXDygfYxiCK3vQe
         KcY3UDCVYuk3ypGN9m5OuSvTZXx5owjNqSL8GdrF+ieqHwQVV7uXCUfltPxWt9P19RCP
         cE3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140248; x=1796745048;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u+J3YT5k5bJInkIQ9sL1Ztmt6ytqKy+RL8hX/iUjDSk=;
        b=CgAlFZTj1chv05wEMUOUVqFvEIZ+WwtKxog4CSPH/OsOCG3RVKQN5mmPBSZY5/1o9O
         Lx6TOfZWiXistYD56Hpg429dxM/1DzfnKuPiUAJlSxADIqS1QaugNP8qlRH6v5HTiH1d
         NAmMKAsrF/Q7gVvHH+J522nFfjPnL4aymvCGPsfhwNXS7/BVsKJDx8P36gHyxpxlh+VR
         ZdCnrQD6JdjbcRCtt739lfDzJGD+7pov6vfOv25C3EBc+vWmf8cZ4FbTfBpL/a8iYQsr
         WYnB6j07lEwdAk+pUZvSxKK6M5R7J1/UP6Er2zdpngCGRY4OmvnrRUmzKQpaibTLMvRy
         sXhQ==
X-Gm-Message-State: APuU4Z8YZiSzqfab1vF1VlMTkrRL/kG0KwBf+b446hXIQI3d6uUa2dOd
	j0D2V1x60WSvKn+w09e7JCOKmMXNI/gOUM6DJxlz2CwytlMNDXW6r6EgelZ7Bjy1gqSRoAChfYm
	YcSGOS+lSZ2Md8g5lwseCdaKYnELxiDqqunbTk2E=
X-Gm-Gg: AZFdTZdWQI6rJX0yBACS/CdYC2c/kTkkRZHJj4zv9C++YXNqmNchPeU2HAQhHRPYXAF
	No/t3STo0GltUGY/jiQbVkqdXBakI1lyFclD4zmVakv0t2pVouNf3l+aeg7reWyCjz0m3mka57M
	A+yW790jxrrrQEMOHEPwQQAEp7HcIF2ND2uqqhLOaW5PJ0elIOrvo4oV7phM4MNtFZsRnvutOnE
	593U3//pQiw1sZXptIgLQRJQUcUCZsIKPk+xabmBVB057pkyaSyo24fJcKGxlw6iURXe0pdPUhh
	xKTIYjrK3948SbMNyk/+L/yACfK8IM2fmWx2J1IDia4KXXNFH38ufa+QJxyfWJA8lGqloVNun5i
	4cVZpiDiXbdMfrD+KnueMky6noyB6sprU+HFhCWVRTj3f5bkFP9+7vuqHWTU57KbDGAokJDKP/h
	2OZdvK2876XGKEh0vHSY1lt+5H603qZdxpx53k4/WJuj/rSAusmWganVtbez6U+49+0TLXAt53X
	pibMB3s8UBeSz6TzZ4jE+HXDsF/v1c4aWtFMV8=
X-Received: by 2002:a05:690e:1448:b0:676:2dce:8e95 with SMTP id
 956f58d0204a3-67df42cdba2mr15085398d50.13.1796140247845; Tue, 01 Dec 2026
 07:50:47 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <404de366-7e2f-4fe1-837c-03ad9302bba5@gmail.com>
In-Reply-To: <404de366-7e2f-4fe1-837c-03ad9302bba5@gmail.com>
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Date: Tue, 1 Dec 2026 16:50:36 +0100
X-Gm-Features: Aa3M54pZhueASsSuH5oSPthXiQkuvxqkB-cxR8gqRjjqA6Kid11SKenlhXGt-2M
Message-ID: <CAFpMFfAK+ExmocUVtmwAj0Pw8uBN9swZ41HFyuUXVGWTojDvsw@mail.gmail.com>
Subject: Re: Outreachy project results announced
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git Community <git@vger.kernel.org>, Cynthia Uche <herroyalpriestess@gmail.com>, 
	Christian Couder <christian.couder@gmail.com>, 
	Siddharth Asthana <siddharthasthana31@gmail.com>, Usman Akinyemi <usmanakinyemi202@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

Thank you so much, Sivaraam, for the announcement!

I also want to say a big thank you to everyone who has helped me along
the way, from reviewing my patches and answering my questions to
offering guidance whenever I got stuck. I really appreciate everyone
who took the time to help, encourage and guide me through this
process.

I'm grateful for the opportunity and excited for what's ahead. Looking
forward to working with everyone

Congratulations to Cynthia as well!

Okhuomon
