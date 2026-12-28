Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798474967;
	b=TKdS4B8tNSWn3QU9trL2iGtqaTS7P9uz22Y12bxZNHGvIrER5jn3L4snuniH/Ag5u78D
	 6hgfGHSB95LnblgCF5PL2xW7mrEhEk6I1z3oLMqZwgZX5pzLamQ8Qy1hYoLfxCdZHDQ6u
	 8wgbFZGzMGPV9qprAZ31ikWj7rBEBRb4k3f6CPxl6ZBdXuVn1xcM+u9DctnB9LQR35CGA
	 bQWFmejgN2d2ySdY8gHlcfSxdPfJCaTOl2qpcjplkIgCcVLQqr69SddJ/9RSnt1FpG7jG
	 bxJNmgbD7ZaKXO0B0+vMMqWpl2pdTG22Wf+pNULc7FK1V05PtgN0Atjq+sbPfEEhVXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Yz7zvcez6CustRoWgABJJicATQ74DTvMXX4CRIKftXI=;
	b=jIFdI6RQidSsEn4g4yeaqnYdX4vbOu563mu9KyWPO9HkK+5ROdQnhe+YvS5EzebN7Ex7
	 Ehxwsmg9aJHMmnLIBwhj8/aqQX2bE69bwp0sTzHgsLHyt4e6vtvsu449AmDR1+QHdANQw
	 +vrcI3pZVU82mQb0jortvGD3auJ5uiD9mZVJiR3nXF5VSXmxqHg+tjYGlSXWix+ndGVo2
	 hjs4wj1kgiesWv37+J59CGiat7K+giOKEHNnmQDaLBHBfF/fyUe1Orm0xj81dqiISHZNQ
	 bKJ0Ev5fqGW1Vfg2gRrNbtTk5LLvz43Z1fQzyhtYCmy1vGIsm6aCNST6aqZYycAH3Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3nzrQU7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E960E606A684
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 16:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E960E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3nzrQU7
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f547eb30e1so21303345ad.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 08:22:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798474966; cv=none;
        d=google.com; s=arc-20260327;
        b=NGqw/bDMxubHexJd2fKhtBEyZOcS3xiU5x8JenO7qcziHhLZ7ncWLr7QmOF+W4FE2s
         1TiThXP6mWbBJrfCBAUyDBz9t5H8Boj8a6hXi1z5RuHAATh3AvXxLPHMZKZMAsLzT8gF
         M9zzDQsCIgCY/rsM0LY66C4JS/hWc835TViRIzC+z5hmYlaEqZ9jcOrxjmtsrcJ/lCxA
         VyLTzmljKp5PByKntqHbdGMocFs3JYkqLDnvc7kOr3KBr6SQ0UAqNTob4mMcK5jmtREk
         7EoXbdiwZbOxsZchZ3kgzYqXQyC7rNY9luNLDwrUkSnlvRRDa+R7y5778e5usq+CtUNq
         cXng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Yz7zvcez6CustRoWgABJJicATQ74DTvMXX4CRIKftXI=;
        fh=J4ckeEU3rDNUHr3bm0Pakia2PJ5R3R6YnIYdS+YR+rI=;
        b=DKFti78ACW4b8JsPxYpl2mhRbALSIC8phd5OksSVrC1h8ZXqAtKDh+Ra6yYHyiCnJe
         itRPKXJNEwl/vyMiuNBzD2wt3dIZRP34gPC+Og4dpZOaX+atiXBVABkz/GNf8eYWc+9s
         GpvmOHoJ4NlbStr7d+gMECTd+niON/dkxTP4Xqll2mHR/focWpErXRrjo1lisLG1aNRL
         /YsLVkpXWzArxWrEoJvZiOdreEHphzElt0CIFGTexGdCj8NbPJEqK307Lhm2fKpmpa2d
         HnjRS0rpCneQ9Fw8Cye5JP4u7DcmgrCloAZPhknmbw79AL/BejA4zdddk6r+D4erm2FZ
         fFnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474966; x=1799079766; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yz7zvcez6CustRoWgABJJicATQ74DTvMXX4CRIKftXI=;
        b=V3nzrQU75ESCAPFCybujskwdQl/9LGYppV9KhtEE7aTHanw5apoXf9EyFqoe7KEDtN
         iC19wSCPNlrZ7QQXtbATHiZCj6OYi+ennV8Dafc4CPASoDlkPl31L6vxxUjSCtj9S3JY
         4hVrq7fbJetohyCYHnMVA/OchBk1ye+2VC8d6aLJcRv4XDNl8aHLDvz6u6+B9kNdGGw9
         Z+5NkpozMalhW+fjV7KL35FGi2o7ldzskwH1ybf5NTJbdtopFH/ki14UhkY/s5WKvlkk
         x7twhqpxcWQcQu2JwlK9apesXV8xXyftalweWcvti7fgfC5M6OG9O1OFMppc+qazYOkG
         XSJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474966; x=1799079766;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yz7zvcez6CustRoWgABJJicATQ74DTvMXX4CRIKftXI=;
        b=GcSHof0EffiqR0t0i4uwCCf4lBWX1pN4Fk7NwQG3ECPT5d45eg8d4f18I0dsWui8+R
         2IeeF3ub4EsSj70vpnenK9ZjHOP1Bi4eXJIlLDEO4aSIzUIVjBTxkKy9XU8Q8NqdOU0m
         1EVi4qqA8RSBxO1uVADzZZbGg3wSnQLm54UDXeqDSY0EthPp4usA1T3j/AYjeDp3CQ8H
         kjbn+PsBbyN7esJZndpkr1ROEeEK37YgKdT3ejy0ZDe++1GoD9+rOS7ltOTsI/MFKdjC
         3mA1dHVZzDPbo9FiHYPodK/qvy8/dYutPUQ9XvzTWpchh1EEoAT219nBgOtVUR4LBiLq
         lAGQ==
X-Gm-Message-State: AB4q+uGbh21eBF7By7irftwEF4K1TwQvf2t/Sv3lUMHex8GAutkHpV4D
	dHn/tAeMHyHyh2qJcOwhjR1rYC5gb5kCW3x/q2Tp8L1xPyKmhNKaYqHg02iiSjxD4tuO0GS+Ck4
	gxRpa8nw/hr6TCtVwr2ePi13Y7xGUiK9RMLd9VKqJr5aD
X-Gm-Gg: AZFdTZd7xmKhE4+MIRzMMBiJWerentvP+2wuPHr2eitAtzAdY00zVRSO9q2SW8U56oD
	zE9jNRivRWHOpeQm2LXUyLhy5uK4NIngUV71llEiKW5z+YmPFNam5DbCmkrPcH25O/5qPLo9cib
	fvHwXR82wvE2Tj7VRsBDv7KjCMp9fUhkQ4lXiOEYFXt69/6vcI3i+sj03xhIM0NTorHI0K4wUyF
	fYuljuTsMqvq2E6UioKb8Gt5+hTTEbcDCNAlO2O19X4jIJEdTz6kE3tYsJ8Anq4tEJzkfXuQjru
	ae/ZZI0oHxNeI6yGpKHiriHI+uojsCKgA8IDBYnx3dv9xyQEqLISiHNaUWgNJaUBx2LS6+15Pnp
	bMuvU/C0aOFfht+zqhAhfmij4D740cn7l/0A9fBWYiL0m9pwrAulNP0awH5g=
X-Received: by 2002:a17:903:230f:b0:2ef:e20f:3edf with SMTP id
 d9443c01a7336-2f7722e7751mr167815905ad.13.1798474965865; Mon, 28 Dec 2026
 08:22:45 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 11:22:45 -0500
From: hxaxd <hxaxdcs@gmail.com>
In-Reply-To: <CAJhYd-dESacTL5bULjzmtcxDtLGTpwijAcHAqszoxZFD7OetJA@mail.gmail.com>
References: <CAJhYd-dESacTL5bULjzmtcxDtLGTpwijAcHAqszoxZFD7OetJA@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:22:45 -0500
X-Gm-Features: Aa3M54pmnF672hPAJQRE007fyBB47FWabDjG-NBgPi6jFpqBHSImIGaE4LBZ-8U
Message-ID: <CAMHfz2WBmsuU5CQMO5k6qFF6cJ6AZ+A6ZTA1xV37+iOHA5jOMw@mail.gmail.com>
Subject: Re: [BUG] fetch.pruneTags makes "git pull" from a local upstream
 merge every tag
To: Nick Overdijk <nick@astrant.net>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> The remote "." is not configured, so with no refspec on the command
> line, TAG_REFSPEC still lands in the command-line refspecs "rs".

I checked this against 6317972cff9 (fetch: make the --prune-tags
work with <url>, 2018-02-09) and its parent. With topic tracking
main via ".", fetch.pruneTags=true and fetch.prune unset, plain
"git fetch" marked only main for merge on 97716d217c1. On
6317972cff9 it marked only the tag. Both advertised main.

On current master (b8df996a24), I also tried a file:// upstream
with fetch.prune and fetch.pruneTags both enabled. Adding
--no-prune to "git pull --ff-only" kept a stale local tag but
still fast-forwarded topic to the remote tag. In that setup,
"git -c fetch.pruneTags=false pull --ff-only" reached main.
