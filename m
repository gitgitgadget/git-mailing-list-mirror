Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295169;
	b=sfWvLxYQPD3XouuV3PpCh/zn5w4HCqlIhslb+CvD3Plg8OZpUwASMUQksuMlfpVW0pTi
	 uIMgJtlNUNOW1v4Yf0UY+ZbKgseFQNfV/ca68rVoYo/FQnfxnpGWmVlSfRZN3S8xiIMAt
	 4Zmzw0wlsY9yaEW+UppgH8WFMcXqQ8vuMqyArmdSEHFgkpSLiL3hIh9ml2Yzh07GBmBoG
	 iYTKIAJ9L6rH1tJy/scRryoCdAqvj0p7W85AV44VW+1gczB73WZX6UkPxXwMQ+WyxlviP
	 EyNrXHiEQ6wkXo0wPYqlpikkSldMlvdrywsfJYdjVuHYaU2gki+POEeWDqCi+x7ygSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295169;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HVhCBjEIsI2nQFBLRgdsrn/81bMpe/Le5AsCDnXCJJ8=;
	b=uHu5CIBiuVL0dI3lh/AieqEZd0dOJvDpIbNou8ss4/kF2+5+Q7nuTjBInbOSFcMWjScq
	 CRv1DfG2GhMUbI2WCXS1TfMgws9dKO/6Y3styXLmWjbDN2T15sPMk6eK9qLghyoPgdVzm
	 BW8YsN3cqXbVzFPJipGo2yMTY9jRKdhxxH0xLu0PtnByzvaF4E84vdT87U0LnFnrkqZTj
	 Q+pfGxcc/th79aCkgtnwjkXsVAwJqwvIWyH6ZqGKRss3ZqB9z1LRPN3PLP83179oERuQG
	 HMKH0dpHGi6vNZuhEf6sN8uNRsmRG/SabjRdvBO6zbs+IGcTCclkBOpUND7zCX2B1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=TNiGL9jh;
	arc=none smtp.remote-ip=91.218.175.226
Received: from out-226.mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01998606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 14:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01998606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=TNiGL9jh
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r+Q/BzdF58UHUVA+DILLNpnXQpLXGmS517RArAqLKLo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798295165; v=1; x=1798899965;
 b=TNiGL9jh6ajp7T4O6MzNMT5bpelt1qsWe3KjWJxbp51zp10deceh+aoHgzido9jgGQeMezRF
 6Yd8bKeIEET738nn+wK6qrxWWo8dqgp4kRtqPF0Q+w6AXgNJwXYhLNRS3OMa+/CQvb0muj2r1qI
 5ueumHQucWFxeUaBm3/6P9xqpyBwhjrGaqhs+BCcInVZhtLoWHiaas42TmoDZOUMsC5WquJbO0/
 RXCeO/iod4/YJRfWJJZ+dQdpRPUxOkD5uUnQtoCM2kYPB/bYRbtBDc+dt6jbslwnKZEFaYlzzKU
 tKxFgu8Id1gMnM1N+gVnbpa7dRZr0vGBBDO9pYopFqiOw==
X-Envelope-To: git@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 32257cbd9c45d594;
	Sat, 26 Dec 2026 14:26:05 +0000
X-Mizu-Trace-ID: 32257cbd9c45d594
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 22:26:02 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Aaron Fareed <aaron.fareed@gmail.com>
Cc: Aaron Fareed via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
Message-ID: <ay_OenUzW5m4P71j@wyuan.org>
References: <pull.2394.git.1798023498629.gitgitgadget@gmail.com>
 <ayvw_LHJgVmF_kEx@wyuan.org>
 <CADzKWVpKJAhTANB9Y7bH+R7yNLAGE3ayvzWUhqVjd+zeG3chNQ@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <CADzKWVpKJAhTANB9Y7bH+R7yNLAGE3ayvzWUhqVjd+zeG3chNQ@mail.gmail.com>

On Sat, Dec 26, 2026 at 11:06:49AM +0530, Aaron Fareed wrote:
> > On Wed, Dec 23, 2026 at 10:58:18AM +0000, Aaron Fareed via GitGitGadget wrote:
> > > From: Aaron Fareed <aaron.fareed@gmail.com>
> > >
> > > When adding `git-psuh` to `command-list.txt`,
> > > the tutorial requires spaces to align and separate attributes.
> > >
> > > If tabs are used between `mainporcelain` and `info`, the build script treats
> > > `mainporcelain<tab><tab>info`as one single category name, generating that
> > > broken `#define` and redefining `CAT_mainporcelain`.
> > >
> > > The example snippet in `MyFirstContribution.adoc` actually has two tabs
> > > between mainporcelain and info even though the sentence right above it
> > > tells you to use spaces.
> > >
> > > Replace the tabs in the `git-psuh` example with spaces so it matches the
> > > surrounding entries.
> >
> > Ah makes sense.. The only nit is, can we encourage the use of ''/"",
> > instead of `` in changelogs? I seem to remember Junio mentioned this
> > once elsewhere that we are writing in plain text, not markdown
> > format.
> 
> Hi Weijie, Thank you for catching the single-quotes vs. backticks
> formatting, and sorry for the delay-
> I originally replied on the GitHub PR before realizing GitGitGadget
> doesn't forward PR comments to the list.

Thanks :-).

> Since Junio noted that fixing tools/generate-cmdlist.sh directly is
> the better long-term solution (and a fix for that is already
> being discussed on the list), I am retracting this documentation patch
> and closing the PR.

Yeah, I saw that, and I was showing my ignorance again :'(.
