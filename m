Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054896;
	b=cYP8WCxgdzWUpFQ8h9kyVvxrHhfQ04oLO9iHcwdC5mnfMcgLupzolrovqwA0seKEZKn1
	 G4LolGpxnBOo8MkODFiPs7qzvb1Objk2ZmzjVA+arH8MYhcoFBV2LX9opVTkO5AMRPqen
	 efGblSvkVg3sjw7QOI9pMWtV/qEYwKnS5+aR6p7cyLGPnQUaynWC8hBcAgvzK3lQeKhqJ
	 LEWW7IHl6FhRSfTha2rQ9htCmNnuUg8NFY6UKWrOuP7M+VIFoUXXlRrT28NUwnko8yc+U
	 k7CJLywqM7nklsuXJs3yKb8OSVXg1M1Oyb2GSUrsj/NXci4BcFl7H8N3ls5Gfqn+yJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wkxddSg8XU5fFUpTAWiPLVJ9ua2O6KI+fKcyxG2mhas=;
	b=AbHnAL8GEcC8pGTveAnP4igL0aZWyiC/PZdv1pbEKp3nnQNIeg0KBwFitZk993xZMZ31
	 +IuTnW9zcYEpiqtwxx8kKJEH7T5CII42zdEq55qtfqJufKjGtjPLZ4x75kXw8/hNw0oyJ
	 cQHevuwaGXEKmSxH4HKy+FrHQVKx8NGtYytGAER9tN6AD062dO5F22jyFs75oWfkOUl6P
	 DZCFp+HC4Z0ttnLnDCv3Z4liDyNHPA0GoJa7uD/ushnvK3km20vpfpjoBixLo4Q02BK0c
	 LkUUQ2kMRs/qa51JRvjuh7o+WPTCgLd6b/p13EKdlBVW/UgNVY8CBB9seFjUXFlbrnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWtDW6Jy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506EB606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 16:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506EB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWtDW6Jy
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdb9f760337so5663207a12.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 08:08:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054895; cv=none;
        d=google.com; s=arc-20260327;
        b=j8y+oirXJ+sQJXgGDKn/QWn7MFyWxYeaaT5EC3zC9WFbrCralkCwQvDWVOUBkrL1pv
         yClf3ylUYTX6XjC5bgAaPeCBlbGZ/Xf7CunEOIl3olgtqv+1rIJfFXUA8pqfN6rf/NXz
         RTTIYB/HdSXHZYytLYF4nUyMRdABLCbXeinWuARPQWXuQaG4J4N8cRM7zq+GOpVMyrsI
         VM4AmMjYIg7zd12XCUlYTWl0zEdMoYR/CvF/USrWxU5GNioycwIQdPzPZ5W8UgMCDxV8
         IkzbqhMSV4rNw0i/1EH689yfNV8hsMrofIWpaxjCZqpJeJiJEOexzoY2nCnX9vC1IghA
         SHYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wkxddSg8XU5fFUpTAWiPLVJ9ua2O6KI+fKcyxG2mhas=;
        fh=gVwzpjkP2Z8g2NKCRpQUy12hhlYzm2h+b5IEdS7z8Sk=;
        b=PCx/4mLVbbG5CrtU2zkGP8peNq4TI3RPwEfZRUyxjNcNO246dUgRUJ4C8xGscQsA/B
         D3xGXRUeErPsBFBdqoaDQ9Wdk+VlC0L1B9rJG9Zjy78V9xf9k5a1blorqSDXcAyE8n6F
         yuWafuRAwNT9AWxcUmbKrcsSAUv8R3PfHy+u8XnvymcrfYHKixsmS/OAILGi7Q8u7T+0
         2ObWc1SxEOVQqvJjFNQOfUXR8ebeewyhL0WPnfma9V6YHjNQ3qbpG8jjPLZY5PIjbIMP
         25/6M5F5q/oLuJKROPNC8O1IsdHMDjrZd25TXjECYq3rWB2qPR9WIsm3Q7jmsnAs9HAS
         VtYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054895; x=1796659695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wkxddSg8XU5fFUpTAWiPLVJ9ua2O6KI+fKcyxG2mhas=;
        b=OWtDW6Jy8MmVqDvBWdHsvNcUeSE/9BJqqZt0zXlL99GAioVm/wn1EreVjmQnSEmq7t
         AvOSuF9ivSS8ad94RHsE8vqq2h5qg9MIXFws07w54Y4e7aLTBvFIbsgDx/GyQRibynUT
         MKZy2zmyTmANjPiCjI964w/r/dQgIRj73/9nazETMkT3pmD0mpF2aVZd3hBZxwuVrnXX
         fmLhDZin7F55tl/lwxXP9FNU41CMkC6m7k9bxa2M+V4kYmzCVVspEzScT3fnz32Vegpz
         IRUtbUsyCtF+xah0oBwsHT65b6x/GQ8QX1p1I5eyDX/ldhNEDbCIBiifBIOKYh8/oUC/
         p3GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054895; x=1796659695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkxddSg8XU5fFUpTAWiPLVJ9ua2O6KI+fKcyxG2mhas=;
        b=F7zesXatVlmHi9S/SWGqrMdSQiP3qGK/4WFBeIOaHNyi+iJ2JS1pwtfgvP1UNKRpxN
         4Il6kodj3Xtjp12f61nzVEnTMGnjh6NdLowa+03UQ3yJkO9+HoCPxhM93PvMf01VZyls
         /kFyD3Rno14X0/qqE3ww36D4FJndy4mEMfitnN74/qIyfC6dVrNVQM7TAzsULekgHkig
         bJLdCHHFh4kLY5AsmQ1L9fQvFftoAO2Dboj0L992ChlX35mkGSMEjnrytkjTMBZALYgt
         Vak3/JmlP6i+jrZAwRWSjq6BRgJxP22WcH8eMm5Jx6ASOcoUYwiYLldZgoDXUzGFYkH+
         Ey7g==
X-Gm-Message-State: APuU4Z9+7B/RaUZynlbnvFbXr868i1nBK0JNTUDTHGpl00qYwZ4lkPxe
	bDSSjw4SRzu0PSz2xzfby910NrmYCuDWj7RVygOhHRz2yDN7apDofw1E4qhX/b6eO0hm+T21PHt
	R3KgFOajUON5QWS4aajk1dYC4UwsRI665AoFCuho=
X-Gm-Gg: AZFdTZdMnBKRloNHCC3Y3MwWNDl+a9Mdi5eADJEErpOHfaNq2sI7wfIKWmiXwoHw/aC
	6d9PZWR3Gales3G/cUzaOy13hno8P4XYbLAtmjHVhgNmJ8NesltYmtjQZOgvkIHJGtR2EzLZdtT
	JeSZnCgCr3w92OS+xXRIfgREczZH0JUVi9zkYbPtZjpshOemPYM0JsC5GY8o2eDGsYRpOmrEjzP
	URVe8EZc/c+jMEP9fI4n7T2n6JRJlktplHIyDm3hmpY/tHRATLGUOypYXSpaJOY8l16HcT4w5HI
	yjhi2JQYH2k9/SnaIt60wtzhUgu2xIqq0P+yqEcGkUAm+Aen6GrtI96LKppnycEM5jVQSZ2pILR
	i0wVHPSuhedjVjAuvB7YXHeNfGeZBdY5mBYwudeMQ1IahnazcyETsDA3GK4R3c9kYj1W0XB4X6d
	S87YnwDeEMur0AnucHUIQkwfGoxZvQiooOJZNirjH6ToO0sQcy8LZHdnk7cvbOhTvz
X-Received: by 2002:a17:90a:c88d:b0:3b5:2790:e0ee with SMTP id
 98e67ed59e1d1-3b52790edecmr9874873a91.51.1796054895324; Mon, 30 Nov 2026
 08:08:15 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2245.git.1795717517830.gitgitgadget@gmail.com>
In-Reply-To: <pull.2245.git.1795717517830.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 11:08:03 -0500
X-Gm-Features: Aa3M54rvD-2jo9mE15b1DyZSs7anH_VAPBkmE_NdOY1mrEEeMWOw1ae76oOnMm0
Message-ID: <CALnO6CAX0hNzQ5t99wTwvbrruH5XCu3mbOAM6vdy4ZLMRHWdcg@mail.gmail.com>
Subject: Re: [PATCH] worktree: allow sharing root files with linked worktrees
To: Bhushan Gaikwad via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Bhushan Gaikwad <bhushan@alfredscholar.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

See also https://lore.kernel.org/git/CAA8YNQAsyUe275DLPRnB4dym5aq9ZyemA39u+=
HJciKzat5tNQA@mail.gmail.com/,
perhaps?

On Thu, Nov 26, 2026 at 1:25=E2=80=AFPM Bhushan Gaikwad via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Bhushan Gaikwad <bhushan@alfredscholar.com>
>
> Ignored configuration files such as .env often need to remain identical
> across linked worktrees. Today users must copy them manually or install a
> post-checkout hook, which is easy to forget and can create divergent loca=
l
> configuration.
>
> Add a multi-valued worktree.sharedFile setting. For each configured
> root-level regular file, worktree add creates an absolute symbolic link
> from the new worktree to the primary worktree before running the
> post-checkout hook.
>
> Reject nested paths and source symlinks, avoid replacing checkout files,
> and fail cleanly when symbolic links are unavailable.

The limitations and design choices seem odd to me:

=E2=80=A2 On what platforms do we not support symlinks? Wikipedia suggests
Windows has equivalents, but our mingw compatibility layer says they
are disabled unless MSYS contains winsymlinks:nativestrict, and of
course I don't know what other platforms do to customize the build.
=E2=80=A2 Why reject nested paths? A project at work has api/.env{,.example=
}
which might benefit.
=E2=80=A2 Why use absolute symlinks? I suppose that might be annoying when =
a
directory might have a different absolute path on different machines
(due to NFS or something)? Is it a security thing, something about
relative symlinks becoming a nice target for some kind of exploit?

I wonder if instead we could just copy the paths, which lets them
diverge (in case a worktree wants differing settings!), though at risk
of forgetting the divergence in a long-lived worktree?

I am somewhat negative on making Git do this automatically,
personally, especially since the example ".env" is typically ignored
(i.e., not managed by Git at all). But that's just my opinion, so if
the design is fleshed out and others are positive, ok.

--=20
D. Ben Knoble
