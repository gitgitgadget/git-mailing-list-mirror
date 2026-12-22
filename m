Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960526;
	b=bGyF6CfQi8WUAMMavI6uWSdS5NTspDr/DwBR6QZmut+9e8Usuh3p6agO5PfSdmD9ktUr
	 gf6Vgqa4b7gE+bina1Yt00msXPUOfGk8syt/7zpQkVWCQwyXw3UEG1O5qq7JGEvL+ejgA
	 v0IpCIP+ZLItFqB1tjyKq8m08Uy7+XXOOyItwQeUTNzKYBYnLCUW7/ZBmWaQk/F2P+6JY
	 Fp9naMmKw0kxIQZB13liUk1ZiDpPNxc7c5Ah84+Ie2kUu6kDNSbqx8pPYP959p9yJ86/9
	 tOYP3T6aWLMC0a0+3ervvQ+Ujoo4DXYjtYldxIb6ehlEAypQVI5IP9FRtaWG5jFtHWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-PGP-Key;
	bh=QxbkJQUWmPDO5LRV7TpZEFIaUY31eAk1J0Z1ynGEvJE=;
	b=gI9f3IxkhI2kPEUi+npHq49Bv8ImKK9oDOX+7WxN0BDXalRqgs7Q4fdxUzO1rbTxuLIs
	 FeuPr/pRag2R0s0+v+OAmMbET7Vl9bgDDl8/VZ4ZSSOBIjTsEOQC4r4kU4F5zBEGp8Q1s
	 DbA+3LvTiuQWVuGCBw6uswMVCMj0N/P1zCFIDjbQH/tmhVPqERsLctMTvjBZUPkLff6nw
	 mzG3dxP5d1GedgJBdMO10ORLHldGQE3mW3WrEB93K28f6kwpkBvKJP7PgHQoWl4YZ82Ix
	 MypF7SjbczbZoYy1cN8nXzigB5ma+6u366ljCfnqCz7CQNZ6H9oOb5R9dKPlX5o2tUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tylercipriani.com;
	spf=none smtp.mailfrom=tylercipriani.com;
	dkim=pass header.d=tylercipriani-com.20260707.gappssmtp.com header.i=@tylercipriani-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="IBNufbR/";
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88335606A334
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 17:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88335606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tylercipriani.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tylercipriani.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tylercipriani-com.20260707.gappssmtp.com header.i=@tylercipriani-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IBNufbR/
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-58640fc199eso435492b6e.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 09:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tylercipriani-com.20260707.gappssmtp.com; s=20260707; t=1797960525; x=1798565325; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QxbkJQUWmPDO5LRV7TpZEFIaUY31eAk1J0Z1ynGEvJE=;
        b=IBNufbR/PM/tEXArDtcctvCbV+4cpUaeD5y7q9imArRSnyExuImnX04gT/7iWpKmad
         1UHChWj9RG8oJHEy5hRkj0aer0rqX7nhH9dMQxaAAxNdoqTx4PdG0PfjaV7ISilTgtdr
         oCCuflns15xJQU/X9PtPwKFFdfChsQHadx56T0Q8Ysy7UT/yHu/of0FfPxa+pDQC0whu
         ZRPhwfvuwXMEdkdjZw3Iwgs/dBmh2ny1UlEraXvkQdD7C6UCrDsdiCyuSKoXpVAI3nNs
         I55kNq2SdaLZmJtRCGfgdvBPxCiC4shvCtBngtCR8J90sVf57QBgtCako8AKOu0kz/t9
         64ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960525; x=1798565325;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxbkJQUWmPDO5LRV7TpZEFIaUY31eAk1J0Z1ynGEvJE=;
        b=URZrwb8pN8BpvbNOxGnkS0ScbzoNKjWDiMOz1uCGABcggqOYL1MteQ+0A6umLENki8
         jhDx5t+GV52RQNmEXDQKjgHa8Sj7/LqnQpkx93PzT975CKFIsimCT+qI2gaAsBuNAyYu
         zgFFR5hB8MBPtGazyr2gMNXf2YOqND2PfLZzY6vbxtDSlsdEeGyhR7Z8T4FYuUTRWOYR
         xI2ePiAS0t1s303ni99JPl3VgNprt0V2j1/mN4Zf/nLhhvbLXKAsklkLrLWNkB+grRVX
         9b1yzGlrtPnT/HCzieO2KrH17KvGHL97zSmwKb6xLgmaQ7q1ZRI2hOuD4CjhMaw7TFPp
         GTdQ==
X-Gm-Message-State: AB4q+uGrDClM43RPobaor7ikSt+6HtuY1SbCyGRVyiJLqOgPAIFDYw9e
	kcyAp2r+zFhSyd1+QG+R0TG9hk+ktSNmwkBPL3i6z2GR5YLLZSqLIFsqj+j4lSDnoLGEFiMpmeg
	LKwCJ
X-Gm-Gg: AZFdTZer7ZwmIIJAZSIvO+GMH3fFez1w6CRDP+MbdzJ94msS9Km8h51CYFxgEAzF/Ke
	wFgcYvTJdRbPkPCcPu/1o4mL7cTd55FA4yl7bVQzzKcLLvWy4QhSk0MKB3/UlzKzUbFqTNK+T+G
	b6d/I+qBVG5tnxW31UNTvZ7b9REw7n1BGofxbVvzhQhzTKzSlCMaD/XEm5M+5H+InXSP66QFCIu
	wefrpneeRi/5Oo3NqRRWfZC2sCFKZevQFXFNQZrjDBE0fA4ev6BMn1HuT3qpwWUBdSztu5rIvND
	4ObzK85LYUy91CKOagW8xZWsnc09xAS58KeUVVkBjQzL08IuT3f6S7wvsxzggOuPbj54HmwIJIi
	RGLFy7jSxdXlsouFpqHh/6GIvlOmonfvcVjCEH0yrUWaTFbQ1UiCbn8dJbRPKHhl9uv4bLJy1Tt
	F6hjO9oq7sGncSx5ZlnnAdF1qPVXQyye7N08ZaecQTByC4pqYH8NEQbl/ijEGduESzSWzKDTFTW
	TZT5ETXE4R3ebAfLn4yvgpwazX+wXcChsBWt8hdAItwu2ZTnxRutttK+i9PoNQM5LzWzXPwb1tB
	K5qWcMW6MjNyU8AGuwCasTCyirS3dJsBW3x+oXNaCyhVl+isP3ng
X-Received: by 2002:a05:6808:c1aa:b0:4f5:98d:d1ae with SMTP id 5614622812f47-5899e7bd4d2mr2319716b6e.55.1797960525473;
        Tue, 22 Dec 2026 09:28:45 -0800 (PST)
Received: from localhost ([161.97.204.248])
        by smtp.gmail.com with UTF8SMTPSA id 5614622812f47-58942ed8d15sm2489973b6e.10.2026.12.22.09.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:28:45 -0800 (PST)
Date: Tue, 22 Dec 2026 10:28:43 -0700
From: Tyler Cipriani <tyler@tylercipriani.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Jeff King <peff@peff.net>,
	Michael Montalbo <mmontalbo@gmail.com>,
	Eric Sunshine <sunshine@sunshineco.com>
Subject: Re: [PATCH 4/4] t/chainlint: add --greplint to run greplint
Message-ID: <ayqzS9e3qBhS1nOW@localhost.localdomain>
References: <xmqqjynueq81.fsf@gitster.g>
 <20261025063508.3026136-1-tyler@tylercipriani.com>
 <20261025063508.3026136-5-tyler@tylercipriani.com>
 <xmqqo6ae8gck.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <xmqqo6ae8gck.fsf@gitster.g>
X-PGP-Key: https://tylercipriani.com/018FAC02.asc

On 26-12-22 06:38:03, Junio C Hamano wrote:
>Tyler Cipriani <tyler@tylercipriani.com> writes:
>> ...
>> Local laptop testing shows make test-lint went from around 4.5s before
>> this change to less than 1s after (with -j$(nproc) where nproc == 16).
>
>;-)
>
>Nice speedup.  Since chainlint.pl defaults to ncores() worker threads on
>its own, make -j only runs the other small test-lint-* targets
>concurrently with test-chainlint-greplint rather than driving
>chainlint's parallelism.

Thanks! And the message does kinda imply that the make -j did something
with chainlint, I can update (but then it'll say "1.2s" vs. "less than
1s" which is less cool :))

>> @@ -127,6 +127,7 @@ check-chainlint:
>>  clean-greplint:
>>  	$(RM) -r '$(GREPLINTTMP_SQ)'
>>
>> +# chainlint --jobs=1 needed: parallel workers emit output in arbitrary order
>>  check-greplint:
>>  	@mkdir -p '$(GREPLINTTMP_SQ)' && \
>>  	'$(PERL_PATH_SQ)' greplint-cat.pl '$(GREPLINTTMP_SQ)' $(GREPLINTTESTS) && \
>> @@ -134,6 +135,11 @@ check-greplint:
>>  		$(patsubst %,greplint/%.test,$(GREPLINTTESTS)) \
>>  		>'$(GREPLINTTMP_SQ)'/actual 2>&1 || true; } && \
>>  	diff -u '$(GREPLINTTMP_SQ)'/expect '$(GREPLINTTMP_SQ)'/actual
>> +	@$(CHAINLINT) --greplint --jobs=1 \
>> +		$(patsubst %,greplint/%.test,$(GREPLINTTESTS)) 2>&1 | \
>> +		sed -e '/^# chainlint: /d' -e '/^[0-9][0-9]* /d' \
>> +		>'$(GREPLINTTMP_SQ)'/actual-chainlint && \
>> +	diff -u '$(GREPLINTTMP_SQ)'/expect '$(GREPLINTTMP_SQ)'/actual-chainlint
>
>Fixtures such as greplint/bare-grep-compound-body.test and
>greplint/bare-grep-after-semicolon.test intentionally omit "&&" or "||
>return 1", so chainlint.pl exits non-zero and prints chainlint
>annotations alongside the greplint errors.  Because this pipeline drops
>the "{ ... || true; }" wrapper used for greplint.pl right above, it
>relies on the shell not having pipefail enabled.  Wrapping the left side
>in "{ $(CHAINLINT) ... || true; }" avoids failing under SHELL="bash -o
>pipefail"
>
>Not that I personally do pipefail, which would only confuse myself ;-),
>but we would want to be consistent here.

Ack. Yeah, especially since the same target does that just above. I'll
update.

>> +test-chainlint-greplint:
>> +	@$(CHAINLINT) --greplint $(T) $(THELPERS) $(TPERF) $(TINTEROP)
>> +
>>  test-chainlint:
>> -	@$(CHAINLINT) $(T) $(TLIBS) $(TPERF) $(TINTEROP)
>> +	@$(CHAINLINT) $(T) $(THELPERS) $(TPERF) $(TINTEROP)
>
>Switching from TLIBS to THELPERS brings shared test scripts like
>for-each-ref-tests.sh, pack-refs-tests.sh, and show-ref-exists-tests.sh
>under chainlint, which is great.  Wait, with TLIBS no longer used
>anywhere in t/Makefile, shouldn't we delete the TLIBS definition as
>well?

Looks like I can. I'll do that.

>>  aggregate-results-and-cleanup: $(T)
>>  	$(MAKE) aggregate-results
>> @@ -147,9 +150,9 @@ sub format_problem {
>>  sub check_test {
>>  	my $self = shift @_;
>>  	my $title = ScriptParser::unwrap(shift @_);
>> -	my $body = shift @_;
>> -	my $lineno = $body->[3];
>> -	$body = ScriptParser::unwrap($body);
>> +	my $body_token = shift @_;
>> +	my $lineno = $body_token->[3];
>> +	my $body = ScriptParser::unwrap($body_token);
>>  	if ($body eq '-') {
>>  		my $herebody = shift @_;
>>  		$body = $herebody->{content};
>> @@ -160,6 +163,12 @@ sub check_test {
>>  	my @tokens = $parser->parse();
>>  	my $problems = $parser->{problems};
>>  	$self->{nerrs} += @$problems;
>> +	if ($greplint) {
>> +		my @grep_errors = GrepLintParser::check_tokens($self->{file},
>> +			$self->{raw_lines}, $body_token, $lineno, \@tokens);
>> +		push(@{$self->{greplint}}, @grep_errors);
>> +		$self->{nerrs} += @grep_errors;
>> +	}
>
>In ChainlintParser::check_test(), TestParser returns the same
>@tokens list as ShellParser without dropping or altering tokens, so
>passing \@tokens to check_tokens() is sound.
>
>However, unlike GrepLintParser::check_test() after [PATCH 2/4], this
>calls check_tokens() even when "grep" never appears in $body, walking
>every token and calling is_command_word() across all test bodies.  Also,
>in the unshown lines above this hunk, ...
>
>	if ($body eq '-') {
>		my $herebody = shift @_;
>		$body = $herebody->{content};
>		$lineno = $herebody->{start_line};
>	}
>
>... an unclosed heredoc leaves $herebody undefined, making $body and
>$lineno undefined as well.  Guarding the heredoc lookup with "if
>($herebody)" and checking
>
>	if ($greplint && $body && $body =~ /grep/) {
>
>avoids scanning non-grep bodies and avoids passing an undefined
>$lineno into check_tokens().

Good catch. I'll update and bring the guard in line with
lib-greplint.pl.

>> @@ -296,15 +305,21 @@ sub check_script {
>>  			$emit->("?!ERR?! $path: $!\n");
>>  			next;
>>  		}
>> -		my $s = do { local $/; <$fh> };
>> +		my @raw_lines = <$fh>;
>>  		close($fh);
>> +		my $s = join('', @raw_lines);
>>  		my $parser = ChainlintParser->new(\$s);
>> +		$parser->{file} = $path;
>> +		$parser->{raw_lines} = \@raw_lines;
>> +		$parser->{greplint} = [];
>>  		1 while $parser->parse_cmd();
>>  		if (@{$parser->{output}}) {
>>  			my $c = fd_colors(1);
>>  			my $s = join('', @{$parser->{output}});
>>  			$emit->("$c->{bold}$c->{blue}# chainlint: $path$c->{reset}\n" . $s);
>>  		}
>> +		$emit->(join('', map { "$_\n" } @{$parser->{greplint}}))
>> +			if @{$parser->{greplint}};
>>  		$ntests += $parser->{ntests};
>>  		$nerrs += $parser->{nerrs};
>>  	}
>
>Calling $emit->() twice for the same file allows another worker thread's
>output to interleave between a file's chainlint header and its greplint
>error lines.  Building one string for the file and calling $emit->()
>once may have a better chance of keeping per-file diagnostics together.
>Also, slurping into @raw_lines and joining on every file is only needed
>when $greplint is set, so standalone runs from test-lib.sh could keep
>the single-string slurp when !$greplint.

Good call on both. Will update.

>Thanks.

Thank you for the review!
