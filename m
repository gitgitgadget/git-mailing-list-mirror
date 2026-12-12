Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797117178;
	b=tdt90V5PA3dDGN/Ka7srsea4+dkMaZeGumrsnE9aee8EXq2inaFlKIuioGY4CKp6hp9l
	 uBaC+8nOVJDSWtT3TfB0l/buFD+isO0mGoatKThd6yfchs5H65dC/aCMnNnZLmkXtDPJs
	 b85uUyFHJYD1omjMiAyPPGHcqAckk48ZEzWDEBWudQBnxx7JVeyOKLbT33+Imf4yb/6CB
	 vIgVs1SumOdPEqZqvzt64aF73QC7SzGgbBtx6+2q9As7cwu0H1a2Acc2KHH0gAskkWagV
	 mc2dChUSPeh6larO95iYOWKWTdflaFc6zZKfB1a4r5r2VAHQu7tIJBc6mZSUiLPPHmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=oLWk6pgoTgng04TA97T9ezcBcFptmXh9dkTayAJvUBk=;
	b=gxeyNzZGoLRhD4HvfYMGJ5Bi8g2tPQGMsnVP/eZzqOS7Ddp/B/KgSLDuijhY/MfDrqYK
	 kfpl1iiUVn6cGNONfwPAWofPMP3fbSRHIAPKY7yGZzo8YRytB37zykKRC/hnr8AUFL1sG
	 tVjouBq+//+lsnsRRY6ea96nhjmTgj7iE1rw9ChOZd9bs39CDS3IAsLwnO5LphNJ9pkGL
	 xwKHJMpdRdIaIrHFPM/g1+deWzWyPAmHCDiypN49/IE6C4JKfYc49SrL96F/3LIQtFFUp
	 WnJi0cVagRfWgh94CsM91Pn/Zl/5BQUfVdbtKSz11W5DJnFKYyA8p9uwIG8l9rUP3FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jttzL5NZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C931D606A31A
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 23:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C931D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jttzL5NZ
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9906870a9baso1058875241.0
        for <git@vger.kernel.org>; Sat, 12 Dec 2026 15:12:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117177; cv=none;
        d=google.com; s=arc-20260327;
        b=eq3RVi1RxlTGm49Ug7XhiFeIr5JHe6EvsF/hq5vg1GAp3p6JGrLAfhSipPF9/V02L6
         6CC82I99+tZWmM5xLfgdskQ/r6UsWTqKffAIIGpYT4O9zVabH1Rc+5YwtDkHGj8jFPtM
         Y+LLHmpWDpM3UP6H+4IK2Fid3zgsg6kh7m+1PMs8wmV0UcSgmf5eBJwbkMeoyKHDYv2z
         2BoPI7/5O/r9j/oLF0+ml73MgVMqb6LGlxvjlrSA/N2sfIShn7fst6mVj3TLhArpKOmZ
         sY65QrbTPuc5erZd8ovhZONopxUEJwkOy3CAqtzFhNlLbO+OiEsNWHOJzcORp7jCrFrF
         Tf5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oLWk6pgoTgng04TA97T9ezcBcFptmXh9dkTayAJvUBk=;
        fh=1/3dtt18tXnIvB8syWQ2wTvDn6umrk66dlnjmb+I9bo=;
        b=VxYVrYOTYnx8QzMJP4ClDYBYfMfP7HYsN1B19hdGOLgSWkAMTmzFlZK+iLDHafagT9
         Xh9dUNMB38ST2YnM/6uU7cSMkQYS4RCDviNWVll2MnLADT0KIoj+7gs/qgrg30o/CZ2X
         mj7hac7b3LJGMUXkUZWPaymVUAvUphH/ixNaBpN5LmUuyglR/SmVxnV93K/FKqEJ21H+
         dp0V2e8lZ1fBhnGDfufljqiBM0FuAM+rwwCgwL6SvhkG2vfggTTAKusWrCaX7EfGEYfx
         oXHTT1kcKyPq3Mlz/Et0fZw00D/opn9SoeavgkliSrJdPt+ESWp/VaJ1tfP3vSiPu66B
         fSkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797117177; x=1797721977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oLWk6pgoTgng04TA97T9ezcBcFptmXh9dkTayAJvUBk=;
        b=jttzL5NZM8ksa45ZYRNjM5CK3gkHGxUNK80bc6v9TBV8HaV136sUfO9dIaXzSe6tKF
         +uyArBe3spQyZLjFjBM0R/Rnvudq4JkPagICdQGQJy2iWkE0MwfxDDg+mV4wDcu1y/7V
         uYQUDAqupUxFyhb/pWpw3yCm+YSOVShKAqE4kAxVEJ80B1i02VBoMPNfpS4HETdBLO3H
         uVg8jfNmSQ11VUwTMJ2dMjkOhOqG+s5qr/s8CgrhKvpwQTYYJYLYMp0llKzvLpKFgkhI
         ixp0QoVFPjNYMiK79oqMiLNzCUItSRHIkjgef8vYCWn1cAsvkFkMRAmbLF8TXRDm7P4V
         +HXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117177; x=1797721977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLWk6pgoTgng04TA97T9ezcBcFptmXh9dkTayAJvUBk=;
        b=BQJA+VUda3/8l+Aqa8OEOB1wZO8DEislGcIF8a6+/Qd0sB2Dv4wHnfkZwLkP+3Z5gG
         nO+Gn9l3kk3K5NLdwq1MFOanJ71hAzOLfBtz6iXYPSlDpwDQ9BEC5U+pa2JBIdOwiPv0
         w8x0yJ1Ej5Ca5oeomDn3Xi6cAbqR2DHPw+zumfc8Dt4eQy2iyOtn5KwwLpPLgzB+L6mL
         tavwa1NfXsrP5sgYX6rpbzWXHdW+VH4Win0+g7oVIwzczK3G5WzHn2iOJuMve4jzwkW6
         GRqJYT/pG9+qCdWSsQtf94/qduNI11m2o3s9JaIH/JtR9xlhQ+P/cWzqdxEZ/5xNdThM
         bORw==
X-Gm-Message-State: AB4q+uEz246+D1+FiBfMN6DfCVCa8AOzsKze0pxssXLLcGMI2dEI5Yiu
	vNW5vrNlWcKSmcqfZaktAL+mO23WTTPuJwCTDukL2C1OxRNKbLLp7OhI7tTfRiUQ7Wm0Dgs/uts
	PwUXkIgBx0kQ+9Kjz9xvsl6bXOkYXiz4=
X-Gm-Gg: AZFdTZc9XHGgseYy8sfWMV3ugs/iRoFzdYtkq3S0y4ntnIxW2ftAClZpDpCwWlPPMGV
	NPI7r6AuzjKvUcJ2u/+WrD3ryW+nMFoaasXq/5jybx4QODNKW0+TZv9hgocDTSwQpqEL/BRY/Mp
	fela3mChdgAIBldz38ZdWHeViqnHCrle7Ck9Pv5MR0SYxSzdcova4uHVjQHrtX/0I2k2u8iROj6
	1av3rVYjfFZ3OXuU8uCHL6XuMN8+v3Lda+L64OLcVdW5sOo8Gx6KHp9eqxSQjNpIxnKpKehtqhL
	HTLpHxYznhwqh4DqsF3WXiud3WF3mP9QdgbZqKMJ6YLZ/DuHWjSGiPAdI6sm0+X/fKIEqpiEwT9
	Uv4kt4v6IsDQiPowkipdaxvL57RmCE8k6UmKuIrNF/Ew0UfiNJk//mzkopA/86OE3uMKxr/vHSu
	pAyrPOaqskbft8hhjZ8pPUrRitcQmMGNbeDnCASNykNP9by90=
X-Received: by 2002:a05:6102:579b:b0:7d0:65f5:2bac with SMTP id
 ada2fe7eead31-7db88dc8a6emr2288625137.35.1797117176689; Sat, 12 Dec 2026
 15:12:56 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xmqqzeuchdu4.fsf@gitster.g>
In-Reply-To: <xmqqzeuchdu4.fsf@gitster.g>
From: Karthik Nayak <karthik.188@gmail.com>
Date: Sun, 13 Dec 2026 00:12:30 +0100
X-Gm-Features: Aa3M54oqFzywHfdyxIvLZ0YokRVCSl1R8RdgkE9PKqXUTBBuxRo5H3hrAGUtneY
Message-ID: <CAOLa=ZS1jnEfGD6NCVYmAFpAk2nCNJaRcC-B_DaLb1VtObYhQA@mail.gmail.com>
Subject: Re: What's cooking in git.git (Dec 2026, #02)
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:15=E2=80=AFAM Junio C Hamano <gitster@pobox.com> =
wrote:
> * kn/fast-import-tests (2026-11-12) 20 commits
>  - t93xx: drop the series letter from the moved test names
>  - t9300: move self-contained tests into dedicated files
>  - t9300: make the get-mark and encoding tests self-contained
>  - t9300: make the stream tests self-contained
>  - t9300: make the feature and option tests self-contained
>  - t9300: make the cat-blob tests self-contained
>  - t9300: make the series Y tests self-contained
>  - t9300: make the marks tests self-contained
>  - t9300: make the pack edges test self-contained
>  - t9300: make the date format tests self-contained
>  - t9300: make the ref update tests self-contained
>  - t9300: make the big blob tests self-contained
>  - t9300: make the series O tests self-contained
>  - t9300: make the series P tests self-contained
>  - t9300: make the series Q tests self-contained
>  - t9300: make the series V tests self-contained
>  - t9300: make the series S tests self-contained
>  - t9300: make the series T tests self-contained
>  - t9300: make the series B tests self-contained
>  - t9300: move 'fastimport.unpackLimit' to the required test
>  - Merge branches 'cc/early-scan-options' and 'tj/drop-no-parseopt' into =
kn/fast-import-tests
>
>  The 't9300-fast-import.sh' test script has been refactored to make
>  individual tests self-contained, encapsulating setup and state into
>  subshells. The tests have also been split into several new test files
>  to improve parallel execution and maintainability.
>
>  Needs review.
>  source: <20261112-kn-fast-import-tests-1-v2-0-b8c3a0ab27e8@gmail.com>

I'd asked folks at GitLab to review this, but it seems like they've
been busy. I'm currently on PTO so
haven't been able to follow up. Feel free to drop this, I will send in
a new version when I'm back to
work.

Thanks,
Karthik
