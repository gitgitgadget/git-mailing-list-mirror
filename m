Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675101;
	b=MGggAjN3MYTxpDJpyIkdvgx8TnfDjwND+2vu5ggbbULV5XuTmO+3Aktryf7Qw+R5DKYi
	 Ccp+lBmoqxrsoVNUqsn9nYERak+XjLMn2JmaNOzOCOIHD8+k6IdRsSu7y2+WNttIk+nG7
	 g9tIOrHBgul2YMrdDJISsd2nBBz68Czr6E9F/hLm+EDiHrki+eCHPsF72Ls4bQ0NsCB2G
	 EIIF+64is8RMcOPGRaI6BBQDu6A3IaAhLyRAMXGLhrBhC7IAMDdYIF7ppGPu7IfJaSbI7
	 eCjRj83smYTL2mD4d2nTmx509NxPytOQ+bIBVfZoG2wu+1XuNXvXAk+TqNKTgQotrtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=gkpOOMPrjKJPlxi4SBxnyMrAVL3zjuBLP/7jmqN934U=;
	b=fVLYPNJaltWZ2uiIEj4gaw9hWHfO8uuqtYmEfkBo47oidCg/h2GLL2LN5lA6RNppG8tJ
	 etPkXlIaIlBWGgEkATLXcl4txNRFB4SgculDZX3DXDAFpZIBssemU6r9fJNYhZyuLGsYI
	 NUYQ9DHkzbLfdqumrfdgAYpUvTM+e5btlCj0AO1K8qco7Us6HtlB1ceCIWjUbJHCLO7Ns
	 Lj/zlwNjXcMbqWH3hbvogo0652dmtp2J7/tg/plTEbXednlpyUMgPRAQ6b3RR38nprP4x
	 LEnSMfuepMCjgfytG5ihmrA7p418TZ8pH81Md+nxY3Tp9z4CicGvRezQBfvauV1ZL0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jOom/lEa";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03E3606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 10:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOom/lEa
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5602618c178so29506781cf.1
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 02:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675099; x=1798279899; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gkpOOMPrjKJPlxi4SBxnyMrAVL3zjuBLP/7jmqN934U=;
        b=jOom/lEancvjAaNXH8WkwgkJTZbKmWcX7wxfmBLq0m3c+xyA5pFL+3mWOp9WxjDZaH
         uMAAtmbtwKBPX9vh4uCXWSQIFWMJHJwQxAUk4Z7rwCBJ0L1fUp71sTo0uAdSAowB9GoV
         P+5aGZ7gl4jU6U2pTg/gAavlgj1t7erUyWwotPZDszlq12mGmVuTHPBM5IJcOAxO2x9g
         s+oCSNNKraaAkfKxvrO3gbzlXCJLlbGoiAwY5hiVvmhi+c4F1QWWhq3FhEW04hb3oOHb
         45gWFgIGBPBoPEbmuM0tJOs864NEIJCxkA9D3DIVBs4OGYLEbXfP9xO6r+LgU30OIDsF
         JQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675099; x=1798279899;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gkpOOMPrjKJPlxi4SBxnyMrAVL3zjuBLP/7jmqN934U=;
        b=pEjiEB/cf4iSJ6P0GArNF6x9KDv4WhMxrI6JxN/qlueWYp9OxLfhYgRgrtQGkoNTeY
         E7Sb/I4gxKlICwNDC41oZmMvXQ700sMIPe+rQyXHOqaUe6mtnApt8uDZ7eCzLU/7HgEk
         mg/1E25QWfvesKzlXqiAwAjHLbdFq5R5YYXF6Vcr9JpIOmzLqsUBy/Mv4l1dPx3/+q9y
         C6NIgcX+cSrsqGE3lo+QB5InUgeUcgJiD5ZCJNSpVM/d6uN4A2oKiM4+Ihb29WY65n4L
         ZX22xjbd+0FTZUGtl/bOWaYkB0S/Tio8busW0eL31tkraPcPWoy38Lv2Xjk52LSrS+8z
         6mmw==
X-Gm-Message-State: AB4q+uG0UVIuR6MDuOOmuOQtJ+Vw8PLVwIhMN6JxgimMrvx4S8XGBIPc
	YKvA+6cbDvQb7MtNd8X2Kn2sqfQIBQcNNHYoYIb27xVqo/G56HzmIUUnb4spyA==
X-Gm-Gg: AZFdTZf4LdnbQbqlL/orHLZXgME6las7nQgsdxYl0JPWIFo+nXMwgvrq5QZP1MsG0Ss
	hTzz1Yv15/tBXb53XD1D5maps+1g19IU92w0fFn8xCCk12DUp2Ee0RofCDnz01ItR2+8PAI6Gk4
	6+2V2sOjw8fbo2Q1hyAFSSoPfLtcpx2yBtiYFH7I3rBCi5nkRzmNi5Sj5UR9QjZ+tRnIfvNOB/G
	HqkaMFA91W9aKOyrJrWQ3Pj2Cr37CxQjXIBqLrrwA3BbzF472eZ09nMgattBrhtyDiMei1PUkkl
	zOOxJQgKQdZHX8FkJN1VzaaDL547bteDWGFZflWWRfv52TwiG+yAiYjWMGofeumHyexNPaTK0tF
	IbD4DAki7x97r8M4JcqmhVHTL/3mHlHmWv49kjiRcaJF8AvmzC6tGlzS1a/nteobBkI+vfly9XP
	P0Nh9I27uZQBWo+Yps/KSZulg1X3TCfaT8IzMV7U8ouojEfHTrsxfUR8JjPW3CHMaN34+/D5A1Q
	IYPFLIdhB8D/36XiY8IA1aq6qRbad40eW9rrD6wIw3Zbr4V2WBZaNaeHyF1Khr/OCmarqLxZF4Y
	ilOL+EpBLxow7wPLvOMDs9MJqxr1oDIjO5lubJGhRBZh+/qlsVIC
X-Received: by 2002:ac8:5987:0:b0:55f:6777:8814 with SMTP id d75a77b69052e-5606a48419bmr21889711cf.11.1797675099483;
        Sat, 19 Dec 2026 02:11:39 -0800 (PST)
Received: from [127.0.0.1] ([20.81.183.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef227cdsm9125156d6.16.2026.12.19.02.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:11:39 -0800 (PST)
Message-Id: <pull.2377.git.1797675098571.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 19 Dec 2026 10:11:38 +0000
Subject: [PATCH] grep: avoid hanging on trailing whitespace with -W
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

When showing function context, grep peeks past empty lines to see
whether they belong to the current function. If the last line contains
only whitespace and has no terminating newline, this can hang:

    printf 'match\n ' >sample
    git grep --no-index -W match -- sample

In this case end_of_line() has already reached the end of the buffer
and left zero bytes to scan. The peek loop still advances past the
presumed newline. Each subsequent call to end_of_line() returns its
input pointer, so is_empty_line() keeps seeing an empty line and the
loop keeps advancing beyond the buffer.

The loop also fails to decrement peek_left when stepping over a
newline. With a blank line before the unterminated whitespace, this
can make the scan include the terminating NUL and show the trailing
lines as function context.

Stop at the end of the buffer and account for each newline we skip,
just as the main loop does. Test both cases.

Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
    grep: avoid hanging on trailing whitespace with -W

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2377%2Fdaniellockyer%2Ffix%2Fgrep-function-context-eof-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2377/daniellockyer/fix/grep-function-context-eof-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2377

 grep.c          |  7 ++++++-
 t/t7810-grep.sh | 11 +++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/grep.c b/grep.c
index f9a26e30b6..a272cce30f 100644
--- a/grep.c
+++ b/grep.c
@@ -1747,7 +1747,12 @@ static int grep_source_1(struct grep_opt *opt, struct grep_source *gs, int colle
 			 */
 			peek_bol = bol;
 			while (is_empty_line(peek_bol, peek_eol)) {
-				peek_bol = peek_eol + 1;
+				peek_bol = peek_eol;
+				if (!peek_left)
+					break;
+				/* Consume the newline left by end_of_line(). */
+				peek_bol++;
+				peek_left--;
 				peek_eol = end_of_line(peek_bol, &peek_left);
 			}
 
diff --git a/t/t7810-grep.sh b/t/t7810-grep.sh
index d323927e54..de9a0d69c0 100755
--- a/t/t7810-grep.sh
+++ b/t/t7810-grep.sh
@@ -1093,6 +1093,17 @@ test_expect_success 'grep -W shows no trailing empty lines' '
 	test_cmp expected actual
 '
 
+test_expect_success 'grep -W skips trailing whitespace without a final newline' '
+	test_when_finished "rm -f trailing" &&
+	echo match >expect &&
+	printf "match\n " >trailing &&
+	git grep --no-index -h -W match -- trailing >actual &&
+	test_cmp expect actual &&
+	printf "match\n\n " >trailing &&
+	git grep --no-index -h -W match -- trailing >actual &&
+	test_cmp expect actual
+'
+
 test_expect_success 'grep -W with userdiff' '
 	test_when_finished "rm -f .gitattributes" &&
 	git config diff.custom.xfuncname "^function .*$" &&

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
