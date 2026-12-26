Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798263422;
	b=MMUJkgRsIA6Ti0pDw1AGL1ySdaGXAsY+WJ6VrZjWQvzYZYo8QVGqYYwhGW/BKgX5phyY
	 UOKpD0FaUXDO4DmiGt2WfMZJ4s4QGW8PDGeCDmU2wrD71OIqQIb6rO+yAnaTt6eGH5x7D
	 hJomarZQlJQeATgxysp0/5wS/+E5Sx/6Ps3TJTOxU9exDZ3gJe33gYvbzBnCsG0Foei/7
	 0vtj4IBjYG4ibjLkivZy2YJzE9Dk5OlLTG7+ddaItCVGiwwKovxtWtnJDH23oZ4Ht5Ylr
	 l97xjxv+AgerrliSEJuRCDXEmlaEnwBwTZ8HVkOwiPNk7kWqpKE/VMRYSC4YvN6dUFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hLRc5snE3COeWOtSP+WwUXZZR/h14UJ4r7TGk+01Z4A=;
	b=iYEu5HgIwVAOapLQucg+YKXOuLe7g0ihOJCTmwrf7EhAOWcQl9Ig7pQfzN0CpbdvEykA
	 kZzJ1pTYI5R9XDx6baGelg8RjzK1xjneewcBRSaXX5vtnlZ88TpedSPkVzAuk2JuLDPAt
	 gMlrB9wDyr0hhSmZpuJiKnn9jnwpMZEOGas/fsph247hW55zXzEt/mCENRAuwdEa8zP9H
	 kEZ2djkoDvEqmRbLdRyiel2ULX4qNjFfKq+dv5xyvPXhbK5xf0puLjQ/OMsY1jtYscS18
	 g2E44wlGhBM9/DRuCA2fP4p7jO82IR1sl58Pi1tDcXsws+PZu6pPA6SCZg+JMmGvgog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWOxKvx7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB65606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 05:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWOxKvx7
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6821b81b5fcso2340465d50.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:37:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798263421; cv=none;
        d=google.com; s=arc-20260327;
        b=moRe3V0sI37ZZ5EKYmL4YYguaN8Zi/naeRi2XUgQXxAKrF0rGVdVnHskNyPe945lSM
         /IaIBZ4RdPHu4US3Jw+UtW5jbAlL7Nh4IlX9PgENJboquFLmkYN+T9G7fG8COXRQz3Y0
         1s3/ckUW2K+dBhM8b/KGXBTGmJ7D2iNrr3mlNxiMyVWehELuHSZKXmDoPgeZrmcb53+D
         A1MwgaP9qryNKbEoPJF9C3BGfnKB9cR9WsryxsixCQR/itDJE1fL8+8aabMq5y3Lk8ob
         YfGxFGL4jZOw4DDFP9hle/fqtwmjjFsBIIvJTH27LIWEV6hui5IlYffaPbEUqXTt8VAz
         6RWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hLRc5snE3COeWOtSP+WwUXZZR/h14UJ4r7TGk+01Z4A=;
        fh=NnPdMJAr7UyC4PjNXQmhYsQ7QhbvHrls30oQg3aazqU=;
        b=Fh29yj7tf1QJLJ4pA0TRODcESBEKUJu8Xp3YjB5GF0ka5usLhcnybYomzX8EFDyrbb
         q+4d3LcffakmM7EhJdOxtb5vBG4yyfeovIZ5HVS4yuHdueqzkBP8xaWAzaV3UDDhjxva
         SkLp1rCGDfTUfdk/HmuRlLfaGcLq2nDtQPByi4nlsXTa6zW6Ymh7CH7U50EY363KXDeI
         i/Mb3SI96HyryKhEnpJ8l8pEjB8ppN39ZvnHdPWiAXkTdFO+CHTj+YO9HbkqDXHqpzWD
         EzH6dVNtpy3DcbnzWj0AJljQRNkoy0N6ODhIcgShoeX7qpFz/e1r4NNPaofgNi5We33u
         IDbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263421; x=1798868221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hLRc5snE3COeWOtSP+WwUXZZR/h14UJ4r7TGk+01Z4A=;
        b=rWOxKvx7fBxFBIKVUX5mskcGUCKEUwQNmi73qRfj31tEp2iXlyuQopliuCs/NNHTIf
         7bK92X/IkoMC0TJMYUAlJclOyhdy83ofesjLpQP53OIS0jF8FohmLl0Q5q/MshNlTMGT
         doBiMcSN6qDgUx752VU64DFU9/EOxNY16hiHwQCT1SudW67LFUxNrdx07L9SFr2kuO50
         SrxNyNkwphOJTC3ohImvakJFwRWa6R5oq/VQ5WnZ1FlsNOCgZoD7Ki21F/Ij4aC2vPPp
         HSZAWJGpPu13qeMqSmKSHHnEgsN2O/7fXKKkEFdJgoqmeYglCaL78coipJeCZib66Zi/
         5Sjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263421; x=1798868221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hLRc5snE3COeWOtSP+WwUXZZR/h14UJ4r7TGk+01Z4A=;
        b=pq/loFbHbWz4ZsQGJcNe5G44IBw5SGbLb5zMOHbnUC+n+SP1bLDEFPRZDjk0d8Q0Vd
         SWfwlXpxTdwY0VVFNrVkClF420FSro15qpkQipYiIiRsv5rjeUOWbKWObUM0siZWKIS0
         vAJXsHeRm9z/nmmVl9t4taLO77ec53CXddHG+2odoUds3OeJb3s1VR11ryHHfzzJEhts
         UDqiPZaokHhHQuOGhFj21uutm3G9kwdY3AHAsI2SPOZQxsl1NQJKN62L2weLHGDuT8lU
         QEqEqCqzWZsFURpZHwxFas9nc9eyU+94r0TUqeOPL8FtC2f2tgATn6zxx9lrbVP/Weoy
         FEBw==
X-Forwarded-Encrypted: i=1; AL+hErFOLvcPCFl5ANzFAclafuBU4iGwzxX5huhkukXYBs7MSCKvIE8DR4vgXI3lud/FwxIzeug=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+hE0qKh2hoFIX2DV/zFq8YcKizFJCL4McQR34rdaA8JLTdjis
	NmVxA/XOYqoCIi/BvvuvikwexQX5WLzFipXf16tIvh8p59oMzAaIyYBdWCQHVwm+Im3YsvfF7R3
	Kwi8uGmVXvGsRGz+0Q2tvuX/+6g4VZ88=
X-Gm-Gg: AZFdTZfZJgacvC/0XP9AqvlfCbwtGOuf7f+PDvr7xo9OYubLZ9ygq6Efyf36Xomy63t
	xJcG/UyrMvq8AJwddswDM82j6Gxq5sPCqmhB8jTjhDqy47I32n53Kt5e4UwSoBJqPR0PhvxeaRX
	yaKBQ9re3o+EbW43ZYquK36g7vHrZdUE4gnjZ4rmwXdh2KtAR/oOwN7C3puftfvyn5CI4/gLh0x
	wVYwNVBjQnzn6jGl2h1MAbe10dbwa/3k1eMHlYKfm3TExjtpBuRxRVMKhYw/35e4Y5ukhmhqb49
	iZHWa0WZCx/+I5Gk2w3+VotQOpPG0IQog3KHUD/pn9SD3fnPLcYHmrSD727rdUBlQUxIIxDdgrr
	jAFL8ygpxNUmbgDwSPHmCaSeVB7XsCKKmtIF3vhVEdF6lldqHIzi32qd23T4dTGpWqohue5MldU
	boPqsDTOrU+GJQhv2io1bDF+GxfWDfDvh7XqL4pNY=
X-Received: by 2002:a05:690e:4003:b0:682:1a3f:6ccb with SMTP id
 956f58d0204a3-6821a3f6e40mr4227182d50.36.1798263420903; Fri, 25 Dec 2026
 21:37:00 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2394.git.1798023498629.gitgitgadget@gmail.com> <ayvw_LHJgVmF_kEx@wyuan.org>
In-Reply-To: <ayvw_LHJgVmF_kEx@wyuan.org>
From: Aaron Fareed <aaron.fareed@gmail.com>
Date: Sat, 26 Dec 2026 11:06:49 +0530
X-Gm-Features: Aa3M54oOAVMEfdlYiUyXevIK6KV4OI6qXqBZ9MPYUbtisdINWIDX_A-ps4-YJK8
Message-ID: <CADzKWVpKJAhTANB9Y7bH+R7yNLAGE3ayvzWUhqVjd+zeG3chNQ@mail.gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
To: Weijie Yuan <wy@wyuan.org>
Cc: Aaron Fareed via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Wed, Dec 23, 2026 at 10:58:18AM +0000, Aaron Fareed via GitGitGadget w=
rote:
> > From: Aaron Fareed <aaron.fareed@gmail.com>
> >
> > When adding `git-psuh` to `command-list.txt`,
> > the tutorial requires spaces to align and separate attributes.
> >
> > If tabs are used between `mainporcelain` and `info`, the build script t=
reats
> > `mainporcelain<tab><tab>info`as one single category name, generating th=
at
> > broken `#define` and redefining `CAT_mainporcelain`.
> >
> > The example snippet in `MyFirstContribution.adoc` actually has two tabs
> > between mainporcelain and info even though the sentence right above it
> > tells you to use spaces.
> >
> > Replace the tabs in the `git-psuh` example with spaces so it matches th=
e
> > surrounding entries.
>
> Ah makes sense.. The only nit is, can we encourage the use of ''/"",
> instead of `` in changelogs? I seem to remember Junio mentioned this
> once elsewhere that we are writing in plain text, not markdown
> format.

Hi Weijie, Thank you for catching the single-quotes vs. backticks
formatting, and sorry for the delay=E2=80=94
I originally replied on the GitHub PR before realizing GitGitGadget
doesn't forward PR comments to the list.

Since Junio noted that fixing tools/generate-cmdlist.sh directly is
the better long-term solution (and a fix for that is already
being discussed on the list), I am retracting this documentation patch
and closing the PR.

Best,
Aaron
