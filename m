Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997292;
	b=vtA1fdktFkQUyC8CFwqCdTmMDh4d76JRmGwOZdDMln5yEbqqpoAkshCYkBJafK0MhA8n
	 ZqEpQgvhWeiNrQ3ERwUgKX0HkRIUMaBnDOE4quJUVHIEJy5PawM0jKolh3OI3S5FRaTZF
	 /bpVr2n8XR04D1eTaBm6gW2q6+NimbyetVuguDjCbN1cCIZ9SH8r9Y64/rtNxh1JdunAY
	 S00VFeQeEWZ4m+Hyz8WLpF4XC2bdbUoQ7QL+Mh09Yg+azJr5GeYkDAdiZbN1CghR/+L63
	 FR++pdLbwm5oLM3BWIzB1NPx4yktkRPKLppThb2r5bDCT3PmRWilCkOES/0Wxyk94FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997292;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QJuTrDamMp/EHcRqU/bJN7q0e1I0wpFF2k0gxMZ6hzo=;
	b=j9a0EjabdI7uTtSlw4YPKvEoBZy6fMJOjSRoK2sWxNB+Q+qZgu9xU7MgjPJ5v0sXt5/m
	 SWaz5fTgr905Agv7x6Qy9HQhr8xHXHCA1XTKFqlHh5Oy+XaiWXzjXaDkysPEU7SuRagae
	 oygGCV0/N7LXXHw3OLyhtczRtPCUZJl+SJEQ0rjeZ52pp5l2NDsqmFju/p6lnrDre7+LK
	 CAKVHHFpGZ6SqrifwJgEV7wvAaGngSFEoLjgVYJs7vr+uUdYbmrIH5brNsgJFnha1AHrd
	 LamjgqtqtpaZuyKXSpA1RKjlMbWB+YAQrbgQf425QuDCs6RO7i3bB7ID0mDwMAsiMJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jC5+vnFc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uiJ4aYOv;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A7F606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 13:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jC5+vnFc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uiJ4aYOv
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8934214001BB
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 08:54:51 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 08:54:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796997291;
	 x=1797083691; bh=QJuTrDamMp/EHcRqU/bJN7q0e1I0wpFF2k0gxMZ6hzo=; b=
	jC5+vnFcffOOXEkKGM0qv5OeM3nitQCwbFaMJ87K5F6fuYBcONJ4ZibC0/4qQihV
	DqDSaDa7GDYUH/sTLRu8hUGiLO3poJWAWkvdez/L2e1WLI4D3kYb0bs65j9won7g
	ILrj0PmTsHg2EHiw/OnACMT67rLIpTdaSiKtAfzsBwjnhPS1/5emU3uwhHKdszDj
	Fldof77O9/LRyiQi/sDUAnF9K5RYbcuOoEdQBeCJsyZETKMFXYB5KJk00Vxp7Hmx
	3fKx8fvWnYcpJdRSyftdlwWBH37uXjYnFj4RdG9Bcg0CdgkUsPTbv83wV0j+Zsra
	+BMIBbTh3oohywRiw9D2Gg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796997291; x=
	1797083691; bh=QJuTrDamMp/EHcRqU/bJN7q0e1I0wpFF2k0gxMZ6hzo=; b=u
	iJ4aYOv5ngsR16dXKtkIkB6brYDG0pYq0700M51Difauer8EwL0NohK1sTh0xRpr
	uWzVydoYi+aAfwtjUP8+LCtwYVP/9Kqg9lbvxcK83eekSYzM7pMULlsosyVzrvjQ
	AzIgYfwXFXigIMMP4BYX6WCj7TRifXelqqAAUBxwseontqhSGfl0/D1XPZNxMBN9
	47z6adaYdGKaT23/aCoSBRzT8lwxdqkNCpC0gXtEfBsMKlFg9+wjAua7YygJjwwm
	TH5VdwWi85cbnuXolcLCzb3lNIJRRDGXaykCixjVf3z2B2WgiZVPzA24bwZIoA7N
	IX9VbEjAzDxh93FvsvQQw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796997291; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:I+HoxDXubuuF9BVpmfWGKSw+8iJNCQvaZ2JtxTEI1tPMR+o
	NfAXDSczyij724CgYhbR2BA6SZaxX9L8mg4ZSPk7S8RH9f51omdV51r6UfS/pGbq
	52ie/EFElWY0tF3Hf3suaSXblibd1opYjGgtaPe5AL5G+I3K6UuxZSWRNqN2kpMO
	LxoSkH+qZaPiJ+crur6iCLzAl5Rj7RE6+abTrowU15EWV38VANVrzrJO38AJltuY
	pNKmAgDHSTXJLbLh09BUlqC20uypwXGNIsH1XKOAfPYf5NuZFwknCgyOiZsZnuNW
	LSrvO483jy4wcGD/wOoPrbIptUaEtrVkzWm+epA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:1kYgIroVZKDdJ52OJlJv/L7ZQd5sgCHKQREnh2Yxk8Y=:qtVBPOL13UsBsu5wCEwP/0prnv9WOdi8GuYsr8vF1xs=;
X-ME-Sender: <xms:qwAca9-zR3YMTIhttHgN9zcN9CiZkhmlEACjxiCz2lYpUt2SZ28orA>
    <xme:qwAca1YxJ_NhH2mYttZsU8CS2SkS_M2iL3Lqq4BBDFpaOdsw9rBebFypGOy5G2Kyw
    H0u-Op191HTiSSXLy5IuZQGCH51x0witN5NXuQm8zVYT_8AwDA9HiV1>
X-ME-Received: <xmr:qwAca02gDhb48XpM7tuUiIVRzPt2fzVRkXwFPuj-Um9NYwzngraxJWEAcl3VWUK3b7MDURkl58BCh_xla6_TXjkgZYeEVspl9ZRs>
X-ME-Proxy-Cause: dmFkZTGUTuNE49vbIFFQioBQ1NdyPrVzOFHgQ+cjF8hjehP7hmi7x1v8YvNaDn0zqW6OvS
    ypTVQaAePElog2Eqw5IWO+UgqlHwpHuqB5J7Mj6KsCZwpcV7JEiI2kmD4pP9JxGq3ieNfX
    ICxpFfU4gHI9vHIfqunGJbL7Sntbx2mH/Qx/JqKwrmkuMoxsRT1Vd9naZ1VSmMlrd8cyI6
    Vj+D0wDEK+Thv7mXrQVjv3qZvT7RKiwlWf+JhisCUkpsV/HHqBatAMHckYRGlmdVWH+Vy1
    w7IcLnKne45Snf4LZY49MLOTfxsVfSxkc2BgKMp9MqjXHnyDmY7NTj5PYMaEKgU87op9tI
    cbityW9DH1gn19UmBuM1qRsENijsQYL32llLLNKSbPp9fjeBpYzl6tyTZjYQLks3X9wyEQ
    2CsnmUwFSAeS1VXU7U+Tb7uEb96/YiiKFu5O6noeSA3s3HjQk8CwOIJDbQSAev/UOWgr6i
    8cYbQX8BNKbGzl4x5pLMd6QBIa4pDpOKNShkoXO4D0S064RGMb5auoFX/6vw1BulTkme9g
    6duezwrTd9fXCJVCsD5akQIFU5yHFfUnTgr5Hxd9qFPOwU0s8hJN6lOID5lwof8IRYRiyD
    rrDsJR05yYbFrpiKMmH+eBStwDUT8NtYmoaTyaEysAxWAxQZdzWmC9/QfQXg
X-ME-Proxy: <xmx:qwAca4beKPnf1O0G-pYnRTobDvAQNwsXMIm9-SgzJaxNCFk6FFkjKA>
    <xmx:qwAca0LyUIzuN8tU6BH6wuOo75jjVwOJTC9-3yx-K-1pTMBRHdAxEg>
    <xmx:qwAca_GQJpifD19TQqYqHDhWUOEfPnymwvLo8hx-QFtpn5qNKWrQmw>
    <xmx:qwAcazuz2BhS_4CQbatrcPvW2zmgmtevX6i1s7TtRXQpqOcLEaWzWg>
    <xmx:qwAca_AZdyCABKG-c1G_f5g-GCgqfwo3RGpfiNol6NymHswd2mJJtSYg>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 08:54:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Antonin Delpeuch via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Christian Couder <christian.couder@gmail.com>,
  Jiang Xin <worldhello.net@gmail.com>,  Antonin Delpeuch
 <antonin@delpeuch.eu>
Subject: Re: [PATCH v2] doc: document the current project governance
In-Reply-To: <pull.2479.v2.git.git.1796905715268.gitgitgadget@gmail.com>
	(Antonin Delpeuch via GitGitGadget's message of "Thu, 10 Dec 2026
	12:28:35 +0000")
References: <pull.2479.git.git.1793632435937.gitgitgadget@gmail.com>
	<pull.2479.v2.git.git.1796905715268.gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 22:54:49 +0900
Message-ID: <xmqqecbndis6.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Antonin Delpeuch via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Antonin Delpeuch <antonin@delpeuch.eu>
>
> The social structures and conventions in place in the project are
> not necessarily obvious to its members, especially to newcomers.
> Misunderstandings about the expectations of the community concerning
> certain processes can potentially lead to conflicts or friction.
> The ways in which the Git project functions could potentially be
> improved too, but identifying areas where improvement is needed
> is more difficult if the existing conventions haven't been spelt out
> explicitly.
>
> Document the existing project governance in a new page of the
> technical documentation. Describe our current ways of working
> without claiming to set those in stone as policies.

Thanks for putting together v2 and incorporating the answers from the
earlier thread.  The overall structure and tone read well, and wrapping
the paragraphs makes the source much easier to review on the list.

There are a few markup, cross-reference, and build-system issues below
that need another reroll before this can be merged, I am afraid.

> diff --git a/Documentation/Governance.adoc b/Documentation/Governance.adoc
> new file mode 100644
> index 0000000000..5f3424c75d
> --- /dev/null
> +++ b/Documentation/Governance.adoc
> @@ -0,0 +1,114 @@
> += Governance of the Git project
> +
> +This document describes the social structures in place in the Git project. It
> +intends to be neither prescriptive, nor express a judgment on the merit of
> +those existing ways of working.

"to be neither prescriptive, nor express a judgment" mixes an adjective
phrase after "to be" with a bare verb.  Writing "It neither intends to
be prescriptive nor expresses a judgment on the merit of those existing
ways of working." makes the parallelism clean.

> +
> +== Scope
> +
> +The Git project develops a free and open source distributed version
> +control system. The scope of the project covers
> +https://git-scm.com/install/source[the git.git repository],
> +associated repositories hosted under the
> +https://github.com/git[git GitHub organization] and the <git@vger.kernel.org>
> +mailing list. Other spaces are considered external to the Git project for the
> +purposes of this document. For instance, the Discord and IRC channels used by
> +the project are autonomous, managed independently from the roles described here.

"are autonomous and managed independently from the roles described here"
avoids the comma splice.

> +
> +== Roles
> +
> +=== Maintainer
> +
> +The maintainer is the head of the project.
> +Their primary responsibility is to select patches submitted to the mailing
> +list and integrate them in the git.git repository, to which they have an
> +exclusive write access. The maintainer is Junio C Hamano, who was nominated by

"integrate them into the git.git repository, to which they have
exclusive write access" ("into" rather than "in", and dropping "an"
before uncountable "access").

> +Linus Torvalds in 2005.footnote:[https://lore.kernel.org/git/Pine.LNX.4.58.0507262004320.3227@g5.osdl.org/[Meet
> +the new maintainer], Linus Torvalds, 26 Jul 2005]
> +
> +When they take a break, the maintainer delegates their responsibilities to
> +others. There are no firm plans about what would happen if the current
> +maintainer was to retire, but there is interest in preparing for such a

"if the current maintainer were to retire" (subjunctive).

> +possibility.footnote:[https://lore.kernel.org/git/ZwAIM6GO3VtoG3ZM@pks.im/[Re:
> +the latter half of october, the maintainer goes offline], Patrick Steinhardt,
> +4 Oct 2024]

Mental note.  It is intended to leave no space between "possibility."
and "footnote" here, and it is done to make sure there is no extra space
before the superscript marker in the rendered output, I presume.

> +=== Project Leadership Committee
> +
> +Git is a "member project" of Software Freedom Conservancy (SFC), which serves as
> +"fiscal sponsor" for the project, by providing non-profit administrative, financial
> +and legal infrastructure.

The comma before "by providing" is unnecessary.

> +The Project Leadership Committee (PLC) liaises between the project and the SFC.
> +They coordinate on a
> +private mailing list reachable at
> +<git@sfconservancy.org>.footnote:plc[https://lore.kernel.org/git/20180816224138.GA15490@sigill.intra.peff.net/[Git
> +Project Leadership Committee], Jeff King, 16 Aug 2018] Their responsibilities are:
> +
> +* to approve project expenses footnote:plc[]

The named footnote syntax footnote:plc[...] and footnote:plc[] is
specific to Asciidoctor.  Our Documentation/Makefile still defaults to
Python asciidoc, and ci/test-documentation.sh builds all documentation
with both asciidoc and asciidoctor (and fails if either emits warnings).

In Python asciidoc, reusable footnotes require footnoteref:[id,text] and
footnoteref:[id] (typically stored in an attribute, as done for
:security-ml: and :contrib-scripts: in Documentation/SubmittingPatches
and Documentation/MyFirstContribution.adoc), which works cleanly in both
backends.

Also, placing a space before footnote:plc[] here puts a space before the
superscript marker in rendered output, while most other footnotes in
this document attach directly to the preceding word or period.

> +* to oversee the use of the GIT trademark, following the
> +  https://git-scm.com/about/trademark[policy]
> +  footnote:[https://lore.kernel.org/git/CAP8UFD3WQ64FuXarugF+CJ_-5sFNBCnqPE0AEBK-Ka78ituKTg%40mail.gmail.com/[Handling
> +  the Git trademark], Christian Couder, 13 Sep 2022]
> +* to enforce the code of conduct
> +  footnote:[https://github.com/git/git/blob/master/CODE_OF_CONDUCT.md[Git Code of Conduct]]
> +* to produce an annual report of their activities, sent on the mailing list
> +  footnote:[https://lore.kernel.org/git/aNblfuTDdtxLdImC@nand.local/[Git
> +  / Software Freedom Conservancy status report (2025)], Taylor Blau, 26 Sep 2025]

Same spacing nit on these footnotes (and on the PLC leaving footnote
further down): wrapping footnote:[...] onto a new indented line inserts
whitespace before the footnote reference, unlike the rest of the
document where footnote:[...] immediately follows the sentence or URL.
In the first item, "Git trademark" would also match the linked footnote
title better than "GIT trademark".

> +The committee consists of at least three members, who currently are:
> +
> +* Junio C Hamano
> +* Christian Couder
> +* Ævar Arnfjörð Bjarmason
> +* Taylor Blau
> +
> +Those members are renewed by cooptation after consultation with the community.

Minor spelling nit: "co-optation" is standard US English.

> +=== Security group
> +
> +The security group triages vulnerability reports sent to the project.
> +They do so on the private mailing list <git-security@googlegroups.com>.

Mentioning Documentation/howto/coordinate-embargoed-releases.adoc here
would give readers a direct pointer to how the security group runs
embargoed releases.

> +=== Website maintainers
> +
> +The https://git-scm.com[git-scm.com] and https://git.github.io[git.github.io] websites
> +are maintained by members of the https://github.com/git[git GitHub organization].
> +
> +There are no particuliar criteria for joining or leaving this GitHub organization.

"particular".

> +
> +== Decision procedures
> +
> +The decision process for technical changes and the venues for the associated discussions
> +are documented in `Documentation/DecisionProcess`.

"DecisionMaking.adoc" you mean?

> diff --git a/Documentation/Makefile b/Documentation/Makefile
> index 1747f4a00b..b2b58aa9d0 100644
> --- a/Documentation/Makefile
> +++ b/Documentation/Makefile
> @@ -112,6 +112,7 @@ API_DOCS = $(patsubst %.adoc,%,$(filter-out technical/api-index-skel.adoc techni
>  SP_ARTICLES += $(API_DOCS)
>  
>  TECH_DOCS += BreakingChanges
> +TECH_DOCS += Governance
>  TECH_DOCS += DecisionMaking
>  TECH_DOCS += ReviewingGuidelines
>  TECH_DOCS += MyFirstContribution

Isn't this list supposed to be ordered alphabetically?
Documentation/meson.build needs to be told about this new document to
match.
