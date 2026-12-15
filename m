Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316492;
	b=5lSUocRIsDagrZ8b+KmOmfYw8a+SbYsAt314rAZ5rSasCXIvscTud+FToZjHKBJ/TdJP
	 qKJAuHmlPv5pgA2gihpu7W4iGBEGqj7Fe02P/FxPwIV9yrE2vJ9YtktfJdtBuUg9goody
	 enX1O9K7jpIq6KX6Xyhms+abD1Sy0SY+xomTReokmdP8fQcKm+yY8N/HkbKbtC1WW9R3W
	 btAKvpKrhRHfYwSPJEiB8boulCI9V7xwD0U4Kgu6thNrGnuBl5l6EZm0CPBiVmbOyHA12
	 nf1Gk1X9Ha68Z/mAruaQvySd2a9F0Ce2o1TMipcD8JsfOhAh3X3Laz+qu4jS74jceKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VWcqmDyWZsYutZQeaXCzOroW+X2Zm4H6vgbwWKPJcTY=;
	b=JCgOh8K2BdaKGEaHUdSgyMKCvx3kf+j2u3q/cUuY+9cUa61fT11BAi7ywms4bICs6oOY
	 g2DajxBzdL1ymPTVUDXIcJJsHZb5TGxsl4gzT1dzMThTNa5kavLDNRg/Py6G4vpF+bcj+
	 PW7nkUKFc71FYv/OVtBkPKpVvpXR1lvmWDOdBbSLxJE0js9SHjDODtD7SRVRM9xiZmgkJ
	 Ne9TquVozFeJ7FdgL/OLH8u8SElUWABO44Q1svXRp/3L5Y3J8AdIFqu918Vt+eQ1p+nFo
	 7xwHUTlcdtBTHcMbceGdqT117j8dIWIoVy1WCnuKXjZluVQJd5Da3wXFGyBQbEbK3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Is6oakYA;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB842606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB842606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Is6oakYA
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a18d15c4cso533179eec.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 22:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316491; x=1797921291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWcqmDyWZsYutZQeaXCzOroW+X2Zm4H6vgbwWKPJcTY=;
        b=Is6oakYAHSZ/HXoUZC5k89l6QHWsD7cPrgrWGQGfOHFunlwIDXQTFV0pDzymyiB/6Y
         4K2ffx/QBG3cwvrASr/SUIW1Zt3NgfsmwDbjK3qMNvoNbY2Htg5hJYWo1JvLeLYzMKWy
         wX51tRT40exd8PRT2KwEEvrFcpBIxgQ2t8OOp6iLxTLdQjxtKpUZpPNTiO69++b8VEL4
         mtBx80ZQL1YznMmz27u1uDRA/dBU/3COzojsQshY92h/qt/lRm0FOl7L9HxbLrfhEzAy
         SNuVwIHKjSFfGW9FedsTIXZH5hRnfDDH3iOZBIRaTZuz0e+McROjjEZR7PkmDpvNcE48
         gd4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316491; x=1797921291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWcqmDyWZsYutZQeaXCzOroW+X2Zm4H6vgbwWKPJcTY=;
        b=b6VUMhEwMrwaSCgNKJfvM90+6eF0ORlnPMy4h1N7do21byES/l7Tnvvcmh0waNBoNP
         0Hog2c6XWnEYQakGsOWV/5xpDNWs5sRVwdy1C9ukmFnUKTt5tOMHkV5aeYHbMb0EPQYS
         vWjeeoGVQR3gb3K3wxR5msZc+kFgkSF4JG857yD3zZGIBU4WKmBhnUubEZJK2Am4QTzd
         pf3ND35DFIF+W6xfoka2jwg2hltUU6fYzP0NqTg3hFuLArRAWhaSCJz2eTG+46Lb6OFC
         4gcL5CxU5lw7pNVIxJ+TqUki0lmBrnxTKM/37DwDsHrGhtEsp0NKv5f2aOTsWRWWQXyO
         sLdw==
X-Forwarded-Encrypted: i=1; AL+hErEghDOSuj/bPHaJ4fGfJGWY16qido+Sgvw+rrcBv/pvwMBZ7q5HjTB38hJ7XqHbyQcQhA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjBMZlCQs0LJe5bW5Rty9d2s2OOccHhoqB9EaZ57rTccsE6egi
	4qjJQ2x48xBM3Tb7xhTtlL4BOK3tQrTbXc5Lu3xchhc4ulltGMVW2Ep0jiQPoA==
X-Gm-Gg: AZFdTZdPwR1N6ra9Fx9j+y4n7waRYsYxtGAyOcXdQ5gtnjDXO89o4jWEwYKSYiNGq5U
	ytwqHD/YequbpDQ6r5DlbSrEpcOiV6TeZM7N40JeAKq1nPpwdWelrpE8INSmFeggdxPJ7DWgmYY
	co4Vn7C/0YnoetLVEXTMSd8eVfPyUl8rjwjFJJHX06EyNniUN4XkqkMCvZ5ASILfuaDW5QfR+9M
	rdm1Myn8lrZMJHeJ0ezjEw52y0wdBgobgqiIRaQDbkAKHrgI/yF668U6N6o0jJBY/I0/8AWXlqB
	+CKrXtoWSwf0Y2v5B3Kxu0EkVT7GweuQciH//UnDx5dB7jxGgjZTnJ6zq3/nQR72tL3kjWN41UC
	Z8JINRm5OOnz8U+puPiIDggSh9OajZNlA038SHwTqYv321DPB7innWYdyvGWYqWfy+l49MRr1Sc
	3cwjejfzIHcIqXmjRuVJvXGuO39VySkiaCVgJ9T+zORbCpYx8BZ043v0TLgAdLAmdZe44nT7L3V
	9Fxsgeq5DSbugHeHq2d2+9siZE14C4y+mqzf9AU8h9wYv8Vzf0kvNq2yqBZOhvCcwXSKR3Gl24y
	ufuPGHw/Pie6ldC3JAEW91RUTNKlaXlVp1PDsBAd7HmzNumaZRq22cxjQ5IswLVWwtajgVDR1Gz
	kM2Lz9UagWqyRaxuze5cClw3H4kLGP5tDwtUoGOp8AWmSt5+gJFy5u4liyosqZqvCsz+NJ9nIr1
	NiVHh7Sc2UswHoCipeKze6aHjE9F4y4XLY4Q==
X-Received: by 2002:a05:693c:87d4:10b0:38a:41c3:a969 with SMTP id 5a478bee46e88-38a41c3ad53mr953418eec.19.1797316490563;
        Mon, 14 Dec 2026 22:34:50 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm2434361eec.19.2026.12.14.22.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:34:50 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 0/2] ci: speed up setup for l10n checks
Date: Tue, 15 Dec 2026 14:34:43 +0800
Message-ID: <cover.1797316198.git.worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
In-Reply-To: <cover.1796908142.git.worldhello.net@gmail.com>
References: <cover.1796908142.git.worldhello.net@gmail.com>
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

This series builds on the l10n CI reporting changes in the parent
thread.  As with that series, I'll merge these patches directly into
git-l10n/git-po.  I'm posting them here for review.

Setting up the tools can take longer than checking the translations.
These two patches reduce that overhead without changing the checks.

Patch 1 downloads a prebuilt git-po-helper release and verifies its
SHA-256 checksum.  Skipping Go setup and the build cut the time to
install git-po-helper from 24 seconds to 1 second.

Patch 2 reuses msgfmt and msgmerge if both are available.  Otherwise,
it unpacks gettext locally, falling back to a regular installation
if needed.  On Ubuntu 26.04, using the runner's existing APT index
and unpacking the package cut gettext setup from 34 to 1.7 seconds.

Each patch links to a separate pair of CI runs checking the same
commit (47191454b1).

Jiang Xin (2):
  ci: install git-po-helper from release assets
  ci: speed up gettext setup for l10n checks

 .github/workflows/l10n.yml | 82 ++++++++++++++++++++++++++++++++++----
 1 file changed, 74 insertions(+), 8 deletions(-)

-- 
2.98.0.rc1.341.g74b56ebf34

