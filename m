Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098664;
	b=SvbpawdDmnEzASZo/kGweRcOZKT0xX1I0qEaYJqF+D3fXk0Y/of6aPGdQtwoAEVzVEwC
	 Nqnwlwt4rseX+ejWSHK9sQxze6wsFCNmjcK0mDI9vYv7Gzm8ubxDZ9t0a+5+DGNetI+dC
	 lziFAQBJoLCPW/0pSgM7RcVEUgEbu3fF2h5QL4slapaRoeiUID4tkHQTz7VknV9f/lisb
	 Uf4keDBw/8vrnTsSLbgG6+YpvRf4CJIBZNu769VZIGeWdQrT5ppQPNM2xT0gu4Gy7mGbP
	 WaMeoJAr4bmOI+SgSje2OlQ63NrDHuBhXAPXRtOWxxAiFRuewOQ6njvQl1yfIv6w82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=anWEwq9tXRIZ/KMhNv2lFpZ/ufoSiP/US17rrRgJtLI=;
	b=ax0ZhZu3rhE5T0pc1RQWZM6Lq6/cqRMT3ubTSU92DN8UvFmdhlVkAIRiTiVa1HJrLoUJ
	 h03EIMnC803QPD+OiyUVovhPnjg5dpmm3L/EyoziLsp3LnsfoPcWJZoZRKyndhrI+ecLS
	 Rf82/ua6ez0Owa2EgNOXQvc0dUI+3htG3GgrRAPCKGZ0YETcsr5H/9wHLDwh502fGQr6r
	 AJxJv7E/DEx7W2PcHRQupKyLqrk1cXpVCBws4YcGQeLlxmpPiscWDGEqnHhoRTeXBb3uz
	 S26++n5MsQuCd4GEAj/t0v+YRMIBRpkIsouvVCMmowxgAb5GHv4hqJ180ClXFFmTO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed+5zMit;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F335C606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 07:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F335C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed+5zMit
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1300608a91.0
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 23:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098663; x=1798703463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anWEwq9tXRIZ/KMhNv2lFpZ/ufoSiP/US17rrRgJtLI=;
        b=Ed+5zMitzUZh/5qOixLn/kUV317vjEQmbymbtprzlEuGOzZJH5+/jG6kWYGREWuQQS
         /KI1fBDVeqXA+WF2VCXj1nCYuHvJy//ImKnaW5N3t8iBPtV7V9gDh5WkUzK3xCjOb6he
         akmf989BJTYl5B1JmFz71xlT6IOqFX568IgNLkByxWgWRz6Qyc6VQony4kv+FY1S2ZU6
         zaKRT1MBPsRUMKve5SWbS0F4NGTBxEXYOyeNfQDX0I4eHl0ATc7Sw5cxtzhjiVVPAVqs
         ZLOd9bYIbTrssm00CO5EW9ncKVad3LItwzSGFJBGky8Z1g4ZszLYkXIbPu2KuA2t5usz
         qXbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098663; x=1798703463;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anWEwq9tXRIZ/KMhNv2lFpZ/ufoSiP/US17rrRgJtLI=;
        b=co/mLbT2bY8mRouGH7YQsdrRDDJg4sTZH0IP16J9ag9NTjtE8gTN+biRc90hHqSyQN
         D3FvGQ/qxPaOF7FMtQyKUCgk+/QvoYpYjiSznc39lgU8nZFqThISKybYYUGGHqJQlZs7
         lDK7zCy26PV8XVBZR/5ao29U1MoALTczEg76BIZE5GXsZa1+QT5BLTCByEiiNJoOY2yc
         ojtGEuuB+B9KAbKWmq0M+21GTy7GWAxG0WLH1i+XfnGFpJnTxH2gM6ihqjTpfsON+idW
         VUWOxFvIzBnFvjFr4ZZRe9mLyqeFaMdghyohkNYLl8XmmOfNVlOsw1R/Wqo2XWLnRpta
         N+mQ==
X-Gm-Message-State: AB4q+uH+JDJS8Xg6T2KXgVARr2yefB++KOSgA+/wg+WqvhKZK3ZVmOdD
	gUNzkAYtQlZFxavsJOAP30maXyndw72YdURQy8YvbmaNlxnGXwaUUrbKZ5pUUA==
X-Gm-Gg: AZFdTZdLfS1JJMrQ5agc/Q3zONRGMzUcYBLGW0Y3pqkBGypeVX2g6F6c/2WFG4x7Hck
	E7ps2soiAa6z+OjRVCCOolMvafsIE9wl/5Z33GorFrGWp5/5xOnNy0fL0n+1EKA7z2UzfB1s1Dr
	SoooxH7LFLBFwGykPAoMSQprJ+2Q974XrQ3Om9RU6Ty45tjyOacNos2vgRdi6aCxFx/3SLH03LV
	9buF9r1QhAcewxDK0Xon6Xv0tdIEywzj9Zs5x+9CrYQpMz5ROT43kITk68slqkcf4k/MBJ0tt2r
	xfOxHcRkTou3xIt0X7sc4d1AsTGAKliPn7H4PawETIlOrWrGJnOFMEoL+WKPclz46/gMzhIMwev
	qkcdfHyNgXOYvtO7ubiDYD5l3kWeFOir8+42Ib7ca5pbccl372UaqS1K583pciWx2o+98A4j6Xg
	5+mYJ2KNqKaSwjM3ojYx/t3rFIqhVCgcdJu7itbQa7qCUe111Zsb/pT0FjOkZ6DA53xrCMXmJuG
	qfLhYiiiPebO3SACGLtae2zHStOfR0rb5AT8H/kpUS25+fxeXxt2R9I9d6Zg88NQmRP+hAslzwZ
	EfW5SF3RDq56kK/GLEvpwAOel8BxbXYIq9Mk2LbREl9SMJT2H/Ogkun6+qX0Wzt/P1cVmMHrF8+
	eGuSz4VCtj2h7BkYQ4WNiZCiC13eweoJ3Mg81Jm4cMjFV57mGITDTDCoazl7o7FARYKdu/Hd2av
	lXJLsvC9ZeW5g=
X-Received: by 2002:a17:90b:2b4b:b0:3bb:b7c5:6fdd with SMTP id 98e67ed59e1d1-3bbbb453a08mr6643483a91.30.1798098663264;
        Wed, 23 Dec 2026 23:51:03 -0800 (PST)
Received: from ?IPV6:2406:7400:12b:ddd7:682d:3b0e:b023:3ada? ([2406:7400:12b:ddd7:682d:3b0e:b023:3ada])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm19106869a91.1.2026.12.23.23.51.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:51:02 -0800 (PST)
Message-ID: <c4b85585-910d-47bf-a5d3-37716858bc54@gmail.com>
Date: Thu, 24 Dec 2026 13:20:59 +0530
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] t0000: move EXPENSIVE lock setup into its own test
To: Junio C Hamano <gitster@pobox.com>
Cc: Git mailing list <git@vger.kernel.org>, Jeff King <peff@peff.net>
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
 <20261221-ks-expensive-lock-setup-test-v2-2-1884aa0b429e@gmail.com>
 <xmqqy09i6x5g.fsf@gitster.g>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <xmqqy09i6x5g.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 04:48, Junio C Hamano wrote:
> 
> Minor non-blocking nit.  Now that the outer test uses - <<\EOT and
> 'setup' uses single quotes, "takes the lock" "true" right below it could
> also use single quotes for consistency, though there is no functional
> difference.
> 

Ah ha. Indeed. It would've be consistent to have wrapped that in single 
quotes too. My bad. I'm leaning towards not sending a re-roll just for 
this and the cover letter typo, though.

-- 
Sivaraam

