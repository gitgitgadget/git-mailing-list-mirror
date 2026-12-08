Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698673;
	b=lyzTqAKscwAw0MoYfnOyD+Zko6/KkmIIewFnZxWDRSvA0VTwEDSf0oFuksIuPI8Ph+iu
	 mQHzasLqnXO7/ueYc+PhwoVerKTvVbDZgPiVT6y46uTB+0hlDc+Fy2FvIeiMEi2pOSVkL
	 nCFGmqnL2tP5+F3Q1f20VORA6XKqRVWbstHY9dOvSfe5ac19Br2nOdf9rvnLSlLJCWPF+
	 TVptPO8/pZPqqNlPnVxN/crjNIoY5Cp6Nmm6aLGkrXQaavk0pXjMD0XBrcqIsS8MtMXoF
	 m44AXu7Dtv6/fq1BryCl3NeIapjwkeyuTQ4/5vvZ96oHDudodmCuTBeR/ew16cjkC7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698673;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=2BSDRXkVmzFY5c6nbaUs/GZDAMElPSgFQQS45U3SS2s=;
	b=c+VfxD+koJsn/z8+2w6iuuY/RGN38d0A58fQjVlrxzy8E4xVG8lFoVbhcZH6kWpYf0Uu
	 ME5hwRzZFCcuH9v3HeeycNVlT0cEhV1EeHSPGm9r6vP2exEuP3EQOlCuA/1CYLcuGR01+
	 Jst1svrRVaSwP6W36E/6ZJ2vfioEh4MWmQ9walb473cVf9e61A8K7qBmNPIhVAtSLZdr6
	 8mhVxmzkNaJNNsb8oHN3509ZMRGxv5n640anJ3RblxXE5mAbyRUHouy7M3jT9X3rx2o15
	 undn2wEkfXtz+hMWEr9/odIDjv4q7izrZplRG0lkb1PWUoLxMkByVWJq8Or+I1gH5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=Zkm6jB4q;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81AD606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=Zkm6jB4q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796698671; bh=+3DFFSbdYjZOKDqJ+6vPUik4SeaIG7qm0vlI2ckbK54=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=Zkm6jB4q6+OHS2xHdcTLVCRiTBsVUAvAif7zQriI3jdk2XGj17M44CHPEELzysLFP
	 fFtlAtmBJrOWqW5fsW57bUidchh3mGWaqW6+/LOZ3b7mTbBp49BzVskFxrVwFE7Ocg
	 VDvuVRldJC2Ct0IOUNs/MRjZggIO1psaNRVPlG4I=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id D91E76419C;
	Tue,  8 Dec 2026 02:57:51 +0000 (UTC)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:57:28 -0500
Message-Id: <DNF0IKL0B0WY.1OQPA4G9CW9TR@lfurio.us>
Subject: Re: [PATCH] doc: gitignore: rejoin related paragraphs
Cc: <git@vger.kernel.org>
To: "Junio C Hamano" <gitster@pobox.com>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261128071613.3386188-1-m@lfurio.us>
 <xmqq4id0qlze.fsf@gitster.g> <DN7KWQHLF7Q2.84SK0XQELPSU@lfurio.us>
 <xmqqa4mif1s0.fsf@gitster.g>
In-Reply-To: <xmqqa4mif1s0.fsf@gitster.g>

On Sun Dec 6, 2026 at 6:05 PM EST, Junio C Hamano wrote:
> "Matt Hunter" <m@lfurio.us> writes:
>
>> The thing that got me to prepare a patch in the first place was the
>> jarring experience of reading (5) while bullet (2) was falling out of
>> prominence in my brain, due to being multiple paragraphs up at that
>> point.  Though, your suggestion should make _this_ better as well.
>
> The rule before the trailing slash got in the picture was a lot
> simpler to explain.
>
> A pattern that has a slash anywhere is relative to where the
> .gitignore file is [*1*].
>
> The trailing slash is only about marking the pattern to match with
> only directories, so it would not affect the above rule.  But
> because we do not explicitly say that the trailing slash is not
> really a part of a pattern that matches the pathnames [*2*], we
> ended up with a rather awkward phrasing in these documents.

That makes sense.  And yeah, maybe the phrasing around trailing slashes
could be made clearer, though I don't have any changes to throw out at
the moment.

Thanks for this bit of historical context, as well as the review(s) on
this simple patch.

>
> [Footnotes]
>
> *1* You can draw a distant parallel to a comparison between
>     "bin/hello" given on the command line (which only checks the
>     ./bin/hello file) and "hello" given on the command line (looked
>     for in the directories listed on $PATH).
>
> *2* An entry "a/" in the .gitignore file matches a directory "a",
>     even though the name of the directory does not have a trailing
>     slash.  We could have used a different notation other than the
>     "trailing slash" to mark a pattern as "matching directory only"
>     and it might have been better, because there is no way to mark a
>     pattern as "matching non-directory only" as things stand.
