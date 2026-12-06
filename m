Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796562576;
	b=0lLy+yUz8Sf5Wapmx7A+9FMnaDr3zqtj6n37FsRH4AqCtIiZ38AitHC/h6JTv/+rwjcj
	 cfZE4s3/9TSYJeeNpPoJs/yn3jO6B+5bjbtZpHs4aIGJ+KIoDbDThJ7Uj8Q0eizi2Svlx
	 IzQPaW5SBpKp38wlyTkbRjbrPrxEUVkfTiT5nviw0XnIeHAzZOS3iBotoeZAbcAeSNgp3
	 sdkQNT7xZAWv/FRSH0HinzXAZbJ8LMtm3rEvPEDZ0VByVqXyCiPpuOThCuB1kAxWZ2MvC
	 WxK06og0s18aUTU8GN2UMdGfXXXWjVeN44PB8r0rwaDhXb4I8GNF84/6jYDKDqIbdNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=bAicytzgFOyk/DNh4wlq0+IGkTv2p5y0UKXcqBJfLzg=;
	b=PqwF/p3uDxDSnDTQMGeP6eicLQ1Cb3euyzDYI24ySTVqDKDMApWaUbKR20T3zi0x0jzP
	 pOHMJdDBYKofwSUBAt4K6LHr12uBFx8JZSqwr3LnPHHm5OrowLoIjaAJEUhzxsKEbh0Df
	 2SlnlJynWFx+N/5GysObR7iKNoEY7ubTJVsc0A5anON9CwKM3Ak8Nx5vMlnVKYvrikwXH
	 7F9jHDDc3oh2NzcY5cWAmOYO+pY6bCyJEnCcZ7iZ3V+AoqnwX+P/qEAwBbvJyhxv9+/3e
	 kCLcG3HnIb6qfhF/KAm191ilbuPt2XiDWxErjTeXgdtLtGio+Ntn8wTtQC4R925TypQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Crz7y6nO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F82606A33D
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 13:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F82606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Crz7y6nO
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3127881a12.3
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 05:09:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796562575; cv=none;
        d=google.com; s=arc-20260327;
        b=f0m64u+c+BotDQ0q7vE7FPArb/oF/qE6u4/nEROec13VqLm7soZnkOy/uf70BceVA4
         fIXOHYb5h9AhlaFbpsaOi2VI/6hJ/eWPucmDiABSBLcqdMSkBcwekx/M02HZlZlPyY5F
         HP2T8HuWXgE0d8xD5eS13aELecyglxmvanJZ7Vgg3zly4FZ205nJxvM6ps4CgccBMWbN
         RQcbLi+uiKaKcUEt58EowGaAK4lcgicg9HvUInbYL8smJ9IiVLGlTJSGyKFPn6hJiiHU
         IUMZWxQfoZRLbpWwqVs7WUiFmaQM/6ptjCuTquFFGLj4RLGtuxkUwtZyfJlvJQJo/BWz
         q4Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bAicytzgFOyk/DNh4wlq0+IGkTv2p5y0UKXcqBJfLzg=;
        fh=hkycQwF4AqqBhnLUJigZ0KdRedS1udRtlpzwEUyGavQ=;
        b=mz+87S6aVPP9tB8TwUzC/5jsaB1nSt8EeJUH3M8kF323EOkst1jeNMAinh6dYZ03r5
         yWjvlwjC5uZDZ/1SeQ3OqGkYokxOByXq6RBd14D5I3OCC0Nck1eCY0qTe6q0114jivGi
         eE8oyV0Kl78cSxIKXZe8w8pNkEO5YDdwGR9s7FWe1z4qVG4UWtaOYucnquT5tDLljuDs
         MUg97KJ31zEzOisgTQ+zUEoYStWS1J/Fq/FMpqjhakIjuEHFOBQCBPxROlVuRbqzDfta
         6qJP07umYMg5cKa3lNdJfyhE8WD/hpUEK6eIZb4cjyaRh0N3mziTcFbbWJiRcFMGaKOa
         KAHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562575; x=1797167375; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bAicytzgFOyk/DNh4wlq0+IGkTv2p5y0UKXcqBJfLzg=;
        b=Crz7y6nOHdrNPN7Fy5qOq+61ymmgmfu9LXf09eXHqFAhFTQoVHbg4wlmA9X8kcIcI2
         q4epfS10mxSLjDH3QRS5Mnfi3FhikUBMAQzcVk7Wh+/btSF5eUUButve5XfiNWYivOiM
         qtrf75nPk0Z4EBHUZWTtmeLnyQBqFspB+kCTRe+aI61a4GZ8RK1svmk5RlPbF25n9XLp
         AvDBnsJbkuzTqYR1Enx5yjOmXc/zhthQMqJ894cVByamq0a7455Fl7Ug789gYwXa9QRb
         I0bSNMeQ8olqlD3XQ+HpohW+7jHJduYVDLi0mVhW9rB02ZXKSiA1ry4C4inHeDTg7Eip
         NzaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562575; x=1797167375;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bAicytzgFOyk/DNh4wlq0+IGkTv2p5y0UKXcqBJfLzg=;
        b=uUqauWnewOgGnxrb1YFm8nZQo/C2DfMtRE2Vg9cJm3oGZlri8Wi2OJIOqUlTFqztgL
         lsr3FLxqGrtVYTekqAMCrhXIVjD+tNZoX05X8KvAHznyQXzh2S4MxHUvIJw6oReJd5/J
         2i3o0Rq3VAhYKANOJdY2CbAXwcDFd5iNNYVPkqooNegaNjrr9HbT0uo5qTSb+QjtANCV
         SP0hsvFDYjlL9i5Im0di5cQEcsW+J9kM6iEb60NaP+FkKOQUA0zOLbVfv+4vXOFWHC/G
         LDNARL6m8Dup3lVn3J0nKctdUtRu0oA5LyXaZ39kXh8cqfIRmcRMI/gGiNbjNJG5CnUk
         Amjw==
X-Gm-Message-State: AB4q+uFI82rH01io7GaJTmNtGGMM1iUqa40AcVWAnUvu2d669hrJHoi1
	YKlFWGAql7aJZ9Wv7rgyNDHdEAs7jc+NTzPR4JHxmoygLMa6OGKQIu6Z199f9C+SHgLRmOvAbG8
	bBGKfOxLsS5pX6SGcro5w2xOrX424RFs=
X-Gm-Gg: AZFdTZeMokmLMHca6fYGkkZQLkT2EPZ0dDlgmtPGkzj99akg6f4GBc9IJMct6UAD94L
	di20T/WhBunjox1Mwk6Rp/9vDC8YYn799Pa03aT73Km/PZqPuudWt3BjlDWgs1WrJ0GATmCi1Rr
	iY23q3MkTeBdm3ukht00mue5sgMxVRdtnyHPkp0EbgM/ykslbshdMQ+GsUum6zlhD3Lj/gnJdzK
	uZHu3qTmIdMCjI0r4cjn0FBxdZLFJmTeCp5653jOh+9ETHjHHXWo61FBTpTsbUHTpY+x5GJqcWU
	/O4RqHirnY9THLZETKwRlB34Godb6J4Aeaq/z8l8z/PQOpFqTG4lqOkJPQ6nYaNl+/1Ro2l0slm
	8DJjE8fOoAI5UWmTyUxzH1VD3DLhP5RiziMzK6K7E9tj0znChVFqn7UcsCMRk5HrS4pv/NA==
X-Received: by 2002:a05:6402:2744:b0:6bb:a807:c915 with SMTP id
 4fb4d7f45d1cf-6bcc0c58943mr4343267a12.9.1796562574356; Sun, 06 Dec 2026
 05:09:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 05:09:33 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 07:09:27 -0600
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sun, 6 Dec 2026 05:09:15 -0800
In-Reply-To: <xmqqecbvi6rv.fsf@gitster.g>
References: <pull.2349.git.1796455144.gitgitgadget@gmail.com> <xmqqecbvi6rv.fsf@gitster.g>
From: Adam <admr0805@gmail.com>
Date: Sun, 6 Dec 2026 05:09:33 -0800
X-Gm-Features: Aa3M54rR4-w79lsep2zFfbJfZ8F-H89zRCZ_ufzGavvWns-un0N8W1OSP8ddSzk
Message-ID: <CAFsvVTVZ4BukOkQ-i+6KiFqL0K+snDjAFx32tD3tndpZ9UtyzA@mail.gmail.com>
Subject: Re: [PATCH 0/2] rm: revisiting --staged and --worktree
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Elijah Newren <newren@gmail.com>, 
	=?UTF-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41jIER1eQ==?= <pclouds@gmail.com>, 
	"D. Ben Knoble" <ben.knoble@gmail.com>, Adam T via GitGitGadget <gitgitgadget@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 9:37 AM Junio C Hamano <gitster@pobox.com> wrote:
> Also, please be careful when mentioning "worktree" and "working tree",
> as they are two distinct concepts.  In this case, it is also doubtful
> that 'git rm --working-tree-only' is needed, since it is unclear what it
> does differently from regular 'rm'.

I did mean "working tree" in this (my apologies), though I'd probably
keep --worktree to follow the git restore precedent.

And, though similar, git rm -W does not behave like plain rm. It
includes the guard that the file must be tracked before it can be
deleted (as well as a few other niceties with -f and -r) which
justifies its inclusion in my opinion.

> I am not sure what "friction" this reduces; adding more option names for
> the same thing may only add confusion.  As described in the gitcli
> manual, '--cached' is about affecting only the index, and 'rm --cached'
> is exactly that.

The friction I argue here is about two things: (1) category theory and
(2) consistency.

(1) Category theory says things are "nice" when they compose: if git
foo A and git foo B both work, git foo A B should do both. git restore
works like this; the user is empowered to give -W, -S, or both. The
combinations will just work. git rm presently doesn't behave like this;
in the same terms, the user can basically either give -W and -S (a.k.a
default git rm), or just -S (--cached). git rm not only breaks category
theory, but also, it's not consistent (2) with git restore even though
it has every capability for it, given that both commands *can* touch
the same three targets.

> We should not deprecate '--cached' or '--index'.  They are short and
> easy to type, and users' fingers have been trained to use them for over
> 20 years.

I think it's worth clarifying that these changes aren't designed to
break muscle memory. Here's the new vs. old table:

  git rm -W:               the only new behavior
  git rm -S:               same as git rm --cached
  git rm / git rm -W -S:   same as git rm

--cached keeps working, it just aliases --staged. We can do the
inverse, but I chose this for parity with git restore.

Like [1], I believe that if git rm gains this feature set, other
commands like git apply & git grep should learn to do the same.
Whether the docs would eventually lead with -W/-S is a separate
question I'd leave open.

The goal was to restart a conversation on this topic, since it seemed
(to me) like the discussion was unfinished.

> However, I have no fundamental objection to introducing
> '--index-only' as an alias for 'rm --cached'.
> [...]
> While 'rm --cached' tells you
> that it affects the index, '--index-only' improves on it by making it
> clear that the index is the _only_ thing it touches.
>
> Note that 'rm --staged' does not improve over 'rm --cached' on that
> front.

I don't necessarily object to --index-only, and I'm happy to work on
it. However, I do wonder if an --index and --index-only flag would be
confusing for learners.

Appending "-only" makes sense under the current git rm, but does
nothing to fix (1) or (2) and would break if git rm were composable
(the changes I'm suggesting). One could hypothetically give git rm
--worktree-only --staged-only, which is strange.

Thanks for the review and the patch!

[1] https://lore.kernel.org/git/20190425094600.15673-1-pclouds@gmail.com/

Adam
