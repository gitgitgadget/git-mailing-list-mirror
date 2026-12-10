Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926622;
	b=AtPZiu5eN5OyrAz4B5wk6cbbPybgMGe5hpV8T453aAVelZFU9PQoa60TWrkcjWDcZZyv
	 sYhBTA0kYCwCVWbyTVR472t3h6gskjCUQIrXHReZ23GfY4xczxP5JHwl4Eb3zSQlESCCt
	 7dclMFfZFQFjap+eHgANVgyJ8C2lWnTv+aqLyN3l7aFoTa+B0qkiEtPiT58JQy8kOjigd
	 gYDmu3Ag7F425t1BlT3gnQ+QF927Ysy+LsxuN8Va8sD9Psdta/AC4h5Ronl3vq6ct59d5
	 tmF/5eaupG1owuWqumDcF9XqG6lCKBtfCE/Pz+YIuHMT93gjDxtXTPvhqU6/BoFzlfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eog1HhfhifZdbmbeUw16FyN+Xt8esbnE0z6tPUCAwlY=;
	b=gVF/07nFAug1rpMmkg0AAcoHvH6VeSnJXg31nnau9I1LWyZF2X8K1XwL6x8jcV4IwkIi
	 8wE+/yIa5WwvE3YoGqfVRCH2Bt+mzIaAo5FYNl05pJAjRKpIIM3nnp42Wl/yfyxOQZYdw
	 v2HizSLYItfPOniZw9xOPWrdGQlFi7sxpQB9dT7W9yBSiXfTIEnkUSRaL8YTRMkEKmCoy
	 ffdYcWFI5ZZw9/in2/V6tDdwCkYng80KvZHWuGPXEj99eI1GNGVEjaFnRZuxkjipkJiIB
	 DIg83OwXAkLb6I+SSpSu9wd5agtjGmRy8LrqAXorYqdwvQwvLJPnUlie7RBt3SCOPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axSiJBMj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB28606A330
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 18:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB28606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axSiJBMj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so3747012eec.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926614; x=1797531414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eog1HhfhifZdbmbeUw16FyN+Xt8esbnE0z6tPUCAwlY=;
        b=axSiJBMjt6Mh/wJ7w2Vs4jDBZzTaQ64zo9MALRXr0xBCad9MftdpwDedM+jJsYDq5k
         lxef0uWMWDoOfQo89Z2Zx03326ugisN6BDZstAl0ATmnwMG48jrELFKgfnMgVfmHnD+P
         RHSGGiFp/ZJLdRtXgUd/RFisjqd8BxA7G71iR5FqnSoJjScBs3O8DsCcZcWrYV5i4Gns
         sUQxuWOdLxW2Vy3K42vlcMAMvrUh1fWLblpAndpoZCwnOI6k+aerM1MMMpcxnhmnchRC
         /P+P/o5+f5Ty5uqeGEExJjFrlyIg49fj65A/Zpp/AfjED8n4yTYTJxtpLPLmR/rQZIhB
         iQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926614; x=1797531414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eog1HhfhifZdbmbeUw16FyN+Xt8esbnE0z6tPUCAwlY=;
        b=eo4vgz8DN4/fckm8i4jAEF2VJtzeGwwuB8bftwwphCfRIZmG6di5frehT1Kr9quz7K
         FMD1xJAwtjDZyf3WfGCWnBOvP00rAZ3N/I1KlkIfLfmmS7tkL8qvaNABscrMmV2o4GZQ
         Vdeg7j/AsfxrstiQH7qkEhQna1VPl9jP8npNLFpOf90QSSSkJlJRnAB6LkeDwykCq+s6
         h15KzavdnrNGccsHmceOfkiMlJbRC0CODQaypYdV6VWLDD2imZoWy67gFazbgPxyB1XW
         n+5HotP/BUgHtRikiMIDbJYWDd2pGvX7iLC5Ydrk8Ucq7E+MjM14eVzGCMfqUF+9KLww
         /U4A==
X-Gm-Message-State: AB4q+uHiym/ocUhMH1ra9j7cIEdz1wV5l8+YltB5lEihFF8rCA2lpFvQ
	6U1MW1jaPyY5jadv8obmv4dyXmtCdX4jtphNvGsWpEgpBPp95uqArtWuRDbvVRvo
X-Gm-Gg: AZFdTZee0oNnnlwvmQTmpmGBZzGrPQXyxi2URwEbAMLLXnCxdUmnzvMyb9MGDfuV0lP
	J74ZI9Gru3m7zZ/sp+9Q0EhklRVnQGok25B/GIN2J0Bb2z7VnrUmLPUqYJX4SYnW55riwX9mi//
	0jNum1drL8fMO5lmUOl4YQsk7dLpNhg6AXQwMJwmgVcMyhSIwpV4//mkhsy3RwToyQl06cenTg2
	yD6NyCUw4DkT8D2RAVZOduMseaDmO2TZmye+GA/PIZx86t8N2qEKQ0pxlFuQ5bFDbZEYPfwH/GQ
	czsMCzyXvMixZ8L5Xw+SB4aHUVguM3z0jGpMdPyIrxtDyf1KZkbgDWX4K5QvIudK8PMGMRR9ER0
	uNrbOzSBYXQIlN+sJtwcbWG59uuOCtbTp6Lrb79JLyf3mRMmNbu/b7GT57wPaZ6sIaFEtbtzrKM
	qoQi1yXPpG745xlDLMT/tzKr82PxX6CdBy91b2+4OZs8irwJX4h8NSZTk2C3pT+wc2WKWlpOB2Z
	H2MM5UCR3/7fw/p1pyNKV0zHqAjo/o29wiGQkA2mTUxl+06he0elFSz2OQaTUX7pUipyilE5k+Y
	JIYiyJoVqES9FWo/qh4onA/Ym2uNB0yAwwkmxtfdxvGl9lnal08gv/DaPgqMUW/MwG66RRHMHAE
	yNifZPQQzOVM3z/w3eC81eu8=
X-Received: by 2002:a05:7301:4184:b0:389:d450:8e4d with SMTP id 5a478bee46e88-389d4508f3fmr2924218eec.7.1796926614344;
        Thu, 10 Dec 2026 10:16:54 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:7540:9b81:68b7:3754])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm21336451eec.10.2026.12.10.10.16.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:16:53 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v4] mktree, bisect, remote: load the default config
Date: Thu, 10 Dec 2026 10:16:52 -0800
Message-Id: <20261210181652.48062-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208222001.99718-1-amanganapathy@gmail.com>
References: <20261208222001.99718-1-amanganapathy@gmail.com>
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
Changes since v3:
 - reworded the commit message
 - each test runs the command with core.fsync=none first and checks
   that it doesn't flush

Range-diff against v3:
1:  436317fa67 ! 1:  44384062cb mktree, bisect, remote: load the default config
    @@ Metadata
      ## Commit message ##
         mktree, bisect, remote: load the default config
     
    -    When core.fsync is set, the expected result is that whatever components
    -    it lists get synced to disk, no matter which command writes them.
    -    Implementation wise, core.fsync is only parsed when a command loads the
    -    default config with git_default_config(). "git mktree", "git bisect"
    -    and "git remote" never do this, so they keep the built-in default,
    -    which doesn't sync loose objects or refs. What this means is that even
    -    with core.fsync=all, mktree doesn't sync the tree it writes, and bisect
    -    and "remote rename" don't sync the refs they write.
    +    git mktree, git bisect, and git remote don't call git_default_config()
    +    when they run, so they ignore the core.fsync setting. They use the
    +    built-in default, which doesn't sync loose objects or refs.
     
    -    mktree is where this hurts the most. A script that builds a commit with
    -    hash-object, mktree, commit-tree and update-ref would expect all of it
    -    to be synced, but the tree isn't. On XFS and ext4, a crash shortly
    -    after can leave the branch pointing at a commit whose tree is an empty
    -    file, and "git status" then fails with "loose object ... is corrupt".
    +    After a crash, the objects and refs these commands wrote can end up
    +    empty despite a user specifying with core.fsync=all that they would
    +    like everything synced. In particular, with git mktree, "git status"
    +    can fail with "loose object ... is corrupt", and with git bisect,
    +    "git bisect reset" can fail with "fatal: bad object refs/bisect/bad".
     
    -    Fix this by loading the default config in all three, like 29c83fc23f
    -    (interpret-trailers: load default config, 2019-06-18) did.
    +    Fix this by having these three commands call git_default_config().
     
         Helped-by: Junio C Hamano <gitster@pobox.com>
    +    Helped-by: Patrick Steinhardt <ps@pks.im>
         Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
     
      ## builtin/bisect.c ##
    @@ t/t1010-mktree.sh: test_expect_success PIPE 'mktree --batch survives a concurren
      '
      
     +test_expect_success 'mktree syncs the tree' '
    -+	test_when_finished "rm -f input trace2.txt" &&
    ++	test_when_finished "rm -f input before.txt after.txt" &&
     +	blob=$(echo sync | git hash-object -w --stdin) &&
    -+	printf "100644 blob %s\tsync\n" "$blob" >input &&
    -+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
    ++	printf "100644 blob %s\tbefore\n" "$blob" >input &&
    ++	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
    ++	GIT_TEST_FSYNC=true \
    ++		git -c core.fsync=none -c core.fsyncMethod=fsync \
    ++		mktree <input &&
    ++	printf "100644 blob %s\tafter\n" "$blob" >input &&
    ++	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
     +	GIT_TEST_FSYNC=true \
     +		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
     +		mktree <input &&
    -+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
    ++	test_grep ! hardware-flush before.txt &&
    ++	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
     +'
     +
      test_done
    @@ t/t5505-remote.sh: test_expect_success 'rename moves around the reflog' '
      '
      
     +test_expect_success 'remote rename syncs the renamed refs' '
    -+	test_when_finished "rm -rf fsync trace2.txt" &&
    ++	test_when_finished "rm -rf fsync before.txt after.txt" &&
     +	git init fsync &&
     +	test_commit -C fsync one &&
     +	git -C fsync remote add origin ../nowhere &&
     +	git -C fsync update-ref refs/remotes/origin/main HEAD &&
    -+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
    ++	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
     +	GIT_TEST_FSYNC=true \
    -+		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
    ++		git -C fsync -c core.fsync=none -c core.fsyncMethod=fsync \
     +		remote rename origin upstream &&
    -+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
    ++	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
    ++	GIT_TEST_FSYNC=true \
    ++		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
    ++		remote rename upstream origin &&
    ++	test_grep ! hardware-flush before.txt &&
    ++	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
     +'
     +
      test_done
    @@ t/t6030-bisect-porcelain.sh: test_expect_success 'verify correct error message'
      '
      
     +test_expect_success 'bisect syncs its refs' '
    -+	test_when_finished "git bisect reset && rm -f trace2.txt" &&
    ++	test_when_finished "git bisect reset && rm -f before.txt after.txt" &&
    ++	git bisect start &&
    ++	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
    ++	GIT_TEST_FSYNC=true \
    ++		git -c core.fsync=none -c core.fsyncMethod=fsync \
    ++		bisect bad &&
    ++	git bisect reset &&
     +	git bisect start &&
    -+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
    ++	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
     +	GIT_TEST_FSYNC=true \
     +		git -c core.fsync=reference -c core.fsyncMethod=fsync \
     +		bisect bad &&
    -+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
    ++	test_grep ! hardware-flush before.txt &&
    ++	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
     +'
     +
      test_done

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
index cecba55d45..1ff9df6787 100755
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
+		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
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

