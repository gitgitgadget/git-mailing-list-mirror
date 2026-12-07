Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603610;
	b=ip5ZrTFlMLvPpPbHrnLN1w7v+yQD67apJwsCjaEE8mH6z+nW8a19Rx2lKntNIr2wvPmk
	 mkbkWKNvFORAD3rYLHUfC3wtXTSZWaazkNSRBVHmqDyuvjLSxZDXMaP0zCe/Egc+nIQWl
	 hb+e4ar4oYOK661L/Cpl3+yKqdTTym4rmidO+QYPyE8jMPE3qbzwJZmSvR8eBRA2N35qD
	 xIMcStOdHuE+LZgVmfQ96b1edsUSeok72nOOTxEAAPMwCq5BuOqXj3yK1uEjjQBcuQ3m6
	 bSwNxmfcN1l0SylbW3XQwnes9GpcCWBj0pbTj7lOR7JH5hmLk7t9zJIBdiglBrv/qzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=c/k2t15RtgvjRibTPlFEp+oUgBwZJ7PBddbkB+kuEjY=;
	b=rulF5EQQsBHW2CFvcbZ193WZnAHR6nIuIi+hdNVOWIWV7m2frCUzYrClCFe2vN4K50Iv
	 4apeQssEaSD6MQICXInnSePgIuf6Ey3cR8y2pY7nyp/crob4H3eaRlqop2ekF3lZddo41
	 Q9FG5RNE7E30/fVfYf+C6Us9WnrO101UFn/8/hL3aaeD8UIyFApT/KH4tgznNKJA3D68O
	 MPM+zHw8pvivoizLpvwkrDbv9ypzJTCVVtlm85sT7Mpu9PQpWvkAqwlo+qGEvDcNevV2q
	 gOwOGugpOaIq9XH85sExM48r+Ey8yCrhgRp/6ad7WZxgNqm6g9ZEoTbjkfMr/ugodhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=dNERf2r5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O0CMD0iR;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD612606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD612606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=dNERf2r5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O0CMD0iR
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 039411D00161
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 19:33:28 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 19:33:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796603608; x=1796690008; bh=c/k2t15Rtg
	vjRibTPlFEp+oUgBwZJ7PBddbkB+kuEjY=; b=dNERf2r5F/vJjtGOJ7DcbJwK+W
	MN5nUeFKqtLv3e5LsA+ToBGwI3stPqjLDqdMLo/Wy/Z2Da5ipT7j2Lo8NOmogyi+
	XzqQCkglF2YsVp58BYflhYAS/7DW2rXQ4Eybya9ESKCW3jdWNK4Khyy+gyQvbxRO
	+Bs1z6cZNLyD5DymsVHTy9ggJ38qGIqHhDNgsXiV4JYMnknJwevMoF2H5jB/3YbX
	xXW6y9qYmi20H94TNj9ftf8VhkRs1DtrHfF17Xd9LfeDwYezwfxqud8tfG9ADLse
	OzU/mLKhQbAjM+NQtgIQ5brCIiwFO3akV6uvFeSkTxOl9RgRHPRqwd9lioWw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796603608; x=1796690008; bh=c/k2t15RtgvjRibTPlFEp+oUgBwZJ7PBddb
	kB+kuEjY=; b=O0CMD0iRZGQAZ23rfpLLt6/H70EPYaonoHgza9vfm6uz3qrhwLq
	RWC8Aq1x9/mrFyeDR1O/4RxFmyQjROGq6F/vUD4eXdhV24qIrveUx7TeWz3NT4uS
	c0QjjWBqO+RyO7A8vaisxevH7M/AMNVlinFBUQdlQmtdf6tXIqCLeT2/fuIXoFa2
	9mXxSFEDBMjAcf4c4VbHc18SkY7roSnRMvANh5hdGMtJuEphM7BYwwNYouJhYy8C
	sIC0dcOOUhCSoQtNc8mEOmF47vLff1Py7Ek1ASStkspQ8QPiTSKk+1gFPL79bFeM
	Bst+x6vy3Rd+mv4q63Fzk/MJuapjeHzW6Iw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796603608; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Fq07VGxoWqEz8D96v6zjiSCHXhWsaamj8ECVXfn4YXf5Lep
	ksOUjbkWgNOAGEPEHhw29kJz7GWvABa50UiuDUu+J5pqT92gPKCQtVRYwZw80oQa
	eWZYMcZaJ3hb97kvfjGupkd9UW7BAxhWJ+c9u0IRpgNyIOGc+fnAkajQfesb10lN
	wAe/ED/bXb3oA40qLjpZQMzy5WZsEhbrgk5KE3B4gG7W5MhaBtOF0ZIaOUVbhCqN
	pVONwywE5KfHjZIgmqNJ3jJwSMF16ki+tKzrjvWbfo9soFSYfTwmzAb9EDXN4Pcy
	vnzrnOZPxfg16e9mPEj+aDLOqmo9tovFiO1/9iQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:i1z9sDy6YedmFYfS2DfnrPuk0SCbrVRZoBG4e1Um1uw=:KvO/jxZPUjAjxsS0Qr1adYP1I/RF1bc4uSAJnvgsmkY=;
X-ME-Sender: <xms:2P4Va9MYEXRMydRy1pO9BsaVaR4vgYS3iBGesP7wGL8d1M53r99IHg>
    <xme:2P4Va20KRr8_9lXnFr76V3-Z4sp8jVbSUownE5fk18a6KwS8-xAXYV2zRAlFFYABf
    N0Z8KkgcqAasSxuj0SlHwdkd4zqjIrTNqTE2H34lfuQpZhSTZcjuWI>
X-ME-Received: <xmr:2P4Va0nxviN33hHh-HP_LzyHGPlmek4SPrS3EcedF7cUKDpADMA1DSQ7gpMrbfePyVI8664MzD82ZZOQAyoTsAAQW4zCQpjpuHJS>
X-ME-Proxy-Cause: dmFkZTFEYEsRwCBvDW90H1IMvQHxkDqXBynlKlRVZQERJk9DMHYryH07aacaGV9eHa/Ua6
    cXwZ/iGPciUyZd1vsesZJmDRC9Qyh6ABRYTurOKszpoFnYHEG/MFWJv6I0kQGFmtTd0DWJ
    5sOxh8Ox4onmG/lqZ/GmCjNlSx4WtdR+rF6NPSj3TqomSnJ4vnyg5bjzCfbF3NTl8o/lYk
    K2QZ0ooeAe1k3VnBS+JV9t8NUIowB0OOjM81961ucZQ7v7yYuCgpv7p9L1Sd7Xnd1pNRn1
    0XJ5C0Y40wJW89O1qShz21jq7og6Oc4lPwfdjLBny3z5q9ifRMmyM3bW50xhHlBF9ymLGI
    4C1Oni3oGbRVf8qquRQe086RNxPKqAG+ZFdQ7+1OwpKo/Q2oWic7hkGkINw1nZWaB1eY6A
    xF0sEoLW4zpov470ag6MyKvn+wHNjJz/9E7DXBeh1JWgT7uhD8q0lObLC768bYqj8Fen7+
    WRi3+wr/Cyo1vHYRIuEpaUeT8u8YtYml0d/YcnmngS1hMQjxj9leJ+FvI+GrV7cZfvYqZs
    o6DLncwRQ6GVfDhV0cDoEp8jURbkwxc6aIqPsJcGrctu9Q4OuW64Bs0C42duJVT/uH8R9F
    NrJ38Hdfm60blpEuw4ycIqVnBgXd6okOsiBLNqKHplzkIFt5wfOGXj2+mI6g
X-ME-Proxy: <xmx:2P4Va1V8AQiy1Yj5eLjjPNDCNFDoNZu_EZJkOhJmQmkJ-hjXYGIdzw>
    <xmx:2P4VaysLyEfzBgqowU6_8zPQJGm7Sux98vmk0V_K2kOZLicp0yCZlA>
    <xmx:2P4Vawa91eNMTjY4GtF07NsPx59f1k3gInmuEsmkZbN9qjw9taJpRw>
    <xmx:2P4Va5UnltVDD4qbDvWEcVOcElnQoglUigHSVvmdHOqLV1cR_uLtCw>
    <xmx:2P4Va9QWJjbRkIlojygJ84vdZ-cT2n5TzbjCA5kM0xvWFB7tZd7L2Qdk>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 19:33:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>,  "brian m. carlson"
 <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2 0/7] packfile: some lifecycle improvements
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
	(Patrick Steinhardt's message of "Wed, 02 Dec 2026 14:19:35 +0100")
References: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
	<20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
Date: Mon, 07 Dec 2026 09:33:26 +0900
Message-ID: <xmqq4icqaq09.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> this small patch series polishes our lifecycle handling of packfiles a
> bit. The original motivation of this patch series is really only the
> last patch, which fixes how we handle process-wide limitations. But I
> took the chance to also polish this subsystem a bit, as a lot of its
> parts feel rather dated nowadays.

The v2 reroll addresses the v1 feedback cleanly, including splitting out
the fstat(3p) counter fix, making packfile_free() NULL-safe, and
renaming the LRU eviction helpers.

Two tiny nits in the cover letter text if there is another round.  The
original motivation is now split across the final two patches (global
limits and skipping '.do_not_close' packs) rather than only the last
patch, and "sovled" should be "solved".


> There's a minor semantic merge conflict with "seen" that can be sovled
> like this:
>
> diff --git a/odb/source-packed.c b/odb/source-packed.c
> index 77f8227ae52..e24f6cc7ef9 100644
> --- a/odb/source-packed.c
> +++ b/odb/source-packed.c
> @@ -898,7 +898,7 @@ static int odb_source_packed_map_oid(struct odb_source *source,
>  						       &hash_algos[src->algo] :
>  						       repo->hash_algo;
>  
> -		if (open_pack_index(p) || !p->num_objects)
> +		if (packfile_open_index(p) || !p->num_objects)
>  			continue;
>  		/* Only v3 indices store object IDs in both algorithms. */
>  		if (p->index_version < 3)

Puzzled...

$ git checkout seen
$ git grep -F -f - <<\EOF
odb_source_packed_map_oid
Only v3 indices store
p->index_version < 3
EOF
$ ^D

Perhaps the other topic has been evicted due to inaction, or something?
