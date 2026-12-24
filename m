Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140512;
	b=VymH+kUDr4EHcFFg2uqnscz5f5HYH9tPdjnqSKrbSP37osLWPsB5p8kEPVJZU3BH/4nx
	 BzAVj2sbxkuIvmxU3++znKjWVo0dfadUZULRu3nl5S1+MLgOBzs8KnM/IdBwq7og6rUG+
	 4EAC57Ju5w7X+nkLdapLhaGdUn39XLKkI6Oon6gKV/TfPg+2cvew5sPMb+78bXNBB2gpY
	 ah6/lr3OpvxRd8C6+CD85g6yTFtoIKizKdm9dgoNW8SJ7ITqKM0/VaJLEXxKxVCou3BWT
	 vlY9Kxbxej+ZCUsRFuL0NPXy4yseHygHRTYVPO3IsLJ+sD9P148140psQgBdlMtOh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=upoYusaDzd+JaAeNMcATz1UwJODI301xlUcuDgjifbk=;
	b=gAMVrZl1hVyNSVtYrTltnsA6VY3TCvPv4fvUWpbml7JacQFllCbBl9hjpnxKHGzwGTJ3
	 I37h+IM4T/ils4zUJrfIEYPjhMpDnhGduxiR0Vu6JdsFfu/Y2/s0mQdrxx7NVij/tRfDd
	 vDCKel9CyW1EFvtvYSC3cZuTiLZ/KpFcwaQ6OEXimSpnURVxA6YYo6R1gR7McmzmlfKGs
	 BWlMZ9aNbqC0YuSXTmRb7OAUz5yhEqyI24BLYziS/M5okN4CkZvp5oCGLuy694fgWLI8U
	 frp0vpkadBV6MCV5caRveJr+sksKzM3HRsKtHz9KtaXTDeetisGBSB2Mk1A99oKe7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaspermayone.com;
	spf=pass smtp.mailfrom=singlefeather.com;
	dkim=pass header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=iqLnf7KY;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8F0606A334
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 19:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8F0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaspermayone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=singlefeather.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=iqLnf7KY
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9264e17585dso22524076d6.2
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 11:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jaspermayone.com; s=google; t=1798140511; x=1798745311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upoYusaDzd+JaAeNMcATz1UwJODI301xlUcuDgjifbk=;
        b=iqLnf7KYYwkhPNtxg1+fh9Mx4M+fH8J/G7w5alJwgON7NgAfz5oGT576V8xEdKWrzW
         jITjN4E71IrY2X9oql7HlSc4V0F3ZgaR/HJOTWx6vvSQwGeMXPBYSz/HN2blLoLNxl4h
         PNBOM0UDSjlInMwB+kkOf9tCczBMDdttgjECEQIjDA2ngX8ed4xFk6pOp1qv4At/Z7GX
         EL3VWB3UEDQWJnCdMMd6gB4/o/xR/oR5RSCnudLivgXcMgqMllMwnNdDGhy24ATfQQxl
         6b7HMo6crxwLH7YyZrWDxc4OBJ39j2ZwLoNnHqSxDciUIulwgMJFARIR+LNd/uWRbdi6
         2fKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798140511; x=1798745311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=upoYusaDzd+JaAeNMcATz1UwJODI301xlUcuDgjifbk=;
        b=sm8p/qhq0s8uMeKwbuSP+nJe0tVwwHarUQtSV7jec5IuluDZswvO1DQ3ApV9Ah13Zk
         QNjTLuhnkH7KSh/eYF+4ssjZFMsZ8txuvQhWcG5PKP94SLelStsbdPk99qNm0KGs2L4E
         SJ3pq0jeUWgYI/3Uz6D6cfic3ldkhKAeJY7gAOFgIqKrOuihRn19AvFScdE6nFE7CiLx
         oiBnG/1SY46KAtcAyPY5SRRAQKkbkcJ/gyXCNP29JyeRqgS5xziNGJ+CZasF3GBClR8l
         N0nxfkyJofbOeyTxyMn3ZjGlSHRYRTjKR/O7XbVomszLbKadnkfQMKMma4GoE9lJBB59
         tHxA==
X-Gm-Message-State: AB4q+uEJfyOa/6EsK+laEMwJTcLXSDWiu7WhVB5LNz24PrRdXUv8DlPA
	Ngiuo2NrRyDNrBT8ywn4VzZ6yDHuWPL/FwKJC1hjNfA/Tt9ny/nvGc6t6kHr7SDbirkYDOfbnfk
	WxRNUmH0z/vz7szcdrZEPAWVk8JoGubOJuxy4ZZ603cjrlmayHvBBcdRiBokh6ltcZi9HpuK3uF
	bgp3+OsL/3sUExMBNIgXX3/Y25J/vmTvfizO0pR8Z1bJudnq3lcJsxjcUK64Gl0Om0bw==
X-Gm-Gg: AZFdTZfYRKNjtVf7ecJTbuWe+274fZlyd64u4keq6312KTV3nqHE3iB4xETVfST6wpV
	jTW1Afw0x/8UagLDIFFv5V1wNgHR39TuNB3cbcQZC/3tJQiozT3OG4ZOIMoHtABAFNJMri4lpN1
	TazfCc9TilIQYb2HjTBxY2uZVuN/VeXXkw6JBQqza3O+oDGeoRvBPm9Ro2+vLOrA6wM6I51eZxn
	PvVAWS+NG9ObzcCd5+SEESoP+A7/UIoOQEESmxaYsEEJsz9TSgGiSx22Yr/3gFLptxmIdUbHqgJ
	djZg7G7jf8qclni0fQg1IYTH9dcCPZ4zafUdXgj4ZijbiRexu1msUDaRoXUVsxgTjpOfVfcNViF
	1lQW7t8flObRBNnceALh7avbqYpLW+btriktPgS1sV4NYxRV3P1GuRXzHzayGhzujqyQY7QtGx2
	LvLeq+s+2QjCANeqhR/cMzQF0+eeyxY9Sm11hb79KaC2ROtNiw/xrgCU8X6/QH8r/f9UjRju1aP
	REsyhByeHxddVHk58NU3l84V+No8P2OdsVFB8PVLuLp1472TVW3NYeIqS2qQZuZ8BcLkEf1kAmh
	Scg/uegRfzMZdMpATdenbG5D7gt5UZdD9bAF6NV/2XVwnjGoZggXpHqoozM+5l4LIIqr6BjTav2
	swfGzFavp+3iuABIHOOkDQczdfMUXGWDNjLdsdarK5babiR2ekptFHoLAdamkj4zyr2watk9NmU
	rouErYno1i3nKIQzXz/vHk/wrifSZflp6KM5Fl6s2Tmb0ZS1xkg/GFw/jZ4g0HqFtNwTtaXJUlV
	ympIpAPHB9P1PsUqFRn+DVXc9Hsvr7SZ3RpdAjCVinBoTpvRcoPw7CwGplxogPXNJfNZ5Httrd9
	tCm24uZ1
X-Received: by 2002:a05:6214:c25:b0:924:8db4:2244 with SMTP id 6a1803df08f44-9249fe7ce99mr183094716d6.44.1798140511111;
        Thu, 24 Dec 2026 11:28:31 -0800 (PST)
Received: from remus.wildebeest-stargazer.ts.net ([2606:1440:221:a602:174:e738:a95c:cdd7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm100044616d6.23.2026.12.24.11.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:28:30 -0800 (PST)
From: Jasper Mayone <me@jaspermayone.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	"D . Ben Knoble" <ben.knoble@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Tuomas Ahola <taahol@utu.fi>,
	Jasper Mayone <me@jaspermayone.com>
Subject: Re: [PATCH v13 12/13] worktree remove: let --delete-merged take --force
Date: Thu, 24 Dec 2026 14:28:27 -0500
Message-ID: <20261224192827.54384-1-me@jaspermayone.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <10831ac43b538bf0b92ddbb283c730b074928091.1798108979.git.gitgitgadget@gmail.com>
References: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com> <10831ac43b538bf0b92ddbb283c730b074928091.1798108979.git.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 24, 2026 at 10:42:58AM +0000, Harald Nordgren via GitGitGadget wrote:
> "git worktree remove --delete-merged" keeps every worktree that has
> modified or untracked files.

Thanks for picking up the dry-run point. I tested v13 merged onto
today's next, and found one case where the batch and the single-path
command disagree.

Take a merged branch checked out in a linked worktree that is in the
middle of a cherry-pick (or a revert), with no modified files:

    git worktree remove ../wt
    fatal: '../wt' is in the middle of a cherry-pick, use --force to delete it

    git worktree remove --dry-run --delete-merged origin
    Would remove worktree '.../wt'.
    Would delete branch topic (was 01a105b).

    git worktree remove --delete-merged origin
    fatal: '.../wt' is in the middle of a cherry-pick, use --force to delete it
    (exit 1)

    git worktree remove --force --delete-merged origin
    Removed worktree '.../wt'.
    Deleted branch topic (was 01a105b).

So the dry run promises a removal that the real run refuses, and the
refusal comes back as a fatal from the child instead of a "Skipping"
line. With --force the worktree goes, and the cherry-pick state with
it. That last part matches what --force does for one path, so it may
be fine, but the docs say only rebase and bisect worktrees are always
kept, which reads like the rest were thought about and left out.

I think worktree_blocks_removal() just needs the same check that
"git worktree remove <path>" makes. That check is
check_no_operation_in_progress() from my series in next, which also
covers am and the sequencer.

Two conflicts with next came up while merging, both in
builtin/worktree.c. v13 drops the check_no_operation_in_progress()
call from remove_worktree(), and worktree_has_changes() runs status
without --untracked-files=normal, which ia/worktree-remove-untracked
added so status.showUntrackedFiles=no cannot hide files from the
check. With both put back, the build has no warnings and t2403 and
t3200 pass, and a worktree with only an untracked file is skipped by
the batch too. Matthias's series [1] also touches the submodule check
that 10/13 exports, so the three might need to be ordered.

[1] https://lore.kernel.org/git/20261223153621.3834-1-matthias@urlichs.de/
