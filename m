Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692174;
	b=IYzMkR2a7uycYQQfvt7SDb8hQVr78MSm+7NgNr8Lqz2DGaid5eOqfc5IILo3lwMwQvUE
	 JNLC0+pXm+iVC3WCe50MrqwovuEGoJxRB1LLuMM45kCtvq0gon5j6cSeLGXzmgE9hhhCU
	 N/w+jchTO1V9ZzdH8M4BdmmRwAR4Lth4s3rvRfTRSVzVh1kXu+tMWOEPlfZHXh1hqLJta
	 T3mZ9UjjrHshr91y3HLeVNcCap+pt1603mB+y6aiZaPoTr4Ff+sdfff/uFO2Vt/EBgdKZ
	 xnRqG9yRfK/ceRFXDxgUwgHbni8TKq8e4PZDrOeG17NeFG5KJ/+NrvzocA8+LkrwWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RYYhoUeXRhb8NUn0+xNIQOgOzrWB+dmEDaMRYB1u+GY=;
	b=rrLFTqSQhPSyU9AvNzVMaOfVSpGSVTlIpQ/KglfovkdusMI3VuQe79YJPzNOgQINJeFM
	 /0C6/zW6L0SOJUbCVSQ5fIondnnUl2XB3oQfUpzI8mVOFfivqf0BDyKJG2HFcieJOV40T
	 F3Hnc94BMl9+8Uu89fnSBhsjCneysB5I2Lc+382Nb3KtQEF/4iynCVXhuwhEq7v2eptyF
	 kC57/B1j7+Nge4owzrfTJqCmnRyK1aW75LrZjxB+mNWeoRGNA0bT6M43xRT5Rfjyl1Q/i
	 79rRxjsrtJOkLMg8AAbhZp3QL3s/Ar9DmUWU2i/41FiT/nCOb2qaYdjm9DMil94YPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+NQTF9X;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E060606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 01:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E060606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+NQTF9X
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8773870eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 17:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692173; x=1797296973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYYhoUeXRhb8NUn0+xNIQOgOzrWB+dmEDaMRYB1u+GY=;
        b=E+NQTF9XGMmBnV17rdkof6B/PYBMpnUA0R+Am0HIQdYfd1RxTKC1u33PfDdQqF18mX
         CS5ojMeEEIiIVxfICqKd5DpUXmEbks+dkn0AaBpCeszO3KbK4tSUD42dz5VG1OS2vHbD
         GA0NgEha0FlDnxxFnIYZnOGWAZx1oOn3SaRNz4sortjCIaA6pQvhLEXKCGEnoIRqsgt3
         dv8q/WtXCB3ua7xKR5CBS8/o7w8dxY+CgKsJtlUhsGL3NljSydu4dKZA/Tbbe6H3uEJ3
         stxpQSOtxmiZnbC6BLt+AvkpHEaA3aVrNq3L7TdNTDRBRpM6aB67PDpoahNZnD4E+RQ/
         rgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692173; x=1797296973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RYYhoUeXRhb8NUn0+xNIQOgOzrWB+dmEDaMRYB1u+GY=;
        b=EAlE5sD3TCRUWb+ixbF/JtBmA3RboJEr7nk/1hbX5j9AI2KpP161V1zrhqldyKZ3ik
         picaOSbZqJM955dZXk1rYt+77VDq/hCwl3xWDjZSBkhObU5rAV/YdC8R+ZO2E1Tm5Foo
         PLh2Dm715/Y0MwOD6ihne262IFZsavNqIKZlfyIN8QNavA6VouGI8PyBz9PqQIeIW5xj
         Y+stsN/c74H46mIGAwRVZI7IrSu46yQJKRJqFscH0DLiHmeq78NEzTbrZvyiJZrqmNuN
         BZe8q8KTVoU5BEhmGIHd2o3yzqbhk/+ccUtnDH+JdXcL8Y+4by5TILwSvkoVnILh4yIA
         uENg==
X-Gm-Message-State: AB4q+uEIFruNhrLJMIcF31F7Oq3bdC13ggjuffMA0+h/2/V26AHd3YYQ
	OlwxcPMOuOS2SBSDynOup2x8t11fD6ZyIQQ3SJKjM/yPPjc1xES4WHvG
X-Gm-Gg: AZFdTZcN7h4/0E9To5epd+XgnHaV36k/+t6kUwX6TQ76N1NxETii0ZW3zWjS2RaBLhn
	mqE8v3wCqtyCofiyXDZc5uJznccwDzF2o5BH9I3UwhXXiweUgtxYA7cqXgEtu4YgjwvcDGz8es7
	ZSnzjNSmk+8X/rIkgYApTr+bGQjU+KyRMeSqwIgTdv3g0hZKOPEyIsHxXyw1R5JwKwxphJOnNlU
	OBpDNMlpRxHPdEyhmjL/IxP82AyR1AUAaTbQYBpnJi5k2ztO6MfzgVCbfORXSb9t9Gu93GJdD+f
	g00MRgKQ4m8u9K9zTDH8Lbdk239UMnlrktbM1B8XyETaI/Uj9tySrb6FCKMfsLoCFbVEit9e07h
	DKJOoffqZ60xY7ttRTKA4v8eiSXuFh3bffTs8foHnJuLEEU/wryFjCKioFQI1Fguimqw/JXa9aa
	XxNhlyfE7BUoljCmK9xbNJR79Hq89173n0ZfFQ2kpdO9SoAyBpriUWVnImdZcjnXWwQbFvK48V7
	lm1Yse1uIMFaN9NcKAvLwRkB0SEB4YPymE3+IbXgG3dvodb15Oztdym5urUCpM5cPkHM7WGAzRg
	GfXge8bvrQNQBeEBOxVgmwcn4IEKAztuvk3tegZkt0xrg7hLf80lVG80duiuid4DEXHIPhGeies
	chwZWiDcJJJHLUIPG2umgNw==
X-Received: by 2002:a05:7300:d107:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-387520d28a0mr11825879eec.12.1796692173190;
        Mon, 07 Dec 2026 17:09:33 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm44247402eec.9.2026.12.07.17.09.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 17:09:32 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: Re: [PATCH v2] mktree, bisect, remote: load the default config
Date: Mon,  7 Dec 2026 17:09:26 -0800
Message-Id: <20261208010926.57977-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <xmqqwlpkzizq.fsf@gitster.g>
References: <xmqqwlpkzizq.fsf@gitster.g>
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

On Tue, Dec 08, 2026 at 09:58:01AM +0900, Junio C Hamano wrote:
> Hmph.  I have a mild preference for the approach to match "count:[1-9]"
> to ensure that we do perform a hard-flush (or more) regardless of the
> ref backend, over the approach taken by this patch to completely ignore
> if we fail to hard-flush while using the reftable backend.
>
> We do have the REFFILES prerequisite on one existing test, but what it
> checks (i.e. origin/HEAD.lock) is fundamentally tied to the reffiles
> backend, whereas the new test primarily cares about fixing the total
> lack of hard-flushes due to not reading the configuration files.  Unless
> we really want to ensure that the hard-flush is done once and only once,
> the exact "count:1" check feels brittle, even if we limit ourselves to
> the reffiles backend.

Yeah I see your point here. I'd rather do this the right way, so I'll
send a v3 that matches "count":[1-9] and drops the REFFILES
prerequisite, if that's ok! It might take me a day or so to get to it,
but I'm happy to learn how to do these better!
