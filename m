Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100998;
	b=q2HtckHHdxTH8we28BfIWyhrccHxZCPwyAD6wfcrCAVLBI8/wkeNjKBKiUxf/cLbMqux
	 FniZS4oiiSGhHsG/KHVTbAnx8ybIJXxXyD86HQIjCvmLZahrYBPgT/knN2CpsGQ3UuET0
	 yyFsbISGePNk39/WeAvMdwSetjNOEv3C6WsRV5lN+JF3UKRsLPHWLuoPsFScnnPllGSX4
	 LfhWadKCdYGBaUxsTOjz+PqkuiwaRP3vMNZdrwTC9VqqhpctbOFPFw3sG8ztXRcpfmV/z
	 arf111pUiJffiPJ8/tUXNpKLzXqt49U0e1du5VCcrdJmVa867yDPWDj9UtEUSBDuKEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100998;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=ijer/jYXdn96Os8c7l3KHUKrcXHrZ0tIS7NLgeRRknU=;
	b=RdnGfR75qnnf+Pcp5NnDDTPGqVNkUMaxnQF7zrvbIgOtTk1QJYwnRQ4CibkKVJzkxjhE
	 UIl168iXq/eKlbZal183WEd7IE8rc0VJxrQViUOGUtJoApil9gDMC4MvLlCCRp3fLKBIy
	 uHDjVmg9NubiGfR3Hrrrau5fYjYQruT02KiU9FaX6t2mm2xKcAKS2eu9A+JRD1t66bbWE
	 2C+0KM3wgUVzvlLiBV2SWN5Oqed2+Xjmwe6+zkdv8R+V3Qb8/s+lYluWm9KObWaK9Ir16
	 rRZeVWvz4wCodtiMDGmgCc+J0E6mbfN5vgJmKavDkPfeXHSUbxiXp1gH8NnKCaUxWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alfredscholar.com;
	spf=pass smtp.mailfrom=rsend.alfredscholar.com;
	dkim=pass header.d=alfredscholar.com header.i=@alfredscholar.com header.a=rsa-sha256 header.s=resend header.b=SJBBSABo;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=fR0jFNv5;
	arc=none smtp.remote-ip=23.251.234.54
Received: from e234-54.smtp-out.ap-northeast-1.amazonses.com (e234-54.smtp-out.ap-northeast-1.amazonses.com [23.251.234.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21F1606A32C
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 04:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=alfredscholar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.alfredscholar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alfredscholar.com header.i=@alfredscholar.com header.a=rsa-sha256 header.s=resend header.b=SJBBSABo;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=fR0jFNv5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=alfredscholar.com; t=1796100996;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=cTynLwXayFj4RM3ZN71abo/FaYfRQ4nXirkBPxZxML4=;
	b=SJBBSABo6Ptz1bWkVx9Afwq1A+8PqhKsxMT4yIKOkw89UPV6pRSMUFxTaoI/2OzW
	AwxILkY/I8gSaXlx9m8hL0QFoifx4q8+XCdIxzbKCwkice6YtLR+VbVrSqON/+vWFQt
	HlI9+v148bgGhIQz8VchhNVaWq63+RXkX1F8JOcM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796100996;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=cTynLwXayFj4RM3ZN71abo/FaYfRQ4nXirkBPxZxML4=;
	b=fR0jFNv5TaaAYonCI/RSIUJ8ScwaTEoAob0J8MHpnw9HD9xh537N6r+LO7VdE/yE
	9hhbZ2HgCerxdJHHvhujKJB6Dfaz1kbAsCL6Coo3LAH5w5sJ2luZhM6b87CgDhLksU8
	TYtEUwNdUKh4N9VwHb10LngfMp5yo12NoVVLdFPY=
In-Reply-To:
 <CALnO6CAX0hNzQ5t99wTwvbrruH5XCu3mbOAM6vdy4ZLMRHWdcg@mail.gmail.com>
References:
 <CALnO6CAX0hNzQ5t99wTwvbrruH5XCu3mbOAM6vdy4ZLMRHWdcg@mail.gmail.com>
X-Mailer: git-send-email 2.55.0
From: Bhushan Gaikwad <bhushan@alfredscholar.com>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] worktree: allow sharing root files with linked
 worktrees
Message-ID: <010601a22ff63cd4-ad6646b6-c34d-414e-ad82-1338e97b7d96-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 04:56:36 +0000
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.xPZkrewUVuW98XMUGh0cBPBuvoWkxaQpnF90L6edysMNbBjldt1SqKzg3uNM7mh8rjfS9XOVFNsGmSa+6Ls1U05p6Xk3f+wjC+kjoivZGu6cqt47FRtm6f+8OXzGGuXN1XL7JhhW3r19+iFx6TmHAwh+6g8kiDuLz/p3WtnvruLIEAOkCw7zpYvoVAItQKg6:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.54

Hi Ben,

Thanks for looking at this, and for the pointer to the "Branch
Awareness" thread. That thread is the same need from another angle:
people carry local, untracked config (settings.py, .env made from
.env.example) next to tracked code. includeIf "onbranch:" solves the
ignore side, but nothing gets the file into a new worktree.

D. Ben Knoble wrote:
> On what platforms do we not support symlinks?

platform_has_symlinks() is true everywhere except the MinGW build,
where it is true only with MSYS=winsymlinks:nativestrict. Separately,
clone and init set core.symlinks=false on file systems that cannot
store links (FAT and similar). v1 handles this badly: with
worktree.sharedFile set and no symlink support, the whole "worktree
add" fails and the new worktree is removed. That alone is a good
reason to change the default.

> Why reject nested paths?

Only to keep v1 small. With nested paths, a leading directory could
be a symlink (tracked or not) and send the file outside the worktree.
That is solvable: reject ".." and absolute paths, refuse a symlinked
leading directory in the source and the destination, and create
missing leading directories. I plan to allow api/.env in v2.

> Why use absolute symlinks?

No security reason. A relative link breaks when "worktree move"
changes the relative position of the two worktrees, and an absolute
link breaks when the primary worktree moves. Git already lets users
pick with worktree.useRelativePaths, so v2 should follow that setting
instead of hard-coding absolute links.

> I wonder if instead we could just copy the paths

I agree that copy is the better default. It works on every platform,
and it lets a worktree keep its own settings. My plan for v2:

  worktree.sharedFile      multi-valued path, nested paths allowed
  worktree.sharedFileMode  "copy" (default) or "symlink"

The file is copied or linked after checkout and before the
post-checkout hook. An existing path is never overwritten.

> I am somewhat negative on making Git do this automatically

Fair. It is opt-in: nothing happens unless a user sets the key, and it
is local config, so it is never forced on anyone through the repo.
The alternative today is a post-checkout hook that every user writes
again, which has to work out where the primary worktree is and must
skip normal branch switches. If the list prefers that route, I am
happy to document a hook recipe in git-worktree(1) instead.

Before I send v2, does copy-by-default with an opt-in symlink mode
address your concerns? I would also welcome other opinions on the
config names.

Thanks,
Bhushan
