Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.206.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587589;
	b=asMQyhofWnT3iSA7rdC/j6sJfsgrF/OimOeExjLWbEX3WCh8qCWzHK2yCLzroemAhVTl
	 +JMMg4h85ENbzDX1gNAIpQ8snRaNnT8V08Y/e91aejbrTn/HN/gzIfpwL2T26uEIRiol2
	 04wg4os/GsdllZtTy2ueGPsoSruj5vjcEaKp48jiYQXKVy/CMBMnP7CKUR9BiZGwzV6a2
	 b2QJaSUokdiP2v7TQS9vJG5NdMMpGiPtRzyxwqsrfKX5mfO6TCcddFNakkMYvJ7KuRTz1
	 WPcHOgswYXdMoT7j0DCbvu4CwNdeaSwAthom4cOS1+J8yk1EGwUTXHq9CEOtnLZtIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587589;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=zsJR7a5QzYcyNr5QnuT//HHLO3Ho+huQXOX00n6XR6E=;
	b=IoEHwkv2mLNBJgha5l9PIKu8Ufa52sWu/zIApvb2tKJQX9UE5zcQCP3fzF9bDB4tqGQb
	 Urutump1rOO6LLaUilwra4U4Az+Jrq0nmZGFwr0lsiGHQoT6IyXCbbxKWMnFmgOJDDnnM
	 3wMgBPmrWbJDux0tc4kvt0K7Ym172OnfDh0QlMuZNO1GFLl7mrelXtPJBT3/ulpE21GyE
	 88Qke1naaYe1MGLdumT+uWzDRymufmBax4c03fkVleSiPDPTSvDRJQrnznsTm2Ue4cvzo
	 1+Smj/fmcnRuHFEDdUJKDyRFnmtMrufVO6BOuc5vtz29Nom1RhuuwA+YwgkxXDuyxdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gouders.net;
	spf=pass smtp.mailfrom=gouders.net;
	dkim=pass header.d=gouders.net header.i=@gouders.net header.a=rsa-sha256 header.s=gnet header.b=O7wrtuM0;
	arc=none smtp.remote-ip=202.61.206.94
Received: from mx10.gouders.net (mx10.gouders.net [202.61.206.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F651606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F651606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gouders.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gouders.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=gouders.net header.i=@gouders.net header.a=rsa-sha256 header.s=gnet header.b=O7wrtuM0
Received: from localhost (ip-109-41-49-55.web.vodafone.de [109.41.49.55])
	(authenticated bits=0)
	by mx10.gouders.net (8.18.2/8.17.1.9) with ESMTPSA id 6B6K63tr888349
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Sun, 6 Dec 2026 21:06:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gouders.net; s=gnet;
	t=1796587565; bh=zsJR7a5QzYcyNr5QnuT//HHLO3Ho+huQXOX00n6XR6E=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=O7wrtuM0nU8xHBgIPK3FTXWDIuJLTskOgRkNXFt3MgHDomSUkHHGGihbtRvC9Vmr0
	 dSC9RcUD/kMW6zwek1jXZL8tdzU+WQpJ4X7OIhVRkpaM0c/7Y4DjSEnbpDsXVoH7Fw
	 O2bWOcFuvtq9uMEvnbxRmJeMYcNDPw+nhfQCbsl8=
From: Dirk Gouders <dirk@gouders.net>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org, Paul Tarjan <github@paulisageek.com>,
        Junio C
 Hamano <gitster@pobox.com>,
        Eric DeCosta <edecosta@mathworks.com>,
        Marziyeh Esipreh <marziyeh.esipreh@gmail.com>
Subject: Re: [BUG] T7527 fails with 2/70 tests
In-Reply-To: <20261206130327.501973-1-agab0323@gmail.com>
References: <gh1p8cmwxf.fsf@gouders.net> <ghwlq4lgth.fsf@gouders.net>
	<ghse0sldeo.fsf@gouders.net>
	<20261206130327.501973-1-agab0323@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
Date: Sun, 06 Dec 2026 21:06:03 +0100
Message-ID: <ghld6218es.fsf@gouders.net>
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

Hi Abhishek,

On Sun, Dec 06 2026, Abhishek Agarwal wrote:

> Hi Dirk,
>
> I hit the same two failures (43 and 56) and the same BUG() while
> running the test suite on v2.98.0-rc0, and only found your report
> after I had sent a fix. Sorry for missing it.
>
> The listener keeps a second map from path back to watch, and
> remove_watch() looked up that entry by path alone. After some renames
> two watches can share a path for a moment, so remove_watch() could
> take away the entry of the other watch and leave its own behind. The
> next rename of that path then finds the entry of a watch that is
> already gone, and that is the BUG(). As you saw, the tests only notice
> it because the crash leaves a core file in the worktree.
>
> Patch 1/3 of this series is the fix for the BUG():
>
>   https://lore.kernel.org/git/20261206070045.12607-1-agab0323@gmail.com/
>
> With the series applied, t7527 passes here. If you get a chance to try
> it on your machine, I'd like to know whether it passes there too.

Thank you for the pointer.  I tested your 1/3 and with it t7527 passes
all 72 tests.

> If there is a v2, I'll add your Reported-by to 1/3.

I'd prefer to not receive flowers that I don't deserve; you are the one
who spotted this problem.  And I failed to properly feed my search
engine and reply to your patch series.

If you want you can add a Tested-by.

Regards,

Dirk
