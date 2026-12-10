Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923218;
	b=pVsAO7AJuGrse0CRBrn3unSe7hhr1X0+rTVy21AxDu0iz9keHSRFNd5tgazjaFqSxzrf
	 V9feD8FIYWj1yHtYa/5QVF4zLpzVwzRODAgmOxqFgRP1z7ZsXwaMwOAh4weoy1Z+MS0g9
	 dzgxDVHrmuRq66oKujlQ2D9LjnOFI/cqrxSgbjK9N3Nohjp9jkTrc2JqpONlYyyEfAX96
	 u+8BMW3PL+kv/F0xeIWC2tqTp2cNP0OyukM8Mb7oc+evIDOc+khFjodd+QKCJvioP9Dox
	 xoAyDbzk8Swr4vksyqJN1q03eH/qPhHSIOIidhdzyPpfTUQY0PnSCEppqlg3IeYqKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0+xLGVlKk4tex1lrjdcrLcEbDSTgciZERK7UOFKXok=;
	b=Kl1G0bUUKSL/gornSm3hvydfBPK+0P9nKx/aaUF2QhoRxN6Z+GSBfrR+ASMsryw0pJac
	 hjzsoz4hrHxGIFfyTheH2kD3KK1opQhNLS/xFvf6lC8A4uMlUcPi/UmTnuN0YQ/I3xjpS
	 Oorgdi7TOr0Y3PH8bRDT4a8gRazIbFfN7S847yp/5TM4laqUBRLhsd0eGNFue3an+yikV
	 ptyPRj6csHEUdFkH4c2DpDNkBMitoE/vNbfflu5w9WC8SlGMJQTZaKsCJJbZXFGLtBhXa
	 UWNYGGbdE6MypkzvN0TRQx+8okORHvla6Z26NopGYrEFSxl20SKgYXioMXJcLUnTQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9F9S4CN;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4616E606A32D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 17:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4616E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9F9S4CN
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so4608a91.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923218; x=1797528018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0+xLGVlKk4tex1lrjdcrLcEbDSTgciZERK7UOFKXok=;
        b=t9F9S4CNhaCGNiw0pYmgsHgnEopeG5tocEb0Jw1Iw+tcO5KhcoOe/rICTnQDZ1+Pzy
         6VuqogqJqnkRe9NS/CHnQlKhIQ5eQpKrTMXzp4UsW1ILCcZzOCUt4rhi9V7OE+r/qVHd
         7K1kOODRZemlAUcr7D03gAxTkukgbUK8YbEWLLXjey9n60xPAdkM10VS9/r8/E5XXsAV
         1kB8k2iTejRTTSJrubA96QL7VfUqcknnmtqpCWnGCfdo/DD0x24oZb2wCHcKFkXgHuDo
         TpZ4+YFGR3ZKXepze0OYvdffvEDjbxsxr4znp/GwS0oSn01gH7ywWyG3tSQlM0hLnxwF
         EJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923218; x=1797528018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0+xLGVlKk4tex1lrjdcrLcEbDSTgciZERK7UOFKXok=;
        b=cFaKbGZslrUSkX/lvpZkM51MJLLj7QxiDyHzz+U5GJ66b/woCQGvo7vnPVAxKw2Xw5
         JzsubcXFt1bGEHJAV29yn+xRmIeHXJXA+x64pio0fG9KBJvoXUpBzYUE8gW8QY++osIY
         mBGQl19vTCzahn6005n6uFCs+VYZE3U/PU7uGbpGhragU6xuLslsGW/KwOBKic6txVeR
         PUz96Ca2M9LBRc6hVLSFTITXHB4H3C8s2FER6uL/8QeDiEodOhdvgcNfc9B7iAL6EK1P
         BQhBxou+6Z5UOaRJVX2EUq67yrmj/v0XkxgwUe01jJqHkMVBkiPqfjnNogrVDPlJsnjR
         yDHQ==
X-Gm-Message-State: AB4q+uFckVPBSQyb/N/XA9X2zy+Vv3mc90P5Fyo6FjdyYBEtxA/7NFPI
	i4NFOzC6XhmJhflDGAS27HsEFCIVyKjN1h5kc+ZCjdgGDOCWlcTsszWXsj/dXFz/
X-Gm-Gg: AZFdTZdSanS7XCS3wnuxH/11l+jz3mUjc/gwKDxmZrosQ3U5JQu+2WkrujKEQQwgWzu
	yot18NiZWWutUUjW3WX6v5WKQgIxs6/UXlpx8pVa7ncEYYCAdOmyu8gtvNxb/gJswfFknclIOCN
	P2vwRfWwPDtgWbNqg5xoJsK2+F6pql7LZOdySUjYabIzF/26E/EfYwYrTt9ODaAvF5QUY4vvToT
	Ogf+NxoxmMS+XmFl4nEE+Okqywx4mIIzK4oio6ypEAkz7r9Q713LSyyRvA1+cN+lmvJpttZ/F0b
	UtN7JVHiR7BWMvV+M7FdS2XdRPHzIuRHHYp+TYaqYi+858Y3npASm9wSIM0FAjFoPa8RYUpSo72
	J04JTau0EX12jo3RdgmIvWhLA8MAxP1d5PMWuDLW1+64xxLiGsvcwtFA90MP3cBOadFpDowCviT
	bRNflOd16IWmy9UV9gJ6pe9mJDuCGQ423btdDAaXXxKT2eSdvSzJg79hfPGhwPBslhJ4EYSYFqU
	YYwBOEpBzcoc713jzqCXKvimR+sqSsH+buK9X2OoEyzOsxhpLGjhUm8a/J9ltyRLU85GZ+M66kY
	Ql7a38+TBBJWRnJE3dieZZskzgHU
X-Received: by 2002:a17:90b:51c3:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b86f386a52mr5949561a91.4.1796923217503;
        Thu, 10 Dec 2026 09:20:17 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b80b45e3sm183061a91.11.2026.12.10.09.20.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:20:17 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 1/4] parse-options: add OPT_JOBS()
Date: Thu, 10 Dec 2026 22:50:01 +0530
Message-ID: <20261210172001.9910-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axrDhIrBgtqSUD1k@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com> <20261210143938.1453845-1-agab0323@gmail.com> <20261210143938.1453845-2-agab0323@gmail.com> <axrDhIrBgtqSUD1k@pks.im>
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

Patrick Steinhardt <ps@pks.im> writes:

>> +`OPT_JOBS(short, long, &int_var, description)`::
>
> Options like `OPT_VERBOSE()` use hardcoded short and long names. Should
> we do the same for `OPT_JOBS()`? At least it seems like all current
> users pass the same short and long names.

Good point, all three callers use -j and --jobs. I will turn it into
OPT__JOBS(var, h), like OPT__VERBOSE(), in v3.

>> +	Introduce an option for a number of parallel jobs. The argument must
>> +	be a non-negative integer that fits into an `int`, and may include a
>> +	suffix of 'k', 'm' or 'g' like for `OPT_INTEGER`.
>
> Does it really make sense to support those suffixes here? As a user I
> wouldn't ever expect that "--jobs=1g" works.

No, I do not think it does. I only kept them because these options use
OPT_INTEGER() today, so "--jobs=1k" works now and gives 1024 jobs. I
doubt anyone relies on that, so I will drop the suffixes in v3 and
mention it in the commit message.

>> +	The value is put
>> +	into `int_var`, and `--no-<long>` sets it to 0. As negative values
>> +	are rejected, a negative initial value of `int_var` can be used to
>> +	tell that the option was not given.
>
> It's a bit curious that "--no-jobs" sets it to 0. I would have expected
> it to set it to 1, which essentially means "don't use threads".

I agree that 1 would be less surprising. I kept 0 because that is what
"--no-jobs" does today: OPT_INTEGER() sets 0 for it, and fetch has
turned 0 into the number of CPUs since c39952b925 (fetch: choose a
sensible default with --jobs=0 again, 2023-02-20). With Git 2.56.0,
"git fetch --multiple --no-jobs" already runs up to 8 tasks at once on
my laptop, which has 8 CPUs. Junio's suggestion in [1] also had
"--no-jobs" set 0.

Making it 1 would change what "--no-jobs" does today for clone, fetch
and "submodule update". I am happy to do that in v3 and say so in the
commit messages, if Junio is OK with it. Junio, what do you think?

[1] https://lore.kernel.org/git/xmqq8q22gget.fsf@gitster.g/

Thanks for the quick review,
Abhishek
