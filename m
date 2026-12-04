Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394947;
	b=sadc0rS3ATzZdK/NDwNvHHgm2AqNhlahYQG1SkZufu802QsKpBbxnUdSt5PGCeRicluG
	 2u701Y6B9RxtXQRiNsHlaFLjqelbtw0+LrknvcJPKkpvJLZF5ochgv0qcAZp0oXOda1SL
	 EmjwGvcudkUgdjUbdOuSA+4evuFdSyWUe0gcwA3JG3maxseodtJyefOV5uPZ9pq8H4wag
	 KMHypr868zbXQ+RCg48GBuOv2ZvvnQy5e6wyRm+6uH8QGwcARp4UEDQpW5Ji8R8INRaou
	 g+MZ+GcswbdVH5y+BCASTtsDIso2GU51ThoPPayWpy9TEsupaksWT+o7apv4PAwU2sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PJcTXIs9jpH6Hx3PBoC3bJmAq5OM/TGSjulDwj4/AM4=;
	b=2IPkO82/YrkN9pkJN5cggTmqpFQQ+eDpUtrQFikFrv6vwxDv73jbWe9HS9esAT2RnLTZ
	 cJMFqkivWostl5i8X7uI5eCeNsAeA5v640j0/UQVuGGQbrn1ZR6JD9AJ2M/SK08dSFO0e
	 NWXlL/wqXKvxj2QXSPgOO55TYtj0eHnai4V+HJQnAlnHis/G9VmH6W1V3bl/NPJEnhcEj
	 A0OaRkcPGKggb5iBMRQI5bVzGZkHVI7C/5TxsunEpLAF+rnRuAHcpUJsB54+/B8vKskUF
	 Rb6SG5+WSWyJJi4v+jNPGhsSoyvOyf00qFu1GfIRjhw8oRgn4GuJLvdzgs8ZzoDIp8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZWze30W;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC44606A338
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 14:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC44606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZWze30W
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1154460a12.1
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 06:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394945; x=1796999745; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PJcTXIs9jpH6Hx3PBoC3bJmAq5OM/TGSjulDwj4/AM4=;
        b=cZWze30WP+evPQtJH2vZpwImp1Z1fYdzVTScsqcDpAkGxOFJa5YY+lwNMSuqiIqahD
         UTdBQ291GK5VtPEcr9OmkHQf/O6BCCzkv/yN65XXR2LcgCzDs/GpuuG33De42CUR84lk
         jG9Ar+T3qm2lSCfSBe95ujbBuCDhGAZlQHBW/jLbAVEoR0mdyiK1HwJMH9FrWQ9Cwn+L
         Aqf9tkaF7XY7tlffpWjKyr4WApxcgN8QxBloYLxuYxEwTUbe5LnasatSLkd8gY6wvpIs
         IEhZ76oiWQr5s6KcSnaq/oOMyKhwlf5iN2oQ2yasB0/HRtgaViNp/09RhUYoTneJS2MN
         oIew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394945; x=1796999745;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJcTXIs9jpH6Hx3PBoC3bJmAq5OM/TGSjulDwj4/AM4=;
        b=gtiO30HTWyMJpcCcldv93/utNmAy0ni+bScAHcLK2isHppvrjFzn6tGveiC6acdE8J
         AMdtB2xtCBWVco4RsPSMRRGQD+8Wzkr26PDX0ur4ZimfW8suWXVxhGlGjptdD5Kb4Wt3
         cfAQ8MHfOU7jcAFp2kjPP85d/yNSc3H/XbHY08JZ1Uj/6TJgzeqAtuqLmmH1FSJHvQAu
         yWalZjHaTTGULPJedYOBra4hYa0oUAwvfGoMWldhfZP+67X0nmX+cr/Hy9RKPzcLcK0t
         H2rWLO66keCpuSIZyGB6VT9lFbtB6K0ToCjmZznFDphlaKI+7p2ubB1cGkwZG3t+UL5P
         q41A==
X-Gm-Message-State: APuU4Z8f6bP8TRG+0m7sO2Wk8aa0Vwz951y3i+ktcxghWiaQera0kXXh
	8/UhUagxz+XSWy0EVJQpkYEpyR4Wdwz7usy94mz+RL4GJozc8MPUCw4AAK16ew==
X-Gm-Gg: AZFdTZcoatRBpTj+BljS0aqvI9i2OLkbgB7Aggw8tdBi3ZLBy2NintrVc8zFXbCSb+p
	qqGrTMzpEmEruasqDjzc9mItOJoxvgj2EduQZwq/G9qzFabNUmemrIVTQOoag2Nh9+Tm7ceVyxz
	J58p6JIB5BhUtYXibF45gpZCNoq7E0Hy1faVjA7/cRjjTKug2whHuwK61n+zmhta61if4nqvgvQ
	9JrajPZgMuEaLCxrYMJe4nT4+slgHd6GocelridWQ+TzMH089MmWIJUao/j0ubIgHq2ZhzInsj3
	uQ+harDz3DExozLLZd0PDJi+tYulLb1knga3JNSR+Dojqv5270PxDyltiJ4TbsHh+MefuSsB/l3
	mUMDW5u0CUaMuQSQu8aqUsn2B1XoaJwWIdR9115arSEqBFrx97ygobrO1uhoyZcWVwsyDSc71lJ
	pEhrIDgIGUt0EERToYaLwS683hkXtcaY82FgRydtcWfhV/lHqmHTd7FUPIxTmCx+Vuhh28kwnsz
	M2WOLwwGLxNmTxy9TKhx0eUuMc06BrT5YqQkhj7LVJFn0TwrwdwnB2mkVpAqw67gv+yUJyhf7dd
	xkYAxYnk+QInCFOLAfS3j/ZVze4NRUtZkqZpheVr15rbPas5s8/kBYzl1rhT2Is6l0FBgT9XKLY
	=
X-Received: by 2002:a17:906:ef07:b0:c40:4965:72bd with SMTP id a640c23a62f3a-c52621f952bmr155465966b.19.1796394945111;
        Fri, 04 Dec 2026 06:35:45 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-41-210-122.compute-1.amazonaws.com. [3.41.210.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7259sm124399466b.34.2026.12.04.06.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:35:44 -0800 (PST)
Message-Id: <bb8225547fb67224a199137ff50a24720b4e506e.1796394942.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2253.v4.git.1796394942.gitgitgadget@gmail.com>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com>
	<pull.2253.v4.git.1796394942.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 14:35:38 +0000
Subject: [PATCH v4 1/5] archive-tar: guard get_path_prefix against zero-length
 input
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
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Simon Richter <Simon.Richter@hogyros.de>,
    Aniket Gupta <aniketgupta3001@gmail.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

The `get_path_prefix()` function uses a `do ... while()` loop that
unconditionally decrements the `size_t` index variable before checking
the loop condition. When that variable is 0 on entry, the decrement
wraps to `SIZE_MAX`, and `path[SIZE_MAX]` is an out-of-bounds read.

The current caller (`write_tar_entry()`) only invokes this function when
`pathlen > sizeof(header.name)` i.e. when `pathlen` is at least 100.
Therefore, the bug is unreachable in practice.

However, the function's interface accepts arbitrary pathlen and maxlen
values, and a future caller or a maxlen of 0 could trigger the wrap, so
let's add a check for that.

Pointed out by Coverity.

Assisted-by: Claude Opus 4.6
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 archive-tar.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/archive-tar.c b/archive-tar.c
index a1c66024d4..2da6e55484 100644
--- a/archive-tar.c
+++ b/archive-tar.c
@@ -210,6 +210,8 @@ static size_t get_path_prefix(const char *path, size_t pathlen, size_t maxlen)
 		i--;
 	if (i > maxlen)
 		i = maxlen;
+	if (!i)
+		return 0;
 	do {
 		i--;
 	} while (i > 0 && path[i] != '/');
-- 
gitgitgadget

