Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584434;
	b=vsvmi1MBi8+XGVzaEtOZa81Mq4q8b0T2lX1vDVs5rcVKhM/xTEfwy8iDTS4Izk8Lrowk
	 nGDU+8/QUg/S+d8Vb768AM4m2TMhyWomqBOa2WLEva+LgrbF+IoFqtPcvvnADHxqRmDHv
	 cv5t9sZdTOnrTu0AQMjxtoUTvr6GCqCfLwGnu/WeDD0vSgxYD4gceYW32KVjQi0wiodUo
	 UILYbQRqMnnG6HnO9TvaoL0O0sjXNC/XunRKyWiWLfuM+xYbYtVbt/Whog1sefZiRirwT
	 K0XIwSX6nbY3/H33ScDBNHcP1VEVwFDAVs6ghThZ73lT3vsZdvatMBSw5jL9j9nHWHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584434;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=TQ7H6h6bjLMhodH1NKh+ZqC4hvVYuqByIq+8+WHbAqk=;
	b=Z6h4WEgHHlXlySqxP+ZDbEdDnTNknOZ09PQt4K1zd/oy3vfw9PbfEoIGOIKD1OgNcaFb
	 QtgXfXLm6kuYCs62mVO3kRNlzaBCfWyjEQySKW4AS4fxa/Gu0SJ99wyJAPBb9yeUnFlTx
	 XmDxwNwrbosj1hg+NW6lIS7C027dO8PgSLph2CtdDhQrKThTyZ6OU0g1nBQJuYeeYgl0W
	 gjMn/QJ4kNQdXOtp7HAGWtthBYWTm50wqeOsimB+Fk2GGHad29qloVXnN0lkY7FbCIMSQ
	 itW+q11GYppJoLJfcQDQLvfWXuJvfgLWmvMo9J7vrnYaNamRDbKbSU9UT5p9NHbzJ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=RAEJbQ0m;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97A6606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 22:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=RAEJbQ0m
DKIM2-Signature:  i=1; m=1; t=1798584425;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:Ed2W9AEYk7SsyGur/tj0ku7vGXRq
   rwPizHJWTAkDuLQSIfcS6RoyA9rrFPbCvgy8w/2xWoz2PCWpIS5z3eV7VnwhFifx1jTaN8xlPAF
   HMNUd5umt0s+pxacWPaQlzkIh4wn9UCY/y3aNN1Jp0cD+buhnKQd1kXLfQdXLMEDxJO0QitOMp4
   GtHAfDRDuAL5EmhC5mGpY1KjTWhEY0BKW9waUVSGuaH3UrSl2qmJ6AosXVD4cRgLlQJ9SrQa5yc
   kX27X0nHk8zBOIZVPNChqaZ3eXpo/J/W0cDN64GSMHYZXnkWOZn3i8IaPi5uX77G6wUgJ68zAeB
   VtVXqpVwiFjuGg==;
Message-Instance:  m=1;
 h=sha256:
   Nv5wdLhbx5OV2P23tcqepO0PXQwQoNGYOGVmTJkN0og=:
   zvi9agjW7ozUjLF0i1MCXdROLbTGmhGRgwVJJ3h2NJI=,
  sha512:
   Ip8ie5qnXg27nUkOIimRkPSMOcwCQciRasf3J+LOXXMsVsdgwdEVuBKJ0zYcDA9CZwxMXxHqOLr/5liTzCy3UQ==:
   o5OmTQyHPNycbO79xJjUsG4M1xrT1EVhSG1eusgQHlaXfWa1GA+GsNaOSsYp2ecEdtpWB8xd4pMYDK3ywIzhkQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798584421; x=1799189221; i=l.s.r@web.de;
	bh=TQ7H6h6bjLMhodH1NKh+ZqC4hvVYuqByIq+8+WHbAqk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=RAEJbQ0mxFF34hSYd/K1JhLVd6JdYctpRvAf/FN6gg8lkngFT884j589I3k3Gffu
	 UeLqTnRkhnaqBzZFJ0DU1WF+GY0B9/cKO8BDxdvW51ju3NkCcLkgGKeGx/qeisvQf
	 YVuS5g+wJFxzCQVHotgk8zG5v3XAGf2UqCE6L13ifxen2X/EYs9w7vPltd3h7Sv/1
	 MkCVkG+TrbzBb9I5kjc6isaFrzJCBH8XRbGfmn+boB7mPo2AXyvLG6D+gBvzy2B2I
	 VdhLQeTv1xSzJo0GcKa9Arc9vGU8aJbEPQ7K7mfjClebnhclkrSf0OwoIWVbwqwCc
	 VRHymMFXrAIqVPhskw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MPKFD-1xxIXx0hqP-00J00g; Tue, 29
 Dec 2026 23:47:00 +0100
Message-ID: <3528117f-614e-4f94-a8c7-55da93448d48@web.de>
Date: Tue, 29 Dec 2026 23:46:59 +0100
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
Subject: [PATCH v2] grep: fix matching of ^$ at end of file
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
To: Git List <git@vger.kernel.org>
Cc: Jeff King <peff@peff.net>,
 Johannes Schindelin <johannes.schindelin@gmx.de>,
 Olly Betts <olly@survex.com>, Junio C Hamano <gitster@pobox.com>
References: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de>
Content-Language: en-US
In-Reply-To: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gewwqbzXdRzucrS5tGPlfL/olMYu5gobq9/wwEsO1xTBpRF0Hty
 N895m42LKvLtBuyQk/pslGM5qIW4AS58HoAZRo5dAAqFalakoWJtZGsI+rUZcRijXN9GLbA
 hC+YLUCvZ6wgzQfQg8gDu7H2c6uOTqz/SFeSsw23+tMH6pE2v4GQTFh2SKuLLTf0gzO7KYi
 JsPgZWQQ925Cewj2lHZHw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:5nC3vK7vjOc=;N2Jun3718y4JNmpmdhoAfo0uZHe
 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
 jnI=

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
Helped-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Ren=C3=A9 Scharfe <l.s.r@web.de>
=2D--
Changes since v1:
- add Junio's test
- keep left unchanged to keep bol + left =3D=3D gs->buf + gs->size
- store the potentially clipped end in a separate variable instead
- pass it only to the problematic patmatch() call via look_ahead()

 grep.c          | 11 +++++++----
 t/t7810-grep.sh | 26 ++++++++++++++++++++++++++
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/grep.c b/grep.c
index f9a26e30b69..b8f82df87dc 100644
=2D-- a/grep.c
+++ b/grep.c
@@ -1458,7 +1458,7 @@ static int should_lookahead(struct grep_opt *opt)
 static int look_ahead(struct grep_opt *opt,
 		      unsigned long *left_p,
 		      unsigned *lno_p,
-		      const char **bol_p)
+		      const char **bol_p, const char *end)
 {
 	unsigned lno =3D *lno_p;
 	const char *bol =3D *bol_p;
@@ -1470,7 +1470,7 @@ static int look_ahead(struct grep_opt *opt,
 		int hit;
 		regmatch_t m;
=20
-		hit =3D patmatch(p, bol, bol + *left_p, &m, 0);
+		hit =3D patmatch(p, bol, end, &m, 0);
 		if (hit < 0)
 			return -1;
 		if (!hit || m.rm_so < 0 || m.rm_eo < 0)
@@ -1567,7 +1567,7 @@ static int is_empty_line(const char *bol, const char=
 *eol)
=20
 static int grep_source_1(struct grep_opt *opt, struct grep_source *gs, in=
t collect_hits)
 {
-	const char *bol;
+	const char *bol, *end;
 	const char *peek_bol =3D NULL;
 	unsigned long left;
 	unsigned lno =3D 1;
@@ -1649,6 +1649,9 @@ static int grep_source_1(struct grep_opt *opt, struc=
t grep_source *gs, int colle
=20
 	bol =3D gs->buf;
 	left =3D gs->size;
+	end =3D bol + left;
+	if (left > 1 && end[-1] =3D=3D '\n' && end[-2] !=3D '\n')
+		end--;
 	while (left) {
 		const char *eol;
 		int hit;
@@ -1668,7 +1671,7 @@ static int grep_source_1(struct grep_opt *opt, struc=
t grep_source *gs, int colle
 		    && !(last_hit
 			 && (show_function ||
 			     lno <=3D last_hit + opt->post_context))) {
-			hit =3D look_ahead(opt, &left, &lno, &bol);
+			hit =3D look_ahead(opt, &left, &lno, &bol, end);
 			if (hit < 0)
 				try_lookahead =3D 0;
 			else if (hit)
diff --git a/t/t7810-grep.sh b/t/t7810-grep.sh
index d323927e54b..ba3a1a1ae13 100755
=2D-- a/t/t7810-grep.sh
+++ b/t/t7810-grep.sh
@@ -1993,4 +1993,30 @@ test_expect_success 'grep of revision in partial cl=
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
+test_expect_success 'grep -W skips trailing whitespace with final newline=
' '
+	test_when_finished "rm -f trailing" &&
+	echo match >expect &&
+	printf "match\n \n" >trailing &&
+	git grep --no-index -h -W match -- trailing >actual &&
+	test_cmp expect actual
+'
+
 test_done

Interdiff against v1:
  diff --git a/grep.c b/grep.c
  index 56b419c80e0..b8f82df87dc 100644
  --- a/grep.c
  +++ b/grep.c
  @@ -1458,7 +1458,7 @@ static int should_lookahead(struct grep_opt *opt)
   static int look_ahead(struct grep_opt *opt,
   		      unsigned long *left_p,
   		      unsigned *lno_p,
  -		      const char **bol_p)
  +		      const char **bol_p, const char *end)
   {
   	unsigned lno =3D *lno_p;
   	const char *bol =3D *bol_p;
  @@ -1470,7 +1470,7 @@ static int look_ahead(struct grep_opt *opt,
   		int hit;
   		regmatch_t m;
  =20
  -		hit =3D patmatch(p, bol, bol + *left_p, &m, 0);
  +		hit =3D patmatch(p, bol, end, &m, 0);
   		if (hit < 0)
   			return -1;
   		if (!hit || m.rm_so < 0 || m.rm_eo < 0)
  @@ -1567,7 +1567,7 @@ static int is_empty_line(const char *bol, const ch=
ar *eol)
  =20
   static int grep_source_1(struct grep_opt *opt, struct grep_source *gs, =
int collect_hits)
   {
  -	const char *bol;
  +	const char *bol, *end;
   	const char *peek_bol =3D NULL;
   	unsigned long left;
   	unsigned lno =3D 1;
  @@ -1649,8 +1649,9 @@ static int grep_source_1(struct grep_opt *opt, str=
uct grep_source *gs, int colle
  =20
   	bol =3D gs->buf;
   	left =3D gs->size;
  -	if (left > 1 && bol[left - 1] =3D=3D '\n' && bol[left - 2] !=3D '\n')
  -		left--;
  +	end =3D bol + left;
  +	if (left > 1 && end[-1] =3D=3D '\n' && end[-2] !=3D '\n')
  +		end--;
   	while (left) {
   		const char *eol;
   		int hit;
  @@ -1670,7 +1671,7 @@ static int grep_source_1(struct grep_opt *opt, str=
uct grep_source *gs, int colle
   		    && !(last_hit
   			 && (show_function ||
   			     lno <=3D last_hit + opt->post_context))) {
  -			hit =3D look_ahead(opt, &left, &lno, &bol);
  +			hit =3D look_ahead(opt, &left, &lno, &bol, end);
   			if (hit < 0)
   				try_lookahead =3D 0;
   			else if (hit)
  diff --git a/t/t7810-grep.sh b/t/t7810-grep.sh
  index 465efd5aabe..ba3a1a1ae13 100755
  --- a/t/t7810-grep.sh
  +++ b/t/t7810-grep.sh
  @@ -2011,4 +2011,12 @@ test_expect_success PCRE 'grep -P finds empty lin=
es' '
   	test_cmp expect actual
   '
  =20
  +test_expect_success 'grep -W skips trailing whitespace with final newli=
ne' '
  +	test_when_finished "rm -f trailing" &&
  +	echo match >expect &&
  +	printf "match\n \n" >trailing &&
  +	git grep --no-index -h -W match -- trailing >actual &&
  +	test_cmp expect actual
  +'
  +
   test_done
=2D-=20
2.98.0
