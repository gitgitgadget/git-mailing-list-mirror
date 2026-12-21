Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817086;
	b=J5wBmFf24j3fkWX+T2OJ3EuMZuHjMOVMnCWCMoU1zKOmtspJVRgdfiArUVPO16aOHbgu
	 w8ZbGFrdj0mdb9gk38OybmMngxgZRSCAF+A4bJ2j2wEEzP9ZOrsGlqBGw/lpE/GbcUjCm
	 IC1rOdT1q+98IJaycvCJwelRZWUpYGltq6/0KlsAz09/61aueOsQ7zGxrSCCo/VHuR+f5
	 v98YMAwnBEy7xyO66T7IHrSW5TDmEI7XmxQGofc1lROKpFor7+va0hJojTdAGc6hMAYLC
	 8GoViFPBxsogbUct4EXF2QM7OO0dZh5n2yux6r6QucYR0Rv+6coNxSnI2IfCyAFM49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817086;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=HylVhhewAqAVJZCBYnEjwods3PmrOMe4yd67XaLsizs=;
	b=0WmNIVZSy2CVsYiJprEX0APg3NkG3aC3b8qqYakWaCY10GPtqQt0nrH18EmalD5d9r1f
	 OXBLr9Iv1UIjTO8jaF836druhkJ/vJv7d9zlSGzYpAGDiEl1SNI19VEEVC6HmEZNqn5XF
	 G9e5YtWKqOikdx633eGr9d9QOAjyBEVKyHGLeE969C7/F3yoXLJ8rvJUTsljhnMnPDgtA
	 CFucTey1ON5isUzDYZVSSvz0ft7Q7dOFnVdiJWe9qLF0JtdzcR0UbaT285VUM/seQy5Et
	 LSB//x0r52iLehzUkWKIa4nYEDea8/0099hpHAyQq5zG0eP6g4u4WdhoLzwShYLzB/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FrABmhZm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=umvaafbZ;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5C7606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 01:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F5C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FrABmhZm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=umvaafbZ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 804191D000E7
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:38:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 20:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797817085; x=1797903485; bh=HylVhhewAq
	AVJZCBYnEjwods3PmrOMe4yd67XaLsizs=; b=FrABmhZmcNbl0UJ2EZVl5lA0Of
	a3IUOmYQIUXglXgaLM5Ta5cuPPt6loOi/a4Ev2Mg5esFR82D5DDMABEOUy/xzViW
	CCLjDczyn7/E/JRWymTG00gBS0NDbE3vflZ4fkXbCEzFS9oo0Idvr9WizXYpx4J/
	6Qb0fUjric6BMyUsosEeT2Eim5Av03Vel/rPxHvOwyJKLIE+5g/NXIG+lL1Eq8+j
	qm0ObBs00mAYdMS2a8pYyrSSH5Ot0LUBeHhalys5GkYcN5oI1pun9S9zOOXtFtvK
	f0CwrYBAhFLDbH6TERdspM63s0goU8LpTJPB2GL9eXgjgV2fNSvtnTPaXEdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797817085; x=1797903485; bh=HylVhhewAqAVJZCBYnEjwods3PmrOMe4yd6
	7XaLsizs=; b=umvaafbZWRD8qcOV3Y8TuYtJFHBXmi/zfVzxmWGhMhVeom04MBv
	ksFE3Xf5kplBZYos7JaObFGJ6SqGyQiTIZjZp8LxGlW3vNAQbeBn57hkS+Yc2Ett
	Ua4wS4LNKcfsUryATsvR5fKadp61TBziumDmcxYp/lvhAoEVc9wsJr7YMuad6geX
	juareIGO5L1nE5bCsAfZGvcr1U2lCdtE0ERT+5UZcNDUt7nMjSCPb73mxmOjwvHU
	pegPOJ71aIcx0g44TX+gc5bsjiQXtX4HMpMSrvG7y4l5tGi9as5XTo9PkKSBIP7w
	CBSKN2TRUSj/ahBTP4m1yxoOZUAcxnjHFug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797817085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:c+bkzdfNDKZ67UiU9ikMdWp7KHIQKpqb84uHzb/BWBUG96Q
	PNrT1OgbJXxIrcdzrtZuCfZxz7kVo06VYPuWoOKQ6NAxy+6CnFzNKBcSrdWBC2pL
	zTI6Oq6iInrWcuNZOZOblVq0Xgj3Iz4Lrz46e3jPyXZUkiex6snagdMGNACbk4wc
	jY3vIZxt3sIZsOXd1FibLU+ylm5iG6IsIbVb4h6H1BXiXlypE9fM/D/+yRartEoV
	Jff6h1DhHIT/L9+Qg8iBLWaWe26HDagZch+uHiRUpXUweORg1QKlniSuLVVVa1kB
	5hkMsVU/iHr+rRbd+JqjfLJI3Jf5BwvEg2W7gAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:bRZqY2RaPvb4Jo5myXJSXAR9Ihl/xqQ9+t/2Si+pzqE=:y0WwcBSlwe+KaoWligxURM3h13D9phisXgB2MnBFulQ=;
X-ME-Sender: <xms:_YIoa2cslws-0yIZ6w7y8cxGDUpz-Gs4fCCf-7oOK8lxudprSavt6Q>
    <xme:_YIoa3MyZWUyMHLujGkTwjAqBLmXfbb_qJrdt1-cgaMtYkIwRBMDGXhbs2LoWBzeO
    dDNaucow0C820DtWFV4GBpyMzyK2BLPaWAcnL3esWFqO-Q2aP1s9oo>
X-ME-Received: <xmr:_YIoa8jaV8FHykKfeyqyF2BuIBXWOxxIQPi3qH-1JHBOY9ZzMrKzJ5FtVKcByEt4a7MT-OCrdyohpOjvRZegkm9GhdYfRZ55kg>
X-ME-Proxy-Cause: dmFkZTEi1tEo5aEvKx08d7LHqVXDhf0G/8yJdhbfNRM3Z+VpJc5DL+xVPHRDCOnH0XHe39
    hL/wt0wSqINNnXqyb2aByqHs4uRL5bMgxNMgeSLOwNjbZsdBRutZ8HOUKmPNwTXwqgoHxR
    1Tr95mp1m6M1DH6AOhl1eS+IfcyANE+LNaT+vsqeq5U4fmKQoGkiRR21H4muAFJ/5yjlkv
    ol/SmWCe3/itxz/ZuRNJ3r5nCQTTOSli98cATZa/HV0ipQmOeUbFec+8QcAJuXChJLcV/4
    l61cjE1vpRaH314sNn59Uf60ffpiqdS3ACMB1bgwB2yVSx0/KprL3uO8TOlFUq9W4URvYD
    WHLWqyiNOw0lrXgTCgb9NeM9Ed/w/qyvuQdP/6iQw/qQAfqv26FpxBJsN8dHMk0sIaZmo6
    q4VDpKHTlqnWye8eXaOblfXe4X5YA0+VWOwIsnAN3pJ0jDs0vwUAkTqkazEW2uv1wzRDUA
    w+04YzS0jIWyxuJUCsHrVQ/ud70UOCoolnlGYRxY8NiDqVgORTobAKdSC3joFWzoezyn1a
    /ROghnRYbRlCQ/zoRm4jPIMQcfveZWh8QD3qJhcgaf3D68QMLpbSNOnuKwCJ3Vs1MXVgZH
    7F8NFKGa0qm32wF4aq0wW9xzUAFDVt887gIKD0TYdC+lZl5xrCfr14agG7Jg
X-ME-Proxy: <xmx:_YIoay3ldzpHGmm-1U4JIKXaWUH-z-QV-H4Hf63nTq1nu4cj9DhbEg>
    <xmx:_YIoa-g3sJVmNNPnAyGwoj53rkpOY8ogla8_XccOufpM9b9L_g1JSw>
    <xmx:_YIoa6eLuBZq5gCi1-jf46J-v22rpg-LMCPq16_H_f93GOtM1sPMuQ>
    <xmx:_YIoa5mT6pF1hyt4DnGoNpnNX88WM0zaRNsbPMLgmTeNtuLYD8nESA>
    <xmx:_YIoawBLhR5od_ExbH6RbsVwXG6JB1HBs_YA3PaKBlkXGQpxMZtGYLeX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 20:38:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Harald Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH 5/6] push: offer a force push after rewriting pushed
 commits
In-Reply-To: <740bf17e1360f698402203654643e4ca585754a9.1791270504.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 06 Oct 2026
	07:08:23 +0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<740bf17e1360f698402203654643e4ca585754a9.1791270504.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 10:38:03 +0900
Message-ID: <xmqqy09js9ac.fsf@gitster.g>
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

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> After amending or rebasing commits you already pushed, "git push" is
> rejected with a hint to run "git pull" first. Pulling merges the old
> copies of the same work back in.
>
> When the rejected remote tip is a commit your branch pointed to before,
> according to its reflog, the remote carries no work you have not seen.
> Name the branch and offer a force push next to the pull:
>
>   hint: Updates were rejected because 'origin/topic' has diverged
>   hint: from your current branch. Use 'git pull origin topic'
>   hint: to integrate the remote changes, or replace them with
>   hint: 'git push --force-with-lease origin topic'.

Checking the branch reflog against the rejected remote tip may be a nice
way to tell rewritten local history apart from someone else's commits.

There are two edge cases in the push advice and reflog check worth
addressing.

> @@ -349,7 +356,11 @@ static void advise_pull_before_push(struct remote *push_remote)
>  		tracking_name = refs_shorten_unambiguous_ref(
>  			get_main_ref_store(the_repository), tracking, 0);
>  
> -	if (tracking && (!upstream || strcmp(tracking, upstream)))
> +	if (tracking && (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
> +		advise(_(message_advice_pull_or_force_before_push),
> +		       tracking_name, remote->name, branch->name,
> +		       remote->name, branch->name);

Earlier in the function, if we are on a branch, we call apply_refspecs()
for the current branch to learn the value of 'tracking' used here.

Unlike remote.c:remote_tracking(), apply_refspecs(&remote->fetch,
branch->refname) only computes the tracking refname pattern and returns
non-NULL even if that ref does not exist in the local ref store.

Imagine that a user pushed branch 'feature21' earlier, then deleted its
local remote-tracking ref with "git branch -dr origin/feature21", or
never fetched it into refs/remotes/.  Then the user amends a commit on
'feature21', and runs "git push".  It will not fast-forward so it gets
rejected and we will come to this function.  REJECT_NON_FF_HEAD_REWRITE
means that "git push --force-with-lease origin feature21" will be
advised.

However, when the user runs that command, remote_tracking() fails
refs_read_ref(), apply_cas_tracking() sets '.old_oid_expect' to the null
OID, and set_ref_status_for_push() rejects the push with "stale info".
Checking refs_read_ref() (or refs_ref_exists()) on 'tracking' before
suggesting --force-with-lease would avoid pointing users to a command
that will immediately fail.

> @@ -925,9 +961,11 @@ void transport_print_push_status(const char *dest, struct ref *refs,
>  			n += print_one_push_status(ref, dest, n,
>  						   porcelain, summary_width);
>  		if (ref->status == REF_STATUS_REJECT_NONFASTFORWARD) {
> -			if (head != NULL && !strcmp(head, ref->name))
> +			if (head != NULL && !strcmp(head, ref->name)) {
>  				*reject_reasons |= REJECT_NON_FF_HEAD;
> -			else
> +				if (local_ref_used_to_be_at(head, &ref->old_oid))
> +					*reject_reasons |= REJECT_NON_FF_HEAD_REWRITE;
> +			} else
>  				*reject_reasons |= REJECT_NON_FF_OTHER;

Doesn't the same gotcha around "git push 'this:that'" as [PATCH 4/7]
exist around here?  ref->name has the name of the target branch of this
push at the remote, and it may or may not match the name of our current
branch.  When "git push 'this:that'" is failing, and we are on our local
'that' branch (which may have no relevance to their 'that'), the call to
local_ref_used_to_be_at() asks about the reflog of our 'that', but that
is not what we are pushing to begin with.  Wouldn't that base the
decision to reject on a wrong ref?
