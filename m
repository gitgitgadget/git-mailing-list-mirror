Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845886;
	b=oyYJo3s1A7C2nlwSDpx7YsSMi90xKXRIQtFU7zBtCL0ffDOHgPCnHtCVUiKsnsHMI7rB
	 DPUWksaCR/Sml5WWTFo136+wqP6m5YiezdhpIqg8LmRIHJBO9+5TmaMqmBf33lC3ujNev
	 9DZCmI1SpixA8RuMEd8KMxCM9/dSCgvFpFLo5dzmkBevrlpEoyQN9Iv+NXzTfdTFxpoEI
	 FmuIHIPeO4Fh+/Dd15qg0Sz2pJIUH94gayg6hHbIVGoyMnYQWJSA5ehCv2G6CukqNZpwy
	 LQXkIZzNIOxxikvtkEH7ykerwWdHGXz/XhsYpmZ8b9j/xu7LFAgzdg41TB/da154Meg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845886;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=JXHTJ5d7cNuCEb7X41Rxo5Ssx3Pm2NP4vq4KkuRrzuw=;
	b=RHcnBco5GrtFG4tuZuyFYbAkGRuk5orzpFFgJbsXTo7yiKM7iyY45oMVib7raqdxI+IZ
	 bddr87154z6/gXwmYO/zeRMZDm+nXM+Rpked+d5x4EQagP27rdOjXZ1HPAg94mLM+/y+h
	 o71p4s53CQJleMXXG3iLcaLIdny+tmMapBGwrsNepNtmieBE96WhajgfV/3//TcsGEUCd
	 2A3d8R19O6bPM+WMtlKn5Ddjl9atqRE/kjjSjpMc1/2eHjT9jJE9NQuWHAbIGWUvqftKQ
	 b1jqGbtcuDsIXlC9ksKqteC6WWKUsaQH8hfiFM2qVH1bGjCwA4wnrFgTT/Fy0UXA49w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XCfVfSEf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LJIeyEY7;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269DC606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 09:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XCfVfSEf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LJIeyEY7
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4ADAD1400485
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:38:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 04:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797845885; x=1797932285; bh=JXHTJ5d7cN
	uCEb7X41Rxo5Ssx3Pm2NP4vq4KkuRrzuw=; b=XCfVfSEfvwWb/Ie6CcFoV69WHu
	R9C1Wup2SUpzmJDYIULBmu67nCs/IIZ8gKCOppORnHazN4BnKQNFmP1jk+dg7CMe
	6IILyLR0i6L/hE71kl9HaPvhDYOrQ1d7Pe2X4LVnobRn0fBV3ohRhqotXH21UFje
	2D0xG669d3HilpOCd+z6qRab+oxPHvlEyXXuRLkuKqoIIZzyqsyNsPRgj08K3ve8
	HvbLEIumUEFZuf/6J3w/njx1+//HTNwF9GvYNARWOZ/UO5gmMdHKcL7XQ4ud4gwT
	+MSiQ5MNGyu+SexiFEe2Wu2uXPr5QIGSfJm9iHzb8tl4jySlo/0wd4GXuxeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797845885; x=1797932285; bh=JXHTJ5d7cNuCEb7X41Rxo5Ssx3Pm2NP4vq4
	KkuRrzuw=; b=LJIeyEY7yabjHDczm3L9bfQ6OE2nkZxi4OZntSycNxOGMK83rp1
	lvPFG9vyoYxZVK1r/tXLvK0VF6vuX8vh9nCqeaqPhIVnpSQ8MrV+/bKBe+SMEnHC
	g6vXLj+xXzgKta+xApvIVpY88v7gYkbTEBgy1Vh0iIdMBoEmd32j2SVqu0E+0D+2
	+xp5bUQk6aai58mYwbO0JcuFrQ1HMMyyxMBsB+nasZeGxFgopICq4EoANNmHL88w
	oWkjNz5GClWHg95vvl2QfHmFsNoIitDtVo1OoY5NqIX8ByBm9X20xmxC242UbTnI
	cZTYUva+GIj+hIe0s9hWiBqajRz5Su+Ie6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797845885; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mGWRrVrjx1uZMbb63b4vqw4oLzLviRsaIukDksfVgakxU8A
	7Iji47hPgYoW9jUu07ouXnIJs7nHTTrNgYFRR2GgyDu6xMohwVNyH3x8lPJOf/hH
	4JP63nBmy7X/wHItz1J+4RMeKMn9+1c0GKBTB3iYRutu5Qntz35QuEnWd1cHNWZ7
	hdMt07f4siJ1E+gdfqkh5S+zcUEAC2HFayjrnjnu6ufG/tTL1YITi9dlxF/yQbSq
	ZRIfDYXIazTVmZMf9BxF5AMXkITW8hf0QLrhrn0uH4+lDpts+so10gxHKtpHzpx5
	IYyFkRycgeVDmzSoTYKtPbLEGjogcIic2AY9bJg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:cEg357X7QwlY8RR+JDzbcAIVKUBQ6BkWJvspCBeKcqc=:VxAWezYrbBMpf6TNzWGQT6BSVCWsZK6+JEOvcEUp1i8=;
X-ME-Sender: <xms:ffMoaxmcDBNbpEsoKZPYmydXRN4llCnFfrf-GUP0CVCTEHNxhKE3PQ>
    <xme:ffMoazvT1SDkfWCLvcfnWnJTBa4SZ2tq6LJk1lMc0ca2tPP35FkygxZ5-l0WQOhP-
    Rbhdk1uy1TrBDS7s5KUkcG4xw8Tadt2bJzgHLnzj9Lk2SzjXXBVBA>
X-ME-Received: <xmr:ffMoa_-ESJ6nC4HIX4FTu7PxWN-MPWmJPhJ-orxfe-DaKN8HQPr4NcxpvgyIPtTL5nxH8oXXANBsTfP5-ZgFjvXlcZ30O36kFg>
X-ME-Proxy-Cause: dmFkZTFLG+zAeZXnOGcFOQREYuXH2WlPhzJSwjaKp53PDRjmJuM/EiV3iHwye/EfNz3A2y
    OvCsOST3ms/VEGVt3LXE+PotXaUWw4jEJrpbsvFIS1fJDDo7LGIAZxlUy8iRSrc6Rbo8si
    e0tMltaYf1wAOtyWw/cSuOwy5H8FuRP1nm0FSc543hiyRhQ3ks8/g6q/arcYrFujep+L7c
    mDeMZlRMFa8dbJUVLhbBdPBR6gryATm8HVzWFsNHH8INAnhTKDMLcQSTTjJmXYTlhaB3YK
    AcOrHcl5gELMXPdA/Qh9Tk4NloNSZmopAXlhrsrRTyCej6igHH45U+YmQbYBoloqhbuOag
    unTsrT4w8j2uyjwmo5gH6yq6gIsoyj4UxVXl3rItODe19v1qAQZRj6ircaBXF3HApVlhNz
    taqW/jpJSEMK/HzVREu2BDMCEBEAy2jfkHutavAlCZXrnLzWaJrT5NEZYT7WXbl7OO6Oh8
    huFcD03vxc/5ZPdY85MoSZSCscWHEVQv5hS3gpSQ6zYhTM1M2/p3VQ2VbSpQGuJtHCJ25M
    WeJXQTZFP6WkzyurkZZ57vSa6nJWY1rkflUi/J76q9cjIn5SIXamGOH2nm3x5aLGJ4QcVt
    q0+ajqBFxyuYoe/TNZy69Aes/FB19pVtLfcOmJhG/chZN8QCfgWQqHqSGuLg
X-ME-Proxy: <xmx:ffMoa9PkEs-lWN-8OVSG6sisXOX5mLsL9gZ1s-oWGGLu6k1p9zZYiA>
    <xmx:ffMoa9G8OkaNgrFaHr9ayN4QOLhxrwBmbaVZ9skVjdAcFZZqyI4FLA>
    <xmx:ffMoa7SETv-DFSYms-oRQ0QXtHWo16Thyjx8z-YLxM9WJg6k7ptbSg>
    <xmx:ffMoa6uA0QMT00ukL-KQwp_Vtwsw5iQdQkenkc_jnaHuv1NullWc2w>
    <xmx:ffMoa4fNFYKn8E21rMJD9HekkCdaw3nf2iasY9lV8jLy8sfA7mWm4Yrj>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 04:38:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Harald Nordgren <haraldnordgren@gmail.com>,
  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 1/2] remote: reject "upstream" @{push} to another remote
In-Reply-To: <fa8273a746626e3f2366d0c5c8c3d719b462e0e0.1796726864.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 12:03:15 +0100")
References: <20261119055726.774485-1-gitter.spiros@gmail.com>
	<cover.1796726864.git.gitter.spiros@gmail.com>
	<fa8273a746626e3f2366d0c5c8c3d719b462e0e0.1796726864.git.gitter.spiros@gmail.com>
Date: Mon, 21 Dec 2026 18:38:03 +0900
Message-ID: <xmqq5wwndldw.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> With push.default set to "upstream", a branch whose push remote
> (branch.<name>.pushRemote or remote.pushDefault) is not the remote it
> is fetched from cannot be pushed with a plain "git push", which dies
> with "You are pushing to remote '<remote>', which is not the upstream
> of your current branch '<branch>', without telling me what to push...".
> @{push} for that branch still resolves to the upstream, though.
>
> "git push" checks the remote in setup_default_push_refspecs(), but the
> "upstream" case of branch_get_push_1() does not look at it at all.
>
> Make @{push} follow "git push" and fail when the push remote is not the
> remote of the branch. The "simple" case has compared the two remotes
> since eb26c3a044 (remote: resolve "simple" @{push} when pushing to
> another remote, 2026-10-31).
>
> The users of @{push}, "git rev-parse", "%(push)" in "git for-each-ref"
> and the comparison requested by status.compareBranches, already handle
> the error, as they do with push.default set to "nothing". Until now
> they showed a branch that "git push" would never update.
>
> t1514 had no test for push.default set to "upstream"; add one for the
> usual case and one for a different push remote.

The proposed log message feels a bit wordy for what is a focused fix
(and the final paragraph narrating the t1514 tests can be dropped).
Something more concise like this would tell the same story:

    With push.default=upstream, "git push" refuses to push to a remote
    other than the branch's upstream, yet branch_get_push_1() ignores
    the push remote and still resolves @{push} to the upstream.

    Match "git push" by rejecting cross-remote @{push} in the
    PUSH_DEFAULT_UPSTREAM case of branch_get_push_1(), as eb26c3a044
    (remote: resolve "simple" @{push} when pushing to another remote,
    2026-10-31) does for "simple".  Existing callers already handle the
    error as they do for push.default=nothing.

> Reported-by: Junio C Hamano <gitster@pobox.com>
> Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
> ---
>  remote.c                  |  5 +++++
>  t/t1514-rev-parse-push.sh | 11 +++++++++++
>  2 files changed, 16 insertions(+)
>
> diff --git a/remote.c b/remote.c
> index ba377efae8..dfb82bf21a 100644
> --- a/remote.c
> +++ b/remote.c
> @@ -2109,6 +2109,11 @@ static char *branch_get_push_1(struct repository *repo,
>  		return tracking_for_push_dest(repo, remote, branch->refname, err);
>  
>  	case PUSH_DEFAULT_UPSTREAM:
> +		if (strcmp(remote->name,
> +			   remotes_remote_for_branch(remote_state, branch, NULL)))
> +			return error_buf(err,
> +					 _("remote '%s' is not the upstream of branch '%s' (push.default is 'upstream')"),
> +					 remote->name, branch->name);
>  		return xstrdup_or_null(branch_get_upstream(branch, err));
>  
>  	case PUSH_DEFAULT_UNSPECIFIED:

Earlier in branch_get_push_1(), remote->push.nr and remote->mirror are
checked before switching on push_default, matching do_push() in
builtin/push.c where explicit push refspecs and mirror remotes bypass
setup_default_push_refspecs().

Inside PUSH_DEFAULT_UPSTREAM, remotes_remote_for_branch() always returns
a non-NULL string (the branch's configured remote, the sole configured
remote when only one exists, or "origin"), so strcmp() is safe even when
no upstream remote is configured on the branch.

For every caller of branch_get_push(), this new error path is safe.

 - object-name.c:interpret_branch_mark() either dies with err.buf or
   returns -1 when nonfatal_dangling_mark is set.

 - ref-filter.c:populate_value() leaves "%(push)" empty.

 - stat_tracking_info(), resolve_compare_branch(), and
   format_tracking_info() in remote.c all handle a NULL return.

Looking good.
