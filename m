Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598253;
	b=Ns+swIICglwpb+DEcWwMc6G1vWl7+6rOovYsPXds7d7UPCp+wAMPAehnUydLLMC07HHM
	 wQ4kAU0XV0r2BCvwB517GDIBASCkRfMeUnVDelTLXQRMAQsViJy4q3R6RNy9S+Zc9QQAj
	 mOpEVsWVfQli+zLasEXa/3uZuCfJuYkKqCtZ9J6jQkweFvUzrj3ho77hIQB757abSJuPn
	 3pvbCCvLyBqx00ifZiQclyQNDBdT7XQblv0LRlbAw50OSYOATg43Z4yewwG6o8gQ/lBRO
	 /rzMyX1ctAOE1MAiYOaPZpHvlHoSIz9DbS1Ksf4/u9fuilTDb9hFXiGEalO828jBZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598253;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=neta2MaNVnwlulx467Fe/yTfivm/CLLugRf2fw+hoiI=;
	b=v9W4AjSH2rkDNTqks79p5G1en0elHRbbd4EMrKCx1oCibhHvC1wx5pOiSrf1JS0cVTLY
	 F3y7GpC30bbPCEZ60KtLnAIF96ygMuCZhcPpqjUy0nTI/qIKEH2J3GgLod2Fn/EakrE3W
	 0X2DBzWvt39F8C5RcKxp7eGr8MUkoeoUQPY26myTVGeYY5Sdo5YdY1P/mBMLs5FwrVWlE
	 //24lqk2Hel4O/C6K3ngr+VZIG9tVoEeRohn4aWqNe3Xo5Jery9mq3jTSijWAqiLV61nj
	 MPy/LZ9AERcoYO+H8QrUrSA0kIfkIFemLziRq4Rix2hwF1Jv1vKW2Ug0ADVWFbtq8Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jk1I1Aev;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YvtWupgq;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0631D606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0631D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jk1I1Aev;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YvtWupgq
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 5E02CEC036E
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:04:12 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Sun, 06 Dec 2026 18:04:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598252; x=1796684652; bh=neta2MaNVn
	wlulx467Fe/yTfivm/CLLugRf2fw+hoiI=; b=jk1I1AevYjPcDgMcYoCXO0oGkp
	AlkVCwyp3H5AzLz+/KOLbjVKW11+BuJdHv3/AYoVNk64CAR9HvTVzWhACZB/jNSV
	ZJYfJM5dq26EGV8/H3SNJVhV9fL6HJlaImOTw1y5ioi5+cj2PX5dfaYNmay4v9ic
	cJ4b7SFY9ireLRecD3CZNXX6HuakNltvFRCWNpIPwK1e1WS88U2X5j2wmH644PHp
	RzqkWYFNcjUtYP4iOPKsGWKs6ycfHp2p/u+RCcZ+m1jnQq0CbOowist/mOZVzVIO
	PcvMKvMRu9EBLIGYRQAg555iZELu+E7GHKEzeR8yiSW/SueflFiwkFHnzt8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598252; x=1796684652; bh=neta2MaNVnwlulx467Fe/yTfivm/CLLugRf
	2fw+hoiI=; b=YvtWupgqossumg7fqPkO1WiD2FHH9QEwTHyTxje1N2YTsoMxt1D
	O5zWpLGRyYN59JrQfrppkMRdb5OX/dxIL8muQQICSQdKuexAARydciShQ3TuVFaM
	sVxXMO06COpHdNyLeX+XSa8CDY+jn7BDXYdpn0Teg2Ut5AwSEOu7N0jZSBp9Cvkw
	DQ+6ufahNIAKmhUgk9hNUL1DHQZ0mf4KAQWfeOdatbkuFyQmkDjqOJMOS/LMLPOD
	tT2OZTuuvArYnVkPgz81USlvCjWo0ZDYT40GrDcmDkk/2AHbjbK7DMZfRoVN8dke
	mdvEQTdJwcG0WTFy9PZLBuigXOF9FGqoxgw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598252; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:e12xQ1O8kJ+PxCFtzbJZ9dQRkufP7b8hCth3Eo0mLcXb3+a
	lPig3PmTzq06L9rYjReCIEcP7xX4mE8OSTX5vJzk3yYDwZmeF6yGg0ihp7kdnj6l
	q3kPyepB/p5mnHcrwBFMij7Xt3R4EZMkWwZr5FbFB7fwKdPpyY95nb+MCma5DUPQ
	GQ6W6Fsb+Br2P3nGr9auz/woSGjRsISAreI0QGflj8mMe9Y1BVf8d5C4e/uuDiqA
	rph9oeEnnnFrNealfNMqCEDc+M7f0xtHVrncThlf10i47rryiUXVPhBZjApvl+qP
	K8LMzw7+Nkqy1YfvYKZ8EZxgliod5euBqLa49PQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:fv66+P5OeTCiPxbvqkmCYtyaz5PsX1L4MVU5wHDWaFc=:BUbbPpd/q5L6/Uiabz09mkepB1URcCIyig9ndJLnzvI=;
X-ME-Sender: <xms:7OkVazGF3ho-7qs5HKMjvDfcNZk1a_lpLg_L6FcmoOpbH84DxzCjnw>
    <xme:7OkVa0D9BZuoBn1JMfD5hPAwd8v7jwiyDbiobPnUsl7jhC0TcVgDxA2T09kSl_h3g
    4qVSKsGTqBQNiuBbPlpXZmm9Zz6SENsZEBJaWU4WFRN8siTSKkGS-8>
X-ME-Received: <xmr:7OkVa--u16Ib1vAwCrM2qie2DGbZ7D1FVN-uKjbn8t3MvlKxz7Y5JD119i4AN9V8d9hq5ZjJh21grU1cJM9kQJhnuNuzQjP-YnRD>
X-ME-Proxy-Cause: dmFkZTEYe/bqfATCHAi6brAE0quOBLKADfyOdZUMI68lxi+zPscfSixmk18S55P+gxI4T0
    bLGogK+NMlG+00B4W5S+KSxDm3TCk0EbIfpgIozV10bk2K3yt4QEmpvHj15+93FVBjJFXL
    h8J1dVVnlNWXTP4WWurbDCZAxxL3SnrtFB1JLjfhK0yqlGhaTgelswmF4UxZ92ooNqyd/8
    C6o8Ob+pnmgOFGV/tHoXRswd4jQqa3Q0dmix8XZZ0AXsEdOGngcbLWjweUT+kVtwiiZj15
    9zQEzqlSY6v92yWJVUC98X9dZ2os5BrAuDd/nZyPRgNkprMHY9/4Tc4LBnj0ebtkcwOqZQ
    OUGi2LYGdo3uB0Ds0/+APDVxr6s9UI97Aw7ty7AtI4VCSaOj08OGsTgtYHd2AvCiovBGNU
    JwjpEzoPgHccXEchQbLiM8z7puwLM5N11QJ3QYTb2Yga1L1fWAPGIl/qbidoh4ugLdABui
    rm+Z/+/jrYglRkrqYd+Lwkbek1wu/vbfDup/xNZ/dMKhnW+aRW0MknJUaNN08BYI+lDnwj
    PfaZCCUVhvZtPC0kiVjstzJuAtieH0TG4d5E3gIo09Uk3fthWaYm2chSZt/OH0eIquFHCa
    RwEnZMCdMY9BnUU9n1DNUyj44MG/EgSMROoN6gBhq3tEpl7amWINX9kp0ZVg
X-ME-Proxy: <xmx:7OkVa4ClQYcjHgCzYbQG593ZNiNFPMoCSBJzQLpn3Tg1cw24hhBGhw>
    <xmx:7OkVa7RGGoqv2P1EoGWZv0Wzmtfv4GrxmzeBfcIdaUj_sEo0OiWVTw>
    <xmx:7OkVa3vx1T1JoU_vvs_pDFSNVHkwv6SR3G57JJEJfsJR-juT7cYrQQ>
    <xmx:7OkVa_3JeOCYlbmu3XE9MToz0zi9lck923eGRisa18RhauJUAW8_5w>
    <xmx:7OkVa_C0T_3ebJz_-Ocqqd6TG4impUOJufEuyZ3tm-CL02habB1qrm9B>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:04:11 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Abhishek Agarwal <agab0323@gmail.com>,  git@vger.kernel.org,  Jacob
 Keller <jacob.keller@gmail.com>,  Adrian Ratiu
 <adrian.ratiu@collabora.com>
Subject: Re: [PATCH 1/2] clone: reject a negative --jobs before cloning
In-Reply-To: <axE8s0A8snwyvyX9@pks.im> (Patrick Steinhardt's message of "Thu,
	3 Dec 2026 10:56:03 +0100")
References: <20261202171328.805150-1-agab0323@gmail.com>
	<20261202171328.805150-2-agab0323@gmail.com> <axE8s0A8snwyvyX9@pks.im>
Date: Mon, 07 Dec 2026 08:04:10 +0900
Message-ID: <xmqq8q22gget.fsf@gitster.g>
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

> On Wed, Dec 02, 2026 at 10:43:27PM +0530, Abhishek Agarwal wrote:
>> diff --git a/builtin/clone.c b/builtin/clone.c
>> index ac40250d25..f9ecbede1b 100644
>> --- a/builtin/clone.c
>> +++ b/builtin/clone.c
>> @@ -94,6 +94,19 @@ static int recurse_submodules_cb(const struct option *opt,
>>  	return 0;
>>  }
>>  
>> +static int parse_jobs_cb(const struct option *opt, const char *arg, int unset)
>> +{
>> +	int *jobs = opt->value;
>> +
>> +	if (unset)
>> +		*jobs = 0;
>> +	else if (!git_parse_int(arg, jobs))
>> +		return error(_("invalid value for '%s': '%s'"), "--jobs", arg);
>> +	else if (*jobs < 0)
>> +		return error(_("'%s' cannot be negative"), "--jobs");
>> +	return 0;
>> +}
>> +
>>  static const char *get_repo_path_1(struct strbuf *path, int *is_bundle)
>>  {
>>  	static const char *suffix[] = { "/.git", "", ".git/.git", ".git" };
>> @@ -949,8 +962,9 @@ int cmd_clone(int argc,
>>  			.defval = (intptr_t)".",
>>  		},
>>  		OPT_ALIAS(0, "recursive", "recurse-submodules"),
>> -		OPT_INTEGER('j', "jobs", &max_jobs,
>> -			    N_("number of submodules cloned in parallel")),
>> +		OPT_CALLBACK('j', "jobs", &max_jobs, N_("n"),
>> +			     N_("number of submodules cloned in parallel"),
>> +			     parse_jobs_cb),
>
> Does this really warrant `OPT_CALLBACK()`? Can't we use `OPT_UNSIGNED()`
> instead?
>
> Well, the answer is "not trivially" because of the sentinel value, which
> is "-1". But we could convert `max_jobs` to an unsigned value and use a
> sentinel value of `UINT_MAX`. I don't think anyone would ever configure
> a maximum job count of multiple billions of jobs, so that might be an
> alternative that requires less plumbing overall.
>
> The status quo isn't all that bad either, though, so I'll leave it up to
> you to decide whether you want to take this suggestion.

In the longer run, I imagine that we will have more parallelizable
subcommands parallelized, requiring a way to control '--jobs' in many
subcommands.  One approach to do so might be to have '--jobs' as an
option to the 'git' potty and advertise it as a way to control the
maximum number of parallel tasks (not necessarily threads, but may not
always be processes, either).  A command that is not parallelized may
simply ignore it without breaking that advertisement.

Or if we were to add '--jobs' to individual commands, then we can teach
the parse-options API a new OPT_JOBS() that lets you set an unsigned
integer and also use '--no-jobs' to negate (i.e.  set *jobs=0).

So you do not necessarily have to duplicate parse_jobs_cb() in 'clone'
and 'fetch' like this series does.  I am not sure if we are ready to do
"git --jobs=X cmd", but with parse-options approach, parse-options-cb.c
can house the callback, I think.




