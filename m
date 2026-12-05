Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796464815;
	b=zOwqw188WoClmk87RfLubFf8FEzWMmYlJ2snDQeG2lUYkOU/htCo3wZ4dZ1usxIRCrFn
	 Luv5rVjjx7SN+0sDxak9zDbQ7tTfapq5yd/MbDKVjuAUJ6UtLP2k6wAwJK+YVmLAX6hRq
	 X/qQ3oAxiyeSKwGKdIEhEQOiRknnK5AGDI36/wRIyc5FwdYlxoFHJRroMXH/2gmSN7lEs
	 X0imOuS7FnL+Sthuuax0ynJXihJQeNTpyy6PeESxFTSCfPj0CkSEZ7WDsPU/7uKxvH4+u
	 Osb/jvM/zCbRXUW6nVdQ8Xw11p4EPsI/aevEcoPQPDjJvYoQWZ47xwMHEYTzSPOd6GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KxMTm1aVtpMFCZUlQQellpN4X7h70CPH87dcuL/h1d4=;
	b=f/Eae/MnJknIZrCPuQGO3nj5WOR2Ll5URRi9nCf6ewIuUplBGyVL3nr6d2nNdWP6yV9Q
	 YD0RqNc8Qurk0lOvG8y5EaM0IqW7AOugN3tcBVLxuzud25VUGHNWWf9X9uWOlfvVQX/+V
	 UF4iEwDiLcHoJyonV8TlhRZWo5JrRK/LN3r1SlQ2QmyBOtD+QPUnzExR3uQlBYGPK2306
	 p8kiP2ULnSOWcf+rXuWF47UeV9Gc6Y00eBrM4rAXAHx6jo+NxR9BwaoWRrMeIA2U5Qvfr
	 gZ/M1C3CeAwHmn3/R29U7d1GXpibLvs4PxF+LcZ3gPG9yPpwFuE9FkPLdBA6DkGtjLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1J1THHk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126C4606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 10:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1J1THHk
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso1261694a12.1
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 02:00:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796464814; cv=none;
        d=google.com; s=arc-20260327;
        b=bRZGpy9bVG6jT3C/CkJaqsPx8z9wu8jLEUXQCSn2i6/lRUhs7CbGw552HVLX3Z6CIL
         8dUdkJKhlIPLGWVPKlQIc1rVO6gJIufxWUzZtWOzpDLjqvhMHZrOxaQt0aCkiBq61tgT
         Mm1uRGfXtqaJNBHjsLYvlPsCbKflvptH+WmEZumQdJTQE2CtPKDS41P5H/LZMBctEE3B
         Kl1BVSRv8b7XIASZqU2Gx1Su4GNdIjoKSxXSEW0dfBscjFfKww9inGhrUBu+E1Yg1vKv
         7ZlB4U/naGw99aL3TIrH6ooSzuR9AqVKoFAxgM6wiIziHb2SzUNxm+pYvdiEqjgSLXsr
         dboQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KxMTm1aVtpMFCZUlQQellpN4X7h70CPH87dcuL/h1d4=;
        fh=Rqv6DeP9kTePd+Tprj1yBMDZp4rK4UkMFk03FuYJ5iU=;
        b=dSLAZ2i8iEx47AmKokfkwIhFddCk45xtiPtr7SJw+ImzeNMhXHkcK0ReA+7oqfc3WE
         SJjkrTwLS/0ILOLzbIUkdgnA4L2V00KbryFQ96WbvyMKTfBXKRbBnE2dS+uuernPB/nl
         2IX/MvfcdycUAqH9KxyYBLwDYB4iNjOa1ksENfUxsy8DWhWPDD6eFdCADR/0cy00+zJ/
         wGjZTsTsSYIlgSsG/cNuMJVYHjNflpydp5p/Em7pdo3X8qDXCRD4Fn2m5PXaDRniDrAp
         CCQWVzAgnEyDdkGCbMuLDCvyLb7qVhTV2XmBxS0bP99sjVPSByHGH3mLsdKuoXwx8nFi
         /RMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464814; x=1797069614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KxMTm1aVtpMFCZUlQQellpN4X7h70CPH87dcuL/h1d4=;
        b=t1J1THHkFyCNG/Pc5B1JGjFheXqwQlQq+4U80KZFtaWM/ongIGG7KlkXK+WzcRqmDj
         Wt9BLpaG0ePgyotsIFEJk9uutldRtoRgpDx9FHq+wp/gknhMONbaQQrVBen0qQknfFf8
         xusqhivSHGdWHZuAFTk2HVW8Q4CCQb4+20y7SoXH7fgB4Y7Fk1i3519Cli/luALS4AOT
         sQPPyueey5XsUW4vyDDJQuvBl8td1TOOYZcRitEB6+PYygoedx8F5qd5CuDq9WY4JmS7
         b24gbTNVf10rOwqfKNIR/Tk6ykdf2xBpMm6H0kMvkafMcW3U1rJF8p2bnCaoAk8XwNJv
         Wl6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464814; x=1797069614;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxMTm1aVtpMFCZUlQQellpN4X7h70CPH87dcuL/h1d4=;
        b=xSRDtysS6PaaoQyhqp4kWeJmdZy/PrTAQEcYXb1Ai9Khzt9HO3Ju5z3jdTp1ypoOQa
         68GZDSjQGZ+fzNL1AmTCVoryiFkfNitBPP2TztkIuymCXOiD1Q75LF4iJG/jfR9fElEI
         PRStpAtoCrWFHBCmQHgfb+fZLpHluOs3c+gUE+7y4JxjNroZXGhIrUF8YSdVSqGkDNrB
         L3TWv4owUwkOkGIFRAd6X+cTn6YlZ1fT74bFRvyj51jAIJz8QAHW/qmZbfaNOFqCoTik
         BVuRRKl/x4Gmbm8wZuZen2OEfMT3Ru9TxGl+omyRs278y3NThb70X0m0lb3AB3Mi9Vem
         mtyQ==
X-Forwarded-Encrypted: i=1; AL+hErEvDJNne//c7xgBAWNTfsWxj9SqY6vqheDlb5L2+38wyJ6cnRYrCUS0zwgiBJSdqcY+/8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9PqwFAKPXEkEE1vL356rmiJpeDNUsnCL01tFi8VdJn8jH32cU
	aOJnZ+6/v/EtxgRMwVZBnKfRjjvCrSklcQ73/uLpqWySKFmHbi7uS7w6FAS5fJRmO1egmaGWFiV
	5fhKgDH23rgjI+QCeHbTRMVpwPhTV6Lw=
X-Gm-Gg: AZFdTZeZquRKevUa+/za/XzOFGvtOc2ygFKDo7CUBQ9LjSRNuyC29OApwI0nGDPczvf
	ael6h9Po3yV3/GvJaHi9fWXzN1rgKuN66EPvgE5oh26S6ZlZjKeQ3vP95fIuUvJcf9UbE4WvQGi
	fgTNAVtOQx0HbcRHmgLfCso7sUMsM6HGe4UP8OizUBGh9RGILvMdeyPf9CepuwStJwgw+p84d3O
	LKYaBmnY8GHW3cyLJV8ae4rmje5k8fTRr9Yf2uEFwaukIcF+e/rHB1u4Ilg1zZGTPWwbL+Y4JNp
	aLFQfAEkuHc6wpgYFwUlHoqcnl0G8RWOX0T5s2/VKJNG7AMU8qEKuzvJ0BlGrIFwefsRr25PCJ+
	ZJyZcj3zVoY4AkcmGj7hxLme5DV7UqCK0P58HNK2ueIoE2w6IyO5iQPV6lb2zzZB8v1/nr2w=
X-Received: by 2002:a05:6a21:9210:b0:3fa:e66a:fc46 with SMTP id
 adf61e73a8af0-4156174499dmr5020392637.17.1796464814243; Sat, 05 Dec 2026
 02:00:14 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com> <aw7lb299-Z2Hb_uY@pks.im>
In-Reply-To: <aw7lb299-Z2Hb_uY@pks.im>
From: =?UTF-8?B?T251ciBHw7xuZMO8eg==?= <ogunduz@gmail.com>
Date: Sat, 5 Dec 2026 11:00:03 +0100
X-Gm-Features: Aa3M54qNpXisR9Bf1UiYzdbaGj1oKgLPsilQr43-WsSx6moEZjsK6bWelrlwVcU
Message-ID: <CAPT+ZcovXHGWoi4M7-G9nXkMoXM0B7RhMYxjeGt1BQa9iYSN_A@mail.gmail.com>
Subject: Re: [PATCH] refs/debug: free the wrapped ref iterator
To: Patrick Steinhardt <ps@pks.im>
Cc: =?UTF-8?Q?Onur_G=C3=BCnd=C3=BCz_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review, Patrick!

I've addressed both suggestions in v2: clearing diter->iter after
freeing it and verifying that iterator_advance is emitted when
GIT_TRACE_REFS is enabled.

The tests pass with both the files and reftable backends, including
with LeakSanitizer enabled.

I'll submit v2 once CI completes.

Thanks!


On Tue, Dec 1, 2026 at 4:19=E2=80=AFPM Patrick Steinhardt <ps@pks.im> wrote=
:
>
> On Thu, Nov 26, 2026 at 03:37:43AM +0000, Onur G=C3=BCnd=C3=BCz via GitGi=
tGadget wrote:
> > diff --git a/refs/debug.c b/refs/debug.c
> > index 639db0f26e..96bf9d55d3 100644
> > --- a/refs/debug.c
> > +++ b/refs/debug.c
> > @@ -200,7 +200,7 @@ static void debug_ref_iterator_release(struct ref_i=
terator *ref_iterator)
> >  {
> >       struct debug_ref_iterator *diter =3D
> >               (struct debug_ref_iterator *)ref_iterator;
> > -     diter->iter->vtable->release(diter->iter);
> > +     ref_iterator_free(diter->iter);
> >       trace_printf_key(&trace_refs, "iterator_abort\n");
> >  }
>
> Do we maybe want to also NULL `diter->iter` to not leave the pointer
> dangling? In theory that shouldn't ever be a problem as we'd free the
> debug ref iterator, anyway. But it might make sense to do it regardless.
>
> > diff --git a/t/t1405-main-ref-store.sh b/t/t1405-main-ref-store.sh
> > index 6d8f401a2a..e414b61c10 100755
> > --- a/t/t1405-main-ref-store.sh
> > +++ b/t/t1405-main-ref-store.sh
> > @@ -55,6 +55,12 @@ test_expect_success 'for_each_ref() is sorted' '
> >       test_cmp expected actual
> >  '
> >
> > +test_expect_success 'for_each_ref() with tracing' '
> > +     $RUN for-each-ref refs/heads/ >expected &&
> > +     GIT_TRACE_REFS=3D1 $RUN for-each-ref refs/heads/ >actual &&
> > +     test_cmp expected actual
> > +'
>
> This would of course succeed without the patch without leak sanitizer,
> but our CI also runs with leak sanitizer. So this test is good enough.
>
> Do we maybe want to verify that `GIT_TRACE_REFS` does anything by also
> redirecting stderr and then doing something like `test_grep
> iterator_advance`?
>
> Thanks!
>
> Patrick



--=20
Onur
