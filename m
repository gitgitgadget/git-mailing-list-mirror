Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386450;
	b=P/AV1ItPKtFC7+YHzzT9MbI+y4AzAClIC0U7wdpRbmx4XugUeSbJwjUHHALwKC6+sKXB
	 SAaF5HX/9bfr3PmG9zi1eSodyAhSZs7OLyzt0qI7Wc271gS5WfELrrBVAvQJThU7riOcI
	 PPjQJvQtGmiWdKcX5UctlyxTjcpBLBabVJlEqokJZny5Lmwq+ie8yq/QN5rG5IYiljBip
	 CmXFsyZVnuazoCuo3/Ir4knlv8cPAodkshBlw+zdq+kiprlTrvRs0qCT1ZAmuTuCWJoZl
	 U1gF84qh2mkwFmhz1cjkxKVWf+r9ooGpmqkF31I/NI3P4EqXHHRJHV5NcRTCWdMu8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386450;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=br3j2heGfNbEEeGSplRgfUr70/zAv+PwdNRdwQOiuxA=;
	b=f9VaR3rc4WjfSPvwtp6ncNnUmQ1hWQI8kRsNybLbXFX7RxROSXz9LxsMorADXja6p5UY
	 j+mR7Ve5+0yKZthbgTonb+09rH/J9qV7Lj62aOay/6j4HfyoEkydDhCM106cf0mUvDcT/
	 781X2s4A1/ZNUjnEIAay6RkD/4d4xzmjBvJX2RXdrckDxdvwtFcwRCWA5GpfD8sFDmvH2
	 UWevRyHdwntKo55Hk2oXfRaGSzJXlJKV/Zt6szvC6Y58V4KBYM3c8UedwwbRK4kXuV/Bf
	 PAb67kDgOlroVgKncnh9H+BQjro9mid1qAguiN2o91ORdMNe/z7ByU35CPZEjvhsTLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="C2bZq+9/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZHmHWNpP;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0CE606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 02:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=C2bZq+9/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZHmHWNpP
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5BC5C140020E
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 21:00:49 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Tue, 15 Dec 2026 21:00:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797386449; x=1797472849; bh=br3j2heGfN
	bEEeGSplRgfUr70/zAv+PwdNRdwQOiuxA=; b=C2bZq+9//OmwTGc1pjMZxzeMPK
	TXaw6kTkAg9CgWdenADJte/qxkpsCDGti5LTAmQLJzKGeOMOQQrkqiEhy2JGv0Di
	9UbaZtoClNL3tK5A6Mjk3QKhjSwSZuInc7gB0853WsUfxIL8I6MEAZYmkTM03w+H
	ikFXQZr9fQLyDV7yE3RA924iY5YZriTORqTVBtSamIF6Ud0oaEBnXW707dX6MA+1
	YOD/+ZOBQtKVFqG8HOXI3ItIAlae7wtE6VfG1RUW0GNo9sMiHzCzoYBoGhoF+t6H
	HfVz7Mqp7fnzdWcdSYkIh2dP2vZFWotreaFMTlmuwffbOIr4ME5OmtxU71Ig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797386449; x=1797472849; bh=br3j2heGfNbEEeGSplRgfUr70/zAv+PwdNR
	dwQOiuxA=; b=ZHmHWNpPz/uLlwAgIf71jMQu/1avozFMnkhhhNql61bZfGAEjX+
	j3EHq0+z5PvWpfVya4cJ7XQZ2iu/mn4j7Yusfh6PlK9+IT2KdjHhTNlONf7r2tGT
	xU3lA1TWIqPm78Blpz0jWSSihUoihIZstsbSXWXat/eH0xC+QGxhFNF9GWImz1R8
	tU43IOmWa1zIaPBAR8N+BsHjsubZyIgieL0waU1wnPMoD52gbHoqMUr3kvac9DwG
	fqYUhBR0VHS9D0PBYfokl1IXIXFVYfUZ8w2RmjzCRRLXm4tJvsverdub3HfWF17X
	LIPObaBKb1HWl/LsB6LJACxOR5RRLOWG8Bg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797386449; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:d4NYfelE2Ai6Auq/hy7KI5K3IotYV1R6EVW/qo1LmOaYdtL
	+GPH8eRehaK3cgTIQ1ch1cQRJgEbbpOP0m1zYaGlEtk1BrmQFTOzn/Q41GcXS0jJ
	r/SAS5QwD1EYUwm2LIy4qJkGvJy09vJgUTwOVkxs9xG3I6UNkhdAnGV9UWyqiM8e
	DJtrYVWZOs/2SU9G8pfGa5MlZrR3JZeVnY/gA1VxBaslKZoVNDCHBguR5mviDw/k
	4hzR4wTO4bqNk3g0KO9uJTgri7qYMBhGgs9/Tu/lRoAO0eV26hoa7DlHCf+itik8
	ZH+ZZItrPjDvQivcGIsi7E7EMu0iusyuMnAi69A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:EOHTz2pL5JHjlDOq+uL/VY8MJOKt0bbv3EhDzfIMFDM=:2bu3OgjX3uMm4hNaCTmr8iqXwHSsCBAS76mM97CQ4QI=;
X-ME-Sender: <xms:0fAhaxhgL3GtnkK900GtfYrTYhFqoXS5zM5VV5wuvFhO7pKQNulygQ>
    <xme:0fAha9dxc9mNiV3hy0HgRsLX7201LyH77oK4DcPyToqR_JtNcN7QEC-sP2EbddCnX
    Uf3UX0fyvb5ggqf1OPzKmYMCcUoJYc6iSq_h0TFaauWH1dTZlfpLuk>
X-ME-Received: <xmr:0fAha-eqIOcgJxeI6uCtHXeo98Bu3u-cDIuIsk5BRTvNmS3qOuNN5Ceo6bIN-EcqwuyJWJrBy-q9nq7DLzvxBXIDl14xR1HUIA>
X-ME-Proxy-Cause: dmFkZTEggsAe0sQ6OeXx6p/Ueh27qcz16KPCczus4O7tTvAL0v3oipExgFbdiMIx2O5qD7
    X4QfOw5avKhdSy/o1urDcQXeGxrpneT1jRExzj+GH41zjEPbC/6jXQq2k8dE46KppaJB/e
    k1ADT+eWHJnDSGBhYfvLfHUwm39y+/isPesEC7ppspnEixsRjoguzFNbRwTIukEQ33DHld
    Uty9iPEoA/jCO2X2ro/6GZCaRvl6TAs+FeMXCQXkObTdMdKCiwBMt/XtCJBA2TqNuJmNtz
    EJQTkMehDmIcV84Ix/oqiFI3CWnp66+om+p4c5uVnY9mSMNHHAU7un0brw7o42/DB6MKrM
    8tUKgSpYFNU6zFYD+QeuE+Q366AQpqZ9o0IX3o3V1qViJRvQbkVesd0jWo+WRqQLA+tblm
    EiBrIh2XZZs2Zwx/kHtiux8azf2bbBwRbQYe2naMQM03ilQzFB2TgJtLIirGS1tbprlhkZ
    rVwquSMumodE5UMAuDN+FI5mXQlUW5kX8kTGFlPoO2Ba+uXpZPKqOmF9atrOEIjaiVinpq
    8qyDl5csEHcqKRMwu11kHPJx+Mv/1NNX5wTwFg9qsOipBXxNtzb5wVSXI6wEQ515vclJzr
    S8zT7hAEk6fPYkAOAHva5R0RkbJy424VjsVoY7HHlCNIpM6+4w2F2L3CeabA
X-ME-Proxy: <xmx:0fAha__RMorfs28zlVp2Y-pXbwxFzp4RJXk8XSLQseqLvxLcNiO4tg>
    <xmx:0fAhayn_w6OAGC8O3w7ZS-FCHFH_EfAc4zFcBDsZZBuOrpYIm95LCQ>
    <xmx:0fAha5_7D6TTAnqevRkoSQ6wrUk9VZL-GZnvYowAIvMvbt7oIzcYag>
    <xmx:0fAha4kGRn1D7onomhhxx2BcrOdyVxuKPUhN4mOkSDWoZQejWdwfBA>
    <xmx:0fAha9cues2vGA7ZTivQc1M5k6bD6vq_bZlJ3oSdHdN-1mNVx9Bt9H86>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 21:00:48 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: What's cooking in git.git (Dec 2026, #03)
In-Reply-To: <CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
	(Harald Nordgren's message of "Tue, 15 Dec 2026 09:58:30 +0100")
References: <xmqqv74v7ntm.fsf@gitster.g>
	<CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
Date: Wed, 16 Dec 2026 11:00:47 +0900
Message-ID: <xmqqa4m60ysw.fsf@gitster.g>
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

Harald Nordgren <haraldnordgren@gmail.com> writes:

>> * hn/reflog-operations (2026-11-07) 2 commits
>>  - pretty: add %gb to name the branch of each reflog entry
>>  - reflog: name the strings that mark switches, renames and rebase steps
>>
>>  The 'git reflog' and 'git log -g' commands have learned the '%gb'
>>  format placeholder, which decorates each reflog entry with the name of
>>  the branch HEAD was on when the entry was recorded, parsing the
>>  historical branch name even during a rebase.
>>
>>  Needs review.
>>  source: <pull.2448.v5.git.git.1794052536.gitgitgadget@gmail.com>
>
> Let's abandon this. I don't see myself actually using it in this format.
>
>> * hn/status-compare-branches-default (2026-10-25) 1 commit
>>  - status: compare against both upstream and push branch by default
>>
>>  The default behavior of 'git status' has been updated to compare
>>  the current branch against both its upstream and push tracking
>>  counterparts.  This makes it easier for users with triangular
>>  workflows to see all relevant comparisons without needing to
>>  configure 'status.compareBranches'.
>>
>>  Needs review.
>>  cf. <CALnO6CBD2aGg_wDZZsT-mWJ99MXYUycx32JfsK8zJXfcmjTBDw@mail.gmail.com>
>>  source: <pull.2458.v3.git.git.1792925493844.gitgitgadget@gmail.com>
>
> Let's abandon this, there is no support except from me and Ben Knoble.

Considering how much reviewer bandwidth was already invested in these
topics, it feels rather rude to unilaterally retract a topic like this,
but that is a sunk-cost fallacy.  The lack of review is a sign that
other people are not all that interested in these topics, either, so it
is unlikely that anybody would step up to take them over, so I would
drop these from my tree.

Is there something we can do better from now on?

We want to see topics that attract no interest abandoned at a much
earlier stage.  An author assisted by AI/LLM can however keep rerolling
a topic with apparent enthusiasm indefinitely to keep it on the "What's
cooking" report, once it hits 'seen'.

I have been trying to tighten the threshold to queue a topic to 'seen'
and list it in the "What's cooking" report since this barrage of AI/LLM
assisted patches started to surge.  Perhaps we need to be even stricter?

Another thing all of us probably should do is to question the intent of
each topic we review even more.  A patch series that perfectly
implements a feature nobody wants may have no grammos or typos in its
proposed log messages, may not break any existing tests, or may add new
tests that it itself passes.  These are important things for reviewers
to ensure, but the effort to do so is wasted if the feature it adds is
what nobody wants.  I am not sure how to solidly encourage this.
