Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724273;
	b=n9hTUlIDQ3mn0CuWs+zrR9d5w233Ob4StWXko2YCaEUoWomndk7uNCGrFJgvSSZlcRCK
	 Mn5CKNkVs7kmQV6jgK2z64pIFqTlKQMHP9Hz5ZaSa/JYNQkJhRk91fFPESPCT8RI33Pkj
	 IjtCMX7x+trfSUX6zNqLtLAE5sfvU+SaWVzAduzbRk8Xlsi8ILkgby38vDO/nHE2lrQZR
	 FNGMHN2RW4tKY0SBZ1C0fkCw1BAKDJCQKxo6QwLNh7wFDUvS4IE49pFGpChXL8k7BgNAG
	 vHQ4hVFFKoDghK7sighwWuhOpPVTlO63e5+qW8T0QB7jzwB9H0l/7nmyFAfZm+QMuHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724273;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=tA8KNWyDUZ7qJsVbwlCzZd3SBtZLYwc2oBHCmtzJs7s=;
	b=KBjyK9SKDkvQWeJAW24ZpqcIzulxtt9aZmLyQQBHonNdDLlJAnIyB3lBEDP6z+WF9fBh
	 l2QpFaRwE5xAX6ZHU2pkCPxGAxxGSQHxXsm/pS23+vaP3u3awVhRrG4uIqvltcQLV8ioi
	 d9TXSbVsC2JHBVHUWS8fu+Fhh2MM9AJnR2tY8RbjUd+3a9knBESQWjUryI/ElxnWZ74Vs
	 8hh5rUxXEn0LguPCkT1yKYFWmk72YvfD+nVPb0GGi+TlE+GQG1ssH7cb3k387pYhyIl3t
	 MmPdfolQxuT/BBKJlmJyQU/CQ8nqUsSfv57LVG4xIG6/xGl8wxHVgrXEUdz+MGwjuJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=okt3FV5u;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BUYHis4y;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64561606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 23:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64561606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=okt3FV5u;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BUYHis4y
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 5F8E3EC03A4
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 18:51:11 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Sat, 19 Dec 2026 18:51:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797724271; x=1797810671; bh=tA8KNWyDUZ
	7qJsVbwlCzZd3SBtZLYwc2oBHCmtzJs7s=; b=okt3FV5uaJIvjtyImQpydIRZFb
	+AaMN4OrGaTSI4iZ1TIMkytDoRxFT6f8uhPZN/yL83G5wz0M2djIAELYy/tMboRk
	RSBz0HBy54aP/G1s3XEStEj1fLPJHIKVgBxR3nanQKNEiT7u6Zn3iZJDSuPLX4LK
	k0/ZDOd3WDT5GjlrcihVoeFriOH7UJuSkJMGkpJt5hEPf1GqV87EDWrqh/h0ovCn
	4i9O1/H2eWrFfPFlZy+DdsWzkBAlV3VocZMSbtqjWiJABMXshKGBi6QPMt/vQb0k
	muOEUVyGb1Bl2Kdfs8puwMQExtwsXClJ7l6FDmxD/b30ThrBv5loAxW3XjxQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797724271; x=1797810671; bh=tA8KNWyDUZ7qJsVbwlCzZd3SBtZLYwc2oBH
	CmtzJs7s=; b=BUYHis4yNCZHtmp6KNVyTsd6h2/R1+tMohMP7HHDWMmdRJeirjd
	3rPROCMXEZKcDIhFb8SWukrmTXpohuZJlWrHiGnW0EC9rXQJCN2id5GV/TR52vos
	VCUzeUPZupF+GQwTZPH+yqpp8DagOE3I7R185gpIj2/afjEz4AsnbFq3Qp/IQMvp
	zh4/zMHXf6+2SMi9u/mAgE/G/FrkoTTTBH5yZos6/f9bqCwPzlVtOKgxrieOHH5E
	04crG7r/SzobLHHtkCkLI78rJsjgoYbi4lVhp1orepFAu/F+JwraqgWdLBwiaXhM
	Ig47eaQJ/XTZwAfs6JQaOL8bjNShXkLp1jQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797724271; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:f5i925EKyIr/gYnlvBETCR0bmhmKLf4bjkCXMpnFsoNaFTc
	414BLmDSvx+i6use1cxGINYMfDeVQaWDcUbPBw9hBgeL8xW9JqY0UoXo7gxkcZKC
	Y/sxuc5PgJfB64RlVjgCIYqkwtJ7h2dzblMkjLBvOd8Egsh+G+bGw2i4+UekKC4s
	OkYmWYEJAW5zQ9kCG3Lj6D0o1aINc0511LEL/9mdy76psSkP/UkCzmXSo/OCAxm2
	DUa6/IYqb8T1oFPTjcB9sxyL6BoTpoI98paCg/33gU35TgAofPtx917P3G16blQ9
	T/q0VtS3+DKJJOAXU6PSC7lu9Mi6//rKqQdtSQQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1FIaB1KOdBz8/3j5LKeq2c2m2LiEE3iifhaHwJPFV54=:ej7ZBSacZtKO4P0tVGuY751/jcLrTiXNWgqSpfOtTd8=;
X-ME-Sender: <xms:bxgna3_d8mAFwbyRtTQSOG62xc1q5zBPaonyOI0lALU1TH9GhE3xgQ>
    <xme:bxgna6spqzCRyvXpkmHbXKIVDryouRL-plaLWTE1-crVWdSJU8VNJIzjfRZoQTMA9
    nzJ0m0-bJerEMn7xHwlJPKeVfHpRXz9bD08mDJsFwAxjlkXZeBTaQ>
X-ME-Received: <xmr:bxgna6Bt3qF3ArEy2dlWow3J0IQ0GOS29Tim7QpCUb2oMk4oFzQIyQhlmt7GC-3BELTnk1DhT4yNL8ydFwpKJF0Oz_IJbZfDHA>
X-ME-Proxy-Cause: dmFkZTGWZvepWrWWLEuBrI9k53p4z8ENN1hNP862zoWjkrcu3EcnETmMfK0YiIvjXNcP5d
    ukymVEl4xiJQcdZOsZelsVrQGvsgw63ulKUJsqbC7utUHQ8cSm5dSRPngS5Wr+4DAJCPGj
    A7IiYwGhUvRm78gATfHJhJsDUwCXChpsRoW7AQOi7boVr4fL64VuBQeqalN11284gbPaRt
    jB9YYMPsIynm7/cRXR60KfWQI2zclkcWhfsHBV8Y9je2B6jIClCm2O6OOlTSQFIehtCs+H
    VBcQiqjD2tB5t3p5YcoeGYn46KifAzl8dKE7GipUkx2gpQc4P9Jlg9FhOuVo0ilfN9GBB3
    Ec2TsNPpwt/WlrzoNiapUuK1jblfKh0yE0wJYBN3eR+Cv+rjlLlt7QFrsNUkbv7RMDf+mg
    K0i3iyyj4GxvhXiyTnnlCKmc3V9xSzvMfSwrSmtsPg2hledZW6n+r1l2MJeABtHDa3IYv+
    EN6qO+lqcEp5gNcFwD54hltsG0Gnu9s8hDOEHnAbJkLxmbTNVVpG6oq7W01WVcyZxuj8OS
    FIRGEZFN7FjTFB804TjdD+JAW1rNdicf1XsrFTgusYywek7pquJU5xydWbRawNizx1qSEF
    6yy9mXLKZOLLt9WEXPV0gMttoCn5oGKP/NCs+MXdP4WLK94vkfuEeIK7uqvQ
X-ME-Proxy: <xmx:bxgnayV70mpAWOVcVmxYgUEyfr5kFpPQBMvrvzXB5-C2N5O5s-ydvQ>
    <xmx:bxgna4Dint8TfVEDSi36BTp1o84lPtxFWmITG7mTSknT0SZ3rcFtlA>
    <xmx:bxgna1--uxIAW1JqtIYYD9gKRcPVoB9Q_KWLTbweBJS2c7dAFhun7g>
    <xmx:bxgna_F7eBBuVGE65EgGYTMYsWWYOVwADGZncne6AFhGr3ynWhicCQ>
    <xmx:bxgna9_wE1GBICBD7zmvx_2osq1oPpgzc62vj_RpoxjHbdG1oszqYZjT>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 18:51:10 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Jeff King <peff@peff.net>
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>,  Git mailing list
 <git@vger.kernel.org>
Subject: Re: [PATCH 1/2] t0000: move EXPENSIVE lock setup into its own test
In-Reply-To: <20261219055915.GA1759170@coredump.intra.peff.net> (Jeff King's
	message of "Sat, 19 Dec 2026 00:59:15 -0500")
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
	<20261218-ks-expensive-lock-setup-test-v1-1-1e93d4638f24@gmail.com>
	<xmqqld5lltg6.fsf@gitster.g>
	<20261219055915.GA1759170@coredump.intra.peff.net>
Date: Sun, 20 Dec 2026 08:51:09 +0900
Message-ID: <xmqqmrq0hlsi.fsf@gitster.g>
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

Jeff King <peff@peff.net> writes:

> On Sat, Dec 19, 2026 at 02:39:53PM +0900, Junio C Hamano wrote:
>
>> > -	mkdir -p "$TEST_RESULTS_DIR" &&
>> > -	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
>> > -	echo $$ >"$TEST_RESULTS_DIR/pid"
>> > +	test_expect_success "setup" "
>> > +		mkdir -p \"$TEST_RESULTS_DIR\" &&
>> > +		echo $$ >\"$TEST_RESULTS_DIR/expensive.lock\" &&
>> > +		echo $$ >\"$TEST_RESULTS_DIR/pid\"
>> > +	"
>> >  	test_expect_success EXPENSIVE "takes the lock" "true"
>> >  	test_done
>> >  	EOF
>> 
>> This is tricky to read, as we usually strongly discourage enclosing the
>> executable body of test_expect_* blocks inside anything but a pair of
>> single quotes, as the variable expansion has surprising effect.
>> 
>> Because the outer heredoc uses <<-\EOF, nothing is expanded when the
>> subtest script is written.  When the subtest runs, test-lib.sh
>> initializes TEST_RESULTS_DIR first, and then the shell expands
>> $TEST_RESULTS_DIR and $$ while parsing the double-quoted body passed to
>> test_expect_success, preserving the inner quotes via \"...\" when
>> test_eval_() later evaluates it.  That matches the quoting pattern used
>> by the neighboring expensive-lock-dead and expensive-lock-exit subtests.
>
> If TEST_RESULTS_DIR has any metachars in it, that can cause a problem.

Ahh, of couse you're right.  That is exactly the "surprising effect" we
need to watch out for ;-).

And the here-doc feature you added to test_expect_* helpers shines in
these cases where it is awkward to use single quotes.

Thanks for correcting.
