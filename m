Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829792;
	b=tPVA/VpgqXQURvYPz8JOLwJFYmRc9+NCGqhPieBAW/ukwNgtbBhxaMx96Hzo1WJZheSU
	 3PtsNjBKgKoZDUaA87ydIXTDp61/UV3Jx2mmKU4iaYm9AoLVdfvAR+GtKKnbca7Bi4yH5
	 OnBD2bz2JjE1CocyJZbTBaNyhP1Uq1T392xWwaz7DJgMFOUkfj5RoowV8n2bPVI6eH6vy
	 miZ3Bsq4gRbJ8x3ffIaBijzsw+SpkW7MVEmAdBhNkSrID/rXQxDXctQfZeR6H/fmB22Qb
	 GjKh+c4gb+ghCcGJMFdD+SEoH+l3tYCPfwjlw1L+28tA6CGIzcYeK1zJlgngBgV0tMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 X-Unsent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fbdLpYj3XSbIQwWTpC6TBBlQQHz4L2JGw3ho12jGmBA=;
	b=Zvx64+Plko9vzhMfleVAFv4vGYf7CeWlkxPCof5syJrXrT67sZIGeHzvwv2PHZ8bSf89
	 lWgf6ZKoDjrzX9hDKh2Pl9cvIhglhcvClyyGbGrlLVtyhK+vE+HqjK/zPq1vaUeMsvuXG
	 RnHODHQI32Ok+R/nB1LaUUxSzERWD3I7q39brrvvRhhV1M8P/297nSd3BTcso/Z/XduoO
	 uaIX8INxObWjmjmMconWn7df1PusrvJ+kuLGr0uWJtxapYK80aVzVbhjjci1+0iwpYHlL
	 lBiA2dh64enEeXMbMRZXf8EUPlrH+yf7xkPiViMPG2j1aQfxMkczy0PrqftrqB3TRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSkw+pc4;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85244606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 18:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85244606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSkw+pc4
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16819c856so3603443f8f.1
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 10:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829791; x=1799434591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fbdLpYj3XSbIQwWTpC6TBBlQQHz4L2JGw3ho12jGmBA=;
        b=cSkw+pc4ScordmXQ/03txzbAKQ6F7twoU2eCb4yltzGY343mCW9xYPjjn3oFpaJHN6
         AwNHkLRBj/07S7/8ZAa1ZP/2WkqKnsSONEfeCrTrIACvpOI0qxXUFSadmergCkq2SwYF
         Vv5zNCElo+8om2gKYrUGrzvaVDSnc8qteTEmowIBeQKft+0dOH/zb6dAQxHM720izvCu
         sYMBPfV8ry25b4eNhd2wilntTLRjSRMGO/cb17yjirXjPAZgRxfn2x9P6AyEV7od8LJQ
         awY8BDtbBbyYkdIgXRvfmrFzT0AeI3WkKp6k7pR+2ME42GmWtnYMeTJfBVcEyY2xuksG
         zUkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829791; x=1799434591;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fbdLpYj3XSbIQwWTpC6TBBlQQHz4L2JGw3ho12jGmBA=;
        b=ySihJdOWsOWpSG8qjcVGXVPhbfHbbc8hIXguyeqP86ekkgrsxF2nMtG/CcU4g0qyzk
         5Ck3LyZyNWZIKQsstjSZDRmKy8+YTOor400pifHh5cqWEzAYaracG/gawbhdnMFfnO6c
         FZ4gaPI/RhtBt8gd4j+Zp2XE2+/BKPn+OsneVeh1f6a39U2dkTb7LyEIn0taCQ2XF0LW
         J7pEw96r+OioYJDgjFIyHx+W4pChYJwmEUDq8GUfwNQ3UNBk0nWNyoMtADFd6Tgjyzi3
         zjRcljtPKlvz4ACRR75BQM5cYk19WgiGrktzZZPKbDq10WqeAgcuVhzIOU6iBlsZb2wj
         eyjQ==
X-Forwarded-Encrypted: i=1; AL+hErGYpEV8Bjx07qr63Ngh4JAQ+XWVBRxKF01haMnvGp7QeEqp/Updz/sA5CYkv55HVAL5EPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuJYmbFE8x0567vzswNh69liquZmQpdijD1qav7YUhUC2d49hJ
	7po7JFzu6fltzp/2mcnW2k7kSEcaBZ3z837aTuAen4AMLXxce/6Mi4zM
X-Gm-Gg: AZFdTZc1067oB6rwn6VSYXUItj+mezqZEDB1VVkbMNe065NbrEuX0io58mDnPvBbs1o
	ibyA84gSLdyY4+F1mJYF+9e4L14EiFRCKjgSo5bncq7HtOc1bh8g+cvZUGBo9b99dOkq+oqjeRh
	nz1t+KRKp/NQ7qV5bet7VB320q/7A1l4w12LnBaUPA49LArwzPXJOvEGuR98yqr+RoGMnMgGLkB
	uA+QCQTYPhapwzoIhqh0yTuV6w3bVM8hrJxcbEMk9X/CUAQkTiQJ/Z+ZA7MBIGEyOMtUoUpQFrY
	rbC5zPYaJ20BQIgB7t6JbonZNITBfpoGoTRC365zmYiIHk5OX0r1foHfeKabVX5GfKEmgVV2fKm
	ttd/vI1SdE6Uhj1Ba3jNh554ayoxYWziIWLpIpqE2vkxTcAoxLp7xVd+J8nt3KdbguoGtz9YtSc
	XB4LLdr+dAq70qUUJBy+V3UnACkwT1sBmCkTIgWmQ5K4toc+ZrWqoApCoNsJkTyX4u+D4mWPfgy
	Ee8LS8R30No9fDK+2L3PmVkrJmohARaxNJOa0fAmND/SkXVXQxEKGuUwMnAGe7xdyA8NeyDTWCx
	C29JXyZhQ/E3MmVwP383Vji6ofwmNfEVBlVsV+tGwpeCFelCoV23YLfzwVDk6fuDNdsNQr1zJwz
	K4MLbrlrechniauubMFoAOShcKzpHRM3X8nEWdnh6RJM=
X-Received: by 2002:a05:6000:2109:b0:4f1:490f:d653 with SMTP id ffacd0b85a97d-4f1490fd7a1mr38511491f8f.12.1798829790789;
        Fri, 01 Jan 2027 10:56:30 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm54917802f8f.2.2027.01.01.10.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:56:30 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Balu via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Cc: Balu Kodeboyina <kbalaanajaneyashivakumar@gmail.com>,
	Balu <balu.kodeboyina@gmail.com>
Subject: Re: [PATCH] branch: allow renaming a misnamed branch with -m
Date: Fri,  1 Jan 2027 18:56:19 +0000
Message-ID: <20270101185619.1537094-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <pull.2404.git.1798813577728.gitgitgadget@gmail.com>
References: <pull.2404.git.1798813577728.gitgitgadget@gmail.com>
X-Unsent: 1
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

Balu Kodeboyina wrote:
> `copy_or_rename_branch()` already has a `recovery` path intended to
> allow renaming a misnamed branch away, which works for names like
> `HEAD` or `-dash` that fail branch-name checks but still pass
> `check_refname_format()`. However, branches whose names fail
> `check_refname_format()` itself (such as `broken...ref`) still fail:

"git branch" has rejected names like "broken...ref" since 03feddd6e
(git-check-ref-format: reject funny ref names., 2005-10-13), and
"git update-ref" since a2f9fe92e (lock_any_ref_for_update(): do not
accept malformatted refs., 2007-01-29). "git branch -D" can already
remove such refs.

Is there a practical scenario where renaming a badly named branch
matters? If so, it would be good to have it in the commit message.

If renaming such bad branches is worth supporting, "git refs rename"
should also support it for other refs.

The only current way I've found to create a badly named ref is
"git symbolic-ref", which checks the name of the target but not that of
the symref itself. Even worse, it doesn't then allow deleting it:

  $ git symbolic-ref refs/heads/broken...ref refs/heads/main
  $ git symbolic-ref -d refs/heads/broken...ref
  fatal: No such ref: refs/heads/broken...ref

This patch wouldn't help with that, because "git branch -m" deliberately
refuses to rename symbolic refs, per fa58186c9 (git branch -m: forbid
renaming of a symref, 2008-10-29). So rejecting bad names in "git
symbolic-ref", but allowing them with -d, might be a more useful fix.

Regards,
Andy
