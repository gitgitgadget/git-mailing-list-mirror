Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394952;
	b=tEd4f17gKE1O6NwfuI1NaI2LlwocxNZsdgLQgKBbqcgDRSYfp3nvmDs98sEn4jduUAwD
	 GU4QYwFWRpQKHCt1UDe/Dx1ug3C/rlFRjbkC0XrkRd8O4UltCP7BNvwvL+tKHK/V0shpW
	 5xeFNPEw+Vmfz6f7ZhVpDSqPz4ds1K34ADESueoDMVPkAeeGx3old/00Vt5coVJoy+BXe
	 VG/aUxuYn9KaeCKHacaACgJYnp1yp6a+pbB1cEXy2invBWiM1ymCNZX/klR05QlxD6loW
	 PkNO1gZ/DpuyCcwK+lLaRZ/Jgq96w2kQTcvulqldQptJMmj/1Dq6PNd6lkf94072xbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=pwPc15+d4WjUzKAMEOOqMR4dmClM9ymWSNtxZO9Oe1U=;
	b=pVBoUA6yELBdXDlCby7povBuPjo0/YQsnLEfmobaE/Yc7DjkEsyZGsnVxuqDBGep91IN
	 1rLIwjKT8X0Jx9pe2mmx6C5bkN98rsJuw8Azpu799ggRnDQfP5QE6Pi8ymWlCSLG9S+qf
	 Y/iNO4p5qc20Quv8IfYzn++CZ54Iw7ZgH2+WR7ihwOa3bMAZx4NaSWlL38KQFLbID3iYD
	 duJMMBgxaheBCcAlOMWsTIkcktj4ILKxwa/RQmg7KsScgi8QFA0GqWJ9oyu/kn1ZH0lN0
	 nuVhmd5gD1Z/7LrVGFK40MnY1UqfcKlrsrZeDKwKpfHWROogXBrdO3++KgGkOtWI0Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHuqbRky;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AAD606A33E
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 14:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AAD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHuqbRky
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so3297215a12.1
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 06:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394951; x=1796999751; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pwPc15+d4WjUzKAMEOOqMR4dmClM9ymWSNtxZO9Oe1U=;
        b=HHuqbRkyEPCKlokINX3BS0x6yuZNK2xg+LQPTxd/JqYYUdE2JW49GlYlBjKVXsI13z
         xDR2lVtSJdGfRxAIdusDxB0x5cxAIrN0IX/c1NzBkwQHmYwUFrrLV+H8Mf/NGSB4AtD/
         yHXF1hVcs3MMzWnRwk3wNDVMP1Q8NxEETfEkSjvStmOfXWb1xuQ/W5BlBfHSuItqDIqW
         DxUhOlJm7p4vneoF6e1eFPz/wMfsK1NhauMb2WzdITpmJb9S0mPJBZBidMPCI2zcbbFx
         Cq8NuJyX8NYnP06dY5qgxrpsAqvUT90/92L37Ia3Bxi96CzZUIhpMEFDONZT5MFRoaQ4
         AI6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394951; x=1796999751;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pwPc15+d4WjUzKAMEOOqMR4dmClM9ymWSNtxZO9Oe1U=;
        b=A3aYsMcLJmWaG7F0k91JOiwDWEcXrtjl1fd8qTD57CJtBMpLBT0xrZzG10EkYQBJS1
         7iJUjo+eEk40II10XfnbrIv5cRwXwME9pCysZPv0t3Afayvzu53/evTKEbwxl8T2gEe4
         WPdz9rSehqQbK2tAnaHNnjjmlE9AmUMhNzErU8SJSBlow6S3Xdbi42QoafpoyTi5EVlg
         qlJD2PXS3ouXUkBNhoz70MBK6ocC7qhQpjim+1k8+x6o2E/ANf2Qs02AYXewH2yVKu4x
         kBZYBmvWYfhvjQG3Hl3TWZxWPYFMEu3KMN+IZ/QCCYcZVjzXsa8pFqX/SxEgJ0doBF1J
         917Q==
X-Gm-Message-State: APuU4Z8K2BotxN/zasa/jfu9G5+o+f07L1fgS0/UcYwU0mK1JfRNlLo9
	NuvokStwNfZ9quY0nFR0SRPqgsexFGdrq3oZxLOv+IJ/U092ZJVce1qgHt4umQ==
X-Gm-Gg: AZFdTZeVYnYmut+usGKcu45fHEdHskpxTWHDkxz5An5oZRFxmnwU8s6+s57/uVFOgtT
	RqRwIQqmIkAe3aJ8UhxIRQRXn0z72/JIiTRhNTOg/8m0tUouYpT5wj94h+fuQecANALjjuGR09z
	dEnudsGFJmoZ4xe207A+frRmM72emfTKKVH2gSVoueoQZDPALmIKE4ZInw0GeQxwNva2dRPL0je
	40Hw1fybueFtcYsvGhWpa8lmLr4iEtFfdHauDLIZo8ZO+RgB6HzYMmHKx9UNp+9obxzSk7bBpZe
	oMeGZbFqGt72wn5apHN/SwMomaCMsepatiVPssmA2RImfPYwb6o9yHfU6gT5EHBzSAzKYoqyGdl
	idQSRrNAdFA7NrDveSnQjzPjgS/mPcyALzbPLvNLehTp+5476R8k2ITuMhARJzR0K1l7hg0JjKE
	nKcY8vIzx6bJDxbI1oObGEJhCvcvx1OfETF38PzbTMXUodMeIXNg5jsaryfj+JG0guNmoLiDubY
	33joRTG65iJ0qoXVJatzW6ot7ByOicB2RMs0rwTkUP91d2JpbSq5dC6xfXrJHW19cq7abmEZ+wW
	5VVkrsS4C6hrjspQsYbzDYHgLdtl+QBmnbPwApv1NYJrgfcfRZdJQEMG7GUOJ9TGKpZapW8urFB
	M
X-Received: by 2002:a05:6402:42c4:b0:6bc:919d:107e with SMTP id 4fb4d7f45d1cf-6bcc125dce3mr1347216a12.17.1796394950621;
        Fri, 04 Dec 2026 06:35:50 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-41-210-122.compute-1.amazonaws.com. [3.41.210.122])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe3e78sm848618a12.19.2026.12.04.06.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:35:50 -0800 (PST)
Message-Id: <cb693161ca138d0d50cbb2e4f816fb985af2409e.1796394942.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2253.v4.git.1796394942.gitgitgadget@gmail.com>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com>
	<pull.2253.v4.git.1796394942.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 14:35:42 +0000
Subject: [PATCH v4 5/5] date: avoid overflow in approxidate relative-time
 multiplication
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

Parsing relative dates can overflow `int` when multiplying a value by a
unit length, before converting the result to `time_t`. Signed overflow
is undefined behavior, therefore checking the converted value is too
late.

Reject quantities above `INT_MAX` before narrowing to `int` on all
platforms. The inputs are non-negative, meaning that checking unsigned
arithmetic is sufficient. The product must also fit the native `time_t`
range. Report arithmetic or conversion failures as parse errors rather
than saturating the offset.

Pointed out by Coverity.

Even though Coverity did not point it out (but Junio Hamano did), the
weekday calculation suffers equally unguarded arithmetic. Let's guard
against overflows/underflows in that logic, too.

Helped-by: Phillip Wood <phillip.wood@dunelm.org.uk>
Helped-by: Junio C Hamano <gitster@pobox.com>
Assisted-by: Claude Opus 4.6 and GPT-6.1
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 date.c          | 44 +++++++++++++++++++++++++++++++++++---------
 t/t0006-date.sh | 13 +++++++++++++
 2 files changed, 48 insertions(+), 9 deletions(-)

diff --git a/date.c b/date.c
index c50f45d310..ff9387d08f 100644
--- a/date.c
+++ b/date.c
@@ -1307,7 +1307,14 @@ static const char *approxidate_alpha(const char *date, struct tm *tm, struct tm
 	while (tl->type) {
 		size_t len = strlen(tl->type);
 		if (match_string(date, tl->type) >= len-1) {
-			update_tm(tm, now, tl->length * *num);
+			uintmax_t length = tl->length, n = *num, seconds;
+
+			if (unsigned_mult_overflows(length, n))
+				return NULL;
+			seconds = length * n;
+			if (date_overflows(seconds))
+				return NULL;
+			update_tm(tm, now, (time_t)seconds);
 			*num = 0;
 			*touched = 1;
 			return end;
@@ -1318,15 +1325,27 @@ static const char *approxidate_alpha(const char *date, struct tm *tm, struct tm
 	for (i = 0; i < 7; i++) {
 		int match = match_string(date, weekday_names[i]);
 		if (match >= 3) {
-			int diff, n = *num -1;
+			int diff;
+			uintmax_t n = *num -1;
 			*num = 0;
 
 			diff = tm->tm_wday - i;
 			if (diff <= 0)
 				n++;
-			diff += 7*n;
 
-			update_tm(tm, now, diff * 24 * 60 * 60);
+			if (unsigned_mult_overflows(7, n))
+				return NULL;
+			n *= 7;
+
+			if (n > INT_MAX - diff)
+				return NULL;
+			diff += n;
+
+			if (diff > INT_MAX / (24 * 60 * 60) ||
+			    diff < INT_MIN / (24 * 60 * 60))
+				return NULL;
+
+			update_tm(tm, now, (time_t)(diff * 24 * 60 * 60));
 			*touched = 1;
 			return end;
 		}
@@ -1377,8 +1396,11 @@ static const char *approxidate_digit(const char *date, struct tm *tm, int *num,
 	}
 
 	/* Accept zero-padding only for small numbers ("Dec 02", never "Dec 0002") */
-	if (date[0] != '0' || end - date <= 2)
+	if (date[0] != '0' || end - date <= 2) {
+		if (number > INT_MAX)
+			return NULL;
 		*num = number;
+	}
 	return end;
 }
 
@@ -1404,14 +1426,18 @@ static timestamp_t approxidate_str(const char *date,
 		if (!c)
 			break;
 		date++;
-		if (isdigit(c)) {
+		if (isalpha(c))
+			date = approxidate_alpha(date-1, &tm, &now,
+						 &number, &touched);
+		else if (isdigit(c)) {
 			pending_number(&tm, &number);
 			date = approxidate_digit(date-1, &tm, &number, time_sec);
 			touched = 1;
-			continue;
 		}
-		if (isalpha(c))
-			date = approxidate_alpha(date-1, &tm, &now, &number, &touched);
+		if (!date) {
+			*error_ret = 1;
+			return 0;
+		}
 	}
 	pending_number(&tm, &number);
 	if (!touched)
diff --git a/t/t0006-date.sh b/t/t0006-date.sh
index 6e63130ea2..2a33aaa327 100755
--- a/t/t0006-date.sh
+++ b/t/t0006-date.sh
@@ -211,6 +211,19 @@ check_approxidate 3.weeks.ago '2009-08-09 19:20:00'
 check_approxidate 3.months.ago '2009-05-30 19:20:00'
 check_approxidate 2.years.3.months.ago '2007-05-30 19:20:00'
 
+test_expect_success HAVE_64BIT_TIME 'parse a large number of weeks' '
+	echo "Jan 1 2099 4000 weeks ago -> 1651778400" >expect &&
+	test-tool date timestamp "Jan 1 2099 4000 weeks ago" >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success TIME_IS_64BIT 'reject a quantity that does not fit in int' '
+	git reflog expire --dry-run --all --expire="1 day 1 second ago" &&
+	test_must_fail git reflog expire --dry-run --all \
+		--expire="1 day 18446744073709551615 seconds ago" 2>err &&
+	test_grep "invalid timestamp" err
+'
+
 check_approxidate '6am yesterday' '2009-08-29 06:00:00'
 check_approxidate '6pm yesterday' '2009-08-29 18:00:00'
 check_approxidate '3:00' '2009-08-30 03:00:00'
-- 
gitgitgadget
