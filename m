Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784782;
	b=YUtAM91t+aaEeoMEsOEJC++0UU7FrOUJ38hUDWVexBNO5OjNsDbAIy/cH8rAAodFZPeC
	 JyctxbBoSaR4Sz6PfEe1WBRp8aE5xdqAFKJCdOFt3EKO3VqlhRfHW5wve8o23fuFNJFKw
	 5z0qlmNa8xyys2H/BLgy4W1yDRtkW5QNj+1weWxVBVEmf4X6gdtpZ1wzx0xaL4pdtCgNi
	 LVSoa/jHjxduBZNJRNHeBtfA0wiAaKQ+hI+9ZBRU9DRIlXZRQxCW6PpPQZvTAJ9kZyJLP
	 ++vbN5jkPdtps3kz+Gf0cYTM/DQHFSolbTNLj9rOsLQguIAIdyQ0FLwIFyYR1dW/Cmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dFIA2KUFwDNA5UPTwV/rh8+VJY5YC1MoB5scJR0m2XA=;
	b=ZIVfcoxOqwPdhoD/RpnaSlYkEjkVnTLX4UWUNgMuOEAr9ugQZrH/X3Kc+MN3htVoBfVs
	 jk8WExFWB8TCBVfVjzHrNT3r2swuRzoJiS7ROwM3E3wSdh1k3qNWxfrEL2BzVpSl7Dm0c
	 cnYhKcG8b3v2ZDhtVBSVoZuCoq8POvP9s2ovHOwHlx2TgwI44VviPHYLUIPOytyLXR91F
	 RkmC5V641AAIFC1ms3yaCF3C4xiz/l4dZHZ1HMQhsJoBvyiYI/u0jDzIiAeMS0DBAuW2c
	 ARscIeuWCFYSe9pRaGVdAdIxMfdxLxtxxgxoGW4hH01Uad6nI+grouGWqqmb1Mea9ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2oQMF0;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59AA606A332
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 16:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59AA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2oQMF0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so925353eec.0
        for <git@vger.kernel.org>; Sun, 20 Dec 2026 08:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784781; x=1798389581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dFIA2KUFwDNA5UPTwV/rh8+VJY5YC1MoB5scJR0m2XA=;
        b=eT2oQMF0GDX/cw1R0mhOAS+87irerd6kS8jKQ28eLatERyBMwZpUduhJalp1CzNWj/
         /9z0Ydr1BdcrjbVp8G3VLz/fVqGmWDISrvfsyfSWXD42Orej2pHVHg0WOCRYPi8aaxdn
         tYgxSY2dFe7zUVKnbRuJBSehWI8TmYBDyxYE4ZpQnmaByuorkgL/DDEZvJdHWJuKT20t
         lcfNvHqSH6zSwu1IvZTqIyHn49zWADikwSfduT4yxMX4y/PEdriYnKZrtayuqjSJiQLW
         Z9MQLQTg7DC2K4Hi2WJy6Ex7KokfEOaMwiVMosogccYNxeM5z0UwfhZrknyFUEnTSAGz
         ZYMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784781; x=1798389581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFIA2KUFwDNA5UPTwV/rh8+VJY5YC1MoB5scJR0m2XA=;
        b=FM9lAQU41EV33OBaHN6WZLt17glw8+2d/AzVP8U+4KDVbH7FW3SKkzIPOas1bXNzWC
         h4Xuxn2DoOH4cZJSMyCcKMiZhjC8sej28GjCBmnWpt0NqyNNcTayLm5PvOKjHtGDqAba
         k4DRqVKzvCGSTHLV9MY8Emm6HRzI7l3mqpPiso6WXWJ86Dw22Zh3nf2uNt93o2TU0jQZ
         UskNqXUjYbxRPrtBbWWI6KghoDCnoRNxYmCdhHaP4IFs7g6wKRm+tke1z92eUueFDM8l
         Z585E5dn3VgewVOl7ONXNzhy4mCnn4eCPlHvdAVXY5WNF+erygJnpFY08Ivcz9orGkoB
         NuLA==
X-Gm-Message-State: AB4q+uE2k9OexAq0LWN6ZKCcHA2Yp/h8N3tB4E3vd7aYyvmTE5XNiCIo
	Kd0JNPrIuCsMKRPZpwWiayxRU2eLl3NfcsKjn73Qj+X3j2qEf53Jlstwj0ccNQ==
X-Gm-Gg: AZFdTZcQXm3GnkmsTpiBZFW3TAN6fk75ftVVvx19yS3OwzUe6SU3Sgqh21WXEIIVSDK
	RqqD5bImNaxIWMzSi1O+WigJ7z5M5V3UmeHJi8x5e9dgHZUw3DMZuMNSgc3PTNQ21S0AUGnxN3o
	5JcFSrFuCCcWmnf3Jbz+tBvPfA5ISphEbJlZ5TAHuVcFuPWHVsUs2bufhTh7rY/9gHL3GVFB/d2
	kF373iXunjcZfQwcZ/raixoYk082FgbKCEdBUN52jO2R6GxuH+9fuwzZLw65fZqnnq4PrdPTEDU
	YxzjFgIIRMbbM7ogYvP60mEMpVwiW76SFhANXPKYw039ZB5er+2kkHgvJOzdKrifbj1F6/ExQ0P
	x8x2MPACk22vZiki7lKhGrOdZjxJPN9R6bUyFwKEqOzDnbtGpwaIqjEQjG9OiE4VRQAaOvvUlAY
	u7IMoRYndRWdTGQRKAd3CtDd4ZV1dFOjM+6w6gFEoUgCkxG4dqZJbIQu33wEl2+noXkD2uyBKw/
	6Yhdl74iz0c9YKMn5dQBUlOyFpd2ZgaDYwIzdsknFtglrcFZyNZZQgSKz9VaBNkP9HRH4N/7CGY
	MCj9314zym0Mi93conmbPoUlfnvAEnXRFR91rn0n1MJ3bu2LXkKPw435GLUZmwAJUS5ZtS1kYg5
	XoPibLRzD5eGdz2n3tGN0SGcw
X-Received: by 2002:a05:693c:2d88:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a9a346013mr7485743eec.5.1797784780719;
        Sun, 20 Dec 2026 08:39:40 -0800 (PST)
Received: from Lucifer.localdomain ([49.207.193.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm16340721eec.3.2026.12.20.08.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:39:40 -0800 (PST)
From: Vansham Bhatia <vanshambhatia66@gmail.com>
To: git@vger.kernel.org
Cc: Jeff King <peff@peff.net>
Subject: [PATCH 2/2] diff: refuse --no-ignore-matching-lines
Date: Sun, 20 Dec 2026 16:39:30 +0000
Message-ID: <20261220163930.666956-3-vanshambhatia66@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220163930.666956-1-vanshambhatia66@gmail.com>
References: <20261220163930.666956-1-vanshambhatia66@gmail.com>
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

"git diff --no-ignore-matching-lines" crashes with "BUG: option
callback does not expect negation". The code behind this option cannot
handle the "--no-" form, but the option was not marked with
PARSE_OPT_NONEG when it was added in 296d4a94e7 (diff: add -I<regex>
that ignores matching changes, 2020-10-20). Mark it, so that the user
gets a normal error instead of a crash.

Signed-off-by: Vansham Bhatia <vanshambhatia66@gmail.com>
---
 diff.c                  | 2 +-
 t/t4013-diff-various.sh | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/diff.c b/diff.c
index f8c101977b..54854e8e0d 100644
--- a/diff.c
+++ b/diff.c
@@ -6175,7 +6175,7 @@ struct option *add_diff_options(const struct option *opts,
 			  XDF_IGNORE_BLANK_LINES, PARSE_OPT_NONEG),
 		OPT_CALLBACK_F('I', "ignore-matching-lines", options, N_("<regex>"),
 			       N_("ignore changes whose all lines match <regex>"),
-			       0, diff_opt_ignore_regex),
+			       PARSE_OPT_NONEG, diff_opt_ignore_regex),
 		OPT_BIT(0, "indent-heuristic", &options->xdl_opts,
 			N_("heuristic to shift diff hunk boundaries for easy reading"),
 			XDF_INDENT_HEURISTIC),
diff --git a/t/t4013-diff-various.sh b/t/t4013-diff-various.sh
index 21c9ad7c5d..c4145c5036 100755
--- a/t/t4013-diff-various.sh
+++ b/t/t4013-diff-various.sh
@@ -648,6 +648,11 @@ test_expect_success 'diff -I<regex>: detect malformed regex' '
 	test_grep "invalid regex given to -I: " error
 '
 
+test_expect_success 'diff --no-ignore-matching-lines is rejected' '
+	test_expect_code 129 git diff --no-ignore-matching-lines 2>error &&
+	test_grep "invalid option: --no-ignore-matching-lines" error
+'
+
 test_expect_success 'diff -I<regex>: ignore matching file' '
 	test_when_finished "git rm -f file1" &&
 	test_seq 50 >file1 &&
-- 
2.53.0

