Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316647;
	b=rXWIYEPAQScrbjMKK9QaNOigbA3YKhFyzAT/UM94/LGhJDVpVjglYMvoqLDmBfUxXspB
	 r8oFXyKW3l/3I596evrI1248QwU3T3SWQlAnojxvDXtIqOnEKmn9bZjpMthf51eQH8zVw
	 i4EFFPJ1m6ugG43n4vGv5VJIoHej1xCyU1E2rOy50Jp8+OO6hoNIlspNTk91DsY/Xzr77
	 m7Z09XXEZ7m0CxsoF0UDcG1vNn6tgUN3gF5nCw+FLITw8xuf06nXH1CO1+Dfumj4mSYx5
	 s1bIajGz05YFWrRFQ9bVDmvZPguQrDIopAzuwptb9DTbrNARUdDemjkIPZGYVLeroxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316647;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=YksRS/pwXSO5INbnoAlEdEmGRuoZ6SNxdUa+pBinCc8=;
	b=lrx1AEgqD+kW5PufrSl/f1IW1bnj4D5jCWxyHwKTRG56dN12j0FCxJ8IYPY9q8UPxwkg
	 fD6sz660UBwxe6uWB02vN2DVSwcNpq2yXrZYuIIQeFm6R2VF1qNvCuktMLt6hp/1REei1
	 9pJwJfl0UbLFgLtUgcfEUrdww5WhTVH+Ih8lK/5bz8VI34iJE/++65QUx7F3mNfTLCIYr
	 F1ZakbRbDRnMAVYziLg5Nae06Vlh7vucU1nrAZsNHe5PLz2QjeHVJH6+uGvV5dKdnhf/T
	 8YsjHKtrwlR4c+X/NGU2NmT9GGpx6CNsFQVZMZAYFJSsu8m5u8Sf9WSUka2A0SXWghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b="ME/Z3Ld8";
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FC5606A31F
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 20:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ME/Z3Ld8
DKIM2-Signature:  i=1; m=1; t=1798316637;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:UQDM+y2nUF6aJoeUBvrBebtiq/WV
   M3VGqqSMHKUeaNr3k9tb3TFVgLGQ9qnKltNkbBq/uPSSFjIq7fjM4O2Kydtq/u9aZbBe31XHAnr
   N+lmhaIKeut0JOpbis7BKCTvCsI2ibIipIwRJjuP4oqB49J/48Kv6RuRBxcayFk8k0dFyJfXGDh
   +DTdZeHDrqWIhX2C1G1FQHjJ82UIulIhgpnIY3nX4uALz6mzoA94JWFdupDmGCVGNExYc8Mh1mJ
   O2Dub4znaJVDEswUeOwWwDvynQncHlWCqKA3xWUDk50qVecliqCNSSnBjYHCTXo5lRU4sqkdyzB
   izGQoddEEvWkrg==;
Message-Instance:  m=1;
 h=sha256:
   t9j5d+N7yDuN/sMJCXNdKQlBrKwWwTtk65aL2FQeDHs=:
   drDx7EKs7m1yZ9N/5KMwbw60yTFeUwtu46heFQsWfRY=,
  sha512:
   z1EaiEZ4b9zHLUn34LpG4vuIsmNdR/bgE3yn4RdVW13s9uE+u3dY4W/P7XaLUHydPeUV/vOi2wqD8h/n87G/Gw==:
   9qvBHB8082qCuzzZA8fnevhJggB703U3zIdqYlpDE4eqoe8KXgKHfKShtU9NYZ/EwYtTtQVPdB5hf5fAcSmeSw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798316632; x=1798921432; i=l.s.r@web.de;
	bh=YksRS/pwXSO5INbnoAlEdEmGRuoZ6SNxdUa+pBinCc8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Cc:
	 Subject:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ME/Z3Ld8U3jgwEOSeyBy86p0Qhf/K2j/Zaeiyjmb7umnuqCc7tMrhigUzms3VpQ2
	 vJn2odJecvhmPQ5PFrHKIIFn/qgPxQAiFQpoTxznAdvz1ua/aZhCy9A2au3JVmEVz
	 wfdZQnwrWeVlcP4ew5sYSYZXXY7AYjrKZZuiBqALeRhgC8B94TXQCw0nA8grSI1Zx
	 E1C+r+DJiBqq3CjDS32xwfmi3DUv5rAPbsb14kbVw/i9m9lo6IP9cGlPz/6xK6ED8
	 zGtYF56rtxaLi52Xf5165HPEqC+8Bniku4UuOqkTq4k9SMP18MT+U5RPxWFu5viRI
	 ELtt+PGK2vTMaIw1Tw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MlL9z-1yBdw52xzB-00kXHs; Sat, 26
 Dec 2026 21:23:52 +0100
Message-ID: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de>
Date: Sat, 26 Dec 2026 21:23:52 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Git List <git@vger.kernel.org>
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
Cc: Jeff King <peff@peff.net>,
 Johannes Schindelin <johannes.schindelin@gmx.de>,
 Olly Betts <olly@survex.com>
Subject: [PATCH] grep: fix matching of ^$ at end of file
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:qbYP/M57OEupv2nY4jwFPQws/BZM18oQ5gshF+Q397DzaNPOU/4
 DQjJkYI9/fH/BJYRz+V3oxv23T+x1d2JM6TjmrOxa8PPkN2aIVBRD5rhk1saPaz6ZTiU6nz
 Z/j5tGqlpwBKBsHOLgdEDbess0GUWtztbaHL8I7jPTC2DmmMK3gp9D6lFq8wLWwQiibfkEw
 fWEN1YIIHwq2Cql6M7B2Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:yuBAM545ObE=;EVt2IQKW27ZFWTzWKoD+X9q8Rr/
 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
 uhAuXns66OMHWx6L1yudC/NR

grep_source_1() finds matches in two ways: It splits the buffer into
lines and passes them individually to match_line(), and it passes the
whole buffer including any newline characters to look_ahead().  Both
use the same compiled regular expressions.  To get the same results,
regcomp(3) is handed the flag REG_NEWLINE and pcre2_compile() the flag
PCRE2_MULTILINE.

A corner case differs, though: If the buffer ends with a newline
character, then

  - look_ahead() lets $ match both before that newline and before the
    end of the buffer,
  - match_line() lets $ only match before that newline, because it
    doesn't get to see the end of the buffer,
  - look_ahead() lets ^ match after that newline with regexec(3),
    but not with PCRE2 (that would require PCRE2_ALT_CIRCUMFLEX),
  - match_line() does not get to see that newline, so it doesn't
    let ^ match after it.

This causes look_ahead() with regexec(3) to let ^$ match an imaginary
line following the newline at the end of the last actual line;
look_ahead() with PCRE2 and match_line() in general only let it match
actual empty lines.

Fix that inconsistency by disregarding a trailing newline unless it is
the only character of the last line -- we don't want to change the line
count.

An empty line at the end of the buffer is handled consistently already
because it matches the same regular expression that would find the
imaginary one, but once it's processed there's no data left and
grep_source_1() ends the search loop.

Reported-by: Olly Betts <olly@survex.com>
Initial-patch-by: Jeff King <peff@peff.net>
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>
Signed-off-by: Ren=C3=A9 Scharfe <l.s.r@web.de>
=2D--
Initial discussion and patches:
https://lore.kernel.org/git/20250113062601.GD767856@coredump.intra.peff.ne=
t/
https://github.com/git-for-windows/git/commit/b7a9905f756b42aa4d2bafc07c48=
9fa69e4fffca

 grep.c          |  2 ++
 t/t7810-grep.sh | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/grep.c b/grep.c
index f9a26e30b69..56b419c80e0 100644
=2D-- a/grep.c
+++ b/grep.c
@@ -1649,6 +1649,8 @@ static int grep_source_1(struct grep_opt *opt, struc=
t grep_source *gs, int colle
=20
 	bol =3D gs->buf;
 	left =3D gs->size;
+	if (left > 1 && bol[left - 1] =3D=3D '\n' && bol[left - 2] !=3D '\n')
+		left--;
 	while (left) {
 		const char *eol;
 		int hit;
diff --git a/t/t7810-grep.sh b/t/t7810-grep.sh
index d323927e54b..465efd5aabe 100755
=2D-- a/t/t7810-grep.sh
+++ b/t/t7810-grep.sh
@@ -1993,4 +1993,22 @@ test_expect_success 'grep of revision in partial cl=
one batches prefetch and hono
 	test_line_count =3D 0 missing
 '
=20
+test_expect_success 'grep finds empty lines' '
+	git grep -c "^$" hello.c hello.ps1 >actual &&
+	cat <<-\EOF >expect &&
+	hello.c:2
+	hello.ps1:2
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success PCRE 'grep -P finds empty lines' '
+	git grep -c -P "^$" hello.c hello.ps1 >actual &&
+	cat <<-\EOF >expect &&
+	hello.c:2
+	hello.ps1:2
+	EOF
+	test_cmp expect actual
+'
+
 test_done
=2D-=20
2.98.0
