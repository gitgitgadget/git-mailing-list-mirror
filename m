Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329043;
	b=Yz13uoexLZFPnahyQqZuTP4v0lnFLBlZa8hfk1EU4txyH+L8iRvlW2DHh802QUqYfmgY
	 BPpS6pg5IAa9r2zhITpIvI8Hk/gwOb/sb7+S+LuDNj0xXuZ35FN4mIF4/EQjbKwXZmjhe
	 q5GlHYlCQvjXodAo1Uh8+6Z1lZfIUWdwWNpE4EThDlAKktkzEQXXZLrVJ70ceZm9jTFH9
	 NpJDlvJbfgpfspjNdhqR63ZFqOFvWTI0J9vH6Aheux/FCKi/KoW7u1dbh+bKKXiQocB//
	 gMP1ZNE1PNVzCImMg208ICsLKzr16vlMfv1tSO+nXZtbwX/1RLNKzjQ8SkW57ejAX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ic9CY3t74Nlqjy7750ibnSrmb7xFKIoSE1/omKQzoUA=;
	b=lva9dxkq0TkM3LBWYV0bvWKanXcwP3sLb8biKQZBVAuKYDfJoguD8Jf5FCVO3oTH9TAc
	 IW9Xk4k6rT6uZ+CIy3PzFJX5LwA3KrdUBLtHU3RP5BDyxxP/uZLGh5BDWGatdDqd2QSWO
	 jhcgfaCFd5OB59zx8ha2GxDcKrjCCs4hQYyqYtLvyueJF4UFZlFFVQfXE5PPdFAmdKgoZ
	 tcnx777bVir0Nx97/oO2HHkzC6jKcY6ZwXYD0VcEDu75eGfO/i6HZQ6C6zAyxeHBUoJQd
	 EvJKy79Oy0jrF+VBEeT0FpiIOPrHkKPqNkuRieAT1FWtwgd6rn5F4Syp0DnD8yn4cLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h152gsvZ;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D53606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h152gsvZ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso513931a12.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329041; x=1797933841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ic9CY3t74Nlqjy7750ibnSrmb7xFKIoSE1/omKQzoUA=;
        b=h152gsvZJCYr04Yv080sw1GPOMAbDOjZw11+FQ/LG62zU9TJ1C3pDfTW6lboKoxuV3
         NgCEVqwYq8z4vUW6FIvavWBDtCBl8R0NSAlLj3c7P9ZV0qwokK1DHJ4/W/qAHk4PjDct
         ExhdfrYHhDr03BUVe4V+htxBC7PJDX5OAat2Tq4Vw6DbtLS9HDTp7FxtiKuCafD9gwDS
         6FeLKoPLlEcT7DSU/LP5zK9P4QMgi6Atd7okezG8I7SCT8huybMBYO5l+mWQzT0KsPm6
         +kHXtY5Ya/OTxKJyM2AS8Ud76EPz0fvaNusXDmUykQ/WpcYtwgfU6QNz/uENiKgPFZov
         9Txw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329041; x=1797933841;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ic9CY3t74Nlqjy7750ibnSrmb7xFKIoSE1/omKQzoUA=;
        b=KQdi45EYfKZPayA8/ipZUt3c7ZtMb80q0yGNO582vNsUV/ni2YnnxPlOR8GoViqPN/
         WOC5t9iO7vv6n42VLxOHTI++H82pVqvKgVCwh4gtol6PAWFCS+0VnhB3psDm/uHC29m0
         ldAr4eeLrUlVJdrdmEdo9Uc2R9KL4ytiwHXYwe3Qn122ZWGSQ7soVi0jSEeqtTDWCTTQ
         9CitlOgVsF9ItozYDdq0CwEKhypAoSHaeRiIGwv3L6l4ma2aqyCQK6JD6KCTufZWetBd
         UN5NG4Sr7DmENqNjP2/Lf+RqemkFkPZ3RPDVFvF680txRwUrtEqkTJDn28KZ+tCrW22O
         dz5w==
X-Forwarded-Encrypted: i=1; AL+hErHIv219SsVVcMW2nO1YLiSsJPnTMYb1Y3FOsN4VGZSvh0PScEzT6obWAlYAFf+D1f6jRnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZvdyfbK8hzQwS5pgHiUCf2/Jhb7Ge30xunEmfn+7d7HsHJFJW
	2bDiqxfazcJSzbsaehnDfVJXHI6rWa0MY0LWUOILUWn7f3IDpiG4MFn+
X-Gm-Gg: AZFdTZckZC/xjpnevJWV5JolinXwlI040HTgVnj2F384GWlCnupbVv+2AuGy+BzPVdz
	EpYEZKrqoEgHuF305EAyr9JN0VtCsx3zY9nm6x9GpZy0vys5YqZeu5WojO+qGnenKBtoKk1wEPt
	HlBICZ1hZAJR75UTOqVqBK8nck0Ap15IzI4C9TgK1ypkrCqNHF1w0VbTnZK/GHFmUms7MDH46GN
	jkpd0/NeI0qO4hRlrgz9HR2yLJMSjJtm4l2tWRIqe6ocrSoRe+gE/Ump4Gp0eTxG0nhBrRe5wtD
	PHHBU48MQ5GLHLlzmPIvoiTtl0TqIc/r8QmYc3Uxtjil/7TZ67P/qABeN/IIA4lnruEpBwq9LPd
	0zVd9lJV9MtmGZrFa9ZHa67yTbfU3Y6Jr0PyCXeShiO30U5bCwLMXGMfXBbv81uj4FZk1zJYx3F
	XHYLl1j9zbQ4UY/bDIwEWpUVGaBahHxW2NqM6mJ4YWUYOM+pPT31wg2Z+9G1YQRFmMSfchx89lE
	5VpCpOck0Hzn1CTzkh9WnQoD8bXSypZsKHomT9urHMwvlytGn62HTcx1EVyF8j56OGFlp8onqrE
	AL25dwB25QVStdITpQ0ZMGHjyUG8D3MjGHPsjXKKDdRIRRX++QsOTWFuexkpwIgTQ1fQLaWPrps
	9Epn7cRFJW+sPQ7viV29yUoDp
X-Received: by 2002:a05:6402:2342:b0:6bc:48c8:e065 with SMTP id 4fb4d7f45d1cf-6c3c5ddd0f9mr4905928a12.17.1797329040807;
        Tue, 15 Dec 2026 02:04:00 -0800 (PST)
Received: from Haralds-Air.localdomain (h-85-24-230-197.A753.priv.bahnhof.se. [85.24.230.197])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f282sm525538a12.23.2026.12.15.02.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:04:00 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 3/3] remote: reject invalid branch names in add -m
Date: Tue, 15 Dec 2026 11:03:59 +0100
Message-ID: <20261215100359.3388-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.373.g010a217769
In-Reply-To: <xmqq5wxkqih7.fsf@gitster.g>
References: <pull.2429.git.git.1795632934.gitgitgadget@gmail.com> <bc1e30f6d05cf3e724a454e4c922a33f34c5a55c.1795632934.git.gitgitgadget@gmail.com> <xmqq5wxkqih7.fsf@gitster.g>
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

> Minor factual nit on the commit log.  In add(), fetch_remote() only runs
> when -f is passed, so without -f no network fetch happens before
> refs_update_symref() fails with "Could not setup master '%s'".  Saying
> "after the remote has been created and (with -f) fetched from" would be
> more accurate.

Right, the fetch only happens with -f. The message is also wrong about
the error. refs_update_symref() accepts such a name, so the command
succeeds and leaves refs/remotes/<name>/HEAD pointing at a branch that
can never exist. I can correct that.

> Because check_refname_format() allows "HEAD" as a component, -m HEAD
> still passes this check.  We would then later attempt to point
> refs/remotes/<name>/HEAD to itself, which would be similar to the crazy
> configurations this series tries to prevent.

Good point. Today that succeeds as well, and the next fetch reports that
it cannot lock refs/remotes/<name>/HEAD. We can reject "-m HEAD" too.


Harald
