Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303189;
	b=q4JlZnh3EgHiJFGSlHsVEWj9oIH3iaWV2j07jIHhrYXXyIqldXYy3YPuEcvAXv6SRNEw
	 HhpyomXFMB7Ht0qL/zHgUmiusaFejvuJ3HlJFQog4XKVn+uhehBmFMyvhgkm6SYT8ooyd
	 7yUgWxLABhRLInS6Bnq4YHi7rMbkQu35pnp9zVZ+rmX2yRLBjIcDw9NInfsT5zesPljDy
	 l7aq0hHPqx8TNP3pSx1/V0Fm5Y2n/aP9XlT6qQ53ID66W9aKNbwMYyU34x0RFmeKFYBN7
	 MQDWxtsyfFg8B0KB8zikX82pleABidiqRpXzLsZupJ7ns1JbS0QyVGSxwU/b4EZ84mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=POBkuesOGfg7nouTYatn4FIwBxqSs/j50GHBoEd2FF0=;
	b=vuX8JZEyrMYnaFIXDsVVR/N1BYl+Sv4PvG7eAqUvGYaaZ3yMHy1vdvNW7PdtsW//rJRt
	 QNqV2f4xW3NNloCjCuuUK1eNX7etkKGpwX1LF8Ya3bBvwpti+ND5vXrDXzpbaT6ujuMoI
	 xx2KXZarNGduGyfeNYOHI+Zh7ew47LjTYfMURBJc/6isPumO4GWe/x41aVvF2IICBA6qU
	 CO+7/F+l0DWlc4YVBp18rCgFsxzMPahyk0B4PWxEcvKNMftae/zORex2YmFyPwKAHWOOv
	 cgBkqL894qfRJdyY9L8eDA/g+LSruziFBY8Wg9Q27E7P7rax01+uhrVDM3DcUjtgGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=VznwI0il;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD87606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=VznwI0il
Received: (qmail 88337 invoked by uid 106); 15 Dec 2026 02:53:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:content-transfer-encoding:in-reply-to; s=20240930; bh=LIeF10xNWNEh7oQlpHxDXOTpa7LM22GzlRjoUAFqQmM=; b=VznwI0ilXLFVJLPbcFlSa0RgEyzmJ0HaXpn7j+p3l4HHpIQhOhA5bfnEzUhY8x7TXEokueaKPK0vGmEoGBZwU27b70CDeJSUbXWRCYLPugIDA5O/Bw82+dI77bjltbQ2UiWAKyHaCUIFnjD351wGf51XAsf163MIFM/+kgITf/RxD86OFEe6xOHYfHdkxtcaBUr3aBLZtMQMmNnGS9oIUfBakAR9G8TYfukrBC7p3rowdEtml1m5Sn1/rMEyhq1fxSBbD9WAFcuIfot2GMhz4ZXuXFDkA2eGYW95tmoQZocBchcaFRLvs0xkHMGvZiMLvoN9r7rlaU85lPpvDzokxA==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Tue, 15 Dec 2026 02:53:07 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 110721 invoked by uid 103); 15 Dec 2026 02:53:06 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Mon, 14 Dec 2026 21:53:06 -0500
Authentication-Results: peff.net; auth=none
Date: Mon, 14 Dec 2026 21:53:06 -0500
From: Jeff King <peff@peff.net>
To: Junio C Hamano <gitster@pobox.com>
Cc: Christian Couder <christian.couder@gmail.com>,
	"brian m. carlson" <sandals@crustytoothpaste.net>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, git@vger.kernel.org,
	Patrick Steinhardt <ps@pks.im>, Elijah Newren <newren@gmail.com>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 03/13] loose: add a flag to control whether we write
 mapped OIDs
Message-ID: <20261215025306.GA2115290@coredump.intra.peff.net>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-4-christian.couder@gmail.com>
 <3b70d34b-5dba-48fb-ad5f-137e73c36c78@gmail.com>
 <awiwQoVqW5MJZpml@fruit.crustytoothpaste.net>
 <CAP8UFD0mJKQS3sGDFTi+1Q22f4szcAnL+LH1hR+iBO94GXfBKA@mail.gmail.com>
 <xmqqzeub8n4f.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <xmqqzeub8n4f.fsf@gitster.g>

On Sat, Dec 12, 2026 at 07:32:16AM +0900, Junio C Hamano wrote:

> A funny thing is that Peff's log messages tend to be more detailed and
> longer.  We more and more often complain recently that proposed log
> messages written by/with an LLM are overly verbose, major parts of
> them miss the point, and are just collections of unrelated facts, all
> of which contribute to making them unreadable and unacceptable.  If
> one writes a long and detailed log message, I do wish they would
> imitate the writing style of Peff, not an LLM's.

You can ask it to imitate me. ;)

A while ago I prompted something along the lines of "Can you write
commit messages that use my voice? You can find many samples in the
current (git.git) repository".

That resulted in a "skill", which I'll paste below for reference (it
also refers to some example commits it pulled out, but I won't include
all of those). Some models seem to be better than others at following
it. They do seem to like to say "what" and not "why", but that could
probably be tweaked in the skill, too.

Of course, I'd encourage everybody to use themselves as examples, but if
anybody wants to copy my style, I don't mind. :)

-Peff

-- >8 --

---
name: write-peff-commit-messages
description: Draft, revise, squash, or review Git commit messages in Jeff King's established style. Use when Jeff King (Peff) asks for a commit message, when a change in Git should match his existing commit-message voice, or when explicitly invoked with $write-peff-commit-messages.
---

# Write Peff Commit Messages

Inspect the actual diff and relevant surrounding code before writing. Explain the
change accurately; voice never takes precedence over technical truth.

Do not scan `git log` for routine use. This guide is the cached analysis. Read
`references/examples.md` only when drafting or revising a commit message and
closer calibration would help. Inspect history only when the user explicitly
requests fresh calibration or project-specific precedent not covered here.

## Compose the message

1. Write an imperative subject in the form `area: do something`. Keep it
   concrete, lowercase after the colon unless a proper name requires otherwise,
   and normally at most 72 characters.
2. Lead the body with the existing behavior, symptom, or constraint. Do not
   begin with a generic summary of the diff.
3. Trace the causal mechanism. Name the relevant function, data structure,
   invariant, ownership rule, or code path. For bugs, explain how the bad state
   arises; for cleanups, explain what makes the old complexity unnecessary.
4. Introduce the change once its motivation is clear, commonly with “So”,
   “Instead”, or “We can fix this by”. Explain why the resulting ownership or
   state model is simpler when that matters.
5. Mention alternatives, caveats, compatibility, performance, or tests only
   when they clarify the decision. Prefer measured claims and distinguish
   theory from observed behavior.
6. Wrap body text at 72 columns. Preserve literal diagnostics, commands, and
   code examples when wrapping would hurt readability.

Match the explanation to the change. Use two or three compact paragraphs for a
local cleanup. Use a longer investigative narrative only when the bug has
surprising layers, revised hypotheses, a race, or important tradeoffs.

## Match the voice

- Use plain technical language and short paragraphs.
- Narrate reasoning when it helps: an initial interpretation may give way to a
  deeper problem, but do not manufacture a journey that did not occur.
- Prefer concrete statements about behavior over abstract praise.
- Use restrained qualifications such as “I think”, “in practice”, “in
  principle”, “may”, and “seems” when certainty is genuinely limited.
- Call out awkwardness honestly: “a bit funny”, “hacky”, or “a little silly”
  can be apt, but use such phrasing sparingly.
- Favor robust interfaces, explicit ownership, clear lifetimes, and simple
  invariants over special-case invalidation or hidden state.
- Avoid salesmanship, inflated significance, canned headings, repetition, and
  conclusions that merely restate the subject.
- Keep dry humor rare in commit messages. It is more characteristic of review
  discussion than permanent history.
- Do not add `Signed-off-by` or other trailers unless the user requests them or
  the surrounding workflow clearly requires them.

When revising a user-written message, preserve its valid technical judgments
and level of detail rather than replacing it wholesale merely to sound closer
to the examples.

