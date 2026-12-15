Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316721;
	b=ws0ar+kudT2FbQc5rlrnCQUdqcUYsVWpVYNdqeHD99Wqz6QVp8Jh+Q6ZvS7FRlDQbS06
	 ZWo8PXOzRTrRXdhGrNVudXQ4mFbLLLCI1qQK/naoyb/fq62H4Fin1MXj58FAEu2ADkpjb
	 sEDgUDJbHXzl3nxfDQLP9bFVFP3ctgY8IgSeuLeik+YlNPIFVqNpDRE6LAY48FKAUVx3a
	 gFFl9u4jbHbkJiGFo9fUF+ZT+n2CT9b53T+m31LMkRynWh9/n1kxAGQRigaReVtoD2U8s
	 o3gMLcTAkUNgEkyf43JhKnipC03CB5RXvPO3TuYjGwxFKueHXQKq6+n17TDlBtsUQlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316721;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=9mQ0+gOVZ9AaBJBEiCyVB+9XBBZJ+KsfD+UleHoZnUw=;
	b=txvsztNJdTHIf/tQ4RDB1SvcK9Axw4AH5TOli1s03TZANRv7gu/qNwiGGdbltCvczqvz
	 G5/0GtBTWaHkh+gGSwSzCltNUvfARaBBa18Vw5LWEKlwgTpRM8bD1Qp8U1uJRvNQ/JAmW
	 hHElxbIxfebK2/0X3w+pIHme7DMi21chYFMWQg6zKlYUa6W1/019rSZ2uDB3/XVhyifqu
	 AkxGhR6hwBJkwoKx04uQByvdg2IjuUXah2aIYb5eTHUPajQHpywpGkVlAzkMN0y4CkdAs
	 IploXUQGwr0bz2V8tiVOdAn9sIk6n9R4rZ2KRqk6shpRlWlDctJ4NKBsWE5XBHZ8JQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nusSCQrt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oyyv+Wb3;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEE5606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nusSCQrt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oyyv+Wb3
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 314BAEC0120
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:38:40 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 15 Dec 2026 01:38:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797316720; x=1797403120; bh=9mQ0+gOVZ9
	AaBJBEiCyVB+9XBBZJ+KsfD+UleHoZnUw=; b=nusSCQrtAGv091RMp6QfLz7xlZ
	T7vabUfbkcU8VrEHN6quTbAZLL+YZHGcZcOoKSjo0uqfRJAe/ESFalqDYxxEWUz0
	pqnfSbteQbLFI+70Baq6wnNN1CL8U65b0pYW3rlDLmuyobvyEuYwt8yG/h8r0IyP
	PYmQuK8gUNByvHfOcmvC8oItjKKA03tSAWLxfurdxHnpBKJJ4kiz3KbcubyS1j9B
	BAL6ILDpchaNqV3yrnJWU/BbmGFtQICKirS37xHuN4LZW/kZ9LgGW0AdyjMAbJLm
	CoJjGFUIpQMhXs9wyplOFEZ40BhXIdtnX194TyqWWk1doQH+UHJ6XHRLuawg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797316720; x=1797403120; bh=9mQ0+gOVZ9AaBJBEiCyVB+9XBBZJ+KsfD+U
	leHoZnUw=; b=oyyv+Wb34NSGk87eGQ0V9wykUgsYHm7iVno2eNO+FVF51Fi6ZDJ
	rmvLIiCJz8W1wGlkU+/DbO4xcPq4U1C9nfFef63zJWQBN9O3FToWan0vPtBHgM8O
	I1DPRi+U3z10/fBuqQpszYOQI8MjMDILjuiPE0Pwi0hrMCGUpGRn0aDD4xOJVQLc
	l9zxagz2bNWk2/wChJcu1HS2MEf4POhhbtzHqGqt/8/AAmjkYEptaX+4JhV8FlJl
	JJ+/lpjr4GBFF3geILLg+9ZBfcbi1yxzFLP/pYMZya9McrewZB6JZ3x1IOHqTmEX
	4ekcDvcFO2SJJT9EVE5D3alfaleXvEJb3yw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797316720; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:gBd84c/V8WuUwz4MEydui6Gw6IMBcxkaOEFy97m3/UkR5FO
	I7+YZ7FrdoU7RqygHjwgLmIFFyLJeUSf1KPZFFsJxwznN1Ek7FQf54SWP2hQrrSE
	s+u4TQ6PzDu7aotC/xhCEOOafUAGvu9OEVYdRIVSs7v0ZO2JDPJZGzCmhla7c/H9
	JYXOKOii9vXMYbnHfBi47TdDADtc6YOjKHpCXfjgaTabNMqcJf21hmzfIkcvQL1m
	t/Dvc6GTXjn6bZ6khNmNRJE2wr9Y7Elt4HordhYhTYjj3AbXGEqJ4iIQ008bhcKr
	MYui0pDIqaj0tAD5JwyMWKEchE3b52CidLok0uw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:XmJ02upxBGBD99xJjO1ZfUgZSEYcQLuOTTrLQycEtWw=:Thtx2sOsZBTE0lOkupQ0+vQt8mR5WJdxZeubIsb/Dqw=;
X-ME-Sender: <xms:cOAga0ETSNEUHOjmuioUpHkXqkOVWUMoSjamyr_zXnV-FTcHenSgqA>
    <xme:cOAgaxDaWfJUfhvW-6q8fWbwuObvMjku5Oen7bOIjidUqkUEwLurbiEfOdAg7a1P8
    UmQQbxTZCSp3so3b61E367qB-wh9JXhKwIFL8ObAjh9CLUq9hIurQ>
X-ME-Received: <xmr:cOAga3-TrxkNZc_CmdnpEZFyzOuqKbO--9QQf7Xdys-lQoA_0DYttOIaO3wXjAcr7WozXuat1GdE8pZLcaVvb-YHnm7gWIaDig>
X-ME-Proxy-Cause: dmFkZTFV/7TTLGPxkE8F2TyifYIl+wqP7wqfgPk0QTNKEH0WRRu5XDxBgFU1bKZLR2ZmL2
    xhnWkP7MYKhMVQqEP7frZqBk3x709W9LOatD1qMwrXv2JwlLF74nbUfZy0rG/vOy25Y0Sv
    f782E9QSbfedaZKu4kND1q8YxR/+mgYqNR0WfMMHo0BaPH9aoG81M2iHaxa3ji2iXoFKxr
    N/cgo0T9NgNNYrvYYC7qJ16ChkPthpusPYirIxE4lf9JUlpLdY7A8qqtYi2G6t7Xxu547z
    dDWbNUsTqWCyGJc1wdD30zMELgAhCN6kjOshsCjfeRx694cd570Dg198VFMOWSAr4mPnf7
    Rh8Uuxi7ONQX8XH4dTTZFt0v9Sg8Gr9GWhjih7lF63qIri0lr/C3ntVc9NlSziMbR4VMTP
    WRMhqwg25nu+/nU9g5vKorL4NPlfIDhc2wONvWhdg4wvIS6c8skMx+gMS+pZoBVBiTu+jN
    wzcMrUWuEKFKotyodhgMeWYzKRT89u1mnHfN1qjwQkEG/n3PigIO7owKp14+2nK/3xHnqa
    ea9huCjGYlMek3OGirrrNqvcjdV+++lh/qRV0+CxPmFU7EJJQB8yQLdWl6gw8CaZTjZaWH
    4YMJ/exu/BIwdueim8+WFPRvGwdSTD+sPJaXkQuQGu29DoTJ1pwS2BrjvfEQ
X-ME-Proxy: <xmx:cOAga9BWR61MjEaaW4YKPC2d1vc1H4I6RxBtHAjx-P4qbMGuzBLM8Q>
    <xmx:cOAga8SllK3GW7u872hiJE_ceTTxigpoUlcLwo2Xv_U0jXE08C6bMw>
    <xmx:cOAga0vLGM3ZvNweu9mMia2Vqr3ELSXtckx_b6TEGecdaMg_6n1ciA>
    <xmx:cOAga41nYBuZPNlU1zbCLusu57Vhk6ALNGM-bMkYcahrbT84NVuStg>
    <xmx:cOAga4BqbaChz-QaD6XuYp1W_gB1GOgb2fbIiBkrJLAAi4XWun61gpNb>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 01:38:39 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Abhishek Agarwal <agab0323@gmail.com>,  git@vger.kernel.org,  Jacob
 Keller <jacob.keller@gmail.com>,  Adrian Ratiu
 <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v3 1/4] parse-options: add OPT__JOBS()
In-Reply-To: <ax-tNlugAzkAm_qQ@pks.im> (Patrick Steinhardt's message of "Mon,
	14 Dec 2026 09:47:50 +0100")
References: <20261202171328.805150-1-agab0323@gmail.com>
	<20261212115016.213564-1-agab0323@gmail.com>
	<20261212115016.213564-2-agab0323@gmail.com>
	<xmqqa4m8haaa.fsf@gitster.g>
	<20261214035521.32869-1-agab0323@gmail.com> <ax-tNlugAzkAm_qQ@pks.im>
Date: Tue, 15 Dec 2026 15:38:38 +0900
Message-ID: <xmqqld5r3v69.fsf@gitster.g>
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

> On Mon, Dec 14, 2026 at 09:25:21AM +0530, Abhishek Agarwal wrote:
>> Junio C Hamano <gitster@pobox.com> writes:
> [snip]
>> > I do not think it is a good idea to allow end-user facing set of commands
>> > variations (i.e., 'foo -j4' and 'bar -J4' are the ways to tell 'foo' and
>> > 'bar' commands to use 4 threads), but allowing some selected commands to
>> > say "sorry, 'j' is taken for something else and the users have been very
>> > used to it, so take only --jobs without -j" may be a sensible escape
>> > hatch to add.  So from that point of view. OPT__JOBS(char, int *, const
>> > char *) may have been a better design.  I dunno.
>> 
>> In v2 the macro took both names, and Patrick suggested hardcoding them
>> like OPT__VERBOSE() does, since all callers passed the same ones. And
>> no command uses -j for anything else. The only other -j was the one in
>> the test helper.
>> 
>> If a command that already uses -j for something else wants --jobs one
>> day, it can still use OPT_CALLBACK_F() with parse_opt_jobs_cb() and no
>> short name.
>
> We could, but it feels rather awkward. Alternatively, we could also just
> change the code if we ever require it to be more flexible.

Yup.  If I were designing it, I would forbid changing "--jobs" by
hardcoding it, yet allowing "-j" to be changed to something else with
specific needs (like the test helper), by giving OPT__JOBS() a mandatory
argument "short-opt".  Most everybody (do we have 3 real callers?) will
pass 'j' while the test helper will pass 'J'.

Then we do not have to even change the code.  The point is that "if we
ever require it to be more flexible" has already happened in the test
helper whose 'j' has already been taken.
