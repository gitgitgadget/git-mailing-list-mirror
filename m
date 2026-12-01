Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123428;
	b=1+fvnb9WePwgVkSXdc8v4Sn9D8cd+rd1onKR7ESYkq33Ky0cNcqpGuyTOTBeRdmVdXHC
	 BJ+BTcpe1B9UCbhku8DGf0CPV0PImqaPa9b4mUBTrdpVPZuFgsZotg31prcdP5xzADrTf
	 cMIZeClcLX5K4TdO4oW52+rdjXWHfwojNKKlhyd1dwLISIp0Uy6CIMy5xHYgzKpyQRUk+
	 Ph2Bi48LuKyUDKui9cap8LMvcoAqI5LbLGqnkeOCqu04UHj6RKmeA/jklChtSzJ27Uf7U
	 L2fuvA7g1bZk9eubtuTD1O5SCTbEIyfQC6w1zpz8HGdG0Qu7Q4ylXN9WhNN9Nx4kbfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tJ7R3PSM+vLH4nWcH513Tn7MzYXLQlM0M0HQopCrBzM=;
	b=LDY2P9XWrUHmyRgGgHaEGYrIfDeS05+326mYZTJjUd0t687y3bKSBNztHKbLihjBfbUn
	 jeyrmK8EBFxY2fd8EgcJPxNy/SUCJhBs930x3uzpoe5RFFicq5zZvQzBQuAxsY9qtoEgu
	 SW3F34RznRRLcwZRwpsr7H4Gul5sn2uc5HPNIYQ6yWpADSten1sgAXxJYEKvBUC17FR0c
	 ple7eoNcjS7a6tzq6eVmPb7S3Vhr6dGJ7zSaMn/EgumhL7yQoswOMsbfHoFA4lPOi3MIE
	 l6a6VMNAsnwzK6NR3UrzJ3h1tTGoCT0P3Tw1FtKUMpVA6ID9rQI6kQE7MJHm36l7UAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyR1erAa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD72606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 11:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyR1erAa
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso19500722c88.0
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 03:10:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123427; cv=none;
        d=google.com; s=arc-20260327;
        b=nXmUTDvE7VHJWqz21G5cPKorEcA+p6xF0N0VW9jDbV8l1RLeZoR2SXZh24HLQRAaGG
         lwApI8CO498lVrU0XeNUlRjifhu9R1C5j0S8gKbNBlmaZ9DwESs5ulFRAMRyoCiSwOyp
         eWZTzh7q24yeWOfVQv46snpkxfGkf58pXgEQncl4ei7x0vcwzRHe5zRhU0wVqXAZzWxC
         YwFynOb239z4HXWGU0bvA6KehRO8ikeMohK2ISp/GreFfH8puFRwE0lhusitRF9X2rFk
         aAY9R0UUWV4IoTbzjjpGXynFpzUMYehFSDcoBU8tGG/kXi350T82wY/QgbDHdkGnLaLA
         kKxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tJ7R3PSM+vLH4nWcH513Tn7MzYXLQlM0M0HQopCrBzM=;
        fh=IlT1XuPZ17vC4UxFpc73tDcz2vFGmMA4AluYUro87G4=;
        b=fL2PXCsCNcwe5PKb4yPPnxK6++8cA9dEcfO+ogRyYakySq4rNevz/pneQFOmhp6pO/
         VUcPRI6nGea4Z8Q1ryMqVAU/G3v8lu2bn1qOhOa2S5nwYJrb5xVffBntHNDAwPs5I1oL
         pp/OqQQFStz/oL1KtkRxTdO+Sg0oeYd+fJYNqgvEIzy3QkCdAjJIT873OCjffNIjl+Tu
         IZCRB1TrAzI9ScqghCAX99Su7xxhEtIRGXr7I7ylqzmaSpvvzl6WLtmAIHtxLKmYzAPf
         7EitEE4ikpuD6DdW1lGzbuyLKuWXNJuJxN2hYC47FtYcdCIx2WRstlAezQhsBdm4ZVu4
         fYtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123427; x=1796728227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tJ7R3PSM+vLH4nWcH513Tn7MzYXLQlM0M0HQopCrBzM=;
        b=vyR1erAaLxg9o8mheTia3HgRUqQTVZbQr752AkftoCQZW0JbILyZtiQLAjiDX/fHbZ
         cm9VLBN2R6hUEVahQWq5GTVgAtpj+GlwKzAocO+VxqQGY4JUvpATeN0W9W4oU8tKGa2J
         5EArDg3SCcJAGlEo1FCZwTyF7xHs55jlaSZI9UMobyk/0SKjXzZP1bwml48bXPzYAhM5
         1pXUljjaGYQ4PnA9lxwJBDhgNdcjR1jwgNfjKBVZelrGqbOThji1WbwlMvDjTkaIUvKn
         e3B07B/IUvOe7aaDVTvL9YmuK7D8YHQEgOxFlJv1c7xKJDNRixo+S8cN4DIUG4rKHNbt
         F55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123427; x=1796728227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJ7R3PSM+vLH4nWcH513Tn7MzYXLQlM0M0HQopCrBzM=;
        b=uaHRrOCf3eEs9vXniDWe+5KBQjvNBd2OKaCx0kfASQcQPyIzXszlTc+fp/eRc9jbeL
         NNt8C5z9Sh0fF2eJ0Wpfqmc3eLFItWX5nycG3QuxyxFeX8cqkQuZzb2/8lnXefxwMyvi
         D/R5osPWkxVEs3PnOuzgYydeouydLz7HDpgpM01MKlxp1UJRxSl8K/m0cmnw7PX+KNls
         WPDaUBWWzuBbKU4K+XxLCmAdvjOYxOC4BRURyrvGFyiMGx247oypaFkgTFm/yNaffNa3
         b8johb9T19ZjkVOLj86Z5ITLjUZI5JHc+pBjzWoIeIQZhI9yZfaZTTUp/Iw7gZUCgVkZ
         Qx4Q==
X-Gm-Message-State: APuU4Z/DSHefUyXOK8rLluky/47P2Oh2nr8fMbKDaY9IXDzEoV9Y1wiU
	O1Q6tgmvjng2DgAwrI0gf0UYSbFfQqsTZzvENMHHqJEeVEvo/A01Icc7PazZqRsAIpKRS3TXhOi
	ZI9j+NZf4qwLDF3QWXwnAKGvBx6rk9iw=
X-Gm-Gg: AZFdTZfQteeqSrFDdVJY/IP16ZJ+dvr9V81PL+U4qETDRaLeMrEp89V69an9pw4jxL0
	ELxiTxpBAHqI5XftAaXNAvOmnXo39eSNmL1Zo524Vy7lrzp8zJRsinimcXTTKV1uj+mZt5Pl96K
	TOFlnRQhAyqHlnHD3+7yzoU3kus9IFTw1ec6htu0NmgCpChCgygLzsYqKNrEhAI7Gi2W7syj1kx
	ll01wcuqVa1GeEjtZUEE80GDSTbqz4vSDCNH7CoM6a+YxG63VSKsN5jFKhQCZQuExz9ZP9OQUF0
	pbB1KV235c9Z5asLlO/FX6P3AoDnlXJdy9Xx/VCJyKBi4b5zMMRc22/tn1iLAvqhcVaHsa9DzX3
	JaA4P+FWYt7uQgJJCmcwGEljrSJVcu9pZKQNn6TfcSZXOrHa8JTdiIwbtjDCMnkhXaMFwK8NZ+c
	KNeYOTWoeEiwftxA9eILxXg48QB+pOqu+3Gy48tAUN3PIsmo4frVLCJGw5oiqFB/IMHnqD29Osr
	56whw2L7LoRJu5eCunRajb8TeaW0UbhVZsAkPlv4hR5VA==
X-Received: by 2002:a05:701b:240b:b0:1b5:c1c7:6a4a with SMTP id
 a92af1059eb24-1b5c1c76b44mr329898c88.25.1796123427408; Tue, 01 Dec 2026
 03:10:27 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-ks-ci-long-test-hang-fix-v4-0-f117badd2e13@gmail.com>
 <20261128-ks-ci-long-test-hang-fix-v4-1-f117badd2e13@gmail.com>
 <CAP8UFD3V8hb+uHzCeEP1Tx8+kPi3rWyrTP7d_4QerJ6XPn+CtQ@mail.gmail.com> <8427f816-2d04-460e-8909-f0740724f2a5@gmail.com>
In-Reply-To: <8427f816-2d04-460e-8909-f0740724f2a5@gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Tue, 1 Dec 2026 12:10:15 +0100
X-Gm-Features: Aa3M54pfhWazUQOIJzD1ciLR2aqy2AelF8iOVSV3foYcg2Oi3RXTjtQaVAtpcis
Message-ID: <CAP8UFD3XPr_rfv6dui4ExLnhRkmyL71bqT1POwVHiGqigVO60Q@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] test-lib: run EXPENSIVE tests one at a time
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>, Harald Nordgren <haraldnordgren@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:14=E2=80=AFAM Kaartic Sivaraam
<kaartic.sivaraam@gmail.com> wrote:

> >> +                       continue
> >> +               fi
> >> +               if test -z "$waited"
> >> +               then
> >> +                       say >&3 "waiting for another EXPENSIVE test to=
 finish"
> >
> > This and the message in expensive_lock_unavailable_() use `say >&3`
> > which prints to /dev/null when `-v` or `--verbose-log` is not passed.
> >
> > This is not an issue for CI runs as `--verbose-log` is used then. But
> > someone running tests locally without `-v` might wonder why their
> > local run is stuck.
>
> Indeed. But I kind of assumed anyone wanting more diagnostics would run
> with '-v' anyways.

People might not know they need diagnostics as a script waiting on the
lock looks just like a slow EXPENSIVE test. And, when using `-v`, the
output is around 20 times (60 times if `-x` is also used) more verbose
than without it, so there are good reasons not to use `-v`.

Also under `prove`, `-v` is not even allowed ("verbose mode forbidden
under TAP harness; try --verbose-log"), and not sure a lot of people
use `--verbose-log` with it.

> > With Meson, or when running scripts or `prove` directly, nothing
> > cleans test-results/. So a lock left behind by SIGKILL (including the
> > OOM killer) can still be there days later. The same PID could then be
> > reused by a long-running process of the same user. This would result
> > in the script silently waiting forever.
> >
> > In such a case, printing something even if `-v` or `--verbose-log` is
> > not used, would likely make it much easier to understand what's going
> > on.
> >
> > So I would suggest sending this message, as well as the "running
> > anyway" and "removing stale" messages, to stderr instead. There are
> > only a few dozen EXPENSIVE tests, so this should not add much output.
> > The subtests in 2/2 that go through the stale lock removal would then
> > need to expect that message on stderr though.
> >
> > The message would also help even more if it included the holder's PID,
> > for example like "waiting for EXPENSIVE lock held by PID 1234".
> >
>
> Okay. I guess sending to stderr doesn't do us much harm either. I'll
> prefix it with a '#' to ensure it doesn't interfere with TAP.

Great, but don't TAP parsers only read stdout? If sending to stderr, a
'#' might not be needed.

Anyway thanks for working on this.
