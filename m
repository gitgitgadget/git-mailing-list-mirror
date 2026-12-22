Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904990;
	b=1Q0lCkANKM1JfC7DIfLlBntmhYr+WAmtBskPzy3WxIVM1MmUVs7nymiSF8AN95p1asZQ
	 RuLAR7hjWwaJInr6Nj8KpzFjv2Rf7QEMxeMyBeq7AVX7JWgfQfe8X7V8LCy7mWHcQdwEw
	 krihBz038mrUZQoQnWi4YVojyhw0aLPGCpVbhnr6kv03D6MJMPxeKsn4ru0GTGztyAEbq
	 vauSfqwI1LCA0iNmeLvpaICLesV1DdJqHUEOg6ZuYDgoXKl9E3hD2PsxgCCW0w9yTutA1
	 qkhBl9DW9Is6xODTnVb2Q/QdGLczbRVz5xB17yHlYEe6v3if0N5Zc0QDyeI4gZ+b6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=P+156UJzGFUX2CiQVKiL4XqG+jdPpEATdJKA2GOzUnY=;
	b=Jl2BL8KLm8ivHb5VTcCti2agz1pB4b9JhX6F97TtG0I+K1gZ5xY4p3G8wwbCLyXKKiTa
	 pHaCP6mNmNh7vUX+jLu3gcmpxbOHlSAhABBGebNynVxJbJ9gBI2QUxkzParXRND8JKoQV
	 qogbmE/5TODhWKqd/EBSzueAPLIh5nzTRzuLr5WUzfG71olxgl0CHAlf/XDgjVqopC37j
	 4RLcjmxlqGnDDcORQUCcVKQjLs1S0S5/tPA/ut15w6LgnHsaOm/dyEiog6GAtC3p0UlKk
	 oemI6dC745qtr1JKCrgGlJPzMhvrWO1+OldTyReIHS0fJqadoZIkh/NBqWUkdoS3Qcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgZNJBT0;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF1A606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 02:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgZNJBT0
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48ed188ee81so160079fac.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904988; x=1798509788; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P+156UJzGFUX2CiQVKiL4XqG+jdPpEATdJKA2GOzUnY=;
        b=IgZNJBT0lRhyxTTcjKnAlKnMmPy+it8z3wOfJGWIUnoQKR83up20u5XcN3+2KItIHA
         GX8OcwZsjEJC4uXPiyRhxlkxc8q0VVRriM0wh3D8ZGTOuUca9locBu6Hl3sTa5nCClR3
         ROUF3R/ZekVNxb+v0ZoRt8pZhFo+cNx8OnMObesrVzRzd7abaNva3dU/iYF41FMt2n2Y
         Tc5XkJfuY8osa0Pn985DgHnOoKOffneHUs+QvInVOHVpt3goTcHdJnA5WPEIU/3RJe4T
         dR6h1U0s4HtnlEEPPBi62LnbMXCZ5GEQ2Dq5+t5kpZUc4I9vAhANvTtOmcRaAzKRPVRz
         UPxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904988; x=1798509788;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P+156UJzGFUX2CiQVKiL4XqG+jdPpEATdJKA2GOzUnY=;
        b=ClQ6QVZKfepulx0J5zh02gQzui09q02NYVVSmgARtZy82w57VTaUWw+s0iLU8yqsEI
         uWpxFXzTOWpUZNyIItosO9KhyxsNGxWGW1O6ZPlBUt+Og2uXdTKHxbDPa0UfdO5REl9y
         94wFZq5u0UHA15kVUI60+x6zNc5dxdqC732SyPaMp+bwwlyywQWt+oTdP95/IABjfTD+
         jSxoSB9543ILuSdmpHStcEnDl8/dU2g4azbtMjeJwdVmghjCfYlQ6XBrZNdlVjtX092P
         7MX1915F4ceXTZg3SQgCJc2Ll812pPLHu0NXJGaluUP6SVqn+h6Jbx70HQ4B/vNRcYu3
         +BnA==
X-Gm-Message-State: AB4q+uENL7hIdYWCifBA0L3JOa4C8sb2LL/DVXkTdDoBbeG0SPbxqW1T
	hmI8F6Z0lox5QIzeaW4uHWIlvZ5UHu58mjdB0/0Qxtt3UaLnWzScxIWTGFzzwg==
X-Gm-Gg: AZFdTZej03hgXRVLR6PbprDdFLcK2/ILtFKBNj0Z9uJxFdTd8GPB5kNRO08hqr/Yl/q
	+y51SfqNPnnqAGdhd9r641Rw75N8i0BrPJNeorweQDBWTZnlUZpXtkAeTwiMFPuWn3FIz+Mwd7b
	Qgly/beAdL/y6xRqAS6M37pRQ633Xc4F9m18Fto3hZjlM30D9KrBP8D9ydOCjjJH/kzlk7Gy4qX
	Ng8UZDVzFDfucLs3dKUE6yXXExoCoE4fc2CfBak8dAyqbvILoDetE8Cf5zx4nIldlxmktZYvYlR
	6VySSyRNaoZmW0mfNvD1KyfrLTZr+p0Sq3nXVLtIlERZ73tadKqb72Ky13/iaHHx9R593gNnfl8
	s4ZXntbZCPBQBMoAEEOQoBR+spUry1zH0NTLx4NSzo+1tGp71SNrHcZX5N6KKf2Lhjv8FRTctUb
	9kHgR/pFf73HCF9y/JAkQkMQ1AKgPH4wG2AUTsm/zFYF/pXnRM8NxULepcqUuGWX8ZBPJp9pOCP
	y4fxEoR6WbcjjyhRFrEGSx0HISBo3JxJL58/htwDhCIKF3quVcMvYEBvBVmlys41F7pt24LLoZj
	wgX7DGYTDZfD3vaU3iPa9hClYRmQWo5LJJaSfSIHgby739kpb886sw==
X-Received: by 2002:a05:6871:e710:b0:514:dcd0:162f with SMTP id 586e51a60fabf-51a766409b9mr517634fac.22.1797904988421;
        Mon, 21 Dec 2026 18:03:08 -0800 (PST)
Received: from [127.0.0.1] ([52.173.164.16])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm7954091fac.9.2026.12.21.18.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:03:07 -0800 (PST)
Message-Id: <pull.2389.git.1797904985664.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 02:03:05 +0000
Subject: [PATCH] grep: use memchr() to find the end of a line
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

Before matching a line against a pattern, grep_source_1() calls
end_of_line() to find the next newline or the end of the buffer.
For a simple pattern, look_ahead() can skip straight to the next
line that might match.

With -v, we want the lines that look_ahead() would skip, so we
disable lookahead. To count non-matching lines, "git grep -v -c"
therefore calls end_of_line() for every line. Its byte-by-byte
loop scans the entire input.

Use memchr() so libc can search several bytes at once. As before,
leave the newline for the caller to consume. If the last line has
no newline, return the end of the buffer with no bytes left.

On git.git at 2b8f67cf0, I ran:

  LC_ALL=C git grep --threads=1 -c -v zznomatchzz

Median wall times over 16 interleaved runs per build (GCC 15.2
-O2, without PCRE2, pinned to one CPU):

  CPU              before      after    change
  EPYC 9554P    143.18 ms  131.97 ms     -7.8%
  EPYC 9575F    111.44 ms  106.29 ms     -4.6%

For comparison, "git grep --threads=1 -c xmalloc" showed little
change on either machine.

Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
    grep: use memchr() to find the end of a line

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2389%2Fdaniellockyer%2Fperf%2Fgrep-memchr-newline-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2389/daniellockyer/perf/grep-memchr-newline-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2389

 grep.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/grep.c b/grep.c
index f9a26e30b6..300b72ba91 100644
--- a/grep.c
+++ b/grep.c
@@ -869,12 +869,13 @@ void free_grep_patterns(struct grep_opt *opt)
 static const char *end_of_line(const char *cp, unsigned long *left)
 {
 	unsigned long l = *left;
-	while (l && *cp != '\n') {
-		l--;
-		cp++;
+	const char *nl = memchr(cp, '\n', l);
+	if (nl) {
+		*left = l - (nl - cp);
+		return nl;
 	}
-	*left = l;
-	return cp;
+	*left = 0;
+	return cp + l;
 }
 
 static int word_char(char ch)

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
