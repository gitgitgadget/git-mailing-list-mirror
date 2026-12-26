Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277238;
	b=OnlCqfxL/nOJH+1d4P3wwQslf2ml1ErwXZIxvJm9w2dyzHy+EvSPHDzwqz0md8ROzaWX
	 fKSwXhukU4XzA9nWbElCwxl9DrD9hAreSgkKmd7lkU5nq6PlYFNlae92D/XBrQexN1JF0
	 zbnBfiafmQyCXKs+rD5v1zlbr7Qdu+5+xufwF7SkbUYRK+16ud87cPV2T9F6UZiAkSh6F
	 BaCNYzDY61SW6vvQb39N11tEtdJZ87YXt5HhfZwirDOuUwwB/8kxNPbfXtvP9drupoq8b
	 f2hRGnApipThulBAIiwQMhenpyFyDdrTNeaJ55+0tU3t5wqU3/B2c3aqF/4p3JQEYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:From:
	 In-Reply-To:Cc:Date:Message-Id:References:To:X-Mailer;
	bh=d1MMJlo6yZgcSD20F35/HKW7h/gIjlApvGGaMF5SgbQ=;
	b=1BnbJDyea5WItwncxtcwYmYXjGzltoUO4pW3s2YFrDkBiV6DcHtsqY/RWorNs+jaxbvR
	 W6PNP5V6THIdjcluSWNd7tcTJF0yRs+eZrTMJS1J96ctdsd4rYCxebMcG25k0yI62C0ze
	 cOdYKym9WQ/MDTvYZB1KKyB4Aq2Idh2du83Wb/gI0JNCgwRQhjQOfN9Njdcjwu0X53ICG
	 gV+0b3dokjZQN6D3RAYnJgumalY7EOHyaQ4J9MyF7/1qqvM/30stdvLq6RgOT5buzHbUM
	 KfkOkQlQvrpqxl9EARSlpHWOWrI57hCnoQszYOViIUP+HOkR0SrKzORNgitRUI8Xrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfUiuYzu;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D16606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 09:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfUiuYzu
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681d486e02cso2468719d50.0
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 01:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798277237; x=1798882037; darn=vger.kernel.org;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d1MMJlo6yZgcSD20F35/HKW7h/gIjlApvGGaMF5SgbQ=;
        b=kfUiuYzuwtckYa3Xg0AOqxBhlKNAG4Eyt//37+qQIHIukf2adazjodIXtM6wHqj9dQ
         yuCST20Zf5DwM1fvYBTC9TDuZBuPj/GAh4KD/WkV/e54DWtMleHqnJkr5lwT0KLI51e+
         GJXoawS3CVUBmpfar2zCd/GhY9srv+p+N9CeEwBcJSJYcdmzf4o1aPH3mjGu3RjCebL4
         W71VG68i9PITS7XHHZxKGk1idpJZcZ56XDuHQ4IRh6KVC008dTpC+W8copnZYbh2NhgN
         nr+2Nl7gyV5tCO1KW5D00om8PcVxP1wvshomVR1EXwoDErnjRzrJuE2PhrbybVzfKx1R
         cuWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277237; x=1798882037;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1MMJlo6yZgcSD20F35/HKW7h/gIjlApvGGaMF5SgbQ=;
        b=UebPo0llIf25fLZwdrC3uEHKNsPovpsLx1Tv5v+v7GK2wS+NS482pxAfQooo0AsZpE
         v2xofjMPkQdDtRRZmckwLXfJPCxnUkgmmhwwzZ4brirA0RqIn5AC4mH1ePKNXtdSS2pI
         7+78zqRWjjBAiItztsn/BhgXaT/BYw4kIgCCLWaMAHOEjl2jdZZytBiPCVS0HMW6irUL
         H1xn1lUU+2tMWvuB4bD5ahsNPRKsimojuy0X0ZcSSYQXXShXKsr2RV20k9YPqsMORwz/
         1UhiZ7wvpgrERfwj5+LXpxfsI+cNImj837UsOt0q/xfPc6ZaZ0gd1VVrg+1sAPAo2rp+
         Nx0Q==
X-Forwarded-Encrypted: i=1; AL+hErHmTbZx9srMEFjppmHQ0zE5eIaWbLpF4Vmr4DyqE08vbCFcGNz9Vi+/8N2RNNLz9nYJDlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIR84wnps0EiPzxtQVoblNhzArX/xE/ueZXKfxeEhe7TJ4Y/38
	YLj/7R3cH46Lo746jUxG8zTXrnYpz1lVbjZpUYdqHZw2MVhfzqUKQQVtlR3SSuSd
X-Gm-Gg: AZFdTZcoSYEFKFSF1NPCqeVGfTy6j3ri7mg+8sGAqMD+HP1S4P39FBiIjc9c5sQnA91
	qLZ9q95s1PygHlgGlXofZLYQNKTRapwjFp86a8P2JRKU1L8BO6Ew324lEiuoU8xUZXSBTzYrinv
	vC+i9k226Q2LbgAckmOymgRvRNTT9wCWJmcck2LjA3NgFKALF61n2zqYL9YWOn3Ze2xj7cqxZZL
	Q+/mwF8Da5Jp+yZDLwLtz2gRRMDI5jt/DoqCu9vV8Vk0DlQSNo+CKucvH7pcG20hb93weTEv8I1
	2kjuISgESOEacEKIkRTmjsXrbwNV4ON31CRNzUjhWdRySxrlggEhG2oJDcEOY7G4WELG6BMGmat
	6kwAVndEPLrvVjZOGbYoqXgKppSsPiycpovhw51yNmRTtwimU7gkrGQkeXHRy5mF6NGxW7wSpRd
	4zgaiEPqJMyb16pLlgrw7abpJJzvgkc7LxkMMKAoKfjIbMrDZr8WUsl77jpvtpGOoOAmKas34ud
	r18dC6DNp6GkvMtuNZNuuYcDPsjOPmwKpqbFgAvFwEjrGxl70aeFUAr80wkMZ18I4u4wJ4BcvG6
	UKE/KWbttKHmgLv3OP9q28Rt7D5Mm/M0j+Oge6Y4H1I04LjvV52xJJlciN//OfzmBMoNEFekfP1
	ImDkYmmL9vzyICJtWqxOW45tShcH19bXLVVawEWIwTJ+wKTlH6+lJHNFy29pvz8kth00u13YFJn
	coNO/cyAqIFhOYwaq6q5OOgHA=
X-Received: by 2002:a05:690e:168e:b0:681:e799:8826 with SMTP id 956f58d0204a3-6820ebd4001mr4503514d50.82.1798277237188;
        Sat, 26 Dec 2026 01:27:17 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:817b:502f:c3a3:c39f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e00facc4sm8942917d50.22.2026.12.26.01.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:27:16 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] generate-cmdlist.sh: handle tabs in category_list
From: Ben Knoble <ben.knoble@gmail.com>
In-Reply-To: <361ebf76-263a-48a7-a734-d329ef4057ff@kdbg.org>
Cc: Divyanshu <divyanshuchandra9027@gmail.com>, git@vger.kernel.org,
 gitster@pobox.com, aaron.fareed@gmail.com, gitgitgadget@gmail.com
Date: Sat, 26 Dec 2026 04:27:04 -0500
Message-Id: <1ADF845D-1081-41C3-B176-FD9A4C84ACB6@gmail.com>
References: <361ebf76-263a-48a7-a734-d329ef4057ff@kdbg.org>
To: Johannes Sixt <j6t@kdbg.org>
X-Mailer: iPhone Mail (23H131)



> Le 26 d=C3=A9c. 2026 =C3=A0 03:46, Johannes Sixt <j6t@kdbg.org> a =C3=A9cr=
it :
>=20
> =EF=BB=BFAm 26.12.26 um 07:20 schrieb Divyanshu:
>>> Hm. Sometimes those utilities are faster or slower, depending on
>>> the system and the case :) I don't find that description compelling
>>> for why to use shell, even if it is accurate.
>>> OTOH, matching the rest of the script may be a good idea.
>> Fair point. I'll drop the claim about avoiding external utility
>> invocations in v2 and focus on your point about matching the rest of
>> the script.
>=20
> Not really a fair point, I must say. I seriously doubt that invoking an
> external program is faster than string manipulation, no matter how fast
> external processes are. However, there *is* one platform where external
> processes are orders of magnitudes slower than staying within a single
> process (Windows), so arguing for reducing external processes is just as
> reasonable as arguing for consistency.
>=20
> -- Hannes

Even when it=E2=80=99s a single external process that might do less
manipulation per line? I suppose based on =C2=AB  orders of magnitude =C2=BB=

I=E2=80=99ll assume =C2=AB yes =C2=BB.

As always the devil is in the details :) and correctness is more
important to me here than my personal aversion to shell read loops.=
