Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726557;
	b=lg8fH7ogNEeTMZsaWwt9dFWyKMryGStkt+yFFGZECGnwq9W1PV7lBqjEwg8xCQMbGhBs
	 Aq51ZIfOQFKUW2vIuXISgFgdK1oKmcMqefKe2q7tulEdLm7RBI7HiyRbHSFHN/wf+NFcv
	 ulnTMPQSOs3tZWwMcd26KT3MaNkWu28j6Sq9hPEoHu0+gMZ63TDRmCUaxnlGAaKHfDplc
	 w3mkblWhL1hIXSJZmeRZ9unjuomQL9Gl9uPuKvaT9Q469+xg4MPofPGWkvndgNyalkdXB
	 FWnk8qfcT9kM1L+Gkz4pxuTq9y4PY2aB0HP1XlTqtui6ghq7PQfP+TebhIEAeyp0J+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVtOyT7d7wQSUtXfugVCdbvj8G4OKzojIekdTcZ9RWQ=;
	b=aAhn0B4wXlf2MhXTr3TVNbXZVeY6U+5qy4bKdXiBSuSFd3jWA1K+NOoSXS8OnNuFXlVf
	 717Ntc15r2OOQ5eOOB0jwOTOONj/6hv6lL6fJbm8ZhO7JKdiW35iV1q+e2A3xSdDcej4V
	 1MpBerh5rSFNAcjVrAIXVebmfeIhcbYz08yL7Iv10Jvz/2Nw7J/Um9CGSkfVdX1vxMR6U
	 X3ducox3cSYvcbes+I1aQU58Q3wQWbmdnUJXjhP4LUVP52yYbZAhScukQZiDQMoHPxo5P
	 W2x9gAUUJ/rQ+JfxYJM1YOSmHxRVI3zIwehDj/8xcjG31uBbw9tYk0NY7+PLzEZ3J0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhGy3LsW;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0365A606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 10:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0365A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhGy3LsW
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2975351a91.3
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 02:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726556; x=1797331356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVtOyT7d7wQSUtXfugVCdbvj8G4OKzojIekdTcZ9RWQ=;
        b=JhGy3LsWujV0xlffWBZolNS25pM0Go0JvBDfKA5W/7d+9FeOK+J0LnbizsbWKSIuD8
         i8ewBLEBW3WGEDPvwefE/0c9TsrNc6C9vATJWyZiVLEGANOGp8i4HsU7FJMJpRbyGXLa
         oqa0fIJT2uz6tqjKfdOH0iHG5UxJI22Z5x3N+Kw+GLzZCa31W8JaDefv/qz+ikIc8xrG
         1FTYKOT9EglCII8I0/ILOIIK6F1yHv/DvFAwK5JWpquG8GH4vrtwcd9fSGO5CzVFHwp/
         LkHkLAher4FACsDQFd50IN1VNKFNQSE15vksrVnWSdKWgrakUvZxBGwoXwLdilmm+Wy6
         UAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726556; x=1797331356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVtOyT7d7wQSUtXfugVCdbvj8G4OKzojIekdTcZ9RWQ=;
        b=bg5KIWOoENGtDFaAL1+xlKbPydN3uy1D6YBw6T/qpgL5LUc0QIJDQVZedcuBN8E3Os
         mjI5jRVKBEZ17dt1nZgVQfJn2gTbHCjSHj07upRMOyRObhVvaFYWB7Wy9T5PcqVszlJ4
         DVBYgbXSP2e3o/kmkZOAM9rXYayowR/8tBrJrgpxIm1PvsP0mMzdWS5Y+BkbPNGNbMg7
         WZUuDKCDJEDo86fxzc9Blb/2Hx8GhdHpD5gIYAi6aUJCbgVOxcc+tYZMXxw77tTp9enI
         mrVk8O5xghsFFu1NHvsakCwwOAvi9JBYRUKPnH5M7zGItrojlOSc8WzyXgaJnfjltw1V
         o07w==
X-Gm-Message-State: AB4q+uHsxpgd9i/KeXLzg90uMmnsq4Ygy0XWVc+g9vd8ulTFS/1B/Qt0
	5HyC72ZQqtKxnaI+TjLbBEMFbMp8vBWq/2HI9cDkbBmrrcedzEJsowD7s6VO2w==
X-Gm-Gg: AZFdTZdGtCSvSSicZQQ/F180hmXbs8SGumQbS1PCWY9kGW7WGezej71PknOoZWmRMHz
	5JKn+NuSJDbIZunmkSAR1JziPtxWj+jeLF0NgQ784uT0Ng+jSh41SlAAcRKnFlZD7nB9PQB8Sha
	rgifHB5Zhy/trNv/PWd2uHTdtBRFWrCbSzXdkPBlImbxvYCTbMjaQquptwRvEbRt9SeNFpDpLoL
	qdLLvYGkyDt8x+4ZLugQ/a6aMcMQrku6U93S1/mKTurW3vASBC0XnromgQ0ZI4mkDscpj5fKNpe
	1irjjZfptxD/51bPfcSCnvIWAqRX310hd6ynWZF+M7YD9zheRihmSXye5WFxtmdgqHzB8itpfGa
	+K5/k8o4om+FYJ05zgz4odn7z/VNSLZkOqmn6xsOPlHmqePd0ujArHwyEKYQ4PCmGwDjGMzZDpI
	QRDnBkN490a1RIVKCakd2R/ucreMSj+S8NdDS8VxUbeAyV46nNTudPLgze5hoCd9cF0sebpwv3a
	sxw6yLEmPWbxlxY0H+1FmDVRNa2myz3y9YnbpRIQTqwLzHU/jD/teZwmg+DaFzd8RzCPnjZAzHX
	LWrrVe31TDtj/IZlOq9tdtlEbbnQY4pLbVN1CnQ1Jnj3DsGSIQQAZ8Lbw2lHam66UsDJHvYQcxB
	Cfxlw+u+JRKa1bHhTZYh66A==
X-Received: by 2002:a17:90b:390e:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b5e064d6a5mr11252772a91.49.1796726555882;
        Tue, 08 Dec 2026 02:42:35 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd21117sm3733493a91.8.2026.12.08.02.42.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 02:42:35 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Matt Hunter <m@lfurio.us>,
	Mike Beaton <mjsbeaton@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v4] dir: ignore CRLF-empty and space-only lines in pattern files
Date: Tue,  8 Dec 2026 16:12:29 +0530
Message-ID: <20261208104229.13217-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201080040.47247-1-aniketgupta3001@gmail.com>
References: <20261106182945.1316297-1-aniketgupta3001@gmail.com> <20261129060057.74590-1-aniketgupta3001@gmail.com> <20261201080040.47247-1-aniketgupta3001@gmail.com>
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

While reading a pattern file like .gitignore, we skip empty lines.
However, a two byte "\r\n" line in a file with CRLF line endings, or a
line that holds only spaces, does not look empty yet when we check for
that. The '\r' and the trailing spaces are only removed afterwards,
which leaves an empty string that we then pass to add_pattern() as a
pattern of zero length.

A pattern like this matches a path argument that ends in a slash since
its basename is empty. Thus, "git check-ignore foo/" reports an
untracked foo/ as ignored and, with "-v", names that line as the reason,
while "git check-ignore foo" does not.

In a cone-mode sparse-checkout file, such a line makes git warn
"unrecognized pattern: ''" and "disabling cone pattern matching". The
sparse index then has to be expanded to a full index, which is slow.

"git status" and "git add" are not affected by this because the
directory walk checks a directory before it appends the trailing slash.

We can skip the line when it is empty after the '\r' and the trailing
spaces get removed. This matches gitignore(5), where trailing spaces are
ignored unless they are quoted with backslash, so a file name made of
spaces can still be matched by quoting the spaces. Let's also mention in
gitignore(5) that a line of only spaces matches no files, like a blank
line.

Reported-by: Mike Beaton <mjsbeaton@gmail.com>
Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
Changes in v4:

 - Start the log message with a plain description of the problem and
   what it breaks, including what cone-mode sparse-checkout does
   (Patrick).
 - Mention in gitignore(5) that a line which consists of spaces only
   matches no files (Patrick).

The code and the test are unchanged from v3.

 Documentation/gitignore.adoc | 4 ++--
 dir.c                        | 3 ++-
 t/t0008-ignores.sh           | 7 +++++++
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/gitignore.adoc b/Documentation/gitignore.adoc
index 7979e50f18..7b5f2ec38a 100644
--- a/Documentation/gitignore.adoc
+++ b/Documentation/gitignore.adoc
@@ -69,8 +69,8 @@ use patterns from the sources specified above.
 PATTERN FORMAT
 --------------
 
- - A blank line matches no files, so it can serve as a separator
-   for readability.
+ - A blank line or a line that consists of spaces only matches no
+   files, so it can serve as a separator for readability.
 
  - A line starting with # serves as a comment.
    Put a backslash ("`\`") in front of the first hash for patterns
diff --git a/dir.c b/dir.c
index d896e7be4b..5a8a28afef 100644
--- a/dir.c
+++ b/dir.c
@@ -1249,7 +1249,8 @@ int add_patterns_from_buffer(char *buf, size_t size,
 			if (entry != buf + i && entry[0] != '#') {
 				buf[i - (i && buf[i-1] == '\r')] = 0;
 				trim_trailing_spaces(entry);
-				add_pattern(entry, base, baselen, pl, lineno);
+				if (*entry)
+					add_pattern(entry, base, baselen, pl, lineno);
 			}
 			lineno++;
 			entry = buf + i + 1;
diff --git a/t/t0008-ignores.sh b/t/t0008-ignores.sh
index ed95faf327..9884f67650 100755
--- a/t/t0008-ignores.sh
+++ b/t/t0008-ignores.sh
@@ -875,6 +875,13 @@ EOF
 	test_must_be_empty err
 '
 
+test_expect_success 'trailing-slash directory is not ignored by CRLF-empty or space-only lines' '
+	printf "\r\n   \n   \r\n" >empty-lines &&
+	test_expect_code 1 git -c core.excludesfile=empty-lines \
+		check-ignore dir/ >actual &&
+	test_must_be_empty actual
+'
+
 test_expect_success !MINGW 'quoting allows trailing whitespace' '
 	rm -rf whitespace &&
 	mkdir whitespace &&

Range-diff against v3:
1:  ae00026399 ! 1:  0e9229f037 dir: ignore CRLF-empty and space-only lines in pattern files
    @@ Metadata
      ## Commit message ##
         dir: ignore CRLF-empty and space-only lines in pattern files
     
    -    add_patterns_from_buffer() skips an empty line which starts right at the
    -    '\n', before it strips the '\r' or any trailing spaces. A two byte
    -    "\r\n" line in a CRLF file, or a line that holds only spaces (with or
    -    without the '\r') is not empty at that point. Stripping the '\r' and
    -    calling trim_trailing_spaces() reduces it to an empty string, which is
    -    then passed to add_pattern().
    -
    -    parse_path_pattern() turns that empty string into a 0 length pattern
    -    with PATTERN_FLAG_NODIR. The directory walk checks a directory before it
    -    appends the trailing slash. Thus, status and a plain add are not
    -    affected. A path argument that ends in a slash is a different scenario.
    -    For eg, with "git check-ignore foo/", the basename is empty and
    -    match_basename() matches the 0 length pattern and "check-ignore -v"
    -    names that line as the reason foo/ is ignored.
    -
    -    Cone-mode sparse-checkout is affected as well. For such a line,
    -    add_pattern_to_hashsets() sees a pattern shorter than 2 characters,
    -    warns "unrecognized pattern: ''" and disables cone pattern matching.
    -
    -    Skip calling add_pattern() when the trimmed line is empty. This follows
    -    gitignore(5) which says that trailing spaces are ignored unless quoted
    -    with backslash. A file name made of spaces can still be matched by
    -    quoting the spaces.
    +    While reading a pattern file like .gitignore, we skip empty lines.
    +    However, a two byte "\r\n" line in a file with CRLF line endings, or a
    +    line that holds only spaces, does not look empty yet when we check for
    +    that. The '\r' and the trailing spaces are only removed afterwards,
    +    which leaves an empty string that we then pass to add_pattern() as a
    +    pattern of zero length.
    +
    +    A pattern like this matches a path argument that ends in a slash since
    +    its basename is empty. Thus, "git check-ignore foo/" reports an
    +    untracked foo/ as ignored and, with "-v", names that line as the reason,
    +    while "git check-ignore foo" does not.
    +
    +    In a cone-mode sparse-checkout file, such a line makes git warn
    +    "unrecognized pattern: ''" and "disabling cone pattern matching". The
    +    sparse index then has to be expanded to a full index, which is slow.
    +
    +    "git status" and "git add" are not affected by this because the
    +    directory walk checks a directory before it appends the trailing slash.
    +
    +    We can skip the line when it is empty after the '\r' and the trailing
    +    spaces get removed. This matches gitignore(5), where trailing spaces are
    +    ignored unless they are quoted with backslash, so a file name made of
    +    spaces can still be matched by quoting the spaces. Let's also mention in
    +    gitignore(5) that a line of only spaces matches no files, like a blank
    +    line.
     
         Reported-by: Mike Beaton <mjsbeaton@gmail.com>
         Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
     
    + ## Documentation/gitignore.adoc ##
    +@@ Documentation/gitignore.adoc: use patterns from the sources specified above.
    + PATTERN FORMAT
    + --------------
    + 
    +- - A blank line matches no files, so it can serve as a separator
    +-   for readability.
    ++ - A blank line or a line that consists of spaces only matches no
    ++   files, so it can serve as a separator for readability.
    + 
    +  - A line starting with # serves as a comment.
    +    Put a backslash ("`\`") in front of the first hash for patterns
    +
      ## dir.c ##
     @@ dir.c: int add_patterns_from_buffer(char *buf, size_t size,
      			if (entry != buf + i && entry[0] != '#') {

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.54.0 (Apple Git-157)

