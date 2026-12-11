Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978420;
	b=r3K5BHaajQE9vuEnnfEFN1ZT7BPrtB8lSB/eG3AzdJ3L7sYdWSccYjcN/VWXyYVvmJe/
	 WyLrMxGkvrhmnwb8zqCKOMgyqOxZL7NXX237Q742BVReHYMXcwgTRCfc4w9I8Vmiwfr8p
	 Y9h4XtpHPtLDTteMqmhCaghD4xFdI0trpNeb1gDoXmyNXSaNSMnV1NyHjL0mrm39NljUi
	 2y4Rqq/XTONJSiyxo8YI5GDD1ppNEWRR35GAUz0jvdv+tvyqFgEOx10TtfykHPCKqlEQz
	 MFHUNzhgqaV6sqY7Jp3aTK8hjwKW/X7mujw14Sree5KC1tAdaghI0/xu5oGZ04yIwZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978420;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=y5FafK5Aps3dvuwdR4e3nYpGtWFrBwcYPUv4xPpBrKM=;
	b=DcuDg1yKNQpVEYBmyjvDGhXOlMO1pEwjaF880VSygSKGOqtH69NODlit5Mm5LNF1rlG2
	 adq5PZWNjY5FXmP1gjHEjm3tznOB4r5viU+dNwu1+Qa+iYMMOf8ELSMvbZL/aFmNp7+42
	 j5NuEyGfqKZWMn3gg99NIMZxDZr41X+ebuiD1E3dxEIQFRUGgTDV84q8zzBdAMVM9ZTH8
	 gKc//bQQU2maOzgNcnsi2JNAieWG6l97Q3zgJy6YMjdXtBEY0DhNMsa8xIPX3QN74Qmax
	 rOE2ucRCD9a5D/FGvJL8jd7r2lJzQci0gDdhngTm3LAG6GhajR/1pg3ujOSFRRQiywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="YPP/uUa4";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KcC9YT95;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3EE606A6B1
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3EE606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=YPP/uUa4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KcC9YT95
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id AEBD314001DF
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:40:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 03:40:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796978415;
	 x=1797064815; bh=y5FafK5Aps3dvuwdR4e3nYpGtWFrBwcYPUv4xPpBrKM=; b=
	YPP/uUa4lDxJ+UHh/leDfRrqdNUgSQ6Ukf5fusFAiiVL/aRBt30h9CPjFhCxYxy5
	0+/3XE973hIeEHsVXkhhZOurbjKgaN3qLpCaqq/3Prl63h9DyQgBbx19C+Va5sKI
	W4gorNFqqd3ijqqa/R9AY/lXrBiwWzdIDRqtDsaT3PAEPjLMX1gmgh3q9R44x99e
	XC3/rD8QNAMrq7s2oRMT97esUo6jqOmsXjeMjEZiRWIdyNojrDNnehN7qQwl2gZ+
	mzBTq4g4y3Yl3ivub80LPUkNKgcWapQiXfswII1gw7ZBUzVQh73Wy/v1JrV3zxsU
	vbbQ+IUF7t3uTDbXoIIYSQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796978415; x=
	1797064815; bh=y5FafK5Aps3dvuwdR4e3nYpGtWFrBwcYPUv4xPpBrKM=; b=K
	cC9YT950+0haMKx3kr29nl0Ash3BPZpZXMGm310HRZEXHNt7Kk1BhcSb/BtUWl9i
	MANFhmLPmZy6ZUxyaOOo8ZHlX7RD/R5xo3+ZirrCfVLUzNNrVoA3+DvSN0W42q7x
	7jB20HQaLT5Fp4sdEMgkIzhyX0zwZxtywaufHcCX69SuI6qbI90T7uBT9PEIvx9L
	SN625iUQwbegvPiqKZYanjgNj00+JCqXZ06K1t89bXCjpK14smM+ziQz6K646zbJ
	VnjBKP3Q4pF+yXMXXLhJseoZqXIBxdyDbvYwmdYtpGYwadTuVRIzFW0AYakMVwFR
	EFsSpoWlDG9HHSuPeBLeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796978415; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:qwtucbjH2pDyDLRXY0jeIOZmkzGgu3dbOjUyQ9nHRaza+g2
	SNj4XwVx3g3sDjdadNbLKuSVzMtvWumKYjYr4Ztq9Zm/2MEaaN1Mtizrx0AX14ZN
	ukk3q/g43A20Qm7g5F5zD3WJZhagSXx72PZrBlsoFEQWdce1+1PAhK+glJ4g4Ers
	jfxsvKoc3qTMthse+RXBclRqntlvCKepO+pc8ymMwRMgi7K7OI9U+hcfrf0QaGQK
	vuE84iMBIW5dbCK2TydtZHiKfT0/HyYHLpWm3tGFz4xfKE/wrLrGZvZWWNCAP6T0
	ePBU36I7bC/DowX79TB6w3WRbndArGmOB7H+gng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Bd1mARNBhRVpUvf6oq3l56PHYSoPcISChfU8zAIm1tM=:bZ3U4VClanLaf1TKZm8o3qESr5eWNQkrXLHJ8RV7Q2c=;
X-ME-Sender: <xms:77Yba1ros2vtjg08GxgZDZDlURahrAmEQ5aJJV4wNXridylcnz__jw>
    <xme:77Yba_HBJG8nFjJZ_xah3FsijxgIWnsZCnSLdUNfsbwMKJFgmhorZb1AEzMufIaWu
    7VAYmkaP2YQaookN6Q3rKc8iSDN8bZGQFf6V6RukmS-4ZwKZaczJ96P>
X-ME-Received: <xmr:77Yba_khj1Wb8cgAXrIKGwprC_e9psg5RvkeJovIPSHE6g8T4RvYKQ>
X-ME-Proxy-Cause: dmFkZTGHe0k9aaLnaK8ojGnOe3aLsJN7Bc7mF03n1FZOtjnQaH+YFLF8T8WIYd75MRIHkt
    r17U9gQhjuqufhvWo7KhpQk+WXl7CdLqu74IV6jxvovyUvFU4EqnFHfH1pR0dg3LHoTy7P
    MWgz1vLpO4QxIEXU/CR9C8fmtw7CQ0Dfn7qqxDos4dspQKc1AM475cny4k1w9IRLS/z2kj
    Aey+GZyvtyCTPs4j924oBl97FhGymotIrarGhu3rUURhyV2J1LPQ4yEX84UjTm0nsNY8xt
    GEudjP7A+B+qA36SRHNcK+tPkN2prUQnoxx0mBjXpv4zvnAWh8N4FdAOzQMTui+IfJ8KHH
    WQJqHaNsdAxG7s31tt7Gi9eXyA+d/xA+1uXvzku+8jH0qilXNyoDyOnVdgUJvpl5p2yTIB
    g+vFli5iH1rc3WQGI6T4jE4baZDocChK3O/9x9GzHiDpQCNNpgpnxbR6v0nVUadDBweRXM
    oWnr+2LEVeJs1j7vBYL7IWog8lxbxjGYI0SkiJwAj7WDK24hdz48CwsSLDmUG7NLqNIMgy
    7q/vjG+m/yeJ+irkYeaCnlgTIlzV3/VCIoWIU3jrZIzhhTAAaVAUGNI710KP3nKVXYfPIz
    WFgjJWKnu9ror8xlyXNaA2Dd2UMwG3ngNZuYvpvi447aULAMwT6AZRq6ETXQ
X-ME-Proxy: <xmx:77Yba6mwzS7MTZ86oImGeFZWJn23DKERTawuDvYTNLU3e9Kdcx3W0w>
    <xmx:77Yba4uJeY7azYgpKVs9rJoMM1wieKOofq5y-LiQY4bexPMy_GjBsQ>
    <xmx:77Yba1nzBzwxZ8IJ2xwDCAa0-apTJUX7obzwXHxThxThui6ynk81fQ>
    <xmx:77Yba7uc46VXMpKVGr_y1I1QzEf8s5UwqRbYnAzOxlAl2uBA5wNY7A>
    <xmx:77Yba3HjjJujDn1FFyNU8zP3yWojgfk0LeWVEoPFPor_zm7P3lU9EcnZ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 03:40:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id dc29e370 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 08:40:13 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:40:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Andrei =?utf-8?B?yJhvdmE=?= <andreisva2023@gmail.com>
Cc: gitster@pobox.com, git@vger.kernel.org
Subject: Re: [PATCH v2] builtin/clone: fix --revision when remote / local
 hash algos differ
Message-ID: <axu26UJRYRwgN9IG@pks.im>
References: <87mrr486sg.fsf@gmail.com>
 <87a4n3ufqw.fsf@gmail.com>
 <axfMjt95yQ6TIblO@pks.im>
 <87mrqcguli.fsf@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87mrqcguli.fsf@gmail.com>

On Fri, Dec 11, 2026 at 12:11:21AM -0700, Andrei Șova wrote:
> Hi Patrick! Sorry for the somewhat tardy reply, it is currently exam
> season so I might be slow to answer as I prepare for my finals.

No worries :) I very much prefer authors taking their time to think and
reply rather than the recent trend of letting the AI think for them and
churning out a new reply as fast as possible.

> >> Under protocol v2, "git clone --revision" fails with "fatal: Remote
> >> revision ... not found in upstream origin" when it is passed a valid
> >> commit hash with an algorithm that does not match the default
> >> algorithm (under protocol v1, this error message is: "fatal: couldn't
> >> find remote ref ..."). However, the hash points to a valid commit object
> >> on the remote.
> >
> > What do you mean with "default algorithm" in this case? Do you our
> > legacy default of SHA1 or the default configured by the user via e.g.
> > "init.defaultObjectFormat", or something else?
> It is the user's configured default, yes. If the user has SHA256 as
> their defaultObjectformat then --revision with a SHA1 hash will also
> fail just like it does with SHA256 if the user's default is SHA1.

Makes sense.

> >> Delay the initialization of the refspec item until after we have
> >> gathered the remote repository's hash algorithm, so that it parses
> >> correctly under the expected algorithm. Consequently, leave the prefix
> >> list empty when --revision is used to get all the advertised refs.
> >
> > Hmm, that's of course rather unfortunate as it can cause the remote side
> > to enumerate a ton of references that are irrelevant to us. That's not
> > really much of a deal when there's only a handful of refs, but it is
> > expensive when there's millions of those.
> Yea it is quite unfortunate. As I originally did in the v1 patch, we can
> avoid this if we parse the refspec item twice (once in the beginning
> before we know the algo, and once again after we know the algo), though
> that is quite ugly as Junio pointed out, and means that there is a
> period of time where there is a refspec that might not be what we
> expect, and that we might mistake the commit hash for a refname and then
> request some bogus ref prefixes.

Okay. I think we should at least document the tradeoff and the option so
that we could at least revisit the decision in the future, if we ever
see a need to.

> >> diff --git a/builtin/clone.c b/builtin/clone.c
> >> index 4b9929b980..07a4c2db98 100644
> >> --- a/builtin/clone.c
> >> +++ b/builtin/clone.c
> >> @@ -506,7 +507,7 @@ static struct ref *wanted_peer_refs(struct clone_opts *opts,
> >>  	}
> >>  
> >>  	for (size_t i = 0; i < refspec->nr; i++)
> >> -		get_fetch_map(refs, &refspec->items[i], &tail, 0);
> >> +		get_fetch_map(refs, &refspec->items[i], &tail, i == rev_refspec_idx);
> >>  
> >>  	free_one_ref(to_free);
> >
> > It's quite ugly that we're comparing the signed index with the unsigned
> > loop counter. I'd also claim that an unsuspecting reader will have no
> > clue what the new parameter is supposed to do.
> rev_refspec_idx needs some sentinel value so that's why I made it
> signed, though I think it is possible to check for option_rev and make
> the index unsigned, or we can change size_t to a ssize_t.

Hmm. So if I understand correctly, this issue can only happen with
"--revision", right? Is there ever a scenario where there's multiple
refspecs with "--revision"? Because if not, we could also avoid this
call completely and instead call `get_fetch_map(refs, your_rev_refspec,
&tail, 1)` directly. That might make it a bit more obvious what's
happening.

So essentially something like this:

        if (option_rev) {
                if (remote->fetch.nr != 1)
                        BUG("?!");

                /* Explain why we special case this. */
                mapped_refs = get_fetch_map(refs, remote->fetch.items[0], NULL, 1);
        } else {
                mapped_refs = wanted_peer_refs(&opts, refs, &remote->fetch);
        }

Not sure though whether this is workable though.

> >> @@ -1589,7 +1597,7 @@ int cmd_clone(int argc,
> >>  	}
> >>  
> >>  	if (refs)
> >> -		mapped_refs = wanted_peer_refs(&opts, refs, &remote->fetch);
> >> +		mapped_refs = wanted_peer_refs(&opts, refs, &remote->fetch, rev_refspec_idx);
> >>  
> >>  	if (mapped_refs) {
> >>  		/*
> >
> > But that part here still puzzles me -- why do we have to now record the
> > index of the revision refspec item explicitly?
> So that the error message when someone tries to pass in a short commit
> hash is consistent. If we don't set missing_ok to true then
> wanted_peer_refs will error but the actual error should come from
> clone.c so we need to not error in wanted_peer_refs when we pass the
> refspec from the revision. This is a consequence of the fact that now
> the short hash is no longer used to filter through the refs and so
> instead we rely on wanted_peer_refs returning no mapped refs which we
> can then test for.

Okay. I guess this could also be avoided if my above suggestion works.

Thanks!

Patrick
