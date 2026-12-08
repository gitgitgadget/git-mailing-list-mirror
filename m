Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768443;
	b=hzczn9KT33/b2ht8s3T/OnQdygU70SKCHLCeOdabj3HdhAJjXGfqLig50Wmlj09IW2WV
	 0/Xj9q2x/ep3BLY0kA9y74DjVvf0pH5v6nj5LPtOyVfGeAuUX705K+mkZ2ubVmtKUJ0aN
	 WBIgK+6rDmXdfz5HsNunKaAoIM+vSNyIGyO9obNnbzA4SdWCHZNWza3jQxK7v59jGcm/4
	 SGWuPuJMJQ6rC42KSRRJLiVbpY1goyVIgBByU4wkNNkPY9qP+G3M7Pwe0TK3KlZz1fDyJ
	 qeewDG6Z/2EeH+IvCQFxQOT4ak/MNanOHTS0viO1aFJhoED4YonmK5kK73baymHCv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wyui8KyOFT4UtErUyunpiir4UVT2YFHUTRlfsqafRJY=;
	b=V6/4wm1Db56ggQrhv2on9K8SdoBMkGlK2+FtAMcePGFGDqNjS7NJeAhiAxdP8Y5GY2xF
	 mkEw00f5WBWf4+epz2KAd8ZKDBT1V+i9Ln6izSx2V9dM58Pb/PNc/I/0UNaX4h1tzXkgw
	 Fpwy5NstJOsoUb3yJ9AHm+P+UDO3vgXpV6QftDr0xINilxAWU5eTlzIeRj4jNhM/KsqQC
	 kJtmFRJ1HYwWtL02Ucu6cr2t6FZ8rK2Z5pQxBxwiPnARtIN3+2tBUixq9Sbwr8vnrI+2a
	 qI0Xfr0WTYl+vah+c0uB69oLnp0boGCmfAhKTLfWgEIollJD0eozyzNVsTXaZj2wY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKhiicAN;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4F8606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 22:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKhiicAN
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so245846c88.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 14:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796768442; x=1797373242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyui8KyOFT4UtErUyunpiir4UVT2YFHUTRlfsqafRJY=;
        b=uKhiicANCsDZtIk3OtJ05FQUOBePtjMhLQ9KDEp6CHqSDt91t7/SLIIlAwDRa5eXMb
         8wd9loSsZLx1FlTfVghJMAeSTB/uxDPN5CFox9dYqpuoS5S6OVes3vWxeZ9D+QvOL0QX
         JDYCr80PboCi1u09uj/JCk1RSrcMzHH8Rfgi7io4DuMrt0dMtV6Qm/kMIJna0RWd/V9a
         qapTYTDjggQ7jq4kI14WCTGsi4NACkPMlDNihnPAxRBmJG5lyxa0fqZ1kghDUWjZvN8H
         HvaU9M5lKFjgkdoa1ObH2l2llapykSPfSjx0zH7zuaOUb0ZCigCVqIuDTXRmlr4Hqwfu
         SG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768442; x=1797373242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyui8KyOFT4UtErUyunpiir4UVT2YFHUTRlfsqafRJY=;
        b=nbcsCAiGE/tSpuIZALrlUyhA5cu6WiT43587Uc2PsCAu3YDV1BC/1UsHE6INHK+Y1F
         TaB2ZXk4Z64vPMG60zD9DAYn6vm0VEOP1Gm9nqBwcvNjipc2aHcptV+Q6IuBMvbGNPOT
         Q/ctwIqjSAAm/gva6+F1CWcFgccUxM2W/bun1MnR8EFjSQ/3HliCjxd0lSpT+OPH1giF
         Tus6K8kPDOuXPCHJE6XcBgo56FjjGAZlELxoszPLGHQJ+Fgruk73vJla8xOnlFzBZH9n
         dTiUMMvQYkI1PA2rL2cKZz2w9MQu34I8vp3u9eGcYFgKei+73LG1Y+dYL1PjXMxG8ldu
         Joqg==
X-Gm-Message-State: APuU4Z8alGKgmv71JMN7azazWexT4QEO2kZpbKXS0jza/um5Elbk4RjB
	Pio7co+u3km4ycGttSuHzem2fcHH0Xyr6W1GzfTP49USORk2ZaxqFsfRhjwx646q3Nw=
X-Gm-Gg: AZFdTZeX3MHia0SwoOdFXrIkomuvZnHGteebAcY3N0y2w3z4XmrUHxAv94DeJWkq5b2
	ewrtT3zTl9uWtXb7ouakWoH+JrkKzqDEr5yurMculgemLPBJJ1fBmFlN6W6ZS+XG2cfViaJB+Zd
	vkbOPIfrDDgamRwoVS+ty2D1QnownJ9A9p7UkG3Fc4EYAWREvBWLlpsErIvSX2SBlycfdwBkwLN
	OymhySrO6LJ7XO2Bzhyz2XzUHrtxeuKsXNY3HwZUXjiNr7nGVi68xmfHZd8zG5jOUCOHkVDHZbp
	q/Z30FmccbBCBm0sLM5KCN291nln1TZSy/3gEkOZq9s16o617FVP3thyxhn/K6fGmsw83J4QB07
	6t1yTi9v3RMDVe1OBhlAKrXLHaC8s63QP1WNPlgYyrDrNSBRl3QmCS6rgbbsbVs001oILJ07jE4
	4U5eF6f08EGdOlFz9FV+VnKOZQqkCd1IGHiCqIy/19Go6MeijLaI/iPkMr0tOOx8jGVWPVaotPC
	zSEoH65Qy89kexoYeE8CezGnBk2YYWJyopmtqfbJBgDOL/NJZtCso+Cgi1cTBPleAVzjgEaAlPz
	TcHJ/pOIBs5oeuZbn8bVEyNdN54yireSKuIyUud4hhJ4j7kRYsEsRKaLTU2oheYC7DBHp5Tu5OO
	NMAHKEzjPU/WzIZxljMGLxAQ=
X-Received: by 2002:a05:7022:b184:10b0:1b5:cdc4:c43d with SMTP id a92af1059eb24-1b5fe871445mr463687c88.13.1796768441420;
        Tue, 08 Dec 2026 14:20:41 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:d8b0:a411:6a02:78e8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm1679099c88.3.2026.12.08.14.20.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 14:20:40 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	ps@pks.im,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v3] mktree, bisect, remote: load the default config
Date: Tue,  8 Dec 2026 14:20:01 -0800
Message-Id: <20261208222001.99718-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <xmqqwlpkzizq.fsf@gitster.g>
References: <xmqqwlpkzizq.fsf@gitster.g>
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
Changes since v2:
 - The tests check for a non-zero flush count instead of exactly 1.
 - Dropped the REFFILES prerequisite, so the remote and bisect tests
   now run under reftable too.

Decided to go with the count range check as suggested by Junio. The
previous count:1 check was a little brittle, especially since the main
thing we're guarding against is these commands not flushing at all.
core.fsync=reference already keeps object flushes out of the count, so
I didn't do the two-run comparison Patrick mentioned.

All three tests pass with GIT_TEST_DEFAULT_REF_STORAGE_FORMAT set to
files and to reftable, and fail on both without the fix.

Range-diff against v2:
1:  e4b0a5e3b4 ! 1:  436317fa67 mktree, bisect, remote: load the default config
    @@ t/t1010-mktree.sh: test_expect_success PIPE 'mktree --batch survives a concurren
     +	GIT_TEST_FSYNC=true \
     +		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
     +		mktree <input &&
    -+	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
    ++	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
     +'
     +
      test_done
    @@ t/t5505-remote.sh: test_expect_success 'rename moves around the reflog' '
      	test_cmp expect reflog-entries-new
      '
      
    -+test_expect_success REFFILES 'remote rename syncs the renamed refs' '
    ++test_expect_success 'remote rename syncs the renamed refs' '
     +	test_when_finished "rm -rf fsync trace2.txt" &&
     +	git init fsync &&
     +	test_commit -C fsync one &&
    @@ t/t5505-remote.sh: test_expect_success 'rename moves around the reflog' '
     +	GIT_TEST_FSYNC=true \
     +		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
     +		remote rename origin upstream &&
    -+	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
    ++	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
     +'
     +
      test_done
    @@ t/t6030-bisect-porcelain.sh: test_expect_success 'verify correct error message'
      	test_grep "git bisect good.*exited with error code" error
      '
      
    -+test_expect_success REFFILES 'bisect syncs its refs' '
    ++test_expect_success 'bisect syncs its refs' '
     +	test_when_finished "git bisect reset && rm -f trace2.txt" &&
     +	git bisect start &&
     +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
     +	GIT_TEST_FSYNC=true \
     +		git -c core.fsync=reference -c core.fsyncMethod=fsync \
     +		bisect bad &&
    -+	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
    ++	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
     +'
     +
      test_done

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
index cecba55d45..9c17b6db4d 100755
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
+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
+'
+
 test_done
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index 8b4c7006ec..1e76492e67 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -1883,4 +1883,17 @@ test_expect_success 'rename moves around the reflog' '
 	test_cmp expect reflog-entries-new
 '
 
+test_expect_success 'remote rename syncs the renamed refs' '
+	test_when_finished "rm -rf fsync trace2.txt" &&
+	git init fsync &&
+	test_commit -C fsync one &&
+	git -C fsync remote add origin ../nowhere &&
+	git -C fsync update-ref refs/remotes/origin/main HEAD &&
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
+		remote rename origin upstream &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
+'
+
 test_done
diff --git a/t/t6030-bisect-porcelain.sh b/t/t6030-bisect-porcelain.sh
index d5e7987f56..8d1574ae6a 100755
--- a/t/t6030-bisect-porcelain.sh
+++ b/t/t6030-bisect-porcelain.sh
@@ -1392,4 +1392,14 @@ test_expect_success 'verify correct error message' '
 	test_grep "git bisect good.*exited with error code" error
 '
 
+test_expect_success 'bisect syncs its refs' '
+	test_when_finished "git bisect reset && rm -f trace2.txt" &&
+	git bisect start &&
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -c core.fsync=reference -c core.fsyncMethod=fsync \
+		bisect bad &&
+	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
+'
+
 test_done
-- 
2.39.5 (Apple Git-154)

