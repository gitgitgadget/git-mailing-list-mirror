Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580263;
	b=OQYwjDIwddWY/csgCR6i+Es4vYvmZauhh//5MdTr5EchHqHQQGDcZQaKrKbKN90t5B7E
	 e/hiYXb3KEqD1KfmFaDSsYPL72oDXYauW+Eo9ixDI1WSm3j5tMcCvxwkeX+BxjDbiaKRQ
	 Zw4QpfZb2NYKoiYQ0kR0vSNOX45mLJew+C1pP1KWtDHXOz8Yv7AN72OE6WhpbHDYTS17A
	 Cpvc4hWwhMdEH6R2wvHKuq8EC0+pnFiReHHLnTKlMyPasMI9+Sc+Qb4CoQ/CY4Bi4BoUd
	 fz7AL2VgC+mncpzwaRkaqkRbdASazBvCX/WsuO/wCMKHgemRT40zqsIt41E4R2Z5Vhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qaHxuJPeINGC40G0BR540yQKFiVvn4CoVmzd/ebEKTU=;
	b=TPh6aCkbFOlHnDDg0poct6pPlKqcT63q3Cy4whr9IgInrIsIuaNl0Vq2ldNaJYNp6D6M
	 OT7G+MjQmhkV+UCEmDxb9fnNAaQMGEc922GEdHrONPluqaGtsRMmotc5KZVtFEQqyOe2i
	 ze87dcS+SruHhaUo4mWG4POGAHeAH76EFtMznAfnzL1V7FuYomx1ETVr0OPGrJKBQBkHM
	 E/2gPausRqa1mW/GcwrszQ4blQRQFGG/GeY9ZyOVmLDdRvVtD9K6OhR0CPtdRp1eCb+CA
	 YlFZzxtz95fsOde8d95YvFEN35MrkxPtlmQgklPfwYFe0qFKnAflJFkYq2z2Vl6Cc8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCBTjrmZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E514A606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 21:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E514A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCBTjrmZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so34987645e9.1
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 13:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580261; x=1799185061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qaHxuJPeINGC40G0BR540yQKFiVvn4CoVmzd/ebEKTU=;
        b=hCBTjrmZrgkCFNJqILoXJZJCi4WrEzv7pmT8tpBolxkRAphoYOldzK4ZNtElhiPl5G
         HwVIvkNR//Pwvc+ku+hEFbRKDDm8ZHe6lQDjIxo5qGOprG956l7Mal2jftjwf/PGJCqG
         f1GW9cE91x72SIZAkD5C84DfNuhivz0Q7ZwUZVrG84YHAZ+mZSNd0BGzdfm5TYLGs726
         8Icit+fF0ZiuMhxnoNp1ddYBwI5tucKu4kmukAKmUhuv6Ge+7/7O4j8OVT/SyObI3BpI
         icEmM+bopXqK/aShJ7oebnSLq6sguiEfpofsqwOdexfmwdNBkMKb2zvQiMrYZPpUxSan
         7dCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580261; x=1799185061;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaHxuJPeINGC40G0BR540yQKFiVvn4CoVmzd/ebEKTU=;
        b=2iLJqr9lX44K7X1/HU4a5BO4lWl6cjvos+TQruEuCyxApSwYVkNXzm33BspL/gv3we
         Znc74gyXqhJ6EiyBlHHkTSSdLE2HuykxVr89/CrVdje9g0e2IZpTM729UeTGuwAG8ZrS
         AnURX8K2vgndemEd0LT5g5ooJDJkqFV3Jbq5yE96vfknmgmAKrrjAiWkBo+dmI8mCNOM
         /rUZU05ti8BOtW9OnfmsmuJUBRN+4Mvj0RaVerTTbybMuS+KcnbCs7NeraEqvWrX74f0
         GaIfvaZVafqT/ziGDNAUguY7rKibm1dgUTIFoTO7vCc1KVpqwyU6vAQUOfW/PazAqlFu
         fTXA==
X-Gm-Message-State: AB4q+uHWchUV7+S8inkOwXoZKVIfPwm2xgSg3lYzjQTrlfSr6zdPlIyS
	aGOyFYzys96gzI6J9rNUOwV/Gg3zsaZu2YFV89gdLnxOcK2buUA0GOkb
X-Gm-Gg: AZFdTZfmhU1K9Q4dNaoFx4mMrZn44FtiqpG9RFqB2h74Ugm6xYLiR0Wyu4BAW0cT7OZ
	ycTd7UfhSdfSaUmwVgiEKlAQMezhixb0wJdCxTFt0Dnd+djqMYI13dxD3jimlfEO2b0SVyhCl1Y
	yHtjPTXC8JBEmAj3025l0O12JFplrdkSRD/J67RPn0tLTcANp7EIE3ddzE/Skw7pT3ahnlH1jzW
	EJl3rTdFD8fJGtlpVLj+R87bIIWWOdD9qAuy8CiVmGycHPcxaBCugAe6iMpc2+05uFVZqriNGUf
	CTFWskHtvzLD7qXY576A+hdCrS5HVRwlOJp/KCWtwmVseE87/N+G3x9851WGYxnHuTPSqUyisoa
	XXz0WfhUPl8ss5WYTzEuBxdqqE4ljvyCdLzPZ96opK6HFK6GOMOT2ELDTANI89/1O+SZttAztaw
	Ai3Lxtp+tD9ZFSPCwkw4htWr1zFhS5+LdSIjyAkhkTWyxxFK77B8JvUiYo9PchJ7iJQWJaYixIi
	1o1Bw6jvcF/tZ0O1HqJc/lOiGX7RjRHU0UyR5clvi2wCOjqFe46i1LOZG5vzE+ab+VQ8NTxtp/S
	gT22Gx6CJCT7TjN7P0gqFHpEn4CDtOOTejYK9qomxSZvU18PnZlMEiZuN39Ej2821aR2o45h7dH
	ShpjTnYD0A12IDWn7TPRhBEPYKgaapwsRUWKyl5euFvA=
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr357100655e9.1.1798580261212;
        Tue, 29 Dec 2026 13:37:41 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm598931965e9.10.2026.12.29.13.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:37:40 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Tanga Joris <tangajoris@gmail.com>
Cc: git@vger.kernel.org,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2] pretty: fix lost indent after newline in %w()
Date: Tue, 29 Dec 2026 21:37:27 +0000
Message-ID: <20261229213727.647652-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <20261121224239.161239-1-tangajoris@gmail.com>
References: <20261017081150.2295695-1-andy.koppe@gmail.com> <20261121224239.161239-1-tangajoris@gmail.com>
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

Hi Tanga,

Thanks for testing and reviewing this, and sorry for the long delay in
responding.

> > +						space++;
> >  						goto new_line;
>
> When I took this space++ out, no test failed, but a paragraph after a
> blank line then starts with an extra space: "%w(20)aa%n%nbb" gives
> " bb" instead of "bb". Maybe a test like this would help:
>
> 	test_expect_success 'format %w keeps a paragraph break' '
> 		printf "aa\n\nbb\n" >expect &&
> 		git log -1 --format="%w(20)aa%n%nbb" >actual &&
> 		test_cmp expect actual
> 	'

Good catch. I've added your test in v3, and confirmed that it fails
without the space++.

> > +	    Newlines that are followed by an ASCII letter or digit are replaced
> > +	    by spaces to reflow paragraphs. Existing indentation is kept.
>
> This only happens when wrapping is on. With a width of 0, like
> %w(0,2,2), the newlines are kept as they are. Maybe "When wrapping,
> newlines that are followed by ..."?

Good point. Tweaked in v3.

Regards,
Andy
