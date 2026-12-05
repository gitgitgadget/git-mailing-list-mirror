Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483222;
	b=A+w6Jci8RNdRj5xHFByKClfLDjZhU3qFMMnQ7quog9ITKlTdkG86orRnttG426IDwSj6
	 M0O9qFrkBGUFBr9ph3MbPtAR79fUWCLyIelulD8f/cdsnVdPa9XJIryeGl0UB9js8NiwF
	 9+KkFQa++zuZfC8DqBVzaPVteznD4ZRsK40G+TkdxhUpOPLVHRxMnfTHMSFGrSxTrEXdM
	 HPxJ6ZIDS3VpidAIZsRTQuKNL8xz0VestSxiGpAq+7t8PA9B/gCYuIrC0MCS13rwslxkG
	 bhjSGXX1pBN5Uvu7lwz1vZUNbaklJJnVWeVP6/R/4oTPN60tmWAv9ZYpO0Ou0bwgxXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=1Is1VTM85vqozbHTBqZAVD+fDbUf7ZpvyIwdXIMaXF8=;
	b=ZB2HfYpz6CUAukDnXJp2ZyKeQVLjkVImKr2xtOy4Kll+aVM3gPQIDM2+Q8UnvBLlogs0
	 FSSs62k1d4M2Cy+jtyJOaZkNrMtojpzlIdmc7tG/LKuOegQ9YdtkvdzLMNOWUhbSkZAYL
	 bz8PktLhwkB3CTS/OjeXKNAkADZSseft5hgMA9FXYo8uuPmyOyRf2zfmS/aqIcGx35GAs
	 6c9rRbONxFArYsYu0fupEneotE0SaHDtQTM9w3LfQ01uTL5uSfX3VnT6OgY7cRsjol4MF
	 G/i7Gpm+vRr4uCw560mibvdcETPBQHGLxpViO7k7oNuFdNCcrAZE3LN0FtWjQFNq61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toLedVO6;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B8E606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 15:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toLedVO6
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b47eede22so1174843eaf.2
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 07:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796483221; x=1797088021; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Is1VTM85vqozbHTBqZAVD+fDbUf7ZpvyIwdXIMaXF8=;
        b=toLedVO6LMxLMCwhY76kR9o+fGhGjIIkQVIYmtUoNkQIcFyHKy7KbcheNHs0gyLEFi
         jGZ3Ii8gfgMcwYb+ECezI0NSHxaSnVZYDxCqDnH8zVSLiCILwLF9UavHv95N+q+YEG+M
         8/FmlzWsT60IUIYU4SnqhIyDCxP5oVd1Eux6hBOEgKYWvNroPZ9ANteMJ5fLV173fbOV
         n6vxinZzSmVu8dqaIZZS/thlnEMaF8Piup7zaIxIm8q2AYUKVPNC7B+BGEFjlFvnC3of
         YEB2AQHaCPHqEBQGyeOSY9l5uELkj93hKZZqKQ8aAvzdc+2yjLEewfUqqNrijfXRmwwH
         Km1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483221; x=1797088021;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Is1VTM85vqozbHTBqZAVD+fDbUf7ZpvyIwdXIMaXF8=;
        b=DVt8y/JfEDZSagC6IS9YZx3s3zL8zPzLGijEf7Z9e7DLcizzs9DF5qAyHv4H5Qk2yJ
         eMAT6HAdYYjeHjtzDm29pth6mlw2wC/FhypcKPf6qNIDp8a6ZERqkoCTUkcFS1DOjJKE
         e7rXTUSqqKu3DrjWCysZG8LEnjApRDMfso+GS3pwJ5a7u3lEp9TzwfAoLMCEHOvFJA/v
         txQBEpM7Ju8tyscBU4SVtGEmgJtSyqvjREse18Ae6SRX4T859AszIQjApbtH2veLZ5xm
         z3qZCAVFuuXYFfEOSclRNa7reFgcB+PadVMfmyzBIZo82yFWLnTq2rADv88R5ZWOZ4N5
         JIVw==
X-Gm-Message-State: APuU4Z8UKxHGTkzYQi56u6hRsTtNZ8NRdJbB3zp+aPc98MiPmOc/1zV5
	Gndx/RrepBn/QKczjBy591M/fRV+gwEKsw2X5AdNiuaXwqd0DUWAEhnMrzz5jWhs
X-Gm-Gg: AZFdTZe6sPFEHAeT4eqxrzdUGLKWsvqn6VOGFAEOp2K6exvF1J8lSFo0Hpfc0u5CiB9
	EMWPMOO5jvtTFB/9ihLr2stHBvRWRdndAA6xtHPuIqfFlgiOlTh4kmUQ0f7RPQiY4AMu+6WuW7q
	ESx1m3JDLNIPrimCD1/5m8W2AFZLyppR1BwAMVQdpPl1QImT7IbIN1ZPHk7sXPo1+V8Yw+O4d5p
	M6T1/ihmalJ/D4MB3KnaroEyiBaFCyMcIa/OgirXd5kCu9KSdJz4lTrsWH6I3Soa92pOCLVUzNo
	sOc7zK551qkqprrd/cpA+spm5j553v88eMJqnzawRJTdneVohbVG3oDeSsoqzANiPXtrzbl02Ps
	Rvk64ztVhkp6gdtADVlm0IAZhIROCT0ZYbKQjdtFTT09HBB9JjQyGoJ153vc2Gt6I9TQPxMcyMY
	PF154FIcQfgyvooFVoBgRmwmETyDKNEdF/acwtwOpKucm+Hm6xQ4v2fgRkKrqrDVD6KGf4Aeqia
	s85lOZ95viXYCR7n604o+ZNTpVnT9EqmT1fQVguFKq6qsbN5L92vNHSWPMCQhJxGACIayXOSyOg
	3GJKp2fD0D1OvfYls1NEn6yuMPRHJ8WjhQ==
X-Received: by 2002:a05:6820:c5c2:20b0:717:da:ba3e with SMTP id 006d021491bc7-71bf2071bffmr3475102eaf.19.1796483220891;
        Sat, 05 Dec 2026 07:07:00 -0800 (PST)
Received: from [127.0.0.1] ([52.165.103.180])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm5336704a34.0.2026.12.05.07.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:07:00 -0800 (PST)
Message-Id: <aa2d3961b2ddff329be122c88f8ec754b5c934d0.1796483214.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2253.v5.git.1796483214.gitgitgadget@gmail.com>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com>
	<pull.2253.v5.git.1796483214.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 05 Dec 2026 15:06:51 +0000
Subject: [PATCH v5 2/5] http: use `size_t` for byte position in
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

