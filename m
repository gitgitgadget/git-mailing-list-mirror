Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755924;
	b=NRXJv4kZuM60QDgVuOn4uSIBN5ttnxXCjkdlX8LNld1UaQ/BXGLfhIioJAUC9w3K4DyB
	 BFoCcmKO+WemmHvrU975nD5NYJ16NElndqIsnFdl8vwPc+UUm/7YzDwbETKh1/Ay7Lumg
	 Tj5G99gkkanSx6pw7s9hdMFzE1gqgGYhotA53y/q3W5piJavv277L4pR3bbfqIPll6Y1i
	 XHlbgVjDTWoBgifYkzSmR4HNh0pUWJ6B7f7I/ItbOkg6UdquyrUOEUpVKZymzK+zAdDQi
	 N9I7Vn6F5IspVgA7hlBJP5XppdSkfJqaB+duxS6bkOrjQSlXW+5Z17dvVMzqrly95cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:From:In-Reply-To:Cc:
	 Date:Message-Id:References:To:X-Mailer;
	bh=wjsy6D/VKKpVuMgnxrlGkev1bsVxmYl24BpwfJYx//c=;
	b=MhqyMMX2kU/hBLrtMXgwRWtM3AMtKOCwKWk5w2WUpjIlc74N3APClmuwUPtZoIvZbU3d
	 jFpoOC0bXBHT7ILa2ph8Pc738GtH3rMolsCirlgiAlB6cp9fbmduAlz16TpnVTCIxUXte
	 HiSA1poh2L7F6js0S3R1YglWSgkqDBYwfeYISZxUyB6vsG9ou/RiEnhH9Pc8n31D2Di+C
	 3UH87kKRrHYahJAVg21pik6uVrn/rlCU8ouCA/Dl9/5gIJtErV1CJxeEXFn5Ta35c9jnJ
	 vMBfTnjVwU8BVTwUgG2dckKkevnR5yn3u1d7Kdi5LDRcSPjYn71PP9EKdrKk029bQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vs+MwIaQ;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A51606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 22:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vs+MwIaQ
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b7d5547177so72224207b3.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 14:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798755923; x=1799360723; darn=vger.kernel.org;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wjsy6D/VKKpVuMgnxrlGkev1bsVxmYl24BpwfJYx//c=;
        b=vs+MwIaQ6695Y8ejSt5e/z3JnaUbzbwEX+MIEW8Mad7OkiH1MaEQQatGprJP9Yxi76
         i9aUIi63f3jkgM0dAVNCGOma5XJYSLLn4PsyDO9At0Gnsn7pj/0zQBQSFNRyVcIz61Z1
         SoIuegRVBaa0In7DZWCwXKRNMzGBDI8E8hx+f7attEHVRafMyA6Os5k2H7VTsfCM8R78
         Yid5/F4QBDT/A2n8RfrU09BLrkhffK4XxYn1CSWHrGrKckpOk+U7m44w5Ungef07EXJ4
         sDnVcRNsGw9YFVSe+pTroeaLEEYafFmHV3t3a08YZjc0mw2fon4k5PiCtkjJ81y0+cOt
         iA4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798755923; x=1799360723;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjsy6D/VKKpVuMgnxrlGkev1bsVxmYl24BpwfJYx//c=;
        b=l1KXHx+gCGR87yNiiX9+axGKWsuFfY2/OGb+4DXTSdPE2rsIzBlhDt9WQ9z4xTig1x
         i/IbqJ8DmEZPmXRDK0T0HVtZI9Nwbl7qxS7PGW12Uk7W9VB43CoMEExQel+kO37WhQQV
         vSoeeLOpPJiBvrakL3PfJPOLC2xeTiULqVAd3CtiGcIrdorQNVnPSi7b6IcvltWpLswq
         mBHsffupuASQIoJ22rE3Udck2F3Gbu5pv19CkfQ21eMiqiW0Ij7l1kOUw4hJwjDUMfDQ
         IRnKfUTg3bC7tQFpAYZ421qJA27lQiXlKK6o0Rf5PCJ6ObGVbjVqQ7k8Wnd/f863bRKJ
         rbfw==
X-Gm-Message-State: AB4q+uH2SZPS5EsRq6JI+17mRd1zIYrHfXCppEJhmn4UshrjlCjQlco8
	hu7aXgGm/juA1+KM5fj2W/L4dfRK9X/hwxmJIVc0VldYhaX/RvcWdhbF
X-Gm-Gg: AZFdTZd9Lc1YZdH7pAlyChwiZV5+zO2YdQRryQNEv3uR/J9RGaTogfcQle1QLptoECJ
	qvq2iFL1GwFkW6MkPXlwmNcmvBUYrVxmZ4uYCHG3iiB5OVBpqH7uZDM+UYJWMV3Uj63p8eauX5s
	PzetsnHv1Skg3O44iDB7WrivaFP3oTfaFTSnjNKiyMlaedBJW7P5Z3lp6BfeWiMLgCqekuI93uS
	IjM9+iI2oIMWLwXiuVK8gnbw0ZI9R5afQjAxvwCBlC6V5ZtB9nzXkyPhWpL9aqCoGyG6BBefUnj
	v7GSYAIabK0G72teNCh8a5W3x7K+ySFLajKmgIvvcLGCt0bYEVcM6El1GRPpz0apzx33dvBndVk
	1rTzSThrJDjbgkAFhrqJdFic9EKeAu6E0O/20HMtGOWkipnkZwD5SCki0NOLpHNSEpkQPfUVmhP
	eB3jdB1SpbZQPLgZV6DEqxjpQPZkorxEWSMqOqjktmP6fPFw6EjoDoM8AHN/Ojdp2DEsCQqmM98
	gHg+RO9pmWPe/N6M8qAekriWVm5JrpkFl7fshNwkeyQTxW0Oa/hHsKHkGga/DRFTR9+U3Qj0KQh
	p9Ii25Bfj+gzz0xTx8oVspwMbCTctMh0EETkSpcPOHQk3MYkj0k4I2JOoytFL0nPLkCurzPoQ9+
	nKlPocSGAn8ZrG0TksLX9X4L6gZpyYEKrYeH5/uvIDX5IUTlNzkpPQcE9SUaub8rmOuB0f8OQMJ
	iCqoiuTRi1jWj98pgSysp0SQA=
X-Received: by 2002:a05:690c:c50f:b0:8b9:3aa0:179a with SMTP id 00721157ae682-8b93aa019f9mr55492997b3.81.1798755923472;
        Thu, 31 Dec 2026 14:25:23 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:582f:a401:5dce:6205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm158509067b3.39.2026.12.31.14.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:25:22 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [RFC] git log: an option to exclude commits by author?
From: Ben Knoble <ben.knoble@gmail.com>
In-Reply-To: <CANtAg0AZdJQQ9WaT+BqheDOYtoRC0G-i2xU642GBKJvCw1RbGg@mail.gmail.com>
Cc: git@vger.kernel.org
Date: Thu, 31 Dec 2026 17:25:11 -0500
Message-Id: <99E00E87-DCD3-4502-B046-5386BA42953F@gmail.com>
References: <CANtAg0AZdJQQ9WaT+BqheDOYtoRC0G-i2xU642GBKJvCw1RbGg@mail.gmail.com>
To: brsp _editor <bardia.saeidpour@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 31 d=C3=A9c. 2026 =C3=A0 10:20, brsp _editor <bardia.saeidpour@gmail.co=
m> a =C3=A9crit :
> =EF=BB=BFHi Ben,
>=20
> Thanks for the reply. and putting time into this.
> I thought about your email and here is my reply
>=20
>> This kind of thing sounds useful, but I wonder where to draw the
>> line on more options.
>=20
> That is a fair concern. My line would be: if a filter already has an
> opposite, use that and do not add another one. --grep has
> --invert-grep, --merges has --no-merges. But --author and --committer
> have nothing, so I would add it only for those two.

That=E2=80=99s an angle I hadn=E2=80=99t considered, and makes me more ok wi=
th this
particular extra query. Thanks!

You=E2=80=99d also have to wait longer for some kind of revset thing, so I t=
otally understand
wanting to so something short and sweet now.

Let=E2=80=99s see what others think, but probably the best way to do that
 is send a =E2=80=9Cregular=E2=80=9D patch email!=
