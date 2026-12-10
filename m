Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913595;
	b=n/v9H46xXRyaoUiFXhbAyfNrymWenPzYZDA+oT5Tbot+KeJBk6Q8oOFrauBQYakYGmqb
	 9XmWwf1gQR4iwB36uWCEhrSisfbbDqbr1RxxXhJonvVyjT0KP2WEcnxYoDUxmvmJH8sUU
	 o6G8oGqT31AeO8D6J2ZKsiW5NUyClIwI8iF9MpyjIexlhJeYItl2ScUVFUUYVeDGo8mnI
	 aJ73DMR/LV0ASoIdzTn+Ifpx8jGmoqeje0DpBtS3X0951sgE6zgLjTiWb7KZtQET0RfgP
	 1RHW9OIyMLZEPK4Q7yhWkAvfqqrkUqGmbhROK1lmKma8ssAhT4N5COY67iuf2gnh6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lASit8kLL+ADd0NHeLVuRdDvXgjQgBI0BvQTJwwAzoM=;
	b=i6sjCwKF4s7ccin95UqrZY54Gr9NpJcoP1ll1fCu7NTJStQ7dYc9fJ3wmspjfuvVCxxh
	 AshLhImB+S2SCcclxQkPovvCZyY3xa06o02NXYs2pG4kdxbNki4ypx+NABSd40ozOeUxJ
	 wc6yaXe25NUJbhxBQfkfqnILeoHnW6FS6z2hhH9cL04zlPBXN6sE41UIq5JGaJQmw4TVt
	 rcbn0D9eGIn+etefnVRVKYosqtlncgYPtzp0+/dER1D/Rq4cpbpBoDHNgpZqQWuafIcpm
	 hidUFwW2u1GmO6B2vjoZUWxrQ/tjEUFwQs/O4wpi+WRtnu53cx+j8j2WVFHy2NMdk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWB5Uqu8;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25EF606A331
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25EF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWB5Uqu8
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so914656c88.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913594; x=1797518394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lASit8kLL+ADd0NHeLVuRdDvXgjQgBI0BvQTJwwAzoM=;
        b=cWB5Uqu8a19E/cW3DafD9d7VsHGLK/PUnvUhz9QBxS2E1yA54IuOk7utl73zRitemn
         ppI3joiyP+jqjGe6Xv+3FRfaLmL+Nq2zeIcTNPM+vdqnPNy6n7qjrctDCFrE5fC3FqvD
         VON+h4Qn59a0lo3eoZu78/5GcSFh7/tw6ceH6ty9Qf7mh7p2v9whEAAoL0xI7w2qrEfv
         sO0kpAObCpAANwPHVckUvqX/s3XMKUIaVTHQB/mEz/Zfwk4lIR0vv7NgTLggGuKCzcGL
         cRAYISnmBzVF7tXFxjcoA7HFgLMbWDvmc2wTKjEdekbMsp8s8uDO9+HSmh9hvYDnwkX6
         5pgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913594; x=1797518394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lASit8kLL+ADd0NHeLVuRdDvXgjQgBI0BvQTJwwAzoM=;
        b=uhc6yPI6veOA0Mf3xDxV1psJE65nAt/iUgBUOnKjo5iD6mBzW52QeRmST7LRQDzPxu
         tEoJGjtyMm0XXIehpQUdRBqm0b1Z0fNUbaGC1TbCW2Z1CdXMGeCaYMYaTD7X0hcq8VPu
         Ln0YxmNHygixAXcFVDdALjI5ayCw8eIFtNaRiK18dm1EChahoyTKnYxJyjOMUoRlBVhx
         7qQbTrn8k6UKqCbPT01JnRtzuJWvGgoVK95NZbH86B4/vA0H5jOmQ00Y6962g51MzuLt
         g/Im2OR5FQJYLWUnDlewnaeoBGNcoA1ubLAVzIY1L/BLJrwp1PiEmM9Q0km1updQRgNz
         tLSw==
X-Gm-Message-State: APuU4Z/HnUakVNlWtziMejPuMUTu3SW+TLW+4Y0b3yPm8XXdqlv1DN1q
	SUJf+kJ+pkj1TPdjKa+Emu3Dr2i0pxGQNIq/6FmbnlnJGXj/V9qOF2Z1D4PYzNMV
X-Gm-Gg: AZFdTZdayyJWgYQ0HLrqdG8Ym0fLGO41xpS5GNfOFJP+zFWzgXxNe4cx5Wk0LhA8tej
	681J4VhyEP46ZQY9xPMBJ48wmdJFOd/0yHHbQz7Kuj5JEDpLWkDAijtpzSVjJryeXYoFVyyjnxE
	HN41wBLdcL7kuYkYLX+mipVdw1wzRy8QAlBOOLiupQnUs6piV98dbsK0YKmxyu1FDLxatB9ydyF
	JXHjrma8XCDid9BtSlWdb1YvxxRJf/2cw1vwKrjkELI2uSStgbD1LhZNprB3SMPhwVZwd/6hLTb
	ftd6POve8L9GHTvHrRI2EOXPn6dAbNu1tsuJ3a+JHOfNbLzqCYI7mjAUyKN0lApE2Ux2XHtfEsU
	SuzgMK0KAkuqFJ4M2l+K2iapjlF3yavUverGVdP133A3k0uy6h8aop4hwtUEuLctTaDLZbtD+28
	iD47AvVE1qSIYYjzHW1hPmFcHR9nEiS5TePh+yTxc99I72gy2ZiTNvYfFLOGvsOogaRP1KNFH7D
	MODBSHc479RUyUkLVvM0e4s63cJvpswF+2ZpRpZYA9RvHMjjcDVuVTopfZhvgwjPQiDNsVuiLaU
	rvIvDzmcg3LBk6RRxnM4r6/ajxfpI6QwgquV/Fg8z2TwIV4Lbw==
X-Received: by 2002:a05:701b:2412:b0:1a3:87c8:7efc with SMTP id a92af1059eb24-1b5fe8a362bmr4699420c88.39.1796913593628;
        Thu, 10 Dec 2026 06:39:53 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm18613705c88.11.2026.12.10.06.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:53 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v2 1/4] parse-options: add OPT_JOBS()
Date: Thu, 10 Dec 2026 20:09:35 +0530
Message-ID: <20261210143938.1453845-2-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210143938.1453845-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261210143938.1453845-1-agab0323@gmail.com>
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

"git clone", "git fetch" and "git submodule update" each have a --jobs
option for the number of parallel jobs, and parse it with
OPT_INTEGER(). A negative value makes no sense for any of them.
"git submodule update" rejects one after parsing the command line,
while "git clone" and "git fetch" silently accept it. The next two
commits have the details.

Add OPT_JOBS() for such options, so that they can share one check
while the command line is parsed. It takes a non-negative integer,
with the same 'k', 'm' and 'g' suffixes as OPT_INTEGER(), and like
OPT_INTEGER() it sets the value to 0 for "--no-<option>". As negative
values are rejected, a negative initial value can still mean that the
option was not given, as -1 does in clone and fetch.

The value is stored in an int rather than an unsigned int, as the
callers keep the number of jobs in int variables, and being able to
ask for more than INT_MAX jobs would make no practical difference.
The error messages are the ones that "git submodule update --jobs"
and many other options already use, so there is nothing new to
translate.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 .../technical/api-parse-options.adoc          |  8 ++++
 parse-options-cb.c                            | 31 ++++++++++++++
 parse-options.h                               | 10 +++++
 t/helper/test-parse-options.c                 |  3 ++
 t/t0040-parse-options.sh                      | 40 +++++++++++++++++++
 5 files changed, 92 insertions(+)

diff --git a/Documentation/technical/api-parse-options.adoc b/Documentation/technical/api-parse-options.adoc
index c0ebe50e1b..9f32139b33 100644
--- a/Documentation/technical/api-parse-options.adoc
+++ b/Documentation/technical/api-parse-options.adoc
@@ -343,6 +343,14 @@ with `flags` set to `0`.
 	scale the provided value by 1024, 1024^2 or 1024^3 respectively.
 	The scaled value is put into `unsigned_long_var`.
 
+`OPT_JOBS(short, long, &int_var, description)`::
+	Introduce an option for a number of parallel jobs. The argument must
+	be a non-negative integer that fits into an `int`, and may include a
+	suffix of 'k', 'm' or 'g' like for `OPT_INTEGER`. The value is put
+	into `int_var`, and `--no-<long>` sets it to 0. As negative values
+	are rejected, a negative initial value of `int_var` can be used to
+	tell that the option was not given.
+
 `OPT_EXPIRY_DATE(short, long, &timestamp_t_var, description)`::
 	Introduce an option with expiry date argument, see `parse_expiry_date()`.
 	The timestamp is put into `timestamp_t_var`.
diff --git a/parse-options-cb.c b/parse-options-cb.c
index 976cc86385..fa4b3810bb 100644
--- a/parse-options-cb.c
+++ b/parse-options-cb.c
@@ -9,6 +9,7 @@
 #include "environment.h"
 #include "gettext.h"
 #include "object-name.h"
+#include "parse.h"
 #include "setup.h"
 #include "string-list.h"
 #include "strvec.h"
@@ -47,6 +48,36 @@ int parse_opt_expiry_date_cb(const struct option *opt, const char *arg,
 	return 0;
 }
 
+static const char *jobs_option_name(const struct option *opt,
+				    struct strbuf *buf)
+{
+	if (opt->long_name)
+		strbuf_addf(buf, "--%s", opt->long_name);
+	else
+		strbuf_addf(buf, "-%c", opt->short_name);
+	return buf->buf;
+}
+
+int parse_opt_jobs_cb(const struct option *opt, const char *arg, int unset)
+{
+	struct strbuf name = STRBUF_INIT;
+	int jobs, ret = 0;
+
+	if (unset)
+		jobs = 0;
+	else if (!git_parse_int(arg, &jobs))
+		ret = error(_("invalid value for '%s': '%s'"),
+			    jobs_option_name(opt, &name), arg);
+	else if (jobs < 0)
+		ret = error(_("'%s' cannot be negative"),
+			    jobs_option_name(opt, &name));
+
+	if (!ret)
+		*(int *)opt->value = jobs;
+	strbuf_release(&name);
+	return ret;
+}
+
 int parse_opt_color_flag_cb(const struct option *opt, const char *arg,
 			    int unset)
 {
diff --git a/parse-options.h b/parse-options.h
index 63186eb15a..ac6868a4ec 100644
--- a/parse-options.h
+++ b/parse-options.h
@@ -338,6 +338,15 @@ struct option {
 	.help = (h), \
 	.callback = parse_opt_expiry_date_cb, \
 }
+#define OPT_JOBS(s, l, v, h) { \
+	.type = OPTION_CALLBACK, \
+	.short_name = (s), \
+	.long_name = (l), \
+	.value = (v), \
+	.argh = N_("n"), \
+	.help = (h), \
+	.callback = parse_opt_jobs_cb, \
+}
 #define OPT_CALLBACK(s, l, v, a, h, cb) OPT_CALLBACK_F(s, l, v, a, h, 0, cb)
 #define OPT_NUMBER_CALLBACK(v, h, cb) { \
 	.type = OPTION_NUMBER, \
@@ -648,6 +657,7 @@ struct option *parse_options_concat(const struct option *a, const struct option
 /*----- some often used options -----*/
 int parse_opt_abbrev_cb(const struct option *, const char *, int);
 int parse_opt_expiry_date_cb(const struct option *, const char *, int);
+int parse_opt_jobs_cb(const struct option *, const char *, int);
 int parse_opt_color_flag_cb(const struct option *, const char *, int);
 int parse_opt_verbosity_cb(const struct option *, const char *, int);
 /* value is struct oid_array* */
diff --git a/t/helper/test-parse-options.c b/t/helper/test-parse-options.c
index 65333da5df..2e6ef5b3f3 100644
--- a/t/helper/test-parse-options.c
+++ b/t/helper/test-parse-options.c
@@ -7,6 +7,7 @@
 static int boolean = 0;
 static int integer = 0;
 static unsigned long unsigned_integer = 0;
+static int jobs;
 static timestamp_t timestamp;
 static int abbrev = 7;
 static int verbose = -1; /* unspecified */
@@ -146,6 +147,7 @@ int cmd__parse_options(int argc, const char **argv)
 		OPT_INTEGER('j', NULL, &integer, "get a integer, too"),
 		OPT_UNSIGNED('u', "unsigned", &unsigned_integer, "get an unsigned integer"),
 		OPT_UNSIGNED(0, "u16", &u16, "get a 16 bit unsigned integer"),
+		OPT_JOBS(0, "jobs", &jobs, "get a number of jobs"),
 		OPT_SET_INT(0, "set23", &integer, "set integer to 23", 23),
 		OPT_CMDMODE(0, "mode1", &integer, "set integer to 1 (cmdmode option)", 1),
 		OPT_CMDMODE(0, "mode2", &integer, "set integer to 2 (cmdmode option)", 2),
@@ -232,6 +234,7 @@ int cmd__parse_options(int argc, const char **argv)
 	show(&expect, &ret, "i16: %"PRIdMAX, (intmax_t) i16);
 	show(&expect, &ret, "unsigned: %lu", unsigned_integer);
 	show(&expect, &ret, "u16: %"PRIuMAX, (uintmax_t) u16);
+	show(&expect, &ret, "jobs: %d", jobs);
 	show(&expect, &ret, "timestamp: %"PRItime, timestamp);
 	show(&expect, &ret, "string: %s", string ? string : "(not set)");
 	show(&expect, &ret, "abbrev: %d", abbrev);
diff --git a/t/t0040-parse-options.sh b/t/t0040-parse-options.sh
index b83e597ff4..3f4c98ca8b 100755
--- a/t/t0040-parse-options.sh
+++ b/t/t0040-parse-options.sh
@@ -26,6 +26,7 @@ usage: test-tool parse-options <options>
     -j <n>                get a integer, too
     -u, --unsigned <n>    get an unsigned integer
     --u16 <n>             get a 16 bit unsigned integer
+    --[no-]jobs <n>       get a number of jobs
     --[no-]set23          set integer to 23
     --mode1               set integer to 1 (cmdmode option)
     --mode2               set integer to 2 (cmdmode option)
@@ -160,12 +161,44 @@ test_expect_success 'OPT_UNSIGNED() 3giga' '
 	check unsigned: 3221225472 -u 3g
 '
 
+test_expect_success 'OPT_JOBS() simple' '
+	check jobs: 8 --jobs=8
+'
+
+test_expect_success 'OPT_JOBS() zero' '
+	check jobs: 0 --jobs=0
+'
+
+test_expect_success 'OPT_JOBS() kilo' '
+	check jobs: 2048 --jobs=2k
+'
+
+test_expect_success 'OPT_JOBS() negated' '
+	check jobs: 0 --jobs=8 --no-jobs
+'
+
+test_expect_success 'OPT_JOBS() rejects a negative value' '
+	test_must_fail test-tool parse-options --jobs=-1 >out 2>err &&
+	test_grep "${SQ}--jobs${SQ} cannot be negative" err &&
+	test_must_be_empty out
+'
+
+test_expect_success 'OPT_JOBS() rejects a value that is not an int' '
+	test_must_fail test-tool parse-options --jobs=abc >out 2>err &&
+	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}abc${SQ}" err &&
+	test_must_be_empty out &&
+	test_must_fail test-tool parse-options --jobs=3000000000 >out 2>err &&
+	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}3000000000${SQ}" err &&
+	test_must_be_empty out
+'
+
 cat >expect <<\EOF
 boolean: 2
 integer: 1729
 i16: 0
 unsigned: 16384
 u16: 0
+jobs: 0
 timestamp: 0
 string: 123
 abbrev: 7
@@ -188,6 +221,7 @@ integer: 1729
 i16: 9000
 unsigned: 16384
 u16: 32768
+jobs: 0
 timestamp: 0
 string: 321
 abbrev: 10
@@ -213,6 +247,7 @@ test_expect_success 'abbreviate to something longer than SHA1 length' '
 	i16: 0
 	unsigned: 0
 	u16: 0
+	jobs: 0
 	timestamp: 0
 	string: (not set)
 	abbrev: 100
@@ -289,6 +324,7 @@ integer: 13
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: 123
 abbrev: 7
@@ -314,6 +350,7 @@ integer: 2
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -383,6 +420,7 @@ integer: 4
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -410,6 +448,7 @@ integer: 23
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -491,6 +530,7 @@ integer: 0
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
-- 
2.56.0

