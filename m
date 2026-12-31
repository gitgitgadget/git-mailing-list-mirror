Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739994;
	b=kDHEV6wR9JX6yDsOAC0TLp5h2HUglz6bMOzRgNdvi/SqbmbcwZS+u8z+eUl7X4i0P1c8
	 37i9FOnuwi2cyfHCglrNKpAPFhElSjGTDCUNyh+WxJ+EMgyE0Kz+9zhWteHX173KGXQd7
	 B1ezjAL6mX1lt3eYlsIEN3z09vLhVHu6Cuyqj9OhzeLHF+0a0tS+Kn0W66I8dYuJ66eXd
	 sqObQUjhXGJRC8gbQWtFmbD+JCQAZiy4wiJgKREcSAbAnNTPsav9rj4RFrJVgTzemp6Zp
	 PIU2gUESYdSFy51DQfRGdrLPG98+nDAge3jFpoIvmyOknhnaFCEj8HVhIu0D2yJ8OUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=L4zkJR+pgVQuGAOdB9d8FcEwIh3LBbKwEHlYUc/AjuQ=;
	b=kK6k9u+FJO+o/RCYRfBZMWbZyvrxxGPXPtJU0CWby/zKn6tR32BppxKm2HtRe583x/bF
	 5+PbeRZSbUU5Et0Og5S90nOZjhxjv0u9CGiRqQvfc1RjiQmRZ5+SLQTKle6bEw7lfoGCQ
	 WYZF7RFXWV18icOJIE0xIUGl1lv4DSpkajdFAiJZH3iDsgMJqqcwvr8YqtmXwqinImtEE
	 GA5BmiPJCiVdHi/aNOF3cPSylVFFO0+mUN2xxewUb3ezdDVFjn7hea2wgHOCEFbDFTKxi
	 rZ3W64yHRu+mQz3yTtcvc1cQ1MnQBdPV1Mj1RijxY61LTk+XiDSd0Ga0dSVmyJdco7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNUTg2Si;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BD1606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 17:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNUTg2Si
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso63222345e9.1
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 09:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739993; x=1799344793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L4zkJR+pgVQuGAOdB9d8FcEwIh3LBbKwEHlYUc/AjuQ=;
        b=VNUTg2Sif9DA9D8+EzrsxkqzvBGL1Vjyi+A87bIDVfP9tEcIHgZjeICkbJHPTPS6ZN
         pGfjNifyIZEs4WJQvEoQe+3qbR6RImQjNEt16IPhj1IRXWi/N+qSSjPl2TEVnuyWPazA
         zJRP27lT2maYfFCDklN9JZTWUggFOFPMSizsskrlxCtiGIduLOxi2/80/nuIBQPE8PxE
         YUWwNuWTW1KyXJXaxaRrq84JNtslJ4wVhBZcLD943tYmVW3OwFaR0FMHmg9XbRuwc2Ri
         fQi9gmYJPu/p+KX/jUE+AaPmPRFrfNvq10/a0v9imAqo/xJX7iCpzVVcT+opvw9CwmgM
         rorQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739993; x=1799344793;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4zkJR+pgVQuGAOdB9d8FcEwIh3LBbKwEHlYUc/AjuQ=;
        b=PDWWSfOl0gCIN7CfguyaRZHncpy3L8v0ppcptf73qQSv4OxcQN1u/JsqeGSpzxcI7S
         s4Ym8Do2GdWYj5lU7P4bXAtre1L52pZpkCafv5/7Kd52xDvFK7U1hK9MDT2RnxLRcBAf
         +VNuhZetgxJ3W6rClag21457Fn99Iexxh6zTp3OnH99x4MoQQ+qgv5Hp63Vo8WQoVBiy
         kAMmqG1P5XjuDXhs+9eHDEREkxGflcAuRzLW0GMiz+PjZh3fkHuYd7fWVrNxJO8SoAII
         oL8j8Z+efhfcr2qk7vPozLJDx4GSyq5kPeJTFYDfR8MhqsPjtfDStgnOlkrforlKvkLE
         SMmw==
X-Gm-Message-State: AB4q+uEKd4cOAxjbghOUXq+h7BJZ6K2nealRCuq3oFpQsQxI3qH/FNxa
	dEdJub8CN8UXJQivEJiTHSJsQ8aUIRcq0aa2sUmPRfj9b1ojvCwqSZiDwspyT/EW
X-Gm-Gg: AZFdTZfgmQfiRHcFuNbF/5AZ2UnNn55smDeBZr1ns1JzRD2J7APHYHhSf4xTRIulfKn
	byf4LluhPCrFl59I+LwDN+o7UINC4aXpj6zR6bsLpoLdZ5OX8rh5ZZ8aQDfenZt7bCQmoX92HSJ
	dPzTyoYDqWOzz3iDH8JIqPUpGzB/acbDa0jU/pVJHH9/aGvbA3IuU+NT55G3wZXnGC7RWQY5Ueb
	g9mzncBgJxjZOqf1VOZxwhiAzY6RO1hfQdYpZeXobiep/SEI3I9PUG2HWZZob+raHGuzZIwhPg7
	TX1UkGZBMYs+RVhY6cxcb3wpAkTN8hCvLqSt7e4YPDU+J+FfSUdSSrM6zh90vMXRd28ZAyrun1t
	4t3mYdnbhl8/9scp7aqVxKfYafATa2zcCBqbzw6TQybp0cR0idsPX4zOBp2GqttHKUZCbD0c/8C
	mytxiLkfZlh9zUcIiNsFwUT/CctqwC0IRvggWhqqEQJnAD38EDBry8qR9sBoFHPTOWkUpRbot9u
	RcIItY6fbWEXupi4oivjp26WmsrMh3Wy0Lff8vkqo0hhWN8xz+Re27Y/epoBaj3oJMKqnO7KLDs
	fqGsppHhyQ3/JxvMLiD4IFnMI+mpsR0Nh3C9VxXEeSLxAkxeovo6HURt3BL02tXraT2OtMHHzyF
	bZsjNotC8fyIF+4Z9/Z4KPXEOb/AEYsYar6S8aPqHrg4=
X-Received: by 2002:a05:600d:82c4:b0:4bd:b66a:f585 with SMTP id 5b1f17b1804b1-4bdcf8cc7famr501262725e9.18.1798739992737;
        Thu, 31 Dec 2026 09:59:52 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm979364805e9.9.2026.12.31.09.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:59:52 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Mirko Faina <mroik@delayed.space>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH] builtin/fetch.c: add the --skip option
Date: Thu, 31 Dec 2026 17:59:36 +0000
Message-ID: <20261231175936.1423996-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <2802f00f02712b216e1fb20636a82f4c65e7fabf.1798666474.git.mroik@delayed.space>
References: <2802f00f02712b216e1fb20636a82f4c65e7fabf.1798666474.git.mroik@delayed.space>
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

Mirko Faina <mroik@delayed.space> writes:

> But sometimes the user might want to occasionally skip a remote without
> having to go and change the configuration file for the repository e.g.
> when we know a remote is currently offline.

You can already do that by overriding the config for a single command:

  git -c remote.foo.skipFetchAll=true fetch --all

It's a bit of a mouthful, but can be wrapped in a shell function if
needed often.

And if it's usually the same subset of remotes you want, a remote group
might do the job:

  git config remotes.online "one three"
  git fetch online

Neither is as flexible as the negatable patterns Junio suggested, but
perhaps they're good enough for your use case?

Regards,
Andy
