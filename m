Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652607;
	b=ZcIKZWP6u6wDmgiJgfH3kxg1zfiFKhD1vVQc37USDDLAdAjbHhE7nr8yNFYhWXO371WX
	 erhz6ta4Q7NyduN99dnba0WPp4SPACkdv0G7JWB2ihx95CnYPnWWanmOP2A/0T64ddjV6
	 4VSCT5EEfD+7m7f6hrHetznRK8W1A9mnGkfQwuajgaxwqhUG6FJKDLjtdA05mPEgFd5VP
	 fu0FNc/LPpcm5w09zibuMXW2iHCv7hCGZl0tNRj5ETuLAaHYBqxggl2X/KohZDjK26ndy
	 BA86z7jjVDrz+5c+Cvy7bCg+UnIY/3mAyC8MTPtxWlYykG6FGyWnF+lJn3/XlCoUv9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8q70BlUHMmgcRz9ETKcP7gUIAuCQn41+Mkxk5AZAbrI=;
	b=qjUhycuUI1xO5Rukg4vxQHv1E32EOjL1/8LnZm0qgJ1bgHs+gBMwXMD4m9oNHMmzOOVq
	 7Kld7TPFNrYazalNahujd/WlCicGEylMMVNFkBV/Y1bKS8lOhmlx5NsnY8WTRM7NTuwyF
	 TTmlmBwJI15N6JrvN9H+/JrWhFOd07pcwRnWcvHfRMIKCwQGk1iC/NK2eFH9D2mDDii6L
	 5PmKi+d+8Vsxm1hV/BIttMV5JABB0GjUVde/9BlScHn56z83hmH8wxM8hf/AyPheFRHJl
	 qn9/i0ml+JZgIyIEM6NbfCZNumMrwG9h2S3/emffW9FhRmY/CqB5nniC89YAA3rsY5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMiI3HRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AA2606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMiI3HRu
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso5152646a12.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:43:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652606; cv=none;
        d=google.com; s=arc-20260327;
        b=iGfzjioHG5ClLzMbmgxLHZHPGC7ABK9/rlrEbN3WiUXMwGzXbGcA9FmvWqFOVvMy8k
         Ni9DbTnptgNUZV6yRCB1Iy0fJQUEZuzYAFL4w9X0TM67GAwJk4rE4PdIdthQZiUnv9Nc
         eSqqN38MKLyoSrw91RYCb1IQSgPdEAjdKXjHaEqg4aZitWk7szmIFDg9f9hlGniPihDp
         we8ZNLjcEBMtyOV/S1ywCEiB8HKCvrjSo6TWu6rzyZzrZjYcSjKjichEE1W3DrDpHY0L
         ZDw5N547fzqgUyYjCYurI/dUDeJoXwskcCA/At/JgG04KQ8RzpWayMmuT8eRhoUQwtLN
         pkQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8q70BlUHMmgcRz9ETKcP7gUIAuCQn41+Mkxk5AZAbrI=;
        fh=Dz7TzSQY+3LZlOqPA/mEy/YexJF8/Q/+EuBcFq10meU=;
        b=cLU7RReSP8sNsfV8VQLC21Jh1NmZURn+6nQhqzpbphE1r73dPiGDSLOx9fjOArdx1g
         jbE5GF+KHnCmcarTI9GBBR97zROBlbeb0V7y/AZlsG/chPxI0MlgTpauxZ/C6jsgGSy0
         oU0djC/Ro/uoiVj98nRMBQ2uPH3Ll7U5A4SmHXjGlE11igBTj3gt9zuSyu/U1K33R01J
         HwtLEXhAZ0BSEmeGfwfjzrePvGLXQ1oCm5Oa+G5T/fLOcuyW5TRbjHNaUchmFZPTF5oT
         5y5MuvZBzXvS8ltHVYCKyDH9LxiHwGB8RcH5OuAezg0vyH7wjzb/GVjpXWznRkrda6uU
         tMnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652606; x=1799257406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8q70BlUHMmgcRz9ETKcP7gUIAuCQn41+Mkxk5AZAbrI=;
        b=ZMiI3HRuSzQXBPLXwJ3mrY7Aj/LxwvcTSg+OYBYnV9kH02KN8kuw6lobFWUSFbLwjL
         1sWc7GVn8YkhGOW2P6W5wlYr7lvySUoHG9yszQVcU4cAcuzWxWZek+ZbZIh+nZGA1YOR
         eYDYnI1KBeRo3I9PV9hxDfQ/V0qv5rdU7hmBWdQFWhMh3I5M+KcVW54AIGXVB7RWvyat
         Az2tqdIzjLVUl24P1JhknOqf5dpii2JfYjY0p3ZvZKTkYO6Zl0P1KwAW3F5l7R3zSfZ1
         2tl2Y5TBiaPnl71S0XjGtNJiioYYKZlAuE+jVeniRB5OEsMM0LBrAZ9WX+noa/3RYqe+
         dYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652606; x=1799257406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8q70BlUHMmgcRz9ETKcP7gUIAuCQn41+Mkxk5AZAbrI=;
        b=YFEcg6UTEGWy/vve66h5L5/2WpV7RfF7dAZ7wzzLcCR8eu5SC9XWzRFpl/1X8yDUNH
         qn6U8kfrhUkLWp6iwuNuS4kXXr6ydFWDhz6J/Y+HrL2LSEj57vmlLZ2Yb5qqn0V4kNe+
         D6xCEAHFsQ9l24dSQnvP6B5cY50961CpUplxZXJqYr1Su1q4RGZ+yRdoo/xra+WpOLtr
         tcA9thx7SrSlNldwdxCGfgc9DXbEPF4sen1UMF7NIGQOcwom6B0yVXkkx8Nbeel+JSH5
         CTGd73JyficL+8kdaQ9T0gRihSYM0RvEY2XX/h7juRBMMeFC89Ww7xEmZzBzYvInuMKS
         V3eg==
X-Gm-Message-State: AB4q+uGS1Hba2E2zMs9T/OUgyx+AY4MiPCjWtS/b1dXW/Q64r2COnwve
	q3SKO9pr+W+oCYVm+dE6HJME3J3RuYX+ZvXmjLhkfIaJs2MB++S1HbPF0VZNYI6+gMhw0HKJSdP
	kyU3uist1O0bEnl4DeKrSnTk2KRjhyvBGhA==
X-Gm-Gg: AZFdTZdn7Uu2yNnfYwU3EE7+PVtuAoMAYOXPyM18mAisI0CdavgYLO0JMyBOsASZtwE
	78KanDY1ORbyKHZoLXJQa1WoxMln5Ti2oy4Grso6UmZiAWsAQ3WJPUSBs4q8Y+WBGZFWDMpRTor
	Toqf3XtWl6EJY1P7FoL89HQIOLv2DXpgFliZzLA38XozgRlRZ6yiG6sVvbAAfZYehlKXOsTfYln
	0gdPnbSw1rTf10bGcgyNq4Pk00RxFBJsWzEzEhSPv3QCfLkbG4g7z2Y5FcXYHPI5PyXJtfTRjTg
	QA8ToSdACOz1UfowVBVJCmEr1iy4VIjo/KPFBgzuaoGYu5geoWeeEjSU/v1XawNWnr4bECxIa/t
	TdN7dxNRyOvN+p3Lg0yX6q9B9lBcSY/wbfXYCLsFPiu5G14LQDe+eoC57W08wopskSpdEEDml0v
	LR1dnQYvw6k0Kpe/lMdPszkIusdI/SrlO2XgDX3Y3dTxNcoQsdtG8Qgg+YPXRcYIbYvghFyLISL
	WtQx2LpBod+WQ==
X-Received: by 2002:a05:6a21:4ea1:b0:41a:c775:b20 with SMTP id
 adf61e73a8af0-430dd714f67mr25041778637.44.1798652606431; Wed, 30 Dec 2026
 09:43:26 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <azJknePGPM0Bpn3s@devuan> <azRWXZFOhpATedKu@devuan>
 <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com> <azU-ps32-Jxwd8ks@devuan>
In-Reply-To: <azU-ps32-Jxwd8ks@devuan>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:43:15 -0500
X-Gm-Features: Aa3M54qAvhlQs-iqTPyjjmL4OucfWhLBeMs1tQgduLMpYzQdFYgEwSjmK7BqB98
Message-ID: <CALnO6CB4QZnM36t4xWwA+DcTg2a_ELd31k1c7Ds=uRveoxDkug@mail.gmail.com>
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
To: Alejandro Colomar <alx+git@kernel.org>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 12:35=E2=80=AFPM Alejandro Colomar <alx+git@kernel.=
org> wrote:
>
> Hi Ben,
>
> > Date: 2026-12-30 11:36:15-0500
> > From: "D. Ben Knoble" <ben.knoble@gmail.com>
> >
> > Hi Alejandro,
> >
> > On Tue, Dec 29, 2026 at 8:22=E2=80=AFPM Alejandro Colomar <alx+git@kern=
el.org> wrote:
> > >
> > > Hi!
> > >
> > > What is meant to happen when we use an explicit --onto to specify
> > > <newbase> different than <upstream>, and we specify an <upstream> tha=
t
> > > is not an ancestor of <branch>?
> > >
> > > I see it sometimes works as if it considered the merge base of
> > > <upstream> and <branch> as the actual upstream (I'd call it the oldba=
se,
> > > actually).  However, this doesn't seem to be consistent, and it
> > > sometimes doesn't behave like that.
> >
> > It looks like the upstream argument is parsed here when specified on
> > the command line:
> > https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d28237=
5/builtin/rebase.c#L1669-L1673
>
> All of the links you've shared seem to be broken.  And I cannot find
> that commit hash locally either.  I'm checking current master, which
> seems to show relevant code.

Apologies, I think my editor's link generation code made some
assumptions that might not hold in this case :)

I've pushed the local branch those links were made from and the links
should work now, though I had assumed the links would generate
relative to main since those files haven't changed on this branch.

> > There is a special case later:
> > https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d28237=
5/builtin/rebase.c#L1780-L1785
> > (when keep_base and reapply_cherry_picks are true, upstream becomes
> > onto; when fork_point is on, upstream is relevant for that computation
> > as well).
> >
> > Finally there's the keep_base special case for onto:
> > https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d28237=
5/builtin/rebase.c#L1752-L1757
> > (when true, onto becomes "upstream...branch", which *might* explain
> > the merge-base behavior you're describing?).
> >
> > The last bit about keep_base + onto is described in the manual, I think=
.
>
> The thing is, I've been experiencing what I think is a bug.  With some
> branches, if I try to rebase using the usual `git rebase target branch`,
> it works, but if I do `git rebase --onto target future branch`, where
> future is a descendant of target (and which cherry-picked some commits
> present in branch), it fails.  So, it seems to be that git-rebase(1)
> fails to calculate the merge-base correctly.  And if I instead pass the
> merge base of future and branch as the upstream, then it succeeds.  And
> the way it fails is that it tries to skip commits that are not in
> target, probably because it finds them in future and gets
> confused, and that causes conflicts.
>
> I didn't find a pattern of what needs to happen to trigger this bug.
> I only found that it sometimes works and sometimes doesn't.

Hm. So you have target (no commits from branch) and future (descended
with *some* commits cherry-picked)?

In that case, wouldn't the list of commits to rebase be those in
future..branch that "do not have an equivalent in [future]", and thus
you miss those when applying to target? Meanwhile, the merge-base of
future and branch presumably lacks those commits and thus re-applies
them to target.

(Seems like keep-base wasn't relevant here, though fork-point might be
since it's disabled when an explicit upstream is provided.)

--=20
D. Ben Knoble
