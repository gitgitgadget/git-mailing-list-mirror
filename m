Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936906;
	b=10jXqS78eVvZbSKXopyOcG27QD+BKoRZvdFvP2Ai721BKry+niXeoSPURdrrOYClkgTS
	 5utXHEcwG11EXLfgXec0HdrZ34GTXKSAHhIYVvgKH0W/GspOxszoYWr5oEsxiq1+Jfx1t
	 dzTnBG8wwlcW9TGPOG7DOVMUK6iFqeRUN3Fa4D2LjaQnOkfGGtkMvGUGFAWlnNboJNT9W
	 i/CrYd/GCLERtKaOw1JETm2QbxN64jJladrT0WwEuNi9HRQ+tB2bifyKX7ogHLspFUaPb
	 m03puAp7/Gc0IrvMQyTDBICmnTp05XQiU/vaWXAyQT1kD7aFbfzEgCKK4aCe7W8D73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936906;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Date:Message-Id:
	 Subject:Cc:To:From:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To;
	bh=CY4pb5GAUWZAsfUAhZ9jMS1sP2MdAHdGCz0CT6ZOjeQ=;
	b=TXqRLZrjhuxHRbieEiaUuUf5ZGh273KWPE0i/xL/9rtXfB2S93fp5WV9+ifM6x6UOdgz
	 LLvG0+i5JPDME/Rh4WZry8QJnL2is7xDJ9dN64/DlP9Zry8i0u10XZlHUD9wIY3RGeDxs
	 e5WZkcCJeF5joQeWUoLhPiSVkV21GWYCtto6zxt9AKlHkLAD3YpwUOcaXRx+pvxcaiHWO
	 7BdUIlQBZ8lX2UEm/FCxbTvFn57CWUzHIZI4VG5IZ6OzXbUdqnz2sFCybYfNHp9Ejmol5
	 k4XWMDEI8OsnvB2BYXyELNcxqD3Tu2FtKUtTedi/xUm0BK+QtWCJkt1ra1FqfZ628UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=mL66zI8L;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E21606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 10:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=mL66zI8L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1797936898; bh=RptEKe0BFstU4nZrXu4+PnvCyRZNwi2W4Wn1wjeeIko=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=mL66zI8LGluDvBdsQqXexOmxDO7VVFD576Bk4jzDS3AqndFMItHmaTidcskcFHoxF
	 GgxcORO2KZmDNkTDft7rVbnm19o+DqiTajRcIzazMuDm4I+hxAN5MkToXYffoWp3FA
	 LZ5t5EXSUmLWkN4h/rFfJRTAWcYfzFhuVjDtB3ug=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id B1406602E7;
	Tue, 22 Dec 2026 10:54:58 +0000 (UTC)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 05:54:40 -0500
Message-Id: <DNR7FK7PRZVA.IULBR9B270BS@lfurio.us>
Subject: Re: [PATCH v4] gitignore: rewrite wildcard description
Cc: "Windl, Ulrich" <u.windl@ukr.de>
To: "Junio C Hamano" <gitster@pobox.com>, <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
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
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <07b3498d83424cac87221724b371839a@ukr.de>
 <xmqq5wyjxgyn.fsf@gitster.g> <xmqqh5hx4jz3.fsf_-_@gitster.g>
 <xmqqcxrowzjn.fsf_-_@gitster.g> <xmqqy09hztro.fsf@gitster.g>
In-Reply-To: <xmqqy09hztro.fsf@gitster.g>

On Tue Dec 22, 2026 at 1:58 AM EST, Junio C Hamano wrote:
> The documentation for '.gitignore' makes reference to fnmatch(3) and
> FNM_PATHNAME to describe how an asterisk "*" and a question mark "?"
> behave.  Even though it spells out that these wildcard characters do
> not match a slash, it does not say if an asterisk matches an empty
> string (it does).
>
> Rewrite the section so that the readers would get a more complete
> picture without requiring them to know what fnmatch(3) and glob(7)
> say.
>
> Helped-by: Matt Hunter <m@lfurio.us>
> Signed-off-by: Junio C Hamano <gitster@pobox.com>
> ---
>  * Sorry for a late reroll.

Not to worry!  I know attention has been scarce recently.

>    As discussed in an earlier discussion, the
>    paragraph on [bracket pair enclosing class] is split into three, (1)
>    bracket forms character class, (2) leading ^/! in bracket negates,
>    and (3) slash matches only with slash itself.

This version is looking good, and is already a strict improvement over
the current doc.  I have just one small nit below, which may or may not
be worth addressing.

>
> - - An asterisk "`*`" matches anything except a slash.
> -   The character "`?`" matches any one character except "`/`".
> -   The range notation, e.g. `[a-zA-Z]`, can be used to match
> -   one of the characters in a range. See fnmatch(3) and the
> -   FNM_PATHNAME flag for a more detailed description.
> -
> - - A backslash ("`\`") can be used to escape any character. E.g., "`\*`"
> -   matches a literal asterisk (and "`\a`" matches "`a`", even though
> -   there is no need for escaping there). As with fnmatch(3), a backslash
> -   at the end of a pattern is an invalid pattern that never matches.
> + - An asterisk "`*`" matches any string (including the empty string)
> +   except for a slash "`/`".  A question mark "`?`" matches any single

s/for/those containing/

Since the asterisk rule is talking about strings, disambiguate whether
the slash exception is talking about '/' (character) or "/" (string).

> +   character except for a slash.
