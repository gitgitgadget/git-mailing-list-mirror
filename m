Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841305;
	b=pcC1Huql5cIIG3ewOIHD3rtnSCN08L1YgZJcf4Y8JFIhy13pTpgDyiB52lxQPEu+ZX1n
	 BIn5N9CXvOtJrRlOOiNo7kliu5zVzdOmd2yQe22e0OgRW1Ute/8mO0KdOM/8vfIsAA0E4
	 dFanR76jq0xrF8ejEgK/Kf4MXJFaDevP66FC2HAyqlYVxH4Dn7GZvynHN9b/fiqy6G734
	 bOJPTpsAsQTmqVigQk8lcxFl3xTAXxBsH/LfLpHhlkKLZVoZw/93rc32eZUjh+FmrDo5K
	 9BBHbZ41xN0nOMxKwK0mXfo35P36OOkdcOYcbSNDXwqKWZu/0iUaBmVGwTlfcCzomTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=16lKLbY5YPudn4AL5TVrLRj6RBAjA8i7vJc2AYKs5bw=;
	b=YsSkGrX443uYpOGnHLm0SLD/xzZt9pgbYmnTWuHUXzQAkn1plj8p/BrGTwvuaKcGd3tN
	 JrxowkmDiBPkF5MBcpO2nzWR/tafyzFEBaOlXtjISgOnHhDuwU82SDfhSVfF1WAX4kCmt
	 LPVjeRZMSH0bFw8taCTf1WAfQFvSd1J9gKZAArzkYaiWOZnY13g6HwsyNYrPKuynvktau
	 /PFstM2/4slnksjavIhJ8sXnigpYIH4YyNwBYSj2PDosXtTw6HQP1aQWS32/xqPqJ93p9
	 nIQmmgszPaPAN/ZlB9gW/G4htdKkcHosZaALHe1DAQy994vi+FQ+UfG+8RxpMBhBoPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoZrMvY+;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7109606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7109606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoZrMvY+
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f1d18fbb98so9254745ad.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841304; x=1797446104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=16lKLbY5YPudn4AL5TVrLRj6RBAjA8i7vJc2AYKs5bw=;
        b=SoZrMvY+NuALu/Pv8jF7oLxoRZ+pMhyQCkjzlsnxjzEYsAk+lXfWdf/V9AcIRKjcDI
         IZ+Du1sOovUMDGfD0/VcutuTZBb9gwVbJ54hFI5zkWDW4ae1tZ/270KmLs7rrZHC48Py
         co4y7++/cJU2Hjt/tL23LHoaif+GJcmCQNllUP28UYUO/JfvfAQG4TDhlAAwmEIuEyl3
         lF5Uli4nnXJ9S0UQD5k+EpZ6UkWok3D/EL3ziJzQFeg3MFHfr+C+LzG4awyLkOtxaTCN
         OA32esqZAejm73APy+IVxE3xRtY2/PUtTYWOXC7KHdq1s1C7OtPeZq2fdK5bMXLo+qXH
         34cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841304; x=1797446104;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16lKLbY5YPudn4AL5TVrLRj6RBAjA8i7vJc2AYKs5bw=;
        b=E2uln9oPegFp+lnKSCNVy9kROnBKPpGJZOPuMc0LQ+S5ZRnd+F4lPvxmJ+Z5+xSqC/
         QdYJLWqERz38rLD0tjdABM9HurkomowSOOH2nwKxVgGBagzLb3yCS9lDKyRrI4wJ9uxn
         oWynozCFNr1UWbEjHkMqFYPaP0/wgeqAncXSBfH8oSuaBRbVKwDpF1VKSILqyvyWGW5w
         3yn9kII3efqiL/u5sz4XTXsF4pbjBwR7cZH3RKrdAadco4t09M3MO7CtjPdiIWX1INV0
         JnDA85qwtRupgWJthVcBtc/Q3YcRv2OJ4KOp7Z2zDCcQk3qbywzYkfjmvBb2+0qceAML
         ralQ==
X-Forwarded-Encrypted: i=1; AL+hErHCvPIXq5t2mXOXamngwaoV1ITxvxa+rwBBkSHBP9AwJH3UsnZF2VeFe9o0RoupXifbhho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGywFgpoDcbF7ZLF+lqZ/rIh+ZdiZpjSxLhDFQ9fMv0wKk6v6jH
	6H0o0rHPZWOATCvWPDHoD/aGYlWFUqjXw9aVG8Qmntm5G8qyn5yaHUCZ
X-Gm-Gg: AZFdTZdvE586KuiAr77J4q8sA0HRCQ9R4sowT1XfgsaJr2A1GYp/4Cgd1Hdz46xgUes
	uQpVM6YfuzWMPQd+rW6IkxR2iYnmmEii/3bS6SXRqvwvzq86zRxCe53vsPdxVrTLn3pZVXHxTlL
	YySrKWtWQbuELviTuTIh6F2KX0mkXPATbg9tSv3bl5505QRmbyf+LvPUalaMEn3urWOgUnGor0x
	PXVjMBcuPtu97HS9VXEgsP6czCImbVNPs1Iq4PaHK8a8OsTlFp23wdT3K+KsGGX2UQV/i5kUfDy
	tTjurwyRmDEHRFqhssKRX8g39yXGhitjC0NgMFtmzXKp0pXgIdFYX8gO7YsBUWNA+g8/YOVS5Nl
	1myflAFgtxZ+LtblXzkWwJOAFilu0/VddAf6pYOhcxgrO26sl6QYPgSh/xeFb/jfb4hdssqIMh6
	+zIs76ZfGLm+7U/p6ZQFJGEBXwezjyPg+lFrH/KIZ38Kp6gtzQQh9L/mZlFrNVXHUir4ksgKJR+
	1VL5sVergLpg7HQOje50/mPWyJuzCPqMNsy2/PLSsWZYeCGQ7PV1s42ij6fwRwLHUHjoiMTpo/b
	99AupCuUvD1uhztjokSR3YOACx53JVJmb6Ys51TyHxH9EB40AaoOlOFNl630vzuw3l4Dk/3WkgN
	Va4jnYLjXsFyI
X-Received: by 2002:a17:903:32c1:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f42c53be18mr40956555ad.56.1796841303693;
        Wed, 09 Dec 2026 10:35:03 -0800 (PST)
Received: from ?IPV6:2401:4900:4e66:c45f:3d75:41da:bab4:2cd0? ([2401:4900:4e66:c45f:3d75:41da:bab4:2cd0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm22151945ad.51.2026.12.09.10.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:35:02 -0800 (PST)
Message-ID: <dd265fb2-86d1-4604-bb8c-ed47c494ff85@gmail.com>
Date: Thu, 10 Dec 2026 00:04:59 +0530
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
Subject: Re: [PATCH v4 2/9] t/helper: report number of layers in "read-graph"
To: Patrick Steinhardt <ps@pks.im>
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>,
 git@vger.kernel.org
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
 <20261209-pks-odb-pluggable-commit-graphs-v4-2-1ba9a154d865@pks.im>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-2-1ba9a154d865@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> diff --git a/t/lib-commit-graph.sh b/t/lib-commit-graph.sh
> index c41b7e62c79..e7ee4003d6c 100755
> --- a/t/lib-commit-graph.sh
> +++ b/t/lib-commit-graph.sh
> @@ -76,6 +80,15 @@ graph_read_expect () {
>   			OPTIONS=" $2"
>   			shift
>   			;;
> +		-l)
> +			LAYERS="$2"
> +			if test "$2" -gt 1
> +			then
> +				OPTIONAL=" base_graphs$OPTIONAL"
> +				NUM_CHUNKS=$(($NUM_CHUNKS + 1))
> +			fi
> +			shift
> +			;;
>   		*)
>   			BUG "unknown argument for graph_read_expect: $1"
>   			;;
> @@ -89,8 +102,9 @@ graph_read_expect () {
>   	fi
>   
>   	cat >"$DIR/expect" <<-EOF
> -	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS 0
> +	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS $(($LAYERS - 1))

We derive the base layer count from the number of layers. This seems to 
be right for the cases covered in the test case.

> diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
> index 84ae9a202aa..ac614b5e878 100755
> --- a/t/t5324-split-commit-graph.sh
> +++ b/t/t5324-split-commit-graph.sh
> @@ -674,14 +653,8 @@ test_expect_success 'write generation data chunk if topmost remaining layer has
>   		done &&
>   		git commit-graph write --reachable --split --size-multiple 1 &&
>   		test_line_count = 2 $graphdir/commit-graph-chain &&
> -		test-tool read-graph >output &&
> -		cat >expect <<-EOF &&
> -		header: 43475048 1 $(test_oid oid_version) 5 1
> -		num_commits: $(($NUM_SECOND_LAYER_COMMITS + $NUM_THIRD_LAYER_COMMITS + $NUM_FOURTH_LAYER_COMMITS + $NUM_FIFTH_LAYER_COMMITS))
> -		chunks: oid_fanout oid_lookup commit_metadata generation_data
> -		options: read_generation_data
> -		EOF
> -		test_cmp expect output
> +		NUM_COMMITS=$(($NUM_SECOND_LAYER_COMMITS + $NUM_THIRD_LAYER_COMMITS + $NUM_FOURTH_LAYER_COMMITS + $NUM_FIFTH_LAYER_COMMITS)) &&
> +		graph_read_expect "$NUM_COMMITS" -l 2 -c generation_data

Unlike other test cases, I suppose we declare NUM_COMMITS for 
readability. This seems fine.

Overall the changes look good to me.

-- 
Sivaraam

