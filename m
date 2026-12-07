Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649021;
	b=a092FQG7E6FWQEBassiLPwbESxOYQgsHgrnjbwV12MGf4cP4a0VxBTIRDJXv9aoep5VR
	 UYB2qOxPzqG5/F1Gxjogj3mwzKIGuAw4KJ19dUrLHcbiscUKbwKVDMpQkn3b8WwB8AWiC
	 Nuvig0z7TURZD20JAzSNobMbVujZGW67ouTDNPrqWhfdDpdn9oAgNxR3PT6owInv7btiF
	 uz/GbKzgZFE/fx2B0IDJVdm7rtp0b6XrMvl3NGEQUIyc/3MgSmcek1gYHoJyazmTZzDE0
	 UtHUJZu9IaHFW/E/5uV545SqnnAJBD+ejzARish73N+iEUJi3rletpC/AXGCOiV2Hag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649021;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pYOQR+oe+zrhrYJzs6yVfNJHPw+zgDzr9YYKgQwOasA=;
	b=kLOQCDf7pz7vwk8++gx26NgYlsBDNXPxtbFkfzoc6BBtt1XJZqXTVMBeL2HbtUB6DuHD
	 HDgvuRC2yYNUFrqtHuCDCHLeOvSA90J/Jer5jzli44AEC3BLKnJFuaB8gGOSSEpy1ai/h
	 /k2ouVpzvyIrlbfc/q7nEUR5gH1x3ifkXdT9Nfr5O1yH6cYOW+1VudnBSf+KbOv7nCzuV
	 WnViSypjU/X0dPXgXyV9qQuVmtRtoPfroBSKAAUIdhYZfPEgXBpG2cDUeeMQwOWgj9x4/
	 4ciAkWN7IEjewllokrrn3hFpb0c0L3NQjFQzmdidvdu3/70kT/6CSns7c8L3fLWTR9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=AWYB2urV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="onv/LFbR";
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F39E606A321
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F39E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=AWYB2urV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=onv/LFbR
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 59284EC0319
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:10:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 08:10:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796649020; x=1796735420; bh=pYOQR+oe+z
	rhrYJzs6yVfNJHPw+zgDzr9YYKgQwOasA=; b=AWYB2urVQ+cjiqX6PHnLJR8G4J
	FERjQnxjag/4d6BAxzXQOjcAYgcwoq6YjBXRBJLU1V6GxcSzJoatcjljSfmeznx9
	xKnaNDm86Oi28G2KAdKtY7Q2gVURRMntmgBgiQ0y84wJ0zb4XU3qA0qOp/953GG6
	sOiFbRvCsmuCeiLqFg15SycagHZ9de7Jkhm9FAXBh8T08soyNVDPMI8IY+0nu2F2
	eFAwYb/gZvEsAPJjOHq9vKz//da/jNX0aLkCnMtT50+nz3sSfW5mrtPC3F9iS8EH
	5TrQAenOG8uNhqubbPGDe9E4CfNB5F+eFq8yqwt2pHIJ81kdnaM7qFG8D7sQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796649020; x=1796735420; bh=pYOQR+oe+zrhrYJzs6yVfNJHPw+zgDzr9YY
	KgQwOasA=; b=onv/LFbRMAWarRfkFqu60C1GU/2Z71qKhHpPGmAtpG/HgXzMaaQ
	qa1wriJWxjdqIEDeciCRwM1jUvXqJ4Z9BSYMFm9IWkM35tk7sRHDzrxUYeEdHino
	6/wgH5j6X+xzfh6DIsjJrjzWiIT6i8j6G3OmVcXFzZeyU3ufNRUSXLRxZWlycePd
	2TQXG8xKaIcf9PCpTJqKUWQkGp2YoHw1VTF3NmVQ7wgf3nz6MuscIj51phBto2NV
	5LVuwrPM32inl7TxR9eBxxVta+odB+tgl9nEtWaqHC4PRfRAtSWxDMweI99wWfMh
	v6diCZ4bVaAADWwwts0szO/lLvmMcMhsf2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796649020; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:W5Heufb5sVX9chpZnKfmEG8bpIGy9znedt4CZgdvw5b7vO7
	fO1ykFHZ9r6KY58JasVqtspHCAUW439ykyulrDD3U+gob8zl2LMAD5o+CBQgmB7o
	4sGcByOScRjh9nDLNel+YubODDrI9iS8lY8ErS0JPKGcWjIXcGCmJhVcGpBUBZEr
	E4wHQJIqvXU2TF1VIq/vMmu3liQE0F46YT9bNB90dKXn7Ez5eM2ze98kUD8wXDa/
	5js563+Qt6ReaSdHeaiiYgNHJXhPE9+GUEyMvIuMcAf7SkfUzGO2jQewXFMn3VtX
	j2OnsmXYfgJLUhKxGMEpte4C1UbfWbJJhZXnrDg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:h396ZexD8V23kd0HkMneEMOjgq9L8/FZwCCTrthb5Mk=:YCCtQpSJSZVzZ5W28dr+rp4GbspPqNIQ9+zE4ZiZmyI=;
X-ME-Sender: <xms:PLAWa_YqV4ZYP5wkPznXxwF-vQzt66BMmx-MlFhrTnRJ49j61rJREw>
    <xme:PLAWa11GUCQ01aNvPCkA1Na_4ljI04HfUri-QBQDyCqSdETacakdFcKaaiul6XCjQ
    fHpggkt8X-Bn2-kIUzZgGmvCfzqyhXQwzY82WcKddmlLR2ZAaqUzLc>
X-ME-Received: <xmr:PLAWa_WLn02ZylSQf_rHf0X4s6_xe0vVhOdhUzN-pRH1Eqsg0j-ZlQ>
X-ME-Proxy-Cause: dmFkZTET33vhP4x4WEoej1jRiMVYCwdcoQx4uVRt0hG/U8JDdSKfUd8f3rU7O/0BrKlrur
    UkYj65sFGEye2N7UlwMXWyzdlj5miGSdxJoHYd6/VPtQpgE4FCmNUTtZPTagyhJur77jkS
    5e1ykYETpLBRjdisJkRXXOB5KYF56H2klEJhi7BAe292ZyBeNTZa9vablXYvtTQNlqq0hA
    0srU5wubCNIEHVvmUWG+GrPunLrqz++41BazIKRU9BRb5mwzJW5CwK+397EkfzON9/G74Y
    cGQAIbHTl/Ej/YFfSOMY5sWUuTvHqOWMkDV9Hd4hAPbI4Xi+timBwkaef309dsH+qfY6R7
    PSYz4zY51NBJIVbwA8P7caoBQbW5c37sMn3SUkJfhyvqrll7dk2JqkI4+wDpXk4rmgcqrY
    /tIcy7+bCAt6WtbnZWXTFporoOR7BZ+Si0w0mHV5j1cvYJ59wU9Pmv5K/sllBviCfSIGtX
    HEFaZCZ9noxa4NZK0hA98UbPncQbj6n9EbIUsdiaqR5fbm6mFP6BsnjW5LOdd488ntIzNo
    mroaLDuBljJaYAyKHU2KDxvD9f+dSh/yM5sVsjT69j3ykbpeUpyWoyTGYvc0zf0ViQdFLS
    BaOA4GTpns598JDhkoFPqFO6/qHne4hQ5tpvMgdNRQz2YX5a/+eVeKltS7qw
X-ME-Proxy: <xmx:PLAWa_U4U8nMchD8o6PkH77gPeGftHLRBBMcHqvnQzpHGXyZ6e9uYw>
    <xmx:PLAWa-fZ2N-iBEKTYhEpaSda5Gm8ZzAhB4Fovceia5aH271GI1tCcQ>
    <xmx:PLAWa4XSn2AsX5QLf1OernUxiTea2BoEf3sPyUUXGqLZsYVx_K2NFA>
    <xmx:PLAWa3cqn5FlT10zqi1fdnUUVZx5CdmERiUgvycz12eCxpavwoZozA>
    <xmx:PLAWa92mtYgcMLFjonsdz2CfzGaWND9fc93t6whxTlqB8sPoCaVY8aNO>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 08:10:19 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1bc8a774 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 13:10:17 +0000 (UTC)
Date: Mon, 7 Dec 2026 14:10:10 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: t1600 long test seems to have been broken for quite some time
Message-ID: <axawMuueyfqHhF0m@pks.im>
References: <xmqqy0a144vz.fsf@gitster.g>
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
In-Reply-To: <xmqqy0a144vz.fsf@gitster.g>

On Mon, Dec 07, 2026 at 10:06:08PM +0900, Junio C Hamano wrote:
> When t1600-index.sh is run with GIT_TEST_LONG=true set, it fails with
> some tests.
> 
> --- expect-overlong     2026-12-07 12:53:26.707855134 +0000
> +++ err 2026-12-07 12:53:29.355848370 +0000
> @@ -1 +1 @@
> -fatal: index entry path is too long (4294967298 bytes)
> +fatal: malformed mode in tree entry
> not ok 13 - checkout rejects a path before its length is truncated
> 
> 
> It seems that the breakage happened some time ago, before I went
> offline.  Bisection (along the first parent chain) took me to this
> merge:

Yes. But isn't this already getting fixed by [1]? At least that's what I
started to pick into our pipelines to make them pass again.

Patrick

[1]:  <pull.2514.v2.git.git.1796221514213.gitgitgadget@gmail.com>
