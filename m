Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598270;
	b=PKkq0UDS9Fq2JoWkSvcbgaf5NP7Drd0h8uM3ORpIctPjdcOoTSlw//OlbkeCSJTv6NTi
	 e2bV9AmWZms8pShJeTolWxCG6UXP2jkZC22GLkYou+zFQYuo/mMcDwbN8L0ORXF68Uxf1
	 m+zP+JYq32cicLzxBgNk8UFoCctYC0791fuU6zbDtq6DYTLSTlx7vNL34PNu+n9bjnp76
	 bknm76rmovGsSypcvI26mPcz3n32olB5gB+BT6NRPn6ojQxgWJ0+D28TEPJ360Tm5tjBp
	 QALeUXM4xtSCTtdf4+R4EkwMh4w5BNsey1JC7KWxgZRzjZ7GF3ft/bISkUSXTlARFxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598270;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=VtxzNmVHdK9ipUq0fQyb4gdKXcN8mEeh3r6YISdkPVs=;
	b=rR0TwT1rTqf7bd9QoGjRS9djAgm0RzWbbp+CS8Rs+7FVgMZxe84ZC8yknYeNaIx0LcPl
	 +N+ksIwwGEF88YJd0H0dsAkql9nC05PyEccSrHnIrCJ73DU1jYe+BP8DOyInK3mpUdaSw
	 MFG3LzH/ShKZa+nGvrEJ0ryMwWoekdA0cNWvJIiLL+nsmcak0WLjosjayk2c0rJn8l/t0
	 PyYa5DtFIklogt4EDu3qhWeGOktC4KjhIXDl0m766twn7x5k74IYwKQbqLrE+yCAE4zhy
	 34fAzaU7MRItwLWeUoEurQ6sH9J49EWmxb2aXr78QCb3Kkv5OrvEcUvOxWfNuE1PSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=h4h4xCgj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c7vcG1S2;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604CF606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=h4h4xCgj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c7vcG1S2
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 68128140014C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:04:29 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 18:04:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598269; x=1796684669; bh=VtxzNmVHdK
	9ipUq0fQyb4gdKXcN8mEeh3r6YISdkPVs=; b=h4h4xCgjPRRNZH3ttsKbzqd87a
	yCmiLPze5qKDadXT4KlKmgqSQgo8dtHqGVMOrBOPyHvnkLbFKpoXlKW0wYCoTgn1
	c3ieamlm/aOTYSGtHydgBeNVpE5EV9mRj4j4QDCBx/pnaANvohEiztx//V+UmyWG
	B76wfAtGw+CNPEsxFaLkIpY2jZfB8HrivK0TnxXOFapISlUH2bqtDutCaLpKMELk
	MdwyYlrqVP5T7CuX6X85JBQWhXdhcdPPZotwurfXLFkm8G1Ci1KrgBkH41+/afpg
	A7DHLnhe2I8l3gX31KOhzNnPm2upAuhzDWwcpL7A7UkdAjXezEeDI+LXt97Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598269; x=1796684669; bh=VtxzNmVHdK9ipUq0fQyb4gdKXcN8mEeh3r6
	YISdkPVs=; b=c7vcG1S2BS+by8ypr5Stg9V3csQ1arWt40QBkIpFZ4ViOH0vDz0
	tvHU7i3uyz5DlufXzYfNF+JVvj+G6MIC4XsBymIRCrn46ifqVpFby+62GcGEA3T5
	60NIpQh/E03q3xbNYRgayFlLWlzav0vv0ZcfhCPK5qbpTrlG8O1T8bCcfSAwhwxq
	8LQhjSYKlz9rp7RB5XjNxIUDaojwoftRAT1IZxbobDloDdpMfNAe/LfhvcUnJRPZ
	04D8/NB9tyPeQK8HKvWgZ9fdfV6ZHpp4pfHCuKBCOpSfhsuiQy39sgG7Ex+8VKiN
	MJtgfqnjMQhtUJY1MoMFAxqk0V0fM4EJ+HQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598269; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VECBBFSOhMPiXuqHOT3Y7qswODjAqyuT3W5RlgiFNX2Iney
	jFCqIureJlyHIKVbk0UcQL8+7I2OzDRP2xqIMOorznNiYwHWTS1snoh0E2rL/UTv
	oR1WuMn7oglxyTk/WlK09ZuAHBm2BhiFKUpVoTElSw0PMXE52jwuojEkG1NOQoUA
	exBbG0M+ejnOAx2JX6YEDhS+SA2v4uJF0UsNuRm1NfW1dE6lwV2JTo2d1ZVMZDOW
	PRFmG+dGgS1LIK127ZyOqDva4WMDaGHZfDaScRgazBxZo5p//38jrcMum6Ss8u9K
	t4UEZrOBQLx5Jc7LYNkZ8vTqK2qc+MIh7DA8ZuA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Pg3cRcgyi4GBJfR1vOXIzHRJVLKie+RMTDpRhfHK37U=:PYay51ETGBw5wMmz8zTmeWzrikD9ghr72YtpEcJcWdw=;
X-ME-Sender: <xms:_ekVa5Z686Lo7aN9BRbxXXcPq6IB5JjDe1CrlvdyyZnicbYYZ_XYnA>
    <xme:_ekVa33t5-mm6tpRDFDUwHbHZzM2uTO_Q8WrrtXgdfcqex0UYp-2qblPEJIbcjPTC
    O1Veg6LGan0NNgxtNpLY1xGArM0-2aqZ0iS9YZQ7lKqB1oEPziHRA>
X-ME-Received: <xmr:_ekVa5V02IDauBjn2h18guC4ZUy1ri8ojv6QWQmWECBjuwp6hcGj_lvlahA7VBumPXXvRo5Exn5s7EcP3r_jg33qjlyylR7FHqGE>
X-ME-Proxy-Cause: dmFkZTGMajTwidmV0S0fua5GMW6AymuZKz+deC7XRmqy6oYlEEoWN8kF222v4xOZMXEUHP
    MAGgKmnwr0P748lSSiUsDBVzp8ZcP/Sqn10CxsXoWY4gA/F3guApDG8T9Y4AP3d8sIaEDe
    b95hS3L2Dq3F+p5XnxHcVFyWuzJyaQBcxYmcHfZu2WYiylV20Kt8hm5xBAIKUvKLqmT84T
    x1xWS2GNQBIBmS4I2Nl/JxTyCtlX5JBLDMpDOvR17P5cYV9xi8XS6A6nYMMSQGm6FrJPtT
    MocKsXN67nXYUqWiTdBOBj7UxjkPyteaqwSr1n0gyOdbOGZEbmv3RzCRI3UyHgFiFqpZpt
    bKBiRd4c5kKVdu6OYrkNxOkDTM1nmKkxAxEb8cALAOFhw/3qHf/bVidjW4SA6b1iDUMjeo
    mOf5SAoD9nPnzW8aPVxKwQlta7u4rIK8lT51gSOF/B3TF9BhKnTBcP/SsaDoVbCdIu2HgY
    rkI7OvKda+Kn17uFbTVojToL/owcSEcYWI3T8JzcLdjdy9cSTizS/p/WuwOxx/oaJ3sUga
    X3v00LrGiRmFBvNKT4KdRxUbmUhYiiZFISDbk3gx8I9c6BfAZePaYP7VMi2w5FbWZAuYSB
    9gdzADbaZRxZBzc+S3XTS1TA7FswTEfXG3w18E3/fozn6LzmSZDZr/VzYltg
X-ME-Proxy: <xmx:_ekVaxUFDu1A8OI_gTQpPr44G33a9XvIDhN7ts_6xCfHSi9W3b8eFA>
    <xmx:_ekVa4eDRtd4F6mlwuvx4kKYAsyj7QlbBVx0NEXdZJ0_eX89nO4deA>
    <xmx:_ekVa6XLNmBzhGwf1Ii7EHzVZkib48V9Kp3koPYmvEiBPQ809_9yWg>
    <xmx:_ekVaxf9OXLvofpPoNpfqw_VC1Y5dE_kcPORia4xv5vadpRMqUQFkw>
    <xmx:_ekVa9BHUf0t3gVr-ziYcii-awxBy2iWOIchrkb1tFUvLowm2t_E5wo8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:04:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Matt Hunter <m@lfurio.us>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2] doc: gitignore: rejoin related paragraphs
In-Reply-To: <20261201235723.1920134-1-m@lfurio.us> (Matt Hunter's message of
	"Tue, 1 Dec 2026 18:49:52 -0500")
References: <20261128071613.3386188-1-m@lfurio.us>
	<20261201235723.1920134-1-m@lfurio.us>
Date: Mon, 07 Dec 2026 08:04:27 +0900
Message-ID: <xmqq33saggec.fsf@gitster.g>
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

Matt Hunter <m@lfurio.us> writes:

> Commit 0f0ce0762503 (doc: gitignore: clarify pattern base for
> info/exclude and core.excludesFile, 2026-03-28) added an explanation for
> interpreting patterns found in ignore files outside the working tree.
>
> This bullet is somewhat complementary to the preceding one.  A reader
> may use them to better understand when patterns are interpreted relative
> to the repository root.  However, by inserting the bullet here, it
> breaks up a sequence of a few more-closely related ones, added in
> 1a58bad0144d (gitignore.txt: make slash-rules more readable,
> 2019-06-04).
>
> Move this bullet down below the "For example..." text, to restore the
> original sequence from 1a58bad0144d while keeping the bullet after the
>
>     "If there is a separator at the beginning or middle (or both)..."
>
> text that it builds from.

The updated log message cleanly explains how commit 0f0ce0762503
interrupted the sequence of slash rules from 1a58bad0144d and why moving
the outside-working-tree note is the right fix.

> Signed-off-by: Matt Hunter <m@lfurio.us>
> ---
>
>  Changes in v2:
>   - Only move the "exclude sources" bullet (below the example), and
>     preserve the original order from commit 1a58bad0144d
>   - Link to v1: https://patch.msgid.link/20261128071613.3386188-1-m@lfurio.us
>
>  Documentation/gitignore.adoc | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/gitignore.adoc b/Documentation/gitignore.adoc
> index 7979e50f187e..a4f32f76acc9 100644
> --- a/Documentation/gitignore.adoc
> +++ b/Documentation/gitignore.adoc
> @@ -96,11 +96,6 @@ PATTERN FORMAT
>     particular `.gitignore` file itself. Otherwise the pattern may also
>     match at any level below the `.gitignore` level.
>  
> - - Patterns read from exclude sources that are outside the working tree,
> -   such as $GIT_COMMON_DIR/info/exclude and core.excludesFile, are treated as if
> -   they are specified at the root of the working tree, i.e. a leading "/"
> -   in such patterns anchors the match at the root of the repository.
> -
>   - If there is a separator at the end of the pattern then the pattern
>     will only match directories, otherwise the pattern can match both
>     files and directories.
> @@ -110,6 +105,11 @@ PATTERN FORMAT
>     and `a/frotz` that is a directory (all paths are relative from
>     the `.gitignore` file).
>  
> + - Patterns read from exclude sources that are outside the working tree,
> +   such as $GIT_COMMON_DIR/info/exclude and core.excludesFile, are treated as if
> +   they are specified at the root of the working tree, i.e. a leading "/"
> +   in such patterns anchors the match at the root of the repository.
> +
>   - An asterisk "`*`" matches anything except a slash.
>     The character "`?`" matches any one character except "`/`".
>     The range notation, e.g. `[a-zA-Z]`, can be used to match

In Documentation/gitignore.adoc under "PATTERN FORMAT", the four
bullets explaining directory separators, beginning-or-middle
separators, trailing separators, and their combined "doc/frotz/"
example now stay together in the "beginning, middle or end" order
introduced by the opening bullet.  Placing the exclude-sources bullet
immediately after "(all paths are relative from the .gitignore file)"
keeps the transition natural while preserving that prerequisite rule
earlier in the list.

The moved text is identical to what was removed above, and the
AsciiDoc list indentation and spacing remain intact.

The patch in its entirety looks good to me.
