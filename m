Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146975;
	b=xuSbmDmwwMGiyPK2QETyOEGq0bnEZWGM1+z3MErF+eLpT6KfGXNP0kJmDrtYBjF7eByY
	 BIaHOC3M9M4o/NW8YrVW6UweQ8NFeWsYf0PsLPHkPiJvzkTaJ5fUHx3r8CxEk4liafQcz
	 o6khJcTIlXpwfJiEgbQPMzrkA+g1UnDUnD8UK6OWa2bHpfMUOFtforatxwHXfp4gOzqUV
	 jCbnd+mXemU10Hxw5HXFEXSK7ngv7OGfX2vkjRLkk0/zeoCr5k8AHKCEtGm43dP8se7+Y
	 M9VnH4Y4fuEKuR/0BXOseXMNcP1BcQqqBG8Uz2p2+LTnDA+AREmbM2olqd74LCScrRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sxz0EDYijgEThenM4IDQtetQ0okE8m0PqpfKbvfyAww=;
	b=cXU580+J0tbWfPUhcMhcjvNynphEO8dh25YDH3BbUKVc9EmJesyAETKVZ2qA3JfrXMru
	 i99mBCAPcT164EgghXv8+TVu7ZRSaUB5gaiCfUkj22nI0cNO3Ge2Ns+JuGJ+jAZ0Qaheu
	 U99yeZeya8KQk0TnKORI+u4TU2WMF6t3lHv05nEzrdsFZ+OYJOBvo9wCMUYWA14Feakwu
	 PEZj5ih3R2KN92kpdIElpYsAbew+DBBuK9qTr4yrSao/BhAgXxXF7T6wduzSnfWjgY1Aw
	 ZEBe2BAhQLC4eeGd/LAObz7bzC0QvDxhPAf8ldshgLNh1fXILwpzH31+QQCTdsHnU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEMoC9pr;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C5F606A688
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 17:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C5F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEMoC9pr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso11364728eec.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 09:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146974; x=1796751774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxz0EDYijgEThenM4IDQtetQ0okE8m0PqpfKbvfyAww=;
        b=gEMoC9pr6y4xdk6/y1mHd4+jrascn3ctbO2NReFP+aOnuVTHLIa8zXWUNfGI0pI0aV
         FhduXJ0X1yQXamSc/BnE49MRsxpF0ZKnVGFHE7gP+gET5RUwaeXhZTqOk86APytkwVMJ
         F8JQ9O8yUHI3QQZmzgYbyiYldvnfUvuMzDbgAHqxJAQqGCljRXfqffDQixbvSRPcwFZA
         mrCpv67/U8jhkn5sKxUONTuOJFkWNqdXNl6A5Wcr/LHxwDt8GjJZ3QVCF9SMAJur488x
         ItmY9u8QGMAvyPfUyHKwIp/x2w+kMPaali65eYx75T8biMxIWeRD7gO5DnBrgrBkeCGx
         qj0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146974; x=1796751774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sxz0EDYijgEThenM4IDQtetQ0okE8m0PqpfKbvfyAww=;
        b=ndWqf8htcrhUhrh3pc6HWlpokeo+aqmF7GcrlFKGfsH8jnHUrhgWGVzTHqrkOlw/kA
         PhnX3f5U+q7+yZHB07Ny4NlqdSOQii3fgoFkOxCng7i3sS4ATK06FoKvpvwddFMlRia6
         BkZ0ARk3hsMN2wSXtQuE8OKqzH8Q4WY7F91dzv8KMId8qO0vTcsLbrnz8v36sQVp9nIz
         hMFikMXuHVe3ygSqTdhI7iWpwvkqFvbWJ5FSjMFeAsSD+B0Ydi9uO/EQxrpVjI0M8SwA
         eLL8nR6Dc86hpcXuLkkq3iebD40rcr4pxcjMq4Ax/a705zLNWCIWsSKSKepMHwjE2YKH
         GKrw==
X-Gm-Message-State: APuU4Z/4AVTZz9Xe0nOuWbSitlp14OttF+AXMffgdrbVWENa8WBKPOnd
	Nb76cfcDuxVKANVv3Jxt2MD0u0fkUBm/+OAlkTXJ6mJ8racoMFjZwsLoXvFAgQ==
X-Gm-Gg: AZFdTZfKoG3YP3hyVxXbIHxk5krYvMO1mjFiE8oW0YmXCd0bhnW2YqUnwqHCIr7xYN3
	uzqWpKR4nzv3yi5GY8NSBTbzi93eiLsne8TQCjRLL8WDIGggFPDrQ5U9Xr69zcNEnYqNjewavvf
	+tj9dpcY+W2MDEVAPm0b4ji790jvjEmW11aUI3+d2ONxDXd+rLmVDpwgGjH9BLhmhnbywOeBz8B
	uLmhQZ0l7bd4Gxme21Pgg+SLZlt4tQKl1tAnUPNNp6sMmcGWSP9V5LMf7uMdUOVYYydTbji16aS
	pgF0FvlJOSm0BTWeCoJjGKEi5dfRkbZ81rxA4i3KTPwzUhghrwfpf4826FouqYRZeVwE6r5QUtx
	AoszkXGeT9vElxe+JNOd57U9vCRurr1B52jZnpnSF0c/yNfzbRg3dKaVbmAXiWOUdi75aOhEdst
	w7z2wbFhhtUvfDD5bX24rw0CJKkPi+Mmz3gLI5sbKJU8p3PFFpzMs/YmL6kxVNNIDp7/Wjva8EI
	mawgN08dMNCvbAS3sln5KLnj2M1vNfp5eNtFMEGOEXL48B5Z9SnTb+7PetOp9l6Ipu3FE6gFxbX
	DOTm0ZsYmAQQad/f4ceTlYDNLKxilUn1RGzCX2gMU7OZdTcHPQ==
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr35813220eec.11.1796146973817;
        Tue, 01 Dec 2026 09:42:53 -0800 (PST)
Received: from HP-V15.xu.edu.in ([103.92.44.205])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm139645550eec.11.2026.12.01.09.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:42:53 -0800 (PST)
From: Pushkar Singh <pushkarkumarsingh1970@gmail.com>
To: pushkarkumarsingh1970@gmail.com
Cc: git@vger.kernel.org,
	gitster@pobox.com,
	mail@thomasbachem.com,
	ps@pks.im,
	ttaylorr@openai.com
Subject: Re: [PATCH v4 0/2] maintenance: improve lock acquisition failure handling
Date: Tue,  1 Dec 2026 17:42:02 +0000
Message-ID: <20261201174202.1166-1-pushkarkumarsingh1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261118190735.3928-1-pushkarkumarsingh1970@gmail.com>
References: <20261118190735.3928-1-pushkarkumarsingh1970@gmail.com>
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

Hi,

Just a gentle ping in case this series got buried.

If anyone has had a chance to look, I'd be happy to hear any thoughts or feedback.

Thanks,
Pushkar
