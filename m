Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174314;
	b=3msd9KFzZHduMb7FN+sB1mmbESI0jim0NLSn6EsvmL+QmjkKm3lTp5hxt2b9MbXwnwlE
	 Jbk8nhc0z3IQXIbGGPLQFmJU2SBGCYGz94zGfBYA3PMSbwK2U8nOSbCB1YNAFUJRNE7k0
	 7bswGgjV0ddfhPNEXJ9wkt5h2ZNZOqnKBl61pp21GK2NVgFZqBT4NgYQ7F/8mayKKITM9
	 PSgQwiJZNaPX/32SWrSN5DlOr4m8gnCpWvt7XtMnsl8SnNydEfQfVgBihxlZhPLB/xeJ6
	 5poM3dbRXE57hIwmHc3t8tyzm7sYvnYkmFSlI/TrIVJZUR5Ph6aF3oIRSIG1CJX/8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174314;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=/TQh313jrVYYijTeuy89EpKQ2lf91KByyLV/5U/F+rY=;
	b=dQ3EKoRCYpD7rNozDM2WqDiRhB5s2hScd2NnA1VHXFvugHXsRcd9LuQb06DV5aWnfuuW
	 bpmwvNJ94qGp1AiRBSJkzU5jHjaZ8TTigAHqk77qfL5zw6nwT/8Xzf1OE96J96JLc3F3V
	 xreD592PqgDMLJwkizKXERiLYcmrCroBQOSC6gmtXaJqcdw3SaG4r+L9pLnpRVaO8xWMp
	 KGK3Yk09E7/DtAzjHPTFUvcbPpxlf8jCVZ9dF/7zW4wc2Gdqbf0F6zQ3es9t4p+VpOA/7
	 8uGbB1S6MIChQrkScwBgzhJyDYmh+onTb1R+0Yl9m++NfQMPkGLH2P9LQvgkqiFKs4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=icoi4qza;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rf1rE6Cd;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055E4606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 04:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=icoi4qza;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rf1rE6Cd
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 575871D000BB
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 23:51:53 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Thu, 24 Dec 2026 23:51:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798174313; x=1798260713; bh=/TQh313jrV
	YYijTeuy89EpKQ2lf91KByyLV/5U/F+rY=; b=icoi4qzacVvMFfcHS5U6MXU+1R
	UWEwTnFMarHp8WVe0eXCxYssET7BESHhdIaJ+CD+XBlsjGmyi7maJKa74sFpndUA
	dR6tUnj4W5jNjv0rriuf2fmXHJL7ohhbHtCSeJSwuIeE6Nf6K4ZK3W6/6sm0heOo
	mvEPjkaYn87qah8wdX/S5HaQUq2athsyPrMrnx+zGoAQYiki2KDeuvWz/Rd9UVgI
	zuqYoI8LfIckl95VSMWV6PosPW3n935cPaDB57vdTfQ0QpRWzX5VNwAtzcrC/DPJ
	FTgDxR5Gm6EVy6Y690uMDNR8Z4NBvem8eawweZwWDhzIwZF++/91CQdSpsVQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798174313; x=1798260713; bh=/TQh313jrVYYijTeuy89EpKQ2lf91KByyLV
	/5U/F+rY=; b=Rf1rE6CdRWgZvkJWGFNv6dhek3v2VpCOSvS3EEmKRiiEaC898Lc
	Bb3+Ng83MN48iW4fcY7LZql+wdrA0NM/ckFdXZ/NZeJhfJaTuyjIyDXLnlHjJj8O
	KU6/WUkbh60BT+3wmk7U9t1JCqB41nWJaazyHNxmc4u3V5WgqHn1/tF9AsdVKqw2
	FSsJoEoW41/1PXtKvCDO4xPqx+4iQye0mxoFu4nPzsTHsW2EqtNRwM7Ye4ad6pzJ
	qR4E3BlwuUXyMW3rjuy6NpJPkbv0DnFL2yEAuqarPsGAUVd+Br957sVKYTIN/Hsa
	F4Q+S0OHUjvWVLnGhKPSL23pIBCetS/yb8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798174313; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SMqo+LMGW/cYz/RX0Fqs6FWiNFFP1G/x0eE9E7diylo3YPV
	pGI+Jx7QS/xfzZiB+6ir+yNHxi2bZe/rfZaiWehIyvhCfVxeosK/xJokBD6BaIQk
	O3REaanTCR+GfjxzlVq85SpTEilASOiSW1WJpdg1P7ssxIOEIBA6UfBrc30KeWJ7
	dOBLGq3FCbub4p6kUiEaD/Zy4vfGZHUZ4FltqJc5/uLH2C1EwtZm3p57H3/taY63
	HYQat/zQ5hH0DHHcICGV74qsRu2Znw1o0EixU0cZQCj+y4+XLk0JTo27GG0UPxE4
	Geq0VFOq5KYOeagQSaSF/Dvsa9Saf9dPBnAdCkw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/8TCFlCzxmf2imH5/ytwdSe1rIfCUwKfsMIHB60Wqf0=:IRF1n/rvWiVifPPijNVdWRjPRr/6D+u+7X+HqpNM/5U=;
X-ME-Sender: <xms:aPYta91oMmPNs6jq9d-4lSPQrLlSTNAWNP25kMDdqMAvLDnLObA19Q>
    <xme:aPYta2oUHQvJhmdzpO1-5J1gd4h_WWQ6AGRyR8KKW3pF1ydwPjI3xbCDK-vGKs78o
    5UYVk1A1NDCBjLt3t20XDTWtEjKa8POHlGGOWU7D5FLrihxIlxvkjM>
X-ME-Received: <xmr:aPYtaxjCjiCeN-VinDGDe6En2Kc9UD85hUc5GaaeJ_s5pm-rUTzQtZCvjNm5fXDTEw_6KmTpKlths0ovhEFdtBuCbDXdznv3SQ>
X-ME-Proxy-Cause: dmFkZTEBbsbaHpuSlPnjrAAEQ9gEy6CF+1heWot22PLTaZsgNo8uHENa8R5FaGsvj4YYPT
    TFAyOV5liqP1xQl9Bb6IQ9UcnUshSIQKoyBcSRWEgBu8Tq0JAkpLVO9llxjrpIDQIVljX2
    qrlfuorTS5UILOlrXZBxciHJ6kW+UjKPoYFvaaQMkcHJuLEYGOrQlvpsXEAQnIAwQzRtWy
    snJjg4QUue9ckhL21IDT+vSwWLt3BkXTMbeQhPU7ZtLdDey8vTGCp7OFlRsyVJym1HO17D
    ljkoCmkgKs7g3M/KJ94rzxRPJa63dPGV16MXeUjA7gL5B9oSGTSsDZ9IKeFaqvXcK+MKL1
    Gg0LdO0Et7Ok8X1+NwXz/MA9kAB1aaGdgzwae/eOechoBuNO9MSdGOCunZjfdPz3tufRbU
    6XXt6ZKb+kaG8pJI/naq3I2PTSqhz7+tB+aVU3lGe3kwYomG0f/18U1TSBW2O2gei0BIlK
    aaQ+dOo/UhpQuOTaeDq7wzpzaPlv0H32H5vk4yZiNbHjTsKIPLiLSCl0ghKLJYpXZGDh7l
    ldmv3PORWd0A//B7AaQCLYVJB0NY8Kh1b9/EVGaem7UG5xC7PH5TEcZEnYayb9QADZoftd
    X+3XosClxuRRXi3t5lE15qWE9uOMEqt/kLpncWStqtD93R6OLdTRjA4QTapg
X-ME-Proxy: <xmx:aPYta6_p1uob0770uoXgmZW3jZwJqnubEhzTlnB1UorcbUapCDycUA>
    <xmx:aPYta1XpSMRJVHq3aMrgHwo2SWvrfctgar8xLuzH4ZOMsgfg0KSCNQ>
    <xmx:aPYta2Btq_YOqtQP3lOLk1uyjtJGpoY5IjaDOqq-U1uyqxJOFu9ssQ>
    <xmx:aPYtayHOyOgN8dFVg702QxnlEVTQtJmJpi5vzVtIw4eZi1JnKmnRZw>
    <xmx:afYta2eUslnBkPXcRx4rU6HBKJpxUKOS0twaCdH9uRwpjNn0buc2xqLD>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 23:51:52 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  "D. Ben Knoble"
 <ben.knoble@gmail.com>,  Phillip Wood <phillip.wood123@gmail.com>,  Jasper
 Mayone <me@jaspermayone.com>,  Tuomas Ahola <taahol@utu.fi>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v13 00/13] branch, worktree: delete integrated branches
 and their worktrees
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com> (Harald
	Nordgren via GitGitGadget's message of "Thu, 24 Dec 2026 10:42:46
	+0000")
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 13:51:51 +0900
Message-ID: <xmqqld5e2c9k.fsf@gitster.g>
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

> Changes in v13:
>
>  * git branch --remove-worktrees is gone. git worktree remove takes
>    --delete-branch, --delete-merged and --delete-integrated instead, as
>    Junio asked.
>  * New commits: move branch deletion to branch.c and the worktree removal
>    checks to worktree.c, so that both commands use them.
>  * A worktree that cannot be removed is reported as skipped, with the
>    reason, and no longer makes the command fail. That includes one in the
>    middle of git bisect start --no-checkout, which Junio caught. --dry-run
>    skips the same worktrees, as Jasper asked.
>  * New commits: --force also removes worktrees with modified or untracked
>    files or with submodules, and --force twice also locked ones. Junio
>    suggested --force.
>  * Fix a branch checked out in two worktrees being deleted while the second
>    one still used it.
>  * Fix the base of a stacked branch being deleted when the branch on top of
>    it was kept because of its worktree.

Moving the worktree removal options over to "git worktree remove" gives
the command interface a much better shape.

The first eight patches, from moving branch deletion into branch.c
through --dry-run, --delete-integrated, name-ordered output, and
reporting skipped worktrees, look reasonably well cooked at this point.

In addition to jm/worktree-rebase-bisect-checked-out Jasper reported,
there are a few other topics currently in 'seen' that touch the same
code paths:

- ia/worktree-remove-untracked passes --untracked-files=normal to "git
  status" in check_clean_worktree(), which [10/13] extracts into
  worktree_has_changes().  This topic is already in 'next' and is ready
  to be merged to 'master'.

- jm/worktree-rebase-bisect-checked-out adds
  check_no_operation_in_progress() in builtin/worktree.c for am,
  cherry-pick, revert, and sequencer/ operations, which [11/13] will
  want to check as well.  This topic is already in 'next' and is ready
  to be merged to 'master'.

- hn/fetch-refmap updates branch_pushes_to_upstream() in builtin/branch.c
  to call remote_tracking_refname() for remote.<name>.fetchRefmap;
  since [1/13] moves that function to branch.c, and the refmap topic is
  almost ready for 'next'.

I think the smoothest way forward would be to wait for the other two
topics to be merged to 'master' while collecting more feedback and
polishing the topic, and then send a new iteration that is based on the
then-current 'master' plus hn/fetch-refmap (and nothing else) merged in
as a synthetic base.  I do not want to resolve conflicts with three
other topics myself, so I'll skip queuing this round and drop it from
'seen' for now.  We are just at the beginning of a new cycle, and I will
be only sporadically online until next year, so there is no need to
rush.

Thanks.



