Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148040;
	b=yyqHkSDxZMKTvudr/Onrvvk6d29L4sCSCfE1jsqnU+ZJ1xSNKC02cVh4G/ViJNZn9OAr
	 1q67lKEEFqs4CMIDQuB3VXI4ACJZztrYo2C/KmbVP9Jp8H2M93Y7oaZhGJinfuJoxINpW
	 yq/e92XT9GCNViRRBmXI0HRCvaljeL985R9UBTSTNI/bEhz4V6X6LJ/jwTvCly9Nlflex
	 rDLVs29i3xcm5r1OwdzSsUlk/mAlPAHd5/pUP+c3eiXtq7OIHySjREzT/vEaXcx8cQgAT
	 bXaWQ6I0zps71QjoPXiFD+L1cJGmEBiMBmGkQOErcGbFmuetF5TYUKc/42l8VF1qh8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RaZHoylQHZS7qSbGaEuu7W8SWeAonw5v1qLlgwAzcZg=;
	b=4k98T7gzYQ1qDet74JtfhUXfo3NZCxOXVR5LZSBUw2LrNTjsWE2fZpUYWMc+s1fra+dY
	 kn2JLg/ZEvz8NMO+zvMS4EqXL8MN8BbL0VCI+VHz5WD9YiKmTlUNwywH0/xGEbNssOOEY
	 qDp6llNXa0fFjTVakOp+sgJuI7tzUPECC6xoUb33fjtGKxvFCV0kwfa786wogKsEfZHe1
	 QkL8EKDZ6rL4JXCPf9gze5T+m+Ny+1GE3euufPM6PBBCvghg1sSbwdEXsZlBE7WROKv0Z
	 hcrq6y1SVRmraXbn/TSE4bhcJ0pMusPtQ9f/id4j1TwXOBYQPNqfJ0brEHBDPAcJrIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWsvuzeM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81B7606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 18:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWsvuzeM
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-717080a2d50so11134256eaf.0
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 10:00:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796148039; cv=none;
        d=google.com; s=arc-20260327;
        b=jx45S4wjaFcQOQ97ZrvYjrcgZaA2NABey9DzPXh0WjpdUZhbGrA2f9nt1de2cL3gob
         p3udCtyOevyJn34ToH1IuqetH00eYXjyeuGaPvpICYP27CTVWW6XsWezY8Leoqz5/lpC
         DsV0Gdq+L/MjwCOyjix9luQv4bYR4CIwVjFN5Q4vPp3TmUYwSwffLrHLrgvt7Jup071m
         251SCxh5iE6tBgZdd7p2iAnXiGGrHZLQzbyiVjuYgUTEkWb1JTqP19w2+U8PeWg9aMJ1
         pyXcuHNouTv74W3OMv11MCwewj5RSWr4oYF5HRXZpq76rXVGPuvJCRf5KgRelRAnm3cd
         LMeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RaZHoylQHZS7qSbGaEuu7W8SWeAonw5v1qLlgwAzcZg=;
        fh=aOM/sSzcJD5CGyqUVuffEscxcMhpTXeyTuO9c2USECk=;
        b=Mpvk78k5Ea3PD/hN4ZqiAhDAnWYWOr4QuVIWvwkBY5zBKlg3fCK2BLdhINIeUfrttA
         7aogty8pLGKnqhj6Xu1uaEpKhKGq+ygWjRA2CWEa2Lbf5zFhohGvJ+zTFuRnpg4K6iQC
         7C5KhAvmUBXJM7JwBu6yBV98Md6VW1rF4jkwv6D1XG7UNFu6dIrIR+9vJWqutJ+4lsl6
         SWVM/15PA/AdPuyr6HAcxlWFi1i+Ipa6c22VLV2UxEtpP8dPvQqz9lI2kNoERyt1tUj+
         PmWV+sXzEcbcEynopOWId2Y7dUF92S3tNI1+YjVaLRe1vn0ZFZ2fcqWiimlcik+FU5Ny
         XAwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148039; x=1796752839; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaZHoylQHZS7qSbGaEuu7W8SWeAonw5v1qLlgwAzcZg=;
        b=PWsvuzeM2Ojv15cHNSn8SBDKAqdnrti5GuuIxmMxMDBMaPzcSQl1yd9qbeguBgCwa2
         +1ds2Y2QIet62VabJXO/LLseS0klIWZyqPWd3wko/nU/eNrbf7muHHocy4wVl0ohSci/
         t8WLz1+TUhqRgvlNyBB4eMfmonbfXic/m8XR4Yc37+mGKZkW3IcTTCLCLCc1cSd4xPch
         MOB9Ouj9nqlxW3mCDV84H+1lO8o9Awy1CW4nk9Z6GYs4rmKDt00kTEd8XYN7NgcXJBTs
         t+J1FGHYNTlUf5gMjDUpICRYuHh5Or/UJhVKyCgN42KgJwLdHkE9MVDwQdrEgQaEi8cs
         Qitg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148039; x=1796752839;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RaZHoylQHZS7qSbGaEuu7W8SWeAonw5v1qLlgwAzcZg=;
        b=L4jQzB/oIUlTMCuMHAOzK5n2U7jNw9t+4EQ1v0ObpYWOsZ/blbDD3rJK1XyfipTpX/
         G5l1xJ4773YTb9NDU+OeT/DjxPChw/TNPrgzlfJGCTTvCH1jt4NY2y0zZqhNL0COrhik
         18CbP4sKFZqlRkxtEzYIV23Kfa4ExfasUXYuEykIQic3WcgOp8Gc6NFUmN0nbtVmz2A0
         AjuBtPwMLJNdaAsCDg/RLv2d7EURbCQHQAACMqk1X8JkP8EI45dD2jUmfO9D4fFBxWkK
         nnzFvSI6fErrc7OZHao4sOelGkUosS6LSK9nDV5sJlS3RZEPd4Sdu5ZxDgsL0/DaTKvC
         hk/Q==
X-Gm-Message-State: APuU4Z9CADjT17uCpf55O5HveUs61/LVx813GLH9g9d9USAca5suFOq5
	mcO6nv/7T6Q59ZeyLZU8yT20lv+aPYaoI9upOc8rs6uCYzez0lv+XniXjzIOidvEIaVkjwqwyMf
	X6p1NXlE6rIKQ3yMO/5f0CUd0+V31nLs=
X-Gm-Gg: AZFdTZeWGN0NSzq95BA8Vwr0dXZ7r8nfDR1sXCN2oLOffWKCCfdr1gtZbPjNc10xOCu
	sIbTddfdx2WJewwBLLDSQrLF2hKtamkqVPTtrjU2AFmO9V5qETm2ct6Z3M4uOW1abUpGUyM2OEf
	BcqtVD+GwGVKt0qVQV+0CKi6xzxL44LdL1WVFg0y5UxYpXuiOm4eX18hftpgnM4ITBbxj+jCyD6
	8woLttpRyRMLuHlQyHzRQ76cpPI2xp1oVdqHOqI+n2/AgVeF1JSDyHD6Bs0HASmQ0C8T5scIZwL
	4BNzdMjE2ZOLoeljpkMGd3ozjG6Yt3bJmfJoMcHDna2xSJpx56X8YHYyFvpQjiLCnqMoCXHB7vz
	zcD6FwyXy8FrZzgyflqWepXauML4XzCImO1ax7wTINwE6
X-Received: by 2002:a05:6820:611:b0:71b:79a2:59cb with SMTP id
 006d021491bc7-71b79a2978emr20960440eaf.72.1796148038729; Tue, 01 Dec 2026
 10:00:38 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <404de366-7e2f-4fe1-837c-03ad9302bba5@gmail.com>
In-Reply-To: <404de366-7e2f-4fe1-837c-03ad9302bba5@gmail.com>
From: Tanga Joris <tangajoris@gmail.com>
Date: Tue, 1 Dec 2026 21:00:02 +0300
X-Gm-Features: Aa3M54o23gcdEAqVeVS6cVFdkTKXk2sS0oGCR0rOSZYi8O-1E3lgT8SauIB1sjY
Message-ID: <CAKrRMNociizKf-fwmBhAjQi5fRdeWGq+40b7UnhNqkcYEKanpw@mail.gmail.com>
Subject: Re: Outreachy project results announced
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git Community <git@vger.kernel.org>, Okhuomon Ajayi <okhuomonajayi54@gmail.com>, 
	Cynthia Uche <herroyalpriestess@gmail.com>, Christian Couder <christian.couder@gmail.com>, 
	Siddharth Asthana <siddharthasthana31@gmail.com>, Usman Akinyemi <usmanakinyemi202@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"

Very big congratulations to Cynthia and Okhuomon:)!!!!

You did a really great job, and also you were a great and exciting motivation
to work alongside.

All the best in this great journey ahead, you truly deserve it.

Thanks,
Tanga
