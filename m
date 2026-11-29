Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943832;
	b=porksTn+hYt+l7XgSP5M4D7G05NCOkhiqbrmvSi1k34zzv0ZIZsLnghfYZFZs8qUnrmQ
	 lk0yjefNTr767q5zAwlzG8K7EpPhwshNEfHHWAzzDv6fX6Kp3Zqp2p31rBp/8ot/yxAOR
	 Lp4pUunQuzjyuCbUx7XhvRR+LgVT+6LqEBd8UEG+YwjQbl9ptDHVt1HrrkkeawCM9pKoP
	 LjYa1s8r3B4F0CESssEnnHxBxR+zaibeyH3pmN4AyByhegF7+uiouwYa+lEvdUXgkww2t
	 8GfRzF4ZeOe0C0X6wxopoAdSX0eUNForHWocTIPpuEZgXI31wFJxdLvLp/1BaADm5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943832;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=v3dliGdFj7S2K4E0x1H9OfMAsbVReQdm0I1ui4563bk=;
	b=qCjTMHm7IApaxuDepUPxa0VSHCDZ3VAKjLiE6Ae+tblC3TmKiiLnhZx00EZAGey2Wk4u
	 Pqr3RpTkIYBhJ8wtTGxjE516JOzAsgofKg5P40qDkHiJUajl2A72F77MzPBeBqi0CSNnR
	 jxHUxxqik7I+53RlVu3ETPTx/yZqp5N0Tn18Rykwlwuur4NxrePBRs9zNTc9WsMaz+EPk
	 a+YBg5vzvGHygGzlcVVN/ULdbqiRmcBnt3P8XbX4kPTq7Wdu94d2YdXGtMZkgjX5AhRLr
	 PrRkSHnwztaDWW4f7jISOV8dZcNeauwzMVwM4TkOSbC956Sab1FBCI4sie3xZvFC/8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=qOVHoUg9;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E37606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 09:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70E37606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=qOVHoUg9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1795943831; bh=Wteef1nBJanIoXvmxnHvWFwWIp74e3LFijVJuV5ezdU=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=qOVHoUg9FiZY+9fJV3UEYw0o+t3eoh1oSq4vke/fzQtZ9m3oXEJlpI6D3nRGoMMz3
	 quoTOP4vVfc9UO51WBQ+0gIjIBSKX5Ak7aIaLMpmOiMAHMrcdLaDzHqytJstWZEchZ
	 pqrSUoS9T1sCq89Q24pz/gCKxKya1Wgqhcbyxvok=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 5015D60665;
	Sun, 29 Nov 2026 09:17:11 +0000 (UTC)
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
Date: Sun, 29 Nov 2026 04:16:45 -0500
Message-Id: <DN7KY29ND3ZO.2AE1ZE3KDJAJ1@lfurio.us>
Subject: Re: [PATCH v3] gitignore: rewrite wildcard description
Cc: "Windl, Ulrich" <u.windl@ukr.de>
To: "Junio C Hamano" <gitster@pobox.com>, <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <07b3498d83424cac87221724b371839a@ukr.de>
 <xmqq5wyjxgyn.fsf@gitster.g> <xmqqh5hx4jz3.fsf_-_@gitster.g>
 <xmqqcxrowzjn.fsf_-_@gitster.g>
In-Reply-To: <xmqqcxrowzjn.fsf_-_@gitster.g>

On Sat Nov 28, 2026 at 2:01 PM EST, Junio C Hamano wrote:
>
> + - A pair of brackets that enclose characters matches any single
> +   character from the listed characters, other than a slash "`/`".  A
> +   range notation inside them, e.g., "`[a-zA-Z]`", behaves as if all
> +   the characters in the range were listed there instead, and a
> +   leading "`!`" or "`^`" negates the match (still excluding "`/`").
> +   Note that even a range that apparently includes a slash, like
> +   "`[.-0]`" or "`[/]`", does not match a slash "`/`".  Wildcard
> +   characters "`*`" and "`?`" lose their special meaning inside a pair
> +   of brackets, e.g., "`[*]`" matches an asterisk and nothing else.

It's unfortunate how long this bullet becomes with all the interjections
stating "/" is excluded.  I tried to write a version of this myself to
condense the explanation.  It's not much shorter, but is maybe easier to
follow?  I dunno.

   - A pair of brackets that enclose characters matches any single
     character from the listed characters, and a range notation inside
     them, e.g., "`[a-zA-Z]`", behaves as if all the characters in the
     range were listed there instead.  However a leading "`!`" or "`^`"
     negates the list.  A slash character "`/`" can not be matched using
     this construct, even if the list is negated or a range containing a
     slash is present.  Wildcard characters "`*`" and "`?`" lose their
     special meaning inside a pair of brackets, e.g., "`[*]`" matches an
     asterisk and nothing else.

> =20
>   - A backslash ("`\`") can be used to escape any character. E.g., "`\*`"
>     matches a literal asterisk (and "`\a`" matches "`a`", even though

I noticed there is another reference to fnmatch(3) in the following
bullet, which appears to be the last remaining one in the document.
