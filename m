Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798209198;
	b=PyhUCe8FYwNLrsIk0+QS1ZJ0IAO5vw77fzBvuUJ3uTgTSIWupjejKQeHiS7e9lSlViI0
	 dRYYWTZholRbkjXtz3hzQcwfQyCZevhgtLyckfy1afX2UqxqTZHZDV0jIXylDGyktpIEI
	 wEptlzpBbzAsAE0T1Qwfk+8mzHgfXRf44yIsMCIENq6jjXXppWownzZmte3sWO2eG+GRa
	 ECqI9gQt5W7sSS/WuV50P0sxfv88i3CVvq6NTV9UyDNA+DJNAlFS2Q/6tf0kTc1iTTM4w
	 MonsUYcvj1fqQYgvnl2aKzacD3i1oB9hPR4/lL4sC43FiyjwN26Rh7QSlfcCBhWvPtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9y7Hj/zI36tQ5oyjDeP0eRo39RhViArXNsG0L1/emJQ=;
	b=gI7nDIRQ2dq4RCq6Q3saICsziAgFrLqB/RGYQ7YtHPxyHD7vH7w0J4K113EOmE2y8mey
	 P1QJmVE8ZFhQvukGaENr8IVua/QIcFCxpG/9hVauM6s1Jb8lZvZbvNCGriF+JMN/n2NLd
	 9Pm8mPwcnb6dMpkOepOYhX4VYPasEMc6SY7XL1Crj1OOJ0eOGV/HC54l9utbUBUiXVlai
	 9ARxuRo5XJ3TL42iZu0tCXX2KXbyMM1jnTEeYOqq9z6Ukzri//vMH0ry22Q4vZvQ1QcPf
	 pZitcPhvb4KbIDI2yYl+my1Iuq5xNbKLlVtzHHEGgMFXhSfdA49r2sgmu+1j3X2DP6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hGK/lLKw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765D8606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGK/lLKw
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681fe3918beso2926023d50.3
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:33:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798209197; cv=none;
        d=google.com; s=arc-20260327;
        b=pFYvGXXmBQSclVYJ8+3Kll00k57x2I5hl/PAEtJwO0DMTDIV/gjLhQiea0jaGKgdHw
         i9W2Ngc0MIeHuW016f2clNXrBx8E4G8+rfVc44fBR13skCghoth0gInrxrEvObETkKOj
         dLCTbPjkm1JyLrNLC28CvodmrGnueFR3uBAfuOqIKyl+1d/mpAu89HTXaX5fS9O+ZEJW
         /gQxKLTt75iUOD1oHDvQM4eOb57pANXhtqEvnLJD7cCv+b2jcFkjZinWNpdERIepw76O
         koTX2EPe25psJVLu8QFTRtV+LazWXKzFUMzxZHoioGYKgPPsZLVyTl26EfXrklbTww12
         XHOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9y7Hj/zI36tQ5oyjDeP0eRo39RhViArXNsG0L1/emJQ=;
        fh=dPk1IFNABMOQ8kw5xU5wlQ02GTI+5kSUa+mcp6oM4gE=;
        b=p309bKDyRrpvDAUzM8W6cv9bFWWUnJW7rIVj/4tgMiRWCQ+JeXumTU0vNdHyy/Mu2l
         MG9j2P/7KMRXysDz7BihT1kQkf4c6KvHp4BNQJ/IYU9iWoheiXWy/1WH1tXPe/w02PCP
         sfxmvSPv/0pfXVosbJ70KDBosomXeokHoHkPMVr4ofWr1smCZhy26NNhWCc2zWBMZw3F
         oJ7gAK6lYuemQ3Mn2qaBVq2I/CI7Rx+wbc/1pQlwuB46z162bcR3XOaiZu062JP1rP0e
         /1xIznKT+MWRMOoXztBtGswfPAM10blFKuzZT5qGCbGDkUj+jRGNxtZdKTdzHMfRdxKa
         x5UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209197; x=1798813997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9y7Hj/zI36tQ5oyjDeP0eRo39RhViArXNsG0L1/emJQ=;
        b=hGK/lLKwH98bMt0ZrHw00DQkZOVwuHH4m77q+EoHMToSSFsG21us7NhrDe3zkZblJS
         /S0zHB0V1FY+cHQp+PXhunrK7nrTChsIN7nMsVp8v1t821/mJyr1E9Z+LniYJnV7KE6o
         JxocHFOGFPTMdi6RBBlUdnfJ8GcWHGLDvdBZd2VXgHQ6DFUSS7D3H0SW2qEtCe6S4KsA
         TINkCyipf657xPvpYvGS6cjRtV5/c731O02ZIPCB4M4+rqo18CzJVxC99D79v8rqh3C1
         0F8rOpAczLm34mhJKlQ/5y932sI84kLeR68iRj4yXZuBqC5Z4z9y0mRSUAAxusa+XMqW
         Pnag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209197; x=1798813997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9y7Hj/zI36tQ5oyjDeP0eRo39RhViArXNsG0L1/emJQ=;
        b=kny7VQUwnKVvLRCrARyiMN0scY1APWX7acoNTJd6qIGXA2KysY5vdl8T9diAs6rog3
         ATgCrEvdsqRb1aBqMpCNUiRZyX5FkZ2adzE3k+DPjgm2eR4YOtLy87G7EQ+NYzUkfVsJ
         0iJitxiKRbBkQTzT67eFbqws9Bgqok0olziK9hzWmmoEjL1aLJBBEfsTeQSu6cTEDDSO
         vYtbjt2wGtevrOyq8HVQpieNBxpA5SaJMLc571R+h/6UKNgD+Py2Trv3HG9W36Z1mFsP
         jmuMtAWzxEzSBAdvVgE8WYHQmSPBgKiwEUhviUvf2sOtIFm3o+SKLhMmgoxsLtLXDi01
         JWQA==
X-Gm-Message-State: AB4q+uHPu8ywe5QV+ED8AV/990hYYwrP/E4Ba8XT/Sgg0/Gwb2myFxKN
	dR3lbPUn+6E3TZafeDgwZSKtkHLbWVKzDAJeUw3J3sWU42HBvZHuAQ8qSJZjfIAlURZu1I3rYw3
	2XJujavQHlT8E+NHP11CwAMzHQhfaXNm//tRu
X-Gm-Gg: AZFdTZcnksvdf89LruxKN56ttFf1gpX6MzQg2HzkiWY39JcfrG4wvf+LM3ht1+BFUAV
	t3A1f/fMVx7CfW/bKWtIHP2WWEX1hPJQtkw22NBZMFNsn36BOHDo524Y2NDMkmjDBriDOXILquS
	nNTwfnntYfJ+0FWcvfSuxs9KThb15fID9ZpIz/oj8V9MoqCDEXQYempoqYWWiAhqP5tn5ISOQcs
	W+vxU1As5VFB1EaAoxIn3UhaXg6nYksD2qMSf9CZ7NLu75GLyKvJu3NUBrBGBkCTPyrXQUqw/Ch
	EMfTJIg4I3oguzsE1RxTjTYwnKxTAe1Ch8Rxu6I0UPLoT0pvfosKOE73N0idNTFO5j2xBuBQWmt
	1XlUpD2Nk0Xh9iswEsRLtESb9BnOxIe4va/jRRmWWfp59QrLl8YV+VeXhFsGN98u+/ZG5qam8Fk
	aDXQwFmcvQ0hLoVv1LfRWI/ohaa1LeZRimHrXc13dGTv+L6kDrSs9/BsqlNYmMi6U9nn/EyjqkV
	BkhsOA5C6ll2tBEvC2VTFqZL9AiYEC85JJ/vT2tT18y
X-Received: by 2002:a53:ac86:0:b0:680:b691:465f with SMTP id
 956f58d0204a3-6820ebb79f0mr4014053d50.96.1798209197457; Fri, 25 Dec 2026
 06:33:17 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFpMFfB-E4eD8pOqp_-eiYqQX7G0zzZSDKHYWRKnFby+hxak-A@mail.gmail.com>
In-Reply-To: <CAFpMFfB-E4eD8pOqp_-eiYqQX7G0zzZSDKHYWRKnFby+hxak-A@mail.gmail.com>
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Date: Fri, 25 Dec 2026 15:33:05 +0100
X-Gm-Features: Aa3M54qivJ1q1Ai5Pna0cGL0k2LQdF2EEG_NgcXs5b3wGsoNtPRJMILy5Rf85Rs
Message-ID: <CAFpMFfB+4o6-waWaBVBF35JY0yPQN5+aDT9+icUqV-XS5pxzPA@mail.gmail.com>
Subject: Re: [Outreachy] Blog: Reduce Git's global state to enable libification
To: git@vger.kernel.org
Cc: Usman Akinyemi <usmanakinyemi202@gmail.com>, 
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello everyone,

My week 2 blog post is up [1]. It is about removing the_repository
from blame.c, getting my merge request and its pipeline working on
GitLab, and learning to write clearer commit messages.

Any feedback is welcome.

Thank you.

[1]: https://okhuomonajayi.hashnode.dev/week-2-at-outreachy-blame-c-and-a-l=
ot-of-gitlab

On Wed, Dec 16, 2026 at 5:37=E2=80=AFPM Okhuomon Ajayi
<okhuomonajayi54@gmail.com> wrote:
>
> Hello everyone,
>
> I am one of the new Outreachy interns for the December 2026 round,
> working on the project "Reduce Git's global state to enable
> libification," mentored by Christian, Kaartic and Usman.
>
> I have set up my blog [1], where I will post my weekly updates,
> progress and challenges throughout the internship.
>
> My first post [2] is about my first week: getting set up and meeting
> the community. I will reply to this thread each week as I publish new
> posts, and any feedback is welcome.
>
> Thank you.
>
> [1]: https://okhuomonajayi.hashnode.dev/
> [2]: https://okhuomonajayi.hashnode.dev/my-first-week-at-outreachy
