Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153278;
	b=IQf4Fze/5nuNnmtvpmS3ujtwybC8PELmMVDJGSa1K5Gw8pbG5AGHuITI7lWHQokaPiyy
	 BZQE2vramcxfO0tj0TNWvktpT0Y0B8bYazrFLMoC5pIbj2FpOxYX74LcTmdxeRa/uUcVb
	 I1zHkp1kDlBW7C65+hnXzGvN31MewY7GkinutaNng8PH0ppuWQaY+qPfMRjZ8du0XAczf
	 5vcWTeIpNOsK8Dk654FVlQit4OoslmDbechrPIVZqVL935T1ImKEK68i/cZYbyWCJZ6mj
	 OKtrqOuvn3f9ge44hP0fTrSM5DVDCG1Vcjr3/vZJjh7k67RBP7ElfhSEkkFaEYxt+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vzMdE9lRZXOgxK9vZ5EMP6S4keCvE4GgV6x3LKbDbic=;
	b=iwwgVLOJA+qz9yG7S53dPszkzb831KX7GQVZUllwjTkd/ZoQiqwGq0xCBqn03qyUwKvU
	 wE+8RujIKmZbFlrheSpm/gF01IBttcV+0YRPIqXrd+hNjcxf6E94huAutHYcVjW0Fd3Qo
	 p9FhKG64mbcP1FpUPRMl/HrJoP36P0eGEemYtyMYHSg3rU6ydeOz3gaVFQQno7miXFldv
	 bhzLnQmauA0E9u2Hy/tcApV9E+KTK90xjM0UbotjzEs6jPWiqj9sxme9CV9zDDQ15DXQ9
	 3eSPs1epm507d24Vb/7QdhBedjaANpfyk4GMiJv1kpIh9gHIEh04W8l9XPkNMuiNWUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+Xx9euu;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4875606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 19:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4875606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+Xx9euu
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso4503198a12.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 11:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153277; x=1796758077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vzMdE9lRZXOgxK9vZ5EMP6S4keCvE4GgV6x3LKbDbic=;
        b=S+Xx9euuoXS70UWfhSUV1UDWP1L3WxeK14eSdqu/iJPyvIfuqySUnvCA2CbBoreLxL
         doVMoa1P6coexna3UF3IPndqxjFM8HhXF/nPXEXSrXj/6Wrwh4mqYuMH1O6aIMrgQKVN
         gbPdyjBNwaaKHz0IViuUd4aN9PViUDbfwU6IAnl/irU7t3a66SXysHhR2OJcyQKYEn+f
         Wyv3dv7wr2RHbw9v/eKcICmLAkx8hPssuTGBIntbNbPrLZr1nRDoeez2qg5hqfPHwPuT
         31dxFXjcHVAHjYUk8PFhbJPBxpRL7EqlE0oSI0haU8XpuYuDwknjhof3Q95yDNyj/5gy
         LUeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153277; x=1796758077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vzMdE9lRZXOgxK9vZ5EMP6S4keCvE4GgV6x3LKbDbic=;
        b=zCz6RtkFN+PZFM8VUJUgKCb5fJB5omVo8dpC0AF1MlgGE0Z+nWymxydDY3aeTCoX/p
         sGlwTnKjIn+vifqScVs4QZuYHTNzlN2J6KM/LSDJdgCpyYK9yNjDy+pe2vUPa2QlQB6m
         zRFB2AW41dEJpVQnF/yWiypAqy2bcBpmCVZ3AwilRpZo6QowC6gzIzv28mzwolI6SAPl
         ZnalfppJ0c+3sfPep76/hxX3T8e12sT2cFuehievPoQ6g6jpX3o53/4tXYHxFPCZN7Ub
         yQfrf7XHaMN2S+fsSo1FncFIDtygVH7jAmZ/FIfF8TqlKKkwTu/gd4SN3jsVMxQaB9LN
         2Ngw==
X-Gm-Message-State: APuU4Z8NI12IkDnRg6dIrjSDvs8uMGHsQe0MGrGOWZ09ZY5WJ+0RdxGo
	3xDEfJY0Od6NKvyuoVs3/TfAtfOQgtRXQqawrP+7wcqQy7ufGJrW+u21
X-Gm-Gg: AZFdTZeQGdbevfPNzRoE2KFpHBdG3cJ1YOkauEU9vBSUNXk5qq9wvhlt1gJqsZm4e71
	syKZDBlhkqP40RHmziHPUuKyziy8FYc7aRW+QE5Ereh40hYdEGeKMeaGUhsOk3hjYvARMEneDlH
	IF4BcGV+MxGXk1KKxKohvFf2NxwBd6K5WoCAaG0kjjkXykvygydAmhA7Zgvq7lg8YAh0B1BqDKO
	udDEWVTrPPnxxFf/hJxtr0HDcxX4bYkX57U1nuMzusaSh3XR3inhpP/Yn/L37lLq7RbvpeCXpvu
	PXQZdW0bPcEkTMcWwWPoHt0klef9AORSx77BIfU1LgBLcfo6wtvRSt6m8bFZRCY4oKOW1msRnIX
	rFaS8IYqWCNDYWWYQm6AxTwvYmT9QH+2TiW57qflnlR87k5jQrUOYRGB4rftfJx8CvE43GXDjcA
	Zi6Hnub+b7y6DXmCPAZ7/TSIrICyY2E//ye7gu0tYPkMYvurJj582BlB1NV0V0BkD9jd2qrA5c8
	iRrQRV+8CRVXRdTr3njJWG2/1nNDi41Mr6zBJ+E5wTgP17Ch5TRR633Se+wJivM2/+O8lOmpbjQ
	IRhs2KlK0IxNSR1dVRtp9oEMdUhmIKtvJDEM6GCM+KDew3fA2LxdGiVFwkkoZXX5voxWSkbgIfj
	K/S/lpmreY6URXk+qrTsHaA==
X-Received: by 2002:a05:6a20:be1e:b0:406:7f3f:2feb with SMTP id adf61e73a8af0-4067f3f3238mr20604578637.54.1796153276727;
        Tue, 01 Dec 2026 11:27:56 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm20471320a12.9.2026.12.01.11.27.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 11:27:56 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Laveesh Bansal <laveeshb@laveeshbansal.com>
Subject: Re: [GSoC PATCH v3] fsck: report the number of objects in the connectivity message
Date: Wed,  2 Dec 2026 00:57:51 +0530
Message-ID: <20261201192751.16842-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aw7wiYY8acDYHzYL@pks.im>
References: <20261020102134.42151-1-aniketgupta3001@gmail.com> <20261129100214.46634-1-aniketgupta3001@gmail.com> <20261130123613.75255-1-aniketgupta3001@gmail.com> <aw7wiYY8acDYHzYL@pks.im>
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

> Micronit: It's a tiny bit confusing that you now assign this variable
> before the `if (verbose)` block, because we don't actually need it in
> there. I would have moved the assignment down to the second loop.

Makes sense. I will do that in v4.

> Nit: The function name is rather generic, and it may for example lead
> the reader to believe that it is about the total number of objects
> contained in the object database. It's not though, it's only about the
> total number of _parsed_ objects.
>
> So should this be called `get_parsed_object_count()` instead?

I can rename it to get_parsed_object_count(). The count also includes
objects that were only referenced and never parsed, so I will mention
this in the comment.
