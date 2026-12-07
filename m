Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619802;
	b=vyDdVRTxQAkWBbtMbwO8GEpL9WgpjUlED0RpJjUHquAvUsSW8ZHqvC4AIm9FjMqwFVVA
	 f4m7WSEtRcgc1HutnO++tWUPWh+C90MAdyIIO9akVqkYQ3KJteqzPkUJyS7R7Dhcc9wwC
	 oEkejuFqyzURuRKo4hdxBS25HSTZ/3FnJwyiHeyD2sBdeAQO9AOI580AloKaK1FHcUe8b
	 zL/G0osD8/mvT7tjETN7ch1FxRYoP1hbvor+K5hMKPFqp4zWXyVIzN2qdokbFElq6ivUU
	 lkPXXZQ+rp0ZO9EE98uiM95s0S26EWk1bsgke74nhay1kLmuBmP69rQOKXXRQoxmZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6HNlAv4R2IYb9iBDa8XdmYV6+N333/yyF2jL5edBV3E=;
	b=IW9QXpYrmGZ/oRoE+dfcXxq6HAmn9aKCbrl809m/oWXRMRBFku1mjTtkYK5+qGHSJY42
	 Qlrqx/tmZR7fusGfP8h/dutCxuqRNy1ribSCYLrmae3AIqkS8Yy1wdE0mCPAeIRJaBMzG
	 ZoaFtMAu0vKSI9SpUxt/xlwWQTR4mT2lRdcCC9hIhTpGiS+EnDifT7iIsO+TgFh3J+I3Z
	 +3SatTnx+dDHLwB0S7CvqH7g0XlhCnOnBqAkJHiO2zikxEGoCg+15XNjXs1XOBfBoFnJO
	 DgvVmfW9yOFAinSSk6w+B0anUaDhtqJVMyP9Xv08oq0iL4L0eK57+btLbLzhTMYStkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhbDZ8ww;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E543606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 05:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E543606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhbDZ8ww
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf7625cso3674315eec.0
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 21:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619801; x=1797224601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6HNlAv4R2IYb9iBDa8XdmYV6+N333/yyF2jL5edBV3E=;
        b=GhbDZ8wwJDKDL94NyklwCi8SdfoKYT5rl02+2Xp0SgWYdjHVIVUv8osxuWjEhyXqqs
         4HHNitbHaFePDaO7OuREujEaiY72mJquIz2ijyNbfyBlq2gk3r4oJWVm4fo7h8Pmp+a6
         gplPJtlzns0+IJC8mjZ6nTTr4/OlWHVKmQD4GR/EAe8PWCTp7qLOS3EO4UgdisNDXYE0
         clHkuR+X7lAQ1eVzOFLCh5kZkSGx48jxUtXbmcdR9R5ARwqJ+MrMkAUI6X7o5CQZQDkh
         066RWBsJ+exASBEGSFICSuuYq68zGM0iR5YI/TCZylZGT6AMwOmYarJRGN1LvmyL0fGS
         pXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619801; x=1797224601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6HNlAv4R2IYb9iBDa8XdmYV6+N333/yyF2jL5edBV3E=;
        b=S1jauEEmwizgshAJyPx4gmEWGfJrzJbR8HXA7dYUe6StTmDNlBTkFifJAG8Xkvoxeh
         JHOXvp/+1vR2NOAHYAi0paY3q1aRtaSWrPt5DmFWrWsC84hCsjhwF9354kPsOpTgQSSx
         +zXX7cZKpv5JVgs4nU0XmFb9WVB9WzgUfQVtDzUmHZ2NQpRoTJeazfYYfHE382JE/zjG
         UgJrQJfDPoCslRPSE9Y0stR3rqji2gf/5qq0IfclcjnfD6XHsyxAYjIBuHwAWHfxBJYq
         ouvpGKx/FOlFLeq8iQxq9yb8fB2OlsNBBmrGCkxoopvQ25xLKLa9hPxrh781GzkZ9eWl
         H3gA==
X-Gm-Message-State: AB4q+uFbokoC5+oH+VYMSXKeg6VtKVzmty7p8ChKINspY1O5TCm+Q2+t
	jtI9411RhxFyBfF4qydTXB4Bx2l192AWgeVqLqwJ64rxn4ouqj4FfMrgwjT+3KXl
X-Gm-Gg: AZFdTZcOBCD7rblLuOx4pDBrRMl2XSw/r7hfwRUeyKPnXaUYTGTvcsOxBytzdhz8WTl
	zzh5nxbs9DI3IZwOYjyUOv4CR4QRyb105pB2VGyFJBLpWDKDeq6XPNjDTN17EWLFh7X6WanI/x9
	1HZuVn9Vj8J0Psc+niVnRQj6Zq+r6GaAvmFEUvW8EZYQW5osg5JjCV62a27xjg+vRBAtYHf3vVJ
	9mWSfPxi0bxu30/9TdVKYQcWVxxw7Z3r1pr6WScoe6vWzqJC0EIr7Yk11vHvUx5YL73PM4uCuTN
	9+6Lu4L7da3iUQW1yFTsMuKaOPXYjchY9+GBDGgmy0RK3pElHwNXxqnP52NxJ3wllvJ2hzEQ2ik
	6UeVAzrd8kO/qkQASlJRnvXKDvXiz4GmGKsxRg94iXDxLvGAhCHuVRqusfIfAdUmj7KzF0td5Yx
	Ko2APOoqrsa44Oe15cwx5/J/+qE8QI4ulmhQSImY02LIXRkuDYRO+mUR2PF3zRtwfnufGS7wvvl
	/eaNMUWD0Y9cg5p9RgdWk8cUicMse7bq9bFKhRHhVuXJULi1f9R1KKFNJr1OhYImBBAas+IE0Mv
	nVKBHEpXiqN7ZB1KgZR3bNWk7HoJMnkj6yO6hOb78O++8bXtVTGQGM62omxa9Ny+6d/0+ZzO232
	oWhAMa6SHnQUbh/3APWRUr0o=
X-Received: by 2002:a05:7300:c8c8:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-387521b31c3mr9781188eec.31.1796619801121;
        Sun, 06 Dec 2026 21:03:21 -0800 (PST)
Received: from localhost.localdomain ([2601:645:c100:ab8f:a453:914a:6bd1:2a12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm41983194eec.2.2026.12.06.21.03.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:03:20 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v2] mktree, bisect, remote: load the default config
Date: Sun,  6 Dec 2026 21:03:11 -0800
Message-Id: <20261207050311.23005-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <xmqqwlpmf1ti.fsf@gitster.g>
References: <xmqqwlpmf1ti.fsf@gitster.g>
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

When core.fsync is set, the expected result is that whatever components
it lists get synced to disk, no matter which command writes them.
Implementation wise, core.fsync is only parsed when a command loads the
default config with git_default_config(). "git mktree", "git bisect"
and "git remote" never do this, so they keep the built-in default,
which doesn't sync loose objects or refs. What this means is that even
with core.fsync=all, mktree doesn't sync the tree it writes, and bisect
and "remote rename" don't sync the refs they write.

mktree is where this hurts the most. A script that builds a commit with
hash-object, mktree, commit-tree and update-ref would expect all of it
to be synced, but the tree isn't. On XFS and ext4, a crash shortly
after can leave the branch pointing at a commit whose tree is an empty
file, and "git status" then fails with "loose object ... is corrupt".

Fix this by loading the default config in all three, like 29c83fc23f
(interpret-trailers: load default config, 2019-06-18) did.

Helped-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
Changes since v1:
 - The remote and bisect tests are now marked REFFILES, since the
   reftable backend does a different number of flushes.
 - Fixed the date for 29c83fc23f.

You were right about reftable. I ran both tests with
GIT_TEST_DEFAULT_REF_STORAGE_FORMAT=reftable and they failed, because
"git bisect bad" does 2 flushes there and "git remote rename" does 4.
So I marked them REFFILES like the other files-only tests in t5505, and
kept the exact "count":1 check. All three still fail without the fix.

Sorry about the date mixup. It wasn't the timezone, I used the
committer date (2019-06-19) by mistake instead of the author date that
--pretty=reference shows.

Thanks for pointing out replay and reflog write. Happy to look at those
in a separate patch!

Range-diff against v1:
1:  1a1e5deb17 ! 1:  e4b0a5e3b4 mktree, bisect, remote: load the default config
    @@ Commit message
         file, and "git status" then fails with "loose object ... is corrupt".
     
         Fix this by loading the default config in all three, like 29c83fc23f
    -    (interpret-trailers: load default config, 2019-06-19) did.
    +    (interpret-trailers: load default config, 2019-06-18) did.
     
    +    Helped-by: Junio C Hamano <gitster@pobox.com>
         Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
     
      ## builtin/bisect.c ##
    @@ t/t5505-remote.sh: test_expect_success 'rename moves around the reflog' '
      	test_cmp expect reflog-entries-new
      '
      
    -+test_expect_success 'remote rename syncs the renamed refs' '
    ++test_expect_success REFFILES 'remote rename syncs the renamed refs' '
     +	test_when_finished "rm -rf fsync trace2.txt" &&
     +	git init fsync &&
     +	test_commit -C fsync one &&
    @@ t/t6030-bisect-porcelain.sh: test_expect_success 'verify correct error message'
      	test_grep "git bisect good.*exited with error code" error
      '
      
    -+test_expect_success 'bisect syncs its refs' '
    ++test_expect_success REFFILES 'bisect syncs its refs' '
     +	test_when_finished "git bisect reset && rm -f trace2.txt" &&
     +	git bisect start &&
     +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \

 builtin/bisect.c            |  4 ++++
 builtin/mktree.c            |  3 +++
 builtin/remote.c            |  2 ++
 t/t1010-mktree.sh           | 11 +++++++++++
 t/t5505-remote.sh           | 13 +++++++++++++
 t/t6030-bisect-porcelain.sh | 10 ++++++++++
 6 files changed, 43 insertions(+)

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
index cecba55d45..893b6e4628 100755
--- a/t/t1010-mktree.sh
+++ b/t/t1010-mktree.sh
@@ -117,4 +117,15 @@ test_expect_success PIPE 'mktree --batch survives a concurrent repack retiring a
 	)
 '
 
+test_expect_success 'mktree syncs the tree' '
+	test_when_finished "rm -f input trace2.txt" &&
+	blob=$(echo sync | git hash-object -w --stdin) &&
+	printf "100644 blob %s\tsync\n" "$blob" >input &&
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
+		mktree <input &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
+'
+
 test_done
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index 8b4c7006ec..f713c74c37 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -1883,4 +1883,17 @@ test_expect_success 'rename moves around the reflog' '
 	test_cmp expect reflog-entries-new
 '
 
+test_expect_success REFFILES 'remote rename syncs the renamed refs' '
+	test_when_finished "rm -rf fsync trace2.txt" &&
+	git init fsync &&
+	test_commit -C fsync one &&
+	git -C fsync remote add origin ../nowhere &&
+	git -C fsync update-ref refs/remotes/origin/main HEAD &&
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
+		remote rename origin upstream &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
+'
+
 test_done
diff --git a/t/t6030-bisect-porcelain.sh b/t/t6030-bisect-porcelain.sh
index d5e7987f56..a2236461a6 100755
--- a/t/t6030-bisect-porcelain.sh
+++ b/t/t6030-bisect-porcelain.sh
@@ -1392,4 +1392,14 @@ test_expect_success 'verify correct error message' '
 	test_grep "git bisect good.*exited with error code" error
 '
 
+test_expect_success REFFILES 'bisect syncs its refs' '
+	test_when_finished "git bisect reset && rm -f trace2.txt" &&
+	git bisect start &&
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -c core.fsync=reference -c core.fsyncMethod=fsync \
+		bisect bad &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
+'
+
 test_done
-- 
2.39.5 (Apple Git-154)

