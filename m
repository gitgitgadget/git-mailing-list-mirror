Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021765;
	b=XvPeKM6bs9qW1wI/rs6KDQkcnvRbqOb9VAPTD5PkKd/ZpACyqUFMOqaGFilSNAKeZdhE
	 rPWffUpX7vsFATkjyj9Z2YSLPx0+BxNuqcHtVGoFvjl3+EOPX6b07RTB7tH0303UZD95c
	 8QJCkpNWpgnRrO5kOf3JEOMJ1f4C0ZYNGcGkYcQKQSExMEfSQ9mD347RT9K7D/miKThqk
	 8b0JpOLi1FG+bBdaWsRtYWOV/kRbxNbDnMT/bBlbiyJ8G1TqsSRB5FUMXvnBnHinT2fsD
	 Y35aSozEokvjmiaEqqaPZmN1SwNUHnG7f3r70TY2tdMm0457+A1PPKOpt2Ksq9NZxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mHc32Zkd2rr5Z8DyQu6XSiWgrH7eWVG3536M401gpW8=;
	b=vMOZVUyWfkrGk4asRM491oMbYCyucNhDkeS/DJydeU+SM5CMXjnxg13ZOKq7SubN3Jcb
	 tSkig7b6AcX+X2iAKGVhBOL1SYkTIjtp/M0IF5NNQuFBq9No+9AvWjZCBJ+UprhvunHQr
	 Ub/27sTteTVJQ9eviBR320qwRILfAW0WBe4aiwvEr8AP20z+AFWqM25JNhHNoWkp94PEF
	 0TuviKx/NutxhuZHSXM345uD1afiGuUNlbWJOggfMUeDvFntkke95OqsbA3P8EVNBV7G3
	 /MUWApQ1gGh5NOlCr3y1hhbJRQ58qX9ulIhHshAv5QPhgLqHmB9sF5g4ghc4GICK04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7ItiS8y;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A925606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 10:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A925606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7ItiS8y
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so256428766b.1
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021764; x=1798626564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mHc32Zkd2rr5Z8DyQu6XSiWgrH7eWVG3536M401gpW8=;
        b=q7ItiS8yWUFVTJAb6//L7MoyAdcPI5DaR2Xdflf5Q5mv9w27HaLKWt+7qpHpL3fr7P
         xLugjDln9PlXqLN0XJm1TCdDRT/cBl0nAn8cd1ZJ/iGursLZakMs2QWZYmiKhqL7oP46
         IRbHkVe/Y7im22ZvOIFFHzjvye2qm9/6P5DLAetyHuz4Ebt6bKn3XRtB6ThV/hWNhojz
         MbqavNt6E5SxgjPM4D3Hmsq73YDWHsOqZcy52rUnlVuyFDy+05Q7sXMhJA9PHqh+4VJu
         CSXs35+cKw5ujjScZpLY+L2KR/4nVOpRE8Gl2j/GgpZJgJDuGlOt00VsqsgVxwhtWHuM
         3jsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021764; x=1798626564;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHc32Zkd2rr5Z8DyQu6XSiWgrH7eWVG3536M401gpW8=;
        b=l+hLKCiUBfunT3sXLoGnslm2Ws0eLvWQGe53/4bGDnrWa/bhSI7OKLPx0CqkDfnZiZ
         SUi1la79mMvQ/mRspffsAVXjggbQNpfmCIFCF8eWjqN5ZnHs79it7Lm6rqOGn2ohkfRu
         HdMbz88T1D4TJPqs/k0V1CwJz6j1jkUYSn/xvnRH5nO7dEEOtS5ZS9A9qT6/gO+PRyGR
         Orcs8DQ2EdCkDZhhWFU1q5OuW+lVzTiOB15x31a7DN5AX3Q+ilX8tppQ+6IP2AjnpMZC
         E4C5HtS9oPeaRCDHg45bgZevr5Xcq5foiM0fVweVMaxrP3PWoSaDaaQFbaU4txeayHBR
         cCcA==
X-Forwarded-Encrypted: i=1; AL+hErE8hmZQeIpmMg9bj7ow1/HLgiCAWEagqC8XhBs9esGmzfHl9F/lBaKzpgEltvpjM2xdChE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlldXde2+93yYBYp/PIzqyoomZjpChc1tZbq641MSXXNFNPx6r
	OrJlV/kXmOC5X/6qHKvVoq6uNUSKbqBDZjNMY2UCjyMOch0uxknHPwBn
X-Gm-Gg: AZFdTZeEWqPLHOZV8PGzDwgECLQp3b16Mngq00NqCp2rMt5OMNtyk+FdM5rdvLnLBo4
	xf8hSAbKD9XS88D1qWy/Huw4+uqHQOlqKDG22Q6HCBNtqeLO2vgOudz0nX3iycN3ymIt8Ojp3oC
	T7AsgO2QOxMlUaNm/zG2FbLjKJJ22ZOUK+zR53JbipEm88AD55RtF1q2nkQLWOR2g0ThKIVSdeS
	4mIjak/vQAMzN5DlOxI8cxJh6sLpM75AcBNBhww2Dv0eh3Yt6ZJS1uC3MQu3uEOC38XYTVJkoHS
	S3fAiZmKHcSq5t3fJC73cwsU17bdTQJQUPi2u+JICAZ5l5lAipGKWiejLpFD4JlixzuH2f4n0us
	cm6F4z6slffs2kO71wdI8y+3DPwkkXoiGexaYD2Tf5G1FXvx3ZTOiScKA1EwB3RMU2D6u6eR63D
	eC4ywReyqhXWkUvkgE4VsCHxl3Q2ch9NlkRSEsQh8GiCQbqxrHxxZFdM+Ze5eL6shc+WfdgJr9T
	fSHgUdgKdZpgSFMJ5xS49hyY9Ny8cjkv3lVq6PzYhwN7gEu6PO5hIs5m8lPICsyJT7NSurN/asZ
	Dnmdafc0wPnY9skfL98Zqd6lHQTi2xy2u3NGrNgA1PNDmkrGILmoaQC6XTzuryBYym5jpZ1Dprz
	/cy965qwV2K9B9QxPrNHts/D0
X-Received: by 2002:a17:907:2d12:b0:c56:b13f:3d83 with SMTP id a640c23a62f3a-c59ea9480a2mr355408066b.38.1798021763864;
        Wed, 23 Dec 2026 02:29:23 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm320452166b.58.2026.12.23.02.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:29:23 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Aniket Gupta <aniketgupta3001@gmail.com>
Subject: Re: [PATCH v2 6/7] push: offer a force push after rewriting pushed commits
Date: Wed, 23 Dec 2026 11:29:19 +0100
Message-ID: <20261223102919.86577-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.13.g892ba88f26
In-Reply-To: <xmqqik0kfj8k.fsf@gitster.g>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <1761d4d525562b71e6586003baf97a86d40b6da4.1797980313.git.gitgitgadget@gmail.com> <xmqqik0kfj8k.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Returning bool here would match tracking_ref_is_current() right below.

Good point, I can fix that.

> Checking '!remote' safely protects the cmd_send_pack() caller when
> --remote is not given.  As noted on the previous patch, with
> hn/fetch-refmap, apply_refspecs(&remote->refmap, ...) may also be worth
> considering alongside &remote->fetch.  As the other topic seems to be
> ready, or very close to it, wait until it is merged to 'next', and then
> rebase this series on top of a merge of the other topic into v2.98.0,
> perhaps?

Yes, I can wait for the other topic to reach 'next' and fix the rest in
the meantime. I will then attempt to change the base branch on GitHub
to 'next' and send a version using that.


Harald
