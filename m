Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920173;
	b=rTVTccq1S+pXO1kZni0cj4RGsCX2RNg0QQooDPMmQZJuxvfMdCoz5Qohv6FC921zjHgL
	 GztEQ5bOqJYTR0AiwOxMxwZRdtFarsGaQAL3Kf7EW9mPQWP4T4oopZw+nM3A1iqsK8Sp5
	 /GSGVxUcb2YuOZ8MW27ERkyCvg/Ora/R1SSHOF75EClkUwGsCdtQ0sy3kxuMo9DZcHWGr
	 4iwCLl94BiNhZrbSSqAItW/XVPokS3vY01mayBQx4+PgKK/GXxka8cERq1FFx0aYpGX19
	 KGD7bpQdXXy8aocIFw33lI9ZVawl5ptjd6JbVsupg3l7v0VBv9NyT+ZOCU/OKY4H2rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3B6kTviKolVXqinLIdrBczFibS+SdVMy3QkSdQVRzl0=;
	b=HzIXfleFwvxfPc4zdE3v7sqISceZyX+llP0JlVuUzNvmXtWJvCO0+VNxYafTMwjcDefg
	 kmccYBKfBW30eS9X/ptpWGmjDHeGOa1662eoUMmMJP0TUx1ZHWPJfaTIxJFW70vfn7DC2
	 7uz0i4aVQKJk8VgD4QEWKaC9rMZxlYQW4E1XyG8zsKCm5l/x0bENk4WI5ZqlIE9gAnW4E
	 FPbHOtrN4yqx52aEH0ArXDo2m1LMUbYbGEMauduqPJ5fUCECzajCYkmxvQJMOnFJIz+Ni
	 8UaSD6ZYxt0iefVAxUvXGqOPzcZFGTmd80Z0ANIL4LHFxBQwpzvAkIWEIY8MDGn4fag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=RqTQeTa5;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B9E606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=RqTQeTa5
Received: from macsyma.thunk.org (pool-173-48-113-227.bstnma.fios.verizon.net [173.48.113.227])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BM6G4hg012551
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 01:16:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797920166; bh=3B6kTviKolVXqinLIdrBczFibS+SdVMy3QkSdQVRzl0=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=RqTQeTa5Zz+M7bnxbdwJnEp3AkbtaiSXTOo7xyy0HojIjjQXO0SVCk45rNBqSNPaa
	 cN1y6rSkI/V4DyH3PbSQ7HwJ9dCro+q6EaoalLliBT96+ldTOlg+JG4sZYZO1lCcRy
	 IbNfxeWoJ6gFZHLZWsBZbcwNSVQAjapI3Qd5f8Z0ssxt+knVi2ipMVd7xhzwR/s7il
	 mZDBGPJiW1Pei+oNuSJJhWaGKsOr+v4auW+g4ABxMxnphvEXQQnbMP6mYjJFH0EZ0+
	 Tr2JUj7/wAMXOLqyUbkDPMOy2vnQbsns39PagCs3yM6pAoPIO+Fy3D/EZhbcFMBWw9
	 BYAC5FtOURH6A==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id AFC722EB53A8; Tue, 22 Dec 2026 01:16:04 -0500 (EST)
Date: Tue, 22 Dec 2026 01:16:04 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Junio C Hamano <gitster@pobox.com>
Cc: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
Message-ID: <ayoN6Mx6kwlIGK2R@mit.edu>
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
 <xmqqjyl7pgj1.fsf@gitster.g>
 <ayTZ8tTOk-Q0urcm@pks.im>
 <xmqqik0rqbt3.fsf@gitster.g>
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
In-Reply-To: <xmqqik0rqbt3.fsf@gitster.g>

On Fri, Dec 18, 2026 at 04:37:28PM -0500, Junio C Hamano wrote:
> This is a tangent, but I was impressed by what a leader of another
> prominent open source project, whom I respect, recently said.
> 
> He says that he has already been practicing extreme vibe coding for the
> past 15 years with Organic Intelligence, and is not disturbed by the
> recent trend all that much.  When he muttered "I want to see X happen",
> his OI agents worked on the wish and delivered it to him.  The product
> may initially have bugs and needs to be iterated, and that does not
> change between OI and AI.  He has been focusing on building better
> guardrails (better test coverage, prohibition to tweak tests to match
> the new behavior, etc.) and that would help both OI and AI, but most of
> all the humans who cannot trust AI agents blindly.

I wasn't the person, but I can say that this has been my experience.
When you become a more senior engineer, you have a lot less
opportunity to write code yourself, but you are instead asking your
more junior engineers to create design docs. which you then review,
and once design is good, you LGTM the design, and you tell them to go
and implement the design.  That's not all that different from what you
do when you interact with an AI.

For example, while I was adding unit tests to fs/ext4 and fs/jbd2 in
the kernel, and lib/ext2fs in e2fsprogs, I first asked two LLM's to
create a plan for writing the Unit tests.  One of the LLM's was a
frontier model from Google, and the other a frontier model from
Anthropic.  I evaluated the two plans. and decided one was "better"; I
then asked the winning LLM to examine the other plan, and see if there
were any gaps or issues that were addressed in the other plan, and
then asked the LLM's to synthesize the two plans to make a combined
plan.  (Note: this tends not to work well with Organic Intelligences
because human beings have pride issues leading to NIH, but
fortunamtely, AI's don't have that issue.)

After the two LLM's had critqued each other plans. and I had a
synthesis of the two plans, I would then review it and only after I
was OK with the plan that I would tell the AI to execute it.

In the course of creating the unit tests, the AI found inconsistencies
in how the interfaces were used and flagged these as potential bugs.
Again, I asked two frontier models to validate the bugs, and they
would actually create reproducers to validate that bug was real (yep,
I was able to crash the test program), and in the process of
validating the bugs, they found a few more issues.  And again, I used
an adversarial review using two models to cross check their plans, and
the implementation plans had documented verification plans to make
sure the bug fixes (a) actually fixed the bug. and (b) didn't
introduce any regressions.

This is pretty much as far from the one-shot "vibe code me a video
game" that seems to be the darling of the YouTube AI influencers as
you can go.  :-)

Note that the verification proceoss can take a while.  For e2fsprogs,
part of the verification plan included cross-compiling to s/390. and
running the unit tests and integrations on qemu running s/390 to find
big endian bugs.  Fortunately, this sort of thing can run overnight,
or while I was stuck in performance review meetings (which chewed up
many days both pre- and post-thanksgiving; fortunately, I could have
multiple LLM prompts running in parallel while we debated whether an
engineer's contributions had Significant, Outstanding, or
Transformative impact.  :-)

> I've been thinking if/how we can mimic what they have been doing, but
> haven't come up with concrete plans to change specific things yet.

I'm happy to chat about various techniques for using LLM's in your
development processes.  Part of my job at $WORK is to help all of our
engineers in my department become more able to use LLM's to become
more effective.  If some people are interested, I'd be happy to set up a
Video Chat in January, perhaps?

Cheers,

						- Ted
