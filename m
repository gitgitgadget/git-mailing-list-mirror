Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000901;
	b=zUwEt1JiNjO5Mz+UVaKYlmGNUhq8pJJ2WW8FsssB0ZsHc9TfTQtL4JiVyeKkVVZlzzSC
	 FP1Zix+C27Akf+LOWLddRfkraibRJ7C/Q6S0FN/adscsWVRxQBWTr1G95jAKqWNgzpQKy
	 cCeUCf5xbKkGfDruRXbBImqyyYGV98x0hC6U8qYHq2nZYBkVxyV2v2E3fencCJpi4Tw0K
	 p1Klpu1ylvcSByuzNPGy5wtU+pNfkXkP7vIZhHz8yinGxT0mqTqitEqQd9kjvcD1sRiGv
	 YUOwGfI0sfeK6cvMqHkNllrjjhNj8SRIGJXYA+yXkkzF4KuuhLVpbAOfDYKojaHP23w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=DdluvAkkv9d0w27D8ELqxu9oYwZUwhDPT7QGBTVodgI=;
	b=tKQsg4eLm+dO3ez3WNcty5cYyVF8OjqLRm0u5jLmWNIK+OtjOceGc1uMV+JQXSYxFAB+
	 WerRaCHvOcVYQPB8adsoV8ijvyktaEYyBNOSBIQb4dEUS7k777lyPdsVEQYllRnZr+mgP
	 rPC8DlwfycTd2pQZ0s+RslJSRxWqUSPCZWdclME700baRvLJ/oFMxeAo6htzawVjb00l9
	 wQpb0ayBaq+JFfXMXFgpj1GoxAh53Qin4OKQqLu+hDY0SbLPQR6x+pktOHbrBzaSEGuoJ
	 b+s8tiNFBmRvlwQDLU+94q6miYJRH9yaq072oIR1I9roZRU6BvQREVF0p8WyNgoNy+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr5Wm7Qj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BDF606A32E
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BDF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr5Wm7Qj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so1477151eec.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000900; cv=none;
        d=google.com; s=arc-20260327;
        b=q7boi+jhc6AVd4n7nC+NdmCVnj6aHIk+vr2nWv6PobUSq19+PpKvitTzU6Jm38wXpe
         FNY5Pt9W8Srt2swxKC1vKp8eacfUdTjynajFeXvwSwwQRwjVyfx/6oDG7h5EMgBAXVJm
         WaP87In4yVZ5Wc+r+4MbvXxUU4BlbApQDjuhGNdiaHV2h+g7SWUKWq6viCSdLG66fnhG
         IXAMDoRuCH9tQ9oi5MdmE+Gg2ZeEZfd2pAxTZYKD8by5i+QbkS0S/hyqDGyRV4IPc08R
         0K8lAFdy0oWV60a2AqMyY4DMp4pH+u3E5FF52CufT9ksL0CptuKEG7LbxFEZLDtT06SI
         8xaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DdluvAkkv9d0w27D8ELqxu9oYwZUwhDPT7QGBTVodgI=;
        fh=dyVjP2uciyfhwkqzpsLD/j4TzvnrrJborK2ddz6Ce7M=;
        b=VNyQCFAFqVE2dlqcyBdPlC2zDdipm5T/s7VmJNhLBFY6NGxSug2+grkUQoVNEg52Co
         cncIM+fpLE9+Jl+vuoqY6CBTKZ5N4aqW75MLQ6wuoK/IkG6ntwR4/CGKQHfqSHvRiC8+
         PnYy65dUZ+fDzRgurL1d7pYcKREVTgqIEERkEtkYBNWzvalGpUZ0R128dh1hwNb/LPyU
         lrhcY1zSX5gvFxX8E6juQxJ1gr0r7/ffHVmLhj8eoOlEUzggLsYGwdk4qx4hG1WHAncI
         90342OeM1+7xH8pE9R1YKJkQkBQZ9eM3HCPkZIRxTCTFx/ZcWjwq1MMQSfkC26t6dUWp
         aN8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000900; x=1797605700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdluvAkkv9d0w27D8ELqxu9oYwZUwhDPT7QGBTVodgI=;
        b=Pr5Wm7Qji34doDfi2lnz/ZcWBqDAu2D3ot/nUoIhH+mT4zQWS4itUnuXpx48NUiaaJ
         de7Ci8MZrX7LllHKg3gxTRMhbePZYU4JnizrfINtFEAE60966Z4Pvj+dDWjHPuBVTr5l
         y18xhVsI8a41gRW3Tc1pfWifJQjmkQRGOUVxbYOLAxYumyPzTP3GEJHtxzKlJRoJb8Nz
         9BU5j0Bi2uJ2GYgKBzEML0nQAr4IsU/eqxK0Pjn9Fh/8gQpnVYxxfondjaJU+vMNNd4B
         N9M3kyYdQX204tp/UlFuwrRuA2OHYXu1GU7vfCwE4oAtlXih3qve2ME/DmqSg7Gq7Q9k
         dWhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000900; x=1797605700;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdluvAkkv9d0w27D8ELqxu9oYwZUwhDPT7QGBTVodgI=;
        b=q5i2aR359TPkHntYjFfQhA6DbgtNnSSWxVr2WP3O2j3jterqUIM7TjKTT3GitEYN3F
         YNn9MOs79/uRMr3NDkPM6FW0dS3U7k/m0aaEtE/oPlAuPyJ4OXNqROmAfXPEdTm1udRK
         Z+zur3SvhxGOtPwpBwqsYOJKe0AQGr0HXTUU5qjHmSsujmfCSxhnR1MZKEA05GEOnzAm
         XgCFRNkHGetwpDkcTIGJSWNH522tg8rpzKeFiWgbo3kOPUfXCrOZVNX6uRVjehInfYfo
         kaBJKx+10vLAJ/L1LAIfooAZRL0OHggwxquPeT4jqTh6lOE+evZCBDMhSvUg9skzB3Id
         mr3g==
X-Forwarded-Encrypted: i=1; AL+hErGUX4pO2xA7ThJI5fn41jz+Sm/RQ6tElPHn7PK521Ap5Eq5MU9Cu7SXZGvrQ/+F8FeGYUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBKArG9b+ZAPdVCa7AXIXedkIdgV/dveH5qZtAkZ4CDZfzrZCM
	8HEjkVL8ANjH4V//tThTZMCBomq7RU6LczB09ZjZeN0ZdqMrUMbv1oob+gj9258QBhS2fHO7khO
	h6jBF7dqDc+HHU/KE8VJgnCmNaJOckyU=
X-Gm-Gg: AZFdTZfoxtjLBaoMmPMulQ1b5aqBLaFoCEgn+jvi6UYn7LJAJzrPxmRGUna45lcdipz
	v+01VMR9p3ImFhMulvV/5tbo/7VK1WkMYK4TmYG371/ZqVtS7b5L0f5l+GptJlzojc7ltGvcPea
	k85Xkux9GSOakx7RjzQlz+7uOMNcQDuOx6v2dPi7yIgsiEYdalPMnMw6Lf7wGpRmYhEpolDTfBI
	u3RJYWt1ZpSsj6k3B8RU6p169z/e8guE/h4syG7lYPBS0WY9xyubyATGZEbV14tfrcy5nC5dICn
	tv74IGwjqS7P+Ly/bQ9UmervmYVYuXafq0NldJGGo4xJWMWSmJDyBMIzG6s8J+xbVUd2ve74Yx8
	qGecHAqwBNftoGFmQfiHtEpVfnakBLY0vEDfENWel8FvaTaBIUTS/tSfERM4eSmEKrePANZuCmq
	zK/KZt4OWvxlqw8x/Rrc1xVIDOgXYaPSu+arGPIAfk/B91VuOMTXBJd5OkkVW4q2BXL7OwSIXsV
	InZ6FJuk48tkJVklw3nykvb
X-Received: by 2002:a05:7300:148c:b0:385:4c54:3c8c with SMTP id
 5a478bee46e88-389e34e14camr3301223eec.1.1797000899649; Fri, 11 Dec 2026
 06:54:59 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-4-christian.couder@gmail.com> <3b70d34b-5dba-48fb-ad5f-137e73c36c78@gmail.com>
 <awiwQoVqW5MJZpml@fruit.crustytoothpaste.net>
In-Reply-To: <awiwQoVqW5MJZpml@fruit.crustytoothpaste.net>
From: Christian Couder <christian.couder@gmail.com>
Date: Fri, 11 Dec 2026 15:54:48 +0100
X-Gm-Features: Aa3M54pMe07JrdxsJ6o8TXiQafRKg_whsOU295PvWlNzzMrtgdNeavKMXE8w9X8
Message-ID: <CAP8UFD0mJKQS3sGDFTi+1Q22f4szcAnL+LH1hR+iBO94GXfBKA@mail.gmail.com>
Subject: Re: [PATCH v2 03/13] loose: add a flag to control whether we write
 mapped OIDs
To: "brian m. carlson" <sandals@crustytoothpaste.net>, 
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, Christian Couder <christian.couder@gmail.com>, 
	git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>, 
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>, 
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 11:18=E2=80=AFPM brian m. carlson
<sandals@crustytoothpaste.net> wrote:

> > In retrospect, I suppose the "Let's make this ... " phrasing is kind of=
 an
> > unwritten unexception to the "imperative mood" guideline. I could find =
a lot
> > of commits using it.
>
> According to Wiktionary, "let's" is use to form the cohortative, which
> is equivalent to the first-person plural imperative in other languages.
> If I wrote this in Spanish or French, I would use the first-person
> plural imperative here.  It is technically not imperative in English,
> but only technically; it fulfills the same functional purpose.
>
> And Peff has used it in his commit messages without problem (which is
> where I picked it up from), so I claim that it's okay on that basis.
> It also sounds a little more informal and approachable, which is why I
> liked it.

I use it and like it too. I think that it also makes it a bit easier
to spot what a commit actually does compared to the imperative which
in English looks in many cases the same as the present tense and the
infinitive.
