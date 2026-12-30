Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798649473;
	b=oW6ztLpp7Kwo1Mi/J82sLmmhZUhftnPK6S8NA4tl60JjKCqyaTeuUw7DJLPFFYBU6IJP
	 kYEwZCFe4UknpVhkh6sJGVWlNJVeG3+VX9JwHAYTskgffYUmvh9dlDNxewGwC2jwP2Eig
	 tK+Fn3ot85i0Jaw1TXBJElKBZVlXDXvlON0pO/SO6HbAM9KLvGO601wRZXPnRzev+w56e
	 +Aa/t2eVOwe7MV/vQI46+wwPNtV0AlV+DTahGuloKXWZtUHfxbJQmXPubETpFQNhUjSgt
	 vJrg4yrxW7YvFVVGy6TUDf75wONaxdJhXE1LyxGH/bBgc13CewpuAIkkacjYvcfl1Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hAuNMYM33GL6DUtxrLsbS+2C6mowFVdIBypHxi6WSio=;
	b=DCun5dWgeqzQZRvPScZnNQrhGPy3MOZzJBfgmcN2U3p+5tkmy7KQuJb8+Jgf0hYi+pg/
	 RN6uU5jD4olNzsfU0k89oBUOSD624JQqwc176y7+b+sWN327uPsY41wX9kCDhBFuNrXr7
	 weHAZFRyP4i7g++CWla0gCW6uUnLBZu3vGMvHk/EY31qtZ4FYN+VkLIo7Jgo6uartB0YH
	 4GZ+ZUM+lS0k0hDWImELkRg6F2SuZpaT4D+5pu0kZrW5uGI9UejVtgrzczAJu+z6zY/Bq
	 Onu7lhyE2OPQp8fFbZZYE6xrdQUG99HQzDAJLrcSBZe6z9bFHOrj+GCW2rdL0rj1AtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFZcFhJn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F263F606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 16:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F263F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFZcFhJn
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f77259413aso38524085ad.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 08:51:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798649472; cv=none;
        d=google.com; s=arc-20260327;
        b=SGzDn4qMjdK/v7fhUJ9Vnok6nnaaAU7i1d7v5UO1I31FCWI2ZEwWmL+9cI6XUo6ofu
         OHns/fVzfa2Ej/AUHAWzMiGlNzZOw50Mxx2LO3MuPfmaZD0oaNbX9vrKtRiUR1blu6T1
         weRNoWp1Af7wI4PxMkH2TEvB/eUDfrzqTaf93pt5sONLd2ZHkA8GQWlKSeT44jLZn6P4
         2Pr85Li3AD535BbtWAL/MlP0gV22Yb08mSR1qGqviJjH18JBb4ZhraDnz05jCXLCEzq6
         OGk0LPeJ2lfVW5/e1GiqZILslKKmkESWJHWhm+UuveZ2eyUGkIrDGuiGyDONi3KZWfHi
         oVwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hAuNMYM33GL6DUtxrLsbS+2C6mowFVdIBypHxi6WSio=;
        fh=Dz7TzSQY+3LZlOqPA/mEy/YexJF8/Q/+EuBcFq10meU=;
        b=OyJ81ie4DKc0s088moVFs/kfXT+lbr9brqh/aBx8JjzVbk/77is71MJknTYQVKdHY2
         auyyC7QTv1535TS4OcAHDwoeMBTJEWr4UCQIBe4L6OB9xv0zu1grUcrvg+WI2qYnxbX2
         vXYu3VGHacO/FiKzk9FKUAsHn+SlxYUXz3P8Lf7YcKpgoEXaLcwZV0oKEvx55Lc8uNes
         GBbY+EjAW0Ftm4Wnr0SbCkWB0h+vS0Ikq6qs8Y4FJb04JBLcViLuOVUnbU+xBFPfBjK0
         W+c4QO8EdNknhSW8gkhCuV3BOqUjr8PN5NqBTQ5GiqxLQSqTusSfBCjYXVILvfIPaRIl
         UVxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649472; x=1799254272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hAuNMYM33GL6DUtxrLsbS+2C6mowFVdIBypHxi6WSio=;
        b=SFZcFhJnLMH8jz5KqFjFz/IHga97iIrAcCmyTC6DTkOd5rUvETWSHIB3QqIpEZFo1+
         6k3sxayO87TtF7vohbpqaSwUmSP4hCXH0Bxba1TtGt5ytWnPVcNV9iSTgpAt98bt6Ew6
         H+sf0UI3/+GGxO57AKEdbvxjM4UTFPlhG02uxq3WCiZGZHgn24GMHAeq2OlwkvpalWyv
         lUnDYNhnI0pcDBQJOz+5+uIUaBwYiOBh5cUiiton2R+I09lq78yPEDaoyPJqRXItKABl
         1emTfTpCzu9N6cSpw2TfVWi9DZPH/DPUkWMHUieEgSPUM2Xtavyfs+/AvhTkssisHDnA
         V9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649472; x=1799254272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAuNMYM33GL6DUtxrLsbS+2C6mowFVdIBypHxi6WSio=;
        b=uQDRyjWcud/ZNq9jVMyjX8lSJo+cZFqYWcxbCapGcWs2t8ToVdKk+hgIPFLJmAiLXk
         hbtUSqUryZysaQfdaFI+4IczudybeSfBIkZm14tYy4eCgYcoudNyojxz3pukpjr+ao5/
         TE6DcHCCfQ+RlIDG4u6kRwWZZtW1mP133M8C9A70TOIZaKNX2KcPMRck9iFIDiU7w1id
         ipryblNprPjZT6Lro5eqKCOiGaJ/IS/SaR78CRsWeOD32u5OnAbAAmyIRjB2u9ndsWkb
         fLmAoG4Fr3doj9B3EBuz+MO202p99shROl+F7V9v34YI7p0hg0FJE8tl8i1EyWsd+Kng
         mQdQ==
X-Gm-Message-State: AB4q+uGFcoSy92HjH2iGepS1CNIZEsQw+K7z5O4VvsOj72GK9r9haWuG
	mo65Ny+Bh23HyEkAhaUBCVeMQJksySypeUEulh/+04p4U+nJ3mCdkEvUGBnzK37EPVEXD6cLhUv
	wxt1eAyzj1UONs9FATLGb2040xmG2s1y/BQJC
X-Gm-Gg: AZFdTZdqlM8UWI90ER/lZxbF+XjFuTtGzUUB58Sp//1h7eku1Ht4b33pXMRkKALgxtj
	ceWYakBoQZTFAu1eBeDXD00WLWOfPqnS+20sZoqa2FxOy47hGEqxabj4b1+QNG3D0F9JO5ISmBW
	bTqwyfsqneLWPzOsxeOTfJHjJhvaRG8CdlSH49ScFCUJAKp4Ydv1GcHzUYQ9j4+PGMCRUSWtVjY
	CAWsDy6S5/c1ssXJmnUXHBhJpTHc0DGd7A6e+zugPqyf0yrUpOGuDO/utPeHVTxpN+ipPpbJBuR
	Nhi/C2MIic3jZhmr/48AQBIFrTomBkdFTR6H0phMGmijMSKx9jVpi8+pxEX+n1pX9wPCEtwVBq7
	Q1Une2aBrz1/aE5Pk9gs4g1ph9J/nAx4uIu1qBgXRRrX/hNokCMkx+2enUK0KHeoToDfz80WeQj
	RRQzkXkA4o4jQKyMBcELab9qZrWaQgdA9Ysnu88qur9BU7S+uMUylTddt+wYVk0d4kQIIRQLsur
	Y4A7xRblMTBvhO3urLGnd+lbiYkb8z0/lc=
X-Received: by 2002:a17:903:2c04:b0:2f8:99e:7af0 with SMTP id
 d9443c01a7336-2f8099e7fd3mr97055285ad.25.1798649472245; Wed, 30 Dec 2026
 08:51:12 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <azJknePGPM0Bpn3s@devuan>
In-Reply-To: <azJknePGPM0Bpn3s@devuan>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 11:51:01 -0500
X-Gm-Features: Aa3M54pytM6iUAbqaUnSkcpob4dPMT_4gLlHDhV_bDyT2GYcDPVaedZAVnOAm34
Message-ID: <CALnO6CBLJf8BH4_zn8gsVE4W87b4sSnLUw93e7CTbxjc9op4zA@mail.gmail.com>
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
To: Alejandro Colomar <alx+git@kernel.org>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 8:46=E2=80=AFAM Alejandro Colomar <alx+git@kernel.o=
rg> wrote:
>
> Hi!
>
> git-blame(1) shows the author date of a commit.  That is confusing, as
> that date does not necessarily correlate to the order in which the
> commits have been applied.
>
> Let's say we have the following blame:
>
>         $ git blame HEAD -- foo.h | grep FOO;
>         93c6 (Pietro    2020-07-01 11:41:05 +0200 55) #define FOO_FOO (1 =
<< 0)
>         883f (Richard   2022-03-14 15:48:29 +0000 56) #define FOO_BAR (1 =
<< 1)
>         2cdc (Alejandro 2023-12-10 22:29:35 +0100 57) #define FOO_BAZ (1 =
<< 2)
>
> The usual thing to do would be to git-show(1) the most recent of those
> commits, and if it's not interesting, git-blame(1) the changes before
> that commit.  In this case, the most recent commit is 2cdc.  However, it
> could be that 883f would have a commit date that is more recent than
> 2cdc, differing from the author date.
>
> So, we'd normally do:
>
>         $ git show 2cdc;
>         $ git blame 2cdc^ -- foo.h | grep FOO;
>
> But it could be that by doing that we'd skip over 883f, as it might have
> been applied more recently than 2cdc, contrary to what we'd expect.

If you really care about walking the commit graph, wouldn't you prefer to u=
se

    git log -S FOO -- foo.h
    git log -G FOO -- foo.h

instead?

git-blame(1) is documented as showing "what revision and author last
modified each line"---the author date is therefore the relevant date
for that purpose.

(Admittedly when walking blame by hand using vim-fugitive, I sometimes
use the dates as a proxy for order, too=E2=80=A6 but I'm usually tracking
chunks of code by diff, and the first blame is the only time I look at
the dates in that case.)

--=20
D. Ben Knoble
