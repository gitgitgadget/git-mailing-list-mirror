Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244418;
	b=w3lQQ2Zy0MsRhXeOmjxRyQwbkDOI8KJ8ZZrFWTBVSgISiOR1I6Okhftts7JbLqXHahQj
	 yYbLtme1Xpc7XjIGMD9nibdt6BJnJ3I3PljcmvCWQEaXOmZ1HDeaPRR232Z/NDvyC97DW
	 BMsFrmrRB6RAGjBRCSOfJHJo9AjWnVXLvyroX/HK6NawgDboUk/XK5K1DVWO88I778lJA
	 p2qjcAsyVJzcaQD170mo7cSn3SnGqXuniq72jIevH/+ghsEZ9WBI24PUnVY3VqRYn+BT2
	 itvCoLpVfFMWYfL2+TnG8UROREj/cl3lksX2o35LMebkYx9VCy6xwy+HXtGgQGkTIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=1beM5tIdYoYOBGFnl7Wf96ja5cXLMO+65aWOvZjGNK8=;
	b=PPhlQuppfGUEk7iV6d4D9nGzFjawCxHDKM1ccYsdU88wrgYf7Er/kacQbuw+V7m4femE
	 PAjFdnpLp60z16SY9BXag3f+cULhPkPjHQWEfkH9OmJrTcc37OpglpC/1+jxcDXmuJ8Y8
	 PYC/Nzj+KmGRJeVa85BCqXqBz2uRUg6hsUPWq1biOB1Rl3qfDXqboomijxqeRTr7hamEB
	 HZqlsYXOtmGczlbdx/QdmXixF8iM3LDwmp1yK28FCeVuAJ5hO92WyhvZt+T76t7FK5xCE
	 RHuQKtA6fqNfwzCeF3cCQxc7URPs7L4IUZbfV/RauKu4HNRwAKm2nAnU4Y1Qc0OXAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zIHbYjv;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC88606A329
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC88606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zIHbYjv
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so4323326c88.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244417; x=1797849217; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1beM5tIdYoYOBGFnl7Wf96ja5cXLMO+65aWOvZjGNK8=;
        b=0zIHbYjvBqou/61ykTIw2ln+N8qHqrfYYMDjnwPbUDmVBwFWsrXPQYnM1fEED26CdX
         9gB9NCyyG5VTWSvIHkn9sdpVHQqy0dBP6cf+/jol0GgwkGVAqZDf/QwbkJ5QylPn1lZe
         YtKDQaw+u5YSYNXCLEPuc5fzOfyWzoYdwdZbPL8GyjwXuPb4ZRvYbbzZHdBcfX77nz05
         IzcLzuT/ayKrQFmqhG9F9RmgJut1Gy//kx4XrDC+mz7u56IjsEu0bZCtgJs7S4EPWUzr
         SK5lsZbtiw5/55ioLPYwiKMdhItbJgfPXtvdrYlfQ95kwVuzfHFr74MkGx3KKtuhDkKb
         Rz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244417; x=1797849217;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1beM5tIdYoYOBGFnl7Wf96ja5cXLMO+65aWOvZjGNK8=;
        b=ezx3nn8sHM+VyW0Tx7BpTAnF+tnwezx84QjJuEvBRPIB/yJqdJBmPTPHAzu8dR0MWA
         vtOlHEeR+RP/Q6r5MakENOK5wMURUYS4aUF2DCXU/8e3qWAdsr4zjzROAlZQJItxK28S
         BODRmFEiWtgXXU8ZJIeD7ntTt3KLlzb6qM54dNQ3Osf9RyvBQakW4HkF8W8azFON0Cmu
         69mz5St8m3p09kMmIlL8MeRmFEogqwKpATdh6kE7giVJBqruFhXHdICAxupEPSRPC/p1
         ck//q8O8rvvJh7RRM7Hp9f4DlNakuiSTZC98K0q1MhjMYTeBLq0ZzZGBZkCYYWSjy02Z
         vmzw==
X-Gm-Message-State: APuU4Z+vlRkfunA4XzmVUeS8hcf0j3UGbTmPBfPyBZH27MSmrn7rQv2G
	luyPS0OrqHRt4h5cOFzrlFXwqkEiOhitZBRiNi4oVjwdc7GC5yBvSfNGVTgmLw==
X-Gm-Gg: AZFdTZexV7mZAAcuqKhyzN+F92itrBME4Et643xuON+xca/W9+NiTpXOBK7XRDG3Cpv
	XGgaOwykl+sMTXiY6mlvT9B5DLdl/Ir5jrZXjs7mTaM9GY4oSUqTYT5GHUiecdES35/7gE2JcNm
	CaDe+OSLNtRpv+sk6hl1uv0F0EIfSl+iqPeya1pcJizdH/rC4M8l0P3G8juSL1/rHztIxpqpt8m
	onmaAhDFHWoBeAdCxOc3qpNa7lGaLH0XTU59l26thaXPco3MlJYI1Gk1ZQqvbRX3HJGSL04gt6q
	ClBtc7vXBQ7jrbTFKsu4NuSIyVw1GcsQfON2fS/lMQ15HQ14oTshecQ9UW3PWrM2bLqNlrNmzI/
	WMeuhXAfyxj4RHcuDrkBhThy3JlFscHFUaWXqEfjXlIqZ5CaQuho2heaau6FMvG+CNGSZi5jm4b
	KA1fSjD0nGDfru1amqe4AARmwZCHOB54kvAKU3sAe3OaR3VnTt7dLBhh8UPGtoTDdwz97xyEFl8
	B3H5fyAcJKJhEnrjxVJod0hu9rUWr3wWBp03j59mGuUmMbhrmwXJCnW0hbbqwQgHoCapAciPJLB
	O/1ejoOSfu8jcRe7lAdgXgQtOtGLeO4=
X-Received: by 2002:a05:701b:418d:20b0:1b6:1bbf:9474 with SMTP id a92af1059eb24-1b621b78c42mr4931834c88.25.1797244416798;
        Mon, 14 Dec 2026 02:33:36 -0800 (PST)
Received: from [127.0.0.1] ([52.157.33.41])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221374e9sm23585669c88.8.2026.12.14.02.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:33:36 -0800 (PST)
Message-Id: <0a9ef816a324ca4aa4fd16149c4c2833d7fed7d3.1797244413.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
References: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:33:31 +0000
Subject: [PATCH 2/3] t1450: test rejection of negative largePathname limit
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Kristofer Karlsson <krka@spotify.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Verify that configuring fsck.largePathname with a negative limit
(such as "warn:-1") fails with "unable to parse max tree entry len".

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 t/t1450-fsck.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/t/t1450-fsck.sh b/t/t1450-fsck.sh
index 3e9eb251cb..840fab0427 100755
--- a/t/t1450-fsck.sh
+++ b/t/t1450-fsck.sh
@@ -647,6 +647,16 @@ test_expect_success 'fsck notices excessively large tree entry name' '
 	)
 '
 
+test_expect_success 'fsck rejects a negative largePathname limit' '
+	git init negative-large-name &&
+	(
+		cd negative-large-name &&
+		test_commit a-name &&
+		test_must_fail git -c fsck.largePathname=warn:-1 fsck 2>out &&
+		test_grep "unable to parse max tree entry len" out
+	)
+'
+
 while read name path pretty; do
 	while read mode type; do
 		: ${pretty:=$path}
-- 
gitgitgadget

