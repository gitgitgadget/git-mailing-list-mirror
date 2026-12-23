Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039153;
	b=dFGisCk27NE+71Tybe60ZfQMCKM73iya2/SrWp57920CdKjhJzn9lvFWRA2dZaHkDrZ1
	 6PbwamD7MG9TyTPUBDEO5tu0RFnChG5tXEa7YrQ3in0DXD84uJVX97EQdaLkCnxlyi31Q
	 ws1m5Gb2Q+/hhCxNv9X850T88fysv5p52K2ZJfmCuFsXqhCp98g8IrCaeO14NMJVyzJ2H
	 yYwqY16Cykxiub+HVnrcB/nkyY2keovFIkOTEhBM5TcRaLSWz5EulIFOPlG8uxSKa3+42
	 oWnzRQDZ4VhM/YxIB5CU19EbYpugCKFVe+uQH/ckalw+B5vlBEZJd1KrpLCWHIg/5Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039153;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spampanel-Class;
	bh=oPHirC1LJvsvWLxa4Uc/H1MftwtQ9bVIhVJX702r2kY=;
	b=Y3URIZkjgeO1t/KBzvwFKwAxqYj3Q8dggjsKnnfsvv4GtMzLAF783msmUThiVRzq057P
	 GXliXzxdrCPnmkYcBJKNy7zYNi4PIXNaYvprhN57j6JV5/J3z9lArxNg2b0ArDuV+8pfe
	 eo8kDHh+vYX5GEvSpyyw7N4cXSu8BJOfmrs8s0WiHSdUbsaSympvncRsCzkKMglrteFfp
	 evElYydx8AdeGF7+O7K+HrihhQhXPiJpXT0CBBBtaGAtsqkLxjrp04D0vmGaOH2zI0srS
	 wZMp0gUdSmQjj8ixdsVHJxe3J2/TPyxXqRKNmk8Pi6/t5rhZiXByfwPe6+tKx26kRpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=gBHijlHa;
	arc=none smtp.remote-ip=185.233.34.146
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C52606A684
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C52606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=gBHijlHa
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvbHz3j5RzFD6
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvbHz2kJzzbdG;
	Wed, 23 Dec 2026 15:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798039151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oPHirC1LJvsvWLxa4Uc/H1MftwtQ9bVIhVJX702r2kY=;
	b=gBHijlHaaKIu4db54UAfpPAXic+q6AAwFuoUyYIccM8VsBfdMuWRTDZmjYEgsHfJ/BOgos
	2K20nPMckoL4UzL6+rlabAIydXGunSKJVZJJKQi+jsehSxDd0r6PnXNXFp9cpva4uBVfEi
	s21e5/YZVMCoVgaUh0/0LtCHSzjmAvvPBvVqkm5NR57HXVKu5uUQ5Zcoch+iY0XAXDAf4E
	dwzR+X1bAcOO6lmQHSUWu2r0DiV0P9fa+SziEn8rrBI9jaryimPdZdsYKW2kwfGz6hv3W7
	zUkv6WRoDl78ptVcbv5sPI+RoTqebn6pxR1BPFENi0lSze4MutVJ1UqqqGEhDQ==
X-CM-Envelope: MS4xfNvf9b+bY3ho+iN1smSCFMOAQAHpQKv2LGCbC8slZxzYFRqPz2TcYs5Qz6K79NtztXHbmxTfHXgpQkAgpVNPG3uJyFdMxiIR/VYz9pRQbvL91OjWgnZY 49+HaHcP/T4JKRXi4duXv2ur4UGEf5KF/2QezwaQcurtmyOh20vpcCDV0vtsRoHcMwXl8XLbdJkux/qQ7/bB/t8xS023+X4Fh+XbCAautKiJnUV0oeMSbWiI vgIES90G3WDFN+Yi2nTIN22XEN49IBma9A40e92JyyPh3Y29W7UDlIIoqFlnq9GeAlTbmMbT2/46ydsTOV7uB3CyvZZ/yJwtkgoRBbump+wpcObnlSp9gXtD J2Lm4ZhZ
X-Soverin-Id: 01a2a37c-2198-76e2-b52d-2ff4acb69c5d
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 1B0E81800030;
	Wed, 23 Dec 2026 16:19:11 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: karthik@nayak.im
Cc: git@vger.kernel.org,
	kaartic.sivaraam@gmail.com,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH v3 17/20] t9300: make the stream tests self-contained
Date: Wed, 23 Dec 2026 16:19:03 +0100
Message-ID: <20261223151906.46956-7-karthik@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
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
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

Similar to the previous commits, modify the tests in 'series R' which
check empty and truncated streams, the 'quiet' option and the 'done'
feature to make them independent of state from previous tests.

'empty stream succeeds' no longer needs to configure
'fastimport.unpackLimit', as that was moved to the first test needing it
by an earlier commit.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 154 +++++++++++++++++++++++++++--------------
 1 file changed, 101 insertions(+), 53 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 5f84c66ac4..45720ed003 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -38,11 +38,23 @@ echo "$@"'
 ###
 
 test_expect_success 'empty stream succeeds' '
-	git fast-import </dev/null
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		git fast-import </dev/null
+	)
 '
 
 test_expect_success 'truncated stream complains' '
-	echo "tag foo" | test_must_fail git fast-import
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo "tag foo" | test_must_fail git fast-import
+	)
 '
 
 test_expect_success 'A: create pack from stdin' '
@@ -3428,58 +3440,82 @@ test_expect_success PIPE 'R: print staged blob within commit' '
 '
 
 test_expect_success 'R: quiet option results in no stats being output' '
-	cat >input <<-EOF &&
-	option git quiet
-	blob
-	data 3
-	hi
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
 
-	EOF
+		cat >input <<-EOF &&
+		option git quiet
+		blob
+		data 3
+		hi
 
-	git fast-import 2>output <input &&
-	test_must_be_empty output
+		EOF
+
+		git fast-import 2>output <input &&
+		test_must_be_empty output
+	)
 '
 
 test_expect_success 'R: feature done means terminating "done" is mandatory' '
-	echo feature done | test_must_fail git fast-import &&
-	test_must_fail git fast-import --done </dev/null
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		echo feature done | test_must_fail git fast-import &&
+		test_must_fail git fast-import --done </dev/null
+	)
 '
 
 test_expect_success 'R: terminating "done" with trailing gibberish is ok' '
-	git fast-import <<-\EOF &&
-	feature done
-	done
-	trailing gibberish
-	EOF
-	git fast-import <<-\EOF
-	done
-	more trailing gibberish
-	EOF
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		git fast-import <<-\EOF &&
+		feature done
+		done
+		trailing gibberish
+		EOF
+		git fast-import <<-\EOF
+		done
+		more trailing gibberish
+		EOF
+	)
 '
 
 test_expect_success 'R: terminating "done" within commit' '
-	cat >expect <<-\EOF &&
-	OBJID
-	:000000 100644 OBJID OBJID A	hello.c
-	:000000 100644 OBJID OBJID A	hello2.c
-	EOF
-	git fast-import <<-EOF &&
-	commit refs/heads/done-ends
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<EOT
-	Commit terminated by "done" command
-	EOT
-	M 100644 inline hello.c
-	data <<EOT
-	Hello, world.
-	EOT
-	C hello.c hello2.c
-	done
-	EOF
-	git rev-list done-ends |
-	git diff-tree -r --stdin --root --always |
-	sed -e "s/$OID_REGEX/OBJID/g" >actual &&
-	test_cmp expect actual
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		cat >expect <<-\EOF &&
+		OBJID
+		:000000 100644 OBJID OBJID A	hello.c
+		:000000 100644 OBJID OBJID A	hello2.c
+		EOF
+		git fast-import <<-EOF &&
+		commit refs/heads/done-ends
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<EOT
+		Commit terminated by "done" command
+		EOT
+		M 100644 inline hello.c
+		data <<EOT
+		Hello, world.
+		EOT
+		C hello.c hello2.c
+		done
+		EOF
+		git rev-list done-ends |
+		git diff-tree -r --stdin --root --always |
+		sed -e "s/$OID_REGEX/OBJID/g" >actual &&
+		test_cmp expect actual
+	)
 '
 
 test_expect_success 'R: die on unknown option' '
@@ -3615,19 +3651,31 @@ test_expect_success 'R: blob bigger than threshold' '
 '
 
 test_expect_success 'R: --git-completion-helper does not read from stdin' '
-	find .git/objects/pack -name "tmp_pack_*" >before &&
-	echo garbage | git fast-import --git-completion-helper >out &&
-	test_grep -e "--date-format=" out &&
-	find .git/objects/pack -name "tmp_pack_*" >after &&
-	test_cmp before after
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		find .git/objects/pack -name "tmp_pack_*" >before &&
+		echo garbage | git fast-import --git-completion-helper >out &&
+		test_grep -e "--date-format=" out &&
+		find .git/objects/pack -name "tmp_pack_*" >after &&
+		test_cmp before after
+	)
 '
 
 test_expect_success 'R: --git-completion-helper-all does not read from stdin' '
-	find .git/objects/pack -name "tmp_pack_*" >before &&
-	echo garbage | git fast-import --git-completion-helper-all >all &&
-	test_grep -e "--allow-unsafe-features" all &&
-	find .git/objects/pack -name "tmp_pack_*" >after &&
-	test_cmp before after
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		find .git/objects/pack -name "tmp_pack_*" >before &&
+		echo garbage | git fast-import --git-completion-helper-all >all &&
+		test_grep -e "--allow-unsafe-features" all &&
+		find .git/objects/pack -name "tmp_pack_*" >after &&
+		test_cmp before after
+	)
 '
 
 ###
-- 
2.98.0-rc2

