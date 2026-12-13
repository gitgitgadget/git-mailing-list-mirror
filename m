Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205296;
	b=xJ1kFBuBtrBR/OPIeWXqczWZV5+zmyJQh4MiWfHG5q5wnc0mT3LIqzMJ3Z4ESGj8iiNe
	 yh0qgemseu7GUxfcWz0WPLdRuiId3pAW4X0NEf+9IlZIpF7S/WxwZYpketbiDCqyay8oE
	 pk8V+DMp/FRZhrG8pOETCcVmGWpJYlM1ChfgLJSP8pTaM6/t2KBZJ1HxwOgotrhUIM8N1
	 twhkTmdnvDGFFaO97Uxvq42aEsLYv3ir8s30G+kgqNKyE7wT0dcxut5Btbh3WvUs0zStH
	 c0g2EHv26xFLk4EVvCqsWuKhzZ+sKPNzOD1JyG9NRyWLQX2XQAacuIbV2jUdYPFvrpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205296;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=6dxRkzu0iHeLvjfP5MGoQzwmV8daXqgJjM+yyQHfJRg=;
	b=H+mn+tbvRRrAx1bC34DPLRG/HOeCA4fICIsTUmAgptIAUdxI19LWriWrg77/VaYZt1la
	 /v2muTQ6Eg6lr1xL1gNCOg9Ky8zm6pW2ENEa6hRa2QKsikdbnsr1M16AckuCMe0EpGv6m
	 EFc5krzQGbbZlKY5Spgob5MDy7AtitnEv6iVLuADBzPkwbfEbiIce5/4S6pV2bsFX4iQ5
	 8pskyiTJxtbta/TDOFZsoOZRE/IYAb6C2zbsFbwc7MbgQZ55feBXDhgyY3Sixg+qv/1fq
	 k30yhdi83pNRBEzzfsFnWAZMlxt7tAl5OtaLt484RMn2JzNvU57vsl+lqhovFJTtxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pMj76UWj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=t07r38HZ;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DF4606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 23:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pMj76UWj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=t07r38HZ
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1E5D77A01FF
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 18:41:35 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 18:41:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797205294; x=1797291694; bh=6dxRkzu0iH
	eLvjfP5MGoQzwmV8daXqgJjM+yyQHfJRg=; b=pMj76UWjWVXa4T3pBHminY6wMF
	8j0F8U3r+NebPv31S4JZzDBLoPwCFYczpdQA9mPayTrOqp7dxZlv+0+QxfnUT4Fr
	VX/wd60u7VwoWv5lFAgUcopvqr43xNMsU380uG3s2Z7L6ulKtkZrQf2gbSORe34R
	kIC1IdLikY+BOH6xqVVYj1GW+j4G0Wa4foyerCrjPrryz3EtRDYhaWLMGUJzoZ3d
	5KUo4rTGdDnHNdOw2VOroJN7fZvFx24IpS9nv2vGqUVSzr8+4zgbTKqbO6Q8J+w6
	7gC9QShfNlN+KqDvxxEFOHFfcn4c5XV2BociyU5o1AThMhm9g40eY0fgPUjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797205294; x=1797291694; bh=6dxRkzu0iHeLvjfP5MGoQzwmV8daXqgJjM+
	yyQHfJRg=; b=t07r38HZZMDXuvhjT/iFhufLpWgEKaG9KsjGUSHnVey/utDUoO3
	XeA7Z0UFmZvXCKq3YpF3Yv6jhZakIshkg1Xg3qFfUdFYUyG0auQ9idSw/JaQErGD
	zGXk1TkdBONvL9q8JSQMLg7mol4k2npBf2ETDAMhGmr5aEpYiMh6v1hCqyqu8k8W
	RLqBD0kc0G6lM8BhTjinO5vOCoFPMvo/1SrEVfR4vzYjHGSlsLtXlyjlWzwyrvo9
	9t+BgOZIxF1xIbDLZvhFBCTyZMeVIjT5KfKbBoA7tUIgletWAOGvTz3YW6CDsMn4
	oO83NJelsZ5rxaTURYf2UW2ef7fFM08MTRQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797205294; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LKfSqbfXfnvvFz9N0014lRhxkqG6IQNeYt06SLSOCE7PjXF
	7I9UYyS/QEZc55lk8F+SCm6iXelI1JJ8VJjiw0hqSd7KC/l+dNIU5eQo5PDv94Cu
	DEvgLp+EH6U++bCl68khgz8uulkBzrzfWxuRXUZz7UxTC81Y+68hT6Uqu6yOrqWT
	ViuIepiuZaeYyodXYr8LxRgRNpBR+blf901fKknITtFB3kzx+Zzm/o1YQ/EVJlGm
	eSvFu24Mk47ScIwXGO/7UtTQswCh2sUgpSVdOcsWmSNijiPMy7SJr6NCOcthPuln
	F0HWukCLzaSZy5cxLtrNRAYzn9khGH/M7GXjdkg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:gGaAHrPRMGZjpsVzVxUAHiGQuizv5TDnwOnMBaprnm0=:TcZooy2u57ZIqNAcycbCorJkfQUcRDHjTPW98xRwBiA=;
X-ME-Sender: <xms:Li0fa4brp-L2pBCr5ADUyiKKYJDYyFLwo4DTxPlOVRWC4HMZVjSkZw>
    <xme:Li0fayenCkHHg96tePpUNReWCGiY9ENLTlgnvrjHfgEjZy05H1isz7grpGoFfe5-q
    Q0RjlQDgqVr7ZnPeMWONgZTU6DonIJI8PDPvm28dDqPyFGRU7kfW4w>
X-ME-Received: <xmr:Li0fa5LzNsET3B4iMcLXkDCbkm3vMlPOy1lhspWd_ilBd7lWQSJvuwwhez4Uh-HQB0dDx0KwBXLsHPh4h6Wc_E3QPWGLihKCAw>
X-ME-Proxy-Cause: dmFkZTEYkogclpqvTlAWw/JLKyZgTPecEnNPBprSeygRoV3mNlAuWvfE27sKbeqaN8hf0m
    i+xVCPwr+EjHegjeLRYzGqv7mZhvNYreZB4M7MuSMzcc1u6Syu/2lSLZAGlX6eurbKmXSN
    3c6mQGXGQoh4GdeQ6y5Opp1dijofabk4N2o4K/5YA7KTCzzvmLi8mdOFT4v1Ci5e93E23k
    nEzwwqhpi5EAxWdOfgQ/QO4jN6Vl418rgvoXdNiyDRxtUeeDsWK40bvwjEQF9JSqO0LoEB
    w8wIeKv3hy+PpSFziPGkmQbIpSJLbp+4WedETemdXlhypBBq+EaQGvSQj9HVokDVnDmWUD
    1OF7MUj9Rn9gPx+pdgbH5yuKMKe+wGSuvsSUbYnWbdtc+Cdy7wO+V98JRLQY0TBJqMv6oM
    VkONEpTOmdesl8pxSi/o0KIoxmmhQbLW0yLCtw0VYClnbqrzBIb4HlcLJ+eDc6Wol4K9aY
    DU+GdSmKEpYXPTLwkEZlJRdNPSE6THUU0pOlt3ZKO3nd85mQxw1nxLAXr7OahFiYa7i2tN
    g84xXlskZSFS8Fcpde8Pz9ZDy3Joy0L443uPrxFSQnyvvMrmxT+Nmh+75N6J6695AbE7gL
    L+9CjU6k6SOweOOfU5/s1hMmAliCi+ZQp0XMrH4wgxGMARPJlNL1AHWoxkew
X-ME-Proxy: <xmx:Li0fa_L-uz7MVpDecxqxylyq17GznOqONC0tNvGxx6W2JUe1cN-MnA>
    <xmx:Li0fa4WHb6iPR4f5xgt-yT-_Jd2kMEAnspjLHoSuJHr_oAI5bmHW3g>
    <xmx:Li0fa4kvkhCuoNVcTA2Ba47NatSgd5S-jebMa6n6tW4gJ_TpJ1RbHw>
    <xmx:Li0fa-mjAoio0cLF7Ae2fPd4sFsYu0-5-BviIZeHmORnPOZhP_02lA>
    <xmx:Li0fa7fOvNdXIxHJ25ST3KA4R5b69vE9TyMt1SEocjY2RLWsPL8kUz3t>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 18:41:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH v2 4/7] read-cache: add read_index_from_ext() with
 READ_INDEX_READ_ONLY
In-Reply-To: <33ab354ad054a5d0e6654ed049a22a75caa17036.1797014251.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Fri, 11 Dec 2026 18:37:28
	+0000")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
	<33ab354ad054a5d0e6654ed049a22a75caa17036.1797014251.git.gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 08:41:33 +0900
Message-ID: <xmqqy09siw9e.fsf@gitster.g>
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

"Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com> writes:

> -static void post_read_index_from(struct index_state *istate)
> +static void post_read_index_from(struct index_state *istate,
> +				 enum read_index_flags flags)
>  {
>  	check_ce_order(istate);
> +	if (flags & READ_INDEX_READ_ONLY)
> +		return;
>  	tweak_untracked_cache(istate);
>  	tweak_split_index(istate);
>  	tweak_fsmonitor(istate);

Teaching post_read_index_from() about READ_INDEX_READ_ONLY cleans up
both call sites in read_index_from_ext() nicely while keeping
check_ce_order() active.

> @@ -2345,11 +2351,13 @@ int do_read_index(struct index_state *istate, const char *path, int must_exist)
>  	 * to be full. Otherwise, correct the sparsity based on repository
>  	 * settings and other properties of the index (if necessary).
>  	 */
> -	prepare_repo_settings(istate->repo);
> -	if (istate->repo->settings.command_requires_full_index)
> -		ensure_full_index(istate);
> -	else
> -		ensure_correct_sparsity(istate);
> +	if (!(flags & READ_INDEX_READ_ONLY)) {
> +		prepare_repo_settings(istate->repo);
> +		if (istate->repo->settings.command_requires_full_index)
> +			ensure_full_index(istate);
> +		else
> +			ensure_correct_sparsity(istate);
> +	}

Skipping both set_new_index_sparsity() on ENOENT and sparsity conversion
here leaves the on-disk sparsity of the inspected index untouched,
avoiding both ensure_full_index() expansion and any config mutation via
is_sparse_index_allowed() when GIT_TEST_SPARSE_INDEX is set.  The "sdir"
extension still marks the in-memory index as sparse for callers that
inspect sparse directories directly, and read_index_from_ext() still
skips freshen_shared_index() while merging the split-index base.

> @@ -2463,6 +2483,8 @@ void release_index(struct index_state *istate)
>  	free_name_hash(istate);
>  	cache_tree_free(&(istate->cache_tree));
>  	free(istate->fsmonitor_last_update);
> +	ewah_free(istate->fsmonitor_dirty);
> +	istate->fsmonitor_dirty = NULL;
>  	free(istate->cache);
>  	discard_split_index(istate);
>  	free_untracked_cache(istate->untracked);

Because tweak_fsmonitor() is skipped under READ_INDEX_READ_ONLY, any
loaded FSMN bitmap stays attached to '.fsmonitor_dirty'.  ewah_free()
handles NULL safely when tweak_fsmonitor() already freed it or no FSMN
extension was present, and discard_split_index() releases the base index
through release_index() as well.

OK.
