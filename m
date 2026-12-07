Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.206.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631048;
	b=Of8ujI9bwps5Snu1Zb0HorMciQwekExyyn/uSIK/32VBpc+cbYmAd7vxevIRTGJsbY2M
	 m3U4ULRhtTI82nFqS9BtkTof5ixpVTfo3oDFA7yBhoNzodNnSvD/SUL+4EIVKMyiE8+Ei
	 uolnjV2gFfab9/j6SqGN736QuCBTDwoWoAvgGp3yEfJ7J/1F8a0Jv6CDHwAGwKi0FwM4z
	 o7XueBz2dirkwUqWEqeZ20CspudjGPH5ogwUQxynmXioEGZRKXBshqmh7ZrxfyH0EUvHE
	 bcN3CtUkgWaMd1PyQwITSgiO5Ve9Y29CLOIp1cemR4zpiRWJtvikdHnQrQKWSPruC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631048;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=5Dv/7g8m3b6sBnPr7pzit91Ue6L6GZvdlABUbuV0g+A=;
	b=jYGpnn2bqurwwbSwSVDeCCYmTYH0U3l1+8UMVu5EcFv6CJNT35p1Lga9zmhov1+DFAl+
	 67P42T/btrb5EBMANgQ09mMstd990dCyjUfx6AWYTgUKd6zdIDdWc5qNr8dbXqKh33rAr
	 3bHidzBg9A8F4cobZSBS2gvFoeFQBZOdOsBjRMP9dxYDdFtv48G9HZeM4L3yWku8lphGB
	 kuqETqUn1tbk9p4ALuApl5bq7tratfXukE7mrBh/tSi8slACwliCBSV3JHWISBLbvMYdm
	 Gb3wISYgQx/E8/zvUJsGuGOeZL16ZzKPshcvSnUcuImS6w4aUfB/vRc/Za6v3FzQWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gouders.net;
	spf=pass smtp.mailfrom=gouders.net;
	dkim=pass header.d=gouders.net header.i=@gouders.net header.a=rsa-sha256 header.s=gnet header.b=b4T+jUMU;
	arc=none smtp.remote-ip=202.61.206.94
Received: from mx10.gouders.net (mx10.gouders.net [202.61.206.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D519606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D519606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gouders.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gouders.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=gouders.net header.i=@gouders.net header.a=rsa-sha256 header.s=gnet header.b=b4T+jUMU
Received: from localhost (ip-109-41-49-55.web.vodafone.de [109.41.49.55])
	(authenticated bits=0)
	by mx10.gouders.net (8.18.2/8.17.1.9) with ESMTPSA id 6B78AVlA925474
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 7 Dec 2026 09:10:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gouders.net; s=gnet;
	t=1796631032; bh=5Dv/7g8m3b6sBnPr7pzit91Ue6L6GZvdlABUbuV0g+A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=b4T+jUMUI/+dn17goEJ0kbhL/JMjaVEmX3aIRuzlg7d9udogeNC1K4z7Muz7jThqQ
	 bZf8yIOhwTlT2jod6+/xuXkJv7x3zxMb9sAsscq8Mmf4FiVob250UUOtnfP68/pGn9
	 65eRz3Di9/ai++0LtxJb9KTnLgLRu5N/LejKjGdc=
From: Dirk Gouders <dirk@gouders.net>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org, Paul Tarjan <github@paulisageek.com>,
        Junio C
 Hamano <gitster@pobox.com>,
        Eric DeCosta <edecosta@mathworks.com>,
        Marziyeh Esipreh <marziyeh.esipreh@gmail.com>
Subject: Re: [BUG] T7527 fails with 2/70 tests
In-Reply-To: <ghld6218es.fsf@gouders.net>
References: <gh1p8cmwxf.fsf@gouders.net> <ghwlq4lgth.fsf@gouders.net>
	<ghse0sldeo.fsf@gouders.net>
	<20261206130327.501973-1-agab0323@gmail.com>
	<ghld6218es.fsf@gouders.net>
User-Agent: Gnus/5.13 (Gnus v5.13)
Date: Mon, 07 Dec 2026 09:10:31 +0100
Message-ID: <ghzeuhzf2g.fsf@gouders.net>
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

On Sun, Dec 06 2026, Dirk Gouders wrote:

>> If there is a v2, I'll add your Reported-by to 1/3.
>
> I'd prefer to not receive flowers that I don't deserve; you are the one
> who spotted this problem.  And I failed to properly feed my search
> engine and reply to your patch series.
>
> If you want you can add a Tested-by.

I'm sorry for the confusion: I read Dec.6th as Nov.6th and
                                    ~~~        ~~~
thought your series was sent well before I reported the issue.

Please excuse me.

Dirk
