Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014434;
	b=OYMRwyJ4MHO+7Qevtp23uPAZyN2kdlHGtse7n01mLuUCJNexDke2DYGm4kzAKVpcnNC+
	 cY8dJn6XMFe4rMtLck1MtJzALZQrY6Wvi+nCKMOBFGHH8rGIIIQ1tVsHzGGdQMCP+jpX7
	 OQod/eyhcOURCpD2lUhzDatbvoHkqbBySVy1ijh5430qw/xbSFL0drL276MYnjckT1RDg
	 DJFYYuUXAxGyjna5GLiMrZZASHkre25S3kVtwfHxZ/6PE7gvcvHjHCMwC5t5uldqeFchu
	 XStronYk+JcaNCfi3Dua2pI40MyuUPbhFuBGLuLp2FIEClOOvcE10k0jwL55Kc/E3bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HmT32JZqHh4Bhsepb1xmawhgAVkoqryLwOhITNNckQo=;
	b=WxLQ93IpJHk3FqQjsAjtg1YE8pXbFu/eNp9Ma8VXmpmrG895/iYUd4HEb5+QqbpL4Qpn
	 Y/NnGgqsDFJ7oQQGS39nocjzOmVoB5cXu2UoeWVmthgopUxOLB+xhTIapIohwwmaDIAh3
	 Pt3YvigQW8CqurYq1vFuHomUo0NxOb0zUrbFD21Stoin2u0fpREJGD0dl8MyhkZe8xifS
	 +B7xKkwOf3qsTPiTsX6nylmng+G4l+t1hn4JacPgKxwuhbk4IiGE/arSVPTq2EoVB03I9
	 WCAMLxSyZGy0HoSJdfItkgoY7/eUr2N9D04a01jg9gYr3ldHVoRxhTfTwJEQev7g9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUnxRdfZ;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB66606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUnxRdfZ
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1525052a1so491560a12.2
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014434; x=1797619234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HmT32JZqHh4Bhsepb1xmawhgAVkoqryLwOhITNNckQo=;
        b=PUnxRdfZ7jtTOeGD0f3722Z4oM0TJ9c5d/WGDsGE+dt0hYO8RNPQaK28rKHKV113mB
         nDaSTd7Ga/ee0B/B180VB9vYwFrCT1z+UTgAZ9O8wfM8xkW0PXqnxOho97/wwH1dcQ8V
         bJmZBjcmm4Nj9f2uGaGXAp7Dgm9n3ZjtorXmGeeVIYV2ojsoWaNYImYpPhxg/d1968bR
         Bz7qtLl6oy/7ZcPwnFm6vDZ2AZ0p/ai9H+5RFJMpMV9ERYzGPVh0QxoUq27g7t+8AzDI
         ERVWxz+2jbOHLB77QO1+k9CXcmX0VMeNxIO0fEnHtaxjlDvg4UvgGmFdEcjXymHy3dDY
         GLAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014434; x=1797619234;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmT32JZqHh4Bhsepb1xmawhgAVkoqryLwOhITNNckQo=;
        b=opXNO9djA7IoX5G7LFNz8waWd9MYYxCtbf0JouQCk132glWbjKzZ41kF9X6dqOr+Bm
         PC/yyAAOY6sclE87WTDk3gXK7zwDXsyrBbqmGZSmpsjZikxXXf9yjw4nVPQZwJaRDtV6
         32Rqi2wi4fqXFV64lsbxwt4mrFOCWs/iY8Uj3fE9ZskeW7QOJynhHW/DcLhq9MhM1bCn
         CpFGUO8d6Wjjbev+LFArLlXEP2ztj1hoP0UtrXbsbhOXoM5pooIIQML/45OivTpsYBSI
         MR+XBoVVuzaPstaIcZgmjfgMRMX/DKoP02xHWJVr9xJ9x5Nn7mG/FaW9qHVrI3dC/mCQ
         VdaQ==
X-Forwarded-Encrypted: i=1; AL+hErFVJpQ7hHESxIrv75Ofds0UmdjgLWbk7maMDeaZ29Fk9lyc/fT7k3eBQAALAuj7RHi4oxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmchszJYs/hZhuCl7mqpqVcIssz9MOFkyKX7zgodC553h5J2q7
	yy837T+eKC1fIW1zQmaMN7lkFxEsGuOoC9QQByN7shGcgEGD41Iyq9Dl
X-Gm-Gg: AZFdTZcrGEiCnKutu1kNABHRGzQ8IhNA91shOJdp0UMn1BLP9fmP+B/Owfm4ytz+u31
	uW0g3VvWVy+tN+O5LJutEu50WTEvrKpdPrkQgz3aqn0e4WGREq7q4IrNpm+3MNK9/mmrXlovij9
	V3HxZ/0pFPFgyoM5idbgrcXIuJw6GNcvR46ihyDZ+vb4VMBAI3LeSKZzuYZsgJJYYmWhOMhTQEn
	ciug3CeDus71NctGH/M7uqatiBaiDiSXdSPBWTBPGuzan/pTHPzk1hH6g4F8KYN86qcrT6g6rw1
	a1ukalthEVCvpDOa6rf+QnWqdqC1VAxXE5TOcUI5CJQGLIMs0q2h0SWQvyskwz8o37+mteNc+Nc
	U81OF4FlNtL6kqlpqKB4m6lcEPHY16AppnrqITW4iTRcp7waTnVgkwulPNW4bQZf6aW5VVLKbAj
	zmUkL+en5GZww4SMcYXJal8DaIL7yRAa8rXPGxyQ8hoGrTc2X5TcVX9uvPsYDvXev45vZLbArKr
	TFW155LmY7sDi8n2tWXtyp4EZFir+dlkG8tnGIttE3EXG+rSs/Y5sTXT+VqB3lIxvxdUm0OfKJU
	//pjc/f3kIq7hCDlykIfIvIRnvNrUySI4mIsKSHVDim5QfM=
X-Received: by 2002:a17:90b:3908:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b8ba86a207mr2825766a91.57.1797014433664;
        Fri, 11 Dec 2026 10:40:33 -0800 (PST)
Received: from [10.0.0.168] ([24.10.242.206])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm3027061a91.0.2026.12.11.10.40.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:40:33 -0800 (PST)
Message-ID: <a05264eb-acb8-40c0-898b-cd3280f013fb@gmail.com>
Date: Fri, 11 Dec 2026 10:40:32 -0800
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
Subject: Re: [PATCH 0/3] Make orphaned commit checks configurable
To: Junio C Hamano <gitster@pobox.com>
Cc: Wyatt Holden via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org, stolee@gmail.com
References: <pull.2264.git.1794337920.gitgitgadget@gmail.com>
 <xmqqcxrjz7a5.fsf@gitster.g> <4dd2d232-8c7c-4be3-8e65-83392780f527@gmail.com>
 <xmqqfqw5mxl2.fsf@gitster.g>
Content-Language: en-US
From: Wyatt Holden <wyattj.holden@gmail.com>
In-Reply-To: <xmqqfqw5mxl2.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Junio,

Thanks for suggesting that we measure this before proceeding.

We don't currently have easy access to the original machine and
repository to rerun the 204-second checkout with instrumentation.
Our evidence from that run is limited to the captured stack dumps
and observed checkout timings. To evaluate the counting-loop
limit, I used a controlled synthetic repository.

I compared breaking out of the counting loop after the fifth
iteration against both the unchanged function and skipping
orphaned_commit_warning() entirely.

The repository had 50,000 commits on main, 30,000 orphan commits,
and 101 packed refs, with commit-graph use disabled. All objects
were available locally, and the commits had empty trees to avoid
working-tree update costs.

Median whole-checkout times over five measured runs after warm-up,
using the same instrumented executable, were:

orphaned_commit_warning(), unchanged: 506 ms
Same function, break out of the counting loop after the fifth iteration: 
504 ms
Without orphaned_commit_warning(): 85 ms

The phase timings explain the small difference: approximately
406 ms was spent in prepare_revision_walk(), before the counting
loop began. The early exit reduced the counting/output phase from
1.68 ms to 0.32 ms, but left that preparation cost in place.

Let me know your thoughts when you have time, and thank you,
Wyatt
