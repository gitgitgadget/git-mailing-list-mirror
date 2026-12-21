Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889087;
	b=swwtz0jq8LlmIwB9dapmVSRy1Oo/RHRjzEpiAD/CzAnM2QAgrBHBhkCgPfyCpbAjQn+0
	 l/JB+jgAZUB33OuCg3oyw/vOFiT7WcQTW0EM69DLhn2qiq/sqqtnhscBSVh9TpkD4WKeF
	 Oolr9i6luC7lWb1XO45oBWrjNlJ2J7GsKR5GMwnyhtvrV16qRlzFJ2WYZ4qj3zCmMPHgX
	 dORDXGFasr7GsUzV7p5bIXWm+uJIjydt3UtDd/7vlpkYPnw/jDF8KZJgKxwqtZHjnDGSR
	 CEmPaO+DK+ZW/lP2DC/ikdXRLr2+QLF08mIJ06d6CKgmGNcWfPqzLiFJkgOe7Q7TpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889087;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=41Zcg++T81mIUoIZXhTyqFaepjAmTXZxfNB3JBxsbIA=;
	b=syCNJbZZa9e/DleZApSJW3BxBQU0MZJwXLXLeXDh8tLIQPFJmdypLnx3VoQSIZBmF/fS
	 KDpxF+OOXNgJtNbiEaTwFPmgDVWReNePscBcL5/NkBsO+IEg4pC0P4pN09BoIXK6kKVsl
	 JyIxdyE8Y4xcTIHk82cMZ0UHyvOzyjCytCQy/lW3zHTQmkBDhkOw/qB1zeJzIcqPmHhOx
	 AVzCRYNoMoXOsuZ1EJjgSd8LpF6OihWhwCbcC/igCY8dvHlSFdi6vFr8ftahTpq5wLcmw
	 bFJC6Sg+HjXJ0FjmepPozdkv6irirEmNb2JAFrNzeSt3mrVQnOyEiSgCorx/FPZXVVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UlmCQZDB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HFRrQXSo;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EC6606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7EC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UlmCQZDB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HFRrQXSo
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 041A51D00181
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:38:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 16:38:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797889085; x=1797975485; bh=41Zcg++T81
	mIUoIZXhTyqFaepjAmTXZxfNB3JBxsbIA=; b=UlmCQZDB1usEd6Zbs2RjYeSK0o
	rSIVd/sMdlaQHI9pwT/gVDutMPHqFpiCqLd4Afnk8cy2LAXZnvPVCDkwA6aje8Ns
	FeFU9t5h71nJeJ1fp9gVgX/r440K8iK2m+2IgCcY7wZ5TWxawFRjNnfOg9R5ck0c
	H7JOwbNuVGIQiRdC3k668D16Is2XY1PKdFQ0sf/dSh3vfcYVIvP5BR7HI7za5Zj5
	fSNI3WrJy1v1NLCvwmjykleLLIDjY7Gbo/b6iCdDCLLwUEUF7IGiKRFpiPMbeuuh
	y0K5z5yNhsYf+kdikJk6vXeLWe+RDdFTa8Cs5CvHpJvzIUIUxkraxCdCI9lA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797889085; x=1797975485; bh=41Zcg++T81mIUoIZXhTyqFaepjAmTXZxfNB
	3JBxsbIA=; b=HFRrQXSo3Wt7+N6AHutvCovEk189BamxoM5Io25BNkoOuEYpcwR
	1O/FgzB2jpHI7c3R3SwTsLHeuKdn70KTOP7sVKM7W50fMcrlpfBVqlhFeJWmmi/k
	eMQLInKyHxr57y2j4NvdFfJLnLFFnCQRZg5pygmpnDdklQs1YM2QWmrS4EOmg1fG
	n3OtDqK+Av8ceAlKhIk32ocuTyEHU7zSQTr7dgXaohENBwWt2sTDMTDGcdvzN4LF
	+4ZBbCbvHiKoCQ22sUdv6d12jququ2vGw7jY1daIHyprOuI43vxp/O8KoqIPMILs
	kUFFnK/tpeWTCaqZhLMCGHSlKXrIHUiS5RA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797889085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Q9wVAEQ2Y7/hcn9NqhngMILKjfC+cGrCPelFkUwa8yhWIlA
	yVeeFXPVY9o0i+3FGlEijrOHD3OK1UAsc+u+drTa8NI1xWteYYoyGXezkqSyErOR
	wpjGCRPLKFCCxxxU1WHcDYU4QAbZa9ASEVKDYAldKrNzS/m/m31Y/D9OhJrqXpDj
	S3wI4U2GNzZknwm3LV+XnSdt6WRHl9/2AJpLKdUaoPoJq/bM1H5mE/JF7EGo9tOd
	TRurfbwmhpNq/21Rv3zrcimOfnyY7r+vLNxw7etUOhCBMEZFKuE+Tmspsi+ZMq6x
	rPftJNDt9uPLvXPy5g+jUbRVX7NETewPIZ936Ww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Wsd5ylkP+lIGS1yaaZgZp5rAttgwwuS1yNMw3vWrgiM=:893RYMvVproJYee95tj98cJb2SLHBixfHwyhggbgOzo=;
X-ME-Sender: <xms:PZwpaxV9w8yMph_iePXqEItszdGU_abMhsjrreOiIK7Dh-82EGlEBw>
    <xme:PZwpa1Rhak69azq3214BVpLbi_e4CCUt2XTt64321QAUUmCqvcZ3qb47Brv5v-lnL
    NiVMLVwkDgqbt-rpkRqKPbt5KEzYpKAbnjQT7psN9S00MxhrW2Jxg>
X-ME-Received: <xmr:PZwpa3ND8NA9ROOcRoOzdnpoGYH7BB9ZfGbNrk6ffDWR4_7W8yxOIBfDKAIMn_OrFm0eq4n03ffTOrCXpjUqfZoAZFATpzImWw>
X-ME-Proxy-Cause: dmFkZTFKV/yVfqWlEBKyJ5eD087qN5tZMIFgkiVVJiS+E2sDWAc2M8WAVa6Z7Vfbvj2pV0
    anyhBwkVOQuHIWms58Ki9qNdO6HRI3vdYjZ+i9xPCggPh6JZUlTFrvkKnsnsBl302HpJ74
    p9Lifh/8q2nH6ODDzeacjLseUpdDpEyKLJvd/yhrhTq1kWqky0jlMqjqq5rPk1P2kHuRV6
    WW6g4RlTa+sXmah4ARKvws1jfnDJC8xgby25PxdvxINWfuQkWxgljJkXPF4z1skj/diuHX
    a9aB5KhHIkRauG13drYgnsFpgoOn8+MEanQqgJ/4sxKDgBYNYiL+pNJfWqSdVsiLToiviw
    EVQkcK5OBWksI6Qg+HEbCMqRu8dkTGbiHIk1FXTS8QUPRMMWE9wQX75pfIZ0jUxEzp4SFk
    TS0rN1d9Mmw2DzdrlWZFxGKvgHC9OzVbgZsLzgAB3TtbEi1/S1ZDErSLgg/HEXPMQzhsG6
    EPAM0L7izYA0fd+di6OGmNSozD7VvyYFU/+MsZAPsy2APb7iDeoQ28NDVHUYgoCwPBG92k
    Jh2o7WKrNYMYPrS5Zg1CoGfC5lq2ibjut0zV7fJM0w4NO+lWlx0lvO3bDqFMW4jOZgUt+A
    pPWD13jImagqZXBZcTdqqTRdcayEP/tM+EIWqYdGBE3wgOfEQof3+IjTA2tQ
X-ME-Proxy: <xmx:PZwpa7R5156C6ltfOLfI1U9Ka06O4UKm4MtNVMRCzjN6F2-XayCc6A>
    <xmx:PZwpa9hYfOn4QoJ0LW1k0LEmUmi4Ej69bznFjb1RaOg3asSfcHf9ew>
    <xmx:PZwpa88CFOhQJsya69IeKuB45Xcuy_mrGZ4h3DrzyvR42GzID-cp3g>
    <xmx:PZwpa8Gi5_EqOJoHV1oV5XM1uoAJdB-Z4_3uOX6-87AYyJlW0rKJXw>
    <xmx:PZwpa_3j0iVEmYerMXeuuVVxFbHb0XD1dv6sTGSbhiwPxQVXams7vdX3>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 16:38:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Tyler Cipriani <tyler@tylercipriani.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Michael Montalbo
 <mmontalbo@gmail.com>,  Eric Sunshine <sunshine@sunshineco.com>
Subject: Re: [PATCH 4/4] t/chainlint: add --greplint to run greplint
In-Reply-To: <20261025063508.3026136-5-tyler@tylercipriani.com> (Tyler
	Cipriani's message of "Sun, 25 Oct 2026 00:35:08 -0600")
References: <xmqqjynueq81.fsf@gitster.g>
	<20261025063508.3026136-1-tyler@tylercipriani.com>
	<20261025063508.3026136-5-tyler@tylercipriani.com>
Date: Tue, 22 Dec 2026 06:38:03 +0900
Message-ID: <xmqqo6ae8gck.fsf@gitster.g>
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

> Save duplicate file handling and parsing work (and gain parallel file
> processing) by teaching chainlint to do the work of greplint.
>
> Add --greplint option to chainlint.pl so that it passes tokens to
> GrepLintParser::check_tokens(). This change allows chainlint.pl to do
> greplint checks after chainlint has done all the hard work of file
> handling and parsing.
> ...
> Local laptop testing shows make test-lint went from around 4.5s before
> this change to less than 1s after (with -j$(nproc) where nproc == 16).

;-)

Nice speedup.  Since chainlint.pl defaults to ncores() worker threads on
its own, make -j only runs the other small test-lint-* targets
concurrently with test-chainlint-greplint rather than driving
chainlint's parallelism.

> @@ -127,6 +127,7 @@ check-chainlint:
>  clean-greplint:
>  	$(RM) -r '$(GREPLINTTMP_SQ)'
>  
> +# chainlint --jobs=1 needed: parallel workers emit output in arbitrary order
>  check-greplint:
>  	@mkdir -p '$(GREPLINTTMP_SQ)' && \
>  	'$(PERL_PATH_SQ)' greplint-cat.pl '$(GREPLINTTMP_SQ)' $(GREPLINTTESTS) && \
> @@ -134,6 +135,11 @@ check-greplint:
>  		$(patsubst %,greplint/%.test,$(GREPLINTTESTS)) \
>  		>'$(GREPLINTTMP_SQ)'/actual 2>&1 || true; } && \
>  	diff -u '$(GREPLINTTMP_SQ)'/expect '$(GREPLINTTMP_SQ)'/actual
> +	@$(CHAINLINT) --greplint --jobs=1 \
> +		$(patsubst %,greplint/%.test,$(GREPLINTTESTS)) 2>&1 | \
> +		sed -e '/^# chainlint: /d' -e '/^[0-9][0-9]* /d' \
> +		>'$(GREPLINTTMP_SQ)'/actual-chainlint && \
> +	diff -u '$(GREPLINTTMP_SQ)'/expect '$(GREPLINTTMP_SQ)'/actual-chainlint

Fixtures such as greplint/bare-grep-compound-body.test and
greplint/bare-grep-after-semicolon.test intentionally omit "&&" or "||
return 1", so chainlint.pl exits non-zero and prints chainlint
annotations alongside the greplint errors.  Because this pipeline drops
the "{ ... || true; }" wrapper used for greplint.pl right above, it
relies on the shell not having pipefail enabled.  Wrapping the left side
in "{ $(CHAINLINT) ... || true; }" avoids failing under SHELL="bash -o
pipefail"

Not that I personally do pipefail, which would only confuse myself ;-),
but we would want to be consistent here.


> +test-chainlint-greplint:
> +	@$(CHAINLINT) --greplint $(T) $(THELPERS) $(TPERF) $(TINTEROP)
> +
>  test-chainlint:
> -	@$(CHAINLINT) $(T) $(TLIBS) $(TPERF) $(TINTEROP)
> +	@$(CHAINLINT) $(T) $(THELPERS) $(TPERF) $(TINTEROP)

Switching from TLIBS to THELPERS brings shared test scripts like
for-each-ref-tests.sh, pack-refs-tests.sh, and show-ref-exists-tests.sh
under chainlint, which is great.  Wait, with TLIBS no longer used
anywhere in t/Makefile, shouldn't we delete the TLIBS definition as
well?

>  aggregate-results-and-cleanup: $(T)
>  	$(MAKE) aggregate-results
> @@ -147,9 +150,9 @@ sub format_problem {
>  sub check_test {
>  	my $self = shift @_;
>  	my $title = ScriptParser::unwrap(shift @_);
> -	my $body = shift @_;
> -	my $lineno = $body->[3];
> -	$body = ScriptParser::unwrap($body);
> +	my $body_token = shift @_;
> +	my $lineno = $body_token->[3];
> +	my $body = ScriptParser::unwrap($body_token);
>  	if ($body eq '-') {
>  		my $herebody = shift @_;
>  		$body = $herebody->{content};
> @@ -160,6 +163,12 @@ sub check_test {
>  	my @tokens = $parser->parse();
>  	my $problems = $parser->{problems};
>  	$self->{nerrs} += @$problems;
> +	if ($greplint) {
> +		my @grep_errors = GrepLintParser::check_tokens($self->{file},
> +			$self->{raw_lines}, $body_token, $lineno, \@tokens);
> +		push(@{$self->{greplint}}, @grep_errors);
> +		$self->{nerrs} += @grep_errors;
> +	}

In ChainlintParser::check_test(), TestParser returns the same
@tokens list as ShellParser without dropping or altering tokens, so
passing \@tokens to check_tokens() is sound.

However, unlike GrepLintParser::check_test() after [PATCH 2/4], this
calls check_tokens() even when "grep" never appears in $body, walking
every token and calling is_command_word() across all test bodies.  Also,
in the unshown lines above this hunk, ...

	if ($body eq '-') {
		my $herebody = shift @_;
		$body = $herebody->{content};
		$lineno = $herebody->{start_line};
	}

... an unclosed heredoc leaves $herebody undefined, making $body and
$lineno undefined as well.  Guarding the heredoc lookup with "if
($herebody)" and checking

	if ($greplint && $body && $body =~ /grep/) {

avoids scanning non-grep bodies and avoids passing an undefined
$lineno into check_tokens().

> @@ -296,15 +305,21 @@ sub check_script {
>  			$emit->("?!ERR?! $path: $!\n");
>  			next;
>  		}
> -		my $s = do { local $/; <$fh> };
> +		my @raw_lines = <$fh>;
>  		close($fh);
> +		my $s = join('', @raw_lines);
>  		my $parser = ChainlintParser->new(\$s);
> +		$parser->{file} = $path;
> +		$parser->{raw_lines} = \@raw_lines;
> +		$parser->{greplint} = [];
>  		1 while $parser->parse_cmd();
>  		if (@{$parser->{output}}) {
>  			my $c = fd_colors(1);
>  			my $s = join('', @{$parser->{output}});
>  			$emit->("$c->{bold}$c->{blue}# chainlint: $path$c->{reset}\n" . $s);
>  		}
> +		$emit->(join('', map { "$_\n" } @{$parser->{greplint}}))
> +			if @{$parser->{greplint}};
>  		$ntests += $parser->{ntests};
>  		$nerrs += $parser->{nerrs};
>  	}

Calling $emit->() twice for the same file allows another worker thread's
output to interleave between a file's chainlint header and its greplint
error lines.  Building one string for the file and calling $emit->()
once may have a better chance of keeping per-file diagnostics together.
Also, slurping into @raw_lines and joining on every file is only needed
when $greplint is set, so standalone runs from test-lib.sh could keep
the single-string slurp when !$greplint.

Thanks.
