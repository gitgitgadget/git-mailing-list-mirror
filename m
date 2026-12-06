Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587251;
	b=FxoHMnlc3ggC6gPLad0pcsGPt/AihUbFTg7ctEBOitC85jjVAoYQbFsfPy6mDbWsZQ5q
	 83IhkoLFLCP0lnE5WF97Je3uibL1t94RR5WTQSv7cZGHUbFLl+/x7hXmQOiWMO8w+4xrV
	 KnJp+6h4nIMopLP7A+uXO3yUu1xdtouYlPxybJorJ6kzWC8lMKL4e6kVwoBTxQUrwyuLm
	 SaUNZjVMmC9v/k2E46w5egbBnTvYyqnDOxdmAZsPrypsefjCeYdKVvhhImN9YeuxuLHfm
	 38x4Xuuqblm94sxFdLVmsIi56MkamcN+nq3XHwZqDfneeeS11rvYCsOYrYFALrSWLjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=21bHKCB9IuwXypwNEGJTDeEfX+2qZ438ZwTgPhW5/nc=;
	b=JnOpQ2CHF9VwIHNvrG9WXWfk/a/ankADzSOmzf7Nnx8tllWtXsn4VFsUE/S9mUQEB4+m
	 B4MODk92Dmqhn59CgNPIlFHsmy7RLjiOtoaiRwSML4tapwcO72ONXSE1xi386xZe9Y8rw
	 +zc+k7JkoIqch4xXGefiG9eQ3MRWnVf7/95yXl4cRPM9/Qe2Rk95HejWKH+whSHHqQT7b
	 hOpylBFv5ZVUlh5G6eAZRaxVkj1DwV35RLgcSfftdhbgKPjjKFFU2Xq2kt52mG74VLDOf
	 rSi8WuR481cQGfceEP6YO5Gc77InQERq/9OKHHf6jP8Nh0hxiINYmE51ebBV6RXX2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WysrAhTw;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED32606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WysrAhTw
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so4783191eec.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796587250; x=1797192050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21bHKCB9IuwXypwNEGJTDeEfX+2qZ438ZwTgPhW5/nc=;
        b=WysrAhTwMHPPksz/TGOt4RX/Js4c0gci3SH7bB82zsIP8B0QWFHHw5I/5oDcznUZfF
         WxNlRWJGbReFUGv/lOHjqndUWvfMOfCS3FYEzD/h8Q2k4e8giUNrLLZc6ryQuJuKHHNf
         Yi0v0di9MN7OAWPXL6xqhts6wizVY4xxnfu6VXP/6OAX+HGqB3BtT7VvWjKVnXXjTK3S
         N4EbfY6a2BWrcGLXe2OWQAP3KdpfRJ13rtlzE3MEahElOVVQK7z3Vh61XIBrcwCBU5K0
         xvNdp/fQNAJGsTuIAZwNp4P3sriLbmH0KhXudUbr7HXCiaW4X4rJON2OS5NjkQN/yVGO
         3srg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587250; x=1797192050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=21bHKCB9IuwXypwNEGJTDeEfX+2qZ438ZwTgPhW5/nc=;
        b=VfvRuxWR9bVjpLpg22wNgHmLjV/LaS2Kqr3ZSdBnanCkmdp9AJUcFTi1ncvRsrjIHY
         JeryhwhLeBhUvcwe1M5fPpQ0jwsPWJbXkQzQAv+Vrwez3XWsZT3OPR4QS/3GM5YfEwkJ
         87G8rHw8QO+kD7Bq45lcyyJ62zViwNK9vI8jqpelAO3nzf1q6YUknNL2sTzSlScAprdU
         JdpWVbljOG+W+jGDmX1GOpkK2M/zWP8LYWqbhKsZXRVMbP/J4h6ZUVgT1/VXutuGoGqF
         DrYYzTp+ri2ZA7xkc908jIU60+2+Fp5c0abxxKnOBQ/Q2ZUECRt6bZDiCH8gpLgJvaye
         MbOw==
X-Gm-Message-State: AB4q+uHqIOcF059F8+S7eeyvMZ3bfqMtg8Wii/GslY9LOZLmFegaedOb
	q0E8QTK8D4538mqi9edM1W+NvOyVazGtkBDe2zdLgm0TSsR9cQq+y4HUwuRAXQ==
X-Gm-Gg: AZFdTZfhtjto0cUEw2KwkEyt193pK58fYvHV60cs5syH5luv0+TXa51mzrIsHM+NNJW
	6l/Ee1JfZdlOb1B3pY0t+5OUNZye4pyKV46sxCBCYLxeqjrkRaS7doZy07+QsIyECCpE48e4wnU
	/2ZWo2jYrEwVXPB9n6BzWjoZ/djBkigtLpXn+Cxh3N7/gDkLukHZ7t/w2AZlQ1kGK+j/fjw+XKk
	Rp7YMSzijgZ9AstaS0Ezi3rLYzcl3xhQHdui8JKxTSn02ja12WDXRZp4EZwm0AsHU5JiTaJTG61
	iR5wgdrRRjsvXEmHsY1PRLTiqKS2jHuUuXzxRjO96kQpI/+x4gXntGEuwKwUPQlB0lz+zcTIERv
	72HAZn2G0aEzuaaxUfuMNo9XrLYnJDiTcJls69soXuOeqjtxn7GxCYe4f8A5OQiVh0tOmoC9WnN
	jmE9hUUZDNUKAl1IaJfRQYawBaCPt4F2kRqbfl/rmizVqyp5gKkwZ39mmFz79upBvMqrRLX/BhA
	rQTHElRN47dNM9rqzo9vK0CClfT7L4+e1mO8uPdMEUAfGG4VrJK2Sd2LznjAJH/IbYqsWWvm6fM
	SnKSRTU0+WGZD1fJ49ShfqRU/IOHIGIrNYUJvJyLuHhauECoY4/aKpMv/q1F7jc2PdCSWKBGTOi
	YErJI5cq6ozxcQzAqh8+WVg==
X-Received: by 2002:a05:7300:b214:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-38752173748mr12853093eec.33.1796587249805;
        Sun, 06 Dec 2026 12:00:49 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm34858078eec.13.2026.12.06.12.00.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 12:00:49 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v7 0/3] bundle-uri: do not die on unresolvable relative URIs
Date: Mon,  7 Dec 2026 01:30:41 +0530
Message-ID: <20261206200044.98397-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202204608.97770-1-aniketgupta3001@gmail.com>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com> <20261202204608.97770-1-aniketgupta3001@gmail.com>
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

A bundle list can contain a relative URI that cannot be resolved and
one such entry can result in the entire clone dying. This series lets
the bundle code report it and the clone carry on.

Changes in v7:

 * Patch 3: drop the comment above drop_bundle() (Patrick).

Changes in v6:

 * Patch 3: also drop the bundle when a uri key has no value, so that
   both cases are handled the same way (Patrick). The code that drops a
   bundle is now a small helper as it is used twice.

Changes in v5:

 * Patch 3: drop the bundle from the list when its URI cannot be
   resolved. A list that a server advertises no longer reports that
   bundle a second time as having no uri (Junio). Added a clone test
   for it.

Changes in v4:

 * Patch 2: dropped the part that hides credentials as Stolee was not
   convinced it is needed. The part that names the URL that was passed
   in stays, as Patrick wanted. The patch has a new title and its test
   no longer uses a password.

 * Patch 3: fixed the commit message. Previously it said that the
   clone carries on with the other bundles. That is true only for the
   bundles before the bad entry, in a list that a server advertises. A
   list given to --bundle-uri is rejected as a whole. In both cases,
   the clone fetches the rest from the remote. No code change.

Aniket Gupta (3):
  remote: add relative_url_gently()
  remote: name the original URL when relative_url() fails
  bundle-uri: do not die on unresolvable relative URIs

 bundle-uri.c                | 25 ++++++++++++++++++++++---
 remote.c                    | 34 ++++++++++++++++++++++++++++------
 remote.h                    |  8 ++++++++
 t/t0060-path-utils.sh       |  9 +++++++++
 t/t5558-clone-bundle-uri.sh | 16 ++++++++++++++++
 t/t5750-bundle-uri-parse.sh | 24 ++++++++++++++++--------
 6 files changed, 99 insertions(+), 17 deletions(-)

Range-diff against v6:
1:  0f15f6c89c = 1:  0f15f6c89c remote: add relative_url_gently()
2:  bcec8bf453 = 2:  bcec8bf453 remote: name the original URL when relative_url() fails
3:  16e6441992 ! 3:  1d3af9cd8d bundle-uri: do not die on unresolvable relative URIs
    @@ bundle-uri.c: void print_bundle_list(FILE *fp, struct bundle_list *list)
      	for_all_bundles_in_list(list, summarize_bundle, fp);
      }
      
    -+/*
    -+ * Remove a bundle from the list when its URI cannot be used, so that the
    -+ * list does not keep an entry without a URI.
    -+ */
     +static int drop_bundle(struct bundle_list *list,
     +		       struct remote_bundle_info *bundle)
     +{

base-commit: acba8bf9753134d9bde89f94369f775838a8c5fe
-- 
2.54.0 (Apple Git-157)

