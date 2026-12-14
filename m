Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213096;
	b=LAUq2cpLZNup20VWVxQELcV5CygMa8EAx5TZYv9U4lliE7cmQMkQoMVqLUSRmvXJ1V4N
	 IKYRAyQ8q/ukXKqcaX2KgKWg2a4DGs4Tq2Sj73INwjfradEbGe6+bmQZ3/PDuCjVw/I7Q
	 iu6HBD4I6IIwvlLYOyMblM+ziAcUyJnZ9IykJn1FmdF1Z0AL4Yx4bGIlGtK9MKvJsOUwD
	 Y3KiAUwnZ3yBsvxlKT77S0lM8oufFcTOSbnLbipa1Ya29Q9Nslxg7ENyEHFlnxF4zO48j
	 zQ2G/FyJmPSX9WFCq11HLYiMWwl5MePX9Lcl4BRSFILR+hHfvG9r8MNhwsdBOTSpQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213096;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=PgiGpdT0GfNHpHmJetUH3InvKah2GyyZTFAIIzNsGzs=;
	b=WI237vsFvcul28N6/WxuIYqIjI2uHsFH8wKDSYY6RvPYmIR8WT4qGbDsJcXYuFRalzW4
	 7eLzOYw7LnaHnBjJFC8Op8MYHKa3acNh0FOezlCHQcvIJ+bnpKsEPYbY7I5CVQR4aldcX
	 5JTa6yEN2hHnYGy9sI2pW3VslMhBxqK6vS70Nb39V5EHSEC3+UcmhK1Pzt/Lwap6q6wUD
	 YtuG3QAnreDrWjANn0D1dbh2tipwUtuKFc+hK98+qHu32C2MT4b3Fq962t9TAgefwd5qr
	 EZhA3LszKDiwz1P4q/Jmt0orQKHkXDd3eCrWsPKvzyoFfv/NYLa5oUXfT+ieqNNBGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Uzk+yrHH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qyGyMDfV;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A4D606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 01:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Uzk+yrHH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qyGyMDfV
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2BB537A0201
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 20:51:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 13 Dec 2026 20:51:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797213094; x=1797299494; bh=PgiGpdT0Gf
	NHpHmJetUH3InvKah2GyyZTFAIIzNsGzs=; b=Uzk+yrHHl+mwJAgxImbB+Dw8sq
	OggOc+REKvGCCp9l4moKmW7rnG6gEf3LnNUJNxBHFmIYIrMXlegIYgsohZQg5KA0
	LJ4WMt/RInyfit4I8JOHfnch+SeLOB/Mjd5rDXDI2YbPchVqnMSrN2NXANHg35ab
	HuVfS5axuPslgZFkaWZir0jWKAZT7gLih4XtLKZNIa/GYHZYvu/38/8GMGx3md8x
	cjBxtmAqJ1GIwbOJQHGgglmXL+iF82TD6XBYeCWnjmLvoOc0Ip49oMCdwNMduw6h
	G6R0fqbikKFa1HDmmcxitQmbdeSRh+dkxNRWJCq4ukRmz5o5KT5e2XxxRtwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797213094; x=1797299494; bh=PgiGpdT0GfNHpHmJetUH3InvKah2GyyZTFA
	IIzNsGzs=; b=qyGyMDfVFcKFDTel9IFitNZ5tbEUCxLkkhXlBE3/VcNodw+ZcpW
	rdlu3DhZgl12d5r9BPL9qu32qLfRqsUV1rp7fE7KnSEJZOju3xkZHv8Vp9CSrNud
	1kuPUz7I3swQB4nnMCHJ8LRLgGF5AIZMrEkhwmrzwl6txw7znxPtpQVMuR2eIdQm
	/eAHiNHXjTlzkyCFb0wuu4++yM6nuvrAE+bJpMFmXX/ADQ2E45ecbZOOvZ+oBTW0
	C4DFWlmtreVW2GZnGoT628CGWj3ylPuF/l2gibeebBjFelNtOjOK4uyecttlU2BM
	ddR4eDU1D6nTYFoeMoBh9oZ+VY4IBXTiDjg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797213094; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:FfL5LrkTWwig2IcTmd9J5ypAu2YHqvrOjV+1drjALNnI6RA
	KbYdvrtkydkmmXpHtLnFks/Hyfj0tcI6mlQozq571L3FrQF63LVXHahd5WzYY04d
	LnUITE50hRdUGbhX2Pnq1U39LIaCkKgEQzgpFoB28MH/AEci6QwjrOtnyoKIbNYB
	ZsD5WMmNJKxCBDi47UHe7BEid6/cs/KSkjG5tXtQ6rYQDXbw9YCq9GODNXv+i/5n
	w5weFQs9e0GxdHBLJB7sooMJoxoRku41pNlgOGisDYJOo+mWvLMEIsRxygV7b2Wu
	BARH4gym78jeCHTht+Q/D9xCPiD8zX5vRrUFJSQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:24IPBa62qPgLuPX9i2w79QXVmaKN++RYKFjs6Y7iFrc=:cU4NJZegJUqp5glZHHRSCriaiowPinwZ1SHYWfsetkA=;
X-ME-Sender: <xms:pksfa4eW97QFn7sS_r3yIBq6n5-HLF5oq66cyCCGrTVGYfXAqx5s3Q>
    <xme:pksfaxpZ7gZ_yMDiNKSPBgGRgXQuEjZ91h1quaJi_NKK0cvMv8apHHcLHKfx-Xa1s
    dXUkYoq6teHpnF4YTl6EBk13G_JtmpUkt2X4dHUz_MOLysH4ZlULA>
X-ME-Received: <xmr:pksfa25U__tRKL644mrBNdOzBfV1ZpA_R5hv4KUHhTvGQ6uLS-flCua2zoNZOij0Itoo69FPK76axezu-RfeqaZjqUv9ULWv-w>
X-ME-Proxy-Cause: dmFkZTE7tNOwwoDX7Va1q0GELSUE75Kvjuj78R4/0xp+zHrjDcn40pd4JnjHmVJa508Zma
    a7KHJwOZmbk5zFXt0Qm5McVh2UN9QRSA41iW8cgWzyKUmIKGJtHaKDXKjAfUEmcn0YsnRW
    0zljWOKojPlcOC7wQJtdKsaOYc42IM/n/9cOp2vnj5n0CMuHHZ1u+RzVXgnRP8DfpwSdJo
    9uvC5vBZTI/GkwrRUF0fgzH7cx3C7bi4Qug1c4djBc1zCmBL058013PFSVVhV6huyg6xPJ
    xKs16EkfvnbFwj/qWfq8kochYP14I84hjvd/45SIM3NVpaq3yUbZRXVsZ072VnpXAM9rUe
    1u0hhHah0Sj8IvUYdWNeqQ/Q1laL8tdlNZ2b8BgiPDELSS1jBGh6Xkq5mtYm0hnPTQoNEb
    sZHWEZSKJqPuCajq07KvC2856jnSukSAzxil3gE5QfgDKFMteZFRN5GsZ38NAogFx1UHOE
    9lwa4tFyopjVYx5rt56WPMSFwH92tJ5SeQF/mvMKFsfO16c9LGUhLOGG+xQAX738aQE8Da
    hHlAaGqtdNjO4NiQqkUPDITJQpjN7HzcICI9FromD0Yux0vA0wTIQ8D+EWSTFs9t3F0UAR
    Jy2q9rS2UOqFeewA70YRPkwgyeMQBfYHTws11CuVRsOMWeKDHU3TPOgD5DjQ
X-ME-Proxy: <xmx:pksfa3pKxNPHqTtr6ccR45H6JabuuhoSTwbsIv3uNTjgUTHkMI0r6g>
    <xmx:pksfa4jNVmQ9bJQfuwT8ALP9EP1UXt-ffUuFXAiLY2f9trdRq8shbw>
    <xmx:pksfaxI0jykmueUhB9MlQ5MatO_MYEk-Ide0RhFpvWhtnHZljHesmA>
    <xmx:pksfa4BhLGUIUUM8DiA1OuDdLEObE5rYxTN8DxR3J3g10tKbiRL8Yg>
    <xmx:pksfa6aXG4TWPH6b2p4S-IgYD6pMfAXukt3GCD5tp7MnE-sW_KMVVbaQ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 20:51:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Jeff King <peff@peff.net>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] fast-import: explicitly disallow "option git
 allow-unsafe-features"
In-Reply-To: <20261211182001.GA179983@coredump.intra.peff.net> (Jeff King's
	message of "Fri, 11 Dec 2026 13:20:01 -0500")
References: <20261211182001.GA179983@coredump.intra.peff.net>
Date: Mon, 14 Dec 2026 10:51:33 +0900
Message-ID: <xmqqjylchboa.fsf@gitster.g>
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

> When we added the option in 68061e3470 (fast-import: disallow "feature
> export-marks" by default, 2019-08-29), we focused on parse_feature(),
> not realizing that "option git <opts>" even existed. However, because of
> ordering constraints discussed in that commit message, we had to parse
> --allow-unsafe-features separately up front, before we look at the
> stream at all. It is only in parse_one_option() as a stub so that we
> can flag it as recognized when making our second pass over argv.

This description may have been accurate back when 68061e3470 was
written, but builtin/fast-import.c has changed since then.  In
863937696e (fast-import: use parse_options() for command line options,
2026-08-11), Christian changed parse_argv() to use parse_options():

    static void parse_argv(struct fast_import_state *state)
    {
            int argc = parse_options(state->argc, state->argv, state->prefix,
                                     state->option, fast_import_usage,
                                     PARSE_OPT_KEEP_ARGV0);

Now parse_argv() handles --allow-unsafe-features through
fast_import_options[] and no longer calls parse_one_option().  The only
caller of parse_one_option() is parse_option(), which is only invoked
for "option git <opts>" lines from the input stream.

> So we allow "option git allow-unsafe-features" in the input stream, but
> fortunately it does nothing. Still, this is a scary near-miss on a
> security problem, so let's make sure we explicitly mark it as unsafe and
> reject it from within the stream.
>
> We do allow it if --allow-unsafe-features was provided on the command
> line, which is obviously kind of silly (it is either forbidden, or by
> definition a noop). But implementing it just like the other options
> keeps the code simple.
>
> Signed-off-by: Jeff King <peff@peff.net>
> ---
> I sent this a while ago to the security list as part of a series, but
> the rest of the series was superseded by patches that are now public
> (e.g., 2b50a97225c). I don't think this is urgent, but it seems like it
> makes the code less likely to surprise somebody.
>
>  builtin/fast-import.c  | 1 +
>  t/t9300-fast-import.sh | 6 ++++++
>  2 files changed, 7 insertions(+)
>
> diff --git a/builtin/fast-import.c b/builtin/fast-import.c
> index ab5d2a2344..b0bfb529a7 100644
> --- a/builtin/fast-import.c
> +++ b/builtin/fast-import.c
> @@ -3888,6 +3888,7 @@ static int parse_one_option(struct fast_import_state *state, const char *option)
>  	} else if (!strcmp(option, "stats")) {
>  		show_stats = 1;
>  	} else if (!strcmp(option, "allow-unsafe-features")) {
> +		check_unsafe_option(state, "allow-unsafe-features");
>  		; /* already handled during early option parsing */
>  	} else {
>  		return 0;

If this is not called from parse_argv() anymore, do we still need this
stub?

I guess we want to silently ignore "option git allow-unsafe" in a
malicious input stream, rather than erroring out with "no, that option
is not supported"?  Other options like 'import-marks' are explicitly
rejected with die(), instead of being silently ignored, thanks to not
being listed in parse_one_option() here, and a slight inconsistency in
the behavior is a bit annoying, but at least this way we won't break
existing streams that have malicious "option git allow-unsafe", which we
can argue is a merit?  I dunno.

Thanks.
