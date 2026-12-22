Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936907;
	b=TeKS60nbMEdSlloy6B/jI/qtcxbawBvo1AcF4HrhuxCkK2WMvIc3/8PBAMhm9KX1lnU1
	 lbOowiazIxq2e9Qui6P3Ic54TvVCguYE/J8Xb7nKY1sjs4IjIvKxvCUZmViq8CKU10KCy
	 W79XTWPjyBP6Q6B738VJu0o0VzH7BYdWRLS2iE/RkB5NGgj9sMQ0CUSqokMNbHucnbI7h
	 H7ysfVuYQhe/0ThSB5iZXwQTMNd9lCiFHGM+XX6tHo9HwREKa/ge2UABBqYYm9PyBFpPD
	 iRXSG4H6CPJTeVQNoJxkmlHmkCq6EcRksQlvsShLX/NOlbzBlWfgrNtiHO5ssQw87Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936907;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Date:Message-Id:
	 From:Subject:Cc:To:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To;
	bh=cTv7CY+ELYb31xGn/78y2pz+YGWIB8oqLR6GKNzUh8A=;
	b=sBv0pmpxhs8IIeiAn6+Hix8igArkK6iG8i7Hbp2ZRjhtVaqAXNNdxDliMf9PGRottzVl
	 0yjzusr1ILApvX3U8n3DlGbCWN4mJAJLwfBoTcBa6P0jPZVBjsWwM7TO5vF0v6N3NnG6+
	 NDObHmDPpyd/WBc1P7VxOhntYbj/1EtaKXsVt6jaHiGvBGnALABEGHnFVHC8wj/HCvI14
	 Yl+wp3uNS0sk5vH5COtTQwgFE+4wNiybtY/urGkKKaQlI8n18kvvRtF+nIU3JdP/BFzF6
	 BNHSuas74BBdmoSsLnFsmdIzKIUMQf0gHbrtPHSX/MsuBjjYR2mUy8Fgm5lo/hxgIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=WsMUfaSb;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D507F606A334
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 10:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D507F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=WsMUfaSb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1797936905; bh=OFNvfyc9CXLcPHXa6ucJd2Vi/5acsAzkABr4Nz5CjXc=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To:From;
	b=WsMUfaSbXepGr2XJMc0ejoaTu0p13CLmabc1CxfkIGHtzPzhoZ+2Kt1louhX/idZw
	 ZVQCgEV9yPWxvEDb6E2jPENEIV2PaME8nxUxaqnfWla/8V3/BTm4PK+FPCRCrB0BTq
	 xpG1UCwulbKNahH8toisB6d1czlsJriqS2EOXgZw=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id B880164651;
	Tue, 22 Dec 2026 10:55:05 +0000 (UTC)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 05:54:47 -0500
Message-Id: <DNR7FNJQYAE6.8ING6JG5773C@lfurio.us>
From: "Matt Hunter" <m@lfurio.us>
Subject: Re: [PATCH v3 0/3] remote.<name>.followRemoteHEAD lazy evaluation
Cc: "Junio C Hamano" <gitster@pobox.com>, "Colin Hinton"
 <colinlewishinton@gmail.com>
To: <git@vger.kernel.org>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261018235508.848-1-colinlewishinton@gmail.com>
 <20261208022943.3357950-1-m@lfurio.us>
In-Reply-To: <20261208022943.3357950-1-m@lfurio.us>

On Mon Dec 7, 2026 at 9:29 PM EST, Matt Hunter wrote:
> Prevent git commands from producing errors/warnings due to a
> misconfigured 'remote.<name>.followRemoteHEAD' in situations that do not
> need to consult the value.  This topic wraps up the work anticipated by
> 7d00999b1057 (fetch: add configuration variable fetch.followRemoteHEAD,
> 2026-06-19) and 86129fddb7e6 (fetch.c: defer fetch.followRemoteHEAD
> validation, 2026-10-05).

Sending a friendly ping for this topic, now that the rc period for 2.98
has ended.  Could this get a look?

>
> v3 converts the topic to a multi-patch series:
>
> Patch 1/3 is the callsite cleanup/refactor for the
> get_follow_remote_head() helper that was originally discussed in [1],
> and later iterated on in [2].  The patch was rewritten to apply cleanly
> to master.
>
> Patch 2/3 is Colin's v2 patch of this topic, updated to apply atop the
> previous patch, and with some minor improvements from v2 included as
> well.  See the change itemization and diffs below.
>
> Patch 3/3 is the documentation formatting fix from earlier rounds split
> out to its own patch.
>
> The usual range-diff with the previous round is at the end of this cover
> letter.  However, just before it is an interdiff comparing this v3
> against v2 with the proposed refactor from [2] applied on top of it.

Apologies if this format is confusing.  With the interdiff, I'm
attempting to include a comparison with the patch [2] which was
discussed and gained some support in the thread, but which hasn't yet
been formally presented in a reroll of the topic.

>
> As of v15 of hn/fetch-refmap, it and this topic are no longer in
> conflict, and these resulting patches merge cleanly to master, next, and
> seen.
>
> [1] <xmqqecdezfr1.fsf@gitster.g>
> [2] <DMJFKJCI5DLL.12R7AMFO4DK2Y@lfurio.us>
