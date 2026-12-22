Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976102;
	b=xrRtbap/Hg0kct/va06250CXWZ4o620VE5UmnS0IuMG5D/nMnVaWoO9U+0P1VkgIchA8
	 84o/cjolMj5QhDs7EB/42BAsfl+qxyretLdNP0pW+Sm8GiSYS3MnfZ5+LA+0GickCywnc
	 bbc02+9d5uroiXZ28xwifLJ0glAb5ZrjPlTJBP2iI9JCQ9uapVGXaiIwQpObH0Wdzd+OB
	 Z80kRJVray/GIyZt496pb55udve//1W+zjY4Cl0AxwGBgFA8KaMsXgYdHsdmF/0a0eNxK
	 LdLjODjcAUJ4ivwKI/gr367A4Pt0+KTdxQgiRdeDko25nNAVjs3Wbe9AGNWoMUeApcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=LSmmj8nyqMy3g0R9mF9oAjRB7ES0hd6+kOl/LKiyXjw=;
	b=gvpUxgPvunBGp5YCmpw06hATXwlNIbjJQOv0ecmrWbMuGD87N3VDPYBnVNK+2SHB0Y8z
	 MPQrjxRG5S3fvlTdIhrKZDOjAMPjCoo/A+mKj+BBlBTHBriGlTP+SnoFpb+piV7LqWJF4
	 LUSIcsve28Cch2X+EdYivcHH7N3QJPm0IDemjmu+gLXV5Js1knGqdtPHH9jHqpmqsD4DJ
	 Z8W2E6f0J2N6T01vyUO88DDjsIkqD273yqntzMNVFn2QgJvMSdQT52SrRKMQ1RjyyQfOX
	 CmY72Ze82xhp8Pin6MzZgq8wcyFwsd3A6fALQXi65tPMrGjEi0UsxhPgDMudRBmtKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ma8wSP+e;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IUtiX390;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2B2606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ma8wSP+e;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IUtiX390
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 7CDAB1D0019B
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:48:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 16:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797976101; x=1798062501; bh=LSmmj8nyqM
	y3g0R9mF9oAjRB7ES0hd6+kOl/LKiyXjw=; b=ma8wSP+ekyiGxP7GeWokLdDZSD
	u1RnD2EXG9qGEWQRPJgtM85OF8rYb7CAzzbqq0rGO+ethvU/kpUH14rcP2uc3tgw
	HqgS7g4Ve0xR5ReMxUnqT4DlMLFAJHaRu8NX4WfcXN1kugwCCJZGcoAN155CKcJ9
	kpJhINH3c+mhijy/jNzNIfUh+yABXZgnSa5SQWBkGfI4p5X0i1cXt03C7GHc6p4l
	Z4sAqNmS1VYZ6LHNUPWdu71mvU/iS4F/4+c2fKEj5KIedBgoK0Bql0ozq6FHjqzF
	p6yT0iIAJNLthoLdnDUdwXNsC4METHyA96CoGFHxb9X2cJeXMGsyVfSjGXyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797976101; x=1798062501; bh=LSmmj8nyqMy3g0R9mF9oAjRB7ES0hd6+kOl
	/LKiyXjw=; b=IUtiX3902Tv44KK64HWpxYqEhq6vMpFvzcV0NhAQJidKubCsBaz
	oshMqrl+xyqmaO7xrjYayoPgcjZcbeSlUrf4HHAwvuERlT4Lj64trzbupbD6Bxp5
	k8qvduzCGsQD15HXACBB5AqbFlCSPc+QjMrmMEpUMLWWeunwP0Dein3EGbsg8RSi
	WIu7GZFRBu/ndUm8mx3gEoaydQ/+3wZKzBYW8Yds/7pmHQifeXz2QJjADU4JanIK
	FBJROOQT3+OFe3F6HiMKF9quAbI8AIGA7k6/bkEPCwJWy4EL6AI481r+BfxUzkHp
	wYjwshmI6XNZUC/Q4PdgH+6HGn2qNC8XW7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797976101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:B2Cm3sApR91iu5w9Mjm/K/oyjkk90FksBkDwid+s9fJ3rT+
	f57IJkzfBfrp2MUBhllSYVcPKYXnG1eXcoyCrfO25jiFijW46i89y1gas2xoUbbb
	YsYzcFmip2TWO0c0wNcLrV/XhB8A4g1veHjFjBssrwCaFuJDvefNfnjGXylZBI6u
	lyXnHwlM/FWDpB97xKiWsPOGINCO1sYFjgzrUntWLBVBzZNRUmMrLeUGIfHqYzs1
	kSD6rbf6PQZdSRp/dqYae/Hm7Zr4A0FKG+EkKvImrr4dmaky34EWxRRlRIkZAt1Z
	Hlm4wsfWupDrKqHHzMOjOJMS/aNdq/6mcK5/BHw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/bguPLEDTGSb5HeeTsTb3wVNXvj4dvJL5AQb9Horuz8=:tYmCgP6GRx/iDAM+yXHrib719XtK3UoZOiidmtjtmes=;
X-ME-Sender: <xms:JfAqa1N9axTUNixU9WGO0lYRpdnyWM5qNkDBidvORSuf9BusceBOhw>
    <xme:JfAqa--uDyqQOOT9V1NpkWMzD2eljSWGWye91Y4GEJdApuMZxGniGqV42TVQyht4K
    ED3nCaChh7AoxQEN-tfhc3s_St6DHph4nSBCWz-nTMu9tL1NwJeGvo>
X-ME-Received: <xmr:JfAqa5RDFvQ7tWPt8-Q6OaoeEp1uWoa2QVZZjvIVpm8QI1Tb6EcFhUjAwJD4Ywb1vD0afLEQtCfxWLG6VoEnIvXpn89tJZRNbg>
X-ME-Proxy-Cause: dmFkZTEDZjBDibHGO8107UWC95x5pZEZd6ns5JTrAjDPzVJUcjaxaiQjk2NkzKzPW+2Dcf
    XXPz6JvyeMjm20clkpkPmU+/NTgBdPDjA665EanO11icnCRz5x2rWsw9lpWE63yoLrvWxB
    Pw5DhJ5/TMXaoX5b5hO3mu/hW7uY0H4z34LQ7c9wGmenzTfWfbOfrE+UnzEtuUyXeec03R
    q5Wn0WpbfdWsCl1Mn34abx4t3A+lvmMl9aroT/1KT5eaRQL5mYJ9T2I2th2Htq0GF87Ec/
    ix5/f0gjUy3La3GoXlniFjOhs8Ko6IdB3TdqdQYUWxiGTulHc1SVacEUZmefK7vyy00fV8
    l8GETaY9PBhLouBMBdMIDKZMd8mFkIA7pAqmSMWti5L2Zf2Lbi3rARLiqghLCiDHrbUs+l
    VmHQT1cMIC3lfK/31C4LjG8uyQ8V92YQuZFQsQ5RzxYEn1I8lFuXtU66x2510eSqTjGVU5
    13az5FvMxMkaZSFpe7KYm7EiUooIHFvnq1a8X5DPmnpK/rgG+lDQ7rIGlGgGL1QYAI2IiZ
    CgNjunTGCniigPSFUt0uMpQnyiZQR93fjNKHFgA5+kzHPoIzeILBB+lmsWu3UPk/EXaI89
    NkEp5w6vSCL7+EK9Hee8YmbRea+4imEaCkuQOSb/q1XZ5iPcHoDWU+BFiCGw
X-ME-Proxy: <xmx:JfAqawnMwWvoQNDzF3uEGq6qzJ2wpq6DJH1UmqU9eczG9F5Ud4ew_Q>
    <xmx:JfAqa5QrYZL9Thto3vDXNGXZgirVux67UC7CLo1PSWI61dGqE40w9w>
    <xmx:JfAqa-PTjHOaeZuOP88ahac5H4od2PRY4zHFgLg6RHwnVVvPjGA_Dg>
    <xmx:JfAqayU9g3BU3grTc5WTnmAiW6fEgBFxMcOseM2FI_22sz9_duBlZw>
    <xmx:JfAqa-qyR3ur1LiuuvINoz6jNCIhwFHuxWpRhuSbQU8FCTPcP4F7q5R8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 16:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH] grep: use memchr() to find the end of a line
In-Reply-To: <pull.2389.git.1797904985664.gitgitgadget@gmail.com> (Daniel
	Lockyer via GitGitGadget's message of "Tue, 22 Dec 2026 02:03:05
	+0000")
References: <pull.2389.git.1797904985664.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 06:48:19 +0900
Message-ID: <xmqq1p79t2ak.fsf@gitster.g>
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
Content-Type: text/plain

"Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Daniel Lockyer <hi@daniellockyer.com>
>
> Before matching a line against a pattern, grep_source_1() calls
> end_of_line() to find the next newline or the end of the buffer.
> For a simple pattern, look_ahead() can skip straight to the next
> line that might match.
>
> With -v, we want the lines that look_ahead() would skip, so we
> disable lookahead. To count non-matching lines, "git grep -v -c"
> therefore calls end_of_line() for every line. Its byte-by-byte
> loop scans the entire input.
>
> Use memchr() so libc can search several bytes at once. As before,
> leave the newline for the caller to consume. If the last line has
> no newline, return the end of the buffer with no bytes left.
>
> On git.git at 2b8f67cf0, I ran:
>
>   LC_ALL=C git grep --threads=1 -c -v zznomatchzz
>
> Median wall times over 16 interleaved runs per build (GCC 15.2
> -O2, without PCRE2, pinned to one CPU):
>
>   CPU              before      after    change
>   EPYC 9554P    143.18 ms  131.97 ms     -7.8%
>   EPYC 9575F    111.44 ms  106.29 ms     -4.6%

Nice.

> diff --git a/grep.c b/grep.c
> index f9a26e30b6..300b72ba91 100644
> --- a/grep.c
> +++ b/grep.c
> @@ -869,12 +869,13 @@ void free_grep_patterns(struct grep_opt *opt)
>  static const char *end_of_line(const char *cp, unsigned long *left)
>  {
>  	unsigned long l = *left;
> -	while (l && *cp != '\n') {
> -		l--;
> -		cp++;
>  	}
> -	*left = l;
> -	return cp;
>  }

We looped at most 'l' (initialized to *left) times until we see the
first LF.  Then we assigned the leftover loop count in *left and
returned where we stopped scanning.

> diff --git a/grep.c b/grep.c
> index f9a26e30b6..300b72ba91 100644
> --- a/grep.c
> +++ b/grep.c
> @@ -869,12 +869,13 @@ void free_grep_patterns(struct grep_opt *opt)
>  static const char *end_of_line(const char *cp, unsigned long *left)
>  {
>  	unsigned long l = *left;
> +	const char *nl = memchr(cp, '\n', l);

Of course, system/compiler supplied memchr() is designed to do the above
"loop" and should be tuned to do that efficiently.  We scan up to 'l'
bytes for the first LF, and ...


> +	if (nl) {

... if found, then (nl - cp) is the distance we would have scanned in
the original loop, and that is the number of bytes the original scan
would have consumed, so subtract it from 'l' and we assign it to *left.

There is no need to micro-optimize this to "*left -= (nl - cp);", I
presume.  The compiler should know better than we do for things like
this.

> +		*left = l - (nl - cp);

And we return the found location of LF.

> +		return nl;
>  	}

If we did not find it, on the other hand, we will run out of bytes, so
*left is cleared, and we return the pointer &cp[l].  Which is exactly
what the original did.

> +	*left = 0;
> +	return cp + l;
>  }

Looks good.
