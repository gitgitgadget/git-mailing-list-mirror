Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860184;
	b=YUe+Ys+JaiUdg0h074kKtf21xcG78+Zj5elfAgr9zWlraxYTkwLv3FnUhkD3BPxAggIN
	 pIPG7bbXkNQ5daMMmkIwrhXHNsL25K9ycY5mCHxTWgRA1QcUoT4tP9Lz7UPWEiRRbOOhx
	 O7IaOpakasZmrRxxUkw94HVObZ1fbkGEfUHtHK0YdWIQyMVsXZd6ckJtGeqdAWrBaGA1E
	 avyv3xQs9P8rDN607hx96XnjmJH4LMHz6EafI7/XldzGvb6csQh3l3WQdcVkIoGLkELWh
	 syEyKDW8lrlq+ak2QrxtPXQTYufl4DNrMDq9BrVRWYZSK5vrNbnAxjB5SkloD5myYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6R095PyEqfeZSJhz8yZMvwcqh1WEZtJGy+4dyW6DVwg=;
	b=zsEUI8iIenS1wH4dZIV4vefjAcbJAx/mupjmHBwB7MOsaiby1btPtR0K+rzultvN3uB2
	 pwPkXvxhimIDkSmiJ4/JTa53YZVapd9B8wTE35isptVXjPcg3IeGle4BwYLTJFQqx9fBt
	 K11OJAkdNDPHo+akkANMY8rnlvukbVVk4+1xY/jsD9v1BWS7kI3LYV9WdgLK6LVzvDTke
	 QlwKqU47bQ4hQrzPvpeEo3kKIDUFx5kH1Ae3nULczY27rnq6oWQq3mAxf2+RmZqG4HxBf
	 OjbLbPX3/ns9wIWw5vaE6UMxZvEnTNuT9VhWl759HD1GwWOVk+dwMGfIvxBqvxo8r4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIV6b4DS;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6B6606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 23:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIV6b4DS
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so3083872eec.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 15:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796860184; x=1797464984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R095PyEqfeZSJhz8yZMvwcqh1WEZtJGy+4dyW6DVwg=;
        b=zIV6b4DSzNvbNjUcySVhbDzt3sJEOWMVEVTrgrF7nrUJrYkq3RiCLFZdBnUU7Fwl6r
         ADol64JI0Ph3ZRkpkG1l/5T+QuJorec9Jwh6fwdwGGVpkmojL+30vXdqqJoGxAomXJhO
         vMDkfHSWUnwfdh+q6W1mm4454i/qkVjWetGx+RKC/Q9RFYe1x6mJ/M4CqoujcBErJ1TV
         +VxReLTsBgqAIJw1+V7yVZPalP95Qh+463aMMALIlDxuSoMO+9lRDnZs3iTr8ujKvuDf
         GOnaIuOLjB8QPjK2MKIQP2c23Lt/cgsu+8Des7gdSe9GDNyuY3upgCKDdt3bAGP6hV73
         Cr5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860184; x=1797464984;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6R095PyEqfeZSJhz8yZMvwcqh1WEZtJGy+4dyW6DVwg=;
        b=m/mvmTHNcV5ydtosDy4FexF/RShomgK1rf3CLBLR8pHMVOz0CrV1rSA1gzepV5OoZW
         WRNvM5oNozm+KNnoVHKVAxhmXG/nnowq1cnBKI+A4Hx7w8tmgceMbdcObs/8e+iiWRRh
         4Dg51RD9k08F8sjd4XH4Y4d7WxRzrRs8y/gAeVbWTnboo61C5w8BZCsC4OwXgpmO4Dom
         EW/UpQDkmvUGp5xTpBwZG0pyhXC52+RWpMA1K0zCOAtgdrsFA5YQSfaVp0Bir2pWOpuV
         SC7rWOqQTfGiY61fkg9OgNgNhu8kGzF3Gh5uhAh1Ugo20KZMx9e2KRRoA7mBVBw5N/3A
         KoIQ==
X-Gm-Message-State: AB4q+uHdQ5CUqYPTJoPo6u9680iEKTNLkRWlWbhn5nt6ENhcglFtk5wB
	5hCT9FGvR2ht+bWB/C6hVvjtmqqSx1ZYK8tLj9M7+tKzVSkomici+FrsJOOEQpLD
X-Gm-Gg: AZFdTZdXzMSUx2s51y34P8/KNeprV+GHqMPAugunqcA/CJxOo8itAwwUeEcRvs9gqaW
	olvZ6z+gIYbEt6l9qkinnASROp4lkf3ZQpOHCtlGVaJTS2kU3m5agxcUyWws9ewTT1XD4aRgUBf
	5/mST8C+yiXZ4HVMIS3pDB0wLfGhhiDTrkSu4dEbUOcuiuR+vrTX6Z4x6BKiqKbp2njezFokcX1
	Xa2QTQ2W/isMSfe3TsKtJUyiN/wXWDcU21DdU0v/8hjlJEFkFqoAjCkTgusNFTjaAAIt447mNXe
	bcwiIPzHE/qaN8cd0UTWhPLtQx/L7Jr7J1G7KYDcfHsQ8NSCr1XTIOHinvdIMvyfrXSzS+A4Lrc
	oHIFxSuM+M5Y8LB2fa0jsVXZIXp9RYXtau0Wjf/dnuEhOOKWfEodp5sd4ySa8SgjrcsYnHmXA0q
	1+7X3UYKKat3b2P7dS+v8UgWWVL8Hsfxw2VvZsaESalZO96t0xLkk89pKUrqVRsii9FXHr1nYJe
	KRYKsZcKz29qp7/wvatSpf4R9TGCwDhluzdCKerIl05J+OeWhQ1HSTrjGUQI4jbQnp7VfYwui6T
	GTN/zepUX8mPVeNey7Ii9OpoVForRoxF6bGo4iq/WLoeeDCAJ4TNj4uQVambQUA0Cuw=
X-Received: by 2002:a05:693c:8390:10b0:389:9b9e:15e2 with SMTP id 5a478bee46e88-389bc4fc54dmr4661504eec.13.1796860183603;
        Wed, 09 Dec 2026 15:49:43 -0800 (PST)
Received: from [10.0.0.168] ([24.10.242.206])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm11988808eec.16.2026.12.09.15.49.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:49:43 -0800 (PST)
Message-ID: <4dd2d232-8c7c-4be3-8e65-83392780f527@gmail.com>
Date: Wed, 9 Dec 2026 15:49:43 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] Make orphaned commit checks configurable
To: Junio C Hamano <gitster@pobox.com>,
 Wyatt Holden via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, stolee@gmail.com
References: <pull.2264.git.1794337920.gitgitgadget@gmail.com>
 <xmqqcxrjz7a5.fsf@gitster.g>
Content-Language: en-US
From: Wyatt Holden <wyattj.holden@gmail.com>
In-Reply-To: <xmqqcxrjz7a5.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Junio, thank you so much for taking a look. I've been having
some trouble sending my emails. My previous attempts weren't
in plain text mode. Sorry about that. Going to try again.
Here's what I sent over -

 > What factors are involved in making this
 > "orphaned commits" check more expensive?  The total number of
 > branches?  The length of commit chain we are leaving behind?
 > So, in short, the answer to my earlier question is "we don't know".

Yes, we haven't separated the cost of ref enumeration from history
traversal in the affected repository. The stack samples at roughly
15, 45, and 75 seconds showed loose-ref filesystem operations inside
orphaned_commit_warning(). Skipping the routine with --quiet reduced
the observed checkout time from about 204 seconds to 14 seconds.

That points to ref enumeration as a contributor, but doesn't tell us
how much of the total time it accounts for. I wouldn't want to rule
out improving the check based on those observations. The opt-out
would let callers that don't need the warning avoid the work, while
leaving the default behavior unchanged for ordinary Git users.

 > I am not sure how justifiable the design decision to leave the
 > command line option out is.

Yeah, I agree. I initially intended the configuration setting for persistent
use and git -c for individual invocations, but a dedicated option is
more convenient and follows the status.aheadBehind precedent more
closely.

I've added --[no-]orphaned-commit-warning for both checkout
and switch. It overrides checkout.orphanedCommitWarning, so users can
also enable the check for an individual invocation when Scalar has
disabled it. --quiet retains its existing behavior of skipping the
check. I'll include the option, documentation, and tests in v2.

 > But for human users, what are they losing by passing "-q" when they
 > do not want to pay the cost of this check because we are not giving
 > them an easy to use command line option?  What other output are they
 > declining by "--quiet"?  "The following paths have local changes"
 > list?  Anything else?

Yes, the local change summary, along with the previous HEAD
description, branch-switch/reset messages, the new HEAD description
when detaching, and upstream tracking information.

For our automated runs, the output is also useful to people
inspecting the logs, even though the automation itself doesn't
consume it.

There is a qualification to the progress argument: --quiet --progress
can restore progress reporting. Retaining progress alone therefore
isn't sufficient justification for the option. The targeted opt-out
lets callers retain the other feedback as well.

 > Another thing I noticed is that the loop in suggest_reattach() stops
 > showing each commit after showing ORPHAN_CUTOFF but keeps counting.
 > I wonder if it becomes palatable to introduce a configuration to
 > stop it early, instead of disabling the orphaned_commit_warning()
 > altogether?

Thanks, that seems worth exploring, especially if we can keep a
useful warning while reducing the cost.

Looking through the code, I noticed that ref enumeration happens
before suggest_reattach(). The UNINTERESTING commits supplied to
the walk also cause prepare_revision_walk() to run limit_list(),
so reachability traversal happens before the counting loop begins.

That makes me unsure how much stopping the counting loop early
would save in this case, particularly given the ref enumeration
seen in the stack samples. I'd like to measure those parts
separately to understand where an early exit would help most.

Would it make sense to keep the opt-out in this series and explore
a bounded check as a follow-up? That could preserve the warning
for users who want it, while callers that don't need it could
still skip the work entirely.

Thanks again for the thoughtful review and the encouraging
comments ⁠:)

Wyatt
