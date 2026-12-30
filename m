Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645151;
	b=aavcOWzZofM3iBVANP8b0A/4TbS7yJBZFtKLE6I4/sPWBvKGXAVdlRz0W6jCPU8HfzKv
	 y0Em3o6n4vj04CT2LIdf3hcDG3ldM0LfhwXZ3ow1LKwfEAuKSuBhMCdD+Gvl71Fxs/9tf
	 AuoqHFw14tocUasydzF1IM59Amhd3EdUzShSoVPaOdafzddswjSiOihkkhhwZzs7ddk3Y
	 GLMsEMInGN8SwKWO1HHvVdyrENmV5V/kTiwP7CL7lNWBnP+Zj6HeogPDk34wG6VZZRukJ
	 J+YdiWhNQKgnx0f5bfI5OH+N5yk+toFVBmY7zRF4VXXzKb8+EVLF3UuChf7U0VgEW6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:In-Reply-To:
	 References:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=G+sFocwNR7nhm5qwXcLYcthLSGK0McOk9PmNkz6g5XQ=;
	b=t+jyZfdQlBkiXGaf5lSOUDfqc84b7m4zYVek7/Rpq+PXshpQ6NGU3DJmsHWnD0ppnWI2
	 w9kxo6Bxg2hZGnrMSCjpqCTwVm1L2270HipgADDrezZrvxqdOugb/RI49WLiKh9v0+IEo
	 nfFLJc6ciArMWsHaC9LH7+bhWRKLfLH95cGMYA3UaV6YMhUnFN7mfU+IUHwzlw4lvnQ4B
	 rd+bQB8+a8SyPJYTMS5H9Go74WOkpnyv+qpsPRn0TNF96Flxr2tAf4vdwmlY6zIkp8xNa
	 PiDHuGb5SvFkEiU9iYm2A9VM8XBpy0NZj96UEw704SP2GStWKy6JBQ2iPP5+1MR/ehw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z32k+TCc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBEC606A683
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 15:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBEC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z32k+TCc
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d28f75d62so924090966b.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 07:39:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798645149; cv=none;
        d=google.com; s=arc-20260327;
        b=ArTvGdWNp9kWTcGEY0eff3sFCvabLF06s7E0i2kRHboZT4wE2OCOLflXZ35K6LuEps
         Qsa2AdL6kZBdJoHHZEiw2q6L+ETlufmqvkkCHE1Mx1ZQh+OlsAGym8FnyED/fFHf8hrZ
         PvByRxkU21tRHl4vHCY42fgZqvOSLIOGt67lVddeb0b+BeqfiYjeWx5rDQYtNANI1Qh3
         LE85aXdzZ4exdXOgEegNzXbzUvWgbyaszP0h8ngqwb5Ez6E9iwQPmxBN+Uz/GMRj2nsf
         lEniVFrebDq9lw02iQkXaTbLLprkxHguqfrnvFBVhYxlXsdXJkBmc6WQ8kjPsxYtQVlv
         UVuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=G+sFocwNR7nhm5qwXcLYcthLSGK0McOk9PmNkz6g5XQ=;
        fh=t6aUN3YODIAYBEPhuU54RCRAG/vHWMzQXINHN4vIMrE=;
        b=IEzq+BAIfGYxJEHYaI3574ltMou3WKeSF2swjHqPUCzmJbvpoRB1SZa6GFJ3MoKKcw
         /cL3OuOdwU3nM7HBeJR0i9DQQLhKDtm8eZy+A4W463KwKZMLWiwPPUx+IB8KdOj49c7h
         fwXBgZKyiZ94vycAQgO27Qpoja1/ark3CYqZFIOZ95I3iwC5QfX6V6lwOZ+ZdDnta+TU
         hqUqlzjxX462EP2ubRlDTjL8iMFgH+d574WP3Bu8Z7NnyaQtf7dfxQCHaLajthA7d26i
         JL2qEPEJwNLbVmgwj5WatSum1E3Y+aZK0CKbnsu+0LuZJkXVlt4IamGrdQ0QYepgRkrS
         81Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645149; x=1799249949; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+sFocwNR7nhm5qwXcLYcthLSGK0McOk9PmNkz6g5XQ=;
        b=Z32k+TCcAk1LVLi9PqKRQm0PNy6APTAlEYMftoaYHBL2vxzPgjMOwVCi67g1afuDiO
         MtjOHDM57WgU57joQPSZy2UF7SthKDMhaoScDdYR+Sd2ie1G6ksVgpJKpGNCJqPgYLwn
         B+j9YzzkzZQPxbf29YC879C6mMztovDPDdV94i56CuT5ZuWL4RafNSSh2KzzIcUBA6ph
         i/LBQvgvOMG+bedU6ymPnKw1CUmJhR3jvvkuNHsG/PIt1ocg2vTQFrH1Iw/EFrww+dK0
         abaQ2ZdBHTzATYBa0bur18fQJMqg0fGe6AWrlvEV3e7kVXhBToqsHUJR2NW3BIgyHPgm
         8eTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645149; x=1799249949;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G+sFocwNR7nhm5qwXcLYcthLSGK0McOk9PmNkz6g5XQ=;
        b=f7FnH5k1/4ibiprmoIoZgbkfSgM6N+tlOnUF0myP4IDq3fhB7pbdAhv5Ga0Cd5ckNJ
         btiHNCnVvKF7FW7Jq7Afp9JIIZWlpYWO/xxwDDNTWJKu6Tc4xs18EpcQdVrQSqH7eZID
         9pR9RxqASMz0gdy2DVaBSo4nOKXRtGNMPRW2MEbmeohVU4SX0u0lQXVSBbiUD4aDjOyv
         BkM2r8uPsw7u/goBWme1b0NhMy2Ebmc5oOGUG4P6kduiNgJXT0e7HKjD7nDrNA6CXB+6
         dOarpQEtbXcTNugAHCq43lsDOh5dstaiYb2Yb0dNusiYGbKRifchoVBAuCIv4ynKIpBc
         gO5Q==
X-Gm-Message-State: AB4q+uFizXewDz9eCG6M7KUt8837+9JXsvH8TaEojtDk4CupuH72hKWK
	KvAk/JcKKjjAcAdN7AbPDj0FB3rSqVQy98uqvvZModJibpnh0UdTDsJi5ZkYuiTVVD9OszTqMTi
	71tqLlhMGNsyJwDyj7McWsrh8+jOU1mQ=
X-Gm-Gg: AZFdTZcHD7f6dYNK1s32Z3k3OcrHcVElPfKVOGiZwEoCQgOlwm7HGeL/yBk/029olTz
	jmtZyKL3IBNN+G29FOn34u14nYJm6wTHKXy8ShJ0uXikE0NiMyBP5SL18W+PvepkswMlelw0o8r
	/wP0ZsAUY+a841+rNy6NnrRoxnI+EnXzJSyADXdzAwjoF/5imsyLyqj4u4NEmg0fxNmvpXLyipk
	rOy10bG1nQZs7t3JNVYyfifhjlP4lWk0rSOevdJcyH22KrTRfIb8EpDTulAam0U2E90UPdo8zAM
	sEhSMtV7STG/rQv6XNUqhKfzG+BoPgB5rpLt2qZSREPsc1SPA4KVtq3tst2NEWZlv93ZiySPL59
	3tQbXx6FDCri4QmR5rP6JaxAwiveeJwhcXObtfwVCrY2EcYXyfU2xKJe5uV6HU3JjJ1NaahYpNk
	ec3UvQ+gNHE3DkDCueKjWJBTGZ+lQ5GDrCTaJ2IES/C4l5zQ==
X-Received: by 2002:a05:6938:e08f:20b0:c5a:758d:1feb with SMTP id
 a640c23a62f3a-c5a758d2495mr240177666b.16.1798645148949; Wed, 30 Dec 2026
 07:39:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 10:39:06 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 10:34:41 -0500
In-Reply-To: <AAA9778E-0D22-46C9-8F37-5E912909AB44@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com> <AAA9778E-0D22-46C9-8F37-5E912909AB44@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Silvio Ney <sneycampos@gmail.com>
Date: Wed, 30 Dec 2026 10:39:06 -0500
X-Gm-Features: Aa3M54qFIUOGIIrz8-cuWWhlBBQ4yCbGzmKIjnaoAw_gfXo1hT7R32MydZE9PqM
Message-ID: <CACP9AfdrrytU2M9dPjwNKBg=012ECAq+BUyDrxiFOdkFVvBx3A@mail.gmail.com>
Subject: Re: [PATCH 0/3] pathspec: index literal pathspecs for dir, tree-walk,
 ls-tree, and ls-files
To: Ben Knoble <ben.knoble@gmail.com>, 
	Silvio Ney via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Silvio Ney <sneycampos@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 09:16:09AM -0500, Ben Knoble wrote:
> In 2/3 you wrote the trailing // can't be normalized; I didn't totally
> follow that restriction? I reread the pathspec glossary entry and
> couldn't figure out what a trailing double-slash had to do with anything :/

That comes from init_pathspec_item() in pathspec.c, not the glossary.
Normally paths go through prefix_path_gently(), which collapses
duplicate slashes, but :(top) and :(prefix:N) copy the string verbatim
with xstrdup().  So ":(top)b//" reaches the matchers as "b//", which
does not match "b/c" in the linear matcher (unlike "b/").

Since the literal index strips at most one trailing '/' to form a key,
we fall back to the linear matcher when an item ends in "//" so that
behavior stays unchanged.  I should mention init_pathspec_item()
directly in the comment and commit message.

> 800 lines of non-test code for this special case? Did you have
> real-world workflows in mind that trip over this, or is it fairly synthetic?
>
> I'm wondering if it's worth the maintenance cost if very few
> invocations pass so many pathspecs.

The cover letter only benchmarked ls-files/ls-tree/log, which made it
look narrower than it is.  Patch 1/3 speeds up do_match_pathspec() and
ce_path_match(), so it also covers commands invoked with
--pathspec-from-file or --literal-pathspecs such as add, diff, status,
restore, reset, rm, and stash.

In practice, IDE integrations and staging tools hit this with hundreds
or thousands of literal paths at once: VS Code's git extension chunks up
to 30KB of paths per `--literal-pathspecs {add,rm,clean,reset,restore}`
call (and its agent host stages changed files into a temporary index via
`GIT_LITERAL_PATHSPECS=1 git add -A --pathspec-from-file=...`), and
lint-staged pipes all modified/formatted files into
`git add --pathspec-from-file=- --pathspec-file-nul` and `git diff --`.
On large repos, even a few hundred to a couple thousand paths makes
O(cache_nr * ps->nr) noticeable.

Still, ~800 lines is a lot to carry for a fast path, especially with a
custom open-addressing table, inline hashing, and length bitmasks.  If
the problem itself is worth solving, I can slim it down by reusing
hashmap/strmap and dropping the micro-optimizations, or start with just
the dir.c / ce_path_match() path if the tree-walk ancestor table isn't
worth its complexity.

Do you think a much smaller version along those lines would be worth
maintaining, or is a second matching path too much either way?
