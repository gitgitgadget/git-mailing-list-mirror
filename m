Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774956;
	b=S4p3emH5gOvlp7w79cfP6BAPglrIDoa+nA3u3YK3LHA4IY7yiRKQgvHqPpqP00Qeoy5l
	 2Ib8/Uo0YfZbjGo9StHUlXL8dvJXRVxgFMQ/VhQEHLOuk/I71zf8OOrlRvu/MZNMGx6ob
	 /JBTON+Pi+UU3eGIxoIJRRTsDiXImpv2LVwJZxUZFTQ1I3Nz1qsIgrnYd0os69Iw2Qy5m
	 /lGx2fKInfS6FgupFFcyQfm75A/XaI4V9/2kMfP3WlqEKaYUtHRttPW21HWhQygD9kD00
	 nuCy7lGibpW2WF/DssFPOp9Uia8nA3+Wxy07XxfBoYIG41E1tk7YtM+Ch+nIF9dFKEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774956;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=sK3M7ukdmya5JHyZzb94KjRzVI28xNWaDhBdW9I81ng=;
	b=M2SuMFZ0y7mqGt7AgoTkH7CHUoZx9/rCWQDVsVIv+ozac13O7e7G76Yce2O/IPMH28We
	 MJ39h55tGnyFqHOHZY/TugjZmTeCPSt66CT/VCHBqwDykqB8HaTcczKBWHIgXVHByh+Lu
	 FBrlCGndUOgfP2YzZUY2f5aQy1XH3HCTsHJlizuvIpB8hWYtOXZh6e0sCmS2V3Eyo3zJt
	 KTjBMNZ7NsiiAdvr8vytZbTp40lAvt1cgFBBHUS5Z5NvFBfoioAAE9qnBshdr5Tw/QwxD
	 rKovBSy+uwQ7RYgnY/4MZNW3D3bipCiZ0PV1ibOaNsKQy86LHqkQU0loxrm0+/M8Biw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ICjewx1c;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zUabKo9U;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863E3606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 00:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ICjewx1c;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zUabKo9U
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 90468EC01C1
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 19:09:14 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 19:09:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796774954; x=1796861354; bh=sK3M7ukdmy
	a5JHyZzb94KjRzVI28xNWaDhBdW9I81ng=; b=ICjewx1cpULkRgbRUor9sz/ezL
	GLRaWoRgQlIvZaSuIOw2SDMTxqqReM5rJ3Y6vdsZ1jFgU63y4g0iPp9AczF4BysX
	orOOT7VHm7cApAjUw9aHEDNyt+SppIAYdA6uGj8c5Fw8nTmdeNLsI591ZH5VG5TS
	A2dZvjSyjA38gLeE+DOmBT5wWtbmNIAsl9sjueoOfphFo0HfPHEIo8vAOMpx6st6
	PlQonNQkG+qNmHXJFr//QPDSobS3frNuc3J/i5P3le85Kwq6ZEAeOtg8Qq5KVwo4
	0XqmY13t1OSBvy14DBVXntQatS3sT0UiMSyTrbxbVkTrVUuynT1aIMadWJuA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796774954; x=1796861354; bh=sK3M7ukdmya5JHyZzb94KjRzVI28xNWaDhB
	dW9I81ng=; b=zUabKo9UxwLwj8Lnznof8BX8dB882BpK45egrilhz51/gsING4f
	M6J7gRYN6A1x0c5d+evLDjK8GaCXwwYXRC1xSeB502zyhpl8jqSKJlr7Ej/oGa//
	5tAIu17zyjV6AGmCARyxv1WdYnTuByZtq3cqqdEA8BAyDVlU681o9eF6QfxTgYvO
	cXKWsWForvwOOg61oy68WCvt2US8cbhQJJQMr5F4UjyGJ0RMSoiLI/V/kreNsfYR
	rvPWTsdN0AQPK7e1ArovcdGL78F46DI5Jp1br0fduYpOsA0pkto1mjs7SCcaxI/J
	RzbSVGUKDl/qZsVTonikTlijEnmgNYcHCPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796774954; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:f4shuFgJMMwAPbr5GaCIkTfNOG/Us7jMZsjKw9uhoJZSTRe
	rJKpd2cNSbDvOEWr8sNHQ0N0GrgYslGzlecRF9DFysakxuOeG0nWCWTX42Ue1RJm
	YiyAHMqBj99VtRp0p25cbNzNWut+TFcyfBnHlv+XKhb65zvRxUjUgTye9R6Naf9E
	UMVyRrRSj1Hr7DcKP/Qh5lNkCliNHCScFUeSxKZBg6+z8kZUzP29lLtrQSfPNCAI
	aJAGBb+JVBZthrSIT35650zbcI0KGQoy6m4jnu28eNfye6sqsLn3D6ktittUgs7o
	I1HfVNiZJspn4WmezEPQa0OACWFzossFDykaT0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:jj0TLCvs5DiEZCgKqtpRxVOIEIqiuVl3ZrbtoICkvK0=:tb0ojbgv+/cIenBizYfXTMIBmDrBfHpco48v5pbihGg=;
X-ME-Sender: <xms:KpwYa2csHUXBBYFkA3Dv1U20_5A2YJGly6NdGhdW6hRB0dDs6wTMqw>
    <xme:KpwYa3Myc0fxquENDV43OT0TUxA1W_3w08anr9jE4ucBJbw5ks_88HRbRzELPh5Fl
    yEew-fkAQS8_N-EusS8492KLGLRO8rGtJHIA9Y3Wvgha0y7fJiNSz8>
X-ME-Received: <xmr:KpwYa8jaTZUh7v_t9PVkYEFFSuwwN_aqbgQGl_3U6_CTRLLqB2AN7fte0awsbBq7arIFokJfj2ZfTzrKiGKVvFJwR-ZShOPI_3bP>
X-ME-Proxy-Cause: dmFkZTFZ5uKH9NfxR+Jc5H3MIKGyXPskX8Fx3LHdJMn9jM7PB2+oxnXcJwQ/4BweYUCZ4g
    XfPABGi//AWoBLZNm0t5Xv95pT9i8FF7+EuJPYfTMf6NJCO6+Nr0k5A/VF/OiXTGX+1UQT
    rnwNybgU3MfnqGyBsboWGrmJgFTPfDGXn9gmUXXHvYMFDDCGt7V7sbG96EVxRe2244gyP2
    r/LprxwFluGTOLp8t9S+jD8I4Dlb0tEVvZFGHbDONEkqwcaxruZjyQ1bsN1alNLAAoUIwY
    uPc9MPRenR/wROZgZsaicnqPbibIvSj3xq8+6CIDsVbb1z4588T4XVql2DxGhP58bMixk2
    klYGKBLAUof2bFoFRBGmFpFD0CEQGQznW+j1iy/dT9RaVRC1BDaa0dKT/qM12bkDOHvUrP
    /Iu4kcCgcYWFb3sDcsexWsBLVWV8pOCZMpeRFJMSeI52n3LF0vFdlftcK/0MAE0EYSXgil
    W3dYBxkWIeTq+gm0kvuDWf2BqPjFlJCzvpkjOxd26v4OT1bKUlrVEsVfTWSSLACkhqHE67
    vFKO9UqhRMG2s7GpT/CnuPwNGkbXbtjhVA7lexejuporbOjPy8T5ZyK3NEAcQMlssg2yBD
    iJU7zzY33o0YsZs0/F+On6deqGZXqabqjgphdbHLBBRusZTW3CoVaTHRZ70Q
X-ME-Proxy: <xmx:KpwYay3lNX4lDBp1Xwyot6MWUqh-3KTBBDbfEada6HQwqU4_TX5o9Q>
    <xmx:KpwYa-g3liGiW8mAceDIo6WqezuOWCvDiDYqoBft80wI74W0doVSQQ>
    <xmx:KpwYa6eLpktswHMDWltcxGi055xF9SiVsR-0NccIP8MzexwD4P9fiA>
    <xmx:KpwYa5mTQO-el6ihoSXK6VjESQ9jptll6CemO41qBX1EeTViEcBTtA>
    <xmx:KpwYawBL-0Hcs73UZKt8TrLBJ6ZLcq3W_nBRXSJGqjbCUV7wq5B8GSDC>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:09:13 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Aman Ganapathy <amanganapathy@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v2] mktree, bisect, remote: load the default config
In-Reply-To: <axet8WvW_OgqDgT5@pks.im> (Patrick Steinhardt's message of "Tue,
	8 Dec 2026 08:12:49 +0100")
References: <xmqqwlpkzizq.fsf@gitster.g>
	<20261208010926.57977-1-amanganapathy@gmail.com>
	<axet8WvW_OgqDgT5@pks.im>
Date: Wed, 09 Dec 2026 09:09:12 +0900
Message-ID: <xmqqld5zwc0n.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> On Mon, Dec 07, 2026 at 05:09:26PM -0800, Aman Ganapathy wrote:
>> On Tue, Dec 08, 2026 at 09:58:01AM +0900, Junio C Hamano wrote:
>> > Hmph.  I have a mild preference for the approach to match "count:[1-9]"
>> > to ensure that we do perform a hard-flush (or more) regardless of the
>> > ref backend, over the approach taken by this patch to completely ignore
>> > if we fail to hard-flush while using the reftable backend.
>> >
>> > We do have the REFFILES prerequisite on one existing test, but what it
>> > checks (i.e. origin/HEAD.lock) is fundamentally tied to the reffiles
>> > backend, whereas the new test primarily cares about fixing the total
>> > lack of hard-flushes due to not reading the configuration files.  Unless
>> > we really want to ensure that the hard-flush is done once and only once,
>> > the exact "count:1" check feels brittle, even if we limit ourselves to
>> > the reffiles backend.
>> 
>> Yeah I see your point here. I'd rather do this the right way, so I'll
>> send a v3 that matches "count":[1-9] and drops the REFFILES
>> prerequisite, if that's ok! It might take me a day or so to get to it,
>> but I'm happy to learn how to do these better!
>
> An alternative could be that you prepare a repository, copy it and then
> perform the operation twice: once with ref syncing enabled and once with
> it disabled. You'd then essentially just verify that there's at least
> one more hardware flush compared to before. That should work regardless
> of the backend while also ruling out that the additional flush is caused
> e.g. by us flushing objects to disk.

It is a good point that there are sources of hard-flushes other than
the ref subsystem, and a positive number of flushes alone does not
prove that the subsystem is flushing as designed.  The "run it twice
and compare" approach does help improve it.

> But even that is somewhat flawed, as you still don't know _what_ was
> flushed to disk. So that additional complexity may not be worth it over
> disabling all non-ref flushes and then checking for a non-zero number of
> flushes.

For testing, it may be convenient to have knobs to allow different
sources of hard-flushes, but from the usability point of view, it
probably does not help users much.  Perhaps it is OK, as long as our
default is safe (i.e., anything hard-flushes), with knobs to allow
disabling specific sources.

Any time I float some idea, others come up with many interesting
alternatives, some much better than mine, others great and cutting into
the issue from a very different angle.  And they present their ideas
with a clear description to allow readers to decide if they agree.

This is one of those times when I love being on this list.

Thanks.
