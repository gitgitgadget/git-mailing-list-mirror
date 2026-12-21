Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842794;
	b=S1VXuYQQT7ZZJL/L9sj/vfO7Zx4cSbfkT9FQBDY6zfH+HeQJrNtdhTENpoWKeZj8OAT6
	 a4bzIraFLFt4QRRKlroFBNiTSzbNZVaBkUwcAMQ84Z/runKX7W2MtiBhISs1MXfl9PW2v
	 z7+a7/G+qW1ANfz/wAbmVApeQUPeOLZYgt+B40P1aFDqGgAnEhKRFkaOE8bBDSAAmJRM0
	 VcaN+w/owSVuKwbDBNVB9MoEctur4p0NmiPuprc4rh1wOCuSfKtfFPs19P4CdYr3BH7m+
	 g5w51Wrd0++zYkKUDDmAoTkDWFvbAhk5RwTvrhDjeJR8836//Z3vbfKxnM/e0k362gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t5VYkHU2g2e6eS/dSWkI89Wpf75+tU+1npn+wLpvww4=;
	b=ocHIsyXb4ra3/HJ+gHevyyYWopV2CAQX8YTDAP9WAEj3LhVefXUcm3AwlTr5ec61vPdA
	 UkbP3ANGbUYJEJIuELNVZQMLpNm0N3UMf4a2YTA8CdWKlFvSJm1wXycIrVUUH3xpUOmyb
	 /UbBTNuZ9Lqr5396JNElnBehxkqWT2z4hUxEtPBodbzGeHO92UlDTHS0vpNIvO/BUtF0I
	 Nh/EPSoQyvTODObHWJgzMK7FCRBYBVvPqh09xjKDyJ7RK1pEgrnkfaHrVASXwHCuJKrUV
	 Agc1Dlkdew9Ie3ven+L5wQTtYi5pbh8VD905nilqS7tBdGHOW2zB7rIR3fDRx69HjWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIXOtkzn;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258B6606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 258B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIXOtkzn
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2213427a91.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 00:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797842793; x=1798447593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5VYkHU2g2e6eS/dSWkI89Wpf75+tU+1npn+wLpvww4=;
        b=XIXOtkzn0TBAkNUb785VZnaGndM3n+o0OWwIj5ZRODxyS9SM/Cok20qR3ss2xh2mze
         4odoqX/yek0O+9VA/xuNUxVjrAGW9TExjLwEUnqbEtxw4wveNdT6U2pDeVSftnGvDvlK
         m1+oYMpYu/bVI5mlbQD4JbY9+nwj3lJX916WOxbdeabcT69zmCAVU0Xe0u8Hvsr6VknN
         oaFjuDrx5VSKYmHCJH18hTOM/zi0o4mgTo2g3JPtcbGsxRUdLIpDEq9wt4jIvWjV8ZfY
         cZSC5Gl8mM2HeRK0wLEC1SKYrXWcwFDDYBU71arTOOFdq8gEvI4YGumbq5Yulwmaq+lj
         3sXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842793; x=1798447593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5VYkHU2g2e6eS/dSWkI89Wpf75+tU+1npn+wLpvww4=;
        b=LN8Q7UXjewub2Wq098diZrDRl9xOGfwnw8lhsPgvGf/xqylqNodK2CLMKWvVF3fBiu
         cdHUmTbwS7MX99qEg0JRy0Ca8pJjpa0NPf4w/gVI0zaZDB8YbOP3kCHNacqqfqzENf6S
         gxDMQoihNfoPaBKY+DzmibTgo6JomqcmjLW8KBBggQwji3pc1zhl4CRUZUzWHwc7RgyI
         MfsbZKU2BNj9mmpWXAHY35tyLu3CUDPHni6N6AVRWLgr0cXT2/0jND+AhwtNRjS2MOLf
         /Bw1Q5mHWIFw4NdCrH3oiIs9WMPhvoS0IMkNYw0fgw2aJ3lNGTNlg0t1hygCcBrkDxNB
         KAGA==
X-Gm-Message-State: AB4q+uEYRgkAmHzdE90BynaxGgYpxajNbPlAbXXerAmdydes8Zg9cJ66
	reviaDe5WH/GtyD72eJKxIvO4v02zqexikM6C1Jnq37kVeNP7etpruCDc87evg==
X-Gm-Gg: AZFdTZftups71DTtfafTzDzqJuFU1EWzYZHp9pAMJgHOZsgPA3SnstII8A+RtWRwgOV
	cmzOCJAZsRC2LSI3Ny50ZRZHVD/mCplEhHUo2yirNn6Kr/HMc6Osh/GxDMw/+HWMrfp6RLapjk5
	akyezSmw6J6bhsJo1s5Oja/JHTGhfP6eD7OdpeUD/RdMu00hchARdpixkW1+j4Towbxy4JJUVei
	mjQl9csQocxS+FqmOEfNTuBfE4SSl3oqmjR2EiULt/ORNqGUfhV+Gzf7FSnVkzJtOc6BDdmJf4C
	sLiRYYyCWXe289PeDYRUI10HOzfnH2EJouRu2/bz9CczIuh9rJTiJFVUyN6dLSEKHKiQnb4TQxh
	gxtl8Kn4DmMSb29TLoA0rxht+tPFQiwG1RRpFcASlLiyAh/1mc8V/TUFMh7W8JwckT6ZhjnO6ZV
	PWSwtPPu9XjmHfB6CuFB7mWl7ewLHX4YEW8HV4MbAiBpBj0JhY+Ta/9qoG78V7+iyB21TugIFCU
	9teQqkq2q+5byn5rrB77XhxxV3GSTC7xgeyMcvFMf/0LbAsASRMTFj2OK45+jCwqgf98Jftp2AJ
	I8t/o0q8g4dkVvgmHnamY3/pTuS/h9BVB9qN3X8VFbGfd5tj32qPonB9eNWcgNVW
X-Received: by 2002:a17:90a:1096:b0:3bb:97b9:9829 with SMTP id 98e67ed59e1d1-3bb97b999acmr478611a91.18.1797842793260;
        Mon, 21 Dec 2026 00:46:33 -0800 (PST)
Received: from [192.168.1.35] ([103.215.237.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm6096935a91.1.2026.12.21.00.46.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:46:33 -0800 (PST)
Message-ID: <2d991e8d-0d04-4c33-ac87-64013a5954f5@gmail.com>
Date: Mon, 21 Dec 2026 14:16:30 +0530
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
Subject: Re: [PATCH 1/2] t0000: move EXPENSIVE lock setup into its own test
To: Jeff King <peff@peff.net>
Cc: Git mailing list <git@vger.kernel.org>, Junio C Hamano <gitster@pobox.com>
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
 <20261218-ks-expensive-lock-setup-test-v1-1-1e93d4638f24@gmail.com>
 <xmqqld5lltg6.fsf@gitster.g>
 <20261219055915.GA1759170@coredump.intra.peff.net>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261219055915.GA1759170@coredump.intra.peff.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 11:29, Jeff King wrote:
> 
> If TEST_RESULTS_DIR has any metachars in it, that can cause a problem.
> For example, running:
> 
>    TEST_OUTPUT_DIRECTORY='/tmp/$I_AM_A_HORRIBLE_PERSON' ./t0000-basic.sh
> 
> will fail (both this test, and the adjacent existing ones). Possibly not
> worth worrying about, but if I may plug the here-doc snippet feature,
> this just works and is IMHO easier to read and understand:
>

Indeed. Thank you for the suggestion! Will use this to improve the tests :-)

-- 
Sivaraam

