Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566594;
	b=5sXQG+zuKKLGPewI8S+rLWcKd8hTqHpk8n1/80SN/GBZe/qiDST9u4YagaAJsOb4/1Kz
	 sdXUjgHb7dxCyb/6MaNozY2I3edzg/auorqQ499HIGun3P2//RkCytLIw9C9eCn/HgMiT
	 fszAqb1MFwjaRD8eWu/NRqJKJddMq935PMxUFdqFJ6PTmfGnEd9xJvCZvZApS+VTsfY9P
	 FPoaVJdrhj863LyOzfOkN0woRjNsk04+0LLIfqNyXILxpbrfub9JF+kbd9hVjpWBU4OAm
	 ezLAuydjj/QhfMozvuhbygNvDrUs3Y5MbF2CQl4pn5In5tJ44mFrwIVhPfALMmt4QGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x6Y1/smdt3s3+lfOks4PV8s9kr/GtGXxrfpOY1Yzf50=;
	b=npOs9WHV7GBz8FLgbq6idzDr5sDMK2NitoS04gFTRsaS34lvaDrHeoQ8mRpl31LDYCXb
	 qxknYpfEGSFnVganF22nMRtAXeKjh88k5yhKGAfkd6jQ6x80wXyHmLcAOk424/lHIlxs4
	 JS5Fr/DemtN1yCoO07c6t2zCyu7s0yo8HpFotu095QxTqvz04psUOnPxSYLZ0HkN3F69t
	 /t7XpsGK2PjEsU97wvowMbgxZSz9H+zGfiErFqhg22MHvjApR2/WuNb4cCEoBOxfYqsqw
	 Zt8uO+wP3lKfqpoAk5M1OvHG41/62DQM0msBamrU8jEbjzsGC9X/rLqnrb8UXzwzQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kz9/bPOa";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF875606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 14:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF875606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz9/bPOa
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2339786f8f.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 06:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566592; x=1797171392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6Y1/smdt3s3+lfOks4PV8s9kr/GtGXxrfpOY1Yzf50=;
        b=Kz9/bPOap2jUYvN/fIXTEybWKDQVdkPIEJhAyyKkAXYRGazj0uksjOPvz5WtoleBh7
         meAQzZVyB9E0Iw3QyACKUnKfkU63/d4iXaI7AhMpz7BqM96fSqMJlRlLLiDZVYtAGV6j
         Zh1jWbd4QcyHirJTnUcyYhQRGx1VC8Zoci2r1UUDj0dtJAZcHQuurxb1RgJ7dFpq7mVp
         Skdpw8VQawzuw5Q9PN7uQbXA+hPau917JbhzprkbTjy2EvPMaHZNoHQw5ksLVV4GJmRh
         bJC4I6KhT2SjaI83OWU1iJRx4JwKNtxtHwn7QQqnHsqHRv8boEk9UuofGb454TFuN3FG
         35cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566592; x=1797171392;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6Y1/smdt3s3+lfOks4PV8s9kr/GtGXxrfpOY1Yzf50=;
        b=sL0GFB/QdctynMo7aE3gszIe+rykYMZosgOs9nVHyeHTYh/F8xtmLeQGqKJNaUBSoF
         DdG7NO/eIPSKnVBDD/P4HI2rYk7h8jjCihdJViVwq/SS8mXtTwkqULxl95BFPCIuQn/D
         nT50ynhe0t8cWfalLlY3mlue3NxvjJ9d0xROACStjT1kG6xS8euLD+dF4ilKHR/54HF1
         qIBDhmEgCKGHs72umWPa4ZQcWwHrdSIoh6SxNfR44PAoQ7UjwClX/bcjmriCVv1Cqhl2
         7P6p8WKMqVj4RDPZCiy6j92fTeIN5Lt+5h2gfLH2DftCGShGWRuP0aE+i5JaIaUp3OOO
         394Q==
X-Forwarded-Encrypted: i=1; AL+hErG/PrV50onMaE4uHpG4Hvr7pR2hgOra1Y7VoK65gcM9IsDVf1t5OCS+yWNORPWiK39rNL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vnYOhMTCVCzHzt/soke0KpReMLS1OH+iCxgU05UGg3Z904CIW
	RT7Gz/FjW0hbCdkgBWWinYSWY6WMVkR13HUEKVH1fLuXS/WtdzApTc7C
X-Gm-Gg: AZFdTZca7vZT/cM/bxsYiXB34wqsjJblVO2usBHRU6qePdu9Hb8cXjwizajtVv/Zgxs
	/7frvILhlhzv4N8Vpm28osP4YBRWvJhzPGaxxv+KrOZw1Z43ZTD0tjqOVAGNmsRCElndPgYnfwT
	eBAV3Cp50mQ21GEYabJO+cmtDT7yKwjI17OuzE3KT/LBaYFOlveccjxqrNHqIySo4SvFQvFXmDp
	7yuc2Jm8Ii/+K1WKY7mWNi+ED1zlFvRSuE4u1xFp3kbK/WS2CxEcogQ7Dbc7vNKcOwqvXUoZJNh
	5wRv8VnveXKhv9nHhT4W++CJXu8i6t8F2pr0T1Alcl+y12jC19n1LiIkQzBlpqcPAIbJRjlIEum
	hGiagRJFQnuYE5d11haPh2n/g7EJ+hmmMxEUvSK9T3fxCRMXDArz9vDlDvBf1WZnTp4ZEVp2ZrF
	g3Sy2E56aEIQSqIlyxG2SVB8xFnuGZGPcIlGl7Uox+QQgEPwICvL8EvGf+XiC0IWNXZ/DAxs5xT
	qgNLHnTawWCrx8TM0eXA+59lIxEVLWVqus0VAA09GkWBY4P559eQxAeunYf9qKKsA62whO/Yr7j
	e0VKij0UWb4pI3JF80aVyzaUqmCVD6j0Gch0jlI7ZZnMK8WzDAdbBc0STxY79bgddnPyAEbAUQu
	GAkEziQ==
X-Received: by 2002:a05:600c:34c8:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bbeb895c31mr174551035e9.9.1796566592039;
        Sun, 06 Dec 2026 06:16:32 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm230331205e9.14.2026.12.06.06.16.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:16:31 -0800 (PST)
Message-ID: <e965b5bd-fedd-45fe-9262-aeae8a911884@gmail.com>
Date: Sun, 6 Dec 2026 14:16:30 +0000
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
Subject: Re: [PATCH v3] Makefile: let ccache cache objects built with the
 precompiled header
To: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org
Cc: Ben Knoble <ben.knoble@gmail.com>, Patrick Steinhardt <ps@pks.im>,
 Harald Nordgren <haraldnordgren@gmail.com>
References: <pull.2464.git.git.1793104847288.gitgitgadget@gmail.com>
 <pull.2464.v3.git.git.1796373904432.gitgitgadget@gmail.com>
Content-Language: en-US
In-Reply-To: <pull.2464.v3.git.git.1796373904432.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Harald

On 04/12/2026 08:45, Harald Nordgren via GitGitGadget wrote:
> From: Harald Nordgren <haraldnordgren@gmail.com>
> 
> diff --git a/Makefile b/Makefile
> index a96be506b5..96ddecaaaa 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -2903,6 +2903,13 @@ PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
>   
>   ifndef NO_PRECOMPILED_HEADER
>   PRECOMPILED_HEADER_USERS := $(filter-out $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
> +export CCACHE_SLOPPINESS += pch_defines,time_macros
> +no_pch_timestamp_check = $(shell $(CC) -Xclang -fno-pch-timestamp \
> +	-c -x c /dev/null -o /dev/null 2>&1; \
> +	echo $$?)

This check forks a process each time "make" is run even when the 
compiler isn't clang. It would be nice to avoid that. Do we know which 
versions of clang support this option? If so we could check the version 
against COMPILER_FEATURES as we do to choose which flags to add in 
config.mak.dev. We only populate COMPILER_FEATURES when DEVELOPER=1, but 
I think most people who would benefit from -fno-pch-timestamp should be 
using the extra warnings anyway.

> +ifeq ($(no_pch_timestamp_check),0)
> +PRECOMPILED_HEADER_CFLAGS = -Xclang -fno-pch-timestamp

I was confused by -Xclang but it is needed because -fno-pch-timestamp 
has to be passed to the clang compiler rather than the clang frontend.

Thanks

Phillip

> +endif
>   endif
>   
>   dep_files := $(foreach f,$(OBJECTS) $(PRECOMPILED_HEADER_GCH),$(dir $f).depend/$(notdir $f).d)
> @@ -2941,7 +2948,7 @@ compdb_args =
>   endif
>   
>   $(PRECOMPILED_HEADER_GCH): %.gch: % GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
> -	$(QUIET_CC)$(CC) -o $@ -c $(dep_args) $(compdb_args) $(ALL_CFLAGS) $<
> +	$(QUIET_CC)$(CC) -o $@ -c $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(PRECOMPILED_HEADER_CFLAGS) $<
>   
>   $(PRECOMPILED_HEADER_USERS): %.o: %.c $(PRECOMPILED_HEADER_GCH) GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
>   	$(QUIET_CC)$(CC) -o $*.o -c -include $(PRECOMPILED_HEADER) -Winvalid-pch $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(EXTRA_CPPFLAGS) $<
> 
> base-commit: 37b3475fb530c14109211faca33716a173db61ed

