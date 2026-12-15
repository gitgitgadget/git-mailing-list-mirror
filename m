Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322189;
	b=gOF2OxZWQ5kf2mbrmsUTaxssuQo5T079GJrcdjyakzF7Bfj/AiPnc8WI7hDrxlyZIO6s
	 2Zi0hIG3g3TbEY6O8XVv6m6AfBJXYJA7Hysz8I/5++fgpy+jhOdTAQJU5PtOtOhpoPCbn
	 6JdaU5Vsf567kYbbW9ol3QyyOTB0fo31MDUrN+12EBO+iDHPe8NWq22+iQrFOzIqPtZbP
	 srBSeB1hfYyh6jJcsUmEIC/sb3YsKThnAy1fCegMIQ+GpTQAuT3Pi6OrVaZDGz8kz9k5n
	 Y+SalgQiQ93R/kJ8NI0D38zgqSH8NqUmSbhCU9mnxsw8It2gV4OGSb59YTmj5b48TYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322189;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=TryROALqgHeitVDVxNO+whX1RY7IK8hNZd66Uesv0Mo=;
	b=QrUqs0nNu9Cp1RmbozLvm6eLR8TQ1PWdmKX29L9Mzpxjq8qfgl/bGeBX+9zLZt5vQIn6
	 utHpLe2A40GFC4yCWfPrUbN+AXC6P64P2lnU8ihp7kumb0+fT9NJvxVE7t+5dkeYCW5O1
	 DQEYSGybdWm5i1qo/PprtBJrBfsM9jV3vKpum4x8pB/kOAfMmIJqxLs54KW+z9ewzAwFE
	 nKSEtArWPLsgGbqC4q5fR5rktlfl2D6c2Iwqu52ZyJ6GwUSU2wCeKOkgaLUlopUO1zfP7
	 V14/qknYl+Hwixi2EtC9bdByczyqTn8sziAmBwrHQXrWlR6Nhb/VzsMFr1eDOUw+X/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XVqbiUl1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mHoiqJyI;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11E2606A32F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11E2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XVqbiUl1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mHoiqJyI
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 1ECE2EC0189
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 03:09:48 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 03:09:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797322188; x=1797408588; bh=TryROALqgH
	eitVDVxNO+whX1RY7IK8hNZd66Uesv0Mo=; b=XVqbiUl18Qs++GSkP/kCUhreVz
	CZnetluT0tFQZerBVZxzTw0wKqxXqEy7OuqtYDFB2gQ850aVOnbssXeflvCJ0iA0
	DeIVtRYAmLV9zsJ1T0cUJhYJd0AFyUVgb4kRNIP9DWf+r2NxScURLp/CVsC+0ERF
	A14WUnQYkl/CDrdIOW7lRVCfTmX5CPFY6ZbwwI776Wn1aaE8+xsGY7C/ftHoC3Ou
	MgF4UM7i4J7+noHAmRbLZhTzpCNH0oo1goGMTfV11OctQ1rhc/wnSexdm/jqu5KM
	SNRT1X/4m0FMbV3HrXwpRZkBVX3q+Tkhssh7/l6o4n/GOcIBfaAhuBE2Yanw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797322188; x=1797408588; bh=TryROALqgHeitVDVxNO+whX1RY7IK8hNZd6
	6Uesv0Mo=; b=mHoiqJyIaK4rCD3EnNoYYwFKnk6+UTTAD77AeXYaj4rneo2q0te
	q+wGN2S3tX8TZvNHFvcChZf6ZZXGP2iMPtkHF4cvYqOtqT5c+VdKYILv4iPDpbC3
	M9DrDfYyTuTpI44aA4MsK1YgEvpcGvqTa8kx481wMxjtDiAInlsgkcH++g+yfhoa
	ty5F06W6Fl2aREu8fAj0+XY8Ln1PmjcRB770mHapvxmr9PZbwcZNV1Ey8jfMfOXh
	qMFTxHPdxFKNeImw2csjCkiu3iJnmw18t4C+5xGEXNIQ3lOGvolfZt+ReKM+Xvmp
	to3TmYdvho32WXg2Cthh+03HJctDas99ZDQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797322188; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:FG4VuQSx7khLHGkGZbREyuPEIgMiBtjDrvVrWKzS1uHiGn6
	oBAf5/Yn66VNUbPA80449hNA4XnuTLj+YBq0LTnSPQrZ895icexeaiL36TDEtOD+
	CDrME7CfWTyge+V6Dvch8rDeEQIu7/14/zoVdugdYWZtRPHVGtA1QGL6kL/au24c
	IHBtsEePaU6iDayoiSt2/G7IVFDFNunwY0fQ6MR2/Czyt+n7HuAVQOhV7sKEkHVi
	skWRLvgC63hfZQtNu0N1lFzNaGNTpZMsFfjinZOHmE2M4A9lAcjgEGfLkJ1Sc7Fl
	zamikj0PHlfJW7VFwE+bObOAGQ8ROgNjqmUjGzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:pFFLUYod2SJ7DWVi9jRiQKSm/gILrSqX3JrcV6CSKeg=:3mLJ/4iNcFY5LGIsBK+Q5bnazpHn8LMnn+i+xcSJ97A=;
X-ME-Sender: <xms:zPUga5IjAFfYzD-4Or1J2rUJF6Iy34zzLYOd5ELkW3Vb_2DitXe8cQ>
    <xme:zPUga0NMBSAbPVgydcVDCOdDDFCVn7CLCOZWm6V8G6mOxE8I_gzygZwqc9k9FaWiT
    bxEnZ7yU_QZQ6xhV2osACqp7amYCrYOtwtQR72FRfD2QuOaYN7E_B0>
X-ME-Received: <xmr:zPUga35oFmB4dsKIyRdYdpKMkb6PqCZfUr7Jr9bJyMG889EW2UiJtcN7wzontz8HJxjfzJpWzzX1u8lUHBEXVtUzUdhSW34QCQ>
X-ME-Proxy-Cause: dmFkZTFTAzbHDV38vqfpJSB2zEmkWD7qYFt0ztiXQDzNFCZwH8NLf9pA1rBHlArLqncFNP
    fw/CC+owYU6yHs3jLfnajZq4iPzSLaDy2DPNaEweeHioFjGus2vkETnoC8r/jIRE68Godn
    Ih2hoU7TYPyxXFVVdiWB7lpkMmumnSh1VM6zyIkQ/kcvEFv+Ful/paPujIi8+YCIHQLafY
    hYUvJ5P2pu05V5z1ciW8VM5CmkFEQu92mKfbLG/ECh3uSQtxHYRnQcA7z7FxCJcr5+72xq
    2jJiAXxpzjZsfMYD+DB/FTxXAM6LR/4afQwsbDPBcSK/0BqErjdbO/atmPUZIv2lLGCWcx
    m3LpEv7itrqEvDAAwSLAa8RdnEbq/Udn+edppmkVLwFvpP5zLyvOhovdwZtVb3SswKajyH
    TjlqT2KCp7vlOmyTntZZj4ClX4KgLIYO6u3SZODntp4zEQd2jbKa/eFFCzQvS2JVKZ1yZB
    XxNsArEq5FYDJuUuId9jAbQxojiPV+W6zY3p3vogMbZQlECUkkVN+iHIAqGevdGCzGT9C4
    x6po6e7jhcY4/iaV24YHXqLvW3VIvf7rElY4pxbOxspmnpQNSdNfl7nYuKXPtO6dFnchaY
    2FhrtGhh3quJOqGj9dUlWPRmLMUqyNfD1d76uDq6awwtaKuMcAkR0eizZUYQ
X-ME-Proxy: <xmx:zPUga27PfBidd16Jm_v__YFi34JP5-BcFZhxFjq0jWjMQI6-1RxVHw>
    <xmx:zPUga1G0J1Ucp1J_3BBwwtAr80Wjif8x4wwsWmshlUCCB5nSPRISfA>
    <xmx:zPUga2WKTEeY1ZJVSwgxW59KYvXSEkzxs8WLT0EfOoD7CF1naAAZvA>
    <xmx:zPUga5X7zM1hzYtPwo6xce-1v_-WkBJIPDjn75SdZp-DULHvpw-jiQ>
    <xmx:zPUga1JOhoy-vFRC_1954HmjWY0QcSnnrpDPyjApnk6ARX6qyYYR2Cm3>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 03:09:47 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Cc: git@vger.kernel.org,  christian.couder@gmail.com,  ps@pks.im,
  usmanakinyemi202@gmail.com,  siddharthasthana31@gmail.com,
  kaartic.sivaraam@gmail.com
Subject: Re: [PATCH v8 0/6] notes: start passing the repository through
 notes.[ch]
In-Reply-To: <20261214130926.116-1-okhuomonajayi54@gmail.com> (Okhuomon
	Ajayi's message of "Mon, 14 Dec 2026 14:09:20 +0100")
References: <20261127220445.45639-1-okhuomonajayi54@gmail.com>
	<20261214130926.116-1-okhuomonajayi54@gmail.com>
Date: Tue, 15 Dec 2026 17:09:46 +0900
Message-ID: <xmqqh5gf3qyd.fsf@gitster.g>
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

Okhuomon Ajayi <okhuomonajayi54@gmail.com> writes:

> Changes since v7:
> - Reword the reading patch's (3/6) log message, per review: say that the
>   high-level entry points call notes_tree_or_default(), while the
>   internal format_note() does its own NULL swap and initializes the tree
>   if needed, rather than implying format_note() also calls the helper.
>   No code changes.


> - Rebase onto current master (Git 2.98-rc1); no code changes.

Unless there is strong reason why you need to rebase (e.g., the codebase
changed and your original patch no longer apply, recent tip of 'master'
has gained a new API helper function that can be used to improve the
implemenation of your branch, etc.), please don't do a needless rebase.

And when you rebase, always state why you needed to rebase.

Also, your [PATCH 1-6/6] messages MUST be a reply to this cover letter,
and I think your v5, v6, and v7 iterations got it right, but not this
round.  Whatever changed in the procedure to send out your series,
please make sure to go back to the behaviour you used for your previous
iterations.
