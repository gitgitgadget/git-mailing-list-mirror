Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808665;
	b=u3/crbZO+2W+8wRaeb5Toi70BlUBrqqAGmUsdtGr9SgOUyeKYHCs6APHatFkXYjVo6UG
	 rbz3yc7m0VjtSAe9Jay1P8Cy/eYVoFNGwWRqwGC6ubg7dG9yJ0lZvLwigBtZ+9zty4HyV
	 B5AP6I4dxNtMmJXUNbUuiHxovuWKXP20hPI7UK00xOl5ojA51FNIVS4Yl7Vo73CvBIkgj
	 jRvLPVeVgaWeKKUkVzFJJQ5sTeckT3uTficIgcIjxKAhleAftRCOwDbm56Rgyxr6uuVeF
	 bwZFixOjltMBbD0dPpRqDxvKzKEUykjqYRwspZXy9aufFNfbc6UTqKcd6T/S4dMr3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808665;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=sW7VabBWx/V4rL2IiZSLSxcEsQK3+M9yCMVYD1c4bJM=;
	b=M7q5lnLinlQOcPdtffr3LTwrYwsm9BgfiNGJStC8R8cbNs7dE+SiRgVyKqKPlC6RvJKd
	 UcP+eZP3OcKP47dzr5ugZ0MLwz0oWK/RAkIcyHs8UjDw041akc36vZmVkV1CgpExN9uok
	 lTYX7rZSWnGsNrHA8awsu7/Jkdw5nv+HSoNtMBKKkLF8Ou51379pwJcijmLD8PciSAAVi
	 I0adsAe1i/aLBL4+iUEQY5Ce2uUr/XIm7wZnZEtHsQsSYt/YUpLLfuQNpubrxQQpBXj1F
	 PUaiCFXhw9yXfWcIsSXH/gz/iv23abMWWw+FDF9iwKlCl1uei7+HP3H6aA3w+qi4KVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DAu8XY6M;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c8yHGvnh;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B356606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B356606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DAu8XY6M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c8yHGvnh
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B94127A02D7
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:31:04 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 04:31:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796808664; x=1796895064; bh=sW7VabBWx/
	V4rL2IiZSLSxcEsQK3+M9yCMVYD1c4bJM=; b=DAu8XY6MvRflBS/uoUmzk2Cf61
	SyrwY3Nywdgkjs+404V9tfZvlJLrDMYYMLt6tm4epkOtchXHXu5V8/FUmfBOEenU
	DrftfrijmxS8zl9QFXnbCXUIqh4/5IXfH1c5XfWdxgaQWeehhc2coggkyEgP6eW8
	jIcaefRgKqo4kXWqLYxM91d6gFDSF7xS0vgIBSQugjwpm6wqH2fgs6JPE/C5cbPj
	MKpZuumDqvbJwCcBMCV02tP3Bv/j2bJQ2SaS/1MKa4jGD9qhLwRk9JpyCPr3/HAI
	/1Zw+TEJXFFFS/2ZwvykyiLBzCJ3poAdRycfDAuNSPqQKOLacdCCnD54c7yQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796808664; x=1796895064; bh=sW7VabBWx/V4rL2IiZSLSxcEsQK3+M9yCMV
	YD1c4bJM=; b=c8yHGvnh7OYcudDg78zm69R0Lg6+gV3sxD8ITfSekONbuADN9uF
	PH+i2P9VcM27rTWOJ5ufYzwe7nNGCnuKzb6iSEUeizSCLXGFCzsT3cqx5JiEaEal
	Nsxja+zrABdG4sNrOrXwZSeFChVY41amjJRkmDPlXtYcq9XgR+ADYtUXpYPdZ9eH
	LJyzuyEPELpVNjfnSY4xZjlGWktdk5WWIqquhYn1d0+xywkbmeiY3ptDCsaLU0+C
	QSVz7Wltw8qsF967g2o4c0uuCRvsFjabPI3QMI5Lk5hREfgxgpy5FNtenKp09QWR
	Hhv59jWg1XTgjeOUkBgyxE8GhcczsOcytJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796808664; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VH1HeTY1oFBOGH8gLytFWOkbXE6+TE1aWYSMAg6Hb71RSA9
	AOXIPub3y3Yoad98zmGKT+hDZWbim3J4HepZWZNHM8fOKGbaTg2yT6K8/cjVsAzk
	Aznow6oJcBINmvjQwLZbixr3tpXSX+69NnqgSewkOU8926TJn8N+1c63zi+juhTD
	gY8DxOPDRTjq33ctY3wC5XMZJG3PK0QHvg//XLlIvJDZqhUeL9lB5up5PhhDvZ/H
	Dv+xvqyyMw5iRZXJaayGC2ETDiSh5H8qQZQ+Ss368LVl4MrzSC1qLpAZIFDw7KcG
	itQ0jZ40CVEnjkUVWBapFIxnZ0yWG+12wyKbokw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ZDrfrdV/dyAFE5XPY/NzgSpkHR7PcEtignDbVUF2VWQ=:iUrcBcPvpmfYt6rs3Pl8tmvewoIfjvWOPOwT/sD3Jtk=;
X-ME-Sender: <xms:2B8Za0oyAPyh8-eFZohfD2KjqTFKNY-oBYL46iKmFW-Dn6n_ntzVgw>
    <xme:2B8Za3PMR3nVQiKl_OyGiigV32MSUAV-3sJ_zmp3r5Lv4wGsPY1BcDsU4PALISbN7
    nrvqN7HE7OI5Fw_wDkXaqLWGyJ7XUhYE2Xr5LO6oUmdNB1dOOh8o2c>
X-ME-Received: <xmr:2B8Za9qX68wdN8Q7m2A7edcyIAnTFqQdFiuIsY-KR6Rh9YJuuUu6YSgbT-6I5PaiaBJBlMPtH4uvuUvZIIPK25hcsWAWT5iC9R-O>
X-ME-Proxy-Cause: dmFkZTGB01uitikY/7O2Eiy4QfSTvSk67SIOOuDx+wWKCbku27ZKKLKtN75cnM7BsgQyXL
    aaBqFWZzX7xwuMxpw02RdsYDGwEc0LdOwBw0X/PiEYqUabtH5chpERoUwjvMjQfRadTAeR
    ydvgl48bxW3I5eTaH5FTMJCI/8RyFanEUC6WbGyRfWaAvkyrdkuFD2QdtnFkgk74KDJzAV
    vQOCBJ+sARHpvoXaBUXsWNTQdPkIdrxGewFELamJbotrUStBBMv/Mw5i2UBonXHIggKuxp
    yTu1dTiBf0Z+cVuec41DjOJRdjYfuuZCaHQNLx9sZIoSaurRwG6+3Hu1ZmA2BjzGUwVdBQ
    VsiLqpCMTR9hZ9Kbvw6f6PvB5IJs05Khxuz9k/ltBNTVdYSOSi81nRiuHKQ/zNLV+F6x/z
    HimynCN/X0D1plBLvJOe2Fsi6LYZfCJUTFI8clogh4SY3pSPavR4ZRhhhoRNAtRrUP8DWG
    IR0MYRqPI/OpOZtDke4QOGN9yYq69TNWAWaGAbGUcVYMTklJYMyCWRYZdTIfbmVvkbB879
    T/kSBruG1gmFzYVeFeeFE6/V8vN9YSv0QhCl+LyuSbK68icjoGC4Oc4GzkP0dnASnEAFm+
    xMx3BJKeRk21/DQcHtg0RtubMNYmHoKWxxQuglPLx3YLUtkfY9zTlzTlzkCw
X-ME-Proxy: <xmx:2B8ZayuFKiQipnwnBrbL6URgGQ2l0fa0FfECU9DdwYVCeO8rjmhZsg>
    <xmx:2B8Za00tgQPPnN3dJmMys6m5QndgbUG3cebcyY3NU7dGou77HG0s5A>
    <xmx:2B8Za1Hvse6edZPgcMOZ2ytEFkUleDzAdWfmXzG7kBhIAk6-1eMqeg>
    <xmx:2B8Za3sUMu-KzzvfHyBc2-HnfX7_Ea7pNxKtmY6GbJ2sIDoWBJVxqg>
    <xmx:2B8Za8KVxR-y4IYvMBAxHP_L_rNfwA-QPVWLFwhHxNgg_9Kmb2q5j99W>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 04:31:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Johannes
 Schindelin <Johannes.Schindelin@gmx.de>,  Jeff King <peff@peff.net>,
  Christian Couder <christian.couder@gmail.com>,  Phillip Wood
 <phillip.wood123@gmail.com>,  Toon Claes <toon@iotcl.com>,
  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?=
 Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 2/4] diff: use size_t for the allocation size of
 word-diff buffers
In-Reply-To: <7314b20a228aba2f9d4a7d246ff674d2e0732301.1796723455.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 10:58:26 +0100")
References: <cover.1793439137.git.gitter.spiros@gmail.com>
	<cover.1796723455.git.gitter.spiros@gmail.com>
	<7314b20a228aba2f9d4a7d246ff674d2e0732301.1796723455.git.gitter.spiros@gmail.com>
Date: Wed, 09 Dec 2026 18:31:02 +0900
Message-ID: <xmqqse06ssvd.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> Where "long" is 32 bits wide while size_t is wider, this is a real
> problem in diff_words_fill(). It writes every word followed by a
> newline, so its output can be about twice as large as its input, which

Presumably these words are originally followed by a whitespace and that
is why they are split into "words" in the first place, no?  So wouldn't
it be about the same size if you replace each of these whitespaces with
a newline?  Of course, you could use crazy word-diff-regex that picks
each character as a word and that would bloat the original to one
character per line format, and that would be doubling the input.

Not that it changes the big picture.  These operations can grow the
buffer, and a size that can be expressed in 'size_t' may not be
expressible in 'long', especially when the former is 64-bit and the
latter is 31-bit with sign.  And fixing that is a good thing.

> MAX_XDIFF_SIZE limits to just under 1GiB. alloc_nr() computes
> (alloc + 16) * 3 / 2 in the type of "alloc", so a signed 32-bit "long"
> overflows once the buffer grows past about 680MiB. That is undefined
> behavior, and in practice a negative size that REALLOC_ARRAY() turns
> into a huge allocation request and a die().

This is an accurate detail of how an overflow can happen in the
codepath.

> diff --git a/diff.c b/diff.c
> index 6f92c97c17..7712af67a2 100644
> --- a/diff.c
> +++ b/diff.c
> @@ -1959,7 +1959,7 @@ static void emit_rewrite_diff(const char *name_a,
>  
>  struct diff_words_buffer {
>  	mmfile_t text;
> -	unsigned long alloc;
> +	size_t alloc;
>  	struct diff_words_orig {
>  		const char *begin, *end;
>  	} *orig;
> @@ -2192,7 +2192,7 @@ static void diff_words_fill(struct diff_words_buffer *buffer, mmfile_t *out,
>  		regex_t *word_regex)
>  {
>  	int i, j;
> -	long alloc = 0;
> +	size_t alloc = 0;
>  
>  	out->size = 0;
>  	out->ptr = NULL;

As you pointed out in your reply to Phillip, it is safe to leave the
type of 'i', 'j', and '.orig_nr' member 'int'.

So, this step looks good to me.

Thanks.
