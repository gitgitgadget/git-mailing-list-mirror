Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636010;
	b=xAz6472k5TILwK6DxICZkSEVWVEGfMm5nxz9IQHEBq5O93Hlcs5+eyPqK6J9CIPeG0bB
	 C80+9AVpmXAK9tU5ENCCCuRZcK9meKRu/R/93OPAliBlb6MDBgPPMt+4PX/N7KAhTcTrl
	 WPgvLAQXmyUpUuClRpiJL3yBOljdcpeazBEGGAXD2pzNiSuOi4irkA63b5g9m7P3krkyh
	 OnRjEKjefamHKpzigc9oRcleH0SC6o1C43ZIerGI6kvLn1VOOUHCvoU4ckWvk3kUevwpJ
	 0Oc3JuNCcvhUrpYFroastrp5htwejq1U4zP7l/1r7JH0NrDb7b6UARRpgg/SHiWkbKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636010;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=2B6sYp63XVtuzPUtc2IrUhMpIMgQH+bcMD0eUfyye/I=;
	b=isP9sWjzI2sPfFzR/ed4A4IERlTVEbQtXE343cn1P/SnWyQfFGMfXlioHlZKDA+YMe8y
	 5naNV4bZsQhDtdjXJhQuSFGafAivj4CvDTrg+5zzCl9nMDBWCJEZkKkEpP/exFoVqoXGB
	 NR8DT35esQwn/W8STTtQNBBIfWHLEHZFqjY0TYo1UicYc1VpvKuKt5KS2+F8T3G9Qcyc2
	 l9GAsf1+qTZmLtFSFC8pyYbA+NwarptY8pTRJN5+KRlKi53e99ps1VcQSFhpksV+5ACk2
	 79GTfj5pCnJf8fKqXNmOhVtLCofQIU1w2GSpSjUbopqJ1yzDsMkKSibelgzarlOxGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QJa3+XS6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=13dJiUS2;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E493606A686
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 09:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E493606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QJa3+XS6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=13dJiUS2
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id A8C6EEC0386
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 04:33:28 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 04:33:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796636008; x=1796722408; bh=2B6sYp63XV
	tuzPUtc2IrUhMpIMgQH+bcMD0eUfyye/I=; b=QJa3+XS6LkypVIdNiFJrCTDgqg
	+poHqQkviFOP49LyaPLjXyrlLUtcGTXSLepx58yWvNm3aPtHr0Cms/shnq05QlmP
	SmToBC7PgehCqIyTOddA1qDqc0CU+ZabnkD4uTfVbmrw0T+/dJPE9kGVbTp0ZyC4
	fQD30NDbX4HOYLQAjRnYkQ4bXW4yq8mzDcLCMOulv/vj1FfIgYyG9UIG6b2eXz6N
	K2CG5UdsQBicroThKMOPDYTJ2KfBMOntqBOgpWOvM6Eqnlg2CDsZvXBH73Eytjfk
	np6iYTBwrOnUw/ELsO+PtRNeZQAn00Zs1Ub2h3lnjxUojHKbytJ9peRDBO/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796636008; x=1796722408; bh=2B6sYp63XVtuzPUtc2IrUhMpIMgQH+bcMD0
	eUfyye/I=; b=13dJiUS2XWK7I5qFptr3dDPRMQKCqePOkr2JNloqabNPvvPc0fq
	n9QbZsZADemp+DlOaCEwguE3/Vevl5W9YsSpwq7NApMI5Ngt821BAnPeKFlotFOl
	ZaBwXNsmHlYUcPqcd0gbC4IpaZ0GEgA5nErfrVXJI1qcQ+gNin9bgl/5zEqkM2wu
	/rTnsSfSEA/6KB864ZaQ3XxPeYKjuL6f8WSv6jBSjpfx8f7QWfrtgE91Shi6RKGG
	pA1I7F1gmyqkSoU00rV5QmiuC+A4b0KjmVtp6P+JhBmuPoWHrVnxxfk7CB+PvMr5
	AZR33fXgn9EL3VCX9Wjydq4KaoOAxlPdPBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796636008; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mOW3kOy7d3r/dyHMd7Mp/Dd2I8JRiEoIPikaa4XLYopdEUG
	Yblac+E/1R8yYuKW6wG2RRatHpNek/yCG+psh7nSmv2TUYMBPD5wuC3mRExskzjM
	gGfUxN0toSwJcxn0ildsDt/S1ijRQNwVNYjoiTBsLmEJJKudNRoN2yzK7Iq7/KYA
	/V/OMMyToGRJBH3qU4sUds9MYvhIs3A+9nRyhVWgHvJgIkYeZAi41fv2VkNsGUL9
	TI0FhkghW0MAGVfjzrYumKMX0rSVnzKnwbkBOVpcNhFUn/NejtZlpXD3UGXRULuT
	RcwEZES+C6FZPQEmtqkNA8CA22ftiUP6dZsBfOA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Hbji4LvEXmy+0Bo1DO+2EOv6sWVJQv6Q3WVY2n/T2II=:MDZMLt3x7ysNajyK9FSYmFmNqYbMYfaxsrk0g2WCjEE=;
X-ME-Sender: <xms:aH0Wa6fpIpGml0xGpIcVeGf1AIV1kVVeN7l_KU0hp9CgPFX3QLHvuw>
    <xme:aH0Wa7p9jxPyTvHzUa9oUAf3mWO7dk2Pj7na6ELjFu1tqc1wCEiCNb1fFYhG6ahfR
    1lxJsYQ6SpUUy0MjucMVpbxUwi9GgSEqncEKo_LjGr9tJKy0EOSAT8>
X-ME-Received: <xmr:aH0Wa46sA6fLmUZsq8hUMEiLp3gJmpwC12JIksU7FTKMbDcMS2IN4w6k1SWmh6KddtRKmCq5D7h3ZqO1QHRoBkg1jqb3r8Qu-Lzh>
X-ME-Proxy-Cause: dmFkZTEtJ1ZYS7CNnzhYCnZmBUMntb4VetVuzlt1UC6mrFYLjlxaVmUjL16/4AuDK3HZ/0
    7ceiga0riYMLHMY8hS7t8lIa9IWEQLJCwRDmoxh20K3vsZsi4fGljKLxOsMVIGDVVrjpSd
    y0jPv7NxLDZKTMXPTll+dFj/qnbWH6pGI1qqh2rKL2Bp8CrQglm+MbI4Z2VSY/TQs10Xue
    SirNSR6Hl7lri+4TwmHH+st9563hUsGOlOqx1E/c6xQx8mF8mRYXpItLHzipJtlouQYb7A
    SwuZbQcGoeOcgqYCsiyiStXnlSxiT+DM6sCAYWROMHHEclnLYtXndI3ghzJxQpHZsZkPZ+
    Do24D6X9r50VJEoIC8VLYjFjfe5IL01/KRbJJhBrTfkVVNdhJzIH1Z72H/hL1q9bGy7fTR
    C+hnf6gWI1Gqs+kUD0vb336dDC/mi2nWqRHdrcKKnhuZUZttMwdd9ubi2TRSsfomXKh6la
    VviIB+CDk2eCLMs3yDCYdsPqbI28qXeTPttjq67WeHNNzzaN1AnZQ5CnU47cpIh4aVoYD8
    nqxVrgHyBUn0PJcm1c9PziZ11mptaNh0wtsPl1mlp4bQx5o3FcyIfv4iNVhlujtPdZvsEX
    JcWGc0V33ky/zO2aXk8H7f0Xdx8deVBw+/0Q3zAaMTDMP2uUMJ4NFTaIUsxA
X-ME-Proxy: <xmx:aH0WaxqQSomP89zfpB7DRJ6p0PoTY6tkNvRhhioz7EyIqtfZkob3oQ>
    <xmx:aH0Wa6gykED6Lc4R2k042_ZbbeEZD_51v_KSiQLStYwyQWbUPlxjhg>
    <xmx:aH0Wa7ICWnh6Z0wmxIg-C2JIWNqmV0r68p9c3dfg4NfUgZIeUXerGw>
    <xmx:aH0Wa6AbqmKvlApMgwq_t4LETTORKl5ochWftpTbVcTyzr6oLmyeLg>
    <xmx:aH0Wa3rU496C6TEgs3xDJM9vFnWCMMuahEj6R35zEYupjEB8lJ6yWOrC>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 04:33:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Omri Sarig <omri.sarig13@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v3] doc: update-index: update options and section
 formatting
In-Reply-To: <20261129184021.73255-1-omri.sarig13@gmail.com> (Omri Sarig's
	message of "Sun, 29 Nov 2026 19:40:21 +0100")
References: <20261122152538.107580-1-omri.sarig13@gmail.com>
	<20261129184021.73255-1-omri.sarig13@gmail.com>
Date: Mon, 07 Dec 2026 18:33:26 +0900
Message-ID: <xmqqcxrd5tax.fsf@gitster.g>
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

Omri Sarig <omri.sarig13@gmail.com> writes:

> Changes in V3:
> - The original patch was a small commit, targeting 4 missing formatting for
>   options. As per the review comments from Junio, V3 is quite bigger -
>   updating the formatting of the whole document, instead of only these few
>   options.

Great to see that this iteration aims to be more complete.

>   The work done in this patch is based on similar work done on other
>   documentation pages, mainly:
>   1. For the general formatting: 9a99ef2da (doc: convert git-format-patch
>      synopsis and options to new style, 2026-07-23) - as was recommended by
>      Junio.

Cut-and-paste error?  Meant to refer to e9a99ef2da, probably.  Below
the three-dash line, this is harmless but you may want to correct if
you need to reroll.

> - As part of this change, I've noticed that the "assume unchanged" and
>   "skip-worktree" references across the whole document were inconsistent -
>   sometimes they were in quotes, while other times not, sometimes they were
>   hyphened, while other times had spaces between them.
>
>   I've updated them to use the form that seemed to be the most used for each,
>   though, now they are not consistent with each other.
>   I also kept them with regular quotes (and not single quotes or backticks).
>   I'm not sure if this is the correct format for them. Let me know what is the
>   right thing here, I'll be happy to change accordingly.

Using regular double quotes here is the right choice, I think.  In
our AsciiDoc setup, single quotes render as emphasis (italics), and
backticks are reserved for literal tokens such as commands, options,
paths, and configuration keys.  Keeping "assume unchanged" with a
space and "skip-worktree" hyphenated matches the existing usage in
this page and in git-ls-files(1), so it reads naturally.

>  Documentation/git-update-index.adoc | 240 ++++++++++++++--------------
>  1 file changed, 123 insertions(+), 117 deletions(-)
>
> diff --git a/Documentation/git-update-index.adoc b/Documentation/git-update-index.adoc
> ...
> +[[USING_ASSUME_ANCHANGED_BIT]]
>  USING ``ASSUME UNCHANGED'' BIT
>  ------------------------------

The anchor identifier is misspelled.  The referring site has the
same misspelling and they cancel out, but since there is no strong
reason to avoid saying [[USING_ASSUME_UNCHANGED_BIT]], perhaps
fix all of them?

The title of the next section (skip-worktree bit) is spelled without
any quoting, which probably is better than the above ``quoted'' style
that is from older AsciiDoc mark-up practice.

>  Many operations in Git depend on your filesystem to have an
> -efficient `lstat(2)` implementation, so that `st_mtime`
> +efficient `lstat`(2) implementation, so that `st_mtime`
>  information for working tree files can be cheaply checked to see
>  if the file contents have changed from the version recorded in
>  the index file.  Unfortunately, some filesystems have
> -inefficient `lstat(2)`.  If your filesystem is one of them, you
> +inefficient `lstat`(2).  If your filesystem is one of them, you
>  can set "assume unchanged" bit to paths you have not changed to
>  cause Git not to do this check.  Note that setting this bit on a
>  path does not mean Git will check the contents of the file to

After the above paragraph, there are a few command references inside
single quotes.

    The command looks at `core.ignorestat` configuration variable.  When
    this is true, paths updated with `git update-index paths...` and
    paths updated with other Git commands that update both index and
    working tree (e.g. 'git apply --index', 'git checkout-index -u',
    and 'git read-tree -u') are automatically marked as "assume
    unchanged".  Note that "assume unchanged" bit is *not* set if
    `git update-index --refresh` finds the working tree file matches
    the index (use `git update-index --really-refresh` if you want
    to mark them as "assume unchanged").

The first `git update-index paths...` is fine, but three commands
after "e.g.," starting "git apply --index" still use single-quotes.

>  sparse checkouts (setup by `git sparse-checkout` or by configuring
> -core.sparseCheckout to true), if a file is marked as skip-worktree in
> +`core.sparseCheckout` to true), if a file is marked as "skip-worktree" in

Minor consistency nit.  Later in UNTRACKED CACHE, boolean
configuration values are backtick-quoted, and in CONFIGURATION
below, the literal false is converted to backticks, so "true" here
could use backticks as well.

>  The command looks at `core.ignorestat` configuration variable.  See
> -'Using "assume unchanged" bit' section above.
> +<<USING_ASSUME_ANCHANGED_BIT,Using "assume unchanged" bit>> section above.

"ANCHNAGED" -> "UNCHANGED" to match the earlier suggestion.

Thanks.
