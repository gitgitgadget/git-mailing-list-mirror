Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797367;
	b=GJQM3/4/gjBVdOTS4Q3GUN1l5U4L9dplymrHAYuRJ+JyWlT1QTtPZCi4J3KoeFBvRAdp
	 iicmCzlx9Fu9ylSnXfWba7FK0rIaZEc2BBpwoPWNIQVVh4cT+vZuh3BNEmwUMSsGJUIu2
	 K3kTHjmSo4CcEYd+aVYGQ3KkX06dMFRKN639PbRLEK5+eZ1/cCU/BUIsmIVLCeV+/i3LH
	 XP2W/FIL7kqmasIlMpAGxwrQ1mF+TfQdsNHaKrkL6uieDiwmhScEeu1JssxexAgVB9IEw
	 U2j516pd1j5BlxYuk2scgUpWd8020yE/ezB8yimYMSmephQDnI9lGRIqXNND7u7oUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797367;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=UYNeKdYZGtRxHgsOIbwuXcpyuwqmWBuLt7BngWu+SnI=;
	b=xlYwTv5mXSXRUHBBNfn72lAPM6aR/2/iFVHrE8XlDNIdvO7jSLsg7OsoW+fmfgyXE9Uc
	 sLOXS0IUlxcREMPgkguDl9DUuR6lkul6fAKBcmFd4jmdMpDsHqY/ZLaTkCBvP6P9i7Kei
	 VXyhp7YxJqT3qIX7frAMLecQlz9Nw8dP5LskQgTNUbEM4QU0d/kwSvsh9i1oNb/Uzhvk0
	 TYRY0zxle1aNqBnAskmd/yEHq1EkXA7dHorP6/e8w6XKMPHCAolSFRRAJYzJCB9ev53IQ
	 gB1oDkrn9V+ccMZHzcmrliAWH3w/59DDee6CMBSW9kMk7e8tMHP7fUzlgx9NYp1EAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=N+AUhWa0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vwNLCA10;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1F5606A320
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 06:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1F5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=N+AUhWa0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vwNLCA10
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C23A17A019D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 01:22:45 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 01:22:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796797365; x=1796883765; bh=UYNeKdYZGt
	RxHgsOIbwuXcpyuwqmWBuLt7BngWu+SnI=; b=N+AUhWa0R68pj3V8SUNkUCwc+z
	z5QOeHwU0ROFZG6Tni3H+h3KId3w/4gSKHdlFdSmjFW6BNrZ7AY8vSHYVui1RYE9
	3/wrdJblBxVIDE6X54LVYcbkTf/BcetxlBHoO+3Hz3YGGgHVo7KXAI4eu9vPkL3h
	U9Dfy5Pl+5jwxY3dJpObt0IKdQ5CS9PokltgWgfze3dhQrVlc35Utmq29nrO/fcB
	LZAzmIbxFvUBfLFXkXIT856Ow+GRYe72gdDNfar8oSvWHvfQJRj8S6i76LF3Be1P
	BoyZm7Cl0uPBy2U9q0PYC+YsCO8LJLzfYfIvY0tcFXB4k3elA3oApS3NHofg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796797365; x=1796883765; bh=UYNeKdYZGtRxHgsOIbwuXcpyuwqmWBuLt7B
	ngWu+SnI=; b=vwNLCA10jMGYBtJfZFDoj01prMMw7k3dS8mj7hhsS9p+MphGO2/
	aWa4dwKftbbzg91dfWzxRa/LBBZfvIzr04h/OGOCcTcUFcR72Fyhg3vYy6y7WQlZ
	7D1ZieJ5OpdqAix8f7tsqbkXvpyyYqRuUUqceIe/YocJ7rJHJDwGHWkTBeqBqWt8
	AiTuGjZjvjZ99N9tB21/sp4/wMP8Qujg0pCVOh5YxIXoLUhHK+JZFUn3Xhnd3tW+
	W7M+EHfJL+4su2xW3EocSRHS0OPkVOYWhLxcVMi2kcKYKULjnPXu1lF5QXTnzxEy
	pqZdXvlHFdWpaIzZ5w7pTHNGfzoC29smgnQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796797365; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HHzgERFzv4VJZdgJ+qUr/djPqNV77TCADIXAm2SCVWNBGvk
	Eu/K4aW/MfZph2cpIUsK2q5piCSYpVICaH+G6Nw9DHTmZdozCL+OpIq7UaxFk0NF
	Dr4wg0fe+WclrCQryD0q2cr7lYyvV0tWHlGYLWtxq354GJ/u/w1hnU7thA7Ii3ct
	1Uno5kzrguObut7Zs0XLWbPteYgEZnL9CRmDR7F5dSek6lMNH7gckNEXY0bnUPjn
	IEEDNxmpEyfQlfVweHDejPiaya78Q+AafIxCbmxP0Tv24sn3/v2sr+OV22rhLjkm
	Z1zxwIWzAF1/Gjm42OBgnpXrkZTkwl5DN0eIvag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2yCfRu2W87WjeyvyUDiTuMvSSY0gZA1PgLTIvR1uXKk=:1nxn7MsDXqym14u420GuJSVjxFZ1lBUknfk9Fu2dIW8=;
X-ME-Sender: <xms:tfMYa984nxtOMqjBUEgP0p2J9m33Se0kQZlynx8g1Oy77_2RHRIkZQ>
    <xme:tfMYa1bS6JYS7fhtPfM02ysSzDWMG9HCRRHoW94oUnbn4VcZJhwSV7LrSdPbJs48-
    XTldWLg2hr99JAbbIqkLincpFuMCA6NbLN6vgNZClOuC5XvokwlB8Q>
X-ME-Received: <xmr:tfMYa00tJjKaT_7ImmL3tEBd94-FlvZUwRmFswlYv_FOsPbmDAJ2asxprsC93Ki_y_IFyUb5qjHOO1WRFn4xtLLgquK_bek1v1nR>
X-ME-Proxy-Cause: dmFkZTF4rxHpTpj3a4TY2BssLf0xUmYCWxepusenRfVGGOFxus5NphZNVVOeR0nqpZ04R9
    w+1tATtiHepETjYHULtCex+C+5SB9saiXuAxUWZAg+t3DTg9x5TyhsLgyiQ5q3EZPJgZHs
    TOUjLmfZT+jqJrx46tKSoCwAQhEEkZBQWcFv4zW/ZivvPFueQiUhCK3LiIwsJG4CpvDnD/
    6d6YODH5vwKpJ0NAD254wcFAyoGeQePTGvMuZuvI0KD6LObvlO2uwpyTTZcDk3kH0arAKH
    B43TIU3NLcoWp/PcLhzM78xpuXTURqKPkzZw38Fw/PIyxX7xG2WdMAIqVx4IwvPotytYb+
    MxTOSbdMd/VJOxZlbRJofeVz11yf5DVyGDxNtYYIPsaW0Ta8+Jqshtyn78y5UNPh1x+RA+
    Oi73MIzFKoUtc+rb1dNWrN5xTF0RR0yuvM1NdLyElHgV+CGerlYXaae8XyVqT/H2nuF2XD
    cp250PVqx1D4ycrR91CRmjparYD/9L81/0D3zj1DAd7GAOCJq8wnjxWM4cDUtsvgZXseb6
    qLXQUF5MN82qHh7kYC4eYudWq17s87DVAwWCK/9Cs7Lzw54ZKPI2j8MDiK7rkVzWy63LLw
    Foqs5UkzCHkd5pbEYJEBE0xPQEQyPuTKs9R9HXp133s+OPasqqVmT+AyD4kQ
X-ME-Proxy: <xmx:tfMYa4bn3RMvKOLJBnaBOml_5_gsiB2jLEt9l4cz9GXTaQxemloLLw>
    <xmx:tfMYa0LHe93X_bTecCNXXP_EwaZ84mvZdRsNhlabwHWMjMeGOYGmUg>
    <xmx:tfMYa_FBwf7nGngVDxzOx9nYQiM1Y7bzWsh8SCykSqtM4AvZjFz48g>
    <xmx:tfMYazsQvO_fRWVBpAsyiZTFWgFbaMRSBSCN8KF44hZ5Hxm23WC08A>
    <xmx:tfMYa_AeAo-1YzSYsDfwXqvWgWFyJYlkGMSMFMGXwc0rHj-gEJIx-mDT>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 01:22:44 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Julian Maurin via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Julian Maurin
 <julian.maurin.dev+github@proton.me>,  Julian Maurin
 <julian.maurin.dev@proton.me>
Subject: Re: [PATCH] remote-curl: match option names exactly
In-Reply-To: <pull.2356.git.1796737236039.gitgitgadget@gmail.com> (Julian
	Maurin via GitGitGadget's message of "Tue, 08 Dec 2026 13:40:36
	+0000")
References: <pull.2356.git.1796737236039.gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 15:22:43 +0900
Message-ID: <xmqqse07t1l8.fsf@gitster.g>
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

"Julian Maurin via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Julian Maurin <julian.maurin.dev@proton.me>
>
> Since a3da6948c3 (remote-curl: avoid assigning string constant to
> non-const variable, 2024-06-07), set_option() is given the option name
> as a pointer and a length, and compares it with
> strncmp(name, "<option>", namelen). That only checks the first namelen
> bytes of the known name, so any prefix of it matches: "option th false"
> turns off thin packs, and an empty name is taken as "verbosity".
>
> Git itself always sends full option names, so this has no effect in
> practice. Compare with xstrncmpz() instead, which also requires the
> known name to end where the given one does, so that the helper answers
> "unsupported" to a name it does not know.
> ...
>  remote-curl.c              | 44 +++++++++++++++++++-------------------
>  t/t5550-http-fetch-dumb.sh | 14 ++++++++++++
>  2 files changed, 36 insertions(+), 22 deletions(-)
>
> diff --git a/remote-curl.c b/remote-curl.c
> index 7e5917493d..77b97c5f03 100644
> --- a/remote-curl.c
> +++ b/remote-curl.c
> @@ -63,7 +63,7 @@ static struct string_list cas_options = STRING_LIST_INIT_DUP;
>  
>  static int set_option(const char *name, size_t namelen, const char *value)
>  {
> -	if (!strncmp(name, "verbosity", namelen)) {
> +	if (!xstrncmpz("verbosity", name, namelen)) {
>  		char *end;
>  		int v = strtol(value, &end, 10);
>  		if (value == end || *end)

In cmd_main() of remote-curl.c, the "option " parser splits the input
line using strchrnul(arg, ' '), computes arglen as value - arg, and
passes (arg, arglen, value) to set_option().  Because strchrnul() stops
at either a space or a NUL byte, the slice name[0..namelen-1] cannot
contain any embedded NUL, and name[namelen] is typically a space when a
value is given.

xstrncmpz() introduced by 14570dc67d (wrapper: add function to compare
strings with different NUL termination, 2020-05-25) indeed smells like
it was designed exactly for this use case.  <name, namelen> is the token
that followed "option ", and xstrncmpz() insists that

 (1) name[0..namelen-1] matches the first namelen bytes of "verbosity", and
 (2) "verbosity" is exactly namelen bytes long.

which is exactly what we want.

The remaining branches in set_option() apply the same mechanical
replacement across every option check, leaving no other strncmp() calls
in remote-curl.c, so unknown or abbreviated names fall through to
returning 1 ("unsupported").  Good.

Looking good.  Let me mark the topic as ready for 'next'.  Thanks.
