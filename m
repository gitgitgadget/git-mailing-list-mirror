Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308970;
	b=Xr8QnUFYWr7hwtmM6nzd4oG8vjCg3XnbK8cCMnQhV605vi3F91Y1O36xfoTDIJ5K1DmQ
	 cbR265NRaUae3WM5BbjFBVHVj27rBiFLA/7sGiA6eJ+if2DqK7HNRwuUv07Ob6ZaTTEoZ
	 BBxSnNotnk+ANLxv0oa+anjPYsauTronYhHquKDWFYwv2GH3N/v+KnywYSRoTcycfGB+x
	 WTkfWFNe6CBDA8ReSv8rxvBr0w/BQUw2lK1WhpasOebdm63HoNsdmjy7mu5x3ytYv/BWL
	 eocCXkFRH4yoXTn0bOaQ8WnRLIIcLIwbIhFxe2FFxViRbihWbgWHSBRmq6LU6iDZb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308970;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=32VjbrtxSRTo726VjxUNOA2mabsWJc1ZbWeOEv2uq40=;
	b=XI+QWO1dlJ1DHsBAINw3FqOJVJyVAzJL/i5lT5sPWjWnc09jtsEH0ETuZLqVBk+dFOGC
	 BlBVvN5HGrEGdrH8qSQaAzDfzQrRgJEy8W/VK3+8hrz44IZ/h8v1AoeITc81jiMnsH9JZ
	 peTBNiOYEbx0UghfGmV5YPMprBaQ2Fz7VM8ZSD/rX0hJsimCL0ysFHTHP5XQrVdM+mye+
	 GfYAkgORIvvVA5NLWGN6BqrV5lT1Iqm8Raju+Cz+kTbYcespONZxf4XRbp4zQNuu6ZN8W
	 pFvgR2pG4LR7YI/sf+HIPbddUOArDZBq8BS631Gnxc20AOUU8UDLruSZULhaE67uvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=II3sV6V6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="IRhyiPj/";
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73712606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73712606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=II3sV6V6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IRhyiPj/
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BF01F140010E
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 23:29:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Mon, 14 Dec 2026 23:29:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797308968;
	 x=1797395368; bh=32VjbrtxSRTo726VjxUNOA2mabsWJc1ZbWeOEv2uq40=; b=
	II3sV6V6AHH2eaOvHjXIUeifO9amkSV3TJ0q4X3GrVagCzi12yOgJplOydw56r0+
	1iNOvVqlFrasvhbc6MuSYwmAB6aC5BN2BupfCgDGK0T57yZII3MyMEgiBEJzirw8
	4sP/uc/QLO7lSx8medzhOsNVpZ8Oih5A9zL/kHjnOR84/nYAMxVr5SW8XuLSyHsD
	aFV6MILFJ3SX9sf6Tb6JraOYK0a/B1cEz8dVYakrjWdUm6RiMyCm2SfXk7Uql4NH
	bqVxscwD02jKimr2paq3imNNtJfvV1Cpe1j0h7CStOMswUhjoEao4ygLPvWV4Yr8
	zek76+tgkkZwIPROEEgdEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797308968; x=
	1797395368; bh=32VjbrtxSRTo726VjxUNOA2mabsWJc1ZbWeOEv2uq40=; b=I
	RhyiPj/8Dy+QlwLWCjyuQEmhFRg1T3lxMlYfXQIsdlMybDgxhQie9bNw5p1O6+1M
	8ajXSSuD2Tu3TF5QgtAMgVjGC+FvgUi+qehQtrVwzIn8sxUt5pOPbwQ2cD3sVfUi
	5Zr0o/Z20vQft9osGqBhe1YvyXB56XhYtoxes8A5TaweUjdwlp3+Evak8PP6KXGn
	qc/fNbtl3aJVvQ3WkAe19A28EypUGzW7m2X8KNO0s7xdtvZrpLuN8IXWHxte3UCm
	aunJCRoiAAC53GVlvmmIgyhCaQWQZJUhRNdvoXzW0hPSxUUxeR1NvJgSBBuyu4TL
	h+k5A6UJn3bLwKEaYp9Rg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797308968; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BolPOPVIf1ADQPTHG/GE4tDfhN5y0T2V5KjwcUk0d7dVJpy
	xgFaUGWP7GHw9zo27vlC1PNaXBQ3pI7/0euEaLegSJPx4BZeRP6Zf95CIUx0s3iF
	9pYqyd6LFOPaZ7hsOZ7cPzytMTKUnaMlEsHt15AzkK1kkgCNPPxBa1U93MgnV1z1
	w5K2lq9pm/5SfS3TTb/tj+wEZh7aGEP3zVyHr9eetJuSXbIiFtgtIkqfNWK8QfXB
	5kqvlwDPYonKpplhr4m+pjBs3T1kZll8OZ05oytPCnxY2hld0o8DX0JXfN6H3Kj0
	VsbtyI/uPUAAL7vX3ydry6grEaSeaZGkePnIKlw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:XDmlSzAGR+6sTNufIfvAWPK6pJ7naqBLCRAwwunHCPg=:W12rK8CDLWDystK6ApGzBr9vDchS3BGg3J7XOTXoa6M=;
X-ME-Sender: <xms:KMIga1PKTL8yLDx_fX1ymQx8NG3IPWwqTrjZbcrA79nLCEdixa7EYw>
    <xme:KMIga6iXsCJKZp-kdf7uteC7eib21s5rWd7tRtwwAEc20Iq6lDUyOi_V5H_EvuJeP
    A11QHnhBCVPKpkSI6YNWBgPxC8tVR7UbSw_nHCfGNyHER1u6H49rNI>
X-ME-Received: <xmr:KMIga35Xb3PzwmYtolTmYrG1hXmYy1o1OrGB8Fo86Eqytg3lG5bAtJETeCw44xtrK5y-WcoagzAnuI1dXZhr-gtDCQY2bwT5FA>
X-ME-Proxy-Cause: dmFkZTEVI+DUf2VPvsYor8bsv0ewrGXJ5n48kLqW3dZHOZZevvFt5p/ZeTVZVkJQu4oN8M
    dnNJc6GoDUrzaA8fZ3OoajCfG2vqOrP4mBKlkgf4qMDuih5cNkZP/msGP0LEDYqZZLm8yJ
    BxYV7zWR5wkzcyNIvEsVSuS5SBTaxeew3om+JSbi2QhLxdg3Vq7zxqjY4BkmYDvXZPcyrr
    aPQoZQYg9I6nwfNQZJnYNRyIOKhrm/hj530a0V09O5TVVnUjBcgHKNsUKdeCoQNF3QDpE1
    RXtso/EjSxGScFS2EkK5t+4yKCuEHbA6RI/WNOtgbQCWKdwux8/PbTi07gmt/1pOA7hnI8
    bQGGaIy+qF8ysQr1D0mG7p+Au/RIt6VJEV5j4/HdZ0IueNliMl3BvqoZ9/joxrMZjIDrWZ
    8nxJ1Dr++29GGYq014I75WmTiTt1WmsUdjqzE3Fsx2TVqY6wIW3McWtLChb1dJeRfuL9kr
    tOyhz+hpTeqizxZSjsddMPcMaiAHPB4me2R/luZqQQNmjA4pOv/7mk+/X6lj4sI3v26MDT
    H2zOXhps/w5UiW9hPPd5zS54wwA79C2+OWDCL2vrm67FjNplXwIflqAaopxKhrjsZbNhGE
    CHserLb7Dgz53uUjxQcSVI9HruDZ1xc/Odz9uRG+I7OGRU0qaq+edv0wQDfQ
X-ME-Proxy: <xmx:KMIgax0quCgnqCkIxr_5jcSL7Y1D4iiWNbDa09nVy8-rtRv1Y7aLJQ>
    <xmx:KMIgayssfEZTa5ZlyluavdRT2xiGWe8yTK79tQLfdU7TpBp5dPcwAg>
    <xmx:KMIga34m06W6a84NDxYyE09X2-opMO57a4tFzYOTL0mVyyEOVeK1YQ>
    <xmx:KMIga-eTq9hihwICuGGL6Y0ROnaN93ZauvVJpn4odYM3k6ed17QMzQ>
    <xmx:KMIga0UvedIthyaibf27nwQRU3fGizW7QZuMu3KBBYXoavggrZSSrQ1R>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 23:29:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Nicolas Riebesel <nicolas@adamatec.com>
Cc: Abhishek Agarwal <agab0323@gmail.com>,  git@vger.kernel.org,  Patrick
 Steinhardt <ps@pks.im>,  Paul Tarjan <github@paulisageek.com>,  Erik
 Cervin-Edin <erik@cervined.in>,  John Mellor <johnme@google.com>,  Dirk
 Gouders <dirk@gouders.net>
Subject: Re: [PATCH v2 0/5] fsmonitor: fix rename handling in the Linux
 listener
In-Reply-To: <295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com> (Nicolas
	Riebesel's message of "Mon, 14 Dec 2026 14:02:17 +0100")
References: <20261206070045.12607-1-agab0323@gmail.com>
	<20261210145455.1460923-1-agab0323@gmail.com>
	<295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com>
Date: Tue, 15 Dec 2026 13:29:26 +0900
Message-ID: <xmqqtskf415l.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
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
Content-Transfer-Encoding: 8bit

Nicolas Riebesel <nicolas@adamatec.com> writes:

> On 10/12/2026 15:54, Abhishek Agarwal wrote:
>  >  4/5 When a renamed directory cannot be watched, for example because
>  >      the inotify watch limit is reached, the listener only traced it
>  >      and went on, and changes in that directory were missed. It now
>  >      shuts down, as it already does for a new directory, so that
>  >      clients fall back to a full scan. There is no test. I checked it
>  >      by faking ENOSPC in add_watch() for the new path.
>
> Thanks, this and the other changes address all my comments on v1.
>
> For 4/5, a test seems possible after all: since Linux 5.11 the inotify
> limits are per user namespace, and an unprivileged user can lower them
> in a namespace of its own. Starting only the daemon under "unshare -Ur",
> setting /proc/sys/user/max_inotify_watches to the number of watches it
> has, and then moving a directory in from outside makes add_watch() fail
> with ENOSPC without affecting anything else. I have a rough prototype
> of such a t7527 test: it passes with the series and fails without 4/5,
> where the edit in the moved directory is missed. It needs unshare and
> unprivileged user namespaces, so it would be skipped on many systems,
> including GitHub's Ubuntu runners. If you think it is worth having, I
> can clean it up and send it as a patch on top of the series.
>
>  >  5/5 A pending rename now remembers the watch descriptor instead of the
>  >      path, so that rename_dir() finds the same watch as
>  >      add_dir_rename(), even if other events come between the two halves
>  >      of a rename. This is only hardening and has no test, so I am fine
>  >      with dropping it if it does not seem worth it.
>
> I would keep it: it is small, and simpler to follow than the lookup by
> path.
>
> I tested v2 on top of 566b6997dd (Git 2.98-rc0) on NixOS, x86_64,
> Linux 6.18.63: t7527 passes (74/74), and without the fixes exactly the
> four new tests fail. My reproduction of the original problem (edits
> below a renamed directory, also nested and after a second rename) now
> matches a full scan.
>
> For the whole series:
>
> Tested-by: Nicolas Riebesel <nicolas@adamatec.com>

Thanks both for writing, reviewing, and testing.
