Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050272;
	b=eD8hB+4qHHbrlXd1+eRxq6ycAdfWDXVmi4wae33xIASgj20xykP6750Tft0vP8279QvD
	 2HFdsURm5/B39pStsJUvVZBbI8Q4DgkJKbRql7br4qMTr6cIPLPKjWUQ3hPKKWlMObPS/
	 widdfEQ5/OF/7IA5V1xi16I4Xqwg11pxo86onkxHtJJpi82GemTguk1xNSyC3sqgh1tbU
	 p5mhLow5o3fF2fRJW6n/vnm+Hw/MlA/jGpZVsOtETCcbRjRzdZ3aKXj6QkObgivkRPGR/
	 lFGoH2WVzCyv6xVgSntpAVIv/jmwTMZyIKc3ecxMSEOAjaPWkC1oZKLjhGe0tUow9nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JvLnCw6CtROZYKrFBfVJQv3+AtYNCeMVPvW2C6V/NuY=;
	b=0ToIdtBHsDxPtGuVzMbcdccGyYeTLhX14yH667pj+UFisMx83t9gtlwzZtWyST6jmCeT
	 k/gPVV7vBmxjJ/hKSWCbwbB0qPCvZv9GDx75tI79nolwN70LavAO7DaIRlSotgSDy0WsZ
	 vfSgC6fzLneR5C4hZoRp4sBZ089NtQdH3lzyZSjNVA6owDojOr3FP03oXxg/1zC8sLA0S
	 TbFA6F6IxHG7/dkPmafInufR475eg0sjX6glPC8wfhxtvTSiayOtxAn+XUtJVvgmJGVgf
	 e/INdz6Y07LbDUAtz5r92LBO47HAISPY9sUdRl8l6K8QaCyER3go9HUyA3BrJVUTxaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vi+AONEQ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C826606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C826606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vi+AONEQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so10247371f8f.2
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050271; x=1796655071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvLnCw6CtROZYKrFBfVJQv3+AtYNCeMVPvW2C6V/NuY=;
        b=Vi+AONEQbC5Gkc74LcpW2J6Nz+bFSGrIw0586qmgAVrTFw4O4GQK6OTkWSuHSmQRn5
         NBf7mPGPanQroOWvXByDtPpbcBv6Uj1YhYl4oxS7thTDLifB9RUa2chXHp/DFSdyMcX5
         c52VMhtSLCeD5ZQZtN3vWbGhxaShTcWkl2wZznHrWcM/Uzoam2aSvLlTBdfFuDRg2HWm
         0fqjnmduZEqJYB67m8sG4QDpi/6YBmSNxIx+iw2qZr0zme/CKicpX2gPIxjlNH1V5AoB
         +06OHs8d6xVV4/VQNECa09oBEy5sG1vTQNdlsbTroGwCCIaI04pxR8UL5mK6noJiUBEJ
         jo0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050271; x=1796655071;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvLnCw6CtROZYKrFBfVJQv3+AtYNCeMVPvW2C6V/NuY=;
        b=U5WzlUfb+DxsqVBJgJQEhGSydE7dyAya3B8APTi5yVt1jGI9fnk6uvUXyu8q8DITfp
         foKQz6SkpHnDt7Pd89VBdgJY9bf/MFKfeGi73PDkHG3seY9pMeN2EOfvdxzlcfmkZPp0
         O+4ZPS1eKZ1o7uaZd5GLRYQ+3mNQzxGoMyf6LlGff+6QrtHj8TkCS6IKs8lZVs4WRGNM
         tpzgBLOphq952wxRMiR73QqCqikGOMdAbP78vj8bSTJZ2s1ua0zYriG853C2sCv77YLO
         ezrxsL0nqPrY5qGLUcSDffJkI1Uy7Jijzf9TWAbrW9IbMktd31rIbV5ZF275NQSof1Xa
         tcQA==
X-Gm-Message-State: APuU4Z/rQIcuKM0f2L2sVvZ3gyz8bVCqTDGJhgOmVxrlH+7f9MTmgHeU
	h36+mezauNxQgRgDXcB5DcsvQihV/xnseNJdk/WfMKlgsbF/UxnXhlEejW0aoA==
X-Gm-Gg: AZFdTZdT+IOfCDgG/eCNqMlRrcpOW1pee6NH3dAjTatHBwe/w4wSUeAkHWBE8WT+7F5
	EHbRzfOUXGpHPo0A9va8/BD7QP6swJdkAdsB+Ves0vdt5sXk1s5wg1RhcNVmLNNRjfVQ4EW39yx
	4gbstqOzxlo/Xwpv04WXn5KZgovgJDO/FLFzrhBgh6dLWgNTQQ2V86aAbwomhM9K881s0jSSuFh
	scq9jNNHmbW/bse0hOQN2iFignQoka6r7R3B/mXWoe3IXsmSMx8NAy205mM7JmbZumfYzfLlACL
	F3J/tzzhB/VsQeG2LI9vRvP8dDM6YyWO0NTvZkEn/RLvlSb7vRfGzWl2AcACPvz3u0Xa4W4n43k
	gsnKsHvW/F+6tD1HTtm2OrUM42eaMIDnmIlnTew07w+KCYtXjy9nLxgiONob+uGZHxVo4Nr++//
	vMrnBWNdpe1WZNt1c2LUauTE4657AMJARz56eFcQPxbUnJWcRhzqgDADlhTi8WYI+y2u4XnPLWA
	GQZLNZi85k9vMXXHdU8Wy3EbxCusJM8jKJtGcCgO1J8ynclZV6ycXteF3R3e26P3bKUgp7ADpjD
	VaUTvTM8nS3eywKXEhNEW1ziSdka+L/IsS3AA+vY0NtK3W+aJpH/TgczdYMfUin4u6iG1n9nM2x
	ebSrtHs8=
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id 5b1f17b1804b1-4bb8880cf84mr683979205e9.16.1796050270417;
        Mon, 30 Nov 2026 06:51:10 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm943775555e9.8.2026.11.30.06.51.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:51:09 -0800 (PST)
Message-ID: <030b99fb-1176-4514-9787-fcd733649eb7@gmail.com>
Date: Mon, 30 Nov 2026 14:51:08 +0000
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
From: Phillip Wood <phillip.wood123@gmail.com>
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [RFC PATCH] quote: make sq_quote_buf_pretty() prettier
To: Nahid hasan Sagor <nahidhasan141400@gmail.com>,
 Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: git@vger.kernel.org, Ben Knoble <ben.knoble@gmail.com>,
 Harald Nordgren <haraldnordgren@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
References: <ee7de58093c69fbbab686a68b5b781bc60d90a2b.1795798429.git.phillip.wood@dunelm.org.uk>
 <CABQNq+mnfJKohF5F4aQZ8APZk1bvOKo0F6e4FPrMuBvG1CpanA@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CABQNq+mnfJKohF5F4aQZ8APZk1bvOKo0F6e4FPrMuBvG1CpanA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Nahid

On 27/11/2026 18:25, Nahid hasan Sagor wrote:
>> +       /* '~' is only special if it is the first character */
>> +       if (*p == '~') {
>> +               quote_it = true;
>> +               p++;
>>          }
> 
> I may be misreading, but I think a leading '~' gets lost after the
> 'p++', so it never gets copied by strbuf_add(dst, p, q - p) later. That
> would make "~foo" come out as "'foo'".

You're right - good catch. Junio has pointed out some other problems 
with the handling of '~' as well so I'll rework this.

Thanks

Phillip
