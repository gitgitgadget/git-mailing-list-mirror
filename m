Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009595;
	b=GB+zj/rnOPRHlu/c72/vXAg9wEsnTcA05LlTcIXLzTjuwyqAxbQcyMnhWReN0DH9jXFU
	 Yc+7H1Lnp0iG4d2dN0cITFnTNEhxIwD27Me7yb1ra8DHjtLP6YyQmA7o5r5AfaaY1PAAU
	 jS6VlJDqOpgE3jvSLRFQgIrCuiiFMbsI5b67RwbsPNv7x2KZKpbFHURYsxPlHTPKZYJgc
	 VeGxT7pRv5x+kzu2XKuWr55O/BhRX+aCWnBAWhYJIIQEApY0hkHLeEQM3xF+kmU8lPhB8
	 oKVNtoYVX2Ds2JIBUQBAkWZDI5rvT8G8isVTuIMw/y/jPohXFdRstQdEBoQ9+3oCUFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/itb3pfXZR+LuTeA60lUXUG55puuezp0r8a0w9hBFmo=;
	b=JFsdy7BiIHvUPDbsbomVkyK5AsBPy0qCoqN9720sWYLcP5uYg2MvHvFvEuyhFtjeRtM+
	 xMFN/Zt5hASbeTdUvVoWSppIzY4OPVp0sMq49hAEuq/HKSkFbh+IjoCLDpuSr1Zgu45ti
	 DvX/BZmZCWuLGX53dvHxGxhE0NB86oz5IZvqk6GkMh39Sqf6ZXysEmk4QUq2h02YdzrIb
	 R0eJCnz1rZQSwXUB5ZTRogYiJqJ91hSRkmKFqfUZbaKZilhJUuOzvcQczPCPfTkvr/xql
	 Th+678FJuDBWkKf6Gpb5nPXjHOktSq3QViQMUPi5obp9LfBbs3Y4UlMTgz+sVhv0JlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnhG9cAI;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAA6606A685
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAA6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnhG9cAI
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso1113034f8f.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009594; x=1798614394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/itb3pfXZR+LuTeA60lUXUG55puuezp0r8a0w9hBFmo=;
        b=gnhG9cAIXDV2ntTtDohaoJG48am7Cm4oFSIIAyRnqU5rXQ2wAfRWXOdBuvjIatJI/s
         zAjrX25tCFN//ry7r3sOj6Wlwdh97O1IIgBkG0NfviOR7GiVky7K4lRQSzMvz5DGwdDJ
         ohAJyxsTKGky8UW3b+tWxyFMv7zAJ2uDA4QSLE4Rxqi+kTKowWDWPHv5QrutaUzc35/j
         zG05loJtFdf2+a1s6/NS3F/xC1QX6CS1vlFae8ZGZ8oVepz4cCaezhbzpgQVzZeAU60n
         Sp/XcQfsoVbIrKUvqqDjmCb0PAez4+0W0B2wJyYfWwUZFFGa3qJqiugKgiPnmqtR2ZKF
         IJ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009594; x=1798614394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/itb3pfXZR+LuTeA60lUXUG55puuezp0r8a0w9hBFmo=;
        b=hyWK6YlMbLowfKxlTsvsYpPZXY2iO1vpp2ok3i5Qwfl8ivwzgfKudGI3pjthCjHnqH
         A5fIoK+b9yWJ6nuNBN1xX6vn0z2LHTxeie5HsKirwI4Zg4vXWodrtCVdW6lmgLzVv2xY
         DPg6aNlri4U0m/XGSjzTO35vadMt18EJ5uXGurk4RKPEnLd9RvbuSPlw/O4rbcFsuPne
         860bkvgVCEXKRMTNqMhnXQoDt0lML6zlbHh8K3swqBxkCTj4ZODQxnABgK8haPDKe5Uc
         O4Lm+11FcWe9LOpU87Cj6cEArrphU5Kc04RFBSYYMmJhBTuaOFJY/Z7DLQ6j9VO02h2Z
         bJzg==
X-Gm-Message-State: AB4q+uFTjmAAGKNew/y0Ui6e0+CV0ZLON48aO1EicCsK6qBzzsT4jTr7
	u2iwMAArcORIYQbDEIhI68SViUX2Idi2P0FFQgY4koc0SdOoOMwuWCaCCEgDMw==
X-Gm-Gg: AZFdTZem8AKNHlSJy2Ni59Q0jnPA59Wqqz4c1UWV37qa8d6e6c3OEP+LJcRSdaafTeL
	glrv/hhRHWd9mGzXoPCOKOaO4IsP+grluND4Jv/MVd5NS+Nkns901RBd6ojB607UC7vWzkxGybK
	9PZPiuHHVzo8bWHGA5VvxWOBLyxawLkdZ7nZirII0Owf1iA22rypCWg8wSWsiXsxz+WKcosgkT5
	en/JhieE2PsXhG2L2XZnIR7I9onGlZPJrWW8E/am03T8ZEgelZ3vYi63VjwRiGSELDcsYE+Qk8M
	ShZs2nspOoiNBOsIFkZa4oTaz0gonCcNQIsDEHzsXTl1qEWUhi4Hh9kiWvDjWI5z8Cf2YmlegFS
	oPHAgAEimBVOAvXiZHbLSb2N/D1H7hKoNEBwF+XuZ3fHxvdrVvQk+SMV+nlCfZWDBa+XZ37+Adt
	7mvgUvykdTNmfN/zK6UQEwuZ2mVSoeHNiM2QFL23hdnCqnZPBo91eenXZInxOiXyzctan4JC5dV
	Ewd5eW/AxzJW20DdY0Ufu0JiFMSpogxHF7U+tLARFH/hHxpEiDRWpgHMYDzgss7UDNKHvbTEBVA
	1vRlYusmvScdJTxEHBM99eBCsiTzTP7LVvGNGfcCDz6KXHvlkx8n38oNehe9vaR5fGcdFgPtb1U
	gifTRFdLEkz9iroKr
X-Received: by 2002:a05:600c:1515:b0:4bd:c066:d4e with SMTP id 5b1f17b1804b1-4bdccf63629mr68802315e9.17.1798009593856;
        Tue, 22 Dec 2026 23:06:33 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm22139502f8f.1.2026.12.22.23.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:06:33 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH RESEND v2 2/2] ls-files: tailor --error-unmatch diagnostics to the listing
Date: Wed, 23 Dec 2026 07:06:06 +0000
Message-ID: <20261223070606.3963766-2-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xmqq4ic4rh61.fsf@gitster.g>
References: <CAFsHQ-YVrmrDqsCoY77q8K0mR3CF5rO7M7rkC9Rw3vJCLgbjSA@mail.gmail.com> <xmqqv74krhyl.fsf@gitster.g> <xmqq4ic4rh61.fsf@gitster.g>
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

> This hint is overly long.  Can we shorten the message, or line-wrap it?

I've shortened it to "Check the path spelling. Is the deletion staged?"

> At this point, you do not do anything but call advise() once you
> determine that the advice class is enabled, so you probably want to use
> the advise_if_enabled() function instead here.  The same comment may
> apply to [PATCH v2 1/2] as well.

I've switched both patches to advise_if_enabled(). With the key
unset, we now also show how to disable the hint. I added a check
for that in t3020 and set the key to true in t3005 so it can still
check the exact wording of the error and hint.

> Annotate the "fmt" parameter with a printf format attribute to let the
> compiler help authors of new callers catch their mistakes.  Then you may
> not have to add an extra comment.

I added format(printf, 3, 0). GCC and Clang catch a malformed
conversion in a literal format. Since the helper takes no variadic
arguments, they can't check that the format expects exactly one
string, so I kept the one-line comment.

Thanks for the review.

Christian
