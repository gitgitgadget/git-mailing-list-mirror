Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275995;
	b=THU15zMP/eDxenJqvVjr/PZk9fJMytN5vhDCfo0V/RHjJGWMTgnBQxPaiCrC23UbaSEX
	 QdRmXDydwvN592EXwfvb7Dfwx5/X2gHUWtylFNlf2M0TK/OQa4kmT3WpiZCezW0hfw2yw
	 Xh5mfz2vSX4tAuaDPNVEw7cFAG1yZICxu9uFe6DIXOoaAfbPF0QHMeVzNpXINY6p6RLpT
	 7E78nzZ+WPtGG9HfeDGrG56mDc2AFVPhPTC30hMivJg8b4ATYo0VuEIVpSMSYWkOopl5q
	 w27s8COKWFhXO3MI/jejOvHxpc99Qkd8ulgDO7wS+N35u/V13QInXPI7WwdJRFVBGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mFHfjIxKIP4fcxCnGK7BeNaOJwOOxcHp3HgNUGdy6eI=;
	b=1RQCLNG6bQno/ORjM4fEw9z8qOOqm+OFWflhpIkYgLB4lFVqUCkNLEThBxpmlq0YOQTS
	 zVh/aa6hH+vjRVF33Rau+xm7pLYMPuEwAd2dTV0ZsaWRTxJ7R8vOrMHx5ugbNybThyUmT
	 /mCGxQF4yCZBjs/8z4M726PkfJzEeEyXtgnnWa4q9H72fV9Lf5k8qlCq2jJ6wHIvmWmxK
	 kEgb86aAFUKXlTsh/1y5AIr0XWDFdZ/HiZjtY1ZuQ3dM2pFpxCCPfYJwmkGCIxi3G35++
	 TUAs/AEWAiGWpnM2N38xCjqWk/7KjzBH5/QuHA9pjmex9Ku9OHtpVMsz2yXKK7gz/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCcCEnHd;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6472606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 19:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6472606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCcCEnHd
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so9140291eec.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 11:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275994; x=1797880794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFHfjIxKIP4fcxCnGK7BeNaOJwOOxcHp3HgNUGdy6eI=;
        b=sCcCEnHdlguEGbgOlH5gU+UyEf36Hehl/XTDtjIS538NhVljt8ExQWX9BjG/2yujAi
         trUkgDBQm28uI1CEyb6n8ok09fQAj+qUq5DFTxeTAN3VBrAk3And4wnMJXhgLrIy8kyo
         Ye/7gu6to8kYkTK/75hUmu7tgp8sjfHPSlcUtZaIz9ldWW71mN3sV17xjV6rXca1QHJH
         XjtryImjBoe6KMTtOgEZnQTB4bC+abdpabVnXRFNgyYXpQmgjSGQSFw3bqH+bno0ptby
         fCpyv1dJ24mkTiy+E0wSkYCK386cvJhvyoDv9imPTAxAWT9PaZ31giE76bKc3z83/lPa
         KuBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275994; x=1797880794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mFHfjIxKIP4fcxCnGK7BeNaOJwOOxcHp3HgNUGdy6eI=;
        b=Z5mJEusSm96upbW5COwk8grl3P4hQ/gZP7JjkchZilu62Wa4quvivLJNkK1jiok8fV
         MAZfJJlWHqxtv1KcYQ+uePL1HwlNVefvkbWP1MgDTFLyHynf7EIgzhZ5WOj7CJM/dh1V
         uuA/xwQh3OynO5o6qz7l0DNq6S78J8p5UEnVy+0GoMrBL5v9/wmTW8KU/eLPG40vimkt
         joekXQ5TnKNLaWTXpjC7HBnStZehj08RrT2ygnLitH8RJhrTNA7II/QlTbryzUVijWMm
         42c/O8FMggFsOk8SKb2/OxTrigj4QuyzYQfUKQgqzS/iqHUhL5M+Z9IZhgCIiQ2wedOm
         bRSQ==
X-Gm-Message-State: APuU4Z9ncV3M2/6+krQIGWwEnS0cx5aoBHB0A+cO0UMzAWe6SsiWaLog
	akjWSWf0UcEWdQjapJg+ym0/kZA8ccdMIgsdWrp4PsBiSu+tSj+nYCiMcKPhWa6x
X-Gm-Gg: AZFdTZfv6yDBBNh+1RZRiygyAn/EUb524LAq7sab+skjTpG/WtaLjTPS5M8URmB3MoG
	qRe4sheLqQQGePw6KpgjV2IROPGMaMEk9NIb9lLWo7A+mGB9ZIwbhHOEeoe0t3akXJPJz+XIftE
	xJl6s0WABjzE1CWoJyMgHo0DTBcqDYm+4ya1XI3MiZgoGJarNCpLpdCKWDsKrH44kh4F+YNoVDj
	9eWch6/uLFAYfQL2XAQhPmQaXMGyklB2UptkIqdiJMKSnN4a//UDT3r1J3SQZRKUDE5hdLLI334
	YQj8Vafj0PZB/5uLEWv4/C+2FGYseTeIleOHAnde2CtUlRV29VeaYT6H4AmUI9qe8D9CgOe1PSk
	QIh7Iip+7qO03eQk6GgdixwjWpZxgLS0Mbejt6h1W/Zr1wyBnr3iyi9KIPZdJTN/CkY3+5Q5cOj
	n7olfJINNkdvu39NBtnY0DRx7/bqOhGEpzlZ/Q1uojgntbSCvLOtYmGPQORbJrWOnqBkcPq0Kwf
	gpswE0c1Np/+qxy1NrQtop4qc6E8A5b80e70BbGnD7SgR7ojGsQdYnx3Rkga40e5HAZcEtc5l5H
	/xjJvXRFgylZK5PPtDVd+2q/lXxlIQf8ZA5KK1dIL0dE61amKjSf3Vtwcx54Mt+BBGshMi14kCa
	L8KSMu8BBPeDELtEbEwQI+A==
X-Received: by 2002:a05:7300:8cac:b0:389:acac:40f1 with SMTP id 5a478bee46e88-389fc95fad6mr8892477eec.29.1797275993711;
        Mon, 14 Dec 2026 11:19:53 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:fd19:93a2:25f:4678])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm29159353eec.29.2026.12.14.11.19.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 11:19:52 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v5] mktree, bisect, remote: load the default config
Date: Mon, 14 Dec 2026 11:19:51 -0800
Message-Id: <20261214191951.33044-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261210181652.48062-1-amanganapathy@gmail.com>
References: <20261210181652.48062-1-amanganapathy@gmail.com>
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

git mktree, git bisect, and git remote don't call git_default_config()
when they run, so they ignore the core.fsync setting. They use the
built-in default, which doesn't sync loose objects or refs.

After a crash, the objects and refs these commands wrote can end up
empty despite a user specifying with core.fsync=all that they would
like everything synced. In particular, with git mktree, "git status"
can fail with "loose object ... is corrupt", and with git bisect,
"git bisect reset" can fail with "fatal: bad object refs/bisect/bad".

Fix this by having these three commands call git_default_config().

Helped-by: Junio C Hamano <gitster@pobox.com>
Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
Changes since v4:
 - t1010 uses core.fsync=objects instead of loose-object, so the test
   does not depend on the object backend

Range-diff against v4:
1:  44384062cb ! 1:  ebc2c5045a mktree, bisect, remote: load the default config
    @@ t/t1010-mktree.sh: test_expect_success PIPE 'mktree --batch survives a concurren
     +	printf "100644 blob %s\tafter\n" "$blob" >input &&
     +	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
     +	GIT_TEST_FSYNC=true \
    -+		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
    ++		git -c core.fsync=objects -c core.fsyncMethod=fsync \
     +		mktree <input &&
     +	test_grep ! hardware-flush before.txt &&
     +	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt

 builtin/bisect.c            |  4 ++++
 builtin/mktree.c            |  3 +++
 builtin/remote.c            |  2 ++
 t/t1010-mktree.sh           | 17 +++++++++++++++++
 t/t5505-remote.sh           | 18 ++++++++++++++++++
 t/t6030-bisect-porcelain.sh | 17 +++++++++++++++++
 6 files changed, 61 insertions(+)

diff --git a/builtin/bisect.c b/builtin/bisect.c
index 1cfb8a794b..9bb886a9bf 100644
--- a/builtin/bisect.c
+++ b/builtin/bisect.c
@@ -2,6 +2,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "builtin.h"
+#include "config.h"
 #include "copy.h"
 #include "environment.h"
 #include "gettext.h"
@@ -1615,6 +1616,9 @@ int cmd_bisect(int argc,
 		OPT_SUBCOMMAND("run", &fn, cmd_bisect__run),
 		OPT_END()
 	};
+
+	repo_config(repo, git_default_config, NULL);
+
 	argc = parse_options(argc, argv, prefix, options, git_bisect_usage,
 			     PARSE_OPT_SUBCOMMAND_OPTIONAL);
 
diff --git a/builtin/mktree.c b/builtin/mktree.c
index 45ae2af3b5..1b4d9d8ccc 100644
--- a/builtin/mktree.c
+++ b/builtin/mktree.c
@@ -4,6 +4,7 @@
  * Copyright (c) Junio C Hamano, 2006, 2009
  */
 #include "builtin.h"
+#include "config.h"
 #include "gettext.h"
 #include "hex.h"
 #include "quote.h"
@@ -170,6 +171,8 @@ int cmd_mktree(int ac,
 		OPT_END()
 	};
 
+	repo_config(repo, git_default_config, NULL);
+
 	ac = parse_options(ac, av, prefix, option, mktree_usage, 0);
 	getline_fn = nul_term_line ? strbuf_getline_nul : strbuf_getline_lf;
 
diff --git a/builtin/remote.c b/builtin/remote.c
index fb7e5b114f..e53e9db3fa 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -1952,6 +1952,8 @@ int cmd_remote(int argc,
 		OPT_END()
 	};
 
+	repo_config(repo, git_default_config, NULL);
+
 	argc = parse_options(argc, argv, prefix, options, builtin_remote_usage,
 			     PARSE_OPT_SUBCOMMAND_OPTIONAL);
 
diff --git a/t/t1010-mktree.sh b/t/t1010-mktree.sh
index cecba55d45..f0a3c78423 100755
--- a/t/t1010-mktree.sh
+++ b/t/t1010-mktree.sh
@@ -117,4 +117,21 @@ test_expect_success PIPE 'mktree --batch survives a concurrent repack retiring a
 	)
 '
 
+test_expect_success 'mktree syncs the tree' '
+	test_when_finished "rm -f input before.txt after.txt" &&
+	blob=$(echo sync | git hash-object -w --stdin) &&
+	printf "100644 blob %s\tbefore\n" "$blob" >input &&
+	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
+	GIT_TEST_FSYNC=true \
+		git -c core.fsync=none -c core.fsyncMethod=fsync \
+		mktree <input &&
+	printf "100644 blob %s\tafter\n" "$blob" >input &&
+	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
+	GIT_TEST_FSYNC=true \
+		git -c core.fsync=objects -c core.fsyncMethod=fsync \
+		mktree <input &&
+	test_grep ! hardware-flush before.txt &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
+'
+
 test_done
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index 8b4c7006ec..4b80c3f014 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -1883,4 +1883,22 @@ test_expect_success 'rename moves around the reflog' '
 	test_cmp expect reflog-entries-new
 '
 
+test_expect_success 'remote rename syncs the renamed refs' '
+	test_when_finished "rm -rf fsync before.txt after.txt" &&
+	git init fsync &&
+	test_commit -C fsync one &&
+	git -C fsync remote add origin ../nowhere &&
+	git -C fsync update-ref refs/remotes/origin/main HEAD &&
+	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
+	GIT_TEST_FSYNC=true \
+		git -C fsync -c core.fsync=none -c core.fsyncMethod=fsync \
+		remote rename origin upstream &&
+	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
+	GIT_TEST_FSYNC=true \
+		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
+		remote rename upstream origin &&
+	test_grep ! hardware-flush before.txt &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
+'
+
 test_done
diff --git a/t/t6030-bisect-porcelain.sh b/t/t6030-bisect-porcelain.sh
index d5e7987f56..3c44c86827 100755
--- a/t/t6030-bisect-porcelain.sh
+++ b/t/t6030-bisect-porcelain.sh
@@ -1392,4 +1392,21 @@ test_expect_success 'verify correct error message' '
 	test_grep "git bisect good.*exited with error code" error
 '
 
+test_expect_success 'bisect syncs its refs' '
+	test_when_finished "git bisect reset && rm -f before.txt after.txt" &&
+	git bisect start &&
+	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
+	GIT_TEST_FSYNC=true \
+		git -c core.fsync=none -c core.fsyncMethod=fsync \
+		bisect bad &&
+	git bisect reset &&
+	git bisect start &&
+	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
+	GIT_TEST_FSYNC=true \
+		git -c core.fsync=reference -c core.fsyncMethod=fsync \
+		bisect bad &&
+	test_grep ! hardware-flush before.txt &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
+'
+
 test_done
-- 
2.39.5 (Apple Git-154)

