Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600610;
	b=1TaA8VcrbXpq2utzITaDak1Gb0M6lPMcKPJnHjXUFrFk52IZlolmXgOP0pReG9FMBIAL
	 anc6aqEuS6tDpvpLx9E3/tmj46nlJHFOEkxMtaoKhnb2PvKNwlnoY267Oaxk6LMuU4YMI
	 bIQLS7jXf1rcipyrThx8AIP0Eno1d14UasdqSYGqEaB9U35/e3kyOZe4y+IkXmBMFWiZ3
	 y7fIMOW4EXL+8WclBHWTlQfu9aBRcyLfo4KEb80/qvapXfHq8UGlznN8h7CVVG5y55HR6
	 nX+zWsJ4KabKASy2d4HOFEB73v1WmQnhfQDbdd08Pc5+3HyXeIU6CSs+3mlZ9dcXFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=BprCC1Qr/2gbR8g+TbG1J1n2c6puC76wthvOcUhPJGc=;
	b=q5nu1dslyT/0NzhDE0YBBvmDChrmHwAH22WMNR9/Em4sS89jHZK13qmlyJtEzKg4Rces
	 yXaKKHaBZQ21WxQMiHG8UL7PUfyWkLDHsezLNBomZEL6/4lj2Fh0ksqS5GQKzBTA2m54i
	 V/+4GOBJOhiaHsFPW9fc/0vsVkTfqDLyyjewHf582sxm0CQ0/TdaIxcB+H1V6qjUE7Kjj
	 G+TEOINwBIICwBXRYM7qEL7hsns1YM1yMiSErt9Xp5s4aPO2fJV/aRp7zgGSJo9WV77YC
	 e/jJNdK5o6fO6+s/MKEhYRnINYgiA8Hy3aWKnWNwbvVId9e7sO+q8ECHxoVSiskUMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ARd4wYD4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ffa5Ag5b;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD00606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ARd4wYD4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ffa5Ag5b
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id C90F5EC0341
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:43:28 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:43:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796600608; x=1796687008; bh=BprCC1Qr/2
	gbR8g+TbG1J1n2c6puC76wthvOcUhPJGc=; b=ARd4wYD4HyftreZjF0h5nJbDCy
	tgP2JRAusD8Ptq3LnkcdnyRbbqbzQ2rgMk3GqJ/8NUmARc0Dqr8aaoPMoJ3DarZK
	vZt/mRm7pupsRKTwltPv/zr5kouNmw4B1qtHsE5hMi5muLpjLdpMkTgYKdX2sDka
	2OWE9e2D3QACxzNscWHBZMMPTqXh7wKL8Yf80YMjK13LN8z93NSExSBG6aM/a0LA
	HwJCakVvc98JjcP+t+1y3mOaKXYTqKrFIt4YnARaHUc+m8UVIOETSzn4zqcNrlaT
	thiWkeHLIEy0tiGpfUH8CPxo+8tMQuIUvJzaDitEJDGVBiP0909rsNPAuRIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796600608; x=1796687008; bh=BprCC1Qr/2gbR8g+TbG1J1n2c6puC76wthv
	OcUhPJGc=; b=ffa5Ag5b5dgkSgHrOVHR4NLUR5wambBF3BhQKNqTtbpxc2qMdyb
	GUco9vf8RpIb+L/eiahDOcEClMfC6lAjZPJRN/ibox8lmcys+vNAobSq3jPhEmzB
	sW1BM6lb0tBQzWGulmf1LitZ3CGPuTXl7EQvXMqJXDVZpbLgRmyCt1uoyPSLnrOb
	N+0XeL5cb14mHxJtdnAOdCfx4f6qHO+1zgLXtv+aUNPHH/hGQCnTeUDKqdWzgUx8
	DdnfWFa9cYvZko/wp0puFN2YPJUIzv+aMvuboSPFwSIBg0joxv0a/GzZ8WQTOl+2
	qpI2801tKfKgO8zKB9gci2SN3IAMKalj+3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600608; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sbayRRyT2gnog4BSZ9hIhrrHWn9fWqJRgBYT0hR0BlCMTo7
	iGJJK4v1Q7/d33ArwHi58gHxJcDP8yZugDws+NFXRuykL1zf1ys9R0NOreKP5g5h
	lHQWlpg0BD/rzDL1dwaBDn71iq5yFZltTlYLT+Lhlve+9mlLoQZEO+1p+aUvUjz2
	lqFJNjlxWVEQLMg4Te1mR/jAws57fV+PiJzSW/olEQSNX4wsWtFouTpOEraTvioI
	q93keLvBtHZ2wjr1XSxmjQQVrw0WEj4xcdu6+ESq6AiVNgkxI7JXGzqweIx+4W7k
	TxhjQ1+4O4eNmDZatylyPYcLp7rSt6PMwm8NsYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:blP/aQzkqSX9lXswVi4U3n2FMsu88Rk96Y7rIpZC4fE=:+nSpJtmKH+o6FSbIL05LDa5l0eBiulz4CyTF8dbJ/gc=;
X-ME-Sender: <xms:IPMVaz04n9QmfZOvOPyC-AAspyjl2V8uX0-e3jEQ_NrIaqkY0StFyA>
    <xme:IPMVaxK79uB4Ug5Mg-tFkR4mceUF1DF_M1ChZr9NM_JR7riVU-Dn98z8oMDfdWoMm
    Kd4bToCKg5RE6_UyI9aMOfw1JAXnNtIRTL0ZTApWWgSpjIqhTRsGcA>
X-ME-Received: <xmr:IPMVa6GQRBlT-d1eb61qXW5Of20ycMbTlaDODC7QENcJdw3efUJDuJef5OhVF5JozC6QyU4mmS1h_X791xoz478THQI-IGJN3syL>
X-ME-Proxy-Cause: dmFkZTEWPrMV4t6mAPXfjoFeyv37q8MsoWPhcJOENJMQlsbTnD0Dv3JEAAljdrmS70Yaam
    X9Fe0UkIjtqlOOXje2LWIRotMhtxz5wfBhDnwSfZWSfW+YhoVZKl4f2nrWN3f4tVvYGNqx
    gF4c0yVtYqDz+LLcslee3ujhpJh85PHnL/GGpnnGEelSrycFrQ9OSVT7RJgLmebddFzG2x
    4Mc91jsErnTvA8m002cQgg/2GyIki0w1JZ0eSwdkl48SrMZ/yLdc4ZQ2SdssWlNqDieEAW
    lLjr/K+k5Ja5JwYYMxbu3M5+5j5zkASkxASTVorbQlJNMKNyn3aYvg/iJHJb2l4ZqWEtbW
    chRU65mS2NqmI6FKfG3RKw962OkYWULLpnXnr+gBvgeAjKgZck66jXFMxT8I5ndYoeQycy
    5NdbhxrumvjbsMDpdM3Wqq4Eu6ZcxYiA1FIqGj3Ofn1JtP7hQqVYn0FTGaQfmnDudyTDhP
    WW2+euDMJ0Q8YT4cZZzZCUjb8Qc6dqxr9P3dlYMYvEmglupgKNqTJXHLtz2o4BzSdPWHuq
    aONMHoLb6/mpBtPP7xZ0u/XtuuSaMdwWXXjZ5lkiJUcQp3rbr9KFmZ34U5983wp1oiDCKa
    gzpVrekD0LbBrGBP99TbgsdGRXIBEieEE6A9XbFpd82RapYG63iXX0nKqm1g
X-ME-Proxy: <xmx:IPMVa1VYd8NhhFYURUQRcYBZseEgK2vV61CV-UrskHJt-w_Q5tOMnw>
    <xmx:IPMVa6yIx7_-5wMqr2Lsds2WGB1BdtGItIAxiff4g2vMkJNabvsOSQ>
    <xmx:IPMVayS3B_QVgpSfGxhST61sNu9Q8OEwCNamoK4lkCTOCr3MK9KczA>
    <xmx:IPMVa-iixmV_VGqrmpDOHMkR0-lwXgviX-e3WYa_mexoTqBSx79lPQ>
    <xmx:IPMVawDRedfCaskgZn3hzLfHpz_Jg6Sg7Qac6HrnyS6q4yFRbVig00B0>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:43:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org,  "brian m . carlson"
 <sandals@crustytoothpaste.net>,  Patrick Steinhardt <ps@pks.im>,  Elijah
 Newren <newren@gmail.com>,  Jeff King <peff@peff.net>,  Johannes
 Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 12/13] packfile: allow looking up compat object IDs
 in packs
In-Reply-To: <20261023072559.3204273-13-christian.couder@gmail.com> (Christian
	Couder's message of "Fri, 23 Oct 2026 09:25:57 +0200")
References: <20261023072559.3204273-1-christian.couder@gmail.com>
	<20261023072559.3204273-13-christian.couder@gmail.com>
Date: Mon, 07 Dec 2026 08:43:26 +0900
Message-ID: <xmqqzeuiasbl.fsf@gitster.g>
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

Christian Couder <christian.couder@gmail.com> writes:

> diff --git a/odb/source-packed.c b/odb/source-packed.c
> index 4ecc2de818..8b16e8da29 100644
> --- a/odb/source-packed.c
> +++ b/odb/source-packed.c
> @@ -295,37 +295,64 @@ static int for_each_prefixed_object_in_pack(
>  	int len = opts->prefix_hex_len > p->repo->hash_algo->hexsz ?
>  		p->repo->hash_algo->hexsz : opts->prefix_hex_len;

A prefix query must never match a hash algorithm whose full hex size
is shorter than the requested prefix, and must not truncate a longer
compatibility prefix down to the primary algorithm's length.  And this
computes 'len' used for that purpose, I guess?

> +	for (uint32_t algo = 1; algo < GIT_HASH_NALGOS; algo++) {
> +		const struct git_hash_algo *algop = &hash_algos[algo];
> ...
> +		bsearch_pack(&wanted, p, &first);
> +
> +		/*
> +		 * At this point, "first" is the location of the lowest object
> +		 * with an object name that could match "bin_pfx".  See if we have
> +		 * 0, 1 or more objects that actually match(es).
> +		 */
> +		for (i = first; i < num; i++) {
> +			struct object_id oid;
> +
> +			if (nth_packed_object_id_algop(&oid, p, i, algop, algop) ||
> +			    !match_hash(len, opts->prefix->hash, oid.hash))
> +				break;

Because 'len' is clamped to p->repo->hash_algo->hexsz once before the
loop over algorithms, two failures can happen when searching with
GET_OID_HASH_ANY (GIT_HASH_UNKNOWN), I think.

1. When the primary algorithm is SHA-1 (hexsz 40) and compatibility is
   SHA-256 (hexsz 64), querying a 41 to 64 hex character SHA-256 string
   clamps 'len' to 40.  During the SHA-256 iteration, match_hash(40,
   ...) ignores hex digits beyond the 40th and falsely matches any
   packed object whose SHA-256 OID shares those first 40 hex digits.

2. When the primary algorithm is SHA-256 (hexsz 64) and compatibility is
   SHA-1 (hexsz 40), a 41 to 64 hex character query is also clamped to
   64, and the SHA-1 iteration still runs.  Because oidread() zero-pads
   unused bytes past 20 bytes in '.hash', a 64-hex query consisting of a
   valid 40-hex SHA-1 OID followed by 24 zeros falsely matches that
   SHA-1 object.

Or am I misunderstanding the intention of this matching?
