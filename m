Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137143;
	b=HHXoy1eY3kzoapo0iAgffe+K5i2ILvKMzr0LEWVzml+A1NundLcCSHcKvKcUp1Djj/zZ
	 ucPkLBOr3izwXDyrBOiK1qRI2IliCPuOKlCgFXHEioIE5AmK45cFTLdNW0BPyhS1yxQfF
	 sNH+I+bCVtNTFb0HUtTGcUouriYL1EjF4YamRJa5tlDjSqicOgWCIJ0j+8v1BEw59i9Za
	 ZY8g+hnDcrr6gA7lPIhjBDikb4342C2rBgnhSUd/u1hcIXa16JXmEPA4wzysrVD8kkWZc
	 uL3MCu0QcSAxjNV0ifoETXHmFjqkSQq7dKEZY7tGo39c7B9H+HEGUlar8Szs7pfkBAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=58xm73Nn2XhLObU1FDs+ANWMsZTqy53iXodQltUSaQs=;
	b=zQYJj1vGRUg0+rZzUzegYjdneDuwTELZyfZUpe2LC2ZjtXFfxbOpa5X+tXsw8z9LDc2K
	 54cbMK3AuFXsN9J9WguV4clqdzenoKzJLx+79goCOzxrlE3Cv4LvkFUNbsRi1CKpQBJJV
	 6ta4ks4BSy404dt/StMkIr8W/KaR07MIQ9U/Xdw+xclrx39Khymz4crkQG3Avf83YsMIb
	 YNAFAmEQPs/2R38Alu/+XYdMqDOmv85juwiMbkf+v2C2uHOEaxEKA5CHcO8hGkpnVFEEj
	 b7j26FD+iXNVILYsTKWbjOTQ8CIhIs3o0BzQFAeMkRbkvnLvwxYeFIaGsSTx2PJzZTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qCSuK8c;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDCC606A322
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 14:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDCC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qCSuK8c
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0426a65e0so67267805ad.3
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 06:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137143; x=1796741943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58xm73Nn2XhLObU1FDs+ANWMsZTqy53iXodQltUSaQs=;
        b=0qCSuK8cPptOLZq6EMVOQZjN8NLsd0LD48MiJ9UKVETMGslwacNtdRBFaNfRjDgxf5
         vRXXeN+2Agw0MY51i1YQc76hNFKLgsCi6jnqZbcy6ZrHZ9xbdlkTjFcHoKQiZ2gEKfTO
         9Ih1AQpHYU/hrpkidY/qNJqqNTOSOeEtqXRmvryXXUFC2R1SBatGdKLUg67hj87MlAIX
         JnHfHMRIcsjYKnrMwepDqt6WvHyXgwU2ZG04lTtzhylrr+2PbP1DILG4AIDy9jxWYOi3
         BOqVK/a8Jolq98QuS2xlH/aCLi+5/5DbWomlmTMjk8y320gGvQ0XeePhT+AnscL4Gfgp
         1hQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137143; x=1796741943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58xm73Nn2XhLObU1FDs+ANWMsZTqy53iXodQltUSaQs=;
        b=WgqHhUz4/4XbtMWAfeUWKW6FTFRq8JMOxYRTRsyhmmx7O0yh3g4tiVT5FivDLZxXCo
         LdjmtYnKMWegkeQgrWaEx98U+OwvbtRPvbRcC9zL6yY7ZRc18+1ldzI6MwvARJfkk8cC
         6phsYUjnYR1clEE+fpuyp86eKCBraJ9Oib89MkoVRRBbuJTnj2HWcjt6t9kRAIGlacvi
         zDv7PVecarCq/F6Xni5QZquIcUY8J45jcNoZXUgZEK55oMTWNWT+ZwiYTe0/qubHu5KC
         6VMwqEK+lxm0rgL9ynpvuEHA3vg98u+eW0rJdB9GyKmH9XE+NogNBS5D9E7HEEucTcv2
         yz+A==
X-Gm-Message-State: APuU4Z8rxv2LHRpYY9sYeDnIXVoK+IUTAZEB/2jWQmGItlSRxEGor2gP
	N6YS0dMSdqzzrLaEQrLpPY5bSsf+Twv6UCiE7IRPWqJEd50VyM9CNIBXlSRlbaFlQi8=
X-Gm-Gg: AZFdTZdEdeynyD0C57G9s/EzEdFliTABRsSHMGgcD28OJEtyPjdVKZDVEPK6tDMREpp
	mA0CqYVALZBWDrR2cEW2uAGYH/jyPk6s6o4MpYFYC73+LNrxZD2dEKMPb0YmbzTDf6Mwh2DEJmU
	/OhvVcf1oc5ZEGp3hgACVCneKkXu1jy7LD4ua7sEr67+FaM1dt+QBDcLDyOGJcEeMakGmMW1IFz
	2kQxqQ68lCgAkV3qj4F4FMh+BM27WSTVVg73VDd3iUnhVvkMOjL1VXEs/C/FLLeSfRojjMR2ZBD
	/kNR1hA3iP5SiSQPF1ittgMnwdi6Sy0ZDMtTAyQ2IoxMX/CJq7+10uXAvIFhAUfWmrEEc2d2wYm
	5KkdtRhiPz8c9K7mIVEHTknPuf+yDrIQejJSuUrTqeeyK8LTCOl4OuXZFJIw/Z2te++tGW4XW9O
	ibbIpOuGYM1dTkCWPJFQkN6VAJ4WNz575EETBF+lJ1paaITHztTXe3HBdj5yTUSc0QEiZ2lUoXS
	qV9fGxoPqPDMUZYeEYchg/70V/Cs4vBaHM14QFzsIn9d3LEA4+p7ePrDxKGjfPgK5X787tVirNK
	FCMAtFInJ0BZSGIWj4ABIHVf1vJ8BliQudUTiju/Upv/kgtbkLiYF3h2EQWYBhgV3vCXlVwxTuW
	XvQdL4q1OS5HzLA/SV9hf9w==
X-Received: by 2002:a17:902:e847:b0:2ed:294c:2b9c with SMTP id d9443c01a7336-2f03f242559mr324596825ad.51.1796137142622;
        Tue, 01 Dec 2026 06:59:02 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04f6049dfsm176539655ad.19.2026.12.01.06.59.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 06:59:02 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>
Subject: Re: [PATCH v5 2/3] remote: name the original URL when relative_url() fails
Date: Tue,  1 Dec 2026 20:28:56 +0530
Message-ID: <20261201145856.27579-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aw6-9XJ5kPVyxYUv@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com> <20261126115803.30015-3-aniketgupta3001@gmail.com> <aw6-9XJ5kPVyxYUv@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Anyway, that's not a problem you introduced. It might've made sense to
> include another patch on top that renames e.g. `remote_url` to
> `full_remote_url`, but you don't have to.

Yup it is confusing. I can fix it in a follow-up patch after this
series.
