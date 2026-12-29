Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798564881;
	b=Zx7t0crZTf8t4nECXMMJ+bjxJiJaNNLBYcAR1klwPSHdHjzV6iwLT2EPwbL2Lp/nZjqc
	 GHb1OtXWISTju73wQV5kbtq6aNVod7IUYs9vdjOnkXPTn+lk4+wwxwdupKcA0HZOHBQbo
	 +GnCPEMsfXQRlcQMrNIfp44qfZE4G6BdZUoD1m8g9S31w45+0ZQIkhl9BwqUvYn1IA6oo
	 JFNSPtTOEbwDqkAAcoDf5BNn2lGWwaLbDPrzjJBc4U54nLibLoEwAsAMCyin7Kld6025S
	 gxELN+rHVQmFtSut7AEsXVuGB61ZJmWsX6tOemDIlo7GvZplxuI9tLK6Sw576nicPNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Nao6dUlxQTknKdwCZ54KUBfXMRMVOzi+stomepFPyos=;
	b=tuq/kpfKKE8SLmQdBbY9MRkxVVvcnu0H0BCcS0Lm+Ms2W0ikOmGqN81ATmQITJQlEqM8
	 A9pA9wOpJXtb1ZY4DiXkh+rqeQSnsHW+tsO3y7l6A7NtdcuxbQWM9M27g2i33ICrKrdyN
	 SSPbJ/9MukJH0IFdT7IQkuhBWkEY7YH8TvkmcLcyBnqwbt4CbUOUDOnE6evBtph4Ii7kK
	 f0/vlYDklgAgJYqaEoFHSVymIFuwRnNSihDfnUBa+tUBrZfPG7E9K7fr7O+UDr9Q8nZos
	 M1HU04H8R9gFrt+bBZ06WGoKhDmOrCbMjuvN7JeL1RVdcfV0Iip2hD2XM3lJHgk9xCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyYZ27gY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3BB606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 17:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyYZ27gY
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680956596cbso4242775d50.0
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 09:21:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798564880; cv=none;
        d=google.com; s=arc-20260327;
        b=q79xrOAzxCSBL83UVOiwl2V5a/l4alU0HwakGp1ZAe77OQs6uPP+hmQEqGpvy83eCa
         BlRs0NdmC5kNfQpmbN4hZD0RYOv4VGHmXvlG126odOclmDpWTjsWk14/7wPsG5Fuecpe
         QMkqFpKUP7ReymtfhnP1EFVaJKeBkXhfcoc/fo395+IVusbuAKFuoNQjhaWSkIn4F/Lr
         F5GRShlAb72pK+0UQ24Yk1lY0mHaTtcrD/w398SiYzOdFzYSnbms+uP6seAeGQ2nTEGG
         zC7Lftb+PYTEysVov+KiqnHpMYyWA61S7Jj7bXABV7dxnLC6sVb0Qd1C3cXOwu32oU5H
         0U9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Nao6dUlxQTknKdwCZ54KUBfXMRMVOzi+stomepFPyos=;
        fh=gg2W1ygYoOYLiakjMSTo+9D1jFe7HJVe3TaOdKffdyo=;
        b=DquVpv1m+2ZsRtMtken81rTzc44SqhR3M6L0HT8U/MmavnAW9iqM8FT0lTOZpCLLM1
         LqNlRISLm+0CaAVKctRTIlZAUaLQ7Y1AolYRjdHqf7Q+HgU3cUJzcoGdCUN7m2w67Qol
         kHBLiKkTAaXGEf9Fx3jzDQOpx5GJbF9bO2F2D50DfwSRXr3GJJaKAQd6sJHLlPK7nUh0
         ZWG7jjx7ka6wSdHxzUtFIz43cQpaxwa9Yu72GXBJv/xUCYY6nBqv74xWMLV5D2K9v3Pj
         pliggArfLi0c6xcnxz49Otfo/UqfDJOZBm9GCYiMChqq+/eJjn350f7K/hLK/tno/UEY
         nqxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798564880; x=1799169680; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nao6dUlxQTknKdwCZ54KUBfXMRMVOzi+stomepFPyos=;
        b=ZyYZ27gYh8yAukNVAhZ0VKm2dVzL5VwmuojXIwGCqZJna4khQqv5nKCn8kuuRgluXH
         jiA9YsymeF1mYpTp4Xf1WOR8rJWRk6sv633o0Asm6gCC6naYiuelT2EaYUlKXEVeBxmn
         NFt0IndNZ/17b7r/g7Cu7tIohyArOXJn/NeHX187VANrAckB21njrPYv3wqi4LBjP95V
         R0LooeW7usFIaVNgu86rQSm2sD8Oj6NDY+2k0r45Yt/zUAUfsypnebI1cqf7wNczBe/6
         w9sYhfZBlwYWm+sM+swV5HRyBs0n4pPbecSnjVPt6SJHbnrDtsiwUF5JFqsnQpd5+jYG
         e5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564880; x=1799169680;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Nao6dUlxQTknKdwCZ54KUBfXMRMVOzi+stomepFPyos=;
        b=CICpj5a408RWmVATWzRTqx3CtzNVT3mhmaVqmwA/X1+FkpuICBbzAD8FCL1dsGLdHa
         RtNAdkfHUrv0fcQq0HNkYdJsBzxmNxvWew9gS7/LKZ0zMhjOvDsr5ASU9wJI++Er86Ld
         I37a+WKZCq86u+2HwUMsassTpiww3v8d8vdJMCJgpWQwj80OplM6BgsMjnjppZBBr0ez
         +ss6BTvnVXJYUOHHIBlg9yL2GpzZolSG9INdpPVluJLwlI+IgsMJPXS24PEza8txJ6g3
         xbhTXy37zm+4j3A6In8CEktg4mMeGn+g3nxUQd63dzGG04QZS02thT7x7OB21lwT8tnY
         BsEQ==
X-Gm-Message-State: AB4q+uG8qxbGK606HAPPV3PwdLjb9ZGr/kHo3kVJRJUWZNiE6uDVWLML
	Q9gcgViB3t3fFExADKAm6dpgiP/Z40Ek0vZ3Zo4yD3EHh0EgRPXxSdg7ko6Ay9nSh/dFzLW9TSQ
	XKB+emZgAIB7i7uqlXivWmqiLUSLsG0U=
X-Gm-Gg: AZFdTZcvS67x4/C3Wfv+fdbgwmfBrU94Adu6Qditm0850MMxQvhFOARia2VgjIPKR1j
	qSbJ/s9ACPlNWpCOmAmbcYTZParPZoUprN14lrBsdRvIgr2GSVM6rqsWZO9xM3PsGPqCPA1TuNK
	YVqj5S4TqdGoLUY9dWnyBfMbTMzqJiWvdDTZgKgwcYSocJfaSHA4j8lxl3UPXK8ta8mSsWjp+82
	0jiPqCpjekmLGm4unF52rGBai9xCfcYa0YaSSNUXNkggfp0jQQjA3gMMoXHWN2q1vZ4rGkGICaS
	bhO3pX7YdR/ymKEQvp/WlXLWRWkyNoUD2suXZzLPorNHoRKmHYTiLnEQTNqddmcfu3fcruoMDpz
	1ICSZxFZTXSoHQqFEj0qCO8OvPRWr9XGwXaIC5mlVsx3db4C/hrH8N8xAmpcPCNW/q/QW5ROmfO
	xlwob2RkbHlWENKQMz2r+dT21btJ9cgs3XZWhQFrXNVAg4se7drxSy/bfSPiSqbK4c+br0Vz2iD
	tvmUq1U1BCgyTii2v9HI/ehjZX/lgxzHzWw7BluEMuq
X-Received: by 2002:a05:690e:4889:10b0:67d:b995:a5b9 with SMTP id
 956f58d0204a3-6820eb4652cmr5270633d50.49.1798564879673; Tue, 29 Dec 2026
 09:21:19 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120110215.42209-1-okhuomonajayi54@gmail.com>
 <20261120224227.932-1-okhuomonajayi54@gmail.com> <20261229171324.5779-1-andy.koppe@gmail.com>
In-Reply-To: <20261229171324.5779-1-andy.koppe@gmail.com>
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Date: Tue, 29 Dec 2026 18:21:08 +0100
X-Gm-Features: Aa3M54rWDm1OtgH6wjcOCIb7xJ2WI9q1V5OKLs3cw-RhR0hJOGxHYBrTS0t9w1A
Message-ID: <CAFpMFfBJdrXe3czOjCv0zCk0e7bT1roS+9z3FvfxOtyJNyGhcQ@mail.gmail.com>
Subject: Re: [PATCH v4] doc: wrap emailed text to a maximum of 72 columns
To: Andy Koppe <andy.koppe@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 29, 2026 at 6:13 PM Andy Koppe <andy.koppe@gmail.com> wrote:

> I don't think the CodingGuidelines need it, as they aren't about emails,
> and their bullet on log messages already defers to SubmittingPatches for
> more.

Okay, I'll remove it from there.

> It might be worth clarifying that the limit applies to your own text,
> while quoted text and code shouldn't be rewrapped.

Yes, I'll add that.

> The 72-column limit for commit messages is only shown by example, in
> MyFirstContribution. Maybe it should be stated explicitly in the
> "Describe your changes well" section of SubmittingPatches, next to the
> 50-column limit for the title.

Yes, I'll add that too. I'll send a v5.

Thanks,
Okhuomon
