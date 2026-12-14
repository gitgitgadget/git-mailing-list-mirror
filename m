Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221624;
	b=Tolr90wO40Nu3YbHu/Z+GLSxW+zBMY02AFgO29HLTOYe7T2h3glyK72NOEos0GJWGf3c
	 OY31LDobKULGjl0AGGyvUrQ3kVxHm3SCxkMVdUi6GzAgqm3rqDaQv5Z6k6kEAQU9vIZ5D
	 U3JzEN3NEzaJlgIgiuN8SI32buEoYe85tpc5iM/FUrWB3C1O0s/XeMzc/gT9D/dHIwIcq
	 meAnV3Vp4seD8fyFEXKL1VmM6tyTwv8JStWDrGzW0WnHcWe51ptBhYk07DAfSeK/lysIF
	 QoiI2qYLqgBTDZmQW30In89GY+6IiNTwqAop874MOvMKBgEgKPy/WiBIzJH60Y8U1vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EztpgnRPKdR1LmLX0SO0JAey0N8R2xMslvddCsmZpx0=;
	b=zvArJsa+soGv67gxxlAbFFf46rWanWXyhtL1ZfRD8+sUSatZW/ILSEoWvwc14flqs55/
	 3m+sBj+qQT5vIg1QsUkCUpHPw8TrZhe1q8TRuCERzgEh7EACjSydGf6cRwhb0ZPa7RtTN
	 Z32RLT5sy4FX2xbllDbB/5dOKCJGKj0neN6NFO1DBsXsFNpl+feYHt+Rt+QM/PhsxW/U1
	 CLQQFHPS0Dak6dhiqGLBeqliVHJLlhmeuoBmltBGlMRLQQWhyNPLUrELuYCAo8Ft44T2E
	 tz+ECFJkgsem7kN/EMo7/hn357RvrTJ3KOGA242Tx+2bCvQ+AVPQQAPHefwBJw0qVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqbtnSuT;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A19606A329
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A19606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqbtnSuT
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1583068a91.3
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 20:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221624; x=1797826424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EztpgnRPKdR1LmLX0SO0JAey0N8R2xMslvddCsmZpx0=;
        b=XqbtnSuT0q3wbSrEI8Wmy18PDxcQlK391IVLqRZX39ejXychPRwaWw3hOtqBh0qBJ5
         4w1DpGgWEPGuT6M3uu+s8B4LcOLQSHjf8Sq+XMRuqUzqhI5GWy5XWDxSwJdaTg/rPHJV
         ur6wfM+WyHi/68zivdAGDpSbAAikoaqRz9JQVssCStZzfE2fH+9oYtqRc8J4xXhCsMFN
         buaTt7I/TYgkU/IDulK5xyCB+w1PbMOr/YOYoXeOePGU85I32KSneiK35Qr/BPNqzRD9
         Hjv9X4iejuscac5kmAdkfuNoqT7WYvNmZpFa4Fv+Y/TVyXGDwn1yu+BVa5VrHbI8Zxv/
         gEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221624; x=1797826424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EztpgnRPKdR1LmLX0SO0JAey0N8R2xMslvddCsmZpx0=;
        b=lufWfiq+UFyffdDFLY9QiR8OOosoNYUl6C45u0e/BM3NNzmZd1zn3NRsT64MWKXoMh
         /xeBfqtBk09dlsbAsH7NuAaJRVlMEWLLButI3uMc/VsYvMBVe2OSDbOCA6Cr2Mw4ORyj
         W2GQL1eOu6uCTxPIpJPacrU3Z7NICinPIvaolpT36UIB4UPptVseUun+5lQiU3E6Ehq4
         jGF5qplnGXXEcn87b17Za7EybhStA4dYul+UzpOPfq/DA0P8MG5YO8n1w67CMSZXi1vV
         O/MWj/FxDj04okxDHUR0f8QZxbof5r6L18t19NAt5EUx9ti46DSYFzoXQd9c5/CLrY1X
         BlYQ==
X-Gm-Message-State: AB4q+uFkXPrXwUyd59/dGkTGU+pk3ooqFNbwCvnkqq1vj5bKTacyRpVP
	cuy/OLui0FOOV8cEgwfi/WD6vFyFV91IYROOLQFZSwjiXgvz74bvG/dV7g9kE/JO
X-Gm-Gg: AZFdTZc+wrx8wceJW5uu0gAUIhYUJMnFvKPN9tLWDUeesXx1Q+A2PgizNVyEL68SdZk
	tuldZjRPweQLhYXTQB2Nt6F89p2hvl4qi2/9RMSiZoCcv/fgC8aByfEiBj3Z4dbN3Azy7PfsVON
	0i46OQuFycRIsI74Nip9O7NRVMQwuaaYv7O8LRCqvkYxLz0A3tUWgrw6g0LLuOnMpeAr7gRtrHW
	t+CPje8cQcyct57s7hUsRUZ0qigXFGkjqG/5XzeLDwQrEZLDfw2NwImzFUnj9CPI58tL6lMfxUm
	m09e9MuaFdjZMyqZ87bXplsYKgNlHwGEQPLSXh4OpJd516PYI2jJ4lyXc38hCh/S13rXX206c84
	ImJpULADhYydmcLT9pphrKDS2lVgmSURUjXtRIfWYcSIFnuIWDw56RW5wNbLggBKFIqA7ORKysF
	e4HTATlPHf2/VK5mThftuUo8BBJfNArhz8A0jkvM1mEVL4NGhp+jcVPvGf/mxhEAgNamZgWh+If
	gYOtnVI0x/+QKWBKFmVcNUmrEI/3S19lr7JI654l4lw1PPdJZl9wnwz3ck3lK7C+XA4xlr17Nmy
	vcsl8NO6ypEDck+q/+ZhfBNqyiNhUuIhiz23hBW83aKQcMcp2w==
X-Received: by 2002:a17:90b:3c4b:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b8e0771cd6mr3820626a91.64.1797221623639;
        Sun, 13 Dec 2026 20:13:43 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm14468578a91.16.2026.12.13.20.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:13:43 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v3 2/4] clone: reject a negative --jobs before cloning
Date: Mon, 14 Dec 2026 09:43:29 +0530
Message-ID: <20261214041329.15325-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <xmqqecblj6g2.fsf@gitster.g>
References: <20261202171328.805150-1-agab0323@gmail.com> <20261212115016.213564-1-agab0323@gmail.com> <20261212115016.213564-3-agab0323@gmail.com> <xmqqecblj6g2.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> None of the above may be wrong per se, but it reads as if a random facts
> of different significance thrown together to form an incoherent mix.
>
> Here is my attempt to rewrite it into a bit more readable form ...

Yes, that reads a lot better. I'll use it in v4, and I'll go over the
other three messages the same way.

> The SYNOPSIS still says "[--jobs <n>]".  Perhaps it should be updated to
> read "[--no-jobs | --jobs <n>]" or something is needed?

Good catch, I missed that. I'll change it to "[--no-jobs | --jobs <n>]",
like "[--no-notes | --notes[=<ref>]]" in git-format-patch(1). The one
for "git submodule update" can stay as it is, since git-submodule.sh
does not accept --no-jobs.

Thanks,
Abhishek
