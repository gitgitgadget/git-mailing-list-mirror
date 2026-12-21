Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847088;
	b=bHZK0D87kpXjGk5nXg8JCIJh+jYRm37UEXj6UHI4Uqvo2SL1Zfw+7+Jawmo6i5+1930q
	 ++9hUM6LwW5q1NSR7wo0cJPDbFMWwcDzcIDQXwWDur7V39pevRdCCdXcg9f+js1XLzYrx
	 19TR1Zvv+/c1KiTKXW+iqOfnFBdPpZGW/FeLGQc05WdslK08VzQhdq0DzYobaLlcsMztM
	 I6cBoBbcItOIxIZusiYTxLS+JX64NDGrik/Tfx49MFGsjo6mHXNrmNYWNMkODVLM3Wq8j
	 Vlbp8jVgYyAIxAUaNUBE4Xw/Hs8wgJ5WQqDGMoVZfa2L0+8oqOUkGBGkLl0q7jGCK/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847088;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=h3TWuWroW7dBbNuL53QWHMWFivenFQs7DGrqush6iyk=;
	b=GjUGtNxEJAcQ2imHy/N3WwcBA5MznWo8X/Dk5HRCVCfstA1jHFBlVeblHM6L0u8asqqb
	 /TkI8mqiHJiIgGpDTWEWfFqW/NyOdOqeVs8fUo3c+NAV/lluAZvtWtVhDAVvE1ggS9C7X
	 x3Rx7uyzA1rjvdbdQxyoTOWkn5ACRbQifMhHNrERkU5NUKT1/PLopbpYi8fgzzSLbU0q+
	 BimP+X7zThqX8G13+N2q2rZQ/O2c2hWWhCnXDCO52klM669fCOQcFRfyNC9FFPVqdByC/
	 rNmZSKbPLxnBAYvdjK+JCXq3rmJlHDLtwKaWwWx8VhTB/0m5CTUWW2jT/ZRZVs2UFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=c4tWjXSA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LfkJDray;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091C6606A339
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 09:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 091C6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=c4tWjXSA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LfkJDray
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 450C3EC0683
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:58:07 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 04:58:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797847087; x=1797933487; bh=h3TWuWroW7
	dBbNuL53QWHMWFivenFQs7DGrqush6iyk=; b=c4tWjXSAItBtE9S8sBa8KgOwAt
	HtxZ1GrWjufGDwzSxt6DXQSAhr2QPF7g8Zf+zG100WBOp7dSRz+xcJ1LgZ7LlKjJ
	vforzhhUv3oLhNueUOmlNzyICNam3bexZ4iwwEsRjHFspbjDXh8xyv2XcBq1cHZQ
	D668UU3ppqeJ7CikkwvsA/ZjXqdkMQxwgRB1H1zu0Blgp0Tirgbknu8+xWuIdkpj
	DkDimfqUJCUkd0HSMXpxmYYHMn6xzXrGnIT7tL057c19l8IjaoBmErawGowX+Ah8
	qAWl1n0sf0mcHiSc5G08ltEMvpVaXODtZ7mKNUwhoMF3TXXI+DTE3EVijT9g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797847087; x=1797933487; bh=h3TWuWroW7dBbNuL53QWHMWFivenFQs7DGr
	qush6iyk=; b=LfkJDrayD5QFs504/bAk4MxXq8ltpScnwuvTrr6ODbgyC79ScHp
	Q6hTY7/Yzgi52A4CRAF5es+Ub+vdYorK1/55sO2BfRAzy19HpMQ4HyQyNl5scfnC
	iwOEeZXb+hLQbFfNgVE7jkgTK9FHATsBFCTYm1X+HjCYlW1sFIG3Upay/kM1DLnh
	104iPbS0er9xw1cRFz4ZcUBRYGwC9fuPi0k++J/3H0OA6Kwv767sSygrHI+n357Y
	p+h6MGD4je5DPnONFmqFwTRd/cod1t1wu624aM2/tdXyl35iytI0AkQ4ayKt9VYH
	FgaXjPy3LDQQ3GYjAX8N4VAkXQjdgX2mV3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797847087; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hfv3kPHP9zGZjCqT5/hzixNzZCDKsm91eHSQKz6eZIPbq8I
	uXLGsaytb6TIr85CWCYvTK5z659AsK1iysb6SGtl82bbcY/9eExx8FJKTIuAHAny
	byLXGJdYzlSv/90d/uEcT0L+W1rTqVqa9/0+RU03pmUNYSOyuEHiWDyF0AHAVAtv
	kQdwpMTPJIdWnHsLqjaey+CMgmvvA8VhdmGuC2Hubj280MqxGeE7HLeQhN+AqjYf
	aiON+Dqx3Tr1k9RfByHc4eHrQyhwviwNRsfOU6m0ndExkMMMS7N8g/hyM/MsQ+43
	nB92thnSUatImyKibTOdxIXsfUR+2isMN01LsuQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:yJ72Xo7lwDiK81Qw8TsZGq816a4YGFGKcUuOLjRW3vk=:OVcG8nGzjBLQTZqGnsmgxy/12r82/4ORNIau9sz4mn0=;
X-ME-Sender: <xms:L_goa6I9hbnb2LDaN0RHD_rsR_Isx2z4Bp5an9cqADIs_Mo-B2K2Gg>
    <xme:L_goa5CwnxsYHJrmQ7a273OYK0JW85GhnhLE9HKLB0kT_2IgSiuJYaKoT8wceWpWV
    IKS-LrxTSfmKLRwz8BfZhryXtjCQy2tTB2caeFVxx9gYYgzB1EjaqE>
X-ME-Received: <xmr:L_goazAgcoNewoBz5t6EBqcjkeqwiq3RHiucvcfXgL6e0H1OmjKsOYImnpAOsntoTO11kLAXAnXBp9iENzIyidoTk9J7WFEzOA>
X-ME-Proxy-Cause: dmFkZTFG/wkocDB04QTgp1p9JNEP2X/58MsjRsraXo1KoUUJsSywo85NxqSXi1siQZpi6i
    aY5QOfVEtI+4bQXOkT85k+CwEvz0Ot7MKpAYcZH6chQp+4xOmGLiDDNDPODCYGE8aH3VoA
    eGebQaJIn5q+Kg3jvgVjMuvbZa1tQA4FnQvhD8tp0DMBxKtG5E8fIIkLUGSMBdKUtB4HEj
    NMUKTJCdDUCRmzAlS+aiycGfNWSbnpzMUg82TUsxBuw6amc/B3Hj7ezkh7LgO9T2NGzDZo
    q9BbQ7Fcd1yft8attSTu2RwNcA7BSZT1A0ta1r/E/Y2qdXkzYaYOd2de6hl5rO0WzIgKr5
    SJm7S06Jhi83ljRyWW5lGlz+n6JI6fd8U5XaUfAgziSqt2o4mjFS1sH0TNXRnR8XHV+vLp
    YsStjqniIMP6oEgv9SCwyA+2G5AfXWApivTs5tlSVAxltLN4EwLZ9Bw4R+wpHC6F9YUUii
    Y0b3oWHH7cTMoOAJCRZnF4KZnQbr+Sqw4QvQAXbqa4fD/9hrJhbxAkP4iQXRPEcfKm8nDT
    3X6SA6veHjOryFZJbjE06Rx3zgY6Veg2Rb3zV9TXEXjcDAngSksOd7yUhkXzuZ1NuMuvlS
    dZzxOhcOPel1SpOlfNIi5qOrEkHaRKRHxTMzMQ0cV0qbOoQPt25KjomU6Tiw
X-ME-Proxy: <xmx:L_goa7D-Y1LQKPu4P_YAibtUeQcLKC93YtdfX5INUXFE2nFPU9JCww>
    <xmx:L_goa-pNu4qoBkhTl3QIj2h34fF-co3ywGnUYfUtQwqNre3L4hIz2A>
    <xmx:L_goa1nCdB3WYnBMB0zprSuoVVSpEG35WlO-2JkBO1Ds8kbkkrQBbg>
    <xmx:L_goa-z9lx8KLt03xUdDmRayeCl2GO7jeJCkWxznOGYTbl0EtaILnQ>
    <xmx:L_goa-ScQeZhdaA8bNV8GV1BuZUnw61wYilcUxg_BKi3T_59akLF3m6V>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 04:58:06 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Harald Nordgren <haraldnordgren@gmail.com>,
  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 2/2] status: reword message for a missing upstream
 branch
In-Reply-To: <a1d428bd0e7ee5a0e69e1ce8c8293d2f638ea75a.1796726864.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 12:03:16 +0100")
References: <20261119055726.774485-1-gitter.spiros@gmail.com>
	<cover.1796726864.git.gitter.spiros@gmail.com>
	<a1d428bd0e7ee5a0e69e1ce8c8293d2f638ea75a.1796726864.git.gitter.spiros@gmail.com>
Date: Mon, 21 Dec 2026 18:58:05 +0900
Message-ID: <xmqqwlp3c5w2.fsf@gitster.g>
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

> Clone an empty repository, make a commit and run "git status":
>
>     $ git init --bare empty.git
> ...
> Leave the short "[gone]" label alone. It is untranslated in
> "git status --porcelain" and in "%(upstream:track)" of
> "git for-each-ref", where it is documented and scripts may parse
> it. It is translated in "git status -sb" and "git branch -vv", but
> under the C locale it still reads "gone", and recipes like
> "git branch -vv | grep ': gone]'" are common. Rewording it can be
> done separately.

This log message could also be tightened quite a bit without losing any
of the reasoning.  For example:

    When a branch tracks an upstream that cannot be resolved, "git
    status" and "git checkout" claim the upstream "is gone" and advise
    "git branch --unset-upstream" (since f2e087395b, 2013-08-26).  After
    cloning an empty repository and making an initial commit, however,
    the upstream was never created, and "git push" is usually what the
    user wants.

    Because Git cannot tell a deleted upstream from an unborn one,
    reword the message to say the upstream "does not exist" and suggest
    "git branch --unset-upstream" to stop tracking it.  Also suggest
    "git push" to create it when @{push} matches the upstream and either
    push.default is not "matching" or the remote has explicit push
    refspecs or is a mirror.

    Leave the short "[gone]" label untouched to avoid breaking scripts
    that parse porcelain, "%(upstream:track)", or "git branch -vv"
    output.

> diff --git a/remote.c b/remote.c
> index dfb82bf21a..e0c35b59df 100644
> --- a/remote.c
> +++ b/remote.c
> @@ -2542,6 +2542,47 @@ static void format_branch_comparison(struct strbuf *sb,
>  	}
>  }
>  
> +/*
> + * Would a plain "git push" create the remote-tracking ref "upstream"?
> + *
> + * Only if "push_ref", what @{push} resolves to, is the upstream. That
> + * rules out push.default=nothing, push refspecs that do not include
> + * the branch, and pushes that go elsewhere, e.g. a mirror remote when
> + * the branch tracks a branch of a different name: @{push} does not
> + * resolve or names another ref.
> + *
> + * Even then, "matching" only updates branches that already exist on
> + * the remote, unless push refspecs or mirroring override it, as in
> + * branch_get_push_1().
> + */
> +static bool push_creates(struct branch *branch, const char *push_ref,
> +			 const char *upstream)
> +{
> +	struct remote *remote;
> +
> +	if (!push_ref || strcmp(push_ref, upstream))
> +		return false;
> +	remote = pushremote_get(pushremote_for_branch(branch, NULL));
> +	if (remote && (remote->push.nr || remote->mirror))
> +		return true;
> +	return repo_config_values(the_repository)->push_default !=
> +	       PUSH_DEFAULT_MATCHING;
> +}
> +

The early check on push_ref rules out every configuration where @{push}
either fails or resolves elsewhere.  That includes push.default=nothing,
cross-remote push.default=upstream after the previous patch, push
refspecs that omit or remap the branch (including a ":" matching
refspec, which refspec_find_match() skips), mirror remotes when the
branch tracks a differently named remote branch, and a local tracking
branch under default push.default=simple (where tracking_for_push_dest()
finds no fetch refspecs and returns NULL).

Once we know push_ref equals upstream, calling pushremote_get() with
pushremote_for_branch(branch, NULL) should resolve the same remote as
branch_get_push_1().  Checking '.push.nr' and '.mirror' before
push_default mirrors the precedence in do_push() so that
push.default=matching does not suppress the "git push" hint when a
configured refspec or mirror mode overrides it.

Sounds right.

> +static void format_missing_upstream(struct strbuf *sb, struct branch *branch,
> +				    const char *name, const char *push_ref,
> +				    const char *upstream)
> +{
> +	strbuf_addf(sb, _("Your branch is set up to track '%s', "
> +			  "which does not exist.\n"), name);
> +	if (!advice_enabled(ADVICE_STATUS_HINTS))
> +		return;
> +	if (push_creates(branch, push_ref, upstream))
> +		strbuf_addstr(sb, _("  (use \"git push\" to create it)\n"));
> +	strbuf_addstr(sb, _("  (use \"git branch --unset-upstream\" "
> +			    "to stop tracking it)\n"));
> +}
> +

Returning early when ADVICE_STATUS_HINTS is disabled avoids calling
push_creates() unnecessarily and keeps format_tracking_info() concise.

Looking good.
