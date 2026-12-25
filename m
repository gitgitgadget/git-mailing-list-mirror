Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195634;
	b=Sl3Pa5Y+PV7JJZ7m/miFT1alFKZx1u0qdxPiSTdYD6j8UG5LaPK4kNbzgT21nKXSbtBf
	 vOwgfkFhscfdIs8zHjXqL8NGGCa0k9/Oyki3LnSW6bjgMjZkvS2iTjJoUCaD6qMZWW29M
	 oiYFPJKjoErGGXbpjo8iSTTBWB+JUbik+fZNQOz5JqIJgIC+LmCvNgq8tl2sJxceuBcwd
	 dppm5sH5tv51ceuAgCFywdQko8FFDJ7Ln+h2adtF0WxVA3mbeQVWwBGVMmMeE6fAzWzCM
	 14en5yWxG8z06N72yXNzBGUOaby/cFr2NEDqtSWn+9r1nLCy0b7jtW8Gay7dlL5TiDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=uJH2ZPAjc54OpWo3yjjwzxYNf0u1Q6P/2JY2w8OuOhQ=;
	b=FXC7pYXZLwYxKZ4SrsFmQpWchbrRgXopiHrtS11tgPgr4uRiIyqNMsgKOauxQnZ5XzWS
	 RChs8RAshhw54fZK/XWn7puaWxAV77x9HFNPOzJZPZxWsPpyN4o0/YcyxFcPCSrIAOD5Y
	 CCcLVeED6gnUNDW5S1yVXpVDVmavV0chgxPauVzT7WdVtc+h/TjukOopob2KhcGtAnW7q
	 nzhQnth8uS9DFQhEk2T9G1EeOiKpyxh1EgxDL2Owb1hBJ8lDD84m8SGEL9BNyvDlq3Jwl
	 YEuU+HlfiKWMKMto1lXyxd4B5y819sH2xZwXoyCJp0RJOKsp1QyGBxQvmRun5YNzNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gdg4jj3G;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBC5606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 10:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gdg4jj3G
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso3884661a12.2
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195632; x=1798800432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJH2ZPAjc54OpWo3yjjwzxYNf0u1Q6P/2JY2w8OuOhQ=;
        b=Gdg4jj3Gy1Q0wnBrS0xBWZmMg6cbnBZK7rtjjv4FdTpC+Klh5mxJWEKH80ybiUAzmB
         BEZl6sNe5jaUvwghGYIBrhayLOx/Fl86ztsmwP7VASmIM8x4QiqcRK4GIUqPAlh03wql
         2u7hIEkMwJ8zdVwCbYutcRy3qFrJrgAPqQeu0ONEJtVdEUKxQa/gXtx5B5NggktSL89G
         Xn4cZ018j+2qYxTct55L506nqOgSVYi4xSyUEy33fA07h3aCM99pCfmWESaSshQ8Wvsu
         S0YfQOgMMZUwZGFzspqP0J1uc1NaqknPirnod5LciMKNWudkNl9+d0ebAyj/MtVGQHhI
         pfUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195632; x=1798800432;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJH2ZPAjc54OpWo3yjjwzxYNf0u1Q6P/2JY2w8OuOhQ=;
        b=hQQoy7idAwUQp6HieyTgMbtJFc6iTGE72OLkCwp4DQMxRy/MqEiQo+caynmGJ5MjZy
         b9TRDQOVmIsnYaooeh0j53dNdnlv1gWirMyt5Se5hdfHVMc+LxSeQ5ITTVLw+hhIs+xs
         dnIULe7/wKr5I3mXi0YrfbsLR8ujwXsh+2A/E2CJBmxI8eiafJltji0Q2PpOqiAWwyq3
         BhoT2NnJ5uRJ+TYK5WvkmTHnnBdReeO7UnSJDnTZhU9u5wSHLue2D4YgWIgbgxsz+PZi
         pbU3O9JzqJ6+L9i87QM5od7ekOtrpFMPorxH9PB+5m/qCBEa+M1rz7Dm7yHemB/zbw2Y
         6GPA==
X-Gm-Message-State: AB4q+uHQzFhKwSoKf8l8R7oSYG4H57yyZdL69ymLvfojk+10uFf2AoVH
	8cuxlw/3nvJtI6pEVTvrPBeP6NifaRa/o6MJiOYNC10l7EOOOoDw5mGw
X-Gm-Gg: AZFdTZdVX0Q/p+o0vGaiSN1Qnjjv6SbuJ/0EgE3o5yGf8boz7XDKzcovle6MuqA2oG/
	gexDuf1U6IZUmO73OrD+SoEyaQTGjFH4BOX939vyPZr7Adb39Pl/AVuaZr5aRzbaPnKrLCygl65
	xnf3ODb7b7+bbf8hWK3tbdvukBGXL/rVLek+5waiNKWXZV6wkuQcxoDszL4Lb4IeZfSrQzfie2O
	PCqIJhmlIJhQjgC3JkbKI+gSE0Su0RKXCiRajewYXP5CSyAih8FfEc3aWEhbEA4AtGmgVnu0IJu
	r13Djk9s5PLSqBDOf11qj+upppb8cidY4ffHzDqqvzzMQP/QFx5FLv0FT2R+MjmJBMGAj1LP9SZ
	XkVafIRPNqHZURiGgAXs0C5JVLn9wFbn7rXo7KfD3i6vgP8/DnaQbfMnlbE6b0t8QwpokNkwC/t
	onvP2xyhYMxHQq6TNOZEf1Jhs8QisZ1VHZZcObVAd1V7Ox70FMS52vwPl4ArIaRY8ZeSDUcTuIw
	KeojP2oPH6VIppl7W/IJtJtVLHukvJQyfy7rX0qT5fJMRuvEnCk+nRgr7l1bWmxOo/TiAdurG1d
	CrLKOvpWrTdDloGyltKpI4gAAgOyQUU35iDDc4unB/GcrEYC/KKqRhy/NNQdD8A6l7lvbH3zYgI
	wSE7O46os17vNv74EoUdW6XU=
X-Received: by 2002:a05:6402:3643:b0:6d3:29dc:79e8 with SMTP id 4fb4d7f45d1cf-6d329dc7b34mr5752715a12.41.1798195632260;
        Fri, 25 Dec 2026 02:47:12 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm3163262a12.13.2026.12.25.02.47.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:47:11 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Jasper Mayone <me@jaspermayone.com>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v13 12/13] worktree remove: let --delete-merged take --force
Date: Fri, 25 Dec 2026 11:47:09 +0100
Message-ID: <20261225104709.33258-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <20261224192827.54384-1-me@jaspermayone.com>
References: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com> <10831ac43b538bf0b92ddbb283c730b074928091.1798108979.git.gitgitgadget@gmail.com> <20261224192827.54384-1-me@jaspermayone.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jasper Mayone <me@jaspermayone.com> writes:

> Take a merged branch checked out in a linked worktree that is in the
> middle of a cherry-pick (or a revert), with no modified files:
>
>     git worktree remove ../wt
>     fatal: '../wt' is in the middle of a cherry-pick, use --force to delete it
>
>     git worktree remove --dry-run --delete-merged origin
>     Would remove worktree '.../wt'.
>     Would delete branch topic (was 01a105b).
>
>     git worktree remove --delete-merged origin
>     fatal: '.../wt' is in the middle of a cherry-pick, use --force to delete it
>     (exit 1)
>
>     git worktree remove --force --delete-merged origin
>     Removed worktree '.../wt'.
>     Deleted branch topic (was 01a105b).
>
> So the dry run promises a removal that the real run refuses, and the
> refusal comes back as a fatal from the child instead of a "Skipping"
> line. With --force the worktree goes, and the cherry-pick state with
> it. That last part matches what --force does for one path, so it may
> be fine, but the docs say only rebase and bisect worktrees are always
> kept, which reads like the rest were thought about and left out.
>
> I think worktree_blocks_removal() just needs the same check that
> "git worktree remove <path>" makes. That check is
> check_no_operation_in_progress() from my series in next, which also
> covers am and the sequencer.

Good point, I can fix that. worktree_blocks_removal() can make the same
check, so that the dry run and the real run both report the worktree as
skipped:

    Skipping 'topic' (worktree '.../wt' is in the middle of a cherry-pick)

--force then removes it, as it does for one path. The docs can name am,
cherry-pick and revert next to the other worktrees that --force covers.
A worktree in the middle of a rebase or bisect is still always kept.

> Two conflicts with next came up while merging, both in
> builtin/worktree.c. v13 drops the check_no_operation_in_progress()
> call from remove_worktree(), and worktree_has_changes() runs status
> without --untracked-files=normal, which ia/worktree-remove-untracked
> added so status.showUntrackedFiles=no cannot hide files from the
> check. With both put back, the build has no warnings and t2403 and
> t3200 pass, and a worktree with only an untracked file is skipped by
> the batch too. Matthias's series [1] also touches the submodule check
> that 10/13 exports, so the three might need to be ordered.

Both topics are in master now, so I can rebase onto it and keep the
call and the flag. Matthias's series is at its first round, so whichever
of the two lands later can be rebased on the other.
