Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227409;
	b=eovkUaZCl4/nnVGn2rPIdF2xR/c39tZWPBmJKplZEOcoOlfHCUlO93B8/kPPo+Z1m1MH
	 8sqQBgNTTidjybChNW72DwW9RBAAg9k6lXe23FrlSpGl15eoyyOfVe9hH+QpDSO8n+9Ao
	 ygsemnWk1iQoChQXmScSsJb5Im8IXlFO/leEB4vn0jHvl6qKOMxS7wsQlOyxbX4J99bTH
	 spIhotseBYVP9bvpA/XMD9ExgoP5/ynmnq61wviOhiFsNRh+DMvGTZ7dpHf8mR1p+3bPh
	 ATS8GOaVT4L0jmov4QTure4z0C6a0Fh8HMAYVmmVwKP+H+6ZsbGyiObn4cJ1yOG44pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227409;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=fkETSPO2ObiZFliaI0y2HGiZpqu75RzUYN6tcwh6UtM=;
	b=D7HYnD0b3jTrL6LVarjJBW8K739I72KXseQs+FMg8NIb6rsQv1LGFIeAk4CPQ3c6nSTt
	 5wVku23JNU/dFhgH/kCpsOtBaRoL0LSC+EmCrYDHWt4NxNJe9R/2+WnAWaMb98iRl26Xa
	 lV61LVslTxqKnua/sHzqJvf5PtBN+wt9w5NNfzmg8OQsj+Vnqj7LQM3l2b72K12GlRpYr
	 hJ5C09zjrRi9bdJjOkmXl+mMRsdIQUApM61kGmqGR+m95fJ6fL6ZvO/rSzcW9cBEkrIxM
	 bHD1fPaua1fCWVwKX+u78u24aPsN7t+KASBtPMXc60/SEG2qFuy+v92ELcHf/ejWb2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G96PO6IZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qhRCkTHB;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAAF606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G96PO6IZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qhRCkTHB
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3E9BD7A00B0
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 00:50:08 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 00:50:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797227407; x=1797313807; bh=fkETSPO2Ob
	iZFliaI0y2HGiZpqu75RzUYN6tcwh6UtM=; b=G96PO6IZGAvJkc+6bDhlQAm5TF
	fJ1jTrgFHQOfUCmvVD3t0IPnBdVV1aigaGh2TNVVRVKomygl8hwYXvRTxN28HMOz
	E+jw3OXqFvhX3pJ7eQhSSBONaDN+nPKndgtJ3lnO5anmpZdLAHs2jEGtZuIPFTcK
	/Uf3hIcspfXzKteG+EcDocVjcAM5pPxNbzGKEZmiDynTpJBtJT2yxLp3KGrQkHMu
	ck+kyxefGPte9+wXJT5kIQnPX5tlIt48OiVvIjARxJMqE7U03xJCLzkV11t2hCtL
	sH4NWmkRj5L+u7O8xM6ZQRkmvjt0CLgzl4hslPVGwzlGr9zFQrLzYPKpWYwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797227407; x=1797313807; bh=fkETSPO2ObiZFliaI0y2HGiZpqu75RzUYN6
	tcwh6UtM=; b=qhRCkTHB39BfzRw6XhR1sUiNql3zZfTUI6oQCKJRw1MNtxXVskS
	guWST6aY4mYc0ZxUK290WABKDvKQk2bYqGtPtJLxqzDk9zppoaEdAeQRpzknDcIs
	GSIu2g/CKUsNqMXLIC6iuDckoR0/7koEUYltivuG6aT51SAAdpONogbYdba/pd2C
	uis5gV1+yrfQkz6hNzjF+x7UUPpXPzlz5+47wsk9vOAyt+Vi46mzayFLGFDtAi8h
	1HZFKt2Imvh49WQd9kXdLC0mjITXYRjH4SZGo/T7JSxFMcA2XiutjZOstWLk8F33
	2Z3xl7CabqAdjEcxY5NCNjRMQsXzKgDnrjQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797227407; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:IxahYxl+Z09twbEPAJzm5YFywxhIrdfrCHfoJ4YYBxCCsUN
	0u9zq0fE4BVCx6nZCCUPJHigBp/XttGtWXpoM6zG64/kuOESpaX9XTcyyiQy5Tt1
	ZDLkMUIsdLKyPfEedwP5YVbDJsPkC9ytqu44VsgasJi94wom00NnRGTvrZnz/Tbs
	fMLKcwHZR7ffsZOhYKAD24KC6xYedYsHzuNtvUT4qUbRAQpMsQVCh+/OvlU0VIQt
	RzjEL5STrlaulErECMxRvD9Y6eifjMdMJhQoumaoJ2Zn/d4Ks9XNIIyxVRBX5341
	nNUzEfTfrIDCy4aAAMauGPMyu31EhYgntTbIjvA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:SG3yamOd6fRZ5XS07w6Djbj5k2JCNbgGF/gXr8sVaJ4=:Cm1wevN0wXrpB30+8T7ZGDCUbOijArcqa8ydeCTJds4=;
X-ME-Sender: <xms:j4Mfa5iEU92cYEhKH0zVcEofnxAwyqP4zNVHDOMit2q3RoIUsPhqEQ>
    <xme:j4Mfa07r_Gx2LfdCLzFnI4dL66pDPp8Pi0f72RbTcoH8toux-U2uQ7GdFETXwmdyJ
    uvuhMk9zpfYCmgoxUeejn1C3kZ-e8QraRsqFEi1Wif_QbRivVlUPV0>
X-ME-Received: <xmr:j4MfaxbXEtbp0xIfvKktck4To6EWd1QHGXc4bWNG1cEUCoQEE7RXNuEBYtsjOuiIFRpqTFMNCCT44g26uluZtMtHOgWj0VJPSg>
X-ME-Proxy-Cause: dmFkZTFLgy/QpG/RzULCTM8bd2l1RmhmkEuKrMZGJUVkVcuoGMRiysfG+/wGObr44TRr0B
    0RFdOj+xHba52Ct7Ry0afftnydBf4PTQCWsfHSW0J6k2w53Mevj0i9Rcs7w6l0Aaa/tN89
    PHihfdavU2Ipkp04DiT4e+ctlBzLwIcAhzgiNCMVAC1GM0q54imUhfDbuVwQYo7iVxYlo6
    b4hieeA8cugcViUYuwf8c3Z9n1touhJTpP1jq/QP8Zm2BSOS3/6FHO9ZbFcw6clHBunAhR
    1BV+qYJCuIK5tVAcj4HZ2Vyl/+muzPRC+KaXIBu0HOy4IhuqCzkP19e4CX1GDe8+WFvajf
    pWbqjXqY2+BAEiR5RFLi/FtXBM0+R9V+Eg3AJqOw6NhodAXvgMfwNeMaEXjX1UEnQ1qspe
    sKPwAFNUsyhY4sNZyglcwa5NowpbAQ3/JGPaiFUpv9T9xLnEChBIq9fqb8G0rjdX3S+7zq
    N0g3Fu8cP7To2W73X77L+Hc0W6rwm67WwoVbpf2CurgxuAaKZp5Z5DqNLyVmjJkYI28TCf
    GLPYc78ClKe/QcWzYWIZMpXHATB5tcWYRI5ZwOZMPtsEIDH9X33n+Z2ObGciWvspR1hy10
    mEUW1dhnk7/m7k1TV7hXJAyOFpzd7ebkV8xfVlaAmR2x3Hg1YI5w1MYMkn5A
X-ME-Proxy: <xmx:j4Mfa56CLPVpHxEt8Zfq10AA6v69fWwIoB_X5wuoX581q0jeUAByJg>
    <xmx:j4Mfa0BOCwTOQvDjORjDkPt3GHOKMpkSR2Je9QwfZvh_93AgUrmUAA>
    <xmx:j4Mfa_cqGoi-AXP6BK23eIXjh8AQrKMAxBR7PzDVDLX7bPwUuCYNRA>
    <xmx:j4MfazJ9q5lP-jZtB21HhGblKld9n8kqj3hOqiBE9Ax4JdAh01RsPQ>
    <xmx:j4Mfa-T3m0lqJ-I7pXdm7TRbfspltKmFLlRbao9wWfopc-WPcUxnYnG6>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 00:50:07 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matthew John Cheetham via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>,
  Matthew John Cheetham <mjcheetham@outlook.com>
Subject: Re: [PATCH/RFC 0/3] safe.host: limit the hosts Git connects to
In-Reply-To: <pull.2329.git.1796901180.gitgitgadget@gmail.com> (Matthew John
	Cheetham via GitGitGadget's message of "Thu, 10 Dec 2026 11:12:57
	+0000")
References: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 14:50:06 +0900
Message-ID: <xmqqzeu8e7ht.fsf@gitster.g>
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

"Matthew John Cheetham via GitGitGadget" <gitgitgadget@gmail.com>
writes:

> Git gives users a fair amount of control over how it talks to remotes
> (protocol.allow [1]), but none over where. Once a protocol such as HTTPS or
> SSH is allowed, a remote URL can point Git at any host, whether it was typed
> by the user, recorded in .gitmodules, rewritten by url.<base>.insteadOf, or
> reached by following an HTTP redirect or an http-alternates entry.
>
> A major motivation is that many attacks on Git clients depend on the victim
> connecting to a remote the attacker controls, whether to serve a malicious
> repository or to exploit a bug in how the client handles the server's
> responses. Usually that is within the user's control; they choose what to
> clone or fetch, and can inspect a URL before using it. Recursive submodule
> clones take that choice away, as Git fetches from whatever URLs the
> superproject's .gitmodules lists, and then from those listed by each
> submodule in turn, before the user has had any chance to look at them.

So this is primarily about recursive submodule cloning, in other words,
the only source of attack vector is .gitmodules?  I just want to
understand the scope and focus of the hardening being proposed here, as
the above write-up feels somewhat nebulous.

For example, you mentioned url.<base>.insteadOf in the first paragraph
but as far as I can tell, there is no way for you to be using an
arbitrary value that is attacker controlled.  The value of the variable
can only come from ~/.gitconfig, /etc/git/config, or .git/config, and if
a third party can write an arbitrary setting to any of these files, you
are already lost.  It is outside our security boundary.

I actually was hoping that the contents of .gitmodules are used only
after the user has vetted them.  Perhaps a configuration variable that
forbids use of '--recurse-submodules' would be the most secure thing to
have (halfway kidding)?

> This series adds a multi-valued safe.host setting, modelled on
> safe.directory [5], that lists the hosts Git is allowed to connect to:
>
> [safe]
>     host = github.com
>     host = gitlab.com
>     host = https://*.visualstudio.com
>     host = dev.azure.com
>     host = http://corp-scm-server:8080

Well, in the presence of these hosting sites that house a random
collection of repositories, it must have been fairly clear to you
immediately after you wrote the above that safe.host is way too coarse.
If we were to add some URL-based whitelist, it has to be something that
allows you to specify only a subset of URLs on a host.  I may trust
https://github.com/gitster/ and https://github.com/dscho/git, but
trusting https://github.com/dscho/ may already be too broad---I do not
control what activities other than Git he will engage in.

Also, shouldn't this be per project?  That is, I may trust this set of
URLs to be used to draw submodules from for project A but not the same
set for project B.  Or is it going too fine-grained?


> Open questions
> ==============
>
>  1. Is this something Git itself should do, given that network-level
>     controls exist? I think the cases above, recursive submodule clones in
>     particular, make it worthwhile, but I'd like to hear other views.

Yeah, unless you forbid recursive submodule cloning, you'd need some
form of safelist before the user initiates the recursive clone.

>  2. Naming: safe.host is singular, like safe.directory, because each entry
>     names one host. Would safe.hosts read better, or something else
>     entirely, e.g. safe.url, given that entries can include a scheme and
>     port (though not a path)?

As I said, host, unless you are trying to control a set of internal
hosts in corporate environment, is too coarse a unit to control, I would
think.

But this is about naming.  On the command line, when listing things that
are allowed with one-option-per-thing (in the following example, a THING
is a URL pattern), we might say

    $ git clone --recurse-submodules \
	--allow-submodule-URL=https://github.com/git/\* \
	--allow-submodule-URL=https://gitlab.com/git/\* \
	https://github.com/git/new-project

and singular would fit there much nicer than plural, as plurality comes
from actually having more than one such command line option.  As we tend
to take the corresponding command line option name into account when
naming a configuration variable, I would imagine they would be

    [allow]
	submoduleURL = https://github.com/git/*
	submoduleURL = https://gitlab.com/git/*

or perhaps

    [submodule]
	allowURL = https://github.com/git/*
	allowURL = https://gitlab.com/git/*
	denyURL  = https://github.com/git/git/

and are represented as singular, multi-valued variables.
