Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822821;
	b=YDiP4/DcJQaV4p5hypB1tu7pibIJs1VhEnvDEYRQu1cy3+kSIGT07OFd5UBEvzxmmUr/
	 FFInyjplHXDxL9mGBBmJQuQAOryVXy3Tck6kkmJPK054Su3X7UlADlYIdON6FJi5IHoQd
	 GiPPMn7SYah0nzS5ZOF0A84eam4sNl5f1pvf0X9aMO9Uwo3w3leBp1Exr+pxGCl9lFyi6
	 HkJVoO1xxlxyUpLNznDf+QKxO6nGR1DRaFKZEgBsfe/BHmAfA6TrhokLDo0ckUv1VSpAy
	 3wmFjO64rXUUKgiGaCFuxUTbr5EFgblhjmwdma9ztNCfNftv38rHok7R7GPFl66WnBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fIfPbwA2anGUOLz7rZTQrHWcbxQEeo0cIzS8BwoXEMg=;
	b=4nl9oHNRcKy7/VzW8L6IY8gwwONIzT6rFYR94Xu6vQCnT1b7G7vSQsr8cbTFFUxw11ZX
	 sLg8ur6xV0kH2hHOa0txU4jMb2ykF0KrcnPCaiawTWthq+fLDyjQ6mUpuiHABxp1eGPfB
	 TSYvoR8jYO8efdT7EHL/R481zxneDmN5zjKoOL+rci8tdpJ8GMfrCEei/l9kR0AqR0Wn3
	 fWqU8n39UOa/BQoH/Dv224VbR32BzIQ/QNdGMXlCOKm8fbAsZlotb1op43BTdFWCvl/Jo
	 iKQWrv8h7h5qZfgpEZ+miZkol75Y1BCU+X2LPy/SkuMzI8BRHEnDMXTyv+qN/6YLdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi1RrX4A;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C5C606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 13:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi1RrX4A
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1525052a1so396663a12.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 05:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822821; x=1797427621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIfPbwA2anGUOLz7rZTQrHWcbxQEeo0cIzS8BwoXEMg=;
        b=Mi1RrX4A9RPTnNOs+kle0s+GTjwFK+PYsvHKySc2HF1MO3ME/z6CDUwCveDomKE5r9
         iW3l0ojLp8GbXL8WOB2cTA5ZjAfP4Pry+Hq+r8g+mWuj+4lRPFOCRnFXcTQHcCB7aiZ1
         jNZyulW+563wTN8jjkTdsdh5uZaNHn8U9DobezC+/AUFDMO9Mp99O/T+xJK3a1dTdwAE
         lioK5EBSFyJ/x4qrcdHuX1B6y2jugQV72WzGae5Uwwubbzz5DSji9p7H/EoSuj8m9EJv
         tmLPwDEcw/TOK/6zI2io2paMjdV65UQ8xuTTDB0rHVtL1etyKIyVPnE429ZTv7xi2nek
         HPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822821; x=1797427621;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIfPbwA2anGUOLz7rZTQrHWcbxQEeo0cIzS8BwoXEMg=;
        b=eJL+hLiuQM1MmjGJY7MSfBEmxYEYzVrkQbOSUI7YGRwg+P48V1QwHFo7mRp057kQw7
         eIdUlYWn54BGVdjj426BLSKR3miPByENmu3+2sOITcpkbAKNDbLN6+o3oPF7hhAcNBPi
         TtJuFSxRygSgJhZocumjrSHem1JLOwjAzyVq+8zr9MadEidvqkQiIPR6LRn1w9zFri0K
         wYN7hsn5g/voPfF0o4oiWmHPzWtzN9LOSGEtlIniB4bjDBRafLRsb89FbZIxfLWpGfX8
         WMJpKuYDFiqiIF57Kv+E1+5wZhyVKuHitIYYeHUZL0oPJMmrt1NiovVqjbqk88L3aKDq
         43/g==
X-Forwarded-Encrypted: i=1; AL+hErFIeoILqBXUCvEUE4K2XMpwXgkzrs8k4+ifS2PkRaCmq2234y6DAsoPK2gVdeVfJySmoGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4aDT3fymv29SlM7byv5iJGX6w7quhNkwRw16pYSOXatFnCT9G
	fgUyuMKG40qFJkqD4FroBM8eXWKP5Y7t3TRgEBQmPrrF4vw1akfaByNyhRd7Hw==
X-Gm-Gg: AZFdTZdpQSI0rbtUeT+sdsRmvFMU5A/SBAZKjv2H7hmZcmwaTUiF1HGZDFEDm/KGiCS
	LM84dPW+OBbnGuHDts+A5ojNOHbFrvvr/plPEVRlPuXUVyIhAdYz7PZJsZSP4qXZsdbjz5QmJdV
	ysCuHUA203Mei+wJWI9LQBdJl4gQm4YL/n9UhCm8Z63yRkTWUo2djprIXBpFu9LR6dILduYrhsp
	JjqnPYkRGVzCXLipqbtEDCyFIVEQ0Fg1H1cBN+tG7U2n/Km4M8W2yUbFK42iJg97kY+e79WP3eM
	lwnwsDxV4sARqZlbc6763UJfJ0mcnGCV8VmWxoSWNl0TnZxC5t0XsxOcdHkBLT35RBdqc8qevNT
	GNfQjl80cYaAdmxDN6RrriajZ1Gu84qnZTI1LoywTrKeFrdFoN8QZkfxxs/vWyPgzt/HAbneK4H
	oiWBgUsiZcMdCqlueqweuFStgAIlnoHwYJcAY+jbgHX6kb88Hu8IcxE3zLnRE+dDsG9rTPUPnG/
	48j+cpDJk3gkTMsGRKBq7zOLGxmAzKbWh6OHLW7wDpB5IIZpHgcljDplqWwtKLSa3Q64mE79/Nk
	uKKg4WH4c4axNZqdhlxjp/elYV/jdmEutmDq096YscNmZSN7m+kLHO8tJ1mvcoSKYjlkwEAmU6a
	8Gm6fYun3OsY=
X-Received: by 2002:a05:6300:97:b0:3eb:3b69:77cd with SMTP id adf61e73a8af0-41c5bfcc14bmr2883475637.71.1796822820683;
        Wed, 09 Dec 2026 05:27:00 -0800 (PST)
Received: from ?IPV6:2401:4900:62fe:b8e6:39a8:4ff0:f52b:6b74? ([2401:4900:62fe:b8e6:39a8:4ff0:f52b:6b74])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm1447284a12.20.2026.12.09.05.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:27:00 -0800 (PST)
Message-ID: <8a28a9d9-deba-414b-b451-dca1e4734088@gmail.com>
Date: Wed, 9 Dec 2026 18:56:56 +0530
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
Subject: Re: [PATCH v4 1/9] t: deduplicate `graph_read_expect()`
 implementations
To: Patrick Steinhardt <ps@pks.im>
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>,
 git@vger.kernel.org
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
 <20261209-pks-odb-pluggable-commit-graphs-v4-1-1ba9a154d865@pks.im>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-1-1ba9a154d865@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 17:34, Patrick Steinhardt wrote:
> 
> diff --git a/t/t4216-log-bloom.sh b/t/t4216-log-bloom.sh
> index f57a3d66215..94cbe9f16ea 100755
> --- a/t/t4216-log-bloom.sh
> +++ b/t/t4216-log-bloom.sh
> @@ -6,6 +6,7 @@ export GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME
>   
>   . ./test-lib.sh
>   . "$TEST_DIRECTORY"/lib-chunk.sh
> +. "$TEST_DIRECTORY"/lib-commit-graph.sh
>   
>   GIT_TEST_COMMIT_GRAPH=0
>   GIT_TEST_COMMIT_GRAPH_CHANGED_PATHS=0
> @@ -43,20 +44,8 @@ test_expect_success 'setup test - repo, commits, commit graph, log outputs' '
>   	EOF
>   '
>   
> -graph_read_expect () {
> -	NUM_CHUNKS=6
> -	cat >expect <<- EOF
> -	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS 0
> -	num_commits: $1
> -	chunks: oid_fanout oid_lookup commit_metadata generation_data bloom_indexes bloom_data
> -	options: bloom(1,10,7) read_generation_data
> -	EOF
> -	test-tool read-graph >actual &&
> -	test_cmp expect actual
> -}
> -
>   test_expect_success 'commit-graph write wrote out the bloom chunks' '
> -	graph_read_expect 16
> +	graph_read_expect 16 -c "generation_data bloom_indexes bloom_data" -o "bloom(1,10,7)"
>   '
>   

We don't pass 'oid_fanout oid_lookup commit_metadata' as the helper 
appends them to the output already. Looks good.

Other conversions look good too.

-- 
Sivaraam

