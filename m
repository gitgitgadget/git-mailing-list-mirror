Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978098;
	b=GBwNqFfBO76L4kbGrRQSFAAP1efUAsZLFkPzDaf4Qf4GrlJmEFIEWUq5n3GTjHDjkxit
	 dcpF62SmV1vqcGTndpaPqrtO8wCNL3efAFJiCddhHGgN1ahFx6suLn3Qq45aip86YPQRn
	 Bi5NZ/Nap+8CIS/SmCIsywtTEy8t7bYzbKsSVIiLvkBZs6wr+zVZGM45I85OOGPxKbwMH
	 PcdAxSN88tavWMmFar3LUIjdnYMT6K/Yw+ZJUJzT6ok63dJaDPwV5JRC1CTuERxXWY/Ek
	 3XyBINXr9WXAKTDcnRp+/m+/X4iCUJ/AKw5xGO1msj1haRE8Fnp2RyMRR+7oH9bXaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978098;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=wAMxcTFctGTrk1MPvmZ5CygOmCwUBUBumZiFdCQ/j94=;
	b=OnxNBmgYz0X9QCy7/SQoLCDe/2bwsRsnkEhurVwt5Qexc85ARKjBlWH1LlLUydMxReuZ
	 S1jWL9HNKyg6p8FhfAaFoEHD4pDju+LCSFXUB2PbRaRehnEKem7uWbVvHA9Tu6w/0pbVj
	 zHHRN4ZTwktxS6hLTmupA4A9YCUpJsPsXUuoWnkD7oFiLBRN/U3hInWKu9CwGT/6CTblR
	 hjGshdZnFe+o6IMxmRD5Vq84bHZhvI6baWxx4O2Jfckt+O10dZnC0sJt0Y5oOX26ewdyQ
	 6apAdXg+6KyNKKLlnAiHoE/TD1OrC4RkHRm0GT1MZkv9pauw38fs75y3hIydKAoc76g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HX2zoerg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V5QeQS5W;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DE8606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HX2zoerg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V5QeQS5W
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6ECC67A01F6
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 17:21:37 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Tue, 22 Dec 2026 17:21:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797978097; x=1798064497; bh=wAMxcTFctG
	Trk1MPvmZ5CygOmCwUBUBumZiFdCQ/j94=; b=HX2zoergfCvjxi9JJM3nz23bV+
	K2+vrv3lCGKbQ2y7Xlg5zQNV1ejfSORcSCsZeZv63E13zYSp63r4dSEWVxZ3nxH4
	CjxaK4AyRj+CDNoHx94mS2+tXLcfwzchbZGZaf8w3HZlrgiEJZAsOXGLQFXcmXdo
	ov2h6gwoETXAj0eICP8+X5XfcgOJ4E9INUVNGB6sF7EnOpMhmfiWuPKhON6E1dUR
	cuXPpsDabNM1IVm8V+3587z0zaLnVogiPM42d+V20/sn2CaqmcmsH4UI0Qd28tp0
	HdbJJf9H8ToksxVkg6Xt7uKzILwzqFqzIwIbb4LyfMtEoGdfa9EPzshpQNWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797978097; x=1798064497; bh=wAMxcTFctGTrk1MPvmZ5CygOmCwUBUBumZi
	FdCQ/j94=; b=V5QeQS5WoyKi85gOlFGvO4K2DpWH7eoXiS/nDMwYmMUK2CtSaqt
	7TNBrarhR0cET9OVFuo4pmVV7NAb/eKugn9JiaA/ADSQUn1K42vMMLzfXwtnTMvH
	qwzftCixHqQ5K4dvnCsBaAzYXCtQIeDe/kxVa8Op9lDBT/50WNML6cTT5+3qV4GT
	iZSILRE2TytUEFwyxS2Q3VdFXFoP/K70FTg1X4hgyrCbBCb6cpwR7SWF3LN8oNpt
	orq5fTnVZjRh3XjmKiQhgvetmLhNsRyLa1QNnmzT0ulfMt9lXigqqZQPzUZ84U2C
	bBUUigMDuSdsf8dKuplvV61n7bibm20TVxg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797978097; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UJSRQK7sZLbqAW6SawWFRSgtq+cEE9PQf4hVaVZRorXanGO
	eMM2BfqLkbnmdwIc61QmGR+HDhGFmIh86dqAYwVrMYXbudijzH967N6KzJB4qGrZ
	KHEorPzpZoZeLjkO2wuXsvvHujzxS0smLOD9d4HTDaC1O45x8BngLzYLUGKjTATa
	DAbMpqj6/NICKsLtQn7FG59xisA13PYSGmSYcXf5T8nAClYp0D6loUE/aC173epI
	3WYrQebBGD4Kho6g1z9qLWgjUexgFqEWqRzclbHENkz6JdxeZwBU+dS8UUdNeUpd
	/4z1/hXzukUT8W/YGGSLvgw3G0rafAeleycRfPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:A7FnaIg6gm02JpLq4FkYlu23G6j6aw+jjOadcB9zChA=:IQybgAa7SViLnJwxCSfv6k54RurYsT3WfIE9n7U/FT8=;
X-ME-Sender: <xms:8fcqa49-XQEim9o3D5D-mzFF5EULVQ8soUKLK3tv5p2WhjNQLABitA>
    <xme:8fcqa3sdhqUIgapUsLkW7T_FT2zwPMerlrqbFyj31YX-YoSyA7Op_N6JR6vYsJvon
    wFWe4dE6EjNNWF5KxWRySf40D7DsQtOfUdsA8r0RJin7SoRwvLtGVg>
X-ME-Received: <xmr:8fcqazAd5T28waeexNU_Si8uyRlXFnNWxxDf8AtHpGTqlARAoXS6VHKWH3KEto1qc8z_9PRiLGa2ROngU4hJXEshaXU8a6HhSQ>
X-ME-Proxy-Cause: dmFkZTGxMvayvkeReojuRSs2u2MjC8/59m4emPVu6kAhh2muONB4JnRHm20i5R6uqm8cwz
    SGfSqnSqCdcgUmC4Om85FfYcqQOyfhCRzENk11OM2J3ArKZjX+r2xYAvsf7wdv+hEFeBqA
    JOzzrLWD9EKPEANqpI5ZZY8o+wdYvenc/aBqfQo3xvZcp54R5iSmBEGFLl8KYDj6/VQZxc
    ITfk1XCqHSVOGBzjuA+dxv9gQNUSqqU3McLSUz0EPMepsKKHEUnyBwVJ34qMhVaFEm1nwM
    zsHjRrNiim2jO/kIMQ4U0pSqTSTAUMG8pXlFLMZCQGm/XEvt0YAnDgNieF6o4Xpcd8uRK6
    TjH56lTsp8lMqPjgETnszztoeyyuoaduk4uVI9lelNxkNvmpUA/Wm3qSBASpik9PLon5RT
    V4yp4UUF5iMsxqEtltmu3UiJmIKtQLp+bNOKewhXGTDyv09mk35cXboIeO4idhkobBBxM8
    bioi/R3OGkXLu5u+UvrPRAu70eJ0qv1YoT39ye6P9BrRI2DhPLV+UPkMHQiDxwMOWrmu8i
    LFiFaJR3+KjpNdrg6AsI3IUKhGXVOutLj572Z6NGK+x4uqoNvwCeysN+ZfHqvetYWaEHLH
    G+lEAAMv4AE501os06UYnROKYoCF2NxuXR7RxFKrw8V0XliWMWVK0lNMsZ+Q
X-ME-Proxy: <xmx:8fcqa3WbJpSnQwmon89L0D3UDemxxFx7ll7Zj2ZqX9Gc8upF5Q05tQ>
    <xmx:8fcqa5CEODfLRYEqUCRGhDKRq1VHL_mKaTEdnjNCv9MA3IYwPntu5g>
    <xmx:8fcqay8fgK0zk8Pm4MUQwzH-k4pfZMA342uJA8nh-oHJVoDl7QaUvg>
    <xmx:8fcqa4GU0ATd_4gD-ki9PZE5b_XeCAVH66MH7AFT79e1lr_g6bYnFA>
    <xmx:8fcqa2if7kPCGm_kC3_cRdP6rPKQ2zxIhwup_5BRUipMUqW8d6cF7zbV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 17:21:36 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aaron Fareed <aaron.fareed@gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix check-docs errors
In-Reply-To: <pull.2384.git.1797865631248.gitgitgadget@gmail.com> (Aaron
	Fareed via GitGitGadget's message of "Mon, 21 Dec 2026 15:07:11
	+0000")
References: <pull.2384.git.1797865631248.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 07:21:35 +0900
Message-ID: <xmqqwlp1rm6o.fsf@gitster.g>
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

"Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Aaron Fareed <aaron.fareed@gmail.com>
>
> Following the "Adding Documentation" section verbatim causes
> `make check-docs` to fail in two ways:
>
> 1. The boilerplate manpage template uses an `OUTPUT` section header,
>    which is rejected by `Documentation/lint-man-section-order.perl`.
>    Replace `OUTPUT` with the standard `EXAMPLES` section.
>
> 2. `Documentation/lint-manpages.sh` requires every built-in command
>    to appear in `command-list.txt`, causing `make check-docs` to fail
>    with `no link: git-psuh` until the reader updates `command-list.txt`
>    in the following section. Add a note explaining this so readers are
>    not confused by the expected failure.

Thanks.  I presume that you played a role of guinea-pig first user and
literally followed along the documentation to find these issues?  Highly
appreciated.


> Signed-off-by: Aaron Fareed <aaron.fareed@gmail.com>
> ---
>     MyFirstContribution: fix check-docs errors
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2384%2Faaron-fareed%2Ffix-myfirstcontribution-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2384/aaron-fareed/fix-myfirstcontribution-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2384
>
>  Documentation/MyFirstContribution.adoc | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/MyFirstContribution.adoc b/Documentation/MyFirstContribution.adoc
> index 6603c7127b..49503065a5 100644
> --- a/Documentation/MyFirstContribution.adoc
> +++ b/Documentation/MyFirstContribution.adoc
> @@ -516,8 +516,8 @@ OPTIONS[[OPTIONS]]
>  ------------------
>  ...
>  
> -OUTPUT
> -------
> +EXAMPLES
> +--------
>  ...
>  
>  GIT
> @@ -557,6 +557,10 @@ You can also check that the documentation coverage is good (that is, the project
>  sees that your command has been implemented as well as documented) by running
>  `make check-docs` from the top-level.
>  
> +NOTE: `make check-docs` also checks that the command is listed in
> +`command-list.txt`, so it will report `no link: git-psuh` until you
> +add `git-psuh` to `command-list.txt` in the next section.
> +
>  Go ahead and commit your new documentation change.
>  
>  [[add-usage]]
>
> base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
