Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322228;
	b=zOHZe91krluMDbmZgORnkllQeRJ/PyCel1foa4b/AMtaUDNsNbxSYPQuwwt09WmNxfHO
	 6dYYe6M6Advs5lmYDpIIk3P95/QJZmgoKLK3GimnZFfLMPMVwG00M4185fF+exOenWnKb
	 t4ofaQ8hNIejvyuW/XRqCYKOim3uhKT371UFJBXqutdkPRX8ja/I+DctWO1B9xN98mRK8
	 44Pp6QnxBuzGW2tlOa1tCZN5cA8JdR2cvYsgD+9tZlmjP1O+ZcL7yxnsYKIELUcJLVkIs
	 D2HZ4IYw+B2vQuHxwGDrkgozzY5gMXM6G4nmjkp+lYrC5v3lwN7/Hg+X9tXiH/Xb8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0IU1MIrGhizzViE6OrknJRsSs6tltGVKrIPQs3GEmw4=;
	b=U5J2jSBNAty36n7yK3q0gsIZQ00cU+ooczbhS4XrLOg8Lw/mwWgfcv/ojQNjrFs6RyCv
	 tGrjaIReks6Mna461txanxidVOEHB8P0zV8XF4DOwuCt//kmqxlvPfBoEEpPVKJjQRPyO
	 U18xyHFK8hUsk3mfDRSA2ft1pPVZL2j8GCX80zW7DaE1+CCjkADa1za/khqpliNwbthQP
	 M8Z1TNIbgKNWU/6Biam/vlJNTFig/II4f8xiiGEyv0FQEC/CnAtPSG9oNV1rPKqBT5XTz
	 P1LEY8a9bCjzvEYnSd2Ac6ldHgvHgjc0vZfnr5EjmeQnpBItUQNzvI/RPELpJ3gV+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlPUFltz;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46D8606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlPUFltz
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f11330e550so3325125ad.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322227; x=1797927027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IU1MIrGhizzViE6OrknJRsSs6tltGVKrIPQs3GEmw4=;
        b=AlPUFltzowXMCDmzFG/y8FFjxBPHsg6kkXlpnl36wB/DO7bzp+0RWc8XW4uRMLMQWu
         Z0rgEr19Zf/3yJlkYlIoc2sy92UcuAhi4IlzY41ZQ6HmH9+fZhNC7d9WKaKM9+XF2AqN
         DPIGWdaMINRR2aC5KRFlEdcO/SOuQmm13R84dMgBfglCfKMJfSg3wLkpKEJ6L8EcMkUR
         hs83HVStD1QiJxJJHFIz2N2n8KWH4cNtQMIbHOmWhA26saH6FsZc3otp5ye/9fqi3kge
         d+FUocZbHcwqIbhG/PVgQM0M8vLC3NVt77xhJDImQLl3seFW1CvqA7I8HSqR5zZXOf2O
         DDhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322227; x=1797927027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IU1MIrGhizzViE6OrknJRsSs6tltGVKrIPQs3GEmw4=;
        b=SzkWFhDJ0srr/gVVjLTT2wiWtbabguPY8uF/4IggibAz75/W3jJnlwqLBOnVpbrNV5
         FfpkUOvNkVoFlamHn5hbY9MOELgAuS2CZtRjv4TBV1+x22nACA7tysTfsEgrvE6fnz0Z
         QJrBfvqyD7o529aayUB0f5jeH3N+hypKK3udTiQzuJiLr7m3lhgE5SaJr1il6GDvs8uV
         ffkpNjFlnA9iho9MRhI2K6TL2yNEXesC6mfCCU55+pkrAywXRkMAyUtrmjZNEMPykEsq
         mrVfzUNfYtp1KE6exTNSVLnYg8rWs7y3hSQuN3Qh6lRSs1P1D/OKAgnCFaQ0YzEk7jeh
         yS/A==
X-Gm-Message-State: AB4q+uGBDbOnkPZLgHiQNpy7XczUI5SADG9LJqSbdO3/VKMxVxDitiTV
	ixLiQ2CSt2p+PKllStsLTHJxtgatULTvfY8lscaR+RsnMbSOKoTS8GCKHa+poEsp
X-Gm-Gg: AZFdTZfipw9p4cm5O/KIcd2pDiMo9PC0bfRa5hG3fETTaboSEblJ3zJSP8AhgMTMH2+
	6Oc58Cdw3eTLX4SuouhtmRZD7lbCc1/WBMK73DzGB/6AcoQ7I3KhEyXEtc03CxQpLQhG1JbfnPQ
	ESCaDms1toHDR7OAEMfZIn5AsE0Tolur/dPTfZi1f3vDtq2cnI9/A1BBFdS7kcp5r8aswj1V7wQ
	zNrZwcIP4/H0ToS/FheYBVgoi+hHRvSizcCJK4TtUqyodxoCagsY8tOv6a45BUk4yJ6aD/wDFDu
	ljQdxGoGrFq/PXpcFyVdWnku5W06/0kdgP5sm3PpWHZyyvPmTLUPhXGWT4Mf0KjeScnNOmFi7nb
	302a7YCMRzG5y3TmlxEaeywEhGEB9GPsY5EG8NA//eJRFdiyfk0CrE+PAno8foAEthFItq7RHq/
	rqbDGlK+8Ud6NDxo2W+9hPspLanJbvJtOVEkVBFwZK2vKxyR6W5CEAGnIyjFC+0JewXotwfi5Au
	Z1Qsmpx95q1+hv2A/Hu8KtTBdWRep4Pa1TzVnll6oz468aaMr5xU8+UVtMB50fF/kWvR46tuuYs
	58Chd+73vCaiGog7VWdE5xRZGmoibKMzcMVb4Vb+ViVy+tpAs5Rk7e38HqRma6I/chsLwZI=
X-Received: by 2002:a17:902:fc47:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f5045b8e40mr14643555ad.12.1797322227021;
        Tue, 15 Dec 2026 00:10:27 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm11850075ad.47.2026.12.15.00.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:10:26 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v4 1/4] parse-options: add OPT__JOBS()
Date: Tue, 15 Dec 2026 13:39:58 +0530
Message-ID: <20261215081001.838503-2-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215081001.838503-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261215081001.838503-1-agab0323@gmail.com>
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

"git clone", "git fetch" and "git submodule update" parse -j/--jobs
with OPT_INTEGER(). A negative value makes no sense for any of them,
but only "git submodule update" rejects one, and only after
parse_options() has returned.

Add OPT__JOBS() so that they can share one check that runs while the
command line is parsed. It rejects a negative value, so a caller can
still use a negative initial value to mean that the option was not
given. --no-jobs means one job. With OPT_INTEGER() it sets 0, which
these commands take as one job per CPU.

The long name is always --jobs. The short name is an argument, so
that a command where -j already means something else can still use
the macro. The test helper already uses -j, so it passes 'J'.

The value is read in base 10 and cannot have a unit suffix, as with
OPT_INTEGER() before 8ff1a34bdf (parse-options: support unit factors
in `OPT_INTEGER()`, 2025-04-17). For the commands that are converted
in the following commits, --jobs=010 therefore means 10 jobs again
instead of 8, and --jobs=0x10 and --jobs=1k are errors again.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 .../technical/api-parse-options.adoc          |  8 +++
 parse-options-cb.c                            | 14 +++++
 parse-options.h                               | 10 ++++
 t/helper/test-parse-options.c                 |  3 ++
 t/t0040-parse-options.sh                      | 53 +++++++++++++++++++
 5 files changed, 88 insertions(+)

diff --git a/Documentation/technical/api-parse-options.adoc b/Documentation/technical/api-parse-options.adoc
index c0ebe50e1b..b6c41b3be6 100644
--- a/Documentation/technical/api-parse-options.adoc
+++ b/Documentation/technical/api-parse-options.adoc
@@ -248,6 +248,14 @@ with `flags` set to `0`.
 `OPT__FORCE(&int_var, description, flags)`::
 	Add `-f, --force`.
 
+`OPT__JOBS(short, &int_var, description)`::
+	Add `--jobs=<n>` for a number of parallel jobs, with `short`
+	(usually `'j'`) as its short name. `<n>` must be a non-negative
+	decimal integer that fits into an `int`, and is put into `int_var`.
+	`--no-jobs` sets `int_var` to 1. As negative values are rejected,
+	a negative initial value of `int_var` can be used to tell that the
+	option was not given.
+
 `OPT__QUIET(&int_var, description)`::
 	Add `-q, --quiet`.
 
diff --git a/parse-options-cb.c b/parse-options-cb.c
index 976cc86385..a4a724a865 100644
--- a/parse-options-cb.c
+++ b/parse-options-cb.c
@@ -47,6 +47,20 @@ int parse_opt_expiry_date_cb(const struct option *opt, const char *arg,
 	return 0;
 }
 
+int parse_opt_jobs_cb(const struct option *opt, const char *arg, int unset)
+{
+	int jobs;
+
+	if (unset)
+		jobs = 1;
+	else if (strtol_i(arg, 10, &jobs))
+		return error(_("invalid value for '%s': '%s'"), "--jobs", arg);
+	else if (jobs < 0)
+		return error(_("'%s' cannot be negative"), "--jobs");
+	*(int *)opt->value = jobs;
+	return 0;
+}
+
 int parse_opt_color_flag_cb(const struct option *opt, const char *arg,
 			    int unset)
 {
diff --git a/parse-options.h b/parse-options.h
index 63186eb15a..2b95cd4ae7 100644
--- a/parse-options.h
+++ b/parse-options.h
@@ -648,6 +648,7 @@ struct option *parse_options_concat(const struct option *a, const struct option
 /*----- some often used options -----*/
 int parse_opt_abbrev_cb(const struct option *, const char *, int);
 int parse_opt_expiry_date_cb(const struct option *, const char *, int);
+int parse_opt_jobs_cb(const struct option *, const char *, int);
 int parse_opt_color_flag_cb(const struct option *, const char *, int);
 int parse_opt_verbosity_cb(const struct option *, const char *, int);
 /* value is struct oid_array* */
@@ -695,6 +696,15 @@ int parse_opt_tracking_mode(const struct option *, const char *, int);
 	.flags = PARSE_OPT_OPTARG, \
 	.callback = &parse_opt_abbrev_cb, \
 }
+#define OPT__JOBS(s, v, h) { \
+	.type = OPTION_CALLBACK, \
+	.short_name = (s), \
+	.long_name = "jobs", \
+	.value = (v), \
+	.argh = N_("n"), \
+	.help = (h), \
+	.callback = parse_opt_jobs_cb, \
+}
 #define OPT__SUPER_PREFIX(var) \
 	OPT_STRING_F(0, "super-prefix", (var), N_("prefix"), \
 		N_("prefixed path to initial superproject"), PARSE_OPT_HIDDEN)
diff --git a/t/helper/test-parse-options.c b/t/helper/test-parse-options.c
index 65333da5df..5b688fb592 100644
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
+		OPT__JOBS('J', &jobs, "get a number of jobs"),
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
index b83e597ff4..7ea01153d2 100755
--- a/t/t0040-parse-options.sh
+++ b/t/t0040-parse-options.sh
@@ -26,6 +26,7 @@ usage: test-tool parse-options <options>
     -j <n>                get a integer, too
     -u, --unsigned <n>    get an unsigned integer
     --u16 <n>             get a 16 bit unsigned integer
+    -J, --[no-]jobs <n>   get a number of jobs
     --[no-]set23          set integer to 23
     --mode1               set integer to 1 (cmdmode option)
     --mode2               set integer to 2 (cmdmode option)
@@ -160,12 +161,57 @@ test_expect_success 'OPT_UNSIGNED() 3giga' '
 	check unsigned: 3221225472 -u 3g
 '
 
+test_expect_success 'OPT__JOBS() simple' '
+	check jobs: 8 --jobs=8
+'
+
+test_expect_success 'OPT__JOBS() short' '
+	check jobs: 3 -J 3
+'
+
+test_expect_success 'OPT__JOBS() zero' '
+	check jobs: 0 --jobs=0
+'
+
+test_expect_success 'OPT__JOBS() reads the value in base 10' '
+	check jobs: 10 --jobs=010 &&
+	test_must_fail test-tool parse-options --jobs=0x10 >out 2>err &&
+	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}0x10${SQ}" err &&
+	test_must_be_empty out
+'
+
+test_expect_success 'OPT__JOBS() rejects a unit suffix' '
+	test_must_fail test-tool parse-options --jobs=2k >out 2>err &&
+	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}2k${SQ}" err &&
+	test_must_be_empty out
+'
+
+test_expect_success 'OPT__JOBS() negated' '
+	check jobs: 1 --jobs=8 --no-jobs
+'
+
+test_expect_success 'OPT__JOBS() rejects a negative value' '
+	test_must_fail test-tool parse-options --jobs=-1 >out 2>err &&
+	test_grep "${SQ}--jobs${SQ} cannot be negative" err &&
+	test_must_be_empty out
+'
+
+test_expect_success 'OPT__JOBS() rejects a value that is not an int' '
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
@@ -188,6 +234,7 @@ integer: 1729
 i16: 9000
 unsigned: 16384
 u16: 32768
+jobs: 0
 timestamp: 0
 string: 321
 abbrev: 10
@@ -213,6 +260,7 @@ test_expect_success 'abbreviate to something longer than SHA1 length' '
 	i16: 0
 	unsigned: 0
 	u16: 0
+	jobs: 0
 	timestamp: 0
 	string: (not set)
 	abbrev: 100
@@ -289,6 +337,7 @@ integer: 13
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: 123
 abbrev: 7
@@ -314,6 +363,7 @@ integer: 2
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -383,6 +433,7 @@ integer: 4
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -410,6 +461,7 @@ integer: 23
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -491,6 +543,7 @@ integer: 0
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
-- 
2.56.0

