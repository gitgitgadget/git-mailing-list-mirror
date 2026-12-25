Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182671;
	b=aJndxsOXO9hC00bP5MZMJXVFdizRK/4yA/lb23wAxQpi7V9Bz8b0j7/JOVLCN7OY9pxG
	 HY5GYCIVjl7O0LBTCzIHYuKagNIE8zyVsuxrtuXdn1pA75+IjX8U3iMWXZOSWo6XVD9H4
	 G7ky+mGBvw6Kt3nRP/TGBLT0XHxPL/VRyJFS2hScpOG6eMlemYzYa9nw22Ez6JCHa+hdc
	 bXk8e1yCf1050HIHd93cJr4Zs6nON915e6RJjFb1T5PZ5H+ra+nhhxmscPa4Zv0OfHb4b
	 jhPh9x4Cc+vEeEI7krYyoPTmURgZVd8pbhAbOUtL98vL5bItMqbC68/z2FnQEHPONWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KaPpBL9OhuRBz/D+/1w7nBxbzvuwjyYOCbbjGeTdo2s=;
	b=gNmBngrOsUeSC5wxsY6jyLXjV2LtLXgK9jDryQ8260y1zbD3Zgc5XshJipI79AcMUFfu
	 Wg9XdTfTmUO71gpscs8r9qRgKUeyogZVKkEbqWHA8SnMhIBoFpvf+MiHTsr36BK61PBdA
	 dXcr6g3wk3HDfNNm0gp+uAX3ROJXFisanIrIbB/O8Ih6ERedEbfTBRStfmAfQ4jMws2KA
	 2JGDdz0FGSmg+RWT72302XrYEU3VFSSX9ApHGTZHK6yAqo5R7ENDVJZ/pR6MWu3kGtrcX
	 mk4kICitc0O6mQqnOqSBQ2GrsNCka0JGnVQGYAY+m22GUamQQ+MlZ6uWcRptJe2RHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4K+GgDT;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D5D606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 07:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4K+GgDT
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so2870326a12.3
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 23:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182670; x=1798787470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KaPpBL9OhuRBz/D+/1w7nBxbzvuwjyYOCbbjGeTdo2s=;
        b=j4K+GgDT8j4vREGm9OArYFcLLTVXr6r8eq03Qol7AvrOPCD42UBKa/KCzicekNvgaz
         KhJVEYWYhvZ01+4C2GDncoh75Yv4ldHMfnLEEeZv5EdeQFJU890CdZEzySCcSVIAKbLu
         McI4W/FRzhiJ8rkf8kjlDRi2tvdC2MyyVLaEsNjV4il87e6cXCWXhQlG04sZYx1fqXZn
         OdvFvRdjqGixFXdwhjdS5mEjq3E5zUajJs+thLryJaH6ezFsvhd4l3vdQMjV2g0ELRbq
         trJmIbLH/cizz7DlxdIp4LuegvRfvjfi0lwEEgjpqK7uZBjCjQJJgFowfcbB4L7yef8j
         M9sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182670; x=1798787470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KaPpBL9OhuRBz/D+/1w7nBxbzvuwjyYOCbbjGeTdo2s=;
        b=N6rKZVAhtO5PElzUl1TILN3vvQxvaG/H+en3y0NXmCz2/6SH27/humPQpljkAXgsaC
         qW3/ENRxOg5ryFRi2rQSJQNQMaC4R5qDO+/jI69GO6BQfuz6Dhpmrw6BFsq0nVPb+zBS
         xS/w++5uq6bIsBhFfxyO+m7H8yXWWGnl1B8jrYqG8L8LLtQZgTu9GbyQ6dS1xtrFttXY
         mtYWrwVOZjMdNmu59FrxpMNwmj9KXEOv700M4dWAmNnBgAKWsBulzZoQWGai7lIJn7Ef
         pYcn2H0WG3iIkQk41Nd+hJYgr4bW9+vlp/rBIGWKTzAwXi2vlxFk+0I0Isqb7eP0gT3U
         dHpQ==
X-Forwarded-Encrypted: i=1; AL+hErHGSLjxUPJvobJntdj6uDjxD/Cg2gRj20SnMdMfCCYvOPoSu1y/i9SO0igqGYyTVQi383o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn70aLcAUnxYo5HIWXK1TB8Ka/urL3OrDi3pTy/wNjTK1GmKCF
	ep6NSJeudWe3eX/OcMzsUcvOOkGRH7ClDgJyH3LfcToU5g58VhrPGk1H
X-Gm-Gg: AZFdTZf6AmTN65q9WoprQjMRk38fa6vNZffFK37lG6V5mSygB4JMIQDPkxY2VOqu8/+
	WeOtHVIH1ycEyLzQFhsnpCR3IK333AzFwWlORNPkU8XluzrAGd91CesP+OyFyReXo1fQz9sMOKg
	BaCLHQiBvHDA8+/1BxE3mNUFaJMDEP9xQXL1yB0Y7eP8RhAiY+npBYjmZ4mokORqY/WIBhNNZZA
	5/8Z3Terq3OZlL2Fzjoo0NhMnsuwQcBwmCJfjY0bRPMth5Qb4nPg2Puqlzpjm6IErr3Of4d3g94
	WGCw2aRjWJVOYBKywo5vf61TK1CGqEUs9oVLQUkra7sjbR36ocCRmxuHcyj1bmgUAHH0pp9yOyD
	QhVgX9bPxpASJIrincV8zmyty+gnMB/6KowU4jc9nBtT0JaW6zoirPIUH0W5QXaSCHu+5Wd/4IS
	9aAxl1csJleLOI9PM26qOnqyc8p326bRJ80gGpzwZYBeMNVAXFrh68UKCrnjl7/0Gq4h3eHrtJ4
	j3AoyN2UIK0RZQgD2ZF2p6PeEkKArPW+OREWe/cAJh0IQ+cDEC0ke9uTWW5S3FBChQeWExn3BzB
	oGikvPqy9AvU6N+kmiOATT8Y0FvJW7pIhiusAzZ/Wrog7NERh3iUwpwiJ48e0IokrOHCrvWLXWp
	w5gnmG0RyzDbuwsGz+w==
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id 98e67ed59e1d1-3bbf5c6251fmr5223623a91.8.1798182670029;
        Thu, 24 Dec 2026 23:11:10 -0800 (PST)
Received: from buddy ([2409:40d2:12ab:d034:1779:901a:4fa4:75b5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm27196911a91.13.2026.12.24.23.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:11:09 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: gitster@pobox.com
Cc: aaron.fareed@gmail.com,
	git@vger.kernel.org,
	gitgitgadget@gmail.com
Subject: Re: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
Date: Fri, 25 Dec 2026 12:33:18 +0530
Message-ID: <20261225071054.40643-1-divyanshuchandra9027@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xmqqsdzm2cer.fsf@gitster.g>
References: <xmqqsdzm2cer.fsf@gitster.g>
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

Hi Junio and Aaron,

> I think it is in
> category_list function in tools/generate-cmdlist.sh that uses a rather
> inefficient pipeline to parse each line

The "tr" invocation leaves tabs untouched, causing distinct categories
to be treated as one.

Replacing "cut | tr | grep" with a POSIX shell loop could handle both
spaces and tabs consistently with command_list() and
print_command_list().

While e88842ee1c8 discusses a related optimization, this change would
primarily address correctness.

Junio, what do you think of this approach? I'd be happy to work on it.

Thanks,
Divyanshu
