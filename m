Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946060;
	b=diEKwh6dS7xn32iIEPdD/92Qnxn1u/MLScGzwm+OMJPmRpsg25wExCsAbJS2VG9ERHtU
	 vFBEj87PoCTF9E//ajMM0V/2cnlHCrwd9OZxF910caZ+dapL4nb1K5lY3IghaO1kW0F+W
	 DMMBJHfZcl73I7GOt1FDfaYWFscbbMo0JSqtzlUQmPaTaKNBN9aJyHMlei5TxDEWQRkf0
	 JBrecr6PuIx9U9pJEUvYFcscX4b9K+eFplg3sz7LkHYe29h9ECJXI3B4/W85LVrMXtIVH
	 DJRhdjPa8fP0akPeMoHOOgk6war287rmnmRWJKoDmVMUyYn7trz/MjrFtSDuLzqnS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946060;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=h4/OvLjz0oc8cKUWykBKOGOFcnXaZ1PJ9fgC1h8d/bI=;
	b=qSF07X1tKUfD7g1mMmdTx40U4mrttcBhbjix6SbNr9FI+SAgcYWwY8OnJWGzeYnYmUwZ
	 Gv5RVgafZPuQtj/OXKcekvLKGOF6pteX2NBx35iFlPQnZvSb/SR6L1FlFdEPYTL150zeb
	 wANCYoEzE1XgCFrOiPLEqlmiw0YZIz4devJM640BBNoqSOOFES0v4xlLYsk3t6lTwL5Sm
	 WZv65hVKRDV25OgRj5KjuWksRcdxTkP6/dbeS/H9QC6x93QVRmTMC1/yyL5+/ERu9hyi9
	 HcO1aKCxqjhHxbZTihFrg8qfj+FywRJ9NyEepKx7upxpuC/hQ9H2Y3KpiNUlmK9J9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=tAJ68lc5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dXvA6rmF;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AE7606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 23:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=tAJ68lc5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dXvA6rmF
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id D72B8EC03C5
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 18:40:58 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 18:40:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796946058; x=1797032458; bh=h4/OvLjz0o
	c8cKUWykBKOGOFcnXaZ1PJ9fgC1h8d/bI=; b=tAJ68lc5ImbNOcgzFO8BSZk/Gu
	EwqzUsOA+BN1HiGS+5vcHFb3irXGJFzvf1I7CRrCVOswsO0bCORBnoUqGtXITYJP
	p1idxfZ0uPGxWuRVYt7vFZDUgwVp/0zwwZKnYD1eQcvPE45mzBvOOqiKNVdEsZM4
	UPAYRpbNpNZWTiRkiTSKwRb48DiEc+BY2zOitBwhj+36SIMvF+/rtVPBa+LmwnzJ
	5O6lZaSWa4licJd2vHiKaloda+fgJWnp4s6EUMTPab6omteEhaw20MMenhi4aTe4
	F2WfsYoMdclL3eYBlGzYmrGfr2M3mGKHDHT8Qtzo0mXMcwnw5LmVu3MbB03A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796946058; x=1797032458; bh=h4/OvLjz0oc8cKUWykBKOGOFcnXaZ1PJ9fg
	C1h8d/bI=; b=dXvA6rmFJKbFVVfb6Lo2U/sRFQ8CoZJ3LdyHiXMjJ4VZPPTrj2H
	NHbUP1utOZNnbzQKOc6x34SH+a0g0ksn9KsMD+g+gpYdPyojMzMGWtBCToc9ONBO
	SZoxX2pQ5kcO5uLYNUAo1kOBe+rLFhMTI8XcWBPd/ZbX3DjdGLgpe5O1g3qHFxI7
	R9Aht0F72/UuPwL1SvtpWqML39LEYveMFy4RJpfJsDTdFds9kw7isDxGQzGjPcO7
	RpMz6RbiJMrPi79FnR8cZIU14QXLNZIjq3AQzA4q1LTYYgei51JQ9cKpkAJGQUxk
	W+LVY0XMyb3JgNV7y4UZFmy/TKvUCQv+wsw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796946058; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oZ/PO3XlAag9Lt26R3RaiyuHcHlhQzqtr5BjSV9RuFCEa3h
	ikAyyMJBR5yj6JU0xFTKyuWvL3x5OXKuRRoLdgCFpBNS4mQ4TA3uRMJoY/Z8Izto
	0UaqyX+EnwintbLvogdOVUyOjj8JGhobp3O9M1f/s8FmlAzHkG3psFsXzslB9NgR
	frIjIpQ9MfAD+fARgSyDIAY5gqSO5hWiBdEKufx1q2GvGFjQO/O+wXhqDaqdKu3e
	Ff37+HqgWO7JkF9qhGX5fKgSDcfZ3sKNAgV4+At33TbegDV6u/fbJ1XvTXbHVsLT
	CgZVGcVuN9Vhgmadoc+hV2X7f1J54BwUAGgeeQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:iy7D1dHpkH+sgVW4cqsQCP5zHm689a/3cBwagT+dRm8=:FDq8oT85D87BqB+zibKZI6n1H6fk0JehGbbmHGVlDV0=;
X-ME-Sender: <xms:ijgba0QJfxW01kH1bks4Q2x2nUUk2Ybjq3HpEl66c6Z99x1JJ5upEw>
    <xme:ijgba1dLi8Nx24ZkIBqiQm9em9wAi-gBtpg-xBR4qRzYnZ6GhDEwriZ-LhOR0FT8h
    Mwh5UHrTW3Cx15S1hhb34mj7u6h0Rhi16iX4P2FbXI1TO-9C7CSnDY>
X-ME-Received: <xmr:ijgba7qY9pbDpYFq9qBPeJxCaTUU23nHNrPVPgBmQBldujA0BjRIEi-g83_cilMZIZ-rMLMCKySyKSoqQwl-H4crrgciTZqo23lm>
X-ME-Proxy-Cause: dmFkZTFba7E3KMTK1oH8pbs1MyHqB6dRRumTjt4jUV9ETXSyxtqqyR2I1AUF7C2ZQE4Ron
    zAfqhAvGW2rUQRsTWw4NTg2G2KRXHUzkcaO7WOesvugb2jcGARYcHEh0kB3ZZC6lhFUmX/
    lzQihp0zzJmCn5T1fJimwHw1FATFFEMFUMSXsrbZgiIinbpPk9EAyix28i622TXuqpPoxM
    B8ZodLXWM8peJzvg/MeKmp9u9pj+9vOelSBY6XjZSrN8clUs8ZEK1wKYc/8iD5h1mFh8Yg
    TA3GzST2M1PlK0+p/NHzWY5Pez5iiDx3P4qIzBuN1P9ZUN1YsvADaNARtqRI515/LCEiMr
    fnG/AsqbldtDF74nHV5A9BWJZm2HCz8TX7lwl4pSW5xOyIMD5D4QzTDD7vJSrXPS7/FvXz
    uHqqkBKIA0Fs1S5bxJ9rqBnLJ5JWsn2EAwWEjPiVGNw0rVv+0ykkqFeRkAHwxS88XudrxU
    QA0JgwiBQ7lPFStu1uCdP2xMHuKd2hm66AZiRxaPNKvojkflGhHRA4QdFgLIS0dD72aJez
    aj8V6GNP2XWTyOIO6LhzJbaE4cXp8Xog3Ja6BtOwTOg7XaPcMI1puHy6mTamncAOtkOMP8
    ni8wpKwnHlKMSg3ZjDcMlUdDnRjBHIs2JFji6LD7kGCGkmiWv1OJHmj4ZZTQ
X-ME-Proxy: <xmx:ijgba--Sm8_G0OP-GGfnJkAubQnHX7wdxggrul6qXfV-Uw3pFxIY0Q>
    <xmx:ijgba_cYCkgGi9BKajFMEjTt-x5-9e937bVit9FEiDEWsu-65y7VLg>
    <xmx:ijgbawKqnoPZNlnj-ujxvOT84knseromFFRCNUKLkzwMkPioTz_nSA>
    <xmx:ijgba3ilLBtM9_t4EckCrwfALzx7RfBK8hy-N-5df5AbnzK_ZYnnHA>
    <xmx:ijgba_MWPeBxC_7xjlpyrt56hT2zk4Bs8dCGt5J_npP7pO-rIBM7vFAU>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 18:40:58 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Antoni Borowski
 <antekborowski11@gmail.com>,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH] describe: document and test the --debug option
In-Reply-To: <20261209122433.741887-1-gitter.spiros@gmail.com> (Elia Pinto's
	message of "Wed, 9 Dec 2026 13:24:29 +0100")
References: <20261209122433.741887-1-gitter.spiros@gmail.com>
Date: Fri, 11 Dec 2026 08:40:57 +0900
Message-ID: <xmqq8q1wiu0m.fsf@gitster.g>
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

> The option dates back to 8713ab3079 (Improve git-describe performance by
> reducing revision listing., 2007-01-13), which kept the debugging output
> added during that work because it may help users understand why describe
> picked one tag over another. It is still the only way to see the
> candidates, their distance from the commit and where the search stopped,
> e.g. when a lightweight tag loses to an annotated one, or when
> --candidates is too low, so it is worth keeping and documenting.

Perhaps.  Or expose the candidate information in a more explicit way,
leaving --debug to gain other kinds of debugging output while we tweak
the internal algorithm to help developers.

But is the above description on lightweight tags accurate?  For a
lightweight tag to lose to an annotated one, the command must be run
under --tags or --all.  replace_name() called by add_to_known_names()
drops a lightweight tag that points to the same commit as an annotated
tag before the search begins.  So can we learn how a lightweight tag
lost to others from the "--debug" output?

If a lightweight tag points at a different commit than what is pointed
at by an annotated tag, compare_pt() orders candidates by depth and
found_order, not tag type, so while I agree with you that '--debug'
would help to see what candidates were considered, I cannot think of
anything lightweight-tag specific?

> Describe what the trace contains, and say that its format is not
> guaranteed to be stable. Add a test that checks that the description
> goes to standard output and the trace to standard error, without
> leaking into standard output.
>
> Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
> ---
> This overlaps with ab/describe-no-i18n-of-debug-messages, which stops
> translating these messages and adds a "Debug: " prefix. The test only
> looks for substrings like "searching to describe" and "traversed", so
> it passes with or without that topic.
>
>  Documentation/git-describe.adoc | 11 ++++++++---
>  t/t6120-describe.sh             | 14 ++++++++++++++
>  2 files changed, 22 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/git-describe.adoc b/Documentation/git-describe.adoc
> index b2cb1e47e4..9b6784f5d8 100644
> --- a/Documentation/git-describe.adoc
> +++ b/Documentation/git-describe.adoc
> @@ -81,9 +81,14 @@ OPTIONS
>  	supplied commit).  This is a synonym for `--candidates=0`.
>  
>  `--debug`::
> -	Verbosely display information about the searching strategy
> -	being employed to standard error.  The tag name will still
> -	be printed to standard out.
> +	Show on standard error how the candidate tags were searched
> +	for. This includes each argument being described, each
> +	candidate tag with its type (head, lightweight or annotated)
> +	and its distance from the commit being described, the number
> +	of commits traversed, and where the search stopped. This helps
> +	to understand why a particular tag was chosen. The exact
> +	format of this output is not guaranteed to be stable. The
> +	description itself is still printed to standard output.

Replacing "The tag name will still be printed to standard out" with
"The description itself is still printed to standard output" is a nice
improvement, since git describe outputs full descriptions rather than
just tag names.  Stating that the output format is not guaranteed to be
stable is also helpful.

Also, cmd_describe() delegates --contains directly to cmd_name_rev()
without forwarding --debug, which may be a caveat worth pointing out in
this paragraph, but the summary here is still clear enough, I think.
