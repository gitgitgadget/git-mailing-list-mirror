Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514505;
	b=dSfQrfBued/P4zlb82qW8vvABxySS2OGixTMYeYdGvk8sH54GQDCQqrTopRL7ke2MxNs
	 tAGjV/qGkIdSuePfMMxfHACrIXO5EArocXXrtRqQxdhOIInvbs7XewetXuQirGTrJbsa0
	 B6om7zLgpV6o1y7ffzJeHOVAJXCE65fzyLgpkKi0d/pqVCE5HcVzQM8Z11BK9xPoHkZGi
	 bMnJ0vy+MPrB0hmyZUsd0K5aaPts3t2s2ccSRyAnxhwSUutJ9vd++HMO0FUHIa0dM+CP7
	 U5bf1555j4MUhprdXCmuWZtgTLJN3Eg4n7zaw8Yrj7VYZeu39IzHi0V4iZvWdinR+IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4aewd2YQykWozCBFDeA7NUJGqERzUFLVHQiMWUoIgxc=;
	b=tlkaGsbqTy08P1cNhxxykMGUWwBR6gHhL7NrEPsGZRBT1/yqywC9ERpyb7PlCELgpTXV
	 X75BNp9pCBPci5TSkAHFF0WFv1crPBD+1OV+jL3MltfZvF45VpjrBlEI1xdvF9hEmlN2o
	 tB1YkJUB+c8Bt0ungDDi7lAMMoB4UlkrocDYzCJCZNyRO1azxfFuAX7qRfvawNJ2H1T2d
	 hikA8e+27pl6dO6v4ELatPvehxHNliy8eGbSY+wwU8ojPPxgNS3jSdcV2WVkK1has5uEr
	 CL8VXgAumvWsmwpRwHFKs1OHHzu12Fdx8t1yw2aXW5Ji5Wj9OF5+dN8Zy+m5DJxe7RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WekSwHSS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D6D606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WekSwHSS
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1009479a12.3
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 05:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514503; cv=none;
        d=google.com; s=arc-20260327;
        b=PO+U7LwmCm5bexb/QH0xiJTvMs/495AGQLGD1awlIFiBMyukwEzhUniZEPxE8Qyu2Z
         iXZpXP+ltUyBbpFJPRHkJG2NPtr+HsJG551N8JH0tH5bqc1NO9dBva00F41vyk2xUzC/
         bQwvsh2T2/XPhnnAzw4/8FQrIKNw9CwBALCo7mocI5ri32I146bkbZTunKVcBWIO8hzB
         uxledzQOuFxWxcWRqfFTXPdXNqISw3tbLuK3KMTXGvxTHhZKsKcum9sNXQFhg5AbXHEX
         JBMjPZ9rwGBUgGPfKqCvLtp3hjdILvsYduHst9x/z5DJxUGn1V21Ool8GF4KOsF27IO3
         8lqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4aewd2YQykWozCBFDeA7NUJGqERzUFLVHQiMWUoIgxc=;
        fh=NOp3yqDBZX6IsuYtHYd5GxlNEkU5itaIqqrx9+f14d0=;
        b=NyhcvYMPHlk4ibPuykJDycBwwBtpXcYrhjxEvjcDG3qzOMlmHnb0oQCoqaXlFvMhKt
         WJ8WvJdEg6M1b7HKHZEDPMhNwIoYMzgCishQWLlllQRFWK8VY2dn75hcokLFMUsPsg2a
         7v/xlhBzcdlm1y39KkhmAGLd0OlQbkhsxmruounemqB/eUGwnJOAYdhseAxbzjrsuJrL
         BzLkf9e+T7jFZ/oBywtX8/vIlFBL2yvuennU99Q0Y0bqgW+l8NDOGZNOqdmYSWDqOeaj
         U6RvK0YBmevLghH04ooXZLMJB5FfhQmfCfeKDblFWj9ks3MMOgjajyJVxLqVBHSwRxeQ
         925Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514503; x=1798119303; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4aewd2YQykWozCBFDeA7NUJGqERzUFLVHQiMWUoIgxc=;
        b=WekSwHSSI+IztZJKsWp3WXLApEfb51tOtBiifqo3pmF6SAbi+HZvnmoe4QxLLnipat
         XZ192H8GPZnA18O+nfnIujVi/4qshE7TDKTZrEu+4r8qd/FHn+OVReTqj8DnQVUvM1Ab
         /OGjMIma67w7p4dmDctkJldLvyhs9lkGRacrad+WIVdQPAvIUncvOTP0LtB0D2IbyIoz
         idrK4lX/ipD0Nb5rvoMngZ+2kpCdV1Dflrw2WA6Q+yF/n6yBsd/yLuLnpu1i7yVqOUiV
         2thp5iY8xI+bobr7LdRTVtvDdKXINMqedMc0EhZ2MufwH1PhFBUC/yXmHLwlO78g3W7s
         MIug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514503; x=1798119303;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4aewd2YQykWozCBFDeA7NUJGqERzUFLVHQiMWUoIgxc=;
        b=VdgjrNrKidkfRnoXCLv/FMCu3XJ0oF0hgOeSxDBk3FIyZyOqMGwjvccqSXdRfUFikN
         yB4eoORhGbuvAUqRRetUVI2cNPrAlEU6LdMdZaRqA14gKvXbXYZUDEYSqcUw1I5PYzCX
         YkggEEjCanY0zZ06do5su9eO5I8jlW/5oJ91+i0VVZJj4mtlg05UtLDz3Qe9lc8wySo7
         /TIp6mizmkRqxIIR2wIliOFVlM8ahV02WesYtpPwt/mXT21YZpiQFL6c68QPfPSWh/IK
         Bz00n5J88ohM4anSsTi8xEvXeTxLoUqd7MvE9aWgYw4ufevYMPKnD3YxKDuH+AlGvFda
         PkLg==
X-Forwarded-Encrypted: i=1; AL+hErHLwa0D8TK1cAo8Upi75zGZNRXE+bdKh69MIKD22uGBnluLzaWaP8SmlxQPRXOqvx8QPcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHK891FkQFFPJJN6TsvgeBMBD9+jIv73mnDKU3KGIUfXKExk3G
	t47b/cJknZ8I13KOsdf4hFoYLkIjc2aqa2FgGZKNyo1LFE1PNMuA8o9qTK5cyTRZ2ISfeK99VYT
	EA61ax5CURT29ZpHU3u6Cszz5FxhomGY=
X-Gm-Gg: AZFdTZfGf9HIQzZHnE0spJU5fCJRrd5rIh0hxvOQ5p9BNKhA3Qrppl3asu58kYsB6b1
	fEG+Q2shU5qahriDFZzj6FMO+NTHk0m1Wt+cyAz+hBKIUFTqUhX/Q48e0oBwiBT8JAE2jCSHur5
	jZYtROYLLIntCYCzXwNclQfubVAeVbq7A3Vfanza1cbzxtbj3LjeAxBnM5Nr4Bch1JBf70oPl7U
	Rcs7TBzDVAaId4BBw/Urg0I0M7AI7E3TMZKXb+vO3SnBm1EGS29WsEVOPlO/clnXeciIuZsNJ43
	QQgO2Fgp7A1OWZ2Ni1aIJa67wovQyUukyfaziuNZeRzmIPBbLY204BX4z/IINWht3WUXlSfDou+
	DCG4drGaCNn5gXLbcimdwnITmdVtz8HRzl9xqVbdDmKKph28JpQQJdfzKKQ==
X-Received: by 2002:a05:6402:27cc:b0:6b8:f674:e099 with SMTP id
 4fb4d7f45d1cf-6cb36925711mr1147087a12.34.1797514503443; Thu, 17 Dec 2026
 05:35:03 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xmqqv74v7ntm.fsf@gitster.g> <CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
 <xmqqa4m60ysw.fsf@gitster.g> <CAHwyqnU_8EcCs7Ud_DFEhfDftq5osmz253SqURv07Mzx--4=Eg@mail.gmail.com>
 <xmqq1p7hz7n2.fsf@gitster.g> <ayPjsodTr1U1yBEJ@pks.im>
In-Reply-To: <ayPjsodTr1U1yBEJ@pks.im>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Thu, 17 Dec 2026 14:34:26 +0100
X-Gm-Features: Aa3M54q6vKTDZYnQokWajLP3jk10AzNJmUdjkt3YK3ECsmnDSKcgHZREjY6WOP4
Message-ID: <CAHwyqnVu62xUbgzAvkqWnVab_SsjFuVHDtbwadG-Qm50fz=pbA@mail.gmail.com>
Subject: Re: What's cooking in git.git (Dec 2026, #03)
To: Patrick Steinhardt <ps@pks.im>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood@dunelm.org.uk>
Content-Type: text/plain; charset="UTF-8"

> I have an "AGENTS.md" file that I want to send to the mailing list soon
> for discussion, where I hope that it'll help a bit to contain the damage
> that AI is doing to our community.

This is a good idea! Let's do this.


Harald
