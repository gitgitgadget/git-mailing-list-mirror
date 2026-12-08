Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720240;
	b=hSNpkJyLnjceacurm6+uq3h5u07zKuWyEVAUSPKRiTSnNaBKEJWQun73D+SMBHl0QpIn
	 4HEabl51F8feAfw796Ei7cVeRpRTRGfOVTd8vu0OaRzgzd53O2pm+7Z7ziVmdtAPfx5PV
	 JFlT9tRP/JZiJRtjHaXGAnt6ZvQODpYsj8BatP1gjCsjCuCbiMUpqWatezNNEl68kA6SB
	 xGHEljQJPv+ZOE7xIU1F8sdyYe3rr6m9IU8HgNZrdoMlEnBpy584TOfAmr16z4HHKIE3x
	 1nHQFN3iS8/POKTM5MFLpeV/6ZaUO2JwYPhP/TP19SRzAYRxjbuuz/7DAPwnKi+Dz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720240;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T8v16r34EBsi1hlFG8yhySbIyisegrajCndMtoTYrf8=;
	b=4elqk4PLLmgMoWfuQilrkKZJlEQBEKwp+ZznB7/EisemeMZ4vgw4HTBvNUEAfwu41xj5
	 71QI+kXbgnvtrls8D5Eu6biMSSx0iRWoG4Q7bEuiWtUGs5CwLpSyyYaM8/iouxPazvJmd
	 +aO8xr5byqL8JN2BUhLiHYekZjduTsIYDXxD7qBpEIDDTkE5e+aA4wDP/HncUIEb5oStT
	 ZNywEPV9JjdKIaSr4CWuryPiV61/25FPxD7gRXN7ZTbvdaUXnt9fqIWqKszuTkObElHwK
	 yv05v/L/UkDvjYod6GxHARt/fEwD5kZ0Tl7FM+GJSXRzXSMzR824M5Sez+Dgozy1kxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hX86qKYy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2t5K9hvC;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762D2606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 08:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hX86qKYy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2t5K9hvC
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id D8FC21D001A6
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 03:57:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 03:57:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796720238; x=1796806638; bh=T8v16r34EB
	si1hlFG8yhySbIyisegrajCndMtoTYrf8=; b=hX86qKYynz1l1q6TCGr+EK34QD
	EJ8AsaKd8G5LHOOWFAB0PIfxzGsxWY0rqrILh5xf9CN4BoBG/zExE7A5qE2hPCUu
	rQx1Fb4+I8N4AW3J1gqpKU8mJtUlIdT/VxDWnI3jMq4i4EDJoc2cv1dZy4n0bBUG
	716DGqRb5dVATcbn8lCu+Rxa9YgUAdTvQaTDn2kP5hNBjYH1tdF5p8ASltUGdXhv
	DYVSbaLzK2ofyE3GH6rKY1gZCQ9Zgr+4DMXNkEUg/iBSkPdGK4PBKmqal+3md20v
	s9CPrczbeO/WppbNvOtDuuB/3Aoh2G7SwAvDGmeElVCCBzECf8CKGdlIZLdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796720238; x=1796806638; bh=T8v16r34EBsi1hlFG8yhySbIyisegrajCnd
	MtoTYrf8=; b=2t5K9hvCSjKgJ2JrZIWBJUC1NBwb08BAs1b9dMjdl9x6Gr3SLHw
	6ybtuJIhNWHpi5FJ1e5wehgAezetJbHJvyW+3Y/LDNeCqbvv8nBTUgYYLl+b6XYu
	Lh7EV2+yUt/rPjodlDP/NygUZcsR6AEbOcH7ssBXUVHg864rYmuMRqt6pDFDOi4t
	My732XVRxDWDS6w3nruhcySWF3nkIbAqISHSGz7ehrJZJhwHFl2yNFKwXqmtRgag
	N67HmrKN23gNNyTda6pdGaT9ecCiVxUGUq767JvyH5gC8LuAnIfRz0b/gSQlTJ2S
	5OV1nUkvv08BFG88L6PWlbfq6N+mBHrsNKA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796720238; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XkwvnnASnpMXjt+Eqw4pl4T/wq1Azn+cV/7mJvPPWWTvmCy
	LyNm1R813eq8LJTpCRFiaNWPuwtSU+ISV9FHcul6hfUY1NRjtL4xp+ZopnoUFOaT
	h4Z1+ApT0eR0iJgmof0YHHYAiru2hduzIxXmzucaJJXaC7E2to2MwhWkdXfIYWX0
	+VxOfViJ9le3dwN7FJDZyLzfOlFV/RbEiHFdq4wLH+SbaHpEyPFB3w6e7RU2pmf4
	7Ifajk0iSv91PxyRT9Y8JRjECVEaR9u6f7qw1TGDiyCFXR8jKGObWIn+ysyjO/Ze
	eb/Cy2InsDs59i/svTBWN5m0KGVhlO+Vcf8gRzQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:c/E4UShot9qxBfuiOd9d1o6GRoz0FjZqCFw3Xw+osV4=:mAUVynBCM9TS8WXf6XbeXJSCpLv4hPYN6wcBVvjpSF0=;
X-ME-Sender: <xms:bcYXay_7_R0r4sxLZGsncaZ5SwofITjjRpboAQmsMk2-jmgNO_o_ZQ>
    <xme:bcYXa08x8kQZq0Uj8hxXAQweRLVqjg6LyQCZ8lk8PN47iYNbLG9Nt3_OcPvxQdOCs
    x_qbcxeW3buv_sGqskFUPLngLx8evkfQNmAhbEYJ3dVRvs8dhAfM7A>
X-ME-Received: <xmr:bcYXa6TUg9W8LsfhG3cNWtH5CZxqIzOTm871bT_yWztyqedYF8vPlg>
X-ME-Proxy-Cause: dmFkZTEQaKYiGAnG2FFCh9fO4MLOqslJJS66eD1KraVN57Si6maNzKco7Zdo8UAXxuSecq
    ESCaf8nroXqoCIFF+DezD1gqBGinS5Uzps2S6nNym9Ud76g5MAThuFifv6eD5CaJuRq/RW
    qIRuEIZpGquIJxskM2WvVZ55PHYLE0lre4u5F+4sbVZO8hvOdl3bvEX6McniHVxavNvrdq
    p76iWOzDSCQMg98Ax87rExp1TC4yjoQR5KqRM447DrUzdtHb2hgFv9y0CEFQZ0NghRHA3h
    9ErHwd6KP1Vkby3QqiUnrT/QC+3GX6aqqgO3pygmWBMxDzI7e6yajUzPjeprSqsvjr0lfQ
    DOt5jRDblAXcJmWioSEuHYWPtkpeCTkcjaoxSJZ3C9XLpIvRZyRFw1gZ8bayjnFGcQk+05
    UTGGuRv5liUtYwqsZlabMOPhE4uRwkJocv9zIMOYG8vK1y0+izmuVOo/dE7tjat6YYjliK
    63TEaxvwF3890uPNMOWg7gfciPWbMnm1nFu4gWHQcijeK6lRrv/jq8BUfW839hGR5NSk9v
    freShCkRliWq54AJdCN1HfkeYsK5AsY31ihXOGetPOXnvRttjPnRoXnXYQobgwj2btiX3C
    ntr2m1rRMIArR/J5UK43hgBCN+GEvNIl1E33aQPB28LmT5shZ3HXz75Iyt/A
X-ME-Proxy: <xmx:bcYXawdQDCgGKTpYn-Do_GeOmBnLMx1LPT49AKA_-RJ-YckEKNLCQw>
    <xmx:bcYXa2AxTT2sF-EAH8JPlRovpQw0HRNPCbHuKs4Dv_H3-lqrWfVIFg>
    <xmx:bcYXa6mlB4toWKeGSYlP2NaFvzhP-rX7mwLE0ZFn6lun1PNL1BSoZg>
    <xmx:bcYXa5e6vcpc2J-jqAGu5Xix4m2Az6lf8cAier69TCkXLA1F-EbykA>
    <xmx:bsYXa8KHtDlZmrRR4tArEDmk4cXHVpGQgDpJol679XOJhBx5Rx3omXiR>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 03:57:16 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 41dcf441 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 08:57:14 +0000 (UTC)
Date: Tue, 8 Dec 2026 09:57:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Pfeifer <daniel@pfeifer-mail.de>
Cc: git@vger.kernel.org, Jiang Xin <zhiyou.jx@alibaba-inc.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>,
	Frantisek Hrbata <frantisek@hrbata.com>,
	Junio C Hamano <gitster@pobox.com>,
	Josh Steadmon <steadmon@google.com>
Subject: Re: [PATCH] transport-helper: negotiate dry-run before list
Message-ID: <axfGZenOi_zmwj_2@pks.im>
References: <20261205102246.47182-1-daniel@pfeifer-mail.de>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205102246.47182-1-daniel@pfeifer-mail.de>

On Sat, Dec 05, 2026 at 11:17:42AM +0100, Daniel Pfeifer wrote:
> When all refs are up to date, push_refs_with_push()
> returns before sending the dry-run option. This makes
> an ordinary push indistinguishable from a dry run
> for the remote helper.
> 
> Negotiate dry-run before listing refs. Send false
> explicitly so helpers can distinguish ordinary pushes
> from sessions initiated by older versions of Git.
> 
> Preserve the existing behavior for helpers that do
> not support the dry-run option.
> 
> Signed-off-by: Daniel Pfeifer <daniel@pfeifer-mail.de>
> ---
> I maintain git-nostr (https://git-nostr.dev), a remote
> helper that uses existing Git hosting services for object
> storage and publishes repository state to Nostr relays.
> 
> A push to the Git server may succeed while publication to
> one or more Nostr relays fails. I would like users to be
> able to retry publication by simply repeating `git push`,
> without having to change any refs. The helper could
> reconcile the published state with the actual repository
> state at the end of the session.
> 
> However, when all refs are already up to date, both
> `git push` and `git push --dry-run` produce the same
> protocol sequence:
> 
> ```
> capabilities
> option progress false
> option verbosity 1
> list for-push
> <blank line>
> ```

I think most of this motivation should be part of the commit message.
Right now, it is rather light on details and doesn't really give the
reader much context around why the change is made.

> The helper cannot determine whether it is permitted to
> publish anything.

There's also a couple more edge case that you still cannot distinguish
even with this change, namely every single case where the client decides
to ultimately not pursue the push. The most common scenario for this
will be when the client observes that a specific ref updates is in fact
not a fast-forward push. If so, you'll see "option dry-run false", but
in the end the client still won't perform the push. There's other cases
of course, like the "pre-push" hook that may abort the update.

So that makes me question whether this really is the right design
choice. Being less ambiguous might be good, but I guess your goal is to
have no ambiguity at all. So we'd have to perform additional changes to
reach that goal, and at that point I wonder whether we should approach
the problem from a different angle right from the start.

Would it be better for example to introduce a "push-done" capability
that gets written to the helper at the end of the operation, regardless
of whether we actually performed a push or not? It could then carry
additional information on whether the push was successful or not:

  capabilities push option push-done
  list for-push
  [option dry-run ...]
  [push ...]
  push-done (ok|rejected|error)

So you know you'll observe the "dry-run" option if given, and regardless
of whether or not there was an actual push you'll be able to say when
exactly the operation has finished and whether you should act on it.
For aborted pushes we'd then not write "push-done" at all so that you
can distinguish that case, too.

> diff --git a/Documentation/gitremote-helpers.adoc b/Documentation/gitremote-helpers.adoc
> index 440a55d9c7..faa843834b 100644
> --- a/Documentation/gitremote-helpers.adoc
> +++ b/Documentation/gitremote-helpers.adoc
> @@ -507,6 +507,10 @@ set by Git if the remote helper has the 'option' capability.
>  	If true, pretend the operation completed successfully,
>  	but don't actually change any repository data.  For most
>  	helpers this only applies to the 'push', if supported.
> +	When preparing a push via the 'push' or 'export' capability,
> +	Git sends this option before listing refs when the helper
> +	advertises the 'option' capability, even if no ref updates
> +	are needed.
>  
>  'option servpath <c-style-quoted-path>'::
>  	Sets service path (--upload-pack, --receive-pack etc.) for
> diff --git a/t/t5803-remote-helper-push.sh b/t/t5803-remote-helper-push.sh
> new file mode 100755
> index 0000000000..cf1201949f
> --- /dev/null
> +++ b/t/t5803-remote-helper-push.sh

This needs to also be wired up in Meson. Running `make test` should in
theory have pointed that out to you.

The question though is whether this really needs a completely new test
suite, or whether we could've easily added it to t5801.

Patrick
