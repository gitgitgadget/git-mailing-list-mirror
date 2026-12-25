Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798162159;
	b=bxp1iifNUXvjrz89FpiaV2RtxI1yGZ5yfcKvH9nKlR46jf8a5/PfHxJXnYJh/OdtzB/C
	 9EOv24LDv9vwukE0mhjJsDlwJXUvO3Gdu1ijzgVEOENLiAg7ACHh60NoztEdPeCtqtjZN
	 fDJKCfJzQNnO9vdNzk5J+OR6IVleaY2dVOZshoDVbtzOY5B/zgJfQuFP66ZVqVdqIqBwP
	 1oHc5xD/LC0iwi4/9ftY76Ws88KMRFZajuB3fTkoxAj6mTopXLZtw0R+hH341ZumHXapi
	 3XsYmJ35hT4d7qHwgM0QZZGlZfS1HVwrdH0kVzaZePSxLrW3KoUcCBWnPnMboGL25vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dwggIZrbga7csbTyD6ydu8uSxQa80YebbY8KqUGML18=;
	b=FTbtlwjaHygZ4UKlnhvGFqGWqT9L7z40HnNZRtJcjftnZ+LCJzpEi/vMgKJ23bg7qCcU
	 ZOkZl3LQr0jne6EQix1WTaWIijnKpL2t8dBJBU94LXaSEylsiK3Wr9XZw5tvmg8emfVy8
	 CYXZ5TzVhohg93IqxJX+G+gX9ujQe7YIC2XTrd3VykSvQu+7HRwkFROm4dwjuBTnKXPYW
	 TdP+ePgagmCh6z+jdALo54UUUiwHsOxV6tKupTR19uo/4mKIFyqnUH3cuE46UQKlcpJ/f
	 doBeuhEMtm9N3e2a2FtVU30sM5+RFPmh1do+iA1EmcwgYTzRaJ/BVrbf2Uk8Z3hHb3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAOhHYUg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738EF606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 01:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAOhHYUg
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c530a7692bcso381060366b.2
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 17:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798162158; cv=none;
        d=google.com; s=arc-20260327;
        b=D+bMOhfexNUxKi8P+5OM58oY4uPvXW5F7jkHqPFGG2Br8ITTjYTzUEVECcRIsNOTki
         O6UcBE/j6v1VL7v+XDOgdSFAeaT5HdBygiRUrDMqKswoHKJVvf345BLRe8kRbTSRAhPL
         Y9Qwl4qtrKPd9CjBUQ53SLq9D/r4pq7EpbXSQIBr9XVV+Ad12qPVnp55fK5ZwMWWrdby
         xEduE4+KkyqCVu/CYzYpsBWM9iXGNPQp5ZondVAx1sM2dK8RvDSo3+pCdvc+Afw82mqM
         jMv6K5GwaUL4OaLmJLnwa1ffGYueWkicrBWdvuoWXipcm3G/sHO0Ywlt+yYnDzaOdV3U
         o2jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dwggIZrbga7csbTyD6ydu8uSxQa80YebbY8KqUGML18=;
        fh=R9V4IS+v4KnPURmcxeVAwyNyLzsoLBeskKm2DWrQFIo=;
        b=NmKcYOutSRjiumoM3mIz7kb7qIerbhrLjbm28T4hnjtRn4OVREkSL8gDl9cUHr9iX0
         vDQXnZJBK+qcPTmH0edgWqKbsAs2VDbXMoTnap642J77JShwwqeG7P0chnZgjwndVoMM
         SVAz7YjJhoUXsJRJvFW216xaGBOM4MoTYfSUUJHL7GvqrGNMz847/gHwp/jkuMDWCnbr
         y5UkENCBSoNjQH8y381QUQmFmnhgfLHOj/X/KPKoKbBr1zSpdnPTUmrcZBTmpWOc9cb3
         m5IqNPN8nca9zjLHiKLX7KKoZ7y/Efn1dm4iKIgt82tvmz1W06GEipjKODhieGnjKSCJ
         CPKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798162158; x=1798766958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwggIZrbga7csbTyD6ydu8uSxQa80YebbY8KqUGML18=;
        b=EAOhHYUg2+fXxfD08ypGJgF3uGOdX+Hkh4juOV2MgtdulbfErit8NKCyKxqfaSpqAv
         VGTmm+8/DtFIXYIIZ95fjeSYLr/oeuAONF3tHAw+s5ZDkQlkSSZZ6HOMBH+J96rgupL3
         59ch9KoIaUWBUm0JaDC1mPAl/udqydE0zziC6+WrIwWSIug7rZjQ9nvgSI+36Kw6diVN
         obsmqPCRwQ8MrBGDJpiTPyWPlxQSX6lqymYbQoOAm20virLsPjdlR6vfpp/70T0aphNG
         rfMV/cGepL8JdS2s/qmOLiRuuP+vQ3vA9leDrqBfxPdT3/6DIAswF2FdTZFNjQOyhaYz
         EAgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798162158; x=1798766958;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwggIZrbga7csbTyD6ydu8uSxQa80YebbY8KqUGML18=;
        b=yXMiqGvmnszpKWfg35ldwnC241jPc8Cj/hq4qLiMYXRKRVqX8+cZrDpGqM+8bsqJDQ
         h1aqdz4kimUWY8l4+WnOXZlSMDNhIo6yGgZwV2eJhvUnVu4abtt6UH3nYMBZVUmmwKJB
         CFpPKF9PzvqT+FxKnleX5/bRP4eV/1lSYBFnZBIYYXb7bWnbMts2oGXXCyi1I4a+il1P
         p0ZWPvnyces3TjKfCGD1T4dxAnCWSDt6PIOvPqjaqXKSbZpyI6d54EFGp3RHj0FxWoVe
         LCdZE1fXBh1poZuAZixKAU3GdrqnVRmR201F5j9BU3kkdSz9wiDsru6j+bjodjR73YTI
         Dd5Q==
X-Forwarded-Encrypted: i=1; AL+hErE8XMFHd1tguqkytCOYDkW1/O6UUK9/aKKJv4VptNQvjNsLy898+Dag1grGIw2wOh+d1dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd9O9OvAJ6QfenGUoUo/+SyyHkaIk7Xw3Ioa9nroZdyN9hm6Kw
	ryq4Nfpn+Mv7Nh7TPsMKY9B6/u2mU8sxwkwFOwehG1jAlR03G+4UGaqgBYDCBNmoYXLBwrf1b2+
	Qc0GCQq9uxRV+gZq4MEnpjnrfb4iSRr4=
X-Gm-Gg: AZFdTZcvWDyub1sZcGC4FwNG/lkBV6kgIqRZBRX54B9iNucCOAkV4UaX49cuHR0k3+7
	Nw/Fx5AwbV7CWQACZHqAaJVVbnhgVf2dqLPGyBYXYD/4l4oOKjfEFNs2Y13GVq6/4yGsEjqEc4U
	pYYYNtFPIyCeEaPDlkCvxH6sZpd0GziAU8vwzqsEAC3911PHGo9Tbh8Dy7+JN8ew5oCpkJP0QCW
	jb2JKMwpKkib3P2c6pc7Aw3bnn/M5WywifGZCigKXaIsRfeYpKdjubI1a5/XeJ5iMaR+eYDLweJ
	BT2gXM1dxVFqIE7sIuHrpo0W/Tw8mhPgtWn9lCCh1f8tMGpXTLYeiWd398Pk57UUMo8iQA1mEOM
	X38y7bSdOzvGaxpcSsxKjmEcaZC03iJc1A8gfmxK+knmse3Fpztl7VV+0xT/ZoxFOCNI2xzaprP
	05Naxy
X-Received: by 2002:a17:907:d649:b0:c52:3373:80bb with SMTP id
 a640c23a62f3a-c59ea5fda54mr594991866b.6.1798162157628; Thu, 24 Dec 2026
 17:29:17 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222101909.696-1-herroyalpriestess@gmail.com> <18ff2805-7b99-4fa8-9afd-8ceb1d7ce820@gmail.com>
In-Reply-To: <18ff2805-7b99-4fa8-9afd-8ceb1d7ce820@gmail.com>
From: Cynthia Uche <herroyalpriestess@gmail.com>
Date: Fri, 25 Dec 2026 02:29:05 +0100
X-Gm-Features: Aa3M54qKhsQaQ9t1aZv3_QoiqGF76VFMktEiM8EknzYLgee1rO2pbbyzciY32Vg
Message-ID: <CAOcE0w+9onGe56r8BYt4ofQgRBTHmo-=3j5DF-L+zArsOqwoMQ@mail.gmail.com>
Subject: Re: [Outreachy PATCH] doc: update stale cmd_* signature examples
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: christian.couder@gmail.com, siddharthasthana31@gmail.com, 
	usmanakinyemi202@gmail.com, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for the review, Kaartic.

On Thu, Dec 24, 2026 at 12:16=E2=80=AFPM Kaartic Sivaraam
<kaartic.sivaraam@gmail.com> wrote:
>
> Nice. I suppose we have one other place where we show cmd_foo() without
> the repository parameter. It is in cmd_checkout() in
> Documentation/technical/api-trace2.adoc
>
> If possible, it would be nice if you could also fix that place. But it
> isn't a blocker per-se for this patch.
>

Ah.
My grep only matched signatures that had `prefix`, so it missed this one.
I agree that it's best to update this alongside the others. I'll update onl=
y
the signature there and keep the_repository, since the example is about
trace2_def_repo().

> >    *
> > + * `repo` is the repository the command operates on. It is `NULL` if
> > + * the command does not use `RUN_SETUP`, and also when `RUN_SETUP_GENT=
LY`
> > + * is used outside of a repository.
> > + *
>
> I think this reads a bit trickily and also doesn't cover the case where
> RUN_SETUP may get demoted to RUN_SETUP_GENTLY. This can happen when we
> pass '-h' or '--help-all' as the only argument to a command.
>
> Given this, I wonder if the following reads more accurately:
>
>    * `repo` is the repository the command operates on. It is `NULL` if
>    * the command specifies neither `RUN_SETUP` nor `RUN_SETUP_GENTLY`.
>    * It is also `NULL` if a `RUN_SETUP_GENTLY` command is run where no
>    * repository is found. A `RUN_SETUP` command normally dies in that
>    * situation, but when its only argument is `-h` or `--help-all`, it
>    * is called with a `NULL` `repo` instead. Such a command must not
>    * dereference `repo` before handling those options.
>
> What do you think?

This is a much clearer explanation and it covers the RUN_SETUP to
RUN_SETUP_GENTLY demotion case, which matches what git.c's
run_builtin() does.
Thank you.

> --
> Sivaraam
>


--=20
Cynthia
