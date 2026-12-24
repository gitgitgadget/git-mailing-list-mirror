Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090102;
	b=H83Zm4Z8f7D50KfeNNpNjHPNb9jaG+QnHIlP37jbTsCD+u1+9G23BhmbPbX0oesDCvnG
	 MSFUOJO8E8yJqqhhi8GaBjEjo0bzG2ptGK6TjqszDeHIJQbffJPBB1DSDROXdfJJB8KNF
	 fo6N8t4+s0S7OPMwLkGcdn/luJ68MiQ58v6iL72Eu5oiMZ5qcNkt+rhgAwpXnvltth2OA
	 A9fjZJwIB5n4Mp075ikhNjJotOYSa5ikOGDWn7PziAZhlfw8RfueXVzPySX0vn7sqCPNE
	 vhJBoE4qijlv91JItf7DR9uVzw9dFD4NSr5qqnvJ2XEvMU2VY1PK8nbPe7t1rCXFNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=29SOwYBytpatX3nGpbWt8O9ShQx0VmZEJQ53hUyl3wQ=;
	b=2uN9OUL9uOpkeG/Pj6TN8YHPMBQFPYNYc5hNFPOfWVLZkaP/z0Uc7JLOX1uJ3k41Vbzr
	 SBQkbLd+zrtIVq9lyYZXFqlmeaHpcg5Ccam3C415iQYXG6LqYNNiecv8XbKUiqG1euiQP
	 ShqrNFznaECAHGMehIEjtSJOwforRWPKdpelPyeAIFkLmTieQssf2K+/5s5tdA3mMmLpd
	 wczY9FGjIpMqk+xOiAmeCiUxA66GE7tmUNDnnJxXTX/QN9VE0SHD4vKw0661U6ToW/SZ3
	 6C0Ww/BEEs74Q85bqg3viMBbDdVQvdwVk1GlBeFrvxvglU6xR2W6zbajOgs3EgRAECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=J4TMZMTV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XK1sarHU;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36680606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 05:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36680606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=J4TMZMTV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XK1sarHU
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7F9927A00CE
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 00:28:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Thu, 24 Dec 2026 00:28:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798090101; x=1798176501; bh=29SOwYBytp
	atX3nGpbWt8O9ShQx0VmZEJQ53hUyl3wQ=; b=J4TMZMTVFliPxZyLxu83XMvk+L
	+Y0kXTmA6NHn/OC3YJmO8JGYmRiG8bnImo8zw7URDNjYEWhZaNT6koclrjWI+Wd4
	fbKMYgxoOBr7ABc8iAapDAEhYa88UvxOhFy5ESNPB6j9Sp1G9mKzt0UW+kgvkgYw
	iw8Crp+VOqyyFBmCldlzCV2dTejTWrEBSNld8t6wl4P2a05Zn/RiZ1DVa4sKi6fv
	c/8vp/w6Sw9r06IvhAGUzaVIIMW9JXTk4Y5TUuEaxeUiXpsw75Qp8tEk1MOplcjH
	UAF7ytI54gv1hyjBiNe2WTkzD+DkU7/CDLtdwnuuuHiVXDTfLvIYlIxvslbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798090101; x=1798176501; bh=29SOwYBytpatX3nGpbWt8O9ShQx0VmZEJQ5
	3hUyl3wQ=; b=XK1sarHUGkOqDSROd8naU1foioAHxuBmOA9AcpSRH44VPazckJ5
	Cg/0RX1J1A6mFDjmT0Ts9mBHfBtrTrTFCklwNq0j0J5Og9pG+xJgatVSiZrGdXk/
	89UHdkPF9CBz3SE26KzFj0Cp1thkYP0vOfPiCckwyPDvSXmv4QzNdBjYq/9F15ML
	SmhCqkhuMYEI+s86ObSXB3ZQmOSlz12KAI5o0iQusW5wVw9IYAlCQZFzUraKzzb+
	u29bGjAKj71aSkx6FZ3BFF8HIY8h1E+mtp70vCJLEqWYiRjURMaV74yQBuBzEBU0
	w3dHujc3LZjUmnHUXAyxPK41QQYVY0M/NPg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798090101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EKGByqivRFMJ/UeUjhUsHfOxP+eCsIjgMoeTTU8rEfgB+ZY
	vLpxofZCy4wBjh+AJFLS8rNmg1ro8Cw575xyG11GftmpPD895EO4yxWeiLyc6Py8
	3pRotNCOsyrlOEIVHPFvXQmPTwX0XhuMQsofMzIyAJea5kNuzx1Ziy+DF5e/jNNR
	POgiZhibj2MC4SB3RycMzf5Hlo0c0CGU82NQTUKbnZcArl5cLLbFBnRr2bwOUx1W
	MlLYiPkzuYl8V3lpP9NDc871ZMrclZFX3cTYDqGFKcQty/UMeZuAaLbDk7VpyQ9K
	0phqqshiv/rrlXr/jiYtMHTr9/sSahmOUGnnanA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:sgKcOaP7TkxqAXgG6Scz/DI9mdVRB3VLMgyDOQBBIIE=:UvTpVCnAeX0oFvWc+Wu1jksZhlrhsSE+6Fdasy5dvew=;
X-ME-Sender: <xms:da0sa5UpZ8oELxe-TS1EjcTBNV3G02z6agoOsS7iBDIvDMubX-3BSg>
    <xme:da0saxCKdhqqOB1r8hI0AJRbf9jl0BJEtu8zIj597YKk6LPzcu7NvJgBBpyzdYG1G
    Igl-ODhK77p2Efm4NsmJy_NJb5-vjrL1eygGoQSCGw2HvbUlrwL-w>
X-ME-Received: <xmr:da0saywxwR_ZHlIW55hWnB8UVjyNOEJRBth4ecnva7GERvIWF4PQw_YgBRwzfQeJ1yRhnDejYQzuI24MUKpYCBuUINvfuE2svQ>
X-ME-Proxy-Cause: dmFkZTEVMy5ujIzmr5JzI8TfCPY8mPExhBB+LqIxJtzkI/ORVSOT+foEOtXdRZHARO9LAt
    Zah1ejBO/sS5xh/vcyCPpMfgLxYwA1gOzngETq40oOvgL3On7pDs0MMgiZc0wmXfBUURed
    V4P9QzGr3ti4ZHdhyK5LLYHfDC4WGY2/BXr/xImE/5vvJwhZCjNqxMA6Q7Xn6Zu/JnUa6/
    JQA4f7u4eqtvDGT+gnWTVe6D3Oh8jtO4zdMaj6F7qabTuvju08StaJBxW6xUpVZZaFBh6r
    yA2gdNy2Esl0mZl059yB6a5b8DwOuBK9coBw2KSS6TGol6eXcb0t3kvbXWvNOpSn6D84D9
    N29/0sM3h20kJzBeoHjEzRxX3q4KwX1MkFRUbXMkWHmanxrNJygvxi7EdLsUgQDrhL/qEU
    vkVxFVZ7fSRPGIX4GuB/oATA9i5Qvj/Y1d6wWkP2AkVI1tvszdE74k55jQDffNAzfefJUp
    mVWWCLh1QiRfSExcoirmGe83MqAbDWLtVtjniMO+3ibKhJvTXjlWb5+liC7mGZVhNhjYF2
    5mcR4jbRP06SXPSibkxIzc5yayV8Jw2Wv547uQ3E9S1brpKW/ldFKYpWn1Kw1PB8A1ypS9
    M3qq+sLCHbA/S699Ia4LRlnSMDvjtAfFgQa/wB9MH/EDOYLty7aeDdhuPLDw
X-ME-Proxy: <xmx:da0sa2D7yXwrYg5ZgPu-qn_2wAOFANazzhctcll4PX8d_rW606B0YQ>
    <xmx:da0sa3bDuQBdrKqe55N4lrtR0YDxQrjJUGpDN-Izybzrtrj3fKzg5w>
    <xmx:da0sa2i-DcSXUs689Koq7DRYi1md2ZNUKIcAHJ_g2wG1GYjMhGckvg>
    <xmx:da0sax6MnvjGWtaAH31CR-RqR2ykFC3ZApi48ROP0i7syW7yXTya1w>
    <xmx:da0sa1BoXzrnLrbG1xafdG1Q1BJqV_KJ6joRVp2xXj57PiiZUFXfOZLJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 00:28:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Senthilnathan <ssenthil1490@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] rev-parse: accept --glob as a separate argument
In-Reply-To: <20261222065551.238819-1-ssenthil1490@gmail.com> (Senthilnathan's
	message of "Tue, 22 Dec 2026 12:25:51 +0530")
References: <20261222065551.238819-1-ssenthil1490@gmail.com>
Date: Thu, 24 Dec 2026 14:28:19 +0900
Message-ID: <xmqqcxqr5jt8.fsf@gitster.g>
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

Senthilnathan <ssenthil1490@gmail.com> writes:

> `git rev-parse --glob=<pattern>` works, but the detached form
> `git rev-parse --glob <pattern>` does not, even though the revision
> machinery used by `git rev-list` and friends accepts both via
> parse_long_opt().  The test suite has recorded this as a known failure
> since 0fc63ec4e (revisions: allow --glob and friends in
> parse_options-enabled commands, 2011-04-21).
>
> Teach rev-parse to consume the next argument as the glob pattern.
> Matching parse_long_opt(), the next argument is used even when it looks
> like an option.
>
> Signed-off-by: Senthilnathan <ssenthil1490@gmail.com>
> ---
>  builtin/rev-parse.c      | 6 ++++++
>  t/t6018-rev-list-glob.sh | 4 ++--
>  2 files changed, 8 insertions(+), 2 deletions(-)

Interesting.  "--glob=<pattern>" first appeared in d08bae7e22 (rev-parse
--glob, 2010-01-20), and back then there weren't many options rev-parse
took that received a value.  Among the ones that did take a value,
--parseopt, --sq-quote, -n, and --default all took their values as a
separate argument; --short and --abbrev-ref took both "--opt=val" and
"--opt val" forms; and --since, --after, --before, --until, and --glob
took only the "--opt=val" form.  In short, it was a mess.

Is "--glob" the only surviving one that does not take both forms?  From
a cursory look, in the past 16 years or so, we seem to have acquired
more options like "--prefix" that take only the detached form like
"--default".  Don't you want to extend them all, or do some of them have
good reasons not to allow taking the other form?


> diff --git a/builtin/rev-parse.c b/builtin/rev-parse.c
> index 25a1e0571..dce24d5fd 100644
> --- a/builtin/rev-parse.c
> +++ b/builtin/rev-parse.c
> @@ -969,6 +969,12 @@ int cmd_rev_parse(int argc,
>  				handle_ref_opt(arg, "refs/tags/");
>  				continue;
>  			}
> +			if (!strcmp(arg, "--glob")) {
> +				if (++i >= argc)
> +					die(_("--glob requires an argument"));
> +				handle_ref_opt(argv[i], NULL);
> +				continue;
> +			}
>  			if (skip_prefix(arg, "--glob=", &arg)) {
>  				handle_ref_opt(arg, NULL);
>  				continue;

There is the opt_with_value() helper that is _almost_ there to allow us
to unify these two if statements, something like

	if (opt_with_value(arg, "--glob", &arg)) {
		if (!arg) {
			if (argc <= ++i)
				die(...);
			arg = argv[i];
		}
		handle_ref_opt(arg, NULL);
		continue;
	}

perhaps?
