Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957366;
	b=1dWxM3ojXGvYoW4mXDhxkI/DlK62SOI69odn3kEV5riPp/tZ0qJ93oXGKupCBspFw2BV
	 yBiKP90HrIxyFeqfVwBU00PiHqLUTBnyzY8fW66FYfDDNk6ilNwD0Zh+Hkc0GrmSHWTMh
	 sMUnX7BSBU5cklFmJ3eMUFuLTeVZpHQVUw3xhF1zopqwWyjmugh9Ttvn2xoy0WKHInz9r
	 zJ3l3rvPjWIFBYQx49nLrpydLU0v5f3ozaR2dVBhNS0nezDNoPiZvAfYgWQ0ZwKrkXmxA
	 uuXM2Z56jyXcrnBkS4McKEKXC/IZv97vbln+g7Jxn++UaqItnHoxyfcR7YQBXjcwi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957366;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=R1d0kqD1ZvpDmyOazH4f2XErZKuMDHaHcA/zp4U+No8=;
	b=wKGQxPwgR1dOnmZ+lxh8lfbYc5VMtciCw1ayp97839DCT8h4mZWDcWvbXvb8BxXVXx9P
	 Em2hsQuPIZcyXnVneU5dB5xAVgtU7wwAtek/Edcglt6KbWSzWW8xoEeVUhyidpufueMvT
	 g0JczLH69ernlwm2F5L2IXuRPkxCNFq5Rl980ruIDNi5R2/je0jumoMdJhUIqLzqAmY4h
	 S0PemVAoW99J83P47qz6bv+K4snZ7v5foSrkNeL4lF+VHBdQrShQNRNdX1LuQvCq3G8Id
	 2Q8MaHDoXFqz39o9//mxw8G0NTn2Fq+cAjCTXjDbLCgJZgRcb3g0I6TH8ZkhYc8iYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adamatec.com;
	spf=pass smtp.mailfrom=adamatec.com;
	dkim=pass header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=V59b1+YC;
	arc=none smtp.remote-ip=217.72.192.75
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC86D606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC86D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adamatec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adamatec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=V59b1+YC
DKIM2-Signature:  i=1; m=1; t=1797957358;
 mf=PG5pY29sYXNAYWRhbWF0ZWMuY29tPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=adamatec.com;
 s=s1-ionos:rsa-sha256:i0ysLSrXkc3MKz1jtA+Yz6L7F+hI
   k7Yqdq2TQolC1dfqDvITv+kO38uf62joKlKkt9kDNPz6ifJYRJfSNRkEBIeTIV3MLEdin2ykGkE
   JIPSxe/hnb6x8tktk7fdW7toUALSOAL2V0TlgBWn9jLCONrIU23iDwU08mRAwXuPajiujxyGSk3
   d/BjWWjEKsqr2CgCCZRzMGVI5S3yvTz7mUYpZEYgQUk3vR/Oi2wI3JlIeKVYe4aX6lYw3sVBX1l
   Uf8Js2mLtzBGxZ9MnBw03kZDGqCxC9pmrKXXFF78RZgSonLmCWwPwdEs2ZM6Tbr4sPkkXUGQxbJ
   +l68/cdDujwteg==;
Message-Instance:  m=1;
 h=sha256:
   dQ5gIMoOYvkgIi202z2BHglB4ORlb60tX55YGZgexAQ=:
   R1d0kqD1ZvpDmyOazH4f2XErZKuMDHaHcA/zp4U+No8=,
  sha512:
   2qaFg33Qb9LnhFaXhBq87lEopuYCsCQj3lRtLkUT5zBIJ86Ro+xD8n4is5m/EoF+PsIuFqDWdhbfX2uCQUDBHw==:
   8o90nxLUnI/Gapio8jGeJSP5dzn13bYa2q33j2cyNpct3/SQuqcWMt6ItRxuHiKAqRh6ivtkflmF36Mx0dB7kw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=adamatec.com;
	s=s1-ionos; t=1797957350; x=1798562150; i=nicolas@adamatec.com;
	bh=R1d0kqD1ZvpDmyOazH4f2XErZKuMDHaHcA/zp4U+No8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=V59b1+YCq/7tk0esqqBeyUjaT/0u4TaX3O7eseV87vMirU2Hi3Klj0iGrWgkVAPz
	 TvnALxZW4qy7uO6CVmwqc0/gCWsryIZijSfcZUfpX6KwTuV7+rDuearm3nV4f5nge
	 fOum36KBdcLcdEAcyT2hhTTtn4Za0VlUK7bfywCT2Xf+7cBnfee2bf4BYscMu/SQh
	 j+rJ8UAWY1jcFnp+cJrSZOiEx/lQ6BI1w7cPgQgx7oqAaT3quGO5DyFRjNLisfSrE
	 pLYfwitGcVQyFiIxKoTd8cDJit+3Tdmmb5zR68g2gE6Scxrju+cA5IkTVmo0bZpjm
	 kJ/rtIUSv8fDG7NYMg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1MUXd0-1xosVi3G52-00T1TO; Tue, 22
 Dec 2026 17:35:50 +0100
Message-ID: <46aea2db-42b5-4e7c-a21b-47932b173d67@adamatec.com>
Date: Tue, 22 Dec 2026 17:35:50 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] fsmonitor: fix rename handling in the Linux
 listener
To: Abhishek Agarwal <agab0323@gmail.com>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>,
 Paul Tarjan <github@paulisageek.com>, Erik Cervin-Edin <erik@cervined.in>,
 John Mellor <johnme@google.com>, Dirk Gouders <dirk@gouders.net>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261210145455.1460923-1-agab0323@gmail.com>
 <295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com>
 <20261215051942.9122-1-agab0323@gmail.com>
 <20261222054538.294566-1-agab0323@gmail.com>
Content-Language: en-US
From: Nicolas Riebesel <nicolas@adamatec.com>
In-Reply-To: <20261222054538.294566-1-agab0323@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:JdSt0gV2AshBkvNZjD4MHNeNBBiye3kQPmaHtscgaSv15Riixjz
 Xgb+kfhSCtj/GrLyDZBO2rXrMgR6OxZI80Blo22MZBLu/vRSuYgJnAa/yds0Fq2dGAhlMQm
 9y3cPJupsEm7lFRzgIiYecyoOl0DNmLlIiL6FYd41vhY2lB6w5WQUvBEB6nilD3xKiMgmac
 07CC1N/lugojTXK3pCkAQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:STLx+lg0CpU=;b2hTuFsMI3cY5+SVoSmh8tyxs+U
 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

Hi Abhishek,

(Resending to the list, my earlier reply went only to you.)

After a little bit of testing, I also arrived at the solution with
max_inotify_watches = 0. But the patch isn't ready yet, as I
unfortunately had other things to work on.

So go ahead and use your test. In the end it will probably look pretty
much the same as mine.

Have a nice holiday season!

Cheers,

Nicolas

