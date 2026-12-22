Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797898108;
	b=dc88SFU9qFjBQvDtbbmiAVWmVl8y21HC67i7aNQyFLpSxzJTa/+aweFToeFXMrReTnMv
	 j3wpD8xlHFMQfs1Wd7bXpG6mdVRf+hTIwK2oaWepwvfck/eszmeo3NBGfERVBPsq6ER8Z
	 uIC7iYBe5WW0qG/scObRfa76Yg6/B8EbqhoSUi6Jv38PUgbwchYNoBJ2dgjfqaoR+KNl4
	 9Su4y/uOZ+1Q6RvV+maNyZnbgFESNekP4vgUIzBg5mVcK3IPGNbpvqXDHTpNz7UB3qChR
	 7abgg7D7eIrFuvQ/7ghs3MdIR+CvYs01/+8U9NjkYyHnhT7sJlFV7ck7mSwzDGPI9oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EVfGAcJY4KHfTQkS2poVhymtr+rnFLwbNtRZ+I6DrSY=;
	b=Dct9G1oeXOEg/ANmyYRq5Y0MywipdnzrXGCamgVDTHi7/KR2oqXxra3cka+nYAl3mQF2
	 WFeV13EkCjYj1CQhu2CXhX0awVxF0ZZiLHm6527/Y4rS1ehxTr+kfm0p7dArE5oTQZkHc
	 GomTsgQrlj6pP8NSymw1aoU1+fWtqbwbGnR77OZULHKY9hUI3wSlvpNTbdqelrAHguBIy
	 X6ZMUt+VC+HTIJVcZmG92Xo4GXTLRO+dyRxcrZoz8p/u2YQTwjFCRlklaIM8D+AJMrgLz
	 SNK1vbMUKAK425uk+mhidIQUuRMJ+WNSmTkce64xCEzBfSl9L8EKtJnhnDT9PXK/eLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H26Q0KnN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917F1606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 00:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917F1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H26Q0KnN
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c521de65d01so42463266b.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:08:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797898106; cv=none;
        d=google.com; s=arc-20260327;
        b=Zh3V1bI4dNworHDIKFRN/x+4ykJ2ntQ2IJFRoSqH9wtRNwTOLnf7sLeAupP74AvTyc
         9Fr5jgwMrpEOWwfVE4EAP+Yeewd8QjbJPOOBsHLjio8B1watcsaaKNDrNfe161/C4B1k
         AlCyZVbusUBAlh+Mi1UPB/yTTgxdFf2pbnEE/cknKiOoVcy8Hznq/nCrMGbFff39uAMM
         NzrvftsQolPBzUf3+BZkkujS2MYah9UG9rmdTRZjTDArwUtrIq8THTl+4bvmzQxHSyVL
         xCf/jZlzy6eWKllw2NWAvf5yilzhn2j9aYHTP9ovmuD71gzXAmlUIx0FA2/dc9OixCn3
         kkvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EVfGAcJY4KHfTQkS2poVhymtr+rnFLwbNtRZ+I6DrSY=;
        fh=skK81+UL0JFHRm5ws0hIefDqi+HL17HzWyTyw0Ze3kQ=;
        b=F9IIj06vkc3MdtSjsfk776wYtNkcFX6kkYF6QwsBhNu0zoHNmhhxwwV956G+Q2EhhN
         1AJubuwkvoJ+7pduccIkCrQYtABgj7GbcSTrVZ2ZLDqfTz1sLI/twubFE9WxYH1QQBA3
         Zsd1KT1ws9p6j+Fa+jVrMoXyzSpWZ6rOFBWgmLtBFURybLC9Ht2ycguygI6Cp8cKGx28
         Y6r2wXT3QzdaJsQtx80MriGr3+2xRiPxy625l1WTSCJfrCFQ13JulF4OokqfdI3+3NbH
         sdjf6DBIeC1fOLbMqm5hNDSNVXY5Hi9RGMXPRkcR2FPBM6/2LO6U5ZWEZ1PJ5ezLGJjH
         jN1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797898106; x=1798502906; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EVfGAcJY4KHfTQkS2poVhymtr+rnFLwbNtRZ+I6DrSY=;
        b=H26Q0KnN1OLC7mUZFKWDS39KyGLtAEMj+qzkXAvSgg4s7egoJJtpVnV4FjxXmkTofn
         9kKssvDc199JcScgg/9BohdiTnU2Jf4C/xU9r74eIIysNjwZnMR66Arm6Oh/eRKa3SIe
         5NnslZQi+QzS4O5VB56/VcBiEew5LrytyMfSb8grg8fM0s3+2jYBAtsRfsiV+Y5jNMuv
         S4FMuRDm7L7wRhpHwVNP30Gq1LhBGtX5riy9J8EfeepalhMBGIYhSCXSewGO41TeTN4I
         WUTcVhtcnErBzdTZkDtsKq5MwlUjOjVUUpPOXXHFrlJiAl+khogxello7LCSpgLhlcjJ
         wsAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898106; x=1798502906;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EVfGAcJY4KHfTQkS2poVhymtr+rnFLwbNtRZ+I6DrSY=;
        b=iwiDwhMEyqXFTohQPufxot3Rms9S0ymvPILu/nhjch5ZnJZy20n7lXb4PZDvuch94M
         xEkXUWMsyy1DCMyr9d1iWvUbao/RZYREmyxaA58JCdy7wbSblXYcM/uLrpCxeQTPtMUC
         dUYecFcmMCCcGwE+laodlfNFF69DY5Y9fq8rpieZ/EsCsdk9j00dmrYj5NfW/VqaJ5PB
         ckkie7a69GcpJ+c3zgNFvYVCZZMM1i4/CipkNRqpv7zg/IqkgL8EDa4GCRWRV0kMhAqo
         lHyNotTHzr3LhTNnwQ5jJ1hiUuVCzLdiHgF5qC6bGidfGYuel9nHK0ne9M6hKtMyak73
         +4yQ==
X-Forwarded-Encrypted: i=1; AL+hErE9tTkApC8+tWW1mUqndW7FChiDyMEnUtJtjpVKWEnRnLwMuNTNp0X7k8Eu4A3qEdp34Rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgn/mDMj0MVkY1aYHk2DcIDmiCdU8XM8+DZe7n+PMF4YjpU4DO
	XU2vw8yMQA/cKLdR+xI12Tef1M9afTWEyIKyxrcW0+Ha9kGkRVTK/FI8Smn2DgAYhEkn7tb2OMf
	rmwCjpy7zVJuzQsSsxGRyYX2YH+HiNCQ=
X-Gm-Gg: AZFdTZeD1PCokfpgex9rRAnxt9p9IrdiqBN7yAeeg9Odr9+mtMIJdvYqWfNA6Hlj/4S
	PZ8fds1CWnHvpJTbwFF8depEgoTY9ObwyP9QSRNQoSeXHFdLEHeP0p7cIXWQLKv99cv72jBJtVx
	kwAbAGEmvtBsr6YLJYCnZX2i8yoGFN8NFTJtR7V8/5JqV8Om+ceWKyH1naabvSy2+4Zge+5lUf1
	56NF6zDI2Ot6wNnQl64J4bAFVu95MKMieTS8NQOlkEJGXovzKkyhhJ+CgOCkZSq4JQoqgliV18Y
	kMbSo2cPqlePr3Sfvo7BoINfM+rWiTlKbMFurFci0t8LWKbMvvkyAYLKUEXYbNMKDUSlhCSnomi
	FM7A0iItQ8FFCZsVVqDdHUd0hZgXHfb9D8m6ExolvX0mhG75lAqhxaUKiQA==
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id
 a640c23a62f3a-c59ea5ff396mr8707866b.1.1797898105947; Mon, 21 Dec 2026
 16:08:25 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
 <xmqqjyl7pgj1.fsf@gitster.g> <ayTZ8tTOk-Q0urcm@pks.im> <xmqqik0rqbt3.fsf@gitster.g>
In-Reply-To: <xmqqik0rqbt3.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Tue, 22 Dec 2026 01:07:49 +0100
X-Gm-Features: Aa3M54rLToEcWAsoRfxqio7z3kVRmdGUVXFAUn5A48NOGaUImftt5uVQptx6Fns
Message-ID: <CAHwyqnWC+0VTZgsWmXF=_PrUvvet5UurQLQwPwyT_XBhaDMNgQ@mail.gmail.com>
Subject: Re: [PATCH] Introduce guardrails for agents
To: Junio C Hamano <gitster@pobox.com>
Cc: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I was impressed by what a leader of another
> prominent open source project, whom I respect, recently said.
>
> He says that he has already been practicing extreme vibe coding for the
> past 15 years with Organic Intelligence, and is not disturbed by the
> recent trend all that much.  When he muttered "I want to see X happen",
> his OI agents worked on the wish and delivered it to him.  The product
> may initially have bugs and needs to be iterated, and that does not
> change between OI and AI.  He has been focusing on building better
> guardrails (better test coverage, prohibition to tweak tests to match
> the new behavior, etc.) and that would help both OI and AI, but most of
> all the humans who cannot trust AI agents blindly.

Very interesting to hear! It's quite beautiful.

I don't suppose you want to share what project this is?


Harald
