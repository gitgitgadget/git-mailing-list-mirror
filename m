Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227522;
	b=uTeeiF22dQ/pGqgQC3LAdXtuvpuaH4zoZVaNbUS+1L51JWOeVOfhl/Q42pyo6vlTyCtH
	 tvfdYZwxHeo1FyxTdXiJ93a1atSjRxXwmGnvITRtKcxUmv9dH8aBdwaznOxFUFzeu+DlC
	 6d/yTruDHgzjE5NYA75nezgMWxCyCM4S4Vun4ilNrkEfI4l+vV92UQoPg2on1uoIVKGgW
	 uokdICDYtDHAicUY2OeEFwzkNaSdpiVocRTrq7qg1lWpazIDj/SgQmU/HY78A7enj4WdC
	 VPEhcdX34mQgiXVUfHbpp8YocT5C0dst6XUv0nTpL753HlpIkDtLM/gchz0FE4+fhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=ZmcQ2HakIKRi1eQrbW18jgVI4AlKNWBIYcsh47tjX+U=;
	b=XcB4FXoScZk2vtgEBV2Lk8pzWougb0Em0X63rj5QZbIyL9qnY/Qqm57HKR/zYf0ypiyh
	 pNo0LC/iTVZ/UvKVnMrsf6kA4z936q29zpJTLgeoJMeC+xW2GvCsUNKUjHHdzOFjcUHtl
	 D2po84I6dKGtDdoRTzZQ42NRlpzKqKE5WD+lE33PfB42PicYTPr5yxTJUSGwIPAwLLjTM
	 M3X2wxwXhLnniqrpL+UB+ed3k3/rHvLGFyL4OD893Z75X1bnJ8pZgi2GoRJkyh88yHCCX
	 WEzBDflnBsmmJvwoJOzbOecmAEJRJawWK/fhKCxDXglA2Lqp6lPkX0dV3Stnvd0Un1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h95onbvc;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A582606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A582606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h95onbvc
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b9217a01f6so27177777b3.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 11:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227521; x=1798832321; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZmcQ2HakIKRi1eQrbW18jgVI4AlKNWBIYcsh47tjX+U=;
        b=h95onbvcUKMNcJZ1WWvpOepvnab2qFW6NDQMhXvKzV/L7+TzAl/WyAgKRL19tDP+sX
         bUejCWTzr0GXv/TBGNTGSUyRfOQlux42s1Y2doJD089ETwX/19FQEmbKymQkpwrUU7LG
         Ob8Bud2ysOVm3V3nQShhIXU0HDOdyJr7Yyw6/QyrcfL6PdjrSamoIq+csMkjtdpYmC7S
         EaKtTBu6aJ3LsoKBpU02CLgxt0BQt6sqQBzf7I8t7ZGgT5dn4FgUxARWEW8j6dcSW1ek
         u+/2H7fbYMq7gPUyFZ/UheIKe1tpp+iiLVTcEz5e4qqYo/U5paq3fuLrIhM/qoVbia0f
         q+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227521; x=1798832321;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmcQ2HakIKRi1eQrbW18jgVI4AlKNWBIYcsh47tjX+U=;
        b=tWkKX2wuWxwwmS7HWq9Umeooiu2nMAPmdTDjpIHxFxu1UYL5am7HnqVeght0S8+Vww
         k3ZjUrIkW5a+74rh+ADy6SBlWOx/N46mVHDijgG5d9DFPpx5JLOUK16ETs5oB1XvBpfV
         vDl7Yh6rdRB2OsHce8Shq6XRm5IyLJVHiIruOBbHiGZj+DM8MvxvOSM4OEzo0IzvrMVp
         YRkSiMXbKT4v4RKwYjYYelz7jWD1LF6LX6knPiU4l0TuFRaJy63npcWZRdkthTBnbNVJ
         yd0cV3tLe8lXQ3EHrEnMmiCnOfQp9T8w+UMJ2+TXqwex52s5TyPD4MAtEMo/YIXCX7H3
         zV8Q==
X-Gm-Message-State: AB4q+uEMxvPVmm8iuJIG6Bd8UWAkBxcnv4d5lcX/9togAK+MU6c5E2mL
	lCVKf2VIdWhxR8zC2URhzy9hTRyctVhzXpCnupNpVAJ8YSwS4xsERBsl
X-Gm-Gg: AZFdTZeJv/bv5CBhRvSyMSuJAzbPcbYZbRo4yfbG7fch9VxFS2xhwo00P9IBhg7tgIZ
	n4LCz0kJe2JhoKSsLxr8ME54MmB3Wkw+Sp8FwzfabWf2ihaDE9YOQMXjxPimIRbwYJIlIqk4xC7
	fEukB1SVDgqxvxUxivgF6BNujZzjYUDXqOAzunN4r7nlfmqoHcwAbC7p/kiSQmaOFGcT7wHWSSO
	Bud46F/SDCqIUeYry1I/muM+tJIfTcU8pt0+wkG6B/V04uP61TA5KmJ5g/P+LrJHVjb/A/7nOlc
	LOazxr0UwIkg8gNUDF9NduYal2kNomsnVFQSC0IZEU+199bYY65/Da/wVeqWnRr6FIyH0+5BWoj
	ix+WtNexWWxT7kdXDyQbiECUAcWNQIn8UTvvbYdLmM3gPDqqQFQlSK3RLtrPBmH+cLEDXUQcodc
	iaiJlHveQ1PVFbqD1NiCZNomE7PZQUADXfRnhbAPunwKfdLYJUbGj1XgnNU6wMctomKCBWtwBDW
	YeqjeauOo1TNx4eTLa5dccs98KMLLiPPTxm82a5M7BwxcBuzropccQmV6J226iqHjhyrf2FQcKW
	6thSMyZNkVhUocLUXGFt4tZMK87HlLBiLV0w/H1uYRFfhuBYvSr4+JvaWPbkBbJ+yJ+Ggd7fCzE
	mQ2ovB4VNagsa0zRm8sO/FP7EDLw/rGb5OshEBRlgyPTtZdj+hC8PQHcgoG0W227yUQ25Kfpbbc
	Tzd/tIChCd2t6NzGUZN0bVMPEnCbE9XAJnYOmEkfQ8vXrd
X-Received: by 2002:a05:690c:d91:b0:8b9:4207:c0b7 with SMTP id 00721157ae682-8b94207ceabmr11814497b3.62.1798227521459;
        Fri, 25 Dec 2026 11:38:41 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:6078:1386:9913:d9f3])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31fc2bdsm92330417b3.44.2026.12.25.11.38.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:38:40 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Ben Knoble <ben.knoble@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v4 0/4] history: refuse to rewrite branches used by other worktrees
Date: Fri, 25 Dec 2026 14:38:29 -0500
Message-Id: <6B38F621-5CDE-41C8-A9AF-A857656A3BC4@gmail.com>
References: <20261225143616.96847-1-aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Patrick Steinhardt <ps@pks.im>,
 Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>,
 Phillip Wood <phillip.wood123@gmail.com>, Nikita Bobko <nikita@nbobko.com>
In-Reply-To: <20261225143616.96847-1-aniketgupta3001@gmail.com>
To: Aniket Gupta <aniketgupta3001@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 25 d=C3=A9c. 2026 =C3=A0 09:36, Aniket Gupta <aniketgupta3001@gmail.com=
> a =C3=A9crit :
>=20
> Checking again at the time of the ref update, as Patrick suggested, is
> not part of this series. A worktree that starts using a branch after the
> check, for eg while the editor is open, goes unnoticed.

Extremely minor drive-by nit: you want to say either =C2=AB for example =C2=BB=
 or
=C2=AB e.g. =C2=BB, but not half of each together :)=
