Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955131;
	b=AwH6TWfOVbQzNX4SSZCvcYjFnppxZ3KkLNAKo4Cqkd/7Vz8VdDQu0XoOtOudw3jIJNpv
	 OvWFYhD99M5o0JC37Os+Ra4k0IzayX93mh10ZCIlvB5p9T3blUQvlm2ZTSULiMNOXxTZ1
	 7WEASN5QR2XliOyFj+6MPAVWN1Co2SQhlzIvv3LHEQ8gXLbjI1mBymzfr1zeCkNPYD+0J
	 4t/KwJc2vAFBvUYTN/105dGMZmAbNUKLXWM4aP7xf0PXXG+RAHdhrtFPhRo8LLkrYiDWs
	 DCSP6oEgh88o508f6MT703ij5Y8fygKAVLW/zRQCzt0rDT/IY2UVkhglRwCYWe5J7Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:In-Reply-To:
	 References:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=LGDTuZy9OVhYZGY4l4ckFZXzJ78ESKwM4UVAWRTzOes=;
	b=IhO7e249PY0aJT9wWwi9y6khUaE+IS/U3ce+O5oJR5Zhl//aNd/81yfxqrP/5rN1sj7C
	 Hc0VZ5YCLQK3gmplqsW/NtUFTOQJW12KELo76b5oDmNOrbitEO0NdeGUzO60l/YNifCHH
	 iF8aplFl38ubGQgBoO1Aqw87nTsy6TzeU1kZykTafiqDcAjXWzROHgKPTESixuLKmcPD3
	 xjZG9IVHSVqLMvEJAqfGrguOxXyIpfmesjruePHxbiBv3BrerDaApmoqsVVtUwVYuI3Fz
	 cbk5zKJayH3s62/NOBBytqUQALcxyqHY9A6nOfMxwaApb4Ew1j509NtcY+OI3dCtkGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="FhTXJn/d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F4B606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FhTXJn/d
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so12777a12.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 07:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955129; cv=none;
        d=google.com; s=arc-20260327;
        b=aiJ6yGIyhjp0fpFh9UsmU/yJqnfzbRCYHUPd/iPRgdgKoNrJgStfzlI8A6JAfnFy9+
         UN06Ghd9z/CPkKtbaMyj73A7sq6TrpbjwSXvQ8FuaXZKWdw+yZFVcMJkss1jyccHUfwL
         04zMUmwy6UhBJSmCiF4q/z73k5ycma5nTfkmQ3ScPQ5F1zHFjauu4P7BZ/lZYZMHLboP
         mLbruHx0i/OTEtoGQDX03T95QkA8Bc2aK73xz9gicLayHh02jFp1zxKUfO3VyGlv48mB
         4p2uXDzZnpUMX932wDy4Vdrx2qSvlKdlVM+qBYnVgQn8qh89SVoNwRVPCPCzCxIqz2L9
         DpeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=LGDTuZy9OVhYZGY4l4ckFZXzJ78ESKwM4UVAWRTzOes=;
        fh=ZAGgUgOVBH0Ll95+ZKQjCGtauzqIRiMtIBxb8lqw9zg=;
        b=tBO+6QlbKbqHGvxhTaYOQNVSKypKBA/oLGthe4y88Trg+1NY+a2C/tYwJrTuS8HEf/
         T0uwHglHofDmU0i3drERIEqocjogU+ArtUxMbpMYnRnWdSmvFPgEJiU8hD43A4WBaUu8
         k92fiP0dza/u0YHLyO9xCDrNoVXRBKvxR7LBGvPNDApdcN9epgDzKhQ3vka8RnpBEvyT
         jAVncmW7rgUCj8MYp9JKDUsx0dtn7X/vqi6H13tGWmKikETABmiHYKHD1qXqMIlW+tWd
         wdL8u208bf7oiNAD99REtya0D8JJudzxqShxAK+OzmXJlXEKB+a6c+xyEjvEO3qYn3Yw
         JU4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797955129; x=1798559929; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LGDTuZy9OVhYZGY4l4ckFZXzJ78ESKwM4UVAWRTzOes=;
        b=FhTXJn/dtq8Z5X9OgttlVzYmTxkXfHOmWFoS+afkQZqXc4UmrI6urgQqHDG1ee7vtd
         +eeMh4g0m8zK6/+vPX3jsunoU8q2tyyUkGczsX0hTs+qm1PGduMvuX/YRMqx6Dp/VsnV
         cxSGOXPR/mJyzto+9nt8ajY9uE+r7ESzVAcjkKzmxzDDgFIkh3PUYDHcstUHkyb9qmtf
         cJ6A+kJuwGYQoVYki8uX/0JHYRdFBuSrVLsC1ibJpCZVRJlQo1LLTlmklCExEGtB6Z+Q
         EM9oodxTzMt3dBRJmUr3Ai9PhHMTqJUwmuzEsL/5ka4PHyxCEBDsAs1AvrZxo8OPOtCV
         Yd4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955129; x=1798559929;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LGDTuZy9OVhYZGY4l4ckFZXzJ78ESKwM4UVAWRTzOes=;
        b=MsTBUZaKKqahB/QRycJkHpDBeT1qxrqvi8GS4MQjjy0SLlxGM5nSwZqPbHqxR0v7GR
         PSuBeB5Ju7bZCAM1UxwgW3FSTHDbSLYS4lucQM26S1rtuGe4MseVZn1d8/ZcnvzqXlh2
         4+NOSLrfdFhlqz3u+YRGB1s/eqPlmCBjdaT7vpNaBen+qo1WqWLrYCM+M39ycV37AE0P
         VHTLWRs+6sWih+4vsv2TXl0DuFx51HgzMNt45xlLE0oUyiaJFrcKELRAXGe0LZOYnwo6
         PyLA4WKz6q84TWlG5nkH2jTQ3nMChdkzlYmtmnpGN17s7DjBN4CcwXilQJY39fl75Vg2
         Zjlg==
X-Gm-Message-State: AB4q+uGEjK/1nCBO+2pPH8gCy3gqh5+naqvmxDQWaENP6N9Aq+ahWxrX
	EBlkmh/41VgnKkJan9ugTUkbYYgPLhx2C4FdDJj57MsiQefbd3IPDCPqwO/MGwa1Gs4Pv31UySb
	GExzGDNmg+43N2J7uqXRlHpZfIlLDF9kG596Aume9hWMPSUOP5MEnqSZI
X-Gm-Gg: AZFdTZeLYOsOkX1SQ1Ii5w5bbq67ksccYcE649w7iV/FmjdysWkF07iGFKVMuxFpc8S
	Sz6KgxPks8kkSqdr8cUduwHAmKhn+4RmyrgVKmALOVOvIfEA0vlDK5ZdBGwtPrGgqtf4jHjoYX9
	gdpMNIhHQ+wPXjrdFtLqmhPYLbXkiljPx7+2V0AWXMQYz8/Q4ZiyYLN60LxGz0KdGJVYVnBELRI
	u4Z9gOyWKSFLKib3i/V7hgBZruq6pOvfKBZNpaLwCaD/xkCntRXxXHhqeLgtv6bBtfowfwo4oVK
	tTZtptxYbifPS2Jw6NNLyx3jsKxkMNxYmPQ47ZpTNB4rJiQXZkju2kldP+D948LGsOggT+YJ4g6
	BbmPbKHmJuvDbhrD7Vx6j/C1SaFSf5f0sll6fPjG3g2WpKO0+9Qo58VlbsyLO8cFupTosLhtIB+
	t+DhyIFcRBxBM8+P43tzYT+uPr+VjEIlQ=
X-Received: by 2002:a05:6402:4414:b0:6ba:12d7:69a8 with SMTP id
 4fb4d7f45d1cf-6d28e1d73f7mr63187a12.1.1797955128966; Tue, 22 Dec 2026
 07:58:48 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 07:58:48 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 07:58:36 -0800
In-Reply-To: <xmqqh5g62ftn.fsf@gitster.g>
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
 <2070c150afa9adfbf4c83a4cd7f2dd68a16a038b.1797876574.git.gitgitgadget@gmail.com>
 <xmqqh5g62ftn.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ravi Mistry <rmistry@google.com>
Date: Tue, 22 Dec 2026 07:58:48 -0800
X-Gm-Features: Aa3M54q8hLuHQYcdn2kL88r8LT5wR_0GLLWeIDcLI_khudpoz7irE0-MWsZg86o
Message-ID: <CAF+mdieuQ=Qp0tMa54b1ryWK7CkdVJ1azBk8BKy0KcKYBUpVkA@mail.gmail.com>
Subject: Re: [PATCH 2/2] http: add http.maxTotalRetryTime config option
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Vaidas Pilkauskas <vaidas.pilkauskas@shopify.com>, 
	"brian m. carlson" <sandals@crustytoothpaste.net>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

> The commit message notes that initial reactive 401 authentication is
> excluded from this timer, which may be worth a parenthetical mention
> here too.

Sounds good! I will add a parenthetical mention in http.adoc (noting that
initial authentication is excluded from the timer) in v2.

Thanks!
