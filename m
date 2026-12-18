Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603108;
	b=OcHinJzEtYWX6zLFpyYxi3PwL2ARtVpQXM699S0XZ55D0ffjV5pkzDc+Sz63ToSnG/nm
	 W6Hb7WRZhBZI0TsXZf5sOQtwyn0ErIDm0pb2St/P5978SMnJUKENwlKYzWaXELzrEbfw6
	 thdtamI4f63zem3OAbPOfgnA5ZaaIsKHEUR9gCZ+/LdzmAbNY/LbTIaDW30XwnQygOdvb
	 Ft0ZERSwjDpl1cxh1NuLhiA3yuvk+UJU4pIanVMJc/oQ/OWwGNbqTLvABUOKRmBRy3uyQ
	 dqpQj3zYLri/2c4UOErvAD+HFADDhwqaIa+2AJ0I/6ZmvqHNt//JBR+RVYVzLuuyFyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603108;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TqQoeNIpPJhuT/AUe0cvlFFI0V6pOBGS7yQnE7ewTfY=;
	b=n0VNQJKjGeG2qTs9HnZrUe3YhHHMmurr2N1ukX/y1Y4avYgKD5NjGDwczOEYblpQQTe8
	 9DtBfjtLND6rZDyJLNRZofrDKQGrhMxdxSVAdAiDNsP8TKYCx2yKoa031iPC6Ij97XYAu
	 LpxJF9CQDIZRziLKobVKoXZejkeQKXDLc03jz+mwv/frwZtG09Im2MglIR9OLGzkOdEC+
	 Ua4VPoN+fZZDcH1V+Joyi4T423C39WQVaBJopR62J20dVqMG5V22UQGljbvd1p+snvdoM
	 rZ7EilWBXib2YWCLoF5ebsbL/aY4ToluT+aWFkl3IkTQbnPc5DejKz7kOd85C0OeWEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=puT6EkhH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0SZH7oNU;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AE0606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80AE0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=puT6EkhH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0SZH7oNU
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id ADE34140008E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 09:11:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 09:11:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797603107; x=1797689507; bh=TqQoeNIpPJ
	huT/AUe0cvlFFI0V6pOBGS7yQnE7ewTfY=; b=puT6EkhH7Lcql61Rmao1RUG1SS
	0zPw9+kjis2yz263o0Jl9Ov/qtnixpiCPNCjo2w1pZfWypD8mYTTs3Nua0Mm3mSp
	oXUPfUh2PqfZiA7kqLXBWmC088jKlJTWKYzST8Yhjofzf2v6lezfopYUyxGnV99f
	aJXGqyjKTtvGI3LFZdgTWW8fncPHc5K2JGWTgVZtBRg/AWZ+zTvHhH30SG+ZfUSy
	aPCBeaXmkrf2o97xkurYpR6xPmL3p+m1m4+vsqSO4BKFGSAW3tznkKARBAnGwljO
	eoVAyAP12wQ1RfHjQpo2m7SCO4F/1crh2NLrz/dIHIYDbvq2PqKCYFhndzzA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797603107; x=1797689507; bh=TqQoeNIpPJhuT/AUe0cvlFFI0V6pOBGS7yQ
	nE7ewTfY=; b=0SZH7oNUg1rTmrqo0BlfB18yhlGwo+rpX9HvJ9NAv4nvdemua1g
	5mr4bnw+MSJ5HaLMGEdTyiVtca/8lTj7sZiRaDmhBMeWRWDichpiRAUei+IQn3Pu
	uV3AOYXg3twNQReKxnYfKEnL8JaOMyXTb7xPE7K8tqH4VZ5jbW42wj8nR10/1svW
	/i7y9LR3bwFA0yo6KpNrc7abVEPSSpzCgb8zlQt2ZRbd/FITwKE0oRKTPDZArlAy
	1iH+38FG7fcJKbHQJ8cxuon1XgEdMvC/R1X243VTZpO+P+3hbczFxHO+/8HAcCQg
	TynsvVIczdFYxFupCcVgYLKdEQlKd6vxe9g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797603107; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KVD3L1b2YmuGZH9tSyY76gYbIXZrxKs/4ZndjBvShpT12rl
	ZMIrzUfPGvzSVsEI94+46yuSEAfWua1/AD05nnG+1vZDqZbjDqnf+OWNrrfa5rlv
	1Z5u7AT752Cp80eZ/gRSvbOEVxwU5bYEbp045scpz5n5ORUaPnTg8bULqdr+9n4O
	dX8DkOVvHvm1qqm2ldvtntb//blxwFu2s/64uDusPjqoXc/eKGxzCqq+QcBKG3hH
	/qvWPPwMIDuWDjgd0VWxK2H6j217BccX7xEYj1VjpZeCF+bmAFA4cgbt223DjZel
	auYvO7kM5B6udBn5Kp9NKQLsFxsihNKiKTbPqAg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LbqkzKyoUQzWbJ8isW/iwh0Ls6M2X3JUWbnxABu3NDs=:5zbMw+BbfllEOXCbP5WJaBzc1RaiuNRtivuXFZW7vEE=;
X-ME-Sender: <xms:Iz8la-cwCn0yfbMrkfo83KuMqfLPVFsD16T0EJJUsZ7fjQ8bZDEhBQ>
    <xme:Iz8la_pTDH5beWBXvsPiigog35Muu5E9WP_63OEu-8jdnS1ieJ7h_MeROV03UeSRv
    Kq63RvgfQNFczWVVQcD1lL8omxtxqrcF0EDHVXtW7bUzezG3KG4tJQ>
X-ME-Received: <xmr:Iz8la85lqCkAgJfWl0xGAfUGsF460ixI2tjmj6UCIzzEdsoMfNXpVLnqAuo1ajuo7nvrzg>
X-ME-Proxy-Cause: dmFkZTF3tp+PvFevJZyqlQTESKhfxg3MRmSziRBkhXTlyuNrYKn/C+ofNt0H3wdrP9bLQM
    MQ2uSMLcDQnKLo3/cnnNzItN5nQFvrz87eV0X6OMOoWBSms40tDV8PHzfBZoXWwSd21wzU
    htPPdxQl2YylgRsoB8MkB6X2ObuwD8IubfrMFj5E5bIPEOUBuEhUqmBHxqOjVwbbQZYYLW
    HP8e0wZOAYNuPiijrtlf2pXSLirlzGILRQk3Yn1zTgpRs8qqnyLAt4zJ5EySE3KuZhjKjB
    lpHmRLDbsduURH6UBKarSjxIhGtx5OsrYgziAXz91UjDh+TpmEaxwe6xai0MVLseMibfKj
    eKS6uEZGFq0PqheBDzUnAbDTjy6llMMG0Kjwy+CmYLrbe/SfCJvfgfdmAQlTb4b42jMJNm
    n5eNDJg4WEueSpGEglYi7q8gNRT4ZiNtz8y8/rs6B5EdSewM55m4vtfHrPNQ9+GjSQAhvR
    FOCed2rKk46Mp4VAbzqcRrzUCt2ekvDvLCMkEzHYc1X+oJ0Dhi2CYjIaFh78rJJCXejQAr
    LtOebS+zyjbbVoNQg2OiWDiWLj9jS9g3HH4fhuID0RW1TsP8Q3Es/7wKzGS42C2P+gjB/A
    1hJjuZA32kMGBntMFksWGOlDJXuUyhtpmIFhOecXpQSul+PHtYaT4+Xv9rnQ
X-ME-Proxy: <xmx:Iz8la1rw3G53RaisEjmsYrH8ru5hnI6qqbTj-qlQk9cKcXqdwv5Jvg>
    <xmx:Iz8la-itXL1GseTiK5pO_g69qHpWUeD2k8fA3FJNfGPWMTW0aUCYtw>
    <xmx:Iz8la_L8JXGJVkoHr4ed_rQTHtyuxwOAj7oJIJrKIZS5nJGPQIUI-g>
    <xmx:Iz8la-AoWceZ5TP4CwVn4P4Mg6moWyIVRUc6WqGkHCx3-QwX4k0tIw>
    <xmx:Iz8la4b-DtbtXcSU2Vmo9zU6pQOaEB_tzrjKwQR9F3En9Be5EyPwGMWB>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 09:11:46 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f4e0b0bf (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 14:11:45 +0000 (UTC)
Date: Fri, 18 Dec 2026 15:11:37 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Jeff King <peff@peff.net>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: [PATCH v2] fast-import: drop support for "option git
 allow-unsafe-features"
Message-ID: <ayU_GTB92LpwLyzC@pks.im>
References: <20261211182001.GA179983@coredump.intra.peff.net>
 <xmqqjylchboa.fsf@gitster.g>
 <20261215023247.GA1531991@coredump.intra.peff.net>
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
In-Reply-To: <20261215023247.GA1531991@coredump.intra.peff.net>

On Mon, Dec 14, 2026 at 09:32:47PM -0500, Jeff King wrote:
> On Mon, Dec 14, 2026 at 10:51:33AM +0900, Junio C Hamano wrote:
[snip]
> Note that a stream specifying "option git allow-unsafe-features" will
> now always abort. But that behavior is reasonable, as specifying it
> never did anything in any version of Git (and doesn't make any sense, as
> discussed above).

Yup.

> diff --git a/builtin/fast-import.c b/builtin/fast-import.c
> index ab5d2a2344..3ff2099c68 100644
> --- a/builtin/fast-import.c
> +++ b/builtin/fast-import.c
> @@ -3887,8 +3887,6 @@ static int parse_one_option(struct fast_import_state *state, const char *option)
>  		option_quiet();
>  	} else if (!strcmp(option, "stats")) {
>  		show_stats = 1;
> -	} else if (!strcmp(option, "allow-unsafe-features")) {
> -		; /* already handled during early option parsing */
>  	} else {
>  		return 0;
>  	}
> diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
> index 15f511fb6b..146513d976 100755
> --- a/t/t9300-fast-import.sh
> +++ b/t/t9300-fast-import.sh
> @@ -4087,4 +4087,10 @@ test_expect_success 'Y: rewrite submodules via stdin' '
>  	)
>  '
>  
> +test_expect_success 'allow-unsafe-features not respected in input stream' '
> +	echo "option git allow-unsafe-features" >input &&
> +	test_must_fail git fast-import <input 2>err &&
> +	test_grep "does not support option: allow-unsafe-features" err
> +'

Makes sense to me, thanks!

Patrick
