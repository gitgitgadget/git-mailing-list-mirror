Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393387;
	b=Wd/p8vyrwDRnBHe0S0UCSMZiLfZBGx9vhCVctebn1wYw2QS72cWbfSr9+F7v3GsMA/Rr
	 BdwuvPq6FPaeEICOzEc14LSFzsRcGTuHu+/09s7nk0j/CkS3UMlb2wFY7co55u/yUktwp
	 mpHeUs2zfXxcQ3Hnci1nm34viXwPzO2nN00PNwaedp5fh2ZLxvvpOlnz8DrbPpJMiLSHO
	 TkLKcpltWUU3HFBeQoKndYrqLUFXN/b5VIXy0wvk1J+nmaT06TzlHewUUAuIxRfpsjI06
	 RiDwbIGWyiX7DuNo5kHi5rOU20YYWB0Ob2pPclUu8FUx61AOlpKN6mXDLmy/4HpTD9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393387;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=T5y34QEu92KDnKWZbW/LayRee9J5CpbCviI3z/xoEIM=;
	b=LcqElTmStrFTCLhY7ChvNMYXIGj8VWwLRPWiXZvZsYQLryY41iRjbRF3uRjHyuL+JmTL
	 1PeD6dHQgzDJtWYdCKwASAJ10PUIvEPDghozp05BG9Nw4kwR6XBUnLCI3/oMzkbYL1p7v
	 3o2PlawAFG0vRJtmMkJ61DSlU1nhel9vNXXQy6ORILykqsk7tEiv3T/ydlTbzlt4VESqP
	 H0VETnqd2mB/AW6q8c/wsyRuuzs2niGAyugYqQp2R4+TE8fkYVdyvLnKZguGrxGl7b0cs
	 8hWaj/S3jzRfOPKCqrupuXYhNSMN8BpsDfUGcG+/Up2hHO0d6lIgmuIxGMbil09HNsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FB7cGbhX;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C76606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 14:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FB7cGbhX
DKIM2-Signature:  i=1; m=1; t=1796393384;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:bbAbhKWxPinJBsWup4upvjjiHgrW
   UAUsBWE+bZ6SbaXjD4MS6GcVF9JoDJCGRy7axoA+wd93+LJ80ZO7Tj4Hf9yQDnXDS9iDlz5rTb6
   FA0rNendQukmXK25i8tNzeP1j793ZHH0hfQqEuP8/9vbc+6tXR5JeLj5ovCF+X+T5w3rhnmJ92s
   H5vDDd2LR5YUmMAtuPOjYp3AkWfiOJP5vdMr21n4FJQJTu+D8KYgKpz1LDhqZU/M1aN4D4E7qgN
   bk/IBdZSQQpxV23ZsNEVybvssJVQw+l2FKUw8eI92Z4JYBSyLQkRuG6RqTyz9JOsvW+J9shyQkD
   22OPqVsvq9GRkw==;
Message-Instance:  m=1;
 h=sha256:
   GAn1YU+CKhprRuUCP/+ptPYVaR2BfZeKyN33xni5KYY=:
   T5y34QEu92KDnKWZbW/LayRee9J5CpbCviI3z/xoEIM=,
  sha512:
   felHifxxiqN2zOjWGgjFxH2SKN6Epxpn0KZKoqiWbxdckYWVBVV0rzgKF8zo09Aa/zO0xHj5pw9skI2LJ8Ed8A==:
   4HC0Vn0F4PfbEeucgYuYuc5SlnH1w1pi43+io+V0lwrJFoW6Q8nAhJy9f6skwHJAOdjJLYhuEBsDIgqCX/4Z2w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796393384; x=1796998184;
	i=johannes.schindelin@gmx.de;
	bh=T5y34QEu92KDnKWZbW/LayRee9J5CpbCviI3z/xoEIM=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=FB7cGbhXchPUM98dYT+0TwUP2RvpcJmZnW1+SUl6mV9YBgLecYQiW2c7bem81iTy
	 gYTjvfW9a7Ifzeuqtef4FVdMijZCWN6o8QS7kdNEIJSdOBjWBSgD4CKWMOD856CZF
	 +4i+HpmWmSv6KCcEPOACEWqjJVhGLIhWN2D3aJIjDeaDKcidXpDsh2ZYgkZx/jJnf
	 9wFxN3XvVLW3hdveABzx1gOX4NT40bbUmdAtuspxLr+Dl0OQIvsrJobHURM3K5jHg
	 qtFpPQwWucO0gNozgjx5GjS/Qbc0OV4hgATiLuq4vm/Jx/JGNgtE/zZjOJoGgjXKp
	 K86/1VOPxUx+sS1xKQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M4b1y-1xa2Ta00Os-008SkS; Fri, 04
 Dec 2026 15:09:40 +0100
Date: Fri, 4 Dec 2026 15:09:38 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Harald Nordgren <haraldnordgren@gmail.com>
cc: Johannes Schindelin via GitGitGadget <gitgitgadget@gmail.com>, 
    git@vger.kernel.org
Subject: Re: [PATCH 0/5] Address overflows pointed out by Coverity
In-Reply-To: <CAHwyqnU3Y+kGOB7-E73dr53OV8dTcjNzZWU0jYSLf14=j4Ygmw@mail.gmail.com>
Message-ID: <8f63ae83-bcb7-c05c-e80a-f99b219672ff@gmx.de>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com> <CAHwyqnU3Y+kGOB7-E73dr53OV8dTcjNzZWU0jYSLf14=j4Ygmw@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Provags-ID: V03:K1:so940VFojT4d6/t3yFmqt9eu5o4EJUFvFhCNi74uL9CcFTxvN1t
 FCAVE1y0Atj8cgApNb5ltfTE1Z2KP76AtbSc76lXzgD1vqYZG62lCv1Kvc6H0nuYu+gmHrj
 MwNMPGad2xJxr3+mcuej3vZsifeGH1WBSVv2amoHN0xwp7dHxQF9umfgxO9y9ZKIILa384P
 ygCv6DlsygZihnD6f43pQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0dGcXNnsc2Y=;Xd/KK4MhktUKCnzC/MjMkOAoiW8
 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
 9Kqktba6VEKz8pZ4/DXPXpWutZe1I=
Content-Transfer-Encoding: quoted-printable

Hi Harald,

On Fri, 16 Oct 2026, Harald Nordgren wrote:

> > This patch series is part of my effort to bring Git for Windows' Cover=
ity
> > reports down to zero; Previous patch series have been merged in 347fe8=
a91b5
> > (Merge branch 'js/coverity-fixes', 2026-07-16), 0b75ef5168c (Merge bra=
nch
> > 'js/coverity-fixes-null-safety', 2026-07-19), fcc8c931b53 (Merge branc=
h
> > 'js/coverity-unchecked-returns-fix', 2026-08-24) and 8bc9c7fcfd8 (Merg=
e
> > branch 'js/coverity-fixes', 2026-10-03).
>=20
> Nice! Can Coverty run as part of GitHub CI?

Way ahead of you: a56b6230d0b (ci: add a GitHub workflow to submit
Coverity scans, 2023-09-25).

Ciao,
Johannes

> If so, once we have it down to zero, we can enable it to stop issues
> from creeping back in over time.

Trouble is: nobody looks at those. And the reports cannot be made public
anyway.

>=20
>=20
> Harald
>=20
