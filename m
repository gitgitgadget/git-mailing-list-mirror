Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226297;
	b=DIuFrOUcmQyxjFEY4vZzo7nEpMAquXDv5i5Cu/tEWGSBgMyQp6YGZTla1YY1G1Ydkapa
	 N8nM8USuuTToHMxDt7MzzvGLGVhXcheRmmSTNAclbhWgPH8eAigRvQ50Iy+vrZ4CTXEj1
	 nrHoNmyr42gwDRRyDNYgaOSX5E4aGwmxN2Eo5Fsj+bJb/QtTFJOyq2HHW/SGYBB7fYDE3
	 Gqs9NzeQvCvplZcVeJ08eHoXcMILGCIZocQDGl7kxwgRI3+aP2rqPUqM5Fz3y6xXR0faz
	 EZ2sCUFk8MrezovbdVxa4GrZdrsS8QB3bd9NLWqP7FVNb8ZZZcQPKpJ9NtavMk5qNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226297;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=pev+B1iQBUSW1TFGrD8YXLN3UeeTA6Fo/Sp7BdA1ZbI=;
	b=5WDwWzipIo0h6OgjAYgTLX79hGZIzn8HQmsuK2kT6UMO1MGEtPA/E+do+U9T0b3wfRBY
	 4n0CZaEY5Y2CLjkU/LN69tLwaUfE8f7r4KTNIQcg1NdcDi4hOcOQWp8qCv/4RkmbP8JQ7
	 cceTtR9nODIGvjBobUIZRtBQhETNwIyH8VgPElHXXh3vOwEtv2tBj1VjltzuJBRA31Ja3
	 /yN5z9rLnbYiN+yuIga5/P4NHPPefVL6aQ/ffFwT9ktWwLc9HWEUi3oxdp01Z57Hsb0yv
	 84YbCxMdaL3SO17kh6rYlr+EP61BauwVUoNcsdYQqoujZ/YGokHO2S+iK/D+zrJuFTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ElKw0izk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Umf8Y/EA";
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CA7606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ElKw0izk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Umf8Y/EA
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 658621D0006D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 00:31:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 00:31:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797226295; x=1797312695; bh=pev+B1iQBU
	SW1TFGrD8YXLN3UeeTA6Fo/Sp7BdA1ZbI=; b=ElKw0izk3Wj5gGZm7a7gvBugcb
	o4noVythmO91wGW2QmC6D/1uVRHX02tQIqQA1UwgCz01wn54nrhWH1mJfhvOh+kB
	zzxsZHB9uW98FydG6BZD65fc37CIYjcu4njxLd3lSv1+ROxXAegsO0TunFErEeC4
	s9J/+267OeC7/zC9ksSKxav4mAtSvCu9GaTjwyUmaUd+C3FouiMvDW8K8A/jZm4K
	3j34m805dDF8BuksfgzTo4FCGQoLZMOJ+Kh+Si60+rdpZ7JyjowWvjvciCIS0Dda
	YmUpXTAOIMQjBuwV1tq51pHWQj4Dz309CRv/RKxbFb//uQl/VLmehgt8tZfQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797226295; x=1797312695; bh=pev+B1iQBUSW1TFGrD8YXLN3UeeTA6Fo/Sp
	7BdA1ZbI=; b=Umf8Y/EAw5CDm1fSmjR3JOHlb8SkTQIrArX5QKr90Xym68COuHp
	yqbTFxnxjmAadKa0X0ojHVyQMX9XzNwe6QmwkxIeLm+c2b/HuMVCsMCqx4H/Fttk
	MEFHNGOt32csKuMbwT+p0WQ6qeZUd+Oqsv6TfJxEPHySZC97Yb1t6cHp0C1DcbNK
	iXq2nZeMdMTvF8Vw7DzqiuwdlU8U4cNF722qHSI/SMVFeA+bkF5YThnwqdFnNnrq
	xEV6pFdfKbCkkomRsAFU9dKv3ZZQ7srw7o5gOvFFEbH13CFG3Ltiozuc+KC6l061
	rQsz+GARL3OUTEWSBBfdC54c6hRrP8mU5jA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797226295; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OeWf31Z/ksjdMuilEqmXq8U4db7J3/gChnQhOTXgyNlRsMJ
	7gCh20MQpAv+Ls/VnP9K7td4gSVBzn0wLQRLjwqq74dF14whZyB8L38Yz0xwvMu2
	UVk6Y+EQ/3F5PJ3vO45TRReiwA4rIHm1lqhHV38TDTYet1GNWEtX4qbcWkMMIsra
	25Hzsi14H69Z3xzKZUvm+kkClf/6S5IpLgJSZQyxeEJytsmY3ZSnJtaxUZ824rom
	t0RIlfdmsTrHWjUuJX+C8MGQC1SgnSnYGp/A81JNFiidnyb11D99o6Tc+G0Oy0c+
	a61iTL0/3/32I55MBLXNbPn9HVsGTiNK3FchHQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:BAH5PASirktqdAkNgelwpM+cvHNjc+Yr0iFYTsyoxGE=:GyUPH1wkIXziXto+yRls/7wF8TBYK/V80INR7Z/Xo6c=;
X-ME-Sender: <xms:Nn8fa6qpy2N1Ht6zALvfHXRZgbDpsbC1QrwxZ7iFsqrwZlRmaNyRHw>
    <xme:Nn8fa8U6T0QYYv52wxQ6BU3EL6TAaXHe9e7YS7kOY0Ptxv2W3DCxYnK7Es0WlWpbl
    oP-UkT35YCk9IJ3wX4eMBFFIAxc8dvLsvEnFgHEbSLWI-jRJngpJw>
X-ME-Received: <xmr:Nn8fa5Be6JB0W1yuNjpud8PX5Rlm9rIVyyfs1kvVuWj8N5ZYf0Eca6h7AXDAsA-YiJpkQkskPqoeWdstI2RofLwPs1_D1Vy-sw>
X-ME-Proxy-Cause: dmFkZTFuIet1tuFNpPuIWuDPj88v0MV4kn5lWdhB39PcNbCASDeNCIq9VLT2EnxX/PvhcG
    pgQIH+ctHETuu9QXV+3UDDMJvW9Uw/jePNATRmQgMVmN7d+yRO/8gJyaY9LayqiAlmK/NF
    B5cvLSMvp6oFR/mxwHMtebKR34ShDcgMuCUtRwZVWFJHnNVrPhv/fRaTi5NsdPhwJyfyY3
    4dpSrGn+2Kc/Et6HPyMxYSK59NF3SzwBie6/Zolwh+RVH08+rwlJIhbvn1GesxWs/0Jinq
    kbXiSN4zgXamBWchoFhEh27F3SATSopjzdjXQ/bjYYrN0VpwIBjfoq6u0CC3TpAKfm3bY6
    Lytw3uDIjDtqefGsJ6/Jfn0FZCO59JfDhkJSQzzaVa6S4vawuL4kOXrE81XQy3VUUxbCIz
    blZFiMRQXStFe+a563Y0u99z92RkeAPqunmNrl8o/uyzEjsn5lcISspI9RjXNg/FxW0nTl
    1ZK5KGcNcOpgaOmOLKtai4az8LlVfQr6x2VQYbewOPjInkrrRo8/HWFlmgcsdh3QdFq3ZU
    lz0gw33F5+dSv+KM8r3+Xn0Cs20GhqlY5u+uLd4/ikT3d+rrunlE081URintO9mw1sjMFH
    qXCgHSMHuVjJZkqvS8Oj1O8kZvyPalnaqeccp14jE2csw3dbq/HqghfW+Oww
X-ME-Proxy: <xmx:Nn8faw0Tk2jkzjgvvxEJ8B2umAFmK2U6xndUtOWgTFh0l-EXfhxlLA>
    <xmx:Nn8fa72ZLuYg2o15CE0Op-s6L6TNK4BFaRi0xi8TViMYIUG_sVmX3Q>
    <xmx:Nn8fa1BiYw_pHewfJksQt1vC87I85_HHYxBRc0KShLWopC0g2xG_vQ>
    <xmx:Nn8fa64ybeeBUcTowJ6Ek__vQbE4Y8klSTqF1_JYWdiBMZWQO_F9bg>
    <xmx:N38fa9wrzVIpz8fWWjYlMFrjD5Ped3_nHXzaEkMLd488BsX6cvwbWe3e>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 00:31:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: jim <jim.carreer@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>,
  Mantas =?utf-8?Q?Mikul=C4=97nas?= <grawity@gmail.com>,  Thomas Bachem
 <mail@thomasbachem.com>
Subject: Re: [PATCH] sideband: sanitize split lines as a whole
In-Reply-To: <20261213120151.202114-1-jim.carreer@gmail.com> (jim's message of
	"Sun, 13 Dec 2026 07:01:49 -0500")
References: <20261213120151.202114-1-jim.carreer@gmail.com>
Date: Mon, 14 Dec 2026 14:31:33 +0900
Message-ID: <xmqq5wwwfmx6.fsf@gitster.g>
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

jim <jim.carreer@gmail.com> writes:

Fiist things first.  Please read Documentation/SubmittingPatches,
especially the part about [[dco]] and [[real-name]] and then answer.
Do you want to record "Jim Carreer" as the author name and sign the
patch off under the name?

> The sender of sideband messages cuts its output into packets without
> regard for their content; receive-pack, for instance, relays hook
> output in 128-byte reads. demultiplex_sideband() sanitizes each packet
> on its own, so an ANSI color sequence that straddles a packet boundary
> is not recognized: the ESC at the end of the first packet is shown as
> "^[", and the rest of the sequence as plain text.
>
> The start of a line that is not yet terminated is already held back in
> "scratch" until the rest of the line arrives, but in sanitized form.
> Keep it raw instead, and sanitize the whole line once it is terminated,
> or before anything else shows "scratch" (a remote error, a flush or
> EOF). A line that is complete within one packet is still sanitized in
> place, without copying.

The problem is described cleanly and approach make sense.  

"in place, without copying" -> "without making an extra copy", probably,
as a single-packet line is still copied into scratch and then santized,
right?

> diff --git a/sideband.c b/sideband.c
> index ed6840bf89..c8a4b33c13 100644
> --- a/sideband.c
> +++ b/sideband.c
> @@ -159,9 +159,10 @@ void list_config_color_sideband_slots(struct string_list *list, const char *pref
>  		list_config_item(list, prefix, keywords[i].keyword);
>  }
>  
> -static int handle_ansi_sequence(struct strbuf *dest, const char *src, int n)
> +static size_t handle_ansi_sequence(struct strbuf *dest, const char *src,
> +				   size_t n)
>  {
> -	int i;
> +	size_t i;
>  
>  	/*
>  	 * Valid ANSI color sequences are of the form
> @@ -226,9 +227,9 @@ static int handle_ansi_sequence(struct strbuf *dest, const char *src, int n)
>  	return 0;
>  }
>  
> -static void strbuf_add_sanitized(struct strbuf *dest, const char *src, int n)
> +static void strbuf_add_sanitized(struct strbuf *dest, const char *src, size_t n)
>  {
> -	int i;
> +	size_t i;

Widening these indices and offsets from 'int' to 'size_t' is
unnecessarily distracting from the primary change of the patch.  I
wonder it it would become easier to read and review if you split it into
a separate preliminary patch?

We may read a packet, chomp it at line boundaries and process one at a
time, but would we accumulate an unbounded number of bytes in the
reader->scratch buffer with a crafted input that does not complete a
line, ever?  It sounds more like a worrisome thing in this code path.
Are we opening ourselves up to a new form of DoS attack?

> @@ -307,6 +305,24 @@ static void maybe_colorize_sideband(struct strbuf *dest, const char *src, int n)
>  #define ANSI_PREFIX "\033[K"
>  #define DUMB_SUFFIX "        "
>  
> +/*
> + * Between calls of demultiplex_sideband(), "scratch" holds the raw text of
> + * a line that is not yet terminated, as received: an escape sequence may be
> + * split across packets, so it is only judged once the whole line is seen.
> + * Sanitize it (and prepend the prefix) before it is shown in any other way.
> + */
> +static void finish_partial_line(struct strbuf *scratch, const char *prefix)
> +{
> +	struct strbuf raw = STRBUF_INIT;
> +
> +	if (!scratch->len)
> +		return;
> +	strbuf_swap(&raw, scratch);
> +	strbuf_addstr(scratch, prefix);
> +	maybe_colorize_sideband(scratch, raw.buf, raw.len);
> +	strbuf_release(&raw);
> +}

Because scratch now holds raw band-2 bytes without prefix, any path that
leaves band 2 needs to sanitize and prefix that buffered text first.  It
is clever (and correct) to swap scratch into raw to avoid an extra copy
of the raw prefix while building the sanitized output directly back into
scratch.

> +
>  int demultiplex_sideband(const char *me, int status,
>  			 char *buf, int len,
>  			 int die_on_error,
> @@ -328,6 +344,7 @@ int demultiplex_sideband(const char *me, int status,
>  	}
>  
>  	if (status == PACKET_READ_EOF) {
> +		finish_partial_line(scratch, prefix);
>  		strbuf_addf(scratch,
>  			    "%s%s: unexpected disconnect while reading sideband packet",
>  			    scratch->len ? "\n" : "", me);

Calling finish_partial_line() here ...

> @@ -339,6 +356,7 @@ int demultiplex_sideband(const char *me, int status,
>  		BUG("negative length on non-eof packet read");
>  
>  	if (len == 0) {
> +		finish_partial_line(scratch, prefix);
>  		if (status == PACKET_READ_NORMAL) {
>  			strbuf_addf(scratch,
>  				    "%s%s: protocol error: missing sideband designator",

... and here makes sure that any buffered line is sanitized before error
text is appended or we jump to the 'cleanup:' label.

And when we jump to 'cleanup:', any leftover bytes in scratch will be
written out and scratch gets emptied before we return to the caller,
which expects an empty scratch buffer for the secondary sidebands (only
to which these coloring concerns apply).

Hmph, so does that mean that the answer to my earlier "are we now
holding an unbounded number of bytes?" is "not really"?  And if we do
not exceed 64kB, do we still need to convert 'int' to 'size_t'?

> @@ -354,6 +372,9 @@ int demultiplex_sideband(const char *me, int status,
>  	band = buf[0] & 0xff;
>  	buf[len] = '\0';
>  	len--;
> +	/* Any band but data and progress shows "scratch" below. */
> +	if (band != 1 && band != 2)
> +		finish_partial_line(scratch, prefix);

Primary payload is never colorized, error output on band#2 manages the
scratch buffer itself, so does not need extra flushing here.  Anything
else, we want to pretend as if we did not do an extra buffering here.

>  	switch (band) {
>  	case 3:
>  		if (die_on_error)
> @@ -373,23 +394,31 @@ int demultiplex_sideband(const char *me, int status,
>  		 * The output is accumulated in a buffer and
>  		 * each line is printed to stderr using
>  		 * write(2) to ensure inter-process atomicity.
> +		 *
> +		 * A line may span several packets. Its start is kept,
> +		 * unprocessed, in "scratch" until its end arrives, so that
> +		 * a control sequence split across a packet boundary is
> +		 * judged whole instead of being masked as a stray ESC, and
> +		 * keywords are only highlighted at the real start of a line.
>  		 */

This will not help against deliberate attempts to attack, but can't you
notice the end of an escape sequence, long before we see the end of the
line, and process it?  That will allow you to discard the accumulated
earlier parts of the line there.  I would imagine it would take a huge
refactoring effort and may not be something you want to handle as an
alternative approach to solve this problem.

> -		if (*b) {
> -			if (!scratch->len)
> -				strbuf_addstr(scratch, prefix);
> -			maybe_colorize_sideband(scratch, b, strlen(b));
> -		}
> +		strbuf_addstr(scratch, b);

Hmph, if scratch is still unallocated and an empty band#2 packet comes,
this will now make it allocate, which is probably OK, but is a behaviour
change.

