Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174028;
	b=eABzfY64XXzY27wrEz1mBCtu1x+UczbM5uZKVhnKf6/q2hUC3PFq1Heqa9MUxIzSt9oh
	 L2BqCmps0Fp5Mm5w/u0+x85EuCfabbQh1Ta+4a0lEDIMWb1JXrk+Ze4p2Qz4xZl15/zas
	 4EDxV2LvnCToyAox/mePRvf9Wid2DbbrOeaeloBRUM5SB4ybzKf5lqCi+zO0Cv+xXEDl9
	 C9JYO10dL/RkCNFzfBU32Lb3oOxzOcrj65/KfqLdm1S//ZJBA1ZsSl0XOC7K0sBysNPcQ
	 VKtsqKAEhTE0rHqUgxN4xZ6Bvl+OuS1iB4SpRb/u3HKGHlN0VmT+P+CW6KTiJGqv/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174028;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=MH236HlmXAZXqIa/L8wSuVEHY7qC5TYg+CMZGnNxQvY=;
	b=Kpf7jUV10nCBh9tludWgUWP2JnK8a8eEt+lgVhDlauqqPMW/Y1wXAgJdxp1zZ0ijxwrC
	 e0qOVADa2i/OJRprxKPnIf0yExVPFxMiEuSpjYimiuLf0yydh1weW4Iwv0fq/UoXpATqr
	 mnJx6W0uS0nQKhzykmBseifD92G8VqEvIALh0HnyARGYLcjiBVdzGJg2TgfGMbQMK+tCX
	 /td2UO0hSN1QeFDjDsfmowIo3QRXmpbUMbw+Um8AqII7lSuIrJ400Knq7JjMHzxJN4xix
	 L+eBOAf5WpifBlaj5mhYQztVUCkbkpJNGJHZVSkO+ofeSj3t/jPCDJrZ5MFzl788ccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VVBgq+mS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jmqb3Nad;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4450606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 04:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4450606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VVBgq+mS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jmqb3Nad
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id A652C1D00166
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 23:47:06 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Thu, 24 Dec 2026 23:47:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798174026; x=1798260426; bh=MH236HlmXA
	ZXqIa/L8wSuVEHY7qC5TYg+CMZGnNxQvY=; b=VVBgq+mS9LuZXHNQCoYsEh5aKB
	AwPUGhfRkztqjZSxmR1bWfy8DBQ51SPo2cO0pd5I+cMhSkWCy+UvouolVOpv7akp
	mACUF1wvQAQD63XguG/fUy8SQRk0ge3fr0hBczoH8LnwkYGOmDnu5nxecwP6PU3j
	GyAmRy9GwvEDrIVEudhDVgWLJUXa44szbMunoD7DGk/LICxr1clHA8rP3jNhUg4k
	/Fa15kty8h5qCYmnbqHzTWk8Hq7U0D1DnHNt2bXokPimk/0kMUP4FMc+ldxMNWZt
	KCgqrLkBZ8YmhvtxtuFtXIM6zU2LRlcZ9q1LIeOTVA77EBeViCKgcvomD+IA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798174026; x=1798260426; bh=MH236HlmXAZXqIa/L8wSuVEHY7qC5TYg+CM
	ZGnNxQvY=; b=Jmqb3Nad4FDSNYXcV2tDvVegARY46hWNB4514Oa9YW90kfpaQX8
	0HKHXG1+7vPz88rQK3CNvS7veK6nIWoHQzPpfyLD2TvlwJzDMQAmmtFvXfSjgcwl
	8mkHWkHa3G91xnI5CktFcL+8+QeSb+X+a2rOU+sLki4WaW2n/SPkx8StPByhLqOx
	freZCYZ08COrYO0XXHGPaHxHJnlpAFwCr0mEt6uc+bGx1h/qvtK9Fvyom8qm3UfH
	3jglo/TzG+NBsTj2V8e6z6T0ZY1/JP36Z1EwdxUX+imiD8WybMyDWOorG3lx66D6
	yZYWo2EQpU3ANeGGaV0qoha9gwq3F+BoFIw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798174026; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HFSnxyVsjx+Eylhp0M70SBmkKBDvD7VpN2jmuZss4V4f9sU
	H/GZQrL6Tvy7iW418DngBqKt10lIdN/h3HqNDBKDLbNPkoC0h91ozSm9YFa8lFiP
	MO2Qsw0JsrNRwCnlnhCDii5Wh3BghPkeZAr8C5GUjDw+tm/5ToBjnjoJZ7Tan1qq
	erXi7suRFRPIwOMouDH6e6oAmbMqJ6pHX58zTrsL1CXLcyvsXZmWLfM2BzAYFcpN
	9jEFhwhW26kxjzYAAr0Vo0MWcwVAwaV9wMItpSMGuYZ6z3KpfCZV10okktaqdYMM
	ra6UqQ1pK79Bm0zvys/hpySSP4gly52OZTFIR1Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:+6CT/xnMi7HoX04nmHDChSK+6qebaIQ5UOfXmJA1178=:pKxrDvcJLaVDEFmjJz2Y+QETlhbU/+PLDDfw6R8c0KE=;
X-ME-Sender: <xms:SvUta8R8oSZMAalGSgPrAp-6xYX_OZju77qWL18GNHqeAyKD-EH39g>
    <xme:SvUtaxMvXDfwS1uUEIZn4Qunp1digTGT73GjJ-WtL2xj7AjqvUGdI4F7PibaLAOPZ
    NKsbkw8U8YPMgLV8-QCITPas6K7CeOWJHIgu9cbc-ne0_g25wLQSGU>
X-ME-Received: <xmr:SvUta3MljXhdHmA_v_geE30etyrwfDvT4OUcYgu9b4qSZk64nHHm74aOvKcvbGszmlJ1_8on7UPFTGL3FfjRCxPHs12Y_qvfgA>
X-ME-Proxy-Cause: dmFkZTFyPP24v8CoZJuq2w27H5hthGjuK2BGk+2GjvSdoHUCtKhpxfED44aJNhuihRApBI
    lrji37K1GSZ5kec0vVAGcNYmXmSwnjuJ83fgQjpSth+GcIXxvgP8jgwKK6lSX/Q5YN2u+M
    //VmsfcVCXzzpRZJ9l/uK9mw49eURzeLeFhJZ5FfKrTZ73IrMfN0eUb82hLvr1haYJ9baV
    DGOfVQdp5nsh+WUoiZlcwt5q3h3UJawXZ9xrZfaSZyJ6bvn+TnkqNYYPIktn2PJJ+tglg1
    ZaSJODzxL7OPSlSmNyRmcQDMJ6Jmy+D7eXpdwJSQnzJ9otwRVwQazkq6RZLdNoJ6Ulujgk
    fd9hrC++AJ4l1wRUWwiQHBQZd23aWKltylwa49QWIIJSzNJMajDIB+lkmqyWrd1zuw79IL
    d+smD+IgMXB/Rg3lugHK79TyV/88Vhl8N+3tdvuEZIAWPBKdTMtOrZtdG4lZayMnUz1APC
    3BFF9Sx/0gs293uOk6QnbYDElQYuJLAI42nqRe5myRh6R3Oig808PCErETbFvA83PUAwyT
    PMo2x57xOjonoIrQUzI9Oh7gBnNVESJyeeh4vb0z+dhOc+4l20+6caGtaVK+xeD4dHPuTk
    hhObdPM4MvGA4r9QlQ9slRUkdaTaV78gEHnb6Oaf3C5Q9YOnR4uiGQ7x8ODA
X-ME-Proxy: <xmx:SvUta5vHjExMYOXj23K4T6FXz3Vf9DPwfHcO6BF56IT-EgYocjho2A>
    <xmx:SvUta5W6i-rupoPQrKDKgrup9wcLJ9i4DSqTsKN241Gixx7EsMk2kg>
    <xmx:SvUta5vQDakbhHTpWxcBCNa54MGMMNlgRcAdHrzFP57iXp1md-9iQw>
    <xmx:SvUta9UdBIuOSPGEcb5bSDAN_qSqdUcj_-T7kROz1jCiSjWJVNsVRQ>
    <xmx:SvUta_3lLg6clmLlJaVnZjjmeJw30xgLfEhWwy5K4bVQcVQ0JNidI_Ww>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 23:47:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Aigeus <info@aigeus.net>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] apply: reject /dev/null without a mode line
In-Reply-To: <20261224174200.3b2b025531ff@aigeus.net> (Aigeus's message of
	"Thu, 24 Dec 2026 20:39:15 +0300")
References: <20261224174200.3b2b025531ff@aigeus.net>
Date: Fri, 25 Dec 2026 13:47:04 +0900
Message-ID: <xmqqzetu2chj.fsf@gitster.g>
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

Aigeus <info@aigeus.net> writes:

> gitdiff_verify_name() only recognizes "/dev/null" on a "---" or "+++"
> line when patch->is_new or patch->is_delete has already been set by a
> "new file mode" or "deleted file mode" line. Otherwise it passes the
> line to find_name(), which strips one leading path component and turns
> "/dev/null" into the name "dev/null".
>
> So a git-style header without the mode line:
>
>     diff --git a/f b/f
>     --- a/f
>     +++ /dev/null
>     @@ -1 +0,0 @@
>     -1
>
> is applied by renaming f to a file literally named "dev/null", and
> "git apply --check" reports no error.

That is a bit unexpected, in that a/f to dev/null with -p1 (which is the
default for 'git apply') would rename a file 'f' to 'null', both at the
root level.  In any case, we do not want to see a removal of a file 'f'
turned into a rename to something else, no matter what the name of the
destination file is, and this is worth fixing.

> The same two-line header without
> the "diff --git" line deletes f, and with the "deleted file mode" line
> it deletes f as well.

Yes, once you (a producer of a patch) claim that you are creating the
"--git" variant of "diff", you must have the necessary extended header
lines in your output, and we should be more strict when reading our
input.

>  static void git_apply_config(struct repository *repo)
> @@ -946,6 +948,20 @@ static int gitdiff_verify_name(struct gitdiff_data *state,
>  			       int side)
>  {
>  	if (!*name && !isnull) {
> +		if (is_dev_null(line)) {
> +			/*
> +			 * The ---/+++ line names /dev/null but the header has
> +			 * not (yet) said this is a creation or a deletion.
> +			 * Remember where it appeared; a later "new file mode" or
> +			 * "deleted file mode" line is reported as out of order,
> +			 * and without one the /dev/null is unexpected.
> +			 */
> +			if (side == DIFF_OLD_NAME)
> +				state->old_dev_null_linenr = state->linenr;
> +			else
> +				state->new_dev_null_linenr = state->linenr;
> +			return 0;
> +		}
>  		*name = find_name(state->root, line, NULL, state->p_value, TERM_TAB);
>  		return 0;
>  	}

OK, so you leave *name unspecified yet upon seeing a "---" or "+++"
line.

> @@ -1388,6 +1404,8 @@ int parse_git_diff_header(struct strbuf *root,
>  	parse_hdr_state.patch_input_file = patch_input_file;
>  	parse_hdr_state.linenr = *linenr;
>  	parse_hdr_state.p_value = p_value;
> +	parse_hdr_state.old_dev_null_linenr = 0;
> +	parse_hdr_state.new_dev_null_linenr = 0;

Do we count real lines starting from one, so that 0 works safely as a
"not yet set" signal?

>  	for (offset = len ; size > 0 ; offset += len, size -= len, line += len, (*linenr)++) {
>  		static const struct opentry {
> @@ -1436,6 +1454,38 @@ int parse_git_diff_header(struct strbuf *root,
>  	}
>  
>  done:
> +	if (parse_hdr_state.old_dev_null_linenr) {
> +		if (patch->is_new > 0) {
> +			if (patch_input_file)
> +				error(_("git diff header has \"---\" before \"new file mode\" at %s:%d"),
> +				      patch_input_file, patch->extension_linenr);
> +			else
> +				error(_("git diff header has \"---\" before \"new file mode\" (line %d)"),
> +				      patch->extension_linenr);
> +		} else if (patch_input_file)
> +			error(_("git apply: bad git-diff - unexpected /dev/null at %s:%d"),
> +			      patch_input_file, parse_hdr_state.old_dev_null_linenr);
> +		else
> +			error(_("git apply: bad git-diff - unexpected /dev/null on line %d"),
> +			      parse_hdr_state.old_dev_null_linenr);
> +		return -128;
> +	}
> +	if (parse_hdr_state.new_dev_null_linenr) {
> +		if (patch->is_delete > 0) {
> +			if (patch_input_file)
> +				error(_("git diff header has \"+++\" before \"deleted file mode\" at %s:%d"),
> +				      patch_input_file, patch->extension_linenr);
> +			else
> +				error(_("git diff header has \"+++\" before \"deleted file mode\" (line %d)"),
> +				      patch->extension_linenr);
> +		} else if (patch_input_file)
> +			error(_("git apply: bad git-diff - unexpected /dev/null at %s:%d"),
> +			      patch_input_file, parse_hdr_state.new_dev_null_linenr);
> +		else
> +			error(_("git apply: bad git-diff - unexpected /dev/null on line %d"),
> +			      parse_hdr_state.new_dev_null_linenr);
> +		return -128;
> +	}

These are way too wide and too deeply nested.  Can we turn these into
two calls to a single file-scope static helper function or something to
make them easier to read?  These two deeply nested if statements share
the same structure; only the members inspected ('.is_new' vs
'.is_delete', '.old_dev_null_linenr' vs '.new_dev_null_linenr') and
some message pieces ("---" vs "+++") are different, and parameterizing
them when writing a small local helper function should be trivial,
I hope?

Also, an if/else if/.../else cascade where one arm requires {braces}
enclosing multiple statements should enclose all other arms, even the
single statements, in {braces}.

By the way, is Aigeus a name that is in line with the sections [[dco]]
and [[real-name]] in Documentation/SubmittingPatches?  Just trying to
make sure.

Thanks.

