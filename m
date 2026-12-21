Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888486;
	b=18m7VImt6VtGUzFwC2Ofb+ZNoExUN5hDPuxaKkXLUCbDyWMVzj32i+9lW/tIJG+Qov41
	 is5Q7JtT7Y7LVCEGRBEjkO8jwKxsWVZary3MpwL/uuo/V2vau91qum2amyPjCAulUbwv5
	 5lbyzzuTPftRcQdMKaTWlIqLzv7YGZQZOraL42WypGrZmvhW0vOmgHhsCGhn3ehZh9jN1
	 onkZ8Z8+40nQYRS0JX8zf2TP24CsQZxQU5lReQH1ly1xtrcmIbUHf6qA0EClcit2dwVZP
	 HG2zTCRRehLb5WPFXOEJraJRNHQ7QZCGL80DCqqU8gsQSQ20xbz+qBKKQ3EmofORXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=c4Cg67OnzfRKwj/lGgk3+bD9dSJ9ZW4n6QNEXWsu3G8=;
	b=fffm4MISu8tUap1uVFQ7aJCZ/Tt0gYPrD5ey+h+wl3b6ImqXgXIYWqXumib+avy0z4IL
	 g5RZAfhbioXL8p5EFOM9jK0JLmMLWhyjKLmACoghukBC6PAWVTTvQlKgSIPZmnGTl0yjd
	 vPU3x9ou0l+8LeOG4usLCf4OhKcNbKfijd/g3CHYPNE/ElhhGLItndip8fS0dapvMg+p1
	 dmeNXgLkHLPHMSVuNn04U1dPb5KqbmQ1wiR4CUXPbOPSPuLtWLlpXvXmYvIrBUKYqNL8t
	 ERN4sq2BewOWZs4U1cuFe0qiQqv2Zr53LkpE9FGqQu5rISiK0bNPZb/B0sJgT4chdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Cu8PcW60;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=u97Od8lu;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85590606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85590606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Cu8PcW60;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=u97Od8lu
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DB5487A00F4
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:28:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 16:28:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797888485; x=1797974885; bh=c4Cg67Onzf
	RKwj/lGgk3+bD9dSJ9ZW4n6QNEXWsu3G8=; b=Cu8PcW608sWaR1i25wNB9JFq9x
	k1P9NISDx8Dkp7pJ+y5V0XtiijAFARusSvqFQLDd/x6UR4wA35U1MhomkF9L4ePG
	z44VMZCr3x/KVdpGPEGIjeeTDWkwhJ+19EvsQYMO4pTU8NVbLOBhah29D+MvMvGO
	dPT3ZHFFm1KFQxXfJa4znraamU5OZGlp1+dj1cI4wpmcuPx8fGxyTNaBh0nuVGOQ
	B9LAuIWYhIHjHl7EJ1jjsBHJSxWZRQNV6xnsmbojA4wulTMlxms1ZYWxML05maSd
	T5DInrzYt4QxPI8TBY6Tr4Op9WlifQBQEw15o4skt3CSJ0PTvlbtPPBejz7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797888485; x=1797974885; bh=c4Cg67OnzfRKwj/lGgk3+bD9dSJ9ZW4n6QN
	EXWsu3G8=; b=u97Od8lu5lM6FmxgurVlO9owlvYeivZWZvTzw25CyvbUHibFhfO
	Bx8Rd8EVNgTxXjb4aWU3iv0ow3gQHI1LLApP2Q8FO0BybTJv4OQNkZUZAltnJRLF
	hK+mcGsokp/3bVUyb94kCxzHZc3Vjw+uY9/XZVSLxA7fNxaCW8PQ2jsx92tcZSBB
	xfH1nz9pRCoC3XqlwKCFkZL7chplk7zQM03zqqocfgCgx8ZKa3LxxdCRisWSLkQP
	KR/cMY730aacYLU+/a6Oozj505Gl5avlHW7hBRhJXykZAxANcV1n5LIO85Z41OVE
	6oDW2g7JvVxXTe2CEByHivw+/1FxhAN4+9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797888485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:O+T9vEEqqJQ4TpbDRYzEwG2gB/98Lrxp3K/kP+yRXNqBwMa
	Ef6XOppz5cBS2MTIha1TfL2qwNp2QanfX2pnLK57rD5erbNe3IGr9CXpDiPIl+ID
	lQfAvtXMUzt0LC/R8Tk45x7UCw6CATrNTEZ7tZcltgqRfCPamXmI+cs/xeoXcmUt
	1vE29yTmZMnfteJHPibgt38riT4pp47QHs6+YrpDkc6I/hgCgroajo+BMKqUJku4
	mWj27z8AO2UVrE/6b/gb9lJdlDnM3nHDdm60KGR8fuAcroNyGTcMdZe+IM++X3kk
	nQggTVYV8hRep4fNLeha23aHOEm7R9Lpdh95Png==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:B0EG+HP4xLAU4ippk7ZPyid82wJBgI8iDnCZbvFMDhI=:OT3qe2Fv2LqfIiyVvGk9q8GCkL5dMsN06mmQP3W41j0=;
X-ME-Sender: <xms:5ZkpaxLlv6Q45agxYY4jJM6HT5bvJMlre9unEj_BhbhRhWPq4pQEXQ>
    <xme:5Zkpaw32i01ZAcz4qB-KUq5DoMZCxSa5MYCQ2-UtUmIORyXurEx9WBjr2ZBplob1Z
    BPpi1sEhjIUvV9eTO3b-aZgw13vZlrfhtoSJuHWMGIYprWfbedzjr4>
X-ME-Received: <xmr:5ZkpazjMZibqmeDgtJyv32QN2bt7I0BEewco0hgELnODKz1EOkU6y1fMlzmgW-MAcaggl7DE1KAUxdgRC2hfUbVOIMze3wVdEQ>
X-ME-Proxy-Cause: dmFkZTGUqMnk5e9DMvR4Rg7O+7eWNklFyOXuenLbyeJxWj/47OWXzwo66yrgVYurxEexzp
    CAcofgt3spQUjmL7cZOth9Xkxc1wSMGNN4DvbM7p0nH7tuMOUJHdq+tTO1d1a5KiJPW4mG
    fat/hOwvVodYPVzAFsi5nC/ieC9eBdRFws+d+MrLWiSmBDTBPuBeGXdx60KYrcJaV7ae4+
    6zBlv2An1+Mg9xMzZ9WqxJe9BXPSCzWF4p+1fefPdMIPrnaTsu9l8Hd5tpuHwKHrieiwOn
    glWVS57sm7vQILT/2UCTHHt9ihupr7f9s336Taf9sZHNpY7sWKkkSxG47A9PSrxbNOXJmC
    p+HHx/Ps00tGppLQH4Y0c3C/fqkiYpq5YDgaZjv3Wk+8QyjMAWQawV4HZWioG31Jim+bml
    kb605B462al5zbKwDzYvqSFMMloJI0uDdgdwnKcXIDS6hZCm9BgolPaZI2zgn5uL02prFE
    f0KmcT5/wztSP/Mm1UaTXpXORLF5y7DXeMhpSW+5myXIH7rytbotUBgLOs3nVvbJyWkNut
    QPzGOz4HxhqqTs33AtLAfr4iik53wfWXgaia2FoJKMNXIJEFZbJ9f1HRVyMWd260T/vb+Z
    jI2e5Cp3r1UCqDUvTtOJTm09JysY8FeWQS13mQjWyTPFoxnbWysT7iu/f/+w
X-ME-Proxy: <xmx:5Zkpa5WzzGzyIuMXh4HNoGsx4dZucuW1xLGoXd7JLgfzymDPetwnvg>
    <xmx:5Zkpa6UjUma6ooY6TB_BHVGyBhw9B6BGsk71dGEI4ssr48e9JdeWzg>
    <xmx:5ZkpaxiKS978n8DdKW2gxPD-gzcsdiQfvhq9XKGbqJAtJT4NC7usVA>
    <xmx:5Zkpa9bSY7AFKdzeBPwuprjhPw_EE4iRHqGAVkqa4ACcxcK0kupKlA>
    <xmx:5Zkpa2K6sayJHtzyR2Smi4E8BzdPYaEk5HUAr4G6hk_MGxCa4EZp920o>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 16:28:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Tyler Cipriani <tyler@tylercipriani.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Michael Montalbo
 <mmontalbo@gmail.com>,  Eric Sunshine <sunshine@sunshineco.com>
Subject: Re: [PATCH 3/4] t/greplint: move parsing and token check to library
In-Reply-To: <20261025063508.3026136-4-tyler@tylercipriani.com> (Tyler
	Cipriani's message of "Sun, 25 Oct 2026 00:35:07 -0600")
References: <xmqqjynueq81.fsf@gitster.g>
	<20261025063508.3026136-1-tyler@tylercipriani.com>
	<20261025063508.3026136-4-tyler@tylercipriani.com>
Date: Tue, 22 Dec 2026 06:28:03 +0900
Message-ID: <xmqqsdzq8gt8.fsf@gitster.g>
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

Tyler Cipriani <tyler@tylercipriani.com> writes:

> Move greplint.pl's parsing and token check work to a library. Modify the
> greplint.pl to use the library. Break out actual checks into
> check_tokens() sub.
>
> In preparation to combine the work of chainlint and greplint into a
> single parser invocation.

The commit log reads a bit telegraphic and mostly narrates the diff
instead of stating why check_tokens() needs to be separated and that
standalone greplint.pl preserves its existing behavior.  Perhaps
something like the following would be clearer.

    t/greplint.pl currently owns both the ScriptParser subclass that
    drives test-body extraction and the token-stream checks for bare
    'grep' and '! test_grep'.  As a result, other tools such as
    chainlint.pl cannot run greplint's checks on tokens they have
    already parsed.

    Extract GrepLintParser and its helpers into t/lib-greplint.pl, and
    factor the token-stream check into GrepLintParser::check_tokens()
    returning a list of formatted error strings.  Keep t/greplint.pl as
    a thin CLI wrapper around the library so standalone runs preserve
    their existing behavior.

>
> Signed-off-by: Tyler Cipriani <tyler@tylercipriani.com>
>
> @@ -263,5 +22,7 @@ package main;
>  	$parser->{file} = $file;
>  	$parser->{raw_lines} = \@raw_lines;
>  	$parser->parse();
> +	print "$_\n" for @{$parser->{output}};
> +	$exit_code ||= $parser->{nerrs} > 0;
>  }
>  exit $exit_code;

check_tokens() returns error strings without a trailing newline, so
printing "$_\n" works as expected for lint errors.

ShellParser::expect() however also pushes "?!ERR?!" parse diagnostics
onto $self->{output}, and those strings already end with "\n".

Earlier greplint.pl ignored $parser->{output}, but now a syntax error in
a script will print that "?!ERR?!" line with an extra blank line, which
may look ugly.

Otherwise the split into t/lib-greplint.pl looks clean.
