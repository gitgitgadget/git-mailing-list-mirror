Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590502;
	b=OHMmuuZdLqhG438Atvkm5j2StWsPUcgT+PXxIN+ytSGYNORZAWQ+fMLZ8gtEJxzbsG1J
	 QR8RJ/kSC2vcefatyjo8j/6Y9A7q51GhKAV5BEVEa2VT90z1mS+kp9B58F5d7msS+ATYg
	 rro907cTB+YJ57pSEVpbB1plMfbmWepownGhJ1TA89ZAX8EXvx5I+OiWmNc2Jw06rv9lK
	 K+g3+2UjgRno07uCAuwMxTHPNckRBBzffFxN3yGVv+D2s2/2miSNRXQOKSNI6K9CnlYj6
	 A0yB8OG5sqOqx+0wjGoZ1qmPnVsu2UTHgohptoK5wVKFHvfpig5DAcwdjWr5+5k4CNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ECINWjFLhvK5mIhWl94mO2vFmWeRg7eyG0xQ+sC3Ykc=;
	b=rUNO2P7L0sHRC9SwbmKNwlYBDDrP9KFYrjlx4lcNx18hEvboC36aiRI4R3eBZgsh/IY7
	 A5SL9SULwFmysLnK7wz4cVKCx1I+U2O0c1/BMPInT3wakyQnjjXDybGFb+oMkwS9PKWkG
	 r2UOxNaCLx626gtFSa533SEsXjE8DOd12TrIz2bx/p0phGHOMLL+JdlqkoFI17Vbnx7Gs
	 v+A0aAoCqW3YkAfiBvMA76ee3sLR5e6NZjxfVxokXYVxHOczOlbcjOwD43gwIgJsI9trk
	 eaxUh5XZA7zZqI/PULXshW5NqCxFiaFUwdG78hC7yJtBm9WiD31RzsLjau1NykvHAmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuyPCioi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53846606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53846606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuyPCioi
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5552e47aaaso57147866b.0
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:55:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590501; cv=none;
        d=google.com; s=arc-20260327;
        b=aQfKR7E03rnfhB+sT/xpHJZp9gIQSxJlUTXuBf0Psuliv65PC0MkugS3BtTUbLEPIo
         5ur8HR1ENI+JjMrfsDkb2nP8luCAQgbYspYF5EkcySL7l+LszMmpktLEVTl0bO1WN4JB
         gIXeS7BlBsrj8p2JaXHMulDpD1YXapVNQMlBozofYMPIzbuDb33zv+eT9b3YkpMsd+Jl
         jasEiBPZ1EQwYzDhFox7i6uhWDrmDAhx6LeqDT2wnQJXadEoTc9/qAaBXLzvHFs/ZLdz
         OaQmO4sCY7uLTaYuGvwfgTJxxq7mq/0Iujkt7tz5FQt5rFHUHXpUXSdquH7ECoF7eAlA
         EtcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ECINWjFLhvK5mIhWl94mO2vFmWeRg7eyG0xQ+sC3Ykc=;
        fh=htHKPe2cClinQ9DZFp19R6C8bFW6B4+uAtCISCCCzYQ=;
        b=iEJSzWKL3dENTKnY7Ug+wnzG9USjXseHCpa44mkrRVBjrZ0cy13BDNJ6lL11ogdDP2
         HK3odsH8ChworB3Zx+CNw6qgbydYoMjX4GniHP8BIypv07o3ZpGZacl+eWs6hSQp7Lm/
         d5vlHIvP5cY9NVdZjkbqR1/D+C0GQgfrF7bXGMc8wEZxO4yX/6cnA6YIARsBWghn6u8Q
         3bMky1bcnZzF2Ew+9Ir4YixmGKiGI7gfo5wTzmsw2kA/T5ULxAN9VvqOzv4h8KHP3Zwt
         i47SXgacVFedUM5YEPHvA2oalz7EdatGJT9sp3DqC16vDC+kKggKYkoSOEjsBbXrXT3f
         BUKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590501; x=1797195301; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECINWjFLhvK5mIhWl94mO2vFmWeRg7eyG0xQ+sC3Ykc=;
        b=OuyPCioibfDZA5qlGqUIomRKO3t3peOWcwa9tBFveY/URKJSV76lm44t0PXN9qoS68
         QBacOSNURt44tzNFb2vawQJh6DOcz896Ua/XbFPPfL/uLFtzV5B/lz9+5/TlJBlAFyRo
         GfkjLLewYhMdsIQ0fyC2j2swghj0y+TPhFfPudiK6tzilNu3Q849P+DpB0tUUkXlKUec
         CjfSTWKAZ6v/ayNFWqH4UHYnS51LtkZGD8N/tpFmjGGzMWjzhTABDoAzbvNMW4NERbjq
         /Q03vjMGEOj2BO/ZdlBCN0GN5hDBlR0hk6hMD+mFCDvM/tF8m7XztRAafuLswdIzcfUm
         yK4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590501; x=1797195301;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ECINWjFLhvK5mIhWl94mO2vFmWeRg7eyG0xQ+sC3Ykc=;
        b=XZ4AgCNjMpI48NlzyumawXtJT5WIEk0meCiGB0zeu2tSAxrk9U/UQHaeN3OzIO4gZw
         Az3ZDnYb2rSTXIeSIow1z1GKdNrduCPio4kyLuLvNP6PmHJnaTpELgn9d9g53718gL2p
         EN1je3FCk0Kof2EjnIZXlHgekEYiYEE0+456ES4PrlYA1dLvYefVUZ68jTHbR7hgFca5
         nhtP21jD0sscyeRe72u87+Q3vzmf+TevEYXPbU6iOT43cE4h6eFGJ2cI4MjaLcOxbFvc
         ADjk0WtqWLDz8ydr+p61IIPzVinGZMKU0uin4HgeBwDU1zSWKzuAbbiJHFqMxnAC255T
         fDjA==
X-Forwarded-Encrypted: i=1; AL+hErHI5iJ2X5PV/Rkck+/39dMhTNKy/G38L5F4BIhFSEY38JhRxgkjLl5QhZGEMAwfDxZ7NMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z887EShvKocYPpN68MNW43OdOubtHkWnaUvEh41fR06rnJsxFaR
	asKiDLNd1fvSCnogvEcDkEF8IZ+cQkBONbOHlvmFfQLbPuMz9qTYvW1flWeEdHGso8KzFToU3yf
	85QyZUPIq5jIAlB567n8UYNeCy0PFEAc=
X-Gm-Gg: AZFdTZdPJYVLe21D+/IVgmxu0sYTa83VxpWFoGEjEUSOAE+G00FnLBDYy3Kd6g8CIkT
	r2asRoCZfc84QHcJHdVRj1Nm6IBRoy0Y7/sJK+wjR9vC2w6DPXK0OUlf0+FzTHnan5/kT7mDnjB
	69GuGQBI5XwmRKIZGlaWcm+3YMvHJHJILJZI649PsL4EuH5ChW6/NfTwqvazDbszXf1jd6QlrJu
	7QmJM1baO5ctDBnKnMrMlvsyKYXmAz5EdGQbYY54NELPGLSWDbIo2jVtbt0w7SKeGXkbY8gI1v1
	/9ZlFtIi5s1HvrYaE0X+gxWE0RmYPyaey+iYNcH0Gd/SHkjs3Y9GlSQT6HWVgzfMwH0JMVegjiR
	NvGqVJuu5BvwCkXAeFuAg0PRi6ou6ngJW0wzD
X-Received: by 2002:a17:907:9693:b0:c55:4c0c:b500 with SMTP id
 a640c23a62f3a-c554c0cb843mr130147366b.9.1796590500556; Sun, 06 Dec 2026
 12:55:00 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2464.git.git.1793104847288.gitgitgadget@gmail.com>
 <pull.2464.v3.git.git.1796373904432.gitgitgadget@gmail.com> <e965b5bd-fedd-45fe-9262-aeae8a911884@gmail.com>
In-Reply-To: <e965b5bd-fedd-45fe-9262-aeae8a911884@gmail.com>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Sun, 6 Dec 2026 21:54:23 +0100
X-Gm-Features: Aa3M54rJ_6VXioLoRHbfkBbfhjsEgtu974FgnynmsIifS-3YwXDhdUZ6G7tJz5I
Message-ID: <CAHwyqnWSCj-=BJbKfqXFBMwRXe+DNokOkQA32d-YO-c6UCQVFQ@mail.gmail.com>
Subject: Re: [PATCH v3] Makefile: let ccache cache objects built with the
 precompiled header
To: phillip.wood@dunelm.org.uk
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Ben Knoble <ben.knoble@gmail.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

> > --- a/Makefile
> > +++ b/Makefile
> > @@ -2903,6 +2903,13 @@ PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
> >
> >   ifndef NO_PRECOMPILED_HEADER
> >   PRECOMPILED_HEADER_USERS := $(filter-out $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
> > +export CCACHE_SLOPPINESS += pch_defines,time_macros
> > +no_pch_timestamp_check = $(shell $(CC) -Xclang -fno-pch-timestamp \
> > +     -c -x c /dev/null -o /dev/null 2>&1; \
> > +     echo $$?)
>
> This check forks a process each time "make" is run even when the
> compiler isn't clang. It would be nice to avoid that. Do we know which
> versions of clang support this option? If so we could check the version
> against COMPILER_FEATURES as we do to choose which flags to add in
> config.mak.dev. We only populate COMPILER_FEATURES when DEVELOPER=1, but
> I think most people who would benefit from -fno-pch-timestamp should be
> using the extra warnings anyway.

Good point. v4 drops the probe and sets the flag in config.mak.dev, so
only DEVELOPER builds get it.

I believe the option was added in Clang 3.9. It will check for clang9,
the same check we already have for -Wcomma. Apple's clang reports its
own version numbers, and its 9.0 is the first one based on LLVM 4, so
clang9 is new enough for both.

> > +ifeq ($(no_pch_timestamp_check),0)
> > +PRECOMPILED_HEADER_CFLAGS = -Xclang -fno-pch-timestamp
>
> I was confused by -Xclang but it is needed because -fno-pch-timestamp
> has to be passed to the clang compiler rather than the clang frontend.

Ok.


Harald
