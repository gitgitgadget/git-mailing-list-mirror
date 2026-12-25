Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203430;
	b=f4wCE0JWlrXRQ8HUHEXegYfJ0VDtiHP0wQSR8L4AATABcf4o5SKgpLWNxLjeZ7eZrnwI
	 7lp82CErZ3jPB9A5YPKjsVDH5Ibd4Rx1AfUIy/eRqitFaV6bewakRVWOlgewfrmvu4gr5
	 4UDyTucKrRgKb+JqxtpGxYe//AwHkgiMwXOc8n8T3qw6RQvXHwDJRQkHS7S0dNyb7d2UN
	 77pBTtRtU/q5RNgqlmOlTFJnuFLYicFksLEBzNO5GP3yulJdNPlGWl4qP1RbHdnrD/khA
	 28PnZepj51eoIAPD0PG6gGtZAEuoJ3Tb6Hi370si0CMUH2ZTbrFnc2XzX9fZHG+UmiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wYKj1wSwhbs5u3EfYQt5IRwhwvQ/6wQw7xlbKs9ZnNM=;
	b=SnoBXV6g7W5Mhrt+E1J1tci3D+1mKrBPde9coPxV63UrLIkTlUTSTh7Y/Y63wxfFVAII
	 MJoeU5nOxEldwQaNTlHdWMf6UVzlp3M8zdduHbQ1E9tMUtBc76gvNjT4eZ2KniQqLiHZC
	 5i7QQCD5YGjOLIuEVqLvn+fzm7J7ajxjDZVaS2Pk4Wi9ulQ0fIX6FtaUD3IVCvexGESUB
	 uQyIT+W4d0fcX+oeObaUkecYH1qUaedRDTVolB4+OJUm2PwyK1qxgUwwkd51rPB1s5MZw
	 xVtxlFn7hC/s+e/DSS1EmL8k51r0hiQYo+nUva1Od1DQYBI4ctD7Jk7uHub0Tz6Ca6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5UFaU9i;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AA6606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 12:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81AA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5UFaU9i
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f723cd65f8so16796015ad.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 04:57:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203430; x=1798808230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wYKj1wSwhbs5u3EfYQt5IRwhwvQ/6wQw7xlbKs9ZnNM=;
        b=J5UFaU9iyEwH6UVnADrm1+vlXCsZ0iXrkipQnx7sr7SLWv8lVpg0Pk3AfQA9caIWFH
         SCqgewJFuQHY4zsHj+XX3ZVnK705SwWMTe/+Kg+/MpbUh0Pbxo/YthpZ14srpP0zzr+w
         NaGL7QzwTbG4A55PYAQSiY+1yLQhTubdqumvrj4SA+Wh27jI6ZUNcdBsP6CwrAPXqb7J
         MO8DkYRvWxdbImtN65x5KHzYRt+PrEC/OgOjanxsjjP/qoVCcWBfytMv+P6Vh0L5MyoY
         AJEpJEkp7w6DA9rax42FtEkcgBZ0jlTU3HWmwdXCtuw+wI1SDWmH36EmF24DPdMhHbro
         KjeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203430; x=1798808230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wYKj1wSwhbs5u3EfYQt5IRwhwvQ/6wQw7xlbKs9ZnNM=;
        b=i8gorrdELrDpjdFvPpLVS8ITZ4p/s7HKSLUwPZOA9qV12kiFeICROuWdJ0rq9FIVej
         sgEQU1OPDm8mFlDWNkW70Ta7bW/75brm9BdUnlIRJPGyFjQEp/Duxax5S/oJ/nLYWLMM
         nRW1g6R8jjGeznCWE9Yn+PQB0k0i4/swlavizpJRGM56E3s3GOeLqF3pLuObdb/3NljM
         Vm4Kdlt4h06t41rBq0JrQW/za35FuTG5ssKeyGKMQHL1F+JGirtAsQqwJw260N264ixt
         xq9/CwOLq/v2HkCyziru+XCJVzSZbTI2JKw91AsnZ0dtaRFLUlgMEWMSS6Cj8iP6Okyc
         /FRA==
X-Gm-Message-State: AB4q+uFi9iaiggSc7ryX8Zj77I7THsQgmETxE3M+r5LAVHTYAz8a/vsX
	BTX7yvT67mbOE4rzyCrpyzo677zlO6HC1d9ls6fiBCaKWtYocOUQPgltmKEVYv4v
X-Gm-Gg: AZFdTZdnZgdtt0tHWtEtdP3JzRE4rBCmCEF5/lbgXCc0JU+Wu53a1zuUHQb8acYYFgG
	0WdO9qCCQN34vpt2KvorxSa5t/v7QHDpK4l2tkCxgtQDCpOsdJW3C5DSgCpBqBLt+kpiACpEHmg
	7o6e3zO4mh+c2f3/vR1zKS03K8ZDnJoIxfLdvpqhyyNQyJ54bYSzXm3j+dsxoN8UlB+FkukVoIG
	UxOkVeUA4yyLwLHz83jesvZkP8mtKY2FlS7UQ8Vso4dl6SEIkF+x1f0lMQlCiWOGhZTtDVQCdYs
	oQ9X02w0n6Kok/TzGHtH2w2tmawNJ0Hb1z7RsrKne880mQeBZkiwDYX7WZEHkrgpLNs1pdeFECZ
	TRXOpU6ddvr2G0cRloD9MR/gz6YaZODofp+4YakAUBmfyUP+z1c7IH2tYEZYfZL44TzCYwN9a3s
	tI5zqFkG6upYnQeQ0Ytikn/APez8aWIoyydO7++aKhjsgMM6HPcf0TNb8SvSkI+maAeuX88yanq
	+HXbeBuVtOMm3/KR9SFiscIUJTm1u9x6947h9U5jObOLjPYP6lJpxLSnjIl39825oEcah5eItQK
	Dql363LwRPxDpyQdL6N0jduiB5SzNCIbVKz/Z5neslcc1qfpMxVfZ1wZBhsce2R/4kv5T+sY8b3
	/LBS3vc5MBT2OYhfXq3fpYZaxXa/tt8Wud04=
X-Received: by 2002:a17:902:ec84:b0:2f7:2d9d:e3cb with SMTP id d9443c01a7336-2f772280520mr78021835ad.37.1798203429722;
        Fri, 25 Dec 2026 04:57:09 -0800 (PST)
Received: from buddy ([2409:40d2:12ab:d034:e25:a046:bbd4:6d4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm132994695ad.52.2026.12.25.04.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:57:08 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	aaron.fareed@gmail.com,
	gitgitgadget@gmail.com,
	Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Subject: [PATCH] generate-cmdlist.sh: handle tabs in category_list
Date: Fri, 25 Dec 2026 18:26:30 +0530
Message-ID: <20261225125630.116648-1-divyanshuchandra9027@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When command-list.txt uses tabs between attributes, category_list()
breaks the generated command-list.h.  Because tr only replaces spaces
with newlines, tab-separated categories stay joined in one macro and
mixed spaces and tabs can leave a tab-only line that becomes "#define
CAT_ ...".  Meanwhile, print_command_list() and every other parser of
command-list.txt already accept both spaces and tabs.

Replace the "cut | tr | grep" pipeline in category_list() with a POSIX
shell loop using "read" and "for", keeping LC_ALL=C sort -u.  This
matches how the rest of the script splits attributes on IFS and avoids
three external utility invocations.

Add a regression test in t/t0015-generate-cmdlist.sh.

Reported-by: Aaron Fareed <aaron.fareed@gmail.com>
Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
---
 t/meson.build               |  1 +
 t/t0015-generate-cmdlist.sh | 37 +++++++++++++++++++++++++++++++++++++
 tools/generate-cmdlist.sh   | 10 +++++++---
 3 files changed, 45 insertions(+), 3 deletions(-)
 create mode 100755 t/t0015-generate-cmdlist.sh

diff --git a/t/meson.build b/t/meson.build
index 17dc1a044c..73b4a2239d 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -95,6 +95,7 @@ integration_tests = [
   't0012-help.sh',
   't0013-sha1dc.sh',
   't0014-alias.sh',
+  't0015-generate-cmdlist.sh',
   't0017-env-helper.sh',
   't0018-advice.sh',
   't0019-json-writer.sh',
diff --git a/t/t0015-generate-cmdlist.sh b/t/t0015-generate-cmdlist.sh
new file mode 100755
index 0000000000..207f313ec6
--- /dev/null
+++ b/t/t0015-generate-cmdlist.sh
@@ -0,0 +1,37 @@
+#!/bin/sh
+
+test_description='tools/generate-cmdlist.sh whitespace handling'
+
+. ./test-lib.sh
+
+HT="	"
+
+test_expect_success 'spaces and tabs produce the same command list' '
+	mkdir -p src/Documentation &&
+	cat >src/Documentation/git-test.adoc <<-EOF &&
+	git-test(1)
+	===========
+
+	NAME
+	----
+	git-test - Test command
+	EOF
+	echo "git-test mainporcelain info" >src/command-list.txt &&
+	"$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src expect &&
+	for whitespace in "$HT" " $HT "
+	do
+		printf "git-test%smainporcelain%sinfo\n" \
+			"$whitespace" "$whitespace" >src/command-list.txt &&
+		"$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src actual &&
+		test_cmp expect actual || return 1
+	done
+'
+
+test_expect_success 'repeated tabs and surrounding whitespace are ignored' '
+	printf " ${HT}git-test${HT}${HT}mainporcelain${HT}${HT}info${HT} \n" \
+		>src/command-list.txt &&
+	"$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src actual &&
+	test_cmp expect actual
+'
+
+test_done
diff --git a/tools/generate-cmdlist.sh b/tools/generate-cmdlist.sh
index 0ed39c4c5d..52ece8fbce 100755
--- a/tools/generate-cmdlist.sh
+++ b/tools/generate-cmdlist.sh
@@ -27,9 +27,13 @@ command_list () {
 
 category_list () {
 	echo "$1" |
-	cut -d' ' -f2- |
-	tr ' ' '\012' |
-	grep -v '^$' |
+	while read cmd rest
+	do
+		for cat in $rest
+		do
+			printf '%s\n' "$cat"
+		done
+	done |
 	LC_ALL=C sort -u
 }
 
-- 
2.53.0

