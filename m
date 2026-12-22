Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903360;
	b=QbtPY8XllmB9L99uHL69EoYO4fndQoF6i0VFO/ZJdXNMyRsNlJRmbuW7YL8JaVJyrQCq
	 QonopnVav64/Bk0I/7eMxT1M6CBaTiTcDgKo9CChlxFUssX03JnERsbpHOsFCOgXmxBvx
	 L5566ihDL+IWEwOKgWzRSfpabbRw/FlmmB1jK2Quz2gbTuPsUBsdV9YUcM5+dAErls0+y
	 I7BS6UTxUEronXI2mKwLhTbXryN41QUEDe7aTragWAR8hEqeSbI9Ly8vbc7A3/zunoG23
	 ELvbkbtUaX1rhmBWKgXv96kWk77cU0BV4GmDxuzSpgdqLFc0edc3bfcKTaglJsIKBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903360;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=FxYdcD44P5E9xZdoxdKAixPcrCt+srDBy0oD4IyvwtM=;
	b=iuhQk3Ic2+FKUumdzXptq8eH6EmPDVDWhdlJuHxLJhEsUsHpSxiTcbHk4cEifREqT2/8
	 j+y5d3o290Nd9+BPDuekOlUiz8pa9xtWD+AsN7lFDJMNirZ/hXo50CwiOVdyCt3XWXGpy
	 7MuLpjIqBDLPW0tdasX6GnUZgr8PJMg5NYCynmFmG8sNxwPi2zGkVZCDoduuuvZnu4VUD
	 hW/dH5kaXyUdDFiCURGoVev739JH9axPSoIuTXywBDSv2eivzyM+crmBfDAA2fMN3Ga8j
	 dLqegl7g91FTFBCBZMrYoPnWXKMvkb9FrheDQP4dDMw/n5VRh1m0ARQTwb2B0TZeH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VndcpyL8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hjax6hME;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9F7606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 01:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VndcpyL8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hjax6hME
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B2BEB7A014F
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 20:35:58 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 20:35:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797903358; x=1797989758; bh=FxYdcD44P5
	E9xZdoxdKAixPcrCt+srDBy0oD4IyvwtM=; b=VndcpyL8VuxQeqgY7LEohfBw7Z
	OQurDjKKl9oJqGzK4wDPLXGJeJ26V4u0xfw3i5HKneUF4y2EkUEQMHcoh59EhX3i
	aSVUrbFVvdykyHQEvVZ2yytzuqXmlSRNwUkBBGmvsYmWny/Jhjy7R5MMyywvdg3U
	AKdN8+nclTtVbjDcrOQHfFS/MpwExBqQlmQTloBRMf+KCSiJk0bQTYifdq3dkJ0c
	lZx68lnV6NrCOdXfyyG580llKilPldUpocn5ZsDit35vG1O2I7ypTPKVLjsyLL/u
	HhOapzU1nS/mRwUVrGp2wgIgZw9YZQfNQCzkafa1/D5Y74TneKj1a5jUoLlQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797903358; x=1797989758; bh=FxYdcD44P5E9xZdoxdKAixPcrCt+srDBy0o
	D4IyvwtM=; b=Hjax6hMEopFuNCzXmS4pFjH6kXMFmn+PXnlXBxqdgrSJswb72sL
	yaU3ffbXKRPLFOXPaJ+yk6QImwyl4keoY3KmBwE5yAq4f2OG6X3iNj5kHBjouBRb
	N0hGElEAwfU/krHu1CpLhXHxXRqKPhHWc2rW+w8zqXVZGc+0tRzzvidttDt+jMZr
	8xami0pcYAPRYgTSgX7T2WT+K+Hb3q+SCfN7Ey1FNq+aL7wmLoLyvRgAl1JBx26V
	TKSYAHOHl/F1xiu/bZgPo8we7VqwCdKwgiybsdZNLKV2DTe7gJh8ROOor3KcHXKj
	4UZl53U+1ivjVMulpRFbHrlJVa9B/LJW8Sw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797903358; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XFhP1VzvfR+QiHAYweW1DqfM5BVjUv657zSCMDXoDkXITIg
	3TdGAXo81BdjOIpYx2LkGdjRn0JTChIf9yD05DcRA+OWk8LqVxyjxKeXhbVZWRLH
	mK4hrGWEsqCrW89PSYCGCKMo2OalTiRYb5E92KAfjJMM8VFe+V82aTWTALBvtLHt
	oeFEyIJ0TszmXfBfuX6MkhL2KIskMRC88Fgkc9Pp07jlMP1mnYhtUk2nQYwPMj/k
	jCRydMFSN82s2fRc03lqBg2KuejPlLMUzFI0EYfLZYnmXPA9tPrV+ul+PNPMBgkv
	TpDeGw+TQ+WYfZKi4BLwtL8g8UtIqQYMyU/0Ahw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ZpLIP31Q8le3dRdrso53qz/WkYA+H+x3OftHk4+5QRk=:Ky975Kk4KvUKDJ7Sge8Wt55iGY4EUBjSNMmB0WYWhd4=;
X-ME-Sender: <xms:_tMpa3-7HbQUjrLP4yfQIJgNQUWGDL265Uab2IJpbLKe4cw5TqJVLQ>
    <xme:_tMpa6nVXX3fkt_TYVmBPReUzLYXqQ4J80Ggpu165VhbbKBTtm3MXISSnBPZNpvoJ
    FCp2mHEA5WDTdZPKr7F3v-SfhMq4DQMJI6TJMyOlfyQ54mfrGuNgzg>
X-ME-Received: <xmr:_tMpa9VhyNdHo80XoEZWempWzDpKkcSL9SA0ifyqButQl3eMfNIX654qNgYpNTvMN42aoAn55hK6rKx1-CdRGwgX5w_PZXTavA>
X-ME-Proxy-Cause: dmFkZTFX89hach6r2KVXbUcROeblY2caxApfPMKP/RCMy9ZgFnFbk9gk+509MnEqRwuzsd
    CmM2SvLbaNiB32qAK0gL5cZSr4FU5ftlRdFqmi0Fju/JOCBnuJKIh9AGyk4+m/xfC9/25/
    hh0dJERRFUKiWTM3+D8YxXgZImLdBWUU8DcFK8vaDJJlknu0uG7L/3V8Z3PcuQ33bdcTct
    7b6scNNEEJ6Zb1PdyzX6CKLrqlWiULCCa0RcmgwRT2ED3BprpfKhmGaws74hyLDYTey1k0
    /nkf6ajyM83HwjSOgpNEtXVrrDXfHlobi6wdMYeRHjdL2PQ74RpqFrBAStSOkOUAhpTbBM
    fwOOgZp/VH/zNMiGZjXEO80ckkOeNUpdvgOsRVYSojdt57dv2IOFRfOMD8JIEr+VewkjNN
    Zra8kzVJ2gZFGWKpjYSE9QpX47aNqXPXTBR2AQWGXBPMGovYaY3Swej5p4Ch4GQuBbpcaP
    VTVsenaVLWq45HPEM9Ogwb8iT6LQ33St8axAUBcAiHzoTS3Qe3A+WNXrH5oGLL88QIkYE6
    PHUrLiMk/dJ2qIss/GI2vtsCXyqvL9IEUZBF5VBulJlze4oBY79rNSNBEREwTdRNmyD/x0
    cnEaDupwyVlUTJCe/ecWoZ3uKcuulDn2H4xJ6iYXU7QgNEf/xJsoykqe/xqA
X-ME-Proxy: <xmx:_tMpa_EvNFThuKN5Zf0jWTa3O7mU1ogcNZThZwsDQHxQlR-rutDLgw>
    <xmx:_tMpa5esjCKT1rHNh3DQspC4GinpWyeGZKQoeHoMVaqEfs1jhYST7A>
    <xmx:_tMpawKAJSphgQ7FAY9s_MVnsA_OdzIQrd_4ozTqQUqj8dG1ArxhAA>
    <xmx:_tMpa-GUCrcdU2AcXshIrB95eqT_tbjnOI7Hi4IeaG9N-itlnPwYgQ>
    <xmx:_tMpaw-kPiJV7IWv-3CZsCZC2trK31Rot0J8TNQ15ntgGztANYIKBSq1>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 20:35:57 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>,  Ravi Mistry
 <rmistry@google.com>
Subject: Re: [PATCH] doc: config/http: wrap config variable headers in
 backticks
In-Reply-To: <pull.2387.git.1797883967949.gitgitgadget@gmail.com> (Ravi Mistry
	via GitGitGadget's message of "Mon, 21 Dec 2026 20:12:47 +0000")
References: <pull.2387.git.1797883967949.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 10:35:56 +0900
Message-ID: <xmqqbj6e3xmr.fsf@gitster.g>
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

> Wrap every variable entry header in Documentation/config/http.adoc in
> backticks, as suggested during the review of rm/http-retry-improvements
> [1]. tools/generate-configlist.sh already strips surrounding backticks,
> so config-list.h is unchanged.

So true.

> diff --git a/Documentation/config/http.adoc b/Documentation/config/http.adoc
> index 9c8828afed..2764ab3854 100644
> --- a/Documentation/config/http.adoc
> +++ b/Documentation/config/http.adoc
> @@ -1,4 +1,4 @@
> -http.proxy::
> +`http.proxy`::
> ...
> @@ -309,33 +309,33 @@ for most push problems, but can increase memory consumption
>  significantly since the entire buffer is allocated even for small
>  pushes.
>  
> -http.lowSpeedLimit::
> -http.lowSpeedTime::
> +`http.lowSpeedLimit`::
> +`http.lowSpeedTime`::
> ...
> -http.<url>.*::
> +`http.<url>.*`::
>  	Any of the http.* options above can be applied selectively to some URLs.
>  	For a config key to match a URL, each element of the config key is
>  	compared to that of the URL, in the following order:

Wrapping http.<url>.* in backticks also works with our AsciiDoc and
Asciidoctor literal formatting rules, which italicize <url> while
typesetting http. and .* as literal text.

Looking good.  Thanks.
