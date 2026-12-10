Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895129;
	b=FemvJ7l4e+47ke44kpwAVN0K4o2h1VSQxgNFzTwEayexMYsP0p5UYPr5rjYUZG05FGKY
	 riw111Dn000YCI6Q9act9QnNKu3DiZj/8OPeDL9BtrstLWFT1Sz3gGeTziFF0y3r0E97U
	 hWi/VhwV1bwvpJr8cBFhCxK278vfP5mU9yxcXckkT4p2ynWjKkUah8GtYSEDd8A34f05D
	 9vHfMzhIesaBrXsio2YSpKrOWO7a3D0PcBVWjAK2TaFvHyx5B/HGj2WVcWf7N93gscAxF
	 aUUuCLHJpvprCYBwvrH/uSuzuj2UEhmJg8PJ48tEuzi4Pu8RvRNnXcA6Us1Q7AD3Cdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f1SCmqHDCrOIGWO4G7/khflwdLUrlifjhbyt81rcPTM=;
	b=xzSi152wc2fEoqKt1jeTaANkw+5vXiKQYs0Hes8iidPM7gePehh+3VPqj95ttDc06iaK
	 2eDCvE5d6EZmrOtrdDjVQcYVU0+0RW8c0aH2zvjoDwoUdHvmG1Ixy81WuHA98JssbU4tX
	 XvkG91wY9rgCJCY1zyUfMHGkvQUYQnsqrTSKYcO7kclD3LQKnRWiT7VPl32LejEmtA8Mf
	 5E++dq6yV/7Izg/LSx5c50O5JSwokOzqIM9EFBBz81a3sMBq4GaB0qAV6yh6DVMwvtTzv
	 ShSIv4U3a12NiKmT2F5FjG7h/nocxkotUddc7iHsqAlukpZTuzi4Jrd/Lwg85D1bwYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRYv2+wv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C07606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRYv2+wv
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55725f83eeso239561466b.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:32:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895128; cv=none;
        d=google.com; s=arc-20260327;
        b=QSWbnyJH621DjzNQYjB9PrDL4eCs3z2/ggPHG4/kMNh8B8uTApjg4d0gcY634E5Lw6
         DNhm5N6NRVKcVMZPyd2/5MYFxcXsNan1ETuFCvDb/6VjlDrYL/UulWtWFp3V0BrxzrrY
         HUhcV/C7OLBMVWMUKzHFo0/NTQ0yMJ2Ln4WoZNFOCBAaEo7Vp0ifRwcqIYwzJ1eqBN3E
         URS0m60NcrwfiWy4yALJchy4gxtWRl+Eyv9u3NAjSBS9mgpj3FS/utShhB+a3kHS9OvV
         HgUlD77YLiVYpLVPBKNx35a+6EZyjSMAS7Mv61m6qCKHRXDs1ZBa8eGNVNWz5iNjCHi2
         bmmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f1SCmqHDCrOIGWO4G7/khflwdLUrlifjhbyt81rcPTM=;
        fh=0yz3UCz2Q1kqXTXDzLqPSeoVwkJGdnuIV70lXUrRnSg=;
        b=X8GRRETxJNqsJH7+U+ICVwdj3c2Nu9CpQsEaeABUS/XQjCcH2/l3iyqe7lEet3h3ZP
         KNxOgB/KpuFUueOnaYVK5kG8mRS/b6632HTZLnh13LEQnJweqhW1bAApJ5KoyA0vXaxp
         qBkY5n5yZeAXjg0u3ny5GEdxjufYbQobOvA7QqLIRVkSt2DkHWV4f/9tUyceJUA4tRED
         uJLC/vVzq0bcMfh8erawFztIvegSUn5v38GewemHqoJRkU5bcRjJVJYVy8YRPnmaakhV
         yzxuQFtKZgIfEVedW5NHckKXTrDWYkgLu5HaEfDri4phNAbRW/XUd8FpM9Sa02iQV4iy
         y7/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895128; x=1797499928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f1SCmqHDCrOIGWO4G7/khflwdLUrlifjhbyt81rcPTM=;
        b=KRYv2+wvw4otA9qYGBbUuxgBDAyRy/piU4rp/hD64nsxohwZ0AlSL8ga1qDD3IjG42
         RATkWZOM0UqaaHfQ3uhowrj+a3XEV/sqmHTVOFzqmswmnAc5pk7jFJyO19fGQtmMP3Mj
         LW0UnvWJTGaKLA7rw/oAHeiMhjbn43Clcu57Qv0QY/i00FgwmE5sl9Lii+RWlZ3zp2JX
         QwLpw4XnfzUY2ji52YFUS/T2E0IZ1pnd6fDYRV0qE7LeWL3WdrEyqTvNPrrEG4WjuUJz
         z6eFogcA3/u699fje61bFVhsIuyS+kWB7UC9q10P1P6ASrrm5LS0tQrKyFnyviahlUo0
         eNnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895128; x=1797499928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f1SCmqHDCrOIGWO4G7/khflwdLUrlifjhbyt81rcPTM=;
        b=ztZMQgu+esEJG1/+y8j8ctIVlocYrjLXlMzsTP43Y7zLBD7lBPfx5fGGTgL5LZf22c
         YipdCWg4nR+eICc2FewFYCnz56dDpjTaIwHWvzAZFWV/4EkTIjRXmVTVA+EWL2e0lqA2
         o9AeGl1NMwRblc5+KrCOdtcdIaIF+se1qq7GK97K1LpVsxv9sYrCUSFSkD1UtRsYXokI
         9T968Nkk29kZeZN8n2pJzIsAJgUsYH4Aw0RA80+Xoxo1nZKkpb+5HcCL66xsok3UmLeg
         O6YtYpIiDstLUp1CNZqFZwO9ZwwBOU0faxx99q4dGfMvyNNH77SuPgocx7VpYYKXdrPq
         NjgQ==
X-Forwarded-Encrypted: i=1; AL+hErFxtyaDXEzgCe0stO29iT8LW8qmg9ver2xxZ1n9UrvtwX45USMA7UIKF0j7ajcyAuuavsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ddKCvF+TL2Jlv7ule/OhpviZoFGBLfIiD1IWVopk9b03iUAwX
	0cE6vw5YCXnAGh2v6T+AT2vP0aDxos9pGlCYd46pjT3R7eWtJmz40JyZdetKSpT94mwt3vcCon0
	RGOwLQ/GFm0nJMbWyl2jkjDhJW9Qf+/c=
X-Gm-Gg: AZFdTZdsWwUOKSnkymIhbklm4ICkTqfUGbbvrvxlSnGwBuRGtq0uP7xTS+ApNcRDl2j
	wGRHuUW24p9oaPEhS4MC6vFKfOJ8I1nyTfjs4ETMXrRl0y8wAOlXUOvYqHdq2ehnvWB5EhXXyTw
	o/F5dKxVVCCvfYQM5BLjSZkK8A+wyEwJUYh1A2kwSBnA85jUTgelll6GuTJ7DvYCZF3YV2P2PVg
	4SYrMTh5x2A5VV1DK4PY8VY5BctimK/gbfJaO75bPNBCBYul/ns5VXDkoOMcNo/R+1S5fHdsx3D
	M/Ub+NEt/ZnsWbtCPXyjlRnR8zT4DXgwrIOzJiNpYsJz2SAP8geGcOlAzGgj1m/B/waQ3sC1BPa
	rvuqU80QjK24tfIwYZ98YX0HuJYDqkLeX6mV6vp+Prhw=
X-Received: by 2002:a17:907:2d87:b0:c26:1648:a062 with SMTP id
 a640c23a62f3a-c559613b7ecmr368575666b.29.1796895127411; Thu, 10 Dec 2026
 01:32:07 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
 <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com>
 <xmqqjylhmyie.fsf@gitster.g>
In-Reply-To: <xmqqjylhmyie.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Thu, 10 Dec 2026 10:31:31 +0100
X-Gm-Features: Aa3M54r5jPB2urG2Q2Cv1Qpp8GHSeQGR3tAMu2oWu1JVMmTP4P6uZxGXLHyYFno
Message-ID: <CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the worktrees
 of merged branches
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Phillip Wood <phillip.wood123@gmail.com>, Jasper Mayone <me@jaspermayone.com>, 
	Tuomas Ahola <taahol@utu.fi>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:38=E2=80=AFAM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > From: Harald Nordgren <haraldnordgren@gmail.com>
> >
> > Someone who keeps one worktree per topic ends up with a directory for
> > every topic that has landed, each with its own checkout and build
> > output taking up disk space. "git branch --delete-merged" skips the
> > branches checked out there, so cleaning up takes a pipeline through
> > "git for-each-ref" and "git worktree remove" first.
> >
> > Add --remove-worktrees. With --delete-merged, --delete-integrated, -d
> > or -D, it removes the linked worktree that has a branch checked out
> > and then deletes the branch:
> >
> >     $ git branch --remove-worktrees --delete-merged origin
> >     Removed worktree '/src/proj-topic'.
> >     Deleted branch topic (was 1a2b3c4).
> >
> > A worktree is removed the way "git worktree remove" does it, so one
> > with modified or untracked files, a locked one and one with submodules
> > are kept along with their branch. Ignored files such as build output
> > go with the worktree, which is why this needs an option. The main
> > worktree, the one the command runs in and one in the middle of a
> > rebase or bisect are always kept.
> >
> > With -d, the worktree is only removed once the branch is known to be
> > fully merged, so a branch that "git branch -d" refuses keeps its
> > worktree too.
> >
> > With --dry-run the worktrees are listed without asking whether
> > "git worktree remove" would refuse them.
> >
> > Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
> > ---
>
> I agree that it is a useful feature to find and remove a worktree that
> was created to only support a single branch, when such a branch has lost
> the reason to be further upstreamed (e.g., by getting merged, or getting
> rebased, or otherwise a moral equivalent appearing in the upstream).
> It, however, somehow feels like the tail wagging the dog to add that
> feature to "git branch".

Hmm, yes maybe.

> Stepping back a bit, how would we create such a worktree whose sole
> purpose is to grow a single branch?  Wouldn't the user have done
>
>     $ git worktree add -b fix-blah ../fix-blah maint
>
> or something like that?  Adding an operation that is the reverse of it
> to a different command "git branch" and not "git worktree" feels like
> quite screwed-up UI design.

Hard to argue with that.

> Also, a worktree is a *lot* heavier thing than a branch at the physical
> level, and "creating or removing a worktree" ought to be the primary
> part of the "creating or removing a worktree dedicated to help grow one
> branch" operation, and creation or removal of the associated branch
> ought to be the secondary thing.  That argues for using "git worktree"
> as the primary command that optionally can manipulate the associated
> branch.
>
> Having said that, if the way to create such a pair of branch and
> worktree were
>
>     $ git branch --with-dedicated-worktree ../fix-blah fix-blah maint
>
> then I would be a lot more receptive to the idea of "git branch"
> performing the reverse, but because it is not, I do not think it is such
> a great idea.
>
> To avoid any misunderstanding, I am not advocating to add "git branch
> --with-dedicated-worktree" to deprecate "git worktree add -b", at least
> not yet, even though the symmetry with what is being proposed here is
> certainly appealing.

Got it.

> At the conceptual level, a worktree may be a mere implementation detail
> of the primary thing the user wants, which is to work on a specific
> branch.  The user can check it out in their primary working tree and
> work on it, and check out another branch when taking a break from the
> work on that branch[*].

This is how I see it, as a user I just want to clean up my branches
(and don't care if they have a worktree or not), as long as they are
integrated I'm done with them.

Because worktress take up space (for some repos like Lean, Riemann
hypothesis stuff, it can be GBs per worktree) it's even more important
to have a nice way to clean them up.

> Isn't there an alternative way to surface this useful feature (i.e., "I
> am done with the branch, so retire the worktree that was created for the
> sole purpose of supporting it") in a command that is more appropriate in
> the current world order, i.e., "git worktree", or would it make it more
> cumbersome to use?

Hopefully there is but at the very least, it seems it would require
proper refactor to take the branch-finding logic from
--delete-integrated and move it to a shared location so it can be
called both from "git branch" and "git worktree", it would couple them
together.


Harald
