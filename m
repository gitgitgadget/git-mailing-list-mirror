Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262716;
	b=PEMQXFFQzpRiKzR/20ek6wn4Qo3wH9jbbH9yxgJ1Txo+0vho5XaCpJEGAn6syC9xcO56
	 Ev3yW0CuwxgUozPKK8XvNcsbfHoocqvqB2TnXXVk2XfbGXvVvWiZr8kWV9srkryOEO2fA
	 hvglo6jS3Z1A9qxcnhRxvbwdab8HMVA8Vg54yDo11rnXALgl6mGIzszCC+8fV2RMO0BqD
	 zKKeoCC0Y6q5Id7sDwo9TSBE9xOAnf1PXWJCxpV5XRti7dm9wCA8/8idllZ3AXetbv5LM
	 exS1hlp4uLR+XS+RebvAsYIv7fkYK8MkiRjxbGcnSGOh75/cEuK8e3RbowT2dATz5yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=a7Pge8h3aksWkl7jvx9I2DLoyxl+omIztw0vBJ1eZjY=;
	b=vuOXpbnKEJ0R7wfYNr16eYbmYEXotKP53GZ2q4n5YknEceeC7J+Z6iXUKSqPhso9rSzj
	 eFgxwkVH6jloEUPtQqlgDpJz7lZhZxgsOJrTuVciJjay3kuWD5YdOD9H82725MA8gWuD+
	 M+xyUjAXlb7qal5k+nd7LlW1JezrlawG2zkC33Gm8FTwRSESyxvHxmuoCYgnzh4AkptvF
	 RNxjlK12+RbbN8dN0ebAd/IFynN9mxcKmPT18JH8soh+PccPS/G7aX7XaobIGmKRcV7fh
	 IPiW3NeLq7tB8ubyV+PRomIQQGDaErpGs+jEmetvB689sgmaLpMIfL5zHHqrBjl5liw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siZvkKr5;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108B8606A336
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 05:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siZvkKr5
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d387cb0a3so390105eec.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262715; x=1798867515; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7Pge8h3aksWkl7jvx9I2DLoyxl+omIztw0vBJ1eZjY=;
        b=siZvkKr5SnWiQRDJDlN0QDTFBP5knujgX4e/ZrR/k/oTFm696I/myOu9RiokyFBI3C
         VBi61dVTBqNCgpp2x+aRvUpC6GNaHi8MfWl9sSoV85B8IPwNFqxotaOYxr9AtJVMXLLf
         uzCVsH11ZB2pTRGupSnxGxwLvpD2wePh9ulGmJTvlPAZnHxLHnkZs4PKZ9+bxCIZKWcD
         Y9Nc57xPNlXa05PMmbwN7MNWTHf/skyq7NOEFyNP8Y1a9Aro3Esx+mA67ZVl2C52B6ha
         3qvNusRrVc/0Fcce8cNbRZdaMbDBtxm5ied54mjAESLd5gotFMzJndPHrg5USj9jhEWg
         0z1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262715; x=1798867515;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7Pge8h3aksWkl7jvx9I2DLoyxl+omIztw0vBJ1eZjY=;
        b=ASa6P77tArc46n/a9upCPrZ/IzDk+7Xg/NA4vTzS1WjbxNAa0KZr5bwCF0FD2AUQab
         aBFn8qAmXydb7uNU0Mb7Xrna8r7s9ltUd/KZgnVpuU/NaSsMJpeplK2i8LlmljAghb1p
         g50epPLMc7AzXvUFYwOA0j95nacxFdrDhUQuNnreZCBTV2AMnPcMZMJZ3ekBm3WtpA03
         +GUkl049MwV9yCJEN/OB6Mf0Nu1PUWIESDL3Exvg5712QQXh5jYEMEjCL4cgyggP49U7
         6POTyV4OGfvyvm0ywbfENUKsGCxare2OXqi56edRPGgTOd7YMt6kCdzCgPWxqpGJCfCI
         MdjQ==
X-Gm-Message-State: AB4q+uH+sx1WOOKXfzfexmqSHtS/QhVKg5979LQ+rQopKGfsQj3So+15
	S0YxnuL1KG+RAqRIDZqKcQ7ZYMQOYNE+LR2nYNj4LyiOmtzNBafHt0dj+xq4McPH
X-Gm-Gg: AZFdTZelL9yrWEWYu8OQHpoBWsBO5b9eHnViYtDwmVB+ZGbyEC+KirtsFsQQqpa98Fj
	GZQKY3MSV/7VYzZ1bG3gyvEEhKJ0SGHynD7yI9aCjv/1gVAN0XfjzzmnfhuZZykpX4aVeNayxHR
	aY+25Dbuytzdjkmz+3fuQR+E20K11hSBytUdiIEwljCY17fA1zXW8YVsx/757bzaFQPeOTLtLZB
	wtzIa6kcvTrbSGnDNRhXdUfyU7+Na0F4tfD0BcINpz8LE2MXiul7yRtPW5y/3SFVrrzndCIQ8/X
	dsGdPLg6sqd+r3CZkoFcReJbLtYb/35JOSiPTYLb0WnU328+oZaM9uSZjcsaVfPv9JIJTw4a6v1
	uB+YEvkdx9gNMOzrbpjczI8NmawXIho9lJcF6BVW1vtUsHrCpTTY0Hzt3hd2QVGoqSSwwJIRQQG
	GOwprfPokZRJB4yMXeTm+cIPvI30k6hV++HuXlKbKstKJnV0i2QtbluGLufg1nlnJKQrxyvRUQ/
	Jk0hpAzKg3nVxwu4Srb0ALFTotu5e33mFAwKHTBtvfX91VAM//HauAuVZJAzCBkLA1ugTFRsFjT
	Ne9BZp+bp+vtzoquaohPx9jAgYdXH19+a11GLSarv4SFw9l5gFNg
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr22246774eec.7.1798262715105;
        Fri, 25 Dec 2026 21:25:15 -0800 (PST)
Received: from [127.0.0.1] ([52.148.3.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm44106661eec.15.2026.12.25.21.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:25:14 -0800 (PST)
Message-Id: <d205ef611349472cb8eeda4cc6333ab8f1e0cab1.1798262712.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.v2.git.1798262712.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
	<pull.2396.v2.git.1798262712.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 05:25:10 +0000
Subject: [PATCH v2 1/3] sequencer: use Q_() for the squash combination header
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
Cc: Sumit Kumar <sumitkanpur2005@gmail.com>,
    Sumit Kumar <sumitkanpur2005@gmail.com>

From: Sumit Kumar <sumitkanpur2005@gmail.com>

The comment "This is a combination of %d commits." written at the
top of a squashed commit message is translated through a format
string that is marked with N_() and later passed to _(). That
gives translators a single form for every count.

Use Q_() so translators can provide the forms their language
needs. The count is never below 2 here, so the English forms are
identical, as in other Q_() messages of this kind.

Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
---
 sequencer.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sequencer.c b/sequencer.c
index e0bfc6305a..83e07f0653 100644
--- a/sequencer.c
+++ b/sequencer.c
@@ -1916,12 +1916,13 @@ static const char first_commit_msg_str[] = N_("This is the 1st commit message:")
 static const char nth_commit_msg_fmt[] = N_("This is the commit message #%d:");
 static const char skip_first_commit_msg_str[] = N_("The 1st commit message will be skipped:");
 static const char skip_nth_commit_msg_fmt[] = N_("The commit message #%d will be skipped:");
-static const char combined_commit_msg_fmt[] = N_("This is a combination of %d commits.");
 
 void add_squash_combination_header(struct strbuf *buf, int n)
 {
 	strbuf_addf(buf, "%s ", comment_line_str);
-	strbuf_addf(buf, _(combined_commit_msg_fmt), n);
+	strbuf_addf(buf, Q_("This is a combination of %d commits.",
+			    "This is a combination of %d commits.",
+			    n), n);
 }
 
 void add_squash_message_header(struct strbuf *buf, int n, int skip)
-- 
gitgitgadget

