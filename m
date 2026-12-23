Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009593;
	b=Kx3P6Y5RkVkP30vjblAKYeLleO+K3u7fE1NfHX6mWFsCmFK2OA9QhkJUxPE/pxDkqAs6
	 tPa/96evxOIXecN/mtPk4Io9l5VI0F296wd3Pn3E/3CEmBa7PRLhKEbthUxEMF1PNsnXY
	 Gn5gVOtgTJ2k0FhYZ/Lg6SH2IhrQdHpnfezWBedeR4GyfF3fZ9hyC300GYC7qWaEPMyKV
	 UJN+bD9Z7MDbOML5Cmltthk8vHFTZbEjRoOsjTFZ8Jo9EYFAN8AHcdm7RitFgBscnCCrD
	 0V1e8MJ75EAUMzTIiRpkLKgfP6T4WPXinjoxOj36aPjUFCqi7GEWRv4uGkxuKvz7KZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DmLqC7G4hIZQp89L43gT7091I8iKvKStiUSEpnltMS4=;
	b=NYwOQOLIUFuL30tqcqkbpd5uOugUk8bn8MZU+PZB/9XnEEo54r2qNvkx6VXKWO4LsNYp
	 QBKATw6AVJB4HpHwk4a/iCxHxu7ERuiduFWbXI4q7MgUdfZoK5BK6WYIA1hrXpExXyl7R
	 3U9gYiSK0YItzPWlYJUikDJ5Z4UfoaqohQGaoRNnz5+JpchUVLMDtkMZquSUkIsi4ZBKO
	 HVJFlBE8SLNBuHlIr6X/nSHVjhqR7WUV6r0O2VPOPIGLtlH+vyboh6cYNCeMrQS2KJ+qT
	 uTNw5zseneNNEKSqJ/3aNUo5IsBuX/sYlPJwJ/WFqDc8bp1TcIebVMZFD0UqFZ4RRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBUZGIPj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46AC606A682
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46AC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBUZGIPj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so10474055e9.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009591; x=1798614391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DmLqC7G4hIZQp89L43gT7091I8iKvKStiUSEpnltMS4=;
        b=NBUZGIPj1s0F9IRfF3rKwD30GDRAfwPR+jHtUc50AdtEt7GTcWY13UTuFIVRi5yFmC
         7ODB1+0XFtIo8cf65WMItDYFemkmaQcFniK+0pRcIgDPaItE3ZWpHNkSgjXJ+7dnTm9J
         GV/qAh5RWVk5BmNptt75VXzFe+OXb4srHFoNfmwy+k7FOZAcm0Bd7H2qxJWxG+FRkz8P
         sxf/ab+7qVDCCPh24XvKJPsJ7rR/RidK7avnLI9kWkgcNmM7NJBwNK4KQBcj6WwTAdo5
         lT7SlQpYP83toJ5wmrCl7av14U0sMf2P+/tzcQQRk3QxFgqj67SnhT8GiLOXeXjaRgKE
         LvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009591; x=1798614391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DmLqC7G4hIZQp89L43gT7091I8iKvKStiUSEpnltMS4=;
        b=JUgMyyfPIeEh9wNSwv/sCvalCIk9OJCqfp44SESiEf5pSmVYj3ivXV/k+HC09yPARW
         1ECuCTUS+XrjqvTPRIx8aONncyAOsfm07k2BrGdNOaw3cp0mZRZfAyuxXmm0fwlqnHrT
         0D5ozGFaQ4nGXRekZJv/+tvet4F4Mrumt7IyV7LCz0i5JmBma5HvgCm0ZfI4/h1hSUWc
         88jX1DLod3+vueLSFgx2UkxCqzqXxeYZ5EZcjbdgDaJAG+iE43NWxW+bYYj369fLY/gF
         UW7LutTC4S1jqoFZwJreXxGB+euI95k/ksYd8csQ+CMrAhx954Us1d4eNvkpeAhIUIWD
         ChZA==
X-Gm-Message-State: AB4q+uF4Gq8QmvFplo6On8l0slq3EbNcsUpXiCm49TevnlX5pWLbgCN1
	19yh8oyTssJ167Id8RrtsVaeQ/1TrCnlB14Oq/ezqGxqQ0iK8xgl+Gbj
X-Gm-Gg: AZFdTZcDsAYmsox7v3kjem9ex7ChKuzl389cSOLabNo6q2ZfPuza8qi8rBpLYD+EWfW
	jVdt3VGF5thnfWUJTeRO+kdd1OZDEMAwj4NO/sUDnNJaipIynmSeq4EmnIJ7JwUQQKtlArM3Alo
	KKK50HY9xaXLFoyLqnyLssSLx3yPhkkp0iZS7daWa6FLGKlD5SA+wOIWUe4LD11QG/xmsRo9I8x
	QkQ5pjuVfkC7abTmZwXomqTEqyTkPN1COeBhh60S3UBPt9x2xq7D/tVEBhc/Zt7jPvaL5VSbhoz
	karuFzdlrH9Jek2Sy3DukGnsU42RROxC5jV5pDmtKVVCp7+61sXOC21BLpwOvm0lNECJXeIRUvD
	2foTsyXovGP4YWmTNZN9XAJFdvj35ncLi4VcUkIuWD3VBgs/R9FWxruICZ3MA5l3Pz2Yt99xzYf
	QNss9b6/e9TtCWdxYvGPvWmp22RVpV6i8t3S3p5EgF/VB5eSY3CYLoY5g3FBsp/Z2m5FiQeytfI
	+dpMYjtcQbvSC8EGOj8kYtAM8nb2iiG7XyPWnEbE3foXG4++5giLB/NbKBxLkk+ke1HJxwPUmhd
	Sqj4z3IVpkgHK8Ub8D081E98++SbwsuS4Bdz8/Hd+56MBB6U8AtWpQYYx2tWBtlDlAP1Ojof1RZ
	3ZFOGIr+BY6nYi1hJsI0MjZhxiNXH7NVep8f8zw==
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bdcf8b02camr83170925e9.21.1798009590816;
        Tue, 22 Dec 2026 23:06:30 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm22139502f8f.1.2026.12.22.23.06.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:06:30 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH RESEND v2 1/2] ls-files: use the advice API for --error-unmatch
Date: Wed, 23 Dec 2026 07:06:05 +0000
Message-ID: <20261223070606.3963766-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xmqqzetwrhzy.fsf@gitster.g>
References: <CAFsHQ-aCKKgwamS4mUhAf29syWXS79VU7HGj8ppy5FZ+uqSYCQ@mail.gmail.com> <xmqqzetwrhzy.fsf@gitster.g>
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

> This is unreviewable, though.  Your v1 patches did not have such an
> issue.  Did anything change?

Yes. Gmail wrapped long lines in v2, so I tried sending the diffs as
inline MIME parts on the resend. I checked that the archived patches
applied, but missed that they arrived as attachments.

Sorry for the extra work. I'll use git send-email for v3.

Christian
