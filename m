Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855720;
	b=OeySpySasv7RJyaT/LMc2pZaNDOgfAtmwanCDUHgWSttBtwsHV1/H9mTd4mL9k/n9P92
	 jOj0qeopDoJH2TvgtEv/bDZMn7wAqVZaGVvJIyNgh70B82um5jBhI9P7oF8XqFRUuIg64
	 KoH7zCkASYvtHZyWYBeTbtF8CF5XfXGJFbNpf9FUAsxQRmS+UXXSp4iyg2+1gTwQ6bA/W
	 +TFaU97K/Q+MK0F1n7eDEonihOVLsi5maU5W+ZHaaYtScgVFKm2qOyBmr5LHwI8Jonw/M
	 4x2Bw73PY0Xxb2yAgzpBnIL7ZV3aayNh30I0+IjO6dnUZqVnldwHUsrlSCYZAOi/+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855720;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sRv6e/yQRzvTAEb91huztIY7Z+DuOZ5JKv19A4Gwq7Y=;
	b=sxerUg7gkQQHU4LKrqssac4X/UWh9kMg/XPQdJkSKZatMoCtmMOVFemXyXEEi/7PCSkf
	 oLj9rA97qrC7HIowgbpnz42LU2keIRZJullX60WlBgJMHvRKmx8B0Ocw3U+dPEaJ/myps
	 GhxPPDiSsgDU8fBGfqQ9KmXkjKVEow3TfV+dH01emU4Md/vaalXHa3CfmhYCOrAGUoZum
	 sVjWGDHSuDQkZ1NtXbqWXge5hNi95cmR5kXS6tLPifZxnapimcvbIT5JTgS5d5HNyGZ7J
	 aROrHWB2qfBU042Vn1AxWQfknuCPwOeJMHW2uDTd9gDhBk7xMQLyT9sVtoAZjPCW1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="fZ8g7/SD";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1s3LQf0f;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8B0606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F8B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fZ8g7/SD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1s3LQf0f
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AAE697A015C
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:21:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 07:21:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797855718; x=1797942118; bh=sRv6e/yQRz
	vTAEb91huztIY7Z+DuOZ5JKv19A4Gwq7Y=; b=fZ8g7/SDxdDzVQ3NFtFvNctiID
	G/fQ+9v4ldnMDk5M4fUdzya08eFeunmvQnfTmzO7Vy6IMLIjkoE4j7kLT40zqy82
	lHERyo8WApTZhR42EX6kbmrddCeHI5++v3SHCqWRsabaNxzz/JFSC90jkBgSUbhI
	LzTFcP6S/mIE+BvIDBW1+19CgR5SQA7VdFjPE0fndt2GOrPuVFijfTKI6rz7Gd5O
	GlKn130tZmPSqwHtRflGy2mvTl5yesqHmc8OXEn5J61FZDv4nv0A394ZPE912xj7
	qcvkO7qkFaQv8P7gbWIXqKdJsZDEdWnFVBoPvftYZY7mOt/jk0EhdrMzU6Ig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797855718; x=1797942118; bh=sRv6e/yQRzvTAEb91huztIY7Z+DuOZ5JKv1
	9A4Gwq7Y=; b=1s3LQf0f0vNardbrtWfwiPrFfs5hUfR1AYjxOW5LZPvtyBLAEOw
	tICOeU2VdFdYjp5DfK0a5cQgYLGHjlpzhYd6BLTDtpR4ZH32M2PHjrQwqrMQZ+sj
	ZlvxQx8BGueITdOqu9+h+K0/UNehCxyuQs7GghLTRHY7RQQLHSUu983Jn8D7mR+U
	F/fGwO1mgz5ZX9i2p43kHcygXrSm+LSanFnmVcVOi2IvRZJ8KKIBwXstJNAoWhOR
	Uh2tfChBAGqyJQHbBE65mLv471F36FFyRTpHcbZeUOInm7S2r3uuOAYIBCDllGUZ
	+ANxn+287+Ly7rzF0KIfPv4Mea+lhXefOMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797855718; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KHaeKR/gAa59CHf7hW3oNXqiLmqvT6a3vJZYz5nDmVOEjMP
	MEvGULCSUhBiUYi3rB/XGbl4jvA0k39Fkv0l4XDKCTc5zxdbKG0aV0kcj2Z2Ehuw
	6JXjOGXTCIawU2FEeLJiesfMCE8sjGbOGg5FGH/uNAy1YeYAjztZER5cWwKsI8Fn
	CvOUeFK/2xjgZ+a0okA/L9MKNkjH5TNYszplvThJ3WrmaOkQRvSWqbprZ/bytYYD
	kNjtlSQ86epE6GZrxwcHGRvjKj7LPBYaoO9zpd/Xjjzi6i7ZDQp5TexEXWdWz4Np
	WPFsu4NNwu9KJp/IA0qEOV7uIJNr6hX+fAY5yqA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pTGJcIcUP317o8fqKUAc38+4AZ5gEpLCcgakvdJgauk=:Jrak4hIHJspJqIZdwhCXHkO4awV4fQ94UScniEIdqnM=;
X-ME-Sender: <xms:5hkpa51jq7VEtyP8UvRuO_SsPcVXk2h8hY_ab7yFd7DJAoDtdzuOWQ>
    <xme:5hkpazWAsoT5tCRIk48Mg8V9xASwQcnolY9P12WFCLOPrUGoHe8uS9kMjGDCIE_LE
    HFT9BN0HXp0-_M79Osz2-ZhTTpFnM9DmMHeEg8SyQrm2ou2ngkZ>
X-ME-Received: <xmr:5hkpazW41u4WHRH6zm90vNoOsbpjMif-P7_VCALR1CjoZlED-VADlw>
X-ME-Proxy-Cause: dmFkZTEspACnA7EsRAUNIwAN49DePmA4uTMEiWErfkZDQbJn610vVxe+YvR7d51fsgacpm
    1dn6F5xkhLfkor2sKK5ZIAOIF1lvtuBI98JFCTkyHsSFMBFXhZWe0KySB6yvXQhqtfmPlH
    l2/8iBMBxjo8zznps8tKRqkzASONIBJhrcH8mMUkzWjBWncni1LmpQiV0qqDnoZ9diWFoM
    aXv3rwh5MOhIGxZ2OancBjzYLM4izLCoMLT6r4pCSQfXO4Wh6Yl6tLZlM/mmj7i9boKiJc
    X66nh+Lyqq+d4mXd4bglSoGXF6C5LhESL7WfbGJWw+bkSLlvdABBrJw2BOsI8rR+mn9xg8
    8uaXDmA9WNkx90mejMiFQzMOyw55OuSRfvy8lknCs/9QYaR4uzji+Sq/QsGBTXpCpbtfxI
    vTF4CLxtKraYxEY5QB6/8VDqmsDvmV60xwUu2Zw1jkzBrFc025PYFLqgvel71BFMj+PRNU
    /dQ6FtqKOUsgB5OJNCAcqwDEEnlTwaebfW/dFpeNfvhxv9tuAJ4CK/W0ehyOpFxRJkFByK
    0dEHocPuPsNNy7UF+gwNgpJYLoNZ7MciV+WMveZLgLy71KaljKxgrtBgxMq1aAJw24pfj9
    enoEownO7QE17HuYd2/IfcsYuObL8oKdTQnGswZKRBWDxceyG32X16LU4fxQ
X-ME-Proxy: <xmx:5hkpayeIKcyZRRRPgJif_iCnQ5fJBY1LNOlY3_dfpKpCDpEoCLjLtA>
    <xmx:5hkpa8WDh54nQkEhx4cOzUcfCQHYBHO5q9btBeu2shXSu3O09OB2Xw>
    <xmx:5hkpa7cihf0RCizXwWptOU2l0VHM_yJ6dpLmHmotXqpx3CTAAOmqHg>
    <xmx:5hkpa4PywqT2oketAAhAeeEyRsZnRITRCKtx36Lc8blWxEWO4RTivw>
    <xmx:5hkpa-eqw7s56bBVBZtgi5WOnH6dhsmgsBVDrexiF9KnuohvQViGH1F8>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:21:57 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id fe5bca67 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:21:54 +0000 (UTC)
Date: Mon, 21 Dec 2026 13:21:51 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Zunnoor Awan <zunnoorawan@hotmail.com>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>,
	"Johannes.Schindelin@gmx.de" <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH] compat/regex: remove pure attribute that breaks
 character classes
Message-ID: <aykZ1sEE10CQ3s7D@pks.im>
References: <AM0PR02MB553840C67DCE1C80B842AFF2AB592@AM0PR02MB5538.eurprd02.prod.outlook.com>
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
Content-Disposition: inline
In-Reply-To: <AM0PR02MB553840C67DCE1C80B842AFF2AB592@AM0PR02MB5538.eurprd02.prod.outlook.com>

On Mon, Dec 21, 2026 at 07:42:48AM +0000, Zunnoor Awan wrote:
> re_string_fetch_byte_case() is marked pure, but it advances
> pstr->cur_idx.  A compiler that does not inline it can assume
> that the call leaves cur_idx unchanged, causing the loop in
> parse_bracket_symbol() to fail with REG_EBRACK when parsing
> character class names:
> 
>     $ make NO_REGEX=YesPlease CFLAGS="-g -O2 -fno-inline"
>     $ ./git grep -E '[[:digit:]]+'
>     fatal: command line, '[[:digit:]]+': Unmatched [ or [^
> 
> A build with the default CFLAGS (-g -O2) works correctly.

Interesting.

> Checked on GCC 16.2 and Clang 24 on x86_64 Ubuntu Linux.
> 
> Remove the incorrect pure attribute. glibc removed it for the
> same reason in 2ba92745c36e ("Fix up regcomp/regexec", 2011-12-30),
> and gnulib followed in 5a460138e9cb ("regex: merge glibc changes",
> 2012-02-07).

Yeah. I wanted to complain about the fact that this is vendored code,
but upstream did indeed fix this already.

> Before the change, t4018-diff-funcname.sh fails 291 of 307 tests
> and t4034-diff-words.sh fails 5 of 66. With the attribute removed,
> both test scripts pass fully.

I can indeed reproduce these failures with Clang 21.1.8:

  $ meson setup build-wo-inline --buildtype=release -Dc_args=-fno-inline \
        -Dregex=disabled
  $ meson test -C build-wo-inline
  ...
  Summary of Failures:

   446/1065 git:t4034-diff-words                               FAIL            3.37s   exit status 1
   569/1065 git:t4018-diff-funcname                            FAIL           15.45s   exit status 1
   911/1065 git:t8001-annotate                                 FAIL            2.60s   exit status 1
   927/1065 git:t8002-blame                                    FAIL            3.02s   exit status 1
   991/1065 git:t8012-blame-colors                             FAIL            2.83s   exit status 1

  Ok:                940
  Fail:              5
  Skipped:           120

Out of curiosity, how did you discover this issue?

> diff --git a/compat/regex/regex_internal.c b/compat/regex/regex_internal.c
> index 4a4f849629..48673742c8 100644
> --- a/compat/regex/regex_internal.c
> +++ b/compat/regex/regex_internal.c
> @@ -870,7 +870,7 @@ re_string_peek_byte_case (const re_string_t *pstr, int idx)
>  }
> 
>  static unsigned char
> -internal_function __attribute ((pure))
> +internal_function
>  re_string_fetch_byte_case (re_string_t *pstr)
>  {
>    if (BE (!pstr->mbs_allocated, 1))

The fix looks obviously correct and matches what upstream did.
Thanks!

Patrick
