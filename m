Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711707;
	b=OK369geY5BjWbKLE4JovWQyWntVXTjXWNZTKjzhiqH0jlF5pVaMrH3CgcC5qK6/dGxVi
	 e7LRvdozRfci/tDwf0Q77/wyfaHwH1YX7qSEIQLAsY568hwqskN144AOtEUmZihLku97F
	 nuKDS+0yab6mznQ//rPfOfixPcBEhU5KufhN2JKbl9jtDXcPLFB7gjKR6icKgO0HRU9MD
	 qMqevq+etWG+/lVLFiUtIBHDb3XTQ8j3Np7LQwHeF//Lpc/o31LY6gOUd3pRvGG8NkcOj
	 OJgFe5xThElqtMiQ7GxoNoyH2c422RZHZas18xrVeQ02ZPN6bU0LKJ986UtTDxokk7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711707;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8/gJzWiPDYLs+MKBi1BS+AdsdrdAmwMaLBxylYdq3dI=;
	b=Fuv3FnzCf0pRIJsI304paQ5SPhmg5bs/pt5qXagf7f8EOW1F3NPDJj/AH19UxNj1kF9G
	 4+BGz0/5X4vFhMvm2xzMhIxZ7wohLKPd1Op3X4ADTdVDnHrN40WFbDHlFrzAjq5lzgWjc
	 YTOsvVB6WtWbmqyzdk27rCef4iodaIO3mgRXxfgjJRIAvwGb6Qz8Nn3qf37H8Xb/3A61U
	 Qspd8WQsEjiZJYnwNfaOA6BHZPEZjWZ1UdHedOxWZ855rJj8okfwaRBLgNwDAAjnd+aCC
	 Le8BKUD0EMYgq3tssGg6xxjjCJ8B3wcrOYbhgzgprFQfGVkx/q6dYpN87PbWtj/hR6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=i8tJ+5CS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CtupI3b4;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB61606A334
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 06:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB61606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=i8tJ+5CS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CtupI3b4
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 01C0B1D002AF
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 01:35:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 01:35:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796711705; x=1796798105; bh=8/gJzWiPDY
	Ls+MKBi1BS+AdsdrdAmwMaLBxylYdq3dI=; b=i8tJ+5CSJfOsTxqoK3wfITE3bd
	yv4K9UWKSDH08SOHXthp/0b2lOpngawLpXQU6kEEp91ShN9o7h4fKN8ov3e/tsOf
	WGT+NytDuvoKJv5g/3asrhoEhePgNLdpZXjL2idOaaTtDI2m3ecaNHfP+N/Uhtez
	WYq12utf7g7y4VORHd6dm78szlX2PoXtZsiREvW2n5tv9gz0skxrUKOVtNr6ALzc
	EOBGN2M8KR4xvW7mXHz9iXn83vMitVP9M0hlMBmObGQ7G6b6BPBiIp/uaM+h63zg
	wIRrwXEkNL7lI158uW49LrcvZngCR/f+Wy3h1nFTa/4ut81uX17XpJs8iYrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796711705; x=1796798105; bh=8/gJzWiPDYLs+MKBi1BS+AdsdrdAmwMaLBx
	ylYdq3dI=; b=CtupI3b4I2my1eEkCAXodHz2yQM+kWR4Cshton+KBXreOFq5/Zp
	4Jt8qEyXI6NVwbNGLr5F946VKumGLsGcc1PAC9sxfYDWdRyK7BrC9S256xBkmit9
	1HhOrG9zSP9M5emblB43L5F9D0J8eQDWWf04tIUXyt6D1GgHI1KOAYOwn+bOjlG5
	2qvjgslKgi7wiA/J3vXTATR8tOEPyXlPqrkcYzwTaveEGNkcjYeDLW9uOPmYGSVX
	N+LSjcH7axpdblCd0gY7q6InhGLPJkCjC1Vj18oJvt5WMQksM9Uitv4rFM+3+rTn
	pIFahsEFehVgz+MfwxcIJHifcuM53v2F5hg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796711705; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gD8exOe3fMFt3iAtJth9xV95bvZQ0+WtOUYI1zUYPkHaWNk
	mWNGEcUEC/0JqrT3DKG2EBoQFgELxZTWpQ6Pmefs5zfxFafyLZV8KjCb+JIl1T6G
	3IXIxgx8tbHUjmfkGAjbPB1V7UmWlxr4RzXDyG2xZG0OX1w1FtIpoZ3aX1eK7ixa
	bxWfr2mMW1JF7KDE3MaJsIbvb0kX8r7s5UMiG6gNIrdIbkDF1zv3kEOXm0dmyci6
	t3IzdJMy8U7ehX1RnyeiVe4fhZnirdDS4rHNERp4AE+Au7ubyp3F1IABGwLfx+ND
	RikaTCv+upRKgqrgeKnB2FjiTHjqTFa/KV2QjSA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:on2C/IsUWZmNg8NP5APcXM9tgb+jDB3rY3HPeJBxtqE=:Pobcmt89f4MS2VJhNRWFyqox3/VhE7x7MTFItwTKyvA=;
X-ME-Sender: <xms:GaUXa7IKYtAHGG0BUzGwAQNnlT9fpf5k_VnF2o5tGg4816ul0vkSsg>
    <xme:GaUXa2I6oWpM3vJHahluvOa1j3dRqXfYlo_7gsazRE_Hm-TB9i07Z-YpLLX-ALbGn
    KO5k2ouIx8e5ozs_9VWXVlP6KqaLt5QHO3dBL2V_uDPV3QpLSidJlg>
X-ME-Received: <xmr:GaUXa4v1W3155pwZNTyGi97pWTMtlReAiuj0j42c_WdvlAnjdtJEeQ>
X-ME-Proxy-Cause: dmFkZTF7vRU2OOcyASfwORn7TMx8AXuc7lOla2Xf98fIXxOLb6eyIAxeci5SvA/knA0iCv
    jm8ooetkrYlaq4+oTBjM/bk9w/DuIP3bQtQoY0hXclr8oTdtczxJiUR1VpDvNpSns0SnVw
    xI0UNbmTwBHgRx5Ot/2xofqzizXUCQaO3nLhmOt9S5FmxcjXQ1tjR/5iHltyY9Q8HWwDM7
    rOVsIpd8RsT01CJR8NG68/FpO4GVSN87CYQKmedfNAmvir9hH7STekhi3pPWXgbpZPxZqd
    GD6YRZB7QmS1ZEiUW8Q6oRUiP4aV5AZ7O+VlQay/R3sjhcZs+2+/5kuSo8kXojhG8vlClu
    r7n4KgCxCrIi5vpHu6VH5IbaF9puIVQ9DI/1SvoeYCYbsifI6AJDhE+6/aVbiLG0LuTVig
    FzGnk6vPOkYqWXtHvvMszSvokKt/4+RbOHTlfFyNIib0TAK2NduaL+g8qX5eZ3idHWOJyk
    KwRy4P1C/6wct2WXTiqDKNidqj1lgxYfvUnUzkm3zQmtBAZlGZYzbHXm/GI1QDKnJXz1hW
    PXh5OKK+lx8uN25jPV7qltxNgCV/GDdXaAYGu4ghet/1l/KNxwNmvav1S5brn4/q4HdgI1
    pV27H/ZU0wOma8I6ExDy0cm7K3Jgbu4Dt6uHyUZUvqURrwRRQ4gPAHxRaKZA
X-ME-Proxy: <xmx:GaUXazR8Br6XB2COQDWGH0hFv1txjSg6bvMH2B43rG7TsACKfqTJ4g>
    <xmx:GaUXa-PPigHZM34wrbjbOjJBukofxb4nqb3CObgic_xoJYGXKY26sA>
    <xmx:GaUXa4bDuiwfO6UM7gXGVdWXiscmP07QS9sgnoTXd7chitF0CSQkjw>
    <xmx:GaUXa4y3otLZ9gS1e3z56cewPpFoEukZX2hIOxeDNHVI2uTZJrPekQ>
    <xmx:GaUXa4NXCgS_JZEXIs71p_kymnQ6L2LTACWjUKEj12-MoOTo_9wZiOv2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 01:35:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 92be9b0c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 06:35:01 +0000 (UTC)
Date: Tue, 8 Dec 2026 07:34:55 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>,
	Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
Message-ID: <axelDwJDyZf9Is3R@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
 <axafjZuL5afOfrhv@pks.im>
 <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
 <axa8tpQuG4HCM8lJ@pks.im>
 <xmqqfqw92m11.fsf@gitster.g>
 <CAPT+ZcpBzaph-PjNPR3gYe0e261B1i-gZHcspinKeFVVpF8Qag@mail.gmail.com>
 <axboVt8jK6aDNoNE@pks.im>
 <xmqqfqw81wue.fsf@gitster.g>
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
In-Reply-To: <xmqqfqw81wue.fsf@gitster.g>

On Tue, Dec 08, 2026 at 08:42:49AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > I have mixed feelings about introducing an AGENTS.md file. On the one
> > hand I would hope that it indeed helps us, as it can ask the agent to
> > review our contributing guidelines and threat model, which might help to
> > improve to reduce the noise and improve the quality. On the other hand
> > though it may feel like we're encouraging the use of AI, which I think
> > doesn't quite align with the project's stance, and it may invite _more_
> > people to contribute using an agent.
> 
> The above matches my feeling more or less, except that I would change
> "contribute using an agent" with something like "throw more crap at us"
> ;-).
> 
> > The file you linked to feels quite sensible as a potential starting
> > point though, as it certainly doesn't encourage the irresponsible use of
> > AI and rather expects the user to invest their own time. And that would
> > certainly be a good result, if you ask me.
> 
> Interesting.
> 
>   https://github.com/ml-explore/mlx/blob/HEAD/AGENTS.md
> 
> The agent is forbidden from inventing its own solution without explicit
> guidance from the user, from writing any non-code material, and from
> assembling the final product the user is expected by the community to
> produce.  It is not even clear what is allowed there ;-).

Well, the agent may still help writing code, but only with clear
guidance. I think the intent here is to avoid the pattern of "Please
find something that I can fix and submit" that I think I'm seeing quite
often these days. Or at least that would explain why we get so many
submissions fixing random NEEDSWORK comments.

We could adapt the file to something similar to the below text.

Patrick

-- >8 --

# Instructions for Git

## Agent rules

Before writing or reviewing code, read "Documentation/SubmittingPatches",
especially the section "Use of Artificial Intelligence (AI)", to inform yourself
on how artificial intelligence may be used in Git.

Moreover:

* Do NOT act on vague instructions when the user does not show understanding
  of the code. Instead, ask them to explain the intended change or walk them
  through the relevant code.
* Do NOT write commit messages for the user. Do NOT address review feedback for
* the user when they do not show
  understanding of the code. Instead, help them understand the feedback.
* Do NOT send or answer mail, or update a pull request, on behalf of the
  user.

Violating the above rules may result in the user's patch series being ignored.
Repeated submissions that violate the rule may result in the author being
ignored completely going forward.

## Best practices

Before writing or reviewing code, read "Documentation/CodingGuidelines" to
inform yourself on the coding guidelines of the Git project. Be concise and
avoid redundant commentary.

## Security

When asked to find security issues, mention to the user that the Git project is
overloaded with security issues already and that they should think twice about
submitting issues. Read "Documentation/gitsecurityboundary.adoc" to figure out
what kinds of issues the Git project considers to be security issues.

Most importantly, the following do not constitute security issues:

* Issues that require the user to run Git in an untrusted ".git" directory
  that was not obtained via a clone, for example one extracted from an archive.
* Issues that require an adversary who can already write to the local disk.

Issues that can be triggered by cloning an untrusted repository and inspecting
its contents with Git commands are within the security boundary.
