Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394948;
	b=u/zxppNb6l9VYDORFNENmom/cPF/x0a9cVslfowCA+UP6qsAFYh4kcUBZZJxhL9uTIAW
	 I2WdNAoxQc8qSNd9979d0uKCACfnfr6YJ8M1E8YsFiC63hslZk3q4zLbMEmh0HrDGEV6O
	 c4fvx9d1e/QHZCxDAt02hbFUrabVG78ocvpoiAxYCSnRmaJnW38GGXyG7C+GU3jPDu06c
	 yeARRdn62QI0OM4YMv/vpsAwtuedo0Fea/1MI38Jczm+uQcXGORaqEuntEIoaFoAU9lpt
	 I4rM+m4/aEAo7d18peY/t4UW8PqshNUfbiuGICG9j4pTkj+AVwhMd52f3M2tQXD1EWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=1Is1VTM85vqozbHTBqZAVD+fDbUf7ZpvyIwdXIMaXF8=;
	b=CNotKEkxik8ELPeNgm+fQuyxcZ6wtC1Z4/8fF+AapLOfO5TFXdvaQeb4cSkR0QS40Qqz
	 qcNa157Km4hYDZhYQ8l2VHc2JDpdYTEH/4bo5F6WKJqmGMlyb7pOIpSHQALqmqjH31krG
	 LoslRnuiCg+sGwHwfbLLn4zsYOHhzraWfZNFzpbMZvtUFa9K2j4jFC5PKP/u+CoQzrnQQ
	 /Y8H1Q9AAieVT7Nj4tm2mWZFEaBHK2A2fm0zQb4BMS/OIIW1qO4enZD1/SLnOvmjTh6GC
	 jEsLv08w3h1zQUq61WnNHtAfZJPsqbS8ZyI5ajleW+JXTkGZipu8aOto4cK7+Bv33UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJiZxX2U;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0586C606A682
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 14:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0586C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJiZxX2U
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7123555e9.0
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 06:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394946; x=1796999746; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Is1VTM85vqozbHTBqZAVD+fDbUf7ZpvyIwdXIMaXF8=;
        b=JJiZxX2U63Dwxu+J0DUiJNjPfzmrqprUWz0M2kL7is5kOXf1qBADPZWf9361xIxiVg
         e0SGir3cZ752ZIVMREcIaz7M2/XZDHwRLeKpK6mU+eCyhoFT57tmNtyRYFD5G5o60r9r
         0mD6PF2SFve7ehlWoJEcz//dPWDa3fsLvqPUDjTONu46jopt2wq0FJM0wQLZILA4cxeZ
         jEDigltXnYAxHLKXB9LLsK9VxYLTzD9w6wT7ioXOAjoOgJHRK/faDzwxlTUcYQxarPSJ
         0+qNHpCkJhbIvsTo55EroEBQGzY57j9z1ttUqe7FFzdYVqWdcn262ys6s7DWG+4qSoEJ
         kFRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394946; x=1796999746;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Is1VTM85vqozbHTBqZAVD+fDbUf7ZpvyIwdXIMaXF8=;
        b=X+YdCnvE1FLSgAmwxaHIwcFq6CH8RPC0rtR1Qr4Q63Mvh++9DA3wPF5z+TklU5WBZE
         vSQUFclVWHsPB8HL87u++RWgD+kVPeDwfzVZ2eh7v/ahehfRsvd05xMM89O5w3sVil6k
         LU80o7htktzvp16WHkOWVoFVvZCCvctPWLBWdtUJ4Bv8xHEckTcLduErNGkYsEzZFrv2
         z9uZhf0MoL1NZw076b9MEb8vJomjoen/PApE0GBkRxSwcw0tqciOzcws1GYSaCSim9lM
         ZL6S86uN0Ov/x+2JIiW/s8lRIlelLWMwlZYb3co9yFPQ/HqETYtYgbz6sn4Hx46/wtAx
         F95g==
X-Gm-Message-State: APuU4Z9lh2KX9UP0L0Buob/PUAmmldRhfpPdMAd6SxkjV2XLkCHuwqK9
	YIJZkPPn68chIU4hz1JcYqaG5OH7CUe0crY4Vx5hbSNNczL67gCxXS/zRw9svw==
X-Gm-Gg: AZFdTZdkQ4YvI/YIjnEybPRWCoIGXfqCnPIpFZAijIbmGH6UPFucizLpZAGjsYBea4+
	0d4sSgq6XbnPg3stvWz/XupCHt9Mm5FiUnQZzDE0MA3fvcCbwplSQgjan+0DDVkp9oNGz/Ai8vk
	4imEco0tkGpv4c9qay03YH7c4NoB2CCrS5I9ptdIt4zowS3BESIoa09CBYf0hudftlt0offm8wg
	l9UWxNBdZvhsZmXKNFrS1nw+JGScHhU9WGVAQuSsY8pc0APxFRHarigHGWOO2zfIyZmaFepPwgr
	55J7neaxwJz+DE+latyyFtxf1NhMGMEMRu9dRsZ4B2uzruRqmCfSCoGpMs3gaBTaxGxIeQWT7tM
	Sa9wv9xTDvUGlePmAmO8+IVMzhT08PXXdulo1B/+ZRCKmXLVMyttG+vGxpVoFXo6h18Pq0QICds
	27Ocd+VEZHJBt4UVLPL8DAGSwmbur9kxsHVYdNdWJKy6kxIuKzOokGW09CV6sWLWexmMQ97EpU4
	BHNvrO1yziYu9R150qvGfsmL1bkMQVQj0zSOJnapwzD6a8UbiFzVNYYFiUeQ5Lzrid1qLPJ3YyK
	Rl+MkhVxKtZynaMP8WZeTDKqdA4ukUMiSRWiX3rmD1ySSJult69TmoHB6GpzFaIgxTwMkk4J67x
	K+GCinfmjHkoFVcz44y+6
X-Received: by 2002:a05:600c:8b11:b0:4a1:83f0:7c91 with SMTP id 5b1f17b1804b1-4bbeb8d0fbamr40336985e9.18.1796394946326;
        Fri, 04 Dec 2026 06:35:46 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-41-210-122.compute-1.amazonaws.com. [3.41.210.122])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2802d8sm36535115e9.1.2026.12.04.06.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:35:46 -0800 (PST)
Message-Id: <aa2d3961b2ddff329be122c88f8ec754b5c934d0.1796394942.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2253.v4.git.1796394942.gitgitgadget@gmail.com>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com>
	<pull.2253.v4.git.1796394942.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 14:35:39 +0000
Subject: [PATCH v4 2/5] http: use `size_t` for byte position in
 fwrite_sha1_file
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

The `fwrite_sha1_file()` function tracks the number of bytes written
during a single invocation in an `int` variable (`posn`), even though
the buffer length `size = eltsize * nmemb` has type `size_t`. If a
caller or callback ever passed more than `INT_MAX` bytes in a single
call, `posn` could overflow and wrap negative, causing `(char *)ptr +
posn` to under-read the buffer. While curl delivers data in small
chunks in practice, matching the variable type to `size` avoids the
defect.

Pointed out by Coverity.

Helped-by: Patrick Steinhardt <ps@pks.im>
Helped-by: Junio C Hamano <gitster@pobox.com>
Assisted-by: GPT-6 Luna
Assisted-by: Claude Opus 4.6 and GPT-6.1 Sol
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 http.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/http.c b/http.c
index d79678d01f..2879eb3874 100644
--- a/http.c
+++ b/http.c
@@ -2848,7 +2848,7 @@ static size_t fwrite_sha1_file(char *ptr, size_t eltsize, size_t nmemb,
 {
 	unsigned char expn[4096];
 	size_t size = eltsize * nmemb;
-	int posn = 0;
+	size_t posn = 0;
 	struct http_object_request *freq = data;
 	struct active_request_slot *slot = freq->slot;
 
-- 
gitgitgadget

