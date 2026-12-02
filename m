Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240018;
	b=1BjPjqFWlX8wf3wQ/VZ0rk8FbudwqqCyk/s7O9Se5KVnGf75ilTz9R9vhZVs2ETN9wT7
	 jDzHatkggspyuJXKyZefkm7lBLRSGKzlm/S0tHqwJFnejAOyN2hf3Kk38dQQJvRYAcUDr
	 H0cxBc0ESdRs5u7NAK3sAswPvfSAw4jYdELiZdpvQKMf1nyEJSN7uoeMe/3bhMDJ75cV/
	 L3gucPlSk9sKbQs4UeDaUc75+gDVV5VePFbkutS/xsfE+tdXZ8Sf8bqKcEHzgkDgtytkK
	 AMV5gcY6YVbIo2edb4RXWhYjz3kISbPtvao4i8ZxjEAAfE8rmLJauPnUSWHm32c/ctg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=HuL5DWMKvISKXk1DcleiNOaHeJB5yED9SQKWIKin/fc=;
	b=mHSrUT7X5uaVosb44A/XQ+S+ltudwFr/d15Az34tePRirfDLYRMiKef58ui22QqV5iXR
	 KKd7flpS8+dipr+Inw/CeedAoOKPsz9um4mNOTZ9MYklG8yWyX+x9Y9OF2EcMp7RJtY9l
	 2Fu8yPy9ONyjLqb07o4Hq6GF3WU45N1lmYVM/Zq81QO8AcghesAT0Mzp892ZZDljigPy2
	 glpK9IuRtwAE8BglnIltcP/RbkCJE4zfNZ4YpHsORNnQem6UrLZbuyghdIFeR4arQwlCl
	 ekH8OUKr3Xj+bGEKEI3wXCCucfKpfnTte+kcOcsyI2uXxE1E5AHOzsZlq3QknA6R2MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/hlAbGP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AFA606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 19:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/hlAbGP
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3066320c88.1
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 11:33:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240017; cv=none;
        d=google.com; s=arc-20260327;
        b=Xp8/H6nE+mo5i2WXu+bHiFa+Kt2NUaUT5fPluLhwFpFLaFl9MLM8MX+A8i2ilpIdbN
         YjRa45Q1t9GubrxtpuvnvorYiKR+Vhku9EWKZWz/ugufLikJSoYYQo/eN3PCuLRg57J6
         2sLR084ml9+eMjQgFGidsDhN5iH02JsxiXaL8L+T7sDzVv7GGknqra2OllXFykwaPtIt
         6vsN569CHo+AKZb+3dN/z607WlgrdE2WimCngVrrrMSG9+bo2QEZyYohLYAfL5TIpc/m
         u+lJEbY9JhWo3sDPrsKSaO+8F2J+BuLrTPskBkrRoul8EbfgOgnHE3/g6kHoWltdUaY0
         YjVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=HuL5DWMKvISKXk1DcleiNOaHeJB5yED9SQKWIKin/fc=;
        fh=+lT4zlDOm2zu97vXJlV5Y4+NI5JuWGWXQqwqCLhJJq8=;
        b=lGdo00BYIU5GqtWoSZ+dL5za1aW8RJ9HF2XxvDCmH6OrQVk/NG1KFxdra4f9T+v7/K
         Ugz0xTKMMiMmEaGWTeXQ/jrQvPN820wjkPsOLu9M6yKFq1zs1V7m6EK2GHzeKArOR3aI
         D+zH977hrXRqL02tIcYYFwh2bn1cWol54O7X43wNCDV8aZkAuFQvHHwgmvvPU7efLh4E
         vSeTp8caDBv+DgknJ47L8E1t92e6Hwd1KgipElCKeYGxvkn/aCCRhIkiQVgFfDd/iv92
         8l6xEOAoZFP657J3dV4AO0Cn45sW7kjsgjtgAsgIEK1j8Z1W454KxLvog9eLYmvOF9Nb
         5ukg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240017; x=1796844817; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuL5DWMKvISKXk1DcleiNOaHeJB5yED9SQKWIKin/fc=;
        b=k/hlAbGPuyBiKvT8tEMVTmkcuOvnTcf/rtTjgElm5sAnYx7z3EC1YPZG6eegSdooU9
         XNhCqmcM1dMVzGvVsKavAtOXkYwEHS6G9q1Ejb3+KWeAG3fxbahhYKSb0BL6j/zvpvC+
         DdZIUFRWmKXK2KnK7MG2ky5epBVJgSLQTTFV+dIlc98U66/8tW0/FwT5fWu6Brk5qU8h
         pmk3K6hpfREi4h1lDgztylBsTrYWygUdXEf52SSlhengra3RdkKpti2dCLi2ppSZtVSK
         GazeatwwcEEBKtz63ieIr4UUiHcK+7HJjaF6TxZRlN6xe0Azq1R9cnre8jMFK7aPeahS
         KJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240017; x=1796844817;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HuL5DWMKvISKXk1DcleiNOaHeJB5yED9SQKWIKin/fc=;
        b=ny95tv0/WN3LsG6EJwGA7xbddTW96jxM/GVxVQN91U2aI5TM2aoDILg3TbqklLQjHe
         YrycOxat+/GCVHeVEJwmpMCld/KJklCJQmPr1woplx9xUlnqPLHpA17yd8LBmzzJjbg1
         sREDdDCJrGJyicbbv6Ke1WoXTPuXv0cbsevCxHI0S4hCiRYXg8OnrhKfTyEgSjaNUlZv
         rAFvFmJWhN3HbBAzzjGMKP91v075MZKszbFqNBMlwa9FR02bCUPEv9m2FjN2ldbcxOTA
         3ctzva/xQEPTYaT/Bv0Ik7+ndxpBtfmHc88/4x+fAu/Wt1e+nnG2B0/T4pSwT1KOP+f5
         +VnA==
X-Gm-Message-State: APuU4Z+7EyF30sAcD+LNWIA+Cf0jfLf4hQYvZ5Vhsyk8I6M89CmkItRh
	zmEbYMwEKUEtNb9noGFSBFf3t3f1m22mV5XlzCuETNw0oZ+0NeRpa7aQziXkDAcj7yBuHDGACZ5
	pfkbxVNPnnbnUxfocY1erwE2F4a3AmxyB4+h0lTg=
X-Gm-Gg: AZFdTZdV6iRTMAlR5dqRy/nYVWQal8KZmXQAlV7nDW/3/ieZYvT8TqvrC4T4sRshm0i
	mVv5KN5fVs07ZcDrerde7LPDsHvRILm2kNdloaeqwhpb8dzrE2ddnozAVPbZjP//63RXyEpPVy0
	NrmaOBqjVDx1eDgj9FEjmbdcyJt5rrs+Sf+yMBjDB+6Ums861am9axdFEL03oSZwhB6r828Pv5e
	/15Twq7TS1Ed2eu//Me2VfjyS14/NHSddOhE1bCQ4G5EXrbnCleY07+GzxUUXgAP+0BXCyfV7jS
	uMum1Ez4QbAYAqYb0n8coJgpTG7H7YwiQbki6gJuapygv9kZuQcNo8/VMeEIWHGfsQ19XXAhwr1
	P+ayJ8MSde5Dnp2xEVOZr//LxYmgRYU7fssTWNqnUnmhs1GuLyCv+oOCk5psVrB9uSMM37PbN+3
	wekoykyHcCgl31phC3SHhjGXdESX+sTyiUMVPA4+JYccehD16UJVmjT1DPN740DZfMlZc1f5f2X
	RrpBsMQqY9WXuBMahBYBRhy2ah75LbulesDYTh5uCf5WA==
X-Received: by 2002:a05:701a:ccdb:10b0:1b5:9b36:eb04 with SMTP id
 a92af1059eb24-1b59b36ebbfmr18540091c88.41.1796240016676; Wed, 02 Dec 2026
 11:33:36 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Couder <christian.couder@gmail.com>
Date: Wed, 2 Dec 2026 20:33:25 +0100
X-Gm-Features: Aa3M54q5Wv2IjYU0dFu1Hc6SBYdmtQM8am-c-OB-YU46EnWjQC3fQR_qvZUk9Yg
Message-ID: <CAP8UFD0=isKy1GVTfZSbHFV=N61=cuMEm1gAgEJ2TGM8XHF5Cw@mail.gmail.com>
Subject: [ANNOUNCE] Git Rev News edition 141
To: git <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>, Jakub Narebski <jnareb@gmail.com>, 
	Markus Jansen <mja@jansen-preisler.de>, Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, 
	=?UTF-8?B?xaB0xJtww6FuIE7Em21lYw==?= <stepnem@gmail.com>, 
	Taylor Blau <me@ttaylorr.com>, Johannes Schindelin <Johannes.Schindelin@gmx.de>, 
	Tian Yuchen <cat@malon.dev>, Ravi Mistry <rmistry@google.com>, 
	Eric Sunshine <sunshine@sunshineco.com>, Abhijeetsingh Meena <abhijeet040403@gmail.com>, 
	Kristoffer Haugsbakk <code@khaugsbakk.name>, Phillip Wood <phillip.wood@dunelm.org.uk>, 
	Luca Milanesio <luca.milanesio@gmail.com>, TomDemers <tom@measuredsem.com>, 
	Raman Gupta <rocketraman@gmail.com>, shiqicao <shiqicao@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

The 141st edition of Git Rev News is now published:

  https://git.github.io/rev_news/2026/11/30/edition-141/

Thanks a lot to Tian Yuchen, Tom Demers, Raman Gupta, Shiqi Cao,
porcelaintech, Luca Milanesio and Amaresh Pelleti who helped this
month!

Enjoy,
Christian, Jakub, Markus and Kaartic.

PS: An issue for the next edition is already opened and contributions
are welcome:

  https://github.com/git/git.github.io/issues/888
