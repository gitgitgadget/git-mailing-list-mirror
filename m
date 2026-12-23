Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015703;
	b=jeywJGeTVdVneDqSUVSO5NrbW3SC78/esGiXoEwt802/Wj7KwFiGwVScyT95dGyHiFh9
	 5pBr4i8xhE9RFN4bl/9K/S4QAnCWYi3LFvVwe/ku2bHinDYIJy3JLBOqyDsgE1Ml3wWS3
	 djbdsVdKrIBN4wTLWdPd38U9E+/MlIutq1/A/D5Llrii4C9HpUx7TEZdrrLdvdjet8Q3o
	 ncAMiG8F8CtqRrcb/4PQHa0Bkt/JP0DenXGgZRNUSwutBMgKLlVPiN8v9UrJPEzHZFQ1y
	 h9F7TzTgv4Wj+zTf6+yuS/dQ5A4Mw6tFpkRilgk6P8jePt7ifAtpFNWGKxF6GqcgRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015703;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yoLpszp3VYF9azNjiumgo6zRiT9rQCl7uDpNXNpBA0U=;
	b=pIyemcXzhNzD0+3EsQOgitkKm2vSkk3rr0s+BtKI2sCveDPSfaToIskdvtG1wyT8+dhL
	 3t8XVfVGyUpvb4T3G18Glg/khOTQ8tQxakxVdgpmwE9neL5AsYZs7R5IQ02QreQrqSJmW
	 AkmQhOUAIMsD8/N5A6LAZPLhd/s2EgBI4hfV8XmtY0VchytfNg+jr7FlPTwCqxGjZBliq
	 x8PG+9vbcrG6ge0GZ/owUmwJuBAIOU4JWCTBh5aWeNECVKzUmtDc8IA3SzN26Q8lh5ZxT
	 sQvK99XWxghIC30BqjuUitBzyjKr+6wqSD2joeBRve7j1Uu13aY7PnvKCuLdAOzZq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mztc9nxs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hC4ELHmz;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343BB606A337
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 08:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343BB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mztc9nxs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hC4ELHmz
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 746DCEC0310
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 03:48:22 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 03:48:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798015702; x=1798102102; bh=yoLpszp3VY
	F9azNjiumgo6zRiT9rQCl7uDpNXNpBA0U=; b=mztc9nxs6YBs2bm0Y5OYue6UAS
	Wj61q9P5XvBfAndxoXD+TdZwYlpXnRUe4j7rffE9F7kyTRVfuKHoFGFYPCTCZMwx
	tRjIjZmAG1WWS9IORsF1aXPjbcCbr0sxZeM8jGsbRvJMoL0jMRPCIWl/Ovesuvt1
	nxnNdVOaw9waW7XQFH+Mt/2Z9mt2ALunyAITK0O9A29ikHMhqoDAMUkGw6xkMbfY
	+xocXM77x+TvF30PppCesCzY71eZt3IFxpDaSQ4oga7S+Dj1qWcT1Wh9hhhQrqTG
	a21Pi0s5j0p8q+cH2ZunIC8+Fd0Bx3uGWkcgvPvcO1iPjIP8X7niakaFmXeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798015702; x=1798102102; bh=yoLpszp3VYF9azNjiumgo6zRiT9rQCl7uDp
	NXNpBA0U=; b=hC4ELHmzIrF0MO1OhiFan8634ARj/J60o3KDT2Jx8dWkVqdoEf5
	fAt7qiweL6g17jcm0dCYTHKZWsUXZ7+CdmbTfONgp5fN9kPPbCLX6BiHIlQ6ouHE
	JJwhpeVL/xPNQUOPkOqMc3gh/cDcdUloYWqoNTj6FQ6/YBnYHs5BKj8QJyMbS2kI
	rIERnJWxWwp9W9Lbl+kJ2zF+htKEInYUNJaknmab9PBXKquwTp5y2DRoeCBIz5S1
	0aFrymd9+tAy2hDiCjAhSUmWMnNncUOrFQSM3joeEOjLr4qErwtCmZnNpImqw0t9
	dhYg2B9uMP5DJAPhEjXEH9Mv8xD7G7zrkHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798015702; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:dc8gzxCDEZkoU2xq+51pOVXi8sbPpvKqsUFTGIiA+sBdpCG
	uGev4inieIXAGjFaUkkbRtVM6Oo2lScIA5PHOpr0zSzYhlQ1OyozJFeGbByoPAFq
	HKusURX8eCTjl49rEo2NR39LKdLWTOn78c1iopAioLSGWQ3W37LA8mmvTm1AuNYe
	s1v1a66vqn06hZpB1YHTVi34IM59X3PRXL8mf9nv6T+RDwnJl0Dt23V4VWG+qYoE
	rzWXOq8cqiqQsyiaU9c4VfXg7PD7URVh0cmbwiewXCx+HqayttE3UOB9e2ftYe6R
	HD3xc9Ab/kM3W5dUesDv+ugUQU/GACeMfIfsRRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:iPH04ZbUxV/1Gucv6AjJXiHo2BiuWiYBfF9/9AcGgeY=:5J4xYYQ9ggDVFmdQYujYoYY7ws6h7y4z90THsmL+pwY=;
X-ME-Sender: <xms:1oora4Vbcsu0WTz2utOXz7VXrD5dGCOSaBFxN_fpfwgyhwSahfKv6Q>
    <xme:1oorazdcsy2wPaRWpvDbLS-_esAxsjP1gjXTTmAqohgmLfyQ21NwWqDL8nMTnrLDq
    jse7rbK1nUmoDPwtPY_mZ_NuL8M0llzYxPKnvyubi5IwLPKkET1lQ>
X-ME-Received: <xmr:1oora0tA_vGpqDd7_eyOzsQPmCk_iMlskrtuuPbVxq-YpqGjG6KLJ12ScOz7aqCbUn5jkOtA-fv6YWb8HHUopYFeGMm4la0S6w>
X-ME-Proxy-Cause: dmFkZTGJ75SDjDbMQN7x8P/M78nDIle+UfYyXVq6nvXvSowdkUGtz5aluztqf5hnoWFDFB
    EupkTNPwi61+3Sp1RsfChrbrqNbdxLL4r7FmHWKA9G7GeRB8fbv4YbMJSnRrqkn/qnApWm
    nRLpZ2iPMwRF89jBHyiK6GrNVal2peqsa0duyvUe8D9s4axuxfP7pF/ajpLutqy8FKi0Ww
    s1c2k9SnhEQOHU6aE3mo561qLT4g3O90GO/EuW86b+u9c2iZqAcSvfyQpXantyv3C6s8Ye
    pidFScdtF30IAGTWicqWOykhc3dhMBkxWs5qW8XilXvXYbPYQ98zG4GP67pgtv7Wv1kZic
    RwhCsfs/VoWpSgGfKlR89BjP3W54Ek8xXUZ4SkLnT+3yXKFkOySgnBWTnt9jIfcvcV+6z0
    Uuk/Au64ILpF/k7FjhciewPBESdZweZRqsYGbZY+NAwsVXURUTsDGuSIHUmcyC+SHj4Z+R
    HOxtrrFCTNju1e75TZh3msUlWnYnYUyApveXMSX18m7JSqqPybkQCExblf5R3uyyCqtXTD
    sXEo0x5AI467pzqaPrZkdul4vgc+vEu29sNt2LPK85pMpzTAP938f77LAXIod0OadM899B
    9PNLNifPpKSGA/LNkalVT5Dvtedvb5dGyulc5SpAgIDqr7iW/qXvqMzA1uHQ
X-ME-Proxy: <xmx:1ooray_syUszHVDjzS_t-P16sXGuQvet3gOeL4BjZGrkvo0xwLilBg>
    <xmx:1oora_2GlWGhBPxA5x2nErzzLiJy-za1G3z95TMByEz9CGIpVTgPfw>
    <xmx:1oora3AhKr-EuMlgv6l2wA9BgkOEVHTnHzpB50HJrfC7nGSEBt9kwA>
    <xmx:1oora7ckdIhLbdd08iPpIJDUPZQsXBlnbnb1ox7IYCP2xVxD_lcgLw>
    <xmx:1oorayO_aGZRtKMo1dj9Kiy7qTs0yFs07nZChYL9aD9WTwxRYn32Y2WR>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 03:48:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aniket Gupta <aniketgupta3001@gmail.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v2 5/7] push: name the branch to pull from when it is
 not the upstream
In-Reply-To: <ba9286377c3ce5d1bd47470e603fa839a3927705.1797980313.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026
	22:58:31 +0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
	<ba9286377c3ce5d1bd47470e603fa839a3927705.1797980313.git.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 17:48:21 +0900
Message-ID: <xmqqtsk4fkmi.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> When someone else pushed to the branch you push to, such as a topic
> branch on your fork, "git push" is rejected with a hint to run
> "git pull" first. If that branch is not your upstream, the pull merges
> the upstream and leaves the push branch diverged, so the push is
> rejected again.
>
> Name the branch that diverged and suggest pulling from it:
>
>   hint: Updates were rejected because 'origin/topic' has diverged
>   hint: from your current branch. Use 'git pull origin topic'
>   hint: to integrate the remote changes.
>   hint: See the 'Note about fast-forwards' in 'git push --help' for details.

Including the fast-forwards note matches the existing pull advice, and
naming the push branch avoids sending users to "git pull" from the wrong
upstream.

> -static void advise_pull_before_push(void)
> +static void advise_pull_before_push(struct remote *push_remote)
>  {
> +	struct branch *branch = branch_get(NULL);
> +	struct remote *remote = NULL;
> +	const char *upstream = NULL;
> +	char *tracking = NULL;
> +	char *tracking_name = NULL;
> +
>  	if (!advice_enabled(ADVICE_PUSH_NON_FF_CURRENT) || !advice_enabled(ADVICE_PUSH_UPDATE_REJECTED))
>  		return;
> -	advise(_(message_advice_pull_before_push));
> +
> +	if (branch) {
> +		remote = repo_remote_for_push_tracking(the_repository,
> +						       push_remote);
> +		tracking = apply_refspecs(&remote->fetch, branch->refname);
> +		upstream = branch_get_upstream(branch, NULL);
> +	}

The caller saved transport->remote in a local variable before it called
transport_disconnect() and calls this function with the remote.  This
handles pushes by URL to a configured remote as well.

For an unconfigured URL push that does not match a configured remote,
remote->fetch is empty, so tracking stays NULL and we fall back to the
generic message.

There is one small interaction with your in-flight hn/fetch-refmap
topic.  Over there, tracking_for_push_dest() in remote.c falls back to
apply_refspecs(&remote->refmap, refname) when remote->fetch has no
match.  Once both topics land, calling apply_refspecs(&remote->fetch,
...) directly here will miss remotes configured only with
remote.<name>.fetchRefmap, so sharing or mirroring that fallback later
may be worth keeping in mind.

> +	if (tracking)
> +		tracking_name = refs_shorten_unambiguous_ref(
> +			get_main_ref_store(the_repository), tracking, 0);
> +
> +	if (tracking && (!upstream || strcmp(tracking, upstream)))
> +		advise(_(message_advice_pull_from_branch_before_push),
> +		       tracking_name, remote->name, branch->name);
> +	else
> +		advise(_(message_advice_pull_before_push));
> +
> +	free(tracking_name);
> +	free(tracking);
>  }

Because upstream may be NULL (when the branch has no upstream), checking
!upstream before strcmp() is necessary to make it safe, and both
tracking_name and tracking are freed afterward.

Looking good.
