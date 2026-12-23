Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025902;
	b=BP/MA5mJsLd7j6MmD7Emlxaa3QBO/v2980sKahdUdhZANV6p/GMoRzdL9mlgW9sGMYbC
	 qc6PEbsJEtAQgLAgHXDBc84yDNvhP2QGUWDY0ObV5aeyFuQ2DHJt5PXP6pMDNSQAHUYxa
	 MKmoY1jAQsKWxsej/Xfd7t9pYqVDP7EYqqUwaBn4W03IBnWzGtrHesgnExiknThj3F4en
	 NwOv4UPXrZUejg/IMWU3HmucDvaF8cvHQWDF0yIgYtG6eqYF/PTi9BPRH8rlxcuPDnLqx
	 ubE6UOlqjYjUvlQfh0QQhyqwLviTPJQZvqh+woI/iJfG42a3qn77lfQ5S0+pPDYuXCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025902;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=tJUyztegDTEiFNiT7N1yh2Daa3vSTMgovAfPhPUAxCQ=;
	b=o7RezjGJ0XQmIygD8zsc5J+bqWujXE4wFUFrbcyCJdvKJMSWzDSjc+IiWxI3gyS+oUfT
	 VnwivpRlguLhkBd0gdkzlxuDOwzCt/Y2Nly61Trx+hZJ0TmG4Tfqope25RLmdZmF3k3yT
	 6wO4WDRCFHrgeMvUJz6mPp9iYCkWt0quGgTzRRTKd5jImhiTbClRPsw6/A2Fi/4mUYESz
	 otma8N8cVOWsqd4z9Z88kjw6VTmxP6sVtt+X9WQo8s4I4TJU1VlSimcpbHyp453p6yH4p
	 K3Sa9Me3rhjEvCjUcrV9eAcvC+QvU9E0vdxYMheb+c9372zZiLOx7+oGQpjXqfz1e1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sldFX8SJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NJz+DmGo;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBD9606A333
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 11:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBD9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sldFX8SJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NJz+DmGo
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 462CC1400253
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 06:38:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Wed, 23 Dec 2026 06:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798025901; x=1798112301; bh=tJUyztegDT
	EiFNiT7N1yh2Daa3vSTMgovAfPhPUAxCQ=; b=sldFX8SJDGKZk6E+i3GX5bgN9w
	9k0ZE5YRb5IsKBYtHs79JJnNnOBzjyp9z3r/4RGjzWEuQbkoVLsMUQDjMRomA9rl
	xaQd91+80NEuE4x5A5YsnfYwn1QcTJanFjOf91f4t4asDQ8KSZIrzL905/DzZwh6
	UbRJlzpLIibJyIC7vlAbYbSwUQHGwJ/OUo7GfBjFnV1KszQ0yr1eHjPQAaOkHZPJ
	oncBuZa8oCmtfRdkV9YzmKmp4ymAl5ROPQyhHeFAGfEmiKRwL+U+yH5f2yzOq9Xm
	L6ICGdTO7BZBHnCO2a8DjrBs1LoOclIGrOQeDnjLrfo/gTvTiozADlUg9ohg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798025901; x=1798112301; bh=tJUyztegDTEiFNiT7N1yh2Daa3vSTMgovAf
	PhPUAxCQ=; b=NJz+DmGoqlzeSNso9aZgzNC37un3d76VeSTUpViGT7ra3R5OGo4
	OoxjmEV/oizcwWjzw47XrQBeDSkyrw5oImzmyNXh0/WNohJ4U8hkS7YWg6F817oC
	qKXqYND2UHZ1m7/SMa83UcPF53rTT28TjKsW0/VGHwnKobFJR0RYBxV/gaPcq+uz
	dnEqUfbONFc5H+NEEvqYW92+cCF6mG9H8Wc0VpbiwbR3UGUMxTLaqCUJkZgPkNGs
	t2PnurwNqUFKdwTujTYftgpy0IMc0Rml6ff5UoH0qiCUXNEJIiAq3ybc3gnXxhjN
	jMd3yNzQEf2BEUr8zGdfi5cgkYaNxpRB0zQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798025901; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NjzFsWMLyCREJrG2G8+Q31WfRUznsrrUwADmh5PY80NjcJA
	oGeY0fzBcrQTz43s54dZgDIPUaP6rEwVkD+XHwqkmjVUQ3w1mztQitNEw0T+bo8d
	3YGDdfkjrFm4aGkOCYLSwMha//85Yu6VbnC1ngKDC2nzsETlcSOIDL9YW1q6o79R
	ADVfnGZ9yU5liIKyy7rCbz8jWJ9gIbkL0BdOFaaKvJrOSu6T/66uuBhr65II/3zy
	NHyVwzjyVaQ2hWr1mwDntJyl8M2FnVLJoLBEZTdAmgQEnKlVZA/EdJzW5TSlIRRG
	qMpMACPM4obDhVkt4AGgp4PJcU4HUyKuemOaGNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:VqhwU6wCzs8oWbZxaTSfRW/oyEkGJ8PQQxLoqKkwkJ8=:G7fTNcFBaDNxFhl5UoPAjFNwvj9BBKEjsikSjCH9AaU=;
X-ME-Sender: <xms:rbIra8n5SihcvmSfzGUXs7YlbeOC9txT2NfNF-avC8TU_1_K27ZwiA>
    <xme:rbIrazTodMltTsTwMqDJKS5S77E7KH6V6KSZ65Lmed9SvXxfcsGWi_CJIxl5p1Sav
    ViWN9h0wWOLXjcmIXesxX7yKdIMqfDXTj6T68SXLohvOekkZ8NPOOw>
X-ME-Received: <xmr:rbIra4Ce0yvk-ci4mMUsN5N4ykzzWEqyabi1Vhx3oz2h6N1TkYiuwJz8QLsSV0syftWLBaNDLXfNNLJuZQXyvvxpdgMt5SenyQ>
X-ME-Proxy-Cause: dmFkZTFTco2yw8GKkVrsRmLbJ7aNt5OLkv0M0JQRjgNQbQyXrwbfg3HD2DyD+xmmCK2duv
    QQIwYPivWSdzhiLeiTcv1Rns0Y3qEz1E2XZAKG5+FJVEoKmjYdcPDmPl83uR+GqmhV5Hmt
    SxQXt5vN2s2e846tw8xqD62eu9m7QDkxICjJJXtat6n127C+C1Goub7EzZa7Bd2Sz2opSe
    hlT8Pxc067x7mPM/qsnu4Jr2eH2d+5tgdp4TiPEosxMVt4QoJd43AlqN4+xOt2ffSutO8o
    OWttSGKD8vPqSUM2CeFk24DLTKtARbMGBWfnxhxSvhra+WkbsZAjf0AuGOtWMsM8qpUuB1
    8KSNkmo1na1YuUG4hRZsnMtkjh6FbVYljqq76nsCHaVuo5GF/3PDFLT8s2VXZbPNky+y53
    PEy68+m/a/iw8y5iM698CXftN2TGRlLJr+QG/6avCWj9KGJoWNQ+Je987u7T0YHigtboeb
    3WytJpLIsjS80991JCFYY+7xtc2uYtCuJb37t0GU37nvmNGZmJQnkaIHSGRnZWs6zSw/Mi
    cvFPhYK72J9oywqIF9+xPFS/DD7pBOm31GHgzAljUq2yQNNR+FoxilDEeEH4h5tw3+akzP
    Bh0o8a1I+FaUo6qR6+7iH3UXONNPFhcFZcPRrUaWk7jQylE3s/hOYkLWmV7g
X-ME-Proxy: <xmx:rbIrayQATNC34aKfWHYxSRFPLCk9ttaeplUBiCPA7uT3Ph8xkatsuQ>
    <xmx:rbIra-riDbxWbJgkDBxbw1e4cV3U8f-7l6Wl5hHqlqOeFYarAeO2dg>
    <xmx:rbIra8xaEbKX7SNyEhoh1AvHBtf1usMvkzYb9LITK8z4VslnVgTSbg>
    <xmx:rbIra7L62XKDOFgIfBaRtSs1isWbLlQ1kLHnEG6doIUwIY-d2l-MsA>
    <xmx:rbIrawozTz_psGGr0cl8OG-8xfMKWphURdmmmkjVzNPjDOfDJ0IXe-sk>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 06:38:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH RESEND v2 2/2] ls-files: tailor --error-unmatch
 diagnostics to the listing
In-Reply-To: <20261223070606.3963766-2-christian.sagstetter@gmail.com>
	(Christian Sagstetter's message of "Wed, 23 Dec 2026 07:06:06 +0000")
References: <CAFsHQ-YVrmrDqsCoY77q8K0mR3CF5rO7M7rkC9Rw3vJCLgbjSA@mail.gmail.com>
	<xmqqv74krhyl.fsf@gitster.g> <xmqq4ic4rh61.fsf@gitster.g>
	<20261223070606.3963766-2-christian.sagstetter@gmail.com>
Date: Wed, 23 Dec 2026 20:38:19 +0900
Message-ID: <xmqq7bh0dy6s.fsf@gitster.g>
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

Christian Sagstetter <christian.sagstetter@gmail.com> writes:

>> Annotate the "fmt" parameter with a printf format attribute to let the
>> compiler help authors of new callers catch their mistakes.  Then you may
>> not have to add an extra comment.
>
> I added format(printf, 3, 0). GCC and Clang catch a malformed
> conversion in a literal format. Since the helper takes no variadic
> arguments, they can't check that the format expects exactly one
> string, so I kept the one-line comment.

Makes sense.  Thanks.
