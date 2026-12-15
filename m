Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322220;
	b=Dbi8oN0aRIiipexiqP1p1PIGoknfZcENputVmdrShZTVSCd1QomCf4v7BQdpLJEczQNM
	 TAbFWyXsIHa+TYcNdNIMcn5rVtCg+Ot5mXm2v84VO9Y2zD4C818F7w0Y2l1N9vD2vbozt
	 r6LJx1haNxRmq65EArUXrOt0ZsN5+vgMeNRDz1AXRBH9TeTFMlxif0pgbLFASnvHlMJGm
	 C74ESUVnZpxR1Jo/nv0TUFn+q6L8pKl/Y7WDynjgx7Luhw/xJnkT77yu9Xqy7P6/TJ1IX
	 A7axtCIyHLmAys1LmwahE2LhM33MxWkQeoBrfjO+VOtZv9TIWDJwRWzLxmM8SF1Cvdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e7p02QOsnSAmDwEugh5dhn4+cOej2Lk5AWuU/gNhIZg=;
	b=hpYraaX6lkR/QG9SUhy+b7ISAgRmLEasEECIbaNbIE1CJG5EphjfM9LZzduHb6BXJQ9i
	 BAkAxsk2E4qot50CFbr40UR2wSZ5fdQNBNiqpPf6tnTFuFXfRYhWv4FBNNxt5UW3jIx7V
	 KDxRK9rGDVLvHvNP0Flt2EM8e1VePrsEWBP/XmCqW64RKrpPoK4SQfIl3Ztum1ZoMZy49
	 b2UnIE+IvqPVCSJcR3L0iR+duPNTglYfNntT7Ge+ezbBO/Wys0LrHYUTeGodetGt0O9xN
	 SJLGGOUqobo0VmLWk4dTjlonl3NXZPRNzZEEEZOJmiWRIs3Di2pkkiOOH1/USCRwk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEmMKmqI;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04570606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04570606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEmMKmqI
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1a4443407so2478785ad.3
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322219; x=1797927019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7p02QOsnSAmDwEugh5dhn4+cOej2Lk5AWuU/gNhIZg=;
        b=KEmMKmqImJ8IsEN7ojDuIuF564aRsgu4ufMJV8/d7iGBcMPB1Nm5XEQf21RyL6RS0F
         9Ln89jP6zQV54y+61JiwD0A/kc6wt7JrKctE5uHX8WM2ykR9SiGXoVD/8FafH59rwbyG
         2FqgIxHJASpuPmN6tSy62PGssNpGhdC4qAtzuCfcA/ReIKDYt0fqQOEidRgTsBSxROuX
         0arhFeU6Tv9omopbyhjdN3WS/5mY4REE2C3jj6zK5FsPV6W88KoyAx4oIwtRxp1o4j3k
         UGwC/f60VGimGA+pMu7XkC1zmS3aL13DxrW9TjEHR/M5kx+hHIqQ3kIlwjPLxEhFoBVr
         bWmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322219; x=1797927019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e7p02QOsnSAmDwEugh5dhn4+cOej2Lk5AWuU/gNhIZg=;
        b=UhmYiBetiBe+sV6vUIYh0R6yy6Z4HcYcxavVR9EhoYtVWa/FzCIYLEJqUIEkysDred
         /ukeocV8I7H84YzFuPoI7Cp2uWMIUS4k9J2roRUN0iJuBOP2U2dEQvTLXBRyYa8m6yKc
         gO25MQoMoBmdJMOz00p6BcylEYucK1BlUA+n+b+zeVmed+izbEH5ZWVtxMPEHuL1dq6C
         fRvK/K+XpUsEsl8JqPAHDukYPN2PcHnMkP4aJTtnIoK6CIGl0Pur80KUatm5Kkl/LFun
         Qj4Q1zchzMlmiKRjAX/COCTCVG4RlwaoMK9lvWO9+5GTVI1wu8x1BgQpticXBsXpNP45
         LeYQ==
X-Gm-Message-State: AB4q+uHTFqGx/B+qHHVPIr/KOOzZ6eGWu6ycvJb1N8UiHWabS3eSRgtc
	wCKSPY/nuGxa8wibzFvemhGRcjELpvX2imqg1fahP2HtTtK7XB81uilC70wRL8Tq
X-Gm-Gg: AZFdTZcY35vsoG3l0zgC92IB5YOEd97LxJMX9ayORKChhcj9ZKsToyYeMQHuRl3I86y
	Sbc1stgXsh1fhrk2+Xpk2Kv4QB+cmKStWwNs1WYjlYqk0182gNbTB5tEDXfpDw9cfeiEuwQsXXL
	EaFcgoFKhFe9JkMgx0UHA4CSDQeTGdzSZ6uEldl0xmgKcqV8SkPQRv2XRG2lja+ir1ntZ56uJnY
	LFIa8RelqnYRNlj9Sv3DBSs0kvg6p1Z2Di2id1PdzZ6UKKLMhAy2libDzIi1tL6T44xE8K8qlVq
	nV/uN576gEsuEf7ZY6d43UF9cqPf8dDZFD6barTXQwBPsv9z+1ntSSybl1Z9n3EeX04cFjrYuGk
	4UlV++2b0LST+IKNQuf2vTtok8wooPXljfa6br9Owe2PU+leBbfHnYYO9owWqAW/sA2Yl5700sB
	fJkcHfpHTydvVKQkHOC2NhYrM7yM5ePzvr8txzXh7vlOhttpChpvfvVQ3BJ4kp19AE+zJDD6EBl
	heaAi+/zjKY4LdLD9eRZ64ObX4gV3Sr5WSEKR8V2OxA9BKYH+PJ6c66dCuxWQiAMtN4mwK/iXBy
	XqBZiiuzRG+1SuaHy4G6TE1HBPQtJSG+x5I4x80xtk2Q5+lCaQ==
X-Received: by 2002:a17:902:cf0d:b0:2f0:22b2:bfec with SMTP id d9443c01a7336-2f4a92cc7fdmr74680745ad.29.1797322219047;
        Tue, 15 Dec 2026 00:10:19 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm11850075ad.47.2026.12.15.00.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:10:18 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v4 0/4] clone, fetch: reject a negative --jobs
Date: Tue, 15 Dec 2026 13:39:57 +0530
Message-ID: <20261215081001.838503-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202171328.805150-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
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

"git clone --recurse-submodules" and "git fetch" do not check --jobs
for a negative value, while "git submodule update --jobs",
"submodule.fetchJobs" and "fetch.parallel" reject one. Following
Junio's suggestion [1], this series adds OPT__JOBS() to the
parse-options API and uses it for clone, fetch and "submodule update".

Changes since v3 [2]:

 - OPT__JOBS() now takes the short option name as its first argument,
   as Junio suggested in [3], and --jobs stays fixed. The three
   callers (clone, fetch and submodule--helper) pass 'j'. The test
   helper passes 'J' and keeps its -j as it is.
 - The log messages are shorter. 2/4 uses Junio's rewrite [4], and
   the other three follow the same pattern.
 - The SYNOPSIS of git-clone(1) now shows the option as
   "[--no-jobs | --jobs <n>]" [4].
 - The log message of 1/4 now says that the value is read in base 10
   without a unit suffix, as OPT_INTEGER() did before v2.50, so that
   "--jobs=010" means 10 jobs again instead of 8 [5]. A new test in
   t0040 checks this.

This is not a fix for a regression in 2.98, so it can wait until
after the release.

[1] https://lore.kernel.org/git/xmqq8q22gget.fsf@gitster.g/
[2] https://lore.kernel.org/git/20261212115016.213564-1-agab0323@gmail.com/
[3] https://lore.kernel.org/git/xmqqld5r3v69.fsf@gitster.g/
[4] https://lore.kernel.org/git/xmqqecblj6g2.fsf@gitster.g/
[5] https://lore.kernel.org/git/xmqqa4m8haaa.fsf@gitster.g/

Abhishek Agarwal (4):
  parse-options: add OPT__JOBS()
  clone: reject a negative --jobs before cloning
  fetch: reject a negative --jobs
  submodule--helper: use OPT__JOBS() for "update --jobs"

 Documentation/fetch-options.adoc              |  2 +
 Documentation/git-clone.adoc                  |  5 +-
 .../technical/api-parse-options.adoc          |  8 +++
 builtin/clone.c                               |  4 +-
 builtin/fetch.c                               |  4 +-
 builtin/submodule--helper.c                   |  5 +-
 parse-options-cb.c                            | 14 +++++
 parse-options.h                               | 10 ++++
 t/helper/test-parse-options.c                 |  3 ++
 t/t0040-parse-options.sh                      | 53 +++++++++++++++++++
 t/t5514-fetch-multiple.sh                     |  8 +++
 t/t5526-fetch-submodules.sh                   |  9 ++++
 t/t7406-submodule-update.sh                   | 17 ++++++
 13 files changed, 133 insertions(+), 9 deletions(-)

Range-diff against v3:
1:  eb2c77ab2b ! 1:  aa34fef391 parse-options: add OPT__JOBS()
    @@ Metadata
      ## Commit message ##
         parse-options: add OPT__JOBS()
     
    -    "git clone", "git fetch" and "git submodule update" each have a
    -    -j/--jobs option for the number of parallel jobs, and parse it with
    -    OPT_INTEGER(). A negative value makes no sense for any of them.
    -    "git submodule update" rejects one after parsing the command line,
    -    while "git clone" and "git fetch" do not check it at all. The next two
    -    commits have the details.
    +    "git clone", "git fetch" and "git submodule update" parse -j/--jobs
    +    with OPT_INTEGER(). A negative value makes no sense for any of them,
    +    but only "git submodule update" rejects one, and only after
    +    parse_options() has returned.
     
    -    Add OPT__JOBS() for such options, so that they can share one check
    -    while the command line is parsed. Like the other OPT__*() macros, it
    -    always uses the same names, "-j" and "--jobs", as all three commands
    -    do.
    +    Add OPT__JOBS() so that they can share one check that runs while the
    +    command line is parsed. It rejects a negative value, so a caller can
    +    still use a negative initial value to mean that the option was not
    +    given. --no-jobs means one job. With OPT_INTEGER() it sets 0, which
    +    these commands take as one job per CPU.
     
    -    It takes a non-negative decimal integer, parsed with strtol_i().
    -    Unlike OPT_INTEGER(), it does not accept a 'k', 'm' or 'g' suffix, so
    -    "--jobs=1k" gives an error instead of 1024 jobs. As negative values
    -    are rejected, a negative initial value can still mean that the option
    -    was not given, as -1 does in clone and fetch.
    +    The long name is always --jobs. The short name is an argument, so
    +    that a command where -j already means something else can still use
    +    the macro. The test helper already uses -j, so it passes 'J'.
     
    -    "--no-jobs" sets the value to 1, i.e. no parallel jobs. OPT_INTEGER()
    -    sets 0 for it instead, which all three commands take as one job per
    -    CPU, the opposite of what "--no-jobs" says.
    -
    -    The value is stored in an int rather than an unsigned int, as the
    -    callers keep the number of jobs in int variables, and being able to
    -    ask for more than INT_MAX jobs would make no practical difference.
    -    The error messages are the ones that "git submodule update --jobs"
    -    and many other options already use, so there is nothing new to
    -    translate.
    -
    -    The test helper had "-j" as a second way to set the integer that "-i"
    -    sets. Move that to "-J", so that OPT__JOBS() can be tested there.
    +    The value is read in base 10 and cannot have a unit suffix, as with
    +    OPT_INTEGER() before 8ff1a34bdf (parse-options: support unit factors
    +    in `OPT_INTEGER()`, 2025-04-17). For the commands that are converted
    +    in the following commits, --jobs=010 therefore means 10 jobs again
    +    instead of 8, and --jobs=0x10 and --jobs=1k are errors again.
     
         Suggested-by: Junio C Hamano <gitster@pobox.com>
         Helped-by: Patrick Steinhardt <ps@pks.im>
    @@ Documentation/technical/api-parse-options.adoc: with `flags` set to `0`.
      `OPT__FORCE(&int_var, description, flags)`::
      	Add `-f, --force`.
      
    -+`OPT__JOBS(&int_var, description)`::
    -+	Add `-j, --jobs=<n>` for a number of parallel jobs. `<n>` must be
    -+	a non-negative decimal integer that fits into an `int`, and is put
    -+	into `int_var`. `--no-jobs` sets `int_var` to 1. As negative values
    -+	are rejected, a negative initial value of `int_var` can be used to
    -+	tell that the option was not given.
    ++`OPT__JOBS(short, &int_var, description)`::
    ++	Add `--jobs=<n>` for a number of parallel jobs, with `short`
    ++	(usually `'j'`) as its short name. `<n>` must be a non-negative
    ++	decimal integer that fits into an `int`, and is put into `int_var`.
    ++	`--no-jobs` sets `int_var` to 1. As negative values are rejected,
    ++	a negative initial value of `int_var` can be used to tell that the
    ++	option was not given.
     +
      `OPT__QUIET(&int_var, description)`::
      	Add `-q, --quiet`.
    @@ parse-options.h: int parse_opt_tracking_mode(const struct option *, const char *
      	.flags = PARSE_OPT_OPTARG, \
      	.callback = &parse_opt_abbrev_cb, \
      }
    -+#define OPT__JOBS(var, h) { \
    ++#define OPT__JOBS(s, v, h) { \
     +	.type = OPTION_CALLBACK, \
    -+	.short_name = 'j', \
    ++	.short_name = (s), \
     +	.long_name = "jobs", \
    -+	.value = (var), \
    ++	.value = (v), \
     +	.argh = N_("n"), \
     +	.help = (h), \
     +	.callback = parse_opt_jobs_cb, \
    @@ t/helper/test-parse-options.c
      static int abbrev = 7;
      static int verbose = -1; /* unspecified */
     @@ t/helper/test-parse-options.c: int cmd__parse_options(int argc, const char **argv)
    - 		OPT_GROUP(""),
    - 		OPT_INTEGER('i', "integer", &integer, "get a integer"),
    - 		OPT_INTEGER(0, "i16", &i16, "get a 16 bit integer"),
    --		OPT_INTEGER('j', NULL, &integer, "get a integer, too"),
    -+		OPT_INTEGER('J', NULL, &integer, "get a integer, too"),
    + 		OPT_INTEGER('j', NULL, &integer, "get a integer, too"),
      		OPT_UNSIGNED('u', "unsigned", &unsigned_integer, "get an unsigned integer"),
      		OPT_UNSIGNED(0, "u16", &u16, "get a 16 bit unsigned integer"),
    -+		OPT__JOBS(&jobs, "get a number of jobs"),
    ++		OPT__JOBS('J', &jobs, "get a number of jobs"),
      		OPT_SET_INT(0, "set23", &integer, "set integer to 23", 23),
      		OPT_CMDMODE(0, "mode1", &integer, "set integer to 1 (cmdmode option)", 1),
      		OPT_CMDMODE(0, "mode2", &integer, "set integer to 2 (cmdmode option)", 2),
    @@ t/helper/test-parse-options.c: int cmd__parse_options(int argc, const char **arg
     
      ## t/t0040-parse-options.sh ##
     @@ t/t0040-parse-options.sh: usage: test-tool parse-options <options>
    -     -i, --[no-]integer <n>
    -                           get a integer
    -     --[no-]i16 <n>        get a 16 bit integer
    --    -j <n>                get a integer, too
    -+    -J <n>                get a integer, too
    +     -j <n>                get a integer, too
          -u, --unsigned <n>    get an unsigned integer
          --u16 <n>             get a 16 bit unsigned integer
    -+    -j, --[no-]jobs <n>   get a number of jobs
    ++    -J, --[no-]jobs <n>   get a number of jobs
          --[no-]set23          set integer to 23
          --mode1               set integer to 1 (cmdmode option)
          --mode2               set integer to 2 (cmdmode option)
    @@ t/t0040-parse-options.sh: test_expect_success 'OPT_UNSIGNED() 3giga' '
     +'
     +
     +test_expect_success 'OPT__JOBS() short' '
    -+	check jobs: 3 -j 3
    ++	check jobs: 3 -J 3
     +'
     +
     +test_expect_success 'OPT__JOBS() zero' '
     +	check jobs: 0 --jobs=0
     +'
     +
    ++test_expect_success 'OPT__JOBS() reads the value in base 10' '
    ++	check jobs: 10 --jobs=010 &&
    ++	test_must_fail test-tool parse-options --jobs=0x10 >out 2>err &&
    ++	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}0x10${SQ}" err &&
    ++	test_must_be_empty out
    ++'
    ++
     +test_expect_success 'OPT__JOBS() rejects a unit suffix' '
     +	test_must_fail test-tool parse-options --jobs=2k >out 2>err &&
     +	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}2k${SQ}" err &&
    @@ t/t0040-parse-options.sh: integer: 13
      timestamp: 0
      string: 123
      abbrev: 7
    -@@ t/t0040-parse-options.sh: arg 02: --boolean
    - EOF
    - 
    - test_expect_success 'intermingled arguments' '
    --	test-tool parse-options a1 --string 123 b1 --boolean -j 13 -- --boolean \
    -+	test-tool parse-options a1 --string 123 b1 --boolean -J 13 -- --boolean \
    - 		>output 2>output.err &&
    - 	test_must_be_empty output.err &&
    - 	test_cmp expect output
     @@ t/t0040-parse-options.sh: integer: 2
      i16: 0
      unsigned: 0
2:  5d5ff10559 ! 2:  27b090bc5d clone: reject a negative --jobs before cloning
    @@ Metadata
      ## Commit message ##
         clone: reject a negative --jobs before cloning
     
    -    "git clone --recurse-submodules --jobs=<n>" passes "--jobs=<n>" on to
    -    "git submodule update", but only when <n> is not -1, because max_jobs
    -    starts at -1 to mean that the option was not given. So "--jobs=-1" is
    -    dropped without a word and the submodules are fetched with the default
    -    number of jobs, while "--jobs=-2" is passed on and rejected by
    -    "submodule update". That happens only after the superproject has been
    -    cloned, so the user waits for the whole clone and is left with one
    -    whose submodules are not checked out.
    +    "git clone --recurse-submodules" uses -1 as the unset sentinel for
    +    --jobs, so --jobs=-1 is silently ignored and other negative values
    +    fail in "git submodule update" only after cloning the superproject.
     
    -    Parse the option with OPT__JOBS(), which rejects a negative value, like
    -    "git submodule update --jobs" and "submodule.fetchJobs" already do.
    -    The error now comes before anything is cloned, and -1 can again only
    -    mean that the option was not given.
    -
    -    Two other things change as well. "--no-jobs" now means one job. It
    -    used to be passed on as "--jobs=0". Since 5d6ad3960b (submodule--helper:
    -    check 'update --jobs' like submodule.fetchJobs, 2026-11-20),
    -    "git submodule update" takes that as one job per CPU; from v2.39 until
    -    then, it failed with a BUG(). And a value with a 'k', 'm' or 'g'
    -    suffix is now rejected like any other value that is not a plain
    -    number, with the "invalid value for" message that other options
    -    already use. Say what "--no-jobs" does in git-clone(1).
    +    Parse --jobs with OPT__JOBS() to reject negative values (and unit
    +    suffixes) up front and make --no-jobs mean one job instead of passing
    +    --jobs=0 (one job per CPU).  Document --no-jobs in git-clone(1).
     
         Reported-by: Junio C Hamano <gitster@pobox.com>
     
      ## Documentation/git-clone.adoc ##
    +@@ Documentation/git-clone.adoc: git clone [--template=<template-directory>]
    + 	  [--dissociate] [--separate-git-dir <git-dir>]
    + 	  [--depth <depth>] [--[no-]single-branch] [--[no-]tags]
    + 	  [--recurse-submodules[=<pathspec>]] [--[no-]shallow-submodules]
    +-	  [--[no-]remote-submodules] [--jobs <n>] [--sparse] [--[no-]reject-shallow]
    ++	  [--[no-]remote-submodules] [--no-jobs | --jobs <n>]
    ++	  [--sparse] [--[no-]reject-shallow]
    + 	  [--filter=<filter-spec> [--also-filter-submodules]] [--] <repository>
    + 	  [<directory>]
    + 
     @@ Documentation/git-clone.adoc: repository uses a non-default object storage.
      
      `-j<n>`::
    @@ builtin/clone.c: int cmd_clone(int argc,
      		OPT_ALIAS(0, "recursive", "recurse-submodules"),
     -		OPT_INTEGER('j', "jobs", &max_jobs,
     -			    N_("number of submodules cloned in parallel")),
    -+		OPT__JOBS(&max_jobs,
    ++		OPT__JOBS('j', &max_jobs,
     +			  N_("number of submodules cloned in parallel")),
      		OPT_STRING(0, "template", &option_template, N_("template-directory"),
      			   N_("directory from which templates will be used")),
3:  093ec39b22 ! 3:  bb4e944d87 fetch: reject a negative --jobs
    @@ Metadata
      ## Commit message ##
         fetch: reject a negative --jobs
     
    -    "git fetch" starts max_jobs at -1 to mean that "--jobs" was not given,
    -    and both places that use it, fetching from several remotes and
    -    fetching submodules, replace any negative value with "fetch.parallel"
    -    or "submodule.fetchJobs", or with one job when neither is set. So
    -    "--jobs=-1", "--jobs=-5" and the like are accepted without a word,
    -    even though both of those configuration variables reject a negative
    -    value. "git pull" passes "--jobs" on to "git fetch" and behaves the
    -    same way.
    +    "git fetch" uses -1 as the unset sentinel for --jobs and treats any
    +    negative value as unset, so --jobs=-5 is silently ignored in favor of
    +    submodule.fetchJobs or fetch.parallel, even though both of them
    +    reject a negative value. "git pull" passes --jobs on to "git fetch"
    +    and behaves the same way.
     
    -    Parse the option with OPT__JOBS(), as "git clone" now does, so that a
    -    negative value is rejected while the command line is parsed.
    -
    -    As in "git clone", "--no-jobs" now means one job, and a value with a
    -    'k', 'm' or 'g' suffix is rejected. "--no-jobs" used to mean the same
    -    as "--jobs=0", which "git fetch" takes as one job per CPU since
    -    c39952b925 (fetch: choose a sensible default with --jobs=0 again,
    -    2023-02-20). Say what "--no-jobs" does in the documentation that
    -    git-fetch(1) and git-pull(1) share.
    +    Parse --jobs with OPT__JOBS() to reject negative values (and unit
    +    suffixes) up front and make --no-jobs mean one job instead of
    +    --jobs=0 (one job per CPU). Document --no-jobs in the part of the
    +    manual that git-fetch(1) and git-pull(1) share.
     
      ## Documentation/fetch-options.adoc ##
     @@ Documentation/fetch-options.adoc: endif::git-pull[]
    @@ builtin/fetch.c: int cmd_fetch(int argc,
      			    N_("do not fetch all tags (--no-tags)"), TAGS_UNSET),
     -		OPT_INTEGER('j', "jobs", &max_jobs,
     -			    N_("number of submodules fetched in parallel")),
    -+		OPT__JOBS(&max_jobs,
    ++		OPT__JOBS('j', &max_jobs,
     +			  N_("number of submodules fetched in parallel")),
      		OPT_BOOL(0, "prefetch", &prefetch,
      			 N_("modify the refspec to place all refs within refs/prefetch/")),
4:  577515dc15 ! 4:  b40409cb4a submodule--helper: use OPT__JOBS() for "update --jobs"
    @@ Metadata
      ## Commit message ##
         submodule--helper: use OPT__JOBS() for "update --jobs"
     
    -    "git submodule update --jobs" is parsed with OPT_INTEGER(), and a
    -    negative value is rejected after parse_options() has returned. Parse
    -    it with OPT__JOBS() instead, like "git clone" and "git fetch" now do,
    -    so that the check happens while the command line is parsed.
    +    "git submodule update" parses --jobs with OPT_INTEGER() and has its
    +    own check for a negative value after parse_options() has returned.
     
    -    The message for a negative value stays the same, except that it now
    -    starts with "error:" instead of "fatal:", and git exits with 129
    -    instead of 128, as for other mistakes on the command line. A value
    -    that is not a number, or that has a 'k', 'm' or 'g' suffix, is now
    -    rejected with the "invalid value for" message, as in "git clone" and
    -    "git fetch". "--no-jobs" now means one job here, too, but users do not
    -    see that, as git-submodule.sh does not accept "--no-jobs" and
    -    "git clone" passes a number.
    +    Parse --jobs with OPT__JOBS(), like "git clone" and "git fetch" now
    +    do, and drop that check. It is not needed for submodule.fetchJobs
    +    either, as parse_submodule_fetchjobs() dies on a negative value. A
    +    negative --jobs is now a usage error with exit code 129 instead of
    +    128, and unit suffixes are rejected.
     
    -    The check after parsing can go: "submodule.fetchJobs", which is read
    -    before the command line is parsed, cannot give a negative value
    -    either, as parse_submodule_fetchjobs() dies on one.
    +    --no-jobs now means one job here as well. There is nothing to
    +    document, as git-submodule.sh does not accept --no-jobs.
     
      ## builtin/submodule--helper.c ##
     @@ builtin/submodule--helper.c: static int module_update(int argc, const char **argv, const char *prefix,
    @@ builtin/submodule--helper.c: static int module_update(int argc, const char **arg
      			      "specified number of revisions")),
     -		OPT_INTEGER('j', "jobs", &opt.max_jobs,
     -			    N_("parallel jobs")),
    -+		OPT__JOBS(&opt.max_jobs, N_("parallel jobs")),
    ++		OPT__JOBS('j', &opt.max_jobs, N_("parallel jobs")),
      		OPT_BOOL(0, "recommend-shallow", &opt.recommend_shallow,
      			    N_("whether the initial clone should follow the shallow recommendation")),
      		OPT__QUIET(&opt.quiet, N_("don't print cloning progress")),

base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
2.56.0

