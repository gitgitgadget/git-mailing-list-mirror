Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316591;
	b=fVP6DGhYTpjPOWzPEmMtaRvF/+SaW/y/lniiCcYccFyA6Ef3kTxw7m7ONnXs3b8nIgPI
	 X0aZY06kTjXs1dAVLVhU1QGdgPJyEgoMp1CeeSGNrOhuiO+llN4Ad6wZzJlbG6IiwoE97
	 +ecLeXmQ3d2ImWU42jakPOwNbSjYKvOElhVlzq3njF8Yh5MFwou8+I3H8uoLkt0rJzZtm
	 FJcFKwpFOErkpIKuzbcwWiZV0iM9MdMDi6no+goe6C2vX6ViCtjP62FT7JQiYuN6noZnS
	 ht9jemBa/HfcsXJj78XVuF4ZD5/oRjMRxxfQTFC5si++xdGcg93TBWv0jZKIsV6b9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316591;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l4TBB3QIxNERQ1Mt7ma9liWnbyXjxcYWrFf+dOEjccw=;
	b=N2sal39IRAn9rW/Q9BfB/n4SzSWVutpdkLOqDgf3Hzh2edmtfjLdO08davRf8U4u4x2u
	 YuPeDc/U/hz20QQSXTSEkbaDWBSlN1uQ/APInG1OcWXyr0LrBl7pF2tNG3GFcMlBh9ZRV
	 66PCmJUY1cZeS5jCYQ4BEqYWY7/1fNw7vedgPfeyK6tSaxW4ukfcndhlVCmr4ACVbSlLF
	 KCyLKMT7eYKHPd2ybJeHYFEG/U6sMfVzP55AZkoODrkU1aogW78DdQFojXwQvQNju1vXv
	 H7ZnHqprKnWxVOC38votAGcWd7ZxyEGfVW+Lm0K0HAdrPEIYSrOvy6coaeM3L5JufQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="q/DZbRhI";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="u+VK/YRP";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0ABB606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0ABB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=q/DZbRhI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=u+VK/YRP
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 08445EC01A8
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:36:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 01:36:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797316589; x=1797402989; bh=l4TBB3QIxN
	ERQ1Mt7ma9liWnbyXjxcYWrFf+dOEjccw=; b=q/DZbRhIz98vGn6FPt/CHBJbDL
	H7hPGCcnUD2GTSdPgbHAde4yAA1kFm9d3VBp9PCb9llL2TS9xkousTZ2vVB9MRNs
	+hapTNDTKi3NG1jz7x7zFhSAiAUUPjWepG3cQPAMQF0xyG5k7NpArrxbmc4ypgXr
	V9wCHN0qG1c5qXO/bMJYftijCfC3W+drdqkQvY0m87Bb60MrjOL03/hyUCVP3pYc
	u1uFFE7uKSdCExSzcp2jxu/IwfGCU+AYMarzrO1hi8P6jpmXBXBJkt2q+BvOIHtK
	8MQAXhQvzS0QasPK3h26AiDJz298oFDx0fwzlc3xw0KYpx3crxc5TgGIhZvA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797316589; x=1797402989; bh=l4TBB3QIxNERQ1Mt7ma9liWnbyXjxcYWrFf
	+dOEjccw=; b=u+VK/YRPyFRO8FJnNpxpCdTy6cm/mpN1ytDe7b877n7WeHufhUp
	T0jAeQaeXwgs9c7ul2SWxO2qLO/iagivTpLd43nfjZYFcyE5qtVUJ9dqBXrsUH+I
	jgODLPZKlHlJxyVI/7nrfOCGAh3Z8WrH4B3KkVT6ikv/CA+PB82fA3lHtdgTcJYu
	tIferffO31Ht4zjRQvAizn/jwrCB1jRRzZrXoRwfGOuG/h6wItjpWnLnS+rWSSoY
	OqDb5kXsQgNXL0VNJp8fIWsyH0ViJgBHHqT4fF56X4sQarBTaXzXJ91Q111fI5Kq
	9Tz6QCzxeNjKJxc1KkbetYtBOzaVZKN1FxQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797316589; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Kvr0YvtagU6a1alt7uzjmYkL2hmD2ZaU5oJ+LxBUr7H9dp9
	fYtXKBBplUaTp3XfJzeP3753C55HsoDc7WTYeBP6y/jGP+oUoJI7YuLZCHhkBmKY
	MPE55NwDR9L6se1FJaurAjMUI84VyWh79j+vuSYlogT9eHLRLOAORC7X2Kd4lf0X
	x6lUqGQxeI2kXOpR64kZNBjDz1NlAwjcGA2BebxWwfJ30Dd6cqGgf0rxLKtOY4Qy
	wCqEhnc88ic/am/nHIu6WjMT0T/ILcI6s9mr2jXuTAmW5ZJfbPoPFQGt6wVflEkZ
	Q/4kJaKB4eP/VcHy7RjnaKhQvtL0Tf6VknMZTHw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:I6L0Jc2XmRMPMxab7RdhK5RZPRVPy40GoPtVtbHEu9M=:lKbytvGhsmw1gWc9slVd630sDMHdWf6yaJeu50HU0wk=;
X-ME-Sender: <xms:7d8ga2ScUY8uatYUCIdPIy3MQSFiYEE3nUEgm3UIGiBGx9n0Q0NrGQ>
    <xme:7d8gazNmQ-6Gk1D2le5AuPSVSoTFJv-hBu-dAcqvVEDRQ4vz2w1NNDhlcFZdS_8M5
    feM8G36j0Qyaa7KApvv_Pffaw6mgpR37H_OBL-stFzKJeNbAp1YfW8>
X-ME-Received: <xmr:7d8gaxNeBqYSDkK7zt_IMvJdIerFGGlRwTk5ckGomWDoNF0Auv66F4AYIN4zrbyj4BVi7Ng>
X-ME-Proxy-Cause: dmFkZTGS704pIWZj1lPYD+Vh4Y1py6imF/fZ6zDlZok4OrP8RaYkGcxE43yKMsq479e3HU
    RnfDQUzG20QoGtVfwoUsgsRdYa4GlpQ8YRyT1FjCke+rSfRAU0mWzTkmWeAaLbKJKYcB1/
    EFZwpecnHk5YPY2Q91BBLM2E71cUMF+RqFFDARuCR4aif4oKLuX6TbRFaCedea7TAEAoeq
    cEeJGIm+qo+Vqhoq2PLp2ofouV1nWBCZA+Zf1Dlq+LbEe60oPbUm60qhulNv+9Ziy7uUCc
    DTNUO3uWqfesOMEgyJG2NtfsfjvzRt26yQ1D8cTTipDO8ADyAMeerfSaoeBKlaTEtEavgb
    +dsWhm7JrEJPDzMd3m7GSyVxNDsOo53xpTVmkgNnUreHhy7DQKErrJ0JXFNmXyorjhhsKh
    oTj1ZyAsfVadY/HN+93DKoy9PokxJ601OK1iA+KgqUwP5X5F6HRtSr61kEsWEoCC9SKK0V
    beXkG8gzXwKeBXT7UL3T/LkBKzyo51bHVSkT1/l6hxzqiu856SC0LV2R6BWqqHolU3WfDH
    58//HIt+gWf9IwV0R6EtLqpDZxW9qvm5uLM7hHAdt+OenoIZYPyK1CBV2cUfJfHMUzcxXT
    OhXg0gIrO6y6WF6U0LGWBt/H+Ylkzc0bc9K1+wJRWyM/o4aSBDThMRw+pYFw
X-ME-Proxy: <xmx:7d8ga7ujiYURYsdm5ESRckknWcfwDgSvYH4HEJr3NaBED2PDYlGbOg>
    <xmx:7d8gazU0egklEQjWd4piOVbCRh9jDWCYjn6Fk5pKqPbRs4gGupHHKw>
    <xmx:7d8ga7tZXfUT-SLoMziyqNGjH7Sw_Q20FNrDLPqitlVj-VdMhNV8gQ>
    <xmx:7d8ga3VAlKcndE735YYKm4JhjPNaeOOzzjaiIn76c6GpI5IQpf30fA>
    <xmx:7d8gazOuSCROmPWU73XTFjMfGN93luc_Ck75L3s1niNwesu_r3FOLNDK>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 01:36:29 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 38466221 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 06:36:27 +0000 (UTC)
Date: Tue, 15 Dec 2026 07:36:22 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v5] mktree, bisect, remote: load the default config
Message-ID: <ayDf5hkIxK4fVPc7@pks.im>
References: <20261210181652.48062-1-amanganapathy@gmail.com>
 <20261214191951.33044-1-amanganapathy@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214191951.33044-1-amanganapathy@gmail.com>

On Mon, Dec 14, 2026 at 11:19:51AM -0800, Aman Ganapathy wrote:
> Changes since v4:
>  - t1010 uses core.fsync=objects instead of loose-object, so the test
>    does not depend on the object backend
> 
> Range-diff against v4:
> 1:  44384062cb ! 1:  ebc2c5045a mktree, bisect, remote: load the default config
>     @@ t/t1010-mktree.sh: test_expect_success PIPE 'mktree --batch survives a concurren
>      +	printf "100644 blob %s\tafter\n" "$blob" >input &&
>      +	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
>      +	GIT_TEST_FSYNC=true \
>     -+		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
>     ++		git -c core.fsync=objects -c core.fsyncMethod=fsync \
>      +		mktree <input &&
>      +	test_grep ! hardware-flush before.txt &&
>      +	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt

Thanks, the diff looks good to me. I'm happy with this version.

Patrick
