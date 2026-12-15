Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326990;
	b=j1B/NZYDYM8QLjZ11kplw4WITd2tvu4nRbtuJs6B83e/FNFbXOW6RWLlzqoJNO8QGsmU
	 u9FvBbvy5UUVNRtd7jtqhIWow+yv8tjXu12DSX0qNpTkTDkuava7sspgiW7JJQ9wkpFPt
	 Gehd/6YDoM+8aV+Gm0azQFU5tZVgJDU4GhdO6fs0d4gIFOa4ODmC8f67WpuWDGaDgfzG9
	 W3BknyyAqjkq0DLopVhLoB+s3oULJYKq4epI4uFYLkTSBPDkeROnjjulI/U5ZbZgNfFP4
	 i4MTxoG3+7os4tdHQNYw+SvVtKQPT6iJ8wjjGdoKQ+Rt6DQs9E9wyUH/UtqyMDa0XOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=YJ3vnrOqOu0hciPish+P/j6mfAorxoJCN2nakdH3f+E=;
	b=1RdJ0uPOjj9YRoJlz1rE6F1gmeBR03n/Xjh7gnnlmvsL875JWsp50Xrgl+pwJRN+1rJD
	 nxR1zMXG7YOjHB22UJXqSVPYcjZn9ta/Q0pqmbpYdvEyrUQVsRaoD3a2sWB0Hf9aEdoZ3
	 5OXFHLrIoc5nZV11BL5V3ktN73BEIslYiLWeh4tFJkSFVZ9YmSC5Y42g4MASPkFjFdjUb
	 QczAXXECu7uQI+z4cDzvM73aK/WYq7eP5rlsQtXcHeeXdE9Zu78FMHYqhAp7+Hk59wob7
	 EtkcjSJy/+fy6KA9nUGD2+ihEjdlCLLqvOrRqufHVY1wEny1oGNK0q7F4PiY3AZibiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4N8JtOJ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A448606A327
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A448606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4N8JtOJ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so326305b3a.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326989; x=1797931789; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJ3vnrOqOu0hciPish+P/j6mfAorxoJCN2nakdH3f+E=;
        b=g4N8JtOJaTfM0XvnlbF2I2ADW39DrLREMOFznPQ2IRsfGJCCXvux7gsquDHTQzMrhP
         IHh4WYe6zwg1UptrT9CNcH3wFXbGAycBytMLaONsotQL4v8TrAUX6YlXH9DAmgRZstE7
         1frOELanVAtd+RwlQU3WZyY+t1bOUvxOdVV09jji4aiRck6705hlA9eFtQ/PdqOUy20c
         5tlpBnJ1N/KrlA34KuiD9AsAUrUxaHLfc9I2VjN772ndt5vB41WV2T8B1YRAMq5Yo09B
         zp2wFfGRu6xVFWNlnwKYL7o5qiwPccrKwqcTD4P7GfJci6TXl3DmOKpeh/cxByLBztfD
         M5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326989; x=1797931789;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJ3vnrOqOu0hciPish+P/j6mfAorxoJCN2nakdH3f+E=;
        b=Isq8dOOMTH1J2g/s3f3NWPZ2CSZ3Kr6fCcx/yfknKcpF1Hc+hIHy6RFVVJv9aztKmY
         yeRTImA9usrZYFtdWR3BVZvu+2cMw9/9kZIG8NLI9gqshpBpOYguYmIwrtpcQ3DPL96d
         ewpJ6bZ5r85azQXI2vVa0q2gdS5VOUQDCtmB6CwUsbjBPyiMRKmAu/gMIhSBgtGjO1M3
         P0Fn9PNThe490rQFtcu+0Z9qEQNuVxHzdLPu/4LgYJZyz0QOiYpxHFbDJzy8eqZqXzrE
         DCAICDIxt3xFsAtXZ4YTUreg/M8RSiTk4lm6rImGDi/NoqYFWPs4mRPPFmOY6nTQC78R
         tBWg==
X-Gm-Message-State: AB4q+uEPO0woGskz2msT+34AJFOJS+OOd5Im+eZT/hkv7711yg1TLkJp
	83KwzvUKtyxdW3QMhdEeNbGv3BeLi/1u5OOzn0jX6wVtElKRVkKewMYEsQb4WQ==
X-Gm-Gg: AZFdTZcMw/+vkVeOYq3yyz4h2Z5mFCeTXvOvMy/7Br5W/yApt93f8p5YS/JWh8On3MA
	8qsn0/cC1k/7fLe68/ZDbHMfnr+9RN0g8RgjsxltDEjys+G/BME3xcvmDof/3LldjNeLXidybek
	YT4SX15gDvWx+q979Po+y0e7NQerWbNrFFYbbYFotVyBp9i42xnHvMw8GKvW35sB4IEHKd49Npi
	xyUgLuOwTXwZKvcZKxXQgg39ySNBfwVE4fZMbbsneGEPyw2mwwHrbbucOJkhTY5NQeuSuqv2hdX
	mbe3cMw59dJhuJa4lrpC5K6ZBX3a2ieB4RjKsAsZHaPGZtt2P02meY9WXpecOLX1x+XJavDiJK7
	Jdi/vBSBYNZYKexagvkTTkr3JaBfXOfl2wcjdssUyOr11VQIIWtnb18ikpdTg2EooFK8icNAssy
	+F1dkjZxXLD1FOxl1ldWykkkcuNabUkHL2IcRImuzd0HgzFT11LXFxrz9xEfbUUBP/SpmGY+c64
	5OICDxiHm4CzLR8orFHrZ+Fdqflpp9h6xBDvPLPUcLfOTbyQHRtlgmujZOHk9B9simBvQNCa3aZ
	BR68BsAHU/dnEHos4cHKeQc7hPYPqhjJ
X-Received: by 2002:a05:6a00:4c19:b0:8e0:91dc:9948 with SMTP id d2e1a72fcca58-8e9ea2d719amr7397666b3a.24.1797326989369;
        Tue, 15 Dec 2026 01:29:49 -0800 (PST)
Received: from [127.0.0.1] ([4.154.183.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b61f2sm1414122b3a.40.2026.12.15.01.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:29:48 -0800 (PST)
Message-Id: <06a46fcb03c6210bd8346638c64dc6588ecb1881.1797326987.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 09:29:46 +0000
Subject: [PATCH 1/2] diff-delta: skip candidates that cannot improve best
 match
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
Cc: Daniel Lockyer <hi@daniellockyer.com>,
    Daniel Lockyer <hi@daniellockyer.com>

From: Daniel Lockyer <hi@daniellockyer.com>

In create_delta()'s inner candidate loop, the preceding
"if (ref_size <= msize) break;" guarantees ref_size > msize, so both
ref[msize] and src[msize] are in bounds.

If ref[msize] != src[msize], the candidate's match length is at most
msize and therefore cannot satisfy the strictly-greater check
(msize < ref - entry->ptr). Skip such candidates immediately instead
of scanning up to msize matching bytes only to discard the result.

The generated deltas and packfiles are bit-for-bit identical (verified
via SHA-256 of pack-objects --no-reuse-delta --threads=1 output).

Benchmarking on git.git (AMD EPYC 9575F, GCC 13.3 -O2, hyperfine
5 runs):
- pack-objects --no-reuse-delta --threads=1 (33,440 objects, v2.50.0..HEAD):
  6.137 s -> 5.294 s (-13.7%)
- pack-objects --no-reuse-delta --window=250 --depth=250 --threads=8
  (11,453 objects, v2.55.0..HEAD; smaller range to keep --window=250 fast):
  3.931 s -> 3.603 s (-8.3%, user CPU 19.404 s -> 17.451 s)

Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
 diff-delta.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/diff-delta.c b/diff-delta.c
index 7cbedeb507..08017bb703 100644
--- a/diff-delta.c
+++ b/diff-delta.c
@@ -388,6 +388,8 @@ create_delta(const struct delta_index *index,
 					ref_size = top - src;
 				if (ref_size <= msize)
 					break;
+				if (ref[msize] != src[msize])
+					continue;
 				while (ref_size-- && *src++ == *ref)
 					ref++;
 				if (msize < ref - entry->ptr) {
-- 
gitgitgadget

