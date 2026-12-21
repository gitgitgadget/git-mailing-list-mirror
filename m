Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866213;
	b=bNzHYiD0UCoKJAhH+wGNIa1TkxjlPZ7ObN1gQDOOTNIlbUJO5JN/x+7S7Gcg+wzeJeRI
	 3hJg9qbaeVZ6tlGLRZsLnPo7rFo1WB8mo+dOJw7S34V73+lPD8U5FhVghzb6tubfTaViO
	 lDreGDxRPqBLnpd/PQQ4c1EdSsC/hRhtsMnKWmB1SSyXRkYAuHbL6lQVl9bgffkzJ+Ql1
	 vSpOItDBZeOJY1hHIItIfbb6Ow61+glUIiI7eAZr6S7v6t5O77RQNJbkXZJGEHB6C2c4k
	 siLK3NlIaHM+0bNZqcZ7ROA4wz/qQAsVWzGXBY8uVzpPssJTJy1Rj7oA8FdEQHOzv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866213;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JG5DAfWFW5VbAPfKsFe4CnsxH+JzxyB2CmE4ZBJ03Gg=;
	b=5SINfCU8QOyzKBY3884Pyc5McLL9wZVuHflbTC3dcbgLwlk5QBo1J+0yc4nriMO0io3J
	 Qmw/PdG5JzvZPRq943YRH1KjNv9O3VZ390iZED2couN+ewsh9rJDbiIK2x5iKCtFBuXzT
	 tAna8oYYPsevQAUpP1i5XBiDG5FITfuUvnIYlIpFjQBKn5cUJx8gR2p29Gi1pjgNgyB66
	 lguMaPoVCkm17MFkKmB+TmOFZi0SLEWJghXZBV5N6e5C5WJolhB8slN9SBzNzyqNbQy2A
	 F30hOtZKqzO7yOQSiYFuX/xSChbdRnxlERBMwe2RBeJx7QRu20LFg0/0GQVHKaml4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jvns.ca;
	spf=pass smtp.mailfrom=jvns.ca;
	dkim=pass header.d=jvns.ca header.i=@jvns.ca header.a=rsa-sha256 header.s=fm1 header.b=oas27LZo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lIbO1MZq;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE5D606A333
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE5D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jvns.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jvns.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jvns.ca header.i=@jvns.ca header.a=rsa-sha256 header.s=fm1 header.b=oas27LZo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lIbO1MZq
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B03AC7A00FC
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:16:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 10:16:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jvns.ca; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797866211;
	 x=1797952611; bh=JG5DAfWFW5VbAPfKsFe4CnsxH+JzxyB2CmE4ZBJ03Gg=; b=
	oas27LZoxsjxV4zmkvuFAGAzCKFHk0KIr5fEY+gxwIfR0e6JvHCBrEN9V/mZLTfh
	zeGaLxxtN4/ah7EiNnarQfoooDhMAgzyIp0v9lCWZUuEKRNy/8TzVulqjgWTsxUo
	PFHJ33Se7K6f4uYgPohrOkrEveStdVaOC1suVhBtLEu9mx/TJX6AujHmjTNJTtGG
	C+Z/wBSl7F8l2L2oO4d9ZKI3cmHpxywbUIWHUBjbRfsQRg6ox6i0QESJdCVeiReD
	h2e12hp5Z/alTesEHNIpxC/rl23MgUOdMv7P/2tbfGHCjBhs0UGb+FekzN6WJTrk
	X9lG6bRc5Kj6OmRtafRFEw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797866211; x=
	1797952611; bh=JG5DAfWFW5VbAPfKsFe4CnsxH+JzxyB2CmE4ZBJ03Gg=; b=l
	IbO1MZqoObW/LFIYMcMQtYzLt5r3XYx/2z+Zc2uyz1ZWULEYmys4QcTnw39iL7IP
	py0Fdk2FL9a//jR+MPgRFJQ41vGiewzywyzbXwuKWoj7reZ6p2Lg8G90NpzZ0YB2
	RDHcFhSlfaG0bsbqOJ28JU0eheexEYpY6Rl/Oe3h7ur4mtMBZwOP4YhObPdzrf42
	93X3IHEOAl/DpX+ep8MIQlAQ87Mdjb1CYzXSmCjzZ4C6VXT9hDPGVqGwKYBfgtCU
	+fgDI8lumYq+aFKAZN/x+FXeNyckyPxLw0KRpvfcAiwKa2w1D+WNAkbxTSE+7yJ1
	i/LJxxsyRXNKgQbLUNPQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jvns.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797866211; d=jvns.ca;
	mf=PGp1bGlhQGp2bnMuY2E+; rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iarU8WO/UE1RQ0EucIVZGgBwMXQLzmpHDGuTR2FlQk6elPT
	KfX1xKPqGpHXpbNWdiODmneUVEXYc8HwP3oGqZ4mruXiYHSmxB1DsWl2aMyj0hgF
	94Uilr5uqgkmPzj90XOCyQHykz401qhaMqAutUOENTczfqaCdSnNWCuQ1uSOucaj
	K5I2xGvu2YKXlOFRZKqE9PqSgIzjHRPeWA9viwMPlUspYA5MSjMmAvfcCLB0DfM6
	HBHmvP9AyGXMts+BT8vh63Lhn+uP5uEzQIb2klkAHqdnc2anRY/hbjLnExoP5WFN
	C2YaLSNr017T78HBAjwtPtvUCKC3qtVGpYri3Fw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/5CyZM1wJTOT9rInd++OS8950o9nnxZs/Z3oCIeb7fA=:+qCwQ7SHlpJBQWDg12dsozAhhvkq6bunZVxgoMYLKc0=;
X-ME-Sender: <xms:40Ipazxz1ftqAvrSN3cE0tabwg8MZY_hdUZCEzAnRJWwDnCfe7K4Sw>
    <xme:40IpayS56KVfdIC4hQr2Dc1fyhXq_bLtBciYDQ1TjjTqzueai2o8LwVN4R_Z-HFrz
    Sp8zNMXdMzd5sItGX11K9r2l8cOdNrAE85BEmYjLrvOpeSoSyjvfWI>
X-ME-Received: <xmr:40IpayU6hw1ruJOUvvhtgNaJ86NkMKms858Otzs7aJpKTXAmKM3p7aOLn70Xvetqbq-KjMAbcgLu6bO9bRnQvBobxE8CnFuuwlY8OrgYkuDo0mUxbA>
X-ME-Proxy-Cause: dmFkZTELTUcbzvSd2xLTD3U9AG3aP+3MuhhCkDiGhwhJ0kj/NkpnBuv1C7Qo0ArAdFwoUi
    xzt/hY6fsw8gAbaymSK1sJHNPzE1rNjgduW7hL5MTW4cldCytfafKwkczdqfftVYMFTMdK
    /hhF0FW3JgrSgom+SqPeTzH6dhu80YA9FO1W1HJGSQl4wI/CBZ7RissV7s03hrmz6kJIpm
    7d0fse/CcndD1i8499WD4jf3CdbamAM3EGI13/hbIuwcC3bfpcBMKC14rcOymKer7rjRO1
    0K5zY1yK/VlJY2rA43rEa93EIdMjeohgarRHKR3r8MEuTtuMzz+K+nCOKrZx2jpkMHO0G0
    6JKtbQxZQX7yEjQpGB+9jKm0WxTnkyupw0vHyMFS8RNDEtEIJYm4qGmslM63AiDsdZ6ydG
    CHiLzbMonKcipLW+5olBgSiNyTbMimM/4NYnqZajANm71R3iGiFoWLu5PmAjzKOXm8vV8i
    sj8fcwa6GO22ol6dEkHpjQTSdy9U4YeayYRarWm8LDaRIqiEpD7hW4WqYdCo6pIdPaEdKl
    0zVmEUWLuwXTLqgNrEsaGYGzOU62OUshtU50QrrSURhSvAOXkmtDe+l0amTLPMt3mg0RFZ
    fO3WnRksj9FTs9Ut+DcwLFDb6A8zT66CDl//Mx+3DTK+W15P2GC4KFB3J1kQ
X-ME-Proxy: <xmx:40Ipa8YNDcqxcfTXnpjo_C07OE5HxAeOpGiRSNzkv1j6JhnHCIxptg>
    <xmx:40Ipaw33t9VNcktJBW-mb9nhE8kZfUbPGlF0TE4M-eI61KvyoOpWpA>
    <xmx:40Ipa2gs3JtKPoiBqCa9jQ_CvxUnprk8n2t8UW8-6u_IWJ5XqRwxQQ>
    <xmx:40Ipa8Zrb9SzFJF_G4omk7i_ujZxJo9XrS7xkcnzHADdw4CTVnMHLA>
    <xmx:40Ipa52gZShtLt45mvAx07O1gCpWGdcU1Yn6_oLTS9wHmeJztXHdtgei>
Feedback-ID: i2aa947c3:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:16:50 -0500 (EST)
Message-ID: <b92de94c-53b2-4797-bda5-679196b09be7@jvns.ca>
Date: Mon, 21 Dec 2026 10:16:50 -0500
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] doc: add new detached HEAD state guide
To: "D. Ben Knoble" <ben.knoble@gmail.com>,
 Julia Evans via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,
 Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
References: <pull.2250.git.1791384721919.gitgitgadget@gmail.com>
 <pull.2250.v7.git.1794843180501.gitgitgadget@gmail.com>
 <CALnO6CDDQ9o0CBKLSyBOu+PN3ugyApiLevYjxmjn3_gw1S-XLw@mail.gmail.com>
Content-Language: en-US
From: Julia Evans <julia@jvns.ca>
In-Reply-To: <CALnO6CDDQ9o0CBKLSyBOu+PN3ugyApiLevYjxmjn3_gw1S-XLw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Thanks for the review and apologies for the slow reply.
>> +There are 3 main ways you can end up in detached HEAD state:
>> +
>> +1. `git checkout COMMIT_ID` or `git switch --detach COMMIT_ID`,
>> +   where `COMMIT_ID` is a commit ID.
>> +2. `git checkout v1.3`, where v1.3 is a tag name
>> +3. `git checkout origin/main`, where `origin/main` is
>> +   a remote-tracking branch
> A small nit, probably not worth re-rolling for on its own: what do you
> think about backtick-quoting "v1.3" (in part for parallelism with the
> other examples)?
>
>> +Checking out a tag puts you in detached HEAD state because `HEAD` can
>> +only be a branch or a commit, not a tag or any other reference.
>> +So `git checkout TAG` will set HEAD to the tagged commit.
> Related: I'm not sure I understand the rules for when "HEAD" is
> backtick-quoted and not. It seems that "detached HEAD state" or
> similar avoided quotes, but the rest I'm not clear on.
Agree on both of these, will add backticks for consistency.
>> +The easiest way to avoid accidentally ending up in detached HEAD state
>> +is to use linkgit:git-switch[1] instead of linkgit:git-checkout[1] to
>> +switch branches. `git switch` won't let you detach unless you explicitly
>> +pass the `--detach` argument.
>> +
>> +To get back onto a branch, you can:
>> +
>> +1. Switch to the branch you want to be on, with `git switch BRANCHNAME`.
>> +2. Create a new branch at the current commit, with `git switch -c BRANCHNAME`.
>> +   You might want to do this if you've created new commits, so that you can
>> +   find the commit later and so that it won't be garbage collected.
>> +
>> +If you switch branches after making commits in detached HEAD state, Git
>> +will warn you that you might be about to "lose" those commits and print
>> +out the commit ID. You can also always find those commits later using
>> +linkgit:git-reflog[1].
>> +
>> +Here's what that warning looks like:
>> +
>> +-------------------------
>> +Warning: you are leaving 1 commit behind, not connected to
>> +any of your branches:
>> +
>> +  48c09f6 fix bug
>> +-------------------------
> Is it worth mentioning that we can make that commit findable again
> (and not garbage) with "git branch BRANCHNAME ID" (or "… HEAD@{1}")?

I think that makes sense, will do. I'll also make it a little clearer 
what `git reflog` is for (it helps you find the commits even if you 
don't have the commit ID).

> Other than that, all looks good to me. I do sometimes wonder about
> lots of "include" documents in our documentation (vs. having a central
> doc and having, say, git-checkout(1) refer to gitdetachedhead(1)), but
> that's not something we need to deal with in this series.
Yeah I think it's a good question.
