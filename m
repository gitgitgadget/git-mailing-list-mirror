Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843486;
	b=EmAy4Q47VBP+3+Z/B8nU2mXtE0GmFZvARbdttkki4zAnOG+WnBeKwoQbu9yVm7LMSteb
	 dytHY603MRKmONf1JI0QxtVo1vm8Wl7UgvBec4hQ7JMGO489cZX6DnUK37oWYYo9mpCwo
	 1dzTtCvMpsQroEwZE8YLBpMMKodCUY2gYrvDsntN2HS+67yUCdlmMU5moGXlNyOe2Yg4+
	 MWfqW4QOxzkpxUJEK29Rky1WMw/DLAWgSK8cjW4e6IcVnGh6HYKhh6IvUt5lH9NIRRq+C
	 YaoiCfc8Tjj7GhLmoEKKp3erKLwG94CBHxAuoomUT2I7fBwgU+fMS3J4KGkfRTKUk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=EBF7VXRHB9gHJHZDH7imndG0l5B0NyBO81uTRH8qCTk=;
	b=r/2Pn6oVj0IkpdP2cb9naxQc3zIL+AQ8kFnQkC8kJgE/rFh2SU+WMeXYuSrtKM4UvMWr
	 yL7j5l1wbJ6zdV/XvL2Kz1E/U1Kly41gDULCA+kPwHEo+E9njSqYmJtBenn80wGbopnUb
	 PUYcfbh7nYIgUq+fxtXpvlfFNySoiUFvxXCbDcsy9Fy8gChKry/fOnhMqs4OA8vKEJxwQ
	 YUAK6RM9RFtbpLSo3QDIPpKorn/xQo/MretadrmhMDa5ZNPSktEoE+wETjJg21wmewsL7
	 pOEuTJePKou1kHzKRz8axngH6sKzUMXgIHrAos9VBURNr9xdL9EHMbvHscjxnbAhcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Fv1GCf5e;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="anrRU/CC";
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636A2606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Fv1GCf5e;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=anrRU/CC
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 703F21400492
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:58:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 03:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797843485; x=1797929885; bh=EBF7VXRHB9
	gHJHZDH7imndG0l5B0NyBO81uTRH8qCTk=; b=Fv1GCf5eaixHKeOKsZwzTAdUeI
	l0yXK8mGfWvOt+UN1PJnobeY7NFmAgow/KOmbyDneeHJrfEL/l71bNG/4os3MxGo
	qKzpNU767DojF5xJfM+cXfNHQHK0Dretbq8k2TjWelUraYp+goSY4gth+2mnHdhx
	GZ8/CBr6wa7aVbiEZWM669L5d2ZtSqIKgWxaWP9PZBApHd0cYDdhKZ41+IhTItZL
	VOpJ8I+yo+OtsliXrMkQnO31mhK8Uu2PI7HW+f51bvvJmCdqxH2AmfEAOsmK7S0C
	84Od8FPJUyl/420z0LCGz2TzC8TF4G90WJFs8ycN9gkp0rL+nX6yNKY3aPYg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797843485; x=1797929885; bh=EBF7VXRHB9gHJHZDH7imndG0l5B0NyBO81u
	TRH8qCTk=; b=anrRU/CCAqoSrNmVKhrQ6PaKPVtsM0bdwIHQ/w1z6GYUwq703WE
	hcgwnfYI979/0szDFuoc3oLXa44KzoBeKQAAv8uJQVnaYPhoy4T28fZozjLxppUT
	fSrUi2SjZ7XEW9TvKWiZjQhO5j+QVkkm/Cn5uX1hlq9PXRUy76M4yIbMWZXw7EVQ
	N0RY8lg/RU7HosqJgV2LWAVOrQR4ifCBfez36sh4nuyjfzWiKWH2a9vKSsz5Lnpf
	BnztLcRN9tnEafumb9gNpCVpgQKsx6WUu+puIOlqu4PgK5P87sZ/BvDYIMRIUcl+
	zPTdZYBB02R7RzeZiyOG8vB6YZcQsiU389Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797843485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:M8v2NQ1+664asHaSfz5OxlNkFzI6mHisDEETxi1zySyCoJ1
	zI4OBcWYDVoPIBdoS0oPa/ryHruRoqxA/l1ZpbYCgrBQRd9mEKM3c+X0Z8isDa5q
	f65v4yGuX2DLJIQT02xFYY73DVf98OznFU1Y+z0nymvMBhjbykGmZvjozZ6uXngx
	EEIuE5As9V7cyGLMf5la8ci5GZP941j+yyrQzShDYpn3Me98ptJRcfZRNP7cSbS7
	BFx94worgjBwOsaUjrZqlD+5JFV7VOlpq1kP/CLm4+SAmaub47OWjdKwPhrSirAt
	dkjxWDU/mCmq/hGLie2zYG+RRNwo4ohgnGujnxA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:0Hlm1qAeN+9d20ZoGf3CZoO1zVpMGNX/dSQTA4I005k=:cDRGNTvpy4w+cuwAdWxBQCvJxRls8mGu54M4zaMd71A=;
X-ME-Sender: <xms:Heooa4KolOj-as6H2BJOApuJM6pi3eWU3ILRRelUFLJmriEbuL8Mow>
    <xme:Heooa6trPN08us7nm8Lmb1vQTJyOHjpiQgQBdPzmc1fiRsBnxolSSmn4RNZxbv9hv
    CXTOVs2f9E3UY_ciWNPjnhqbHgecdIkmARitscac2AWahCeXe-VbQ>
X-ME-Received: <xmr:Heooa8VON47j8LttIo5X0Ib6ZqBBLu3Mt003nxBUQ6S0rJYZv47dq6scxpkqYlF11SYyKLlBRnRnMc3qEw_HaVXtzgfQDd8GbA>
X-ME-Proxy-Cause: dmFkZTEGvrZLvC/GXCyldEj9UJxqTGUmp64bu8VcYNEl+o19JZlGFoP2Ci0fI7ZI6WjEAx
    IWt6ptKfWGnHFAyFx15/ZJz6pd5zEcyWAzmM+Hyxn8JYrp7yNCQs5bFr3romm0JysUs6Py
    0QNR3a3vbZxrY/C7J7ZCGAOwMop07vYm43ldzmXunfuR0q7UJ/a/vx2ColTz44sz/FKiS9
    DNEBOR8IkVSY8tweUK+r7tgur9JVkt3nfahlKZuc8xtvWGWMye+86sozWz9v4wC/Vhkusr
    Hhl8mUNxGE4Ps0aCH/USm2cx7DsatKypJ2jGZL36Noc2uMFYckQyv7JJheVNBKzOv+rTDP
    GlcXHbo7Qx6xvVt8pzk+bNuy4g7tinowmMYYszeScxWrOXjS0CSQLzbDSjoDJwK1TURjsm
    P1ndCXVYXR+Y8LP/ltMEMIVyvG4CYO3N1KWpzBp/AXoEKnCZQVNMwnBvnOVASSumA2H/Kr
    SQ8GqcJgT6C7hjIVc5mexw+X04PNuCK8lZvoPMImWvxpnhDwsWs+WBgmDexC9LRli/EkqA
    kamCn3zO+PhmleIYp/yK/DCoXGihYEbq2uQNJ1BJLCqUcE9Tyle3zO5ycy0fKpJ9huNQ/s
    y0iyOgXn7PpVoB6dA5rJKRGUwy93Gh4zTe68OMW+/x3jr0lOWXW9f6a6gxQg
X-ME-Proxy: <xmx:Heooa1g9er98MjJDrcUBkzNUOivRfohzrXvUuA02k9jtHUqQ9Gz9Pw>
    <xmx:Heooa0peybjx10e4SlAPywjk9KayXVzksBr7nc-t7ksc9XK-0pHygQ>
    <xmx:Heooa7FXTcJo1eNMJNP-8GzxP1TBsN9IMQydew271u32f9wX69OtcA>
    <xmx:Heooa55Y6lX-yxrj77blQ1ZCSSRxC8MaAr_dZnE_7rrlZ8s6Nc4mRA>
    <xmx:Heooa9jJXgfEZ1mqNnIihDbvZvULAZf9TGRadh5PHOzXMd-FBfWtwJPn>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:58:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  "D. Ben Knoble"
 <ben.knoble@gmail.com>,  Phillip Wood <phillip.wood123@gmail.com>,  Jasper
 Mayone <me@jaspermayone.com>,  Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the
 worktrees of merged branches
In-Reply-To: <CAHwyqnVFzgXN3CBuWAg5DJ_+_JWOYxFU6hCYethubQ7hXwbRTQ@mail.gmail.com>
	(Harald Nordgren's message of "Thu, 10 Dec 2026 10:44:25 +0100")
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
	<58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com>
	<xmqqjylhmyie.fsf@gitster.g>
	<CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com>
	<CAHwyqnVFzgXN3CBuWAg5DJ_+_JWOYxFU6hCYethubQ7hXwbRTQ@mail.gmail.com>
Date: Mon, 21 Dec 2026 17:58:03 +0900
Message-ID: <xmqqa4lzdn8k.fsf@gitster.g>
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

>> > Isn't there an alternative way to surface this useful feature (i.e., "I
>> > am done with the branch, so retire the worktree that was created for the
>> > sole purpose of supporting it") in a command that is more appropriate in
>> > the current world order, i.e., "git worktree", or would it make it more
>> > cumbersome to use?
>>
>> Hopefully there is but at the very least, it seems it would require
>> proper refactor to take the branch-finding logic from
>> --delete-integrated and move it to a shared location so it can be
>> called both from "git branch" and "git worktree", it would couple them
>> together.

Yes, assuming that this feature, which presumably is a fairly common
thing users of the "one worktree per branch" workflow would want, should
be supported natively in Git, such a refactoring is a good first step to
get there.

I do not know which one gives us better UI between 'git branch' growing
an option to also create a worktree when a new branch is created, and
'git worktree' learning to remove the worktrees dedicated to single
branches that outlived their usefulness because their branches no longer
need to be upstreamed.  I do not particularly care, except that I do not
think we want creation done in one command and deletion done in another.

Would it make sense to outline the desirable UI first?  If we do not
come up with a useful way to surface the feature, building internal
machinery would not be so useful after all.

Thanks.
