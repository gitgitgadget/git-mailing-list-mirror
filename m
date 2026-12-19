Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658801;
	b=31gKzgYjSJCbbRUJGmoKVe8ZqQw/8MBpEfd8ohnBtyqEOtuQwSgpxbqGN+SHwbgZRfqy
	 up2CkflnrilpOG85M88sB058smeQMrW7d9dmikDh9+fZuBDkGe9all3v+Bmw2JBIRjCUt
	 9lx+c+Otf5KKDnTi9fMD1kHPCNB19q8nuaGgVYijRJKEt8bfti+tDCqVZcd97nfV6ecDT
	 D0TAvoSG358BSNPntJSFftz4ukhyhSZNReiRBhUCqVkxGkQ0menoR+Jbvr+YEjLs6XN2F
	 cMX0jWqKLcZbWg+3PcWDWHHZMS27wD8L62Sjl4pUZ7T3Zub9nyg6VnOVQYH9M3robkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658801;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vsIbSCHXxuRUi9tMs4QDPAkRZcuOcMBlNu1vMUjYY0Q=;
	b=5tyzWsgG2iuA6htwnzRAJmUehrspzD6id3wgE7/UlT1V725bU+frRVtf4nrmbIpZbXdJ
	 CS67oqPAprA8OVa9uCMm6BxMSKSkSQxPq/eMIhNkCLX7W2FPqBOtVYMTjUS4Eid7p0kBy
	 9J+EZl1dE6JHsc0jnwmojpryffu8L5ZoNlyz2k7f7WsVeEiYbcS9a8CG1AZHNXUkt0IAa
	 r8oieOnoaA4OoLMn1/RQEioMuxj5jcSFoFrC7Aa+8/1DrBIQYrMdJf8gWpS8CvHoCJcAn
	 TTLXxxyUxKvxP6Bx0KMHTicinAsdHWYF0aFNeoH3ScQqYWbZ0w9z/45S6x3eHiV0H3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EUxRnhzY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dmjR2C6G;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D219A606A32D
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 05:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D219A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EUxRnhzY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dmjR2C6G
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 2C7671D000ED
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 00:40:00 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Sat, 19 Dec 2026 00:40:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797658799; x=1797745199; bh=vsIbSCHXxu
	RUi9tMs4QDPAkRZcuOcMBlNu1vMUjYY0Q=; b=EUxRnhzYfAj8GDQldpsh3Ec/NY
	Nc3iH4GUYppwh7zy7Oaqsgnb/nVf/H44N0x3VYpXdneOYGPkSR3AF/xXMtExtgJo
	TA6ZUT3v9m7B2SrI05t335YpXp/igjAcevcSLZI8KP1GiRkEqillmuHZRZDRIMHH
	iih/43WBblZlK2CdQniDLUuqpKBlE2msUB7KbnoL+ZxhTVc5JUT0izPVVspNeEFs
	pS5KoimpFTdoC5+UD03k1W8xxnuYAGZnfUV6n6fnt1/g4yC7lX2/Wx+HBr/CYb9J
	vXIyqwtz4TK2FW0dxR0dS+S2kcZ0XAkFHZVQOO8pvWMlHQxmUEEHGgtuOEUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797658799; x=1797745199; bh=vsIbSCHXxuRUi9tMs4QDPAkRZcuOcMBlNu1
	vMUjYY0Q=; b=dmjR2C6Gpt2IxgyRk+4eJoqr8kTM6ncdVk/h1uBIWdf7wUvKmp2
	iQ0k/t0v2z3/LmMpGz54GqVHJ3kgywedVnZY5D/fYcxxK1tbcxSVAHTVAcrsVwGR
	90B4BIX4ZjPsTmIBhjwMHAUOvW32jVll0cUdvfR8BjP0561aytKAw1xfGYs7Ftsf
	fizO1UZdL1GqMGEcTgcP8NRcbnhtyEjVv2pWu7OFU/SWwfUm3DUFyy1MZFkmiZrm
	QtAhdSpkj1uqZbd09+ViILHngGg1YmmVX6Z5BebOdMr1vTK5sF36BhYkwsNM+Poz
	Yulxb92tMwLJb2nky8Slsij2jVTMRATHalw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797658799; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Jtvw0g3rJtc1YbGeegYN+1AYMXN76WAiiXDXpX+HJzW5fW8
	X+yg8qIvYs7rm2IkA5aYd6nq+tpaTQJvXz9GpiIxrnki65AXSlJ/GlD50UStdxC+
	epPYs/oF6wuoQ7K2Vt8GFlbt9ohYlXoFbnTSg6LDMrncm4CpwBe6EqQkvE3DEnyr
	EPq/I7EFiGRXL28IYuIbs8NcxhsZVN6fwp62Iq8w4Nngfq9Z/kLThuGiTjVbk1fE
	O/9Kdsh603XCbIWcqx0YhYfpQYnhOlYnfmN6dtye7VmcDnaNQucbGZLmjsOEG8ks
	1CfgYfWJVnNzICrm9YDl36rDrJ82gNFDezpzgiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FmuUtJg8FljqVdRrwbD9suk4jpBxtf0RdXEkHWNLD7M=:1/XFHz1BYBboyK4YlSu4y7Ey9YvA4rhBDMs4ba7FyKo=;
X-ME-Sender: <xms:rxgma_CylL_zOxZBp8R5Ok664v5KCBtTazC-AxTbDYHCSaz3cfZ8mg>
    <xme:rxgma8_HJfJW425Z7YtHI7w-ud9wziGCUvcGYV7Ve3eT_orYwafh0T8J_O7oJyuF-
    PnKgzcpmyW4rDlZJI3IxM6Vj5w0EEFEd1uNZt_YrIH3Vl60KD4Q4oOX>
X-ME-Received: <xmr:rxgma38V7PT7eQbRyjvxqcHsyZ5pQ5V6LSCAISmRIj-PRFGQ54MCcHF9ULXXXoFgGwRgNPlODG0RPCsNEA4XDcr6xRIwW6HtnQ>
X-ME-Proxy-Cause: dmFkZTGzmYIEyLEyqytOH1i6TKThKwZUBuv90G1PHGDU8UdpJKQVkYZ5RDLmiiSlEQWl0m
    xzHrIPcru1ac5u7qP9VKNZKdh8SVqUM8msJgDqabhjIZnEHRvOh+B9i80mC0CDBQKgdwTz
    Nhbla9x7/shLCAwzpM6C7Rgh0F11PWLkZOs32PFdMXtBJz1vVAVF4g6ykClIBZto4f6iaL
    4pABiOVA22pjeEccH3B2URnZS1fiFyxPTZIiQ+KuwGFup/Tshf6Xocpe+Ib58X1e+om3HM
    L1eXHCpZ5jFJZVFBI2MpFfiK2Hg2xn2r2ivGXhpnupVP3JsU8xkBBPs9RUupVCtp/ukhjS
    GZeRcYbnXil6jHzwdcPX3ShEQxHFe7lHCsPzeR5XhWlPde9x1s9suF0g/orYxD29Kq0PjH
    SzhgqsPr5NYVfBuCbB4JCwK4HnZtvfBCMlDQdj5MaRN3mTGlnx6AS1lmpH0P7ND+p02djP
    6ypHEMzypW5wcxI5X50hpmLQ+aPDZzUxPlQrZMsnF07hnnpMpwgwJruvXB1Uo+0mi04rBR
    r9KpTjSTkvG0tcuNbNhOHASn/F+HVTdKlBqNXFfxO3DJoZQuTQ3CZMQuXeMGHwJnrtsN4X
    wlZj9kA03XG7vs751DbupM8CWIJiDeLd0i/afcavO/twH7rQbSQsM0b9Vpyg
X-ME-Proxy: <xmx:rxgma7fEsz-H6iwJCJg3ghc22wqFTXYHKAxQVYUmM2p9xPXH7Wt2BQ>
    <xmx:rxgma4GnXBdFBI57Ci749FzagqGlkIe5tm-wGpRGax-nPZiODWASjg>
    <xmx:rxgmaxe5boTCMRWiVEbk_hdZ3hqg75Adn3YhQAEB5DOsGtH99B9-Zg>
    <xmx:rxgma6GCdt4RzvAlgtDBJxo9yvP5p42a0mdebsGIxnwGaJH7DLIPag>
    <xmx:rxgma8m-o7pdzEXOlbHkInk8Y0o0thSTzaFfRcbxnqi82kxGCnkdRX5Z>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 00:39:58 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>
Subject: Re: [PATCH 2/2] test-lib: use test_declared_prereq to spot
 EXPENSIVE tests
In-Reply-To: <20261218-ks-expensive-lock-setup-test-v1-2-1e93d4638f24@gmail.com>
	(Kaartic Sivaraam's message of "Fri, 18 Dec 2026 20:35:50 +0530")
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
	<20261218-ks-expensive-lock-setup-test-v1-2-1e93d4638f24@gmail.com>
Date: Sat, 19 Dec 2026 14:39:57 +0900
Message-ID: <xmqqh5g9ltg2.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Kaartic Sivaraam <kaartic.sivaraam@gmail.com> writes:

> test_run_ checks whether a test declares the EXPENSIVE prerequisite
> with an open-coded "case" on $test_prereq.  test_declared_prereq
> already does exactly that check; use it instead.
>
> No change in behaviour.
>
> Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
> ---
>  t/test-lib.sh | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
>
> diff --git a/t/test-lib.sh b/t/test-lib.sh
> index 96b0498272..337d59e720 100644
> --- a/t/test-lib.sh
> +++ b/t/test-lib.sh
> @@ -1195,11 +1195,10 @@ test_run_ () {
>  		fi
>  	fi
>  
> -	case ",$test_prereq," in
> -	*,EXPENSIVE,*)
> +	if test_declared_prereq EXPENSIVE
> +	then
>  		acquire_expensive_lock_
> -		;;
> -	esac
> +	fi
>  
>  	setup_malloc_check
>  	test_eval_ "$1"

OK, I think this is right (perhaps I suggested it myself ;-).
Both patches looking good.
