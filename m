Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797968646;
	b=jQPXCIzuOXIrzKGopfIsYwPXriobY0PAgc49tO/RqlKW6Vk9gAtb39UrCi5KUvpZM/hZ
	 ir59n8bHPhJifaep0mFuCwY20l0ect3ChWFdzggiMuLdmwG8Xou5G/TYrJ1sT4yyfSsRF
	 jQ2gw5OVYmQaV+SvBYoBSvTBnM2BJrWCTMbsaFl4wrCARPeglk4Xzwk5+D2B84zzbraSG
	 0Ci2Cn9dReLDgbhywUwdDTJ099HFXxEId5Juncey13vJiRYXZtt9o9Sqs2gCrJm3B3jZi
	 wEKl2GM5BeoLHliu5clfrVRbQ48YLb+gV966hnry8XzAyA3kEAiF2FXz7ebHh1HeM/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=F06dtOqBFWG1RRXlyWSqyQ5qsBBpIIhEWTlm8Bz6xhY=;
	b=4YMNad+yj/pIcAzMKc6HMS6lWOQjf0Ap95yQPxY26Txys+1ZQHHj0y8PXLJw3PFv/QUf
	 MudEF25WF3tX8dhItJgem9od97gJrXusUVyrfwA85ayzpHhbe4o8z86zPgMYCYynpiBU8
	 8MeGDK/CmOyS+AzHmpaG/c11V+uYliDr7Fs19nZUa0u9bhs8uZVb7sFwD7sXyQqEgZ51r
	 EoGaPQZnLfHEJwcQWR5UU+QY9xcDelGsAxM5MI+h/DYCVaG5U71KQ5aGGeREZ6mVkoHHG
	 uBbCb9mD0EZZpssDuW5LfY2EPcRDK5RA9sMAUm67WwBTD6gbYC6gpp61dOqbLdSmzOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHWPLYZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E89606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 19:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHWPLYZj
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68215b119ddso690064d50.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 11:44:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797968645; cv=none;
        d=google.com; s=arc-20260327;
        b=bbo2sc1xuyEfGHM9yYYaqZExg/WUxGeairQjM8++OZxD7AFpllLnX68Se0GBnqcWQa
         Mx/ptaSQmH78rNSoc+2NO3D5Scm+z7wacV7yhrd2k085fijEV+IdnlMsYouJQWzar4x5
         oTKPcBoVgxdTusWi64H6mVeuFcMcMJAsZqoCkGi8eS7RcY4ZnExpKMmxlleSmqCjAFe5
         DB/a5t/KfCw3gBDUq0Z+7S9pvKEc6RcbPwyhrcer6auqjKs86xmcN1VAhqDtghJbDajz
         3VqhsMgO3lQb3AOgwUopVAYIUD+mUhGu7rtkVuWBeKDalg8FZvlkvjq5cXnaJp4E4zOa
         tKIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F06dtOqBFWG1RRXlyWSqyQ5qsBBpIIhEWTlm8Bz6xhY=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=I6E82+3v/M4mRe2Tvkrm8tXAKrKQdf0sR1mh+lUedpnOOgFI78y3EgZMC4nxxM8rfg
         61Sj2PQzeAGF5JPrcr1TM2DRVxFX7q1AsJ1A2dzEPsY+CII82s6FmV7n3u7ErTB8XiyK
         ThzJMuNvZt82/WtUcXW6pYFWo6Eq7CGx4O6R073M5BJCHBIYiTFhiLOKhyFIhc/nF9Mw
         6v5ExQmwK29j906qR2mQOdAVbkKO53PBTwand40R1N7lk/+2vlSpjezkH0iwvo64ActJ
         o4oZQL+HhwQBO27ddpGj5DpKcxZRgpTayQEPnIYwE+6KUkhrjNRZX3yShU4gWGbi6CVc
         BFoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797968645; x=1798573445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F06dtOqBFWG1RRXlyWSqyQ5qsBBpIIhEWTlm8Bz6xhY=;
        b=rHWPLYZjfKA0RisKqYYOd9Ti32DVCyAJvnYV/U3cW2pajVfn6hBFxzrYYRlOhEY8Yr
         Qd/Y6N2nUkWcBNt+agXUuD0hARzyd7LmqDzaRCyZW3KDnoXW74AxRFus1iF/DkW1jIBG
         n0xIdI707ZuiFNSUw0WxS0v2GrkJeD4qsvxwL643GRtP7+Ei9lLajAq84lBqxhD7nWLj
         fOuhFjDAim4STeDkFsJCIYYYknYIqBMxmT3sdsmN7gohMGy5MlXNBz9f7EW/TBwi5X4q
         01l1f2l4aXzQ25hThZqeJ67mi+swcnNNg4Lr6pOF2/ZnStQL8maozwoz59bUIqYJQRGF
         Wt2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968645; x=1798573445;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F06dtOqBFWG1RRXlyWSqyQ5qsBBpIIhEWTlm8Bz6xhY=;
        b=oOgwBER4RccI9WcaDF1udgGtKB3o6ZdlRvE+DYnkW5DyL1Pj5Is6Vmbiqrqd6D3a64
         oe1ubZS9kCUPFzGKpS8Vp2+B7sNukqBxI0jpwn/125+dsajTLt0iFhZZtNuACRLAjRHT
         XgEtWYgYZGd8/KRHRyCvthhX3k7Vkljg68dL8tT6GNci5PMHTOfFsd+qPyGC5VETX6PU
         I4bHyD68jlp0xYawxsYt0M+9OyxvVkS1mmM1u9O5kUd4ETvQG++PP1qkiEIFoEUajyTq
         2JL6L4BcyjQL3nm67dudJ9b3/GFGmKQkgQbSpLHUi7eDEW0cDXxQ/XSdAQ25B1yD4FGL
         +KZQ==
X-Gm-Message-State: AB4q+uHfC1G65f43MWot+USJiRPvCX5wRWCIXzzM6CSMNzv4K6kK2Avv
	wdHMZtfwHB76As3oN7xzzM9EUH+qE4IjFC1GnFLk2PZ78LyiaPZctZ8p7QIQh1DDxV9FDzdWeh9
	MhXL6DSuq3CUMY7TalUtjQhXmb8xneNkuLS3rmC8=
X-Gm-Gg: AZFdTZcQjFEUM1uQSuXaO2h21bnVgfSaBwjJsyRBQ4tC0hS65XcE90cgMKdq2Ug47pG
	9yt5NKGYadzUchTiev0yBPlOx/8WG6wvZO7LvyN9/mvoBNYzm5SniivNyNTh/3VFaJIB6yRumd7
	hOCXvkzNGplJfIFQNFfXSwciQOQzIGshaj3roa97I/GLhGYCBJROa6DPA2wfasPVyHt0G/fEIJ8
	N9ssYJkxCZ953D82rfEBhFzMyqj9k91cWJaJp5Yu/D/rHXKbaTELniks9KN02I+CviEfOra4FAJ
	7dEDnrB4TpHNp0nOsxDAM93Z75awsOfQdgh7ovGPx93SVxkdnNhEFaWi2zz8X4I1SaZiiC/ouY7
	fTSLEGPuGZhLgv2Wem3OS+MolOPzkB3GemuEjRhF3PBU6g2wXhcrMTQPeNIU=
X-Received: by 2002:a05:690e:11cb:b0:682:1330:2eec with SMTP id
 956f58d0204a3-68213304afcmr1063718d50.46.1797968644921; Tue, 22 Dec 2026
 11:44:04 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJViUnFZV9k+ug7t9SjUU5hOZwKJHVYMq9h8PAj0oG5+HbaqpA@mail.gmail.com>
In-Reply-To: <CAJViUnFZV9k+ug7t9SjUU5hOZwKJHVYMq9h8PAj0oG5+HbaqpA@mail.gmail.com>
From: Rezanur Rahman Tomal <tomal5085@gmail.com>
Date: Wed, 23 Dec 2026 01:43:53 +0600
X-Gm-Features: Aa3M54oqn4ycQsCEabkFKuLU3V37dGXgMyaCfxgsrf92C_0m78LEEyZlHwjQ6Iw
Message-ID: <CAJViUnE8Z8CwXX16aiNgOnCLsb9ZUccpFqpZFe5WTDw8pA59mg@mail.gmail.com>
Subject: Re: Question about reflogs for dangling symbolic-reference updates
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I did some further investigation into the zero-OID approach.

I found that both the files and reftable backends appear to accept and
store zero-OID reflog entries. However, the normal reflog walking
implementation skips entries whose new OID does not resolve to a
commit, meaning such entries would not appear in `git reflog show` or
`git log -g`.

This made me wonder about the practical value of recording these entries.

Would preserving these updates still be useful for reflog history or
other consumers, or is the current behavior intentional because
dangling symbolic-reference updates do not have a meaningful object ID
to record?

I would appreciate your thoughts before considering an implementation.

Thanks again for your time.

Best regards,
Tomal

On Sun, Dec 13, 2026 at 6:49=E2=80=AFPM Rezanur Rahman Tomal
<tomal5085@gmail.com> wrote:
>
> Hi,
>
> While studying Git's reference transaction implementation I noticed
> TODO comments in both refs/files-backend.c and refs/reftable-backend.c
> concerning reflogs for dangling symbolic-reference updates.
>
> The comments mention that Git currently skips creating reflogs for
> these updates and suggest that it would be nice to record them as
> zero-OID updates instead.
>
> I traced these TODOs to commit
> 644daf7785d6f2fa74330fc246d2bd4d3f8bbab2 ("refs: add support for
> transactional symref updates"). Its commit message notes that not
> recording a new reflog entry for dangling symref updates was unchanged
> by that commit.
>
> I also looked at the existing tests. For example t/t1410-reflog.sh
> contains the test "reflog for symref with unborn target can be
> listed". It exercises the transactional symbolic-reference update path
> but does not explicitly check whether a new reflog entry is created
> for the dangling target.
>
> I wanted to ask whether recording a reflog entry with a zero new OID
> for such updates would be a desirable improvement, or whether there
> are semantic or compatibility reasons for the current behavior.
>
> If this enhancement is worth pursuing, are there particular semantics
> or test cases that should be considered?
>
> I am not reporting a behavioral bug. I am trying to understand whether
> this would be a worthwhile improvement before preparing a patch.
>
> Thank you for your time.
>
> Best regards,
> Tomal
