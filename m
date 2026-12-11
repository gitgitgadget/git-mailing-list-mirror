Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948736;
	b=gz32f0XOwe+1DpHElCNj4ReHLT4wb+OGinksxYLvCErrbj3m+OYkBNieE4xVjYeNhtjY
	 zm3TpKrF3zeYKiNi2A9JymzsxjF5sQWSqbm3dEKnYKES6CXdZ7G1W97ehNIH3xPgdotPp
	 sygPSSFRkI6aTdfE8EgpoT30uSfZgSfAS1kFAf5AbxQeLnk/qsWNxrPxsI5ZVSNfiI5z1
	 2DPXy5cAMG+6ChEyrTQG2Hp1FK8fNgcrAro/T7K5U2MXORpfytUQcgJVzwcsZQqbg9x5V
	 bsIjYd2EnKA2aivbVuLkzhgGR4fiN5o8AulfEQ7C29pM2W44wwtTrfajMzMwAd7aotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948736;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=pfe/RtkAX7Je7cOakwlCxnwfXHjktOyZV5CRM6ete0Q=;
	b=JMA9QwUmYJYuewkt+OMFrqnqORxKUOjZc1PUOtPOgJYTkNSAtFAQPT+kqwIQgyRBQwXE
	 hiiGCHabNYd2WKYrbH9zvSKkZHbBQAJd06aMv4T9fq5Knx2JdeeO1H/rOdaWj60u1b7q2
	 DpTkZEdtalboIlBFg1yy3msg5ZBGoT8H5M4bDRGBk+MGylekh0pUNN1/FHqBzjs21zZtw
	 vZ4EIwWDnjd2tVZCDn48jYeORwolv8vz1beTPmsD/wDwKZHs7V2PNKm3i1tmblW2VbB+M
	 N5H1e7+I1wAZsi9psB+GEnLVudK8XmzO9ry25xmfaXIzcniEz6nXmxVrjPCzUvtPdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=BHat2ndT;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310F7606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 00:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=BHat2ndT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796948729; bh=0hRjwNmMtMvxliENnbbd1Rt4ugCzw96rctlHYYIo2eA=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=BHat2ndTCDSuOJYpLqiDaAUS5BKpWtAGLyk7JtcGiHkw+TYc36mOaGm8UjhPfu6XJ
	 2q6blMTeUh9nu51fm4iLObR20PbdMcgCt9cI6ZWcUOeV2ap5GNvOAmr+JBMxSFJQjx
	 N72M4M3d5bkwPkkNjFLWJeDQ1RB+uFJouIwoYw34=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id E7160642DC;
	Fri, 11 Dec 2026 00:25:28 +0000 (UTC)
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
Date: Thu, 10 Dec 2026 19:25:06 -0500
Message-Id: <DNHH5JKN4YOE.3F50S80FE272I@lfurio.us>
Subject: Re: [PATCH v4] dir: ignore CRLF-empty and space-only lines in
 pattern files
Cc: "Junio C Hamano" <gitster@pobox.com>, "Patrick Steinhardt" <ps@pks.im>,
 "Mike Beaton" <mjsbeaton@gmail.com>, "Phillip Wood"
 <phillip.wood123@gmail.com>
To: "Aniket Gupta" <aniketgupta3001@gmail.com>, <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261106182945.1316297-1-aniketgupta3001@gmail.com>
 <20261129060057.74590-1-aniketgupta3001@gmail.com>
 <20261201080040.47247-1-aniketgupta3001@gmail.com>
 <20261208104229.13217-1-aniketgupta3001@gmail.com>
In-Reply-To: <20261208104229.13217-1-aniketgupta3001@gmail.com>

On Tue Dec 8, 2026 at 5:42 AM EST, Aniket Gupta wrote:
> While reading a pattern file like .gitignore, we skip empty lines.
> However, a two byte "\r\n" line in a file with CRLF line endings, or a
> line that holds only spaces, does not look empty yet when we check for
> that. The '\r' and the trailing spaces are only removed afterwards,
> which leaves an empty string that we then pass to add_pattern() as a
> pattern of zero length.
>
> A pattern like this matches a path argument that ends in a slash since
> its basename is empty. Thus, "git check-ignore foo/" reports an
> untracked foo/ as ignored and, with "-v", names that line as the reason,
> while "git check-ignore foo" does not.
>
> In a cone-mode sparse-checkout file, such a line makes git warn
> "unrecognized pattern: ''" and "disabling cone pattern matching". The
> sparse index then has to be expanded to a full index, which is slow.
>
> "git status" and "git add" are not affected by this because the
> directory walk checks a directory before it appends the trailing slash.
>
> We can skip the line when it is empty after the '\r' and the trailing
> spaces get removed. This matches gitignore(5), where trailing spaces are
> ignored unless they are quoted with backslash, so a file name made of
> spaces can still be matched by quoting the spaces. Let's also mention in
> gitignore(5) that a line of only spaces matches no files, like a blank
> line.
>
> Reported-by: Mike Beaton <mjsbeaton@gmail.com>
> Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
> ---
> Changes in v4:
>
>  - Start the log message with a plain description of the problem and
>    what it breaks, including what cone-mode sparse-checkout does
>    (Patrick).
>  - Mention in gitignore(5) that a line which consists of spaces only
>    matches no files (Patrick).

v4 looks good to me as well, thanks!
