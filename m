Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844381;
	b=dY3kj88sOFkmaQKXrcU0Qy4F+iCqGUmGgceN7JVAwBexs5kX3uQqJdrsl9Z8HRFAcQNc
	 bg2AKxGgxfAKrs3DupzVZaWNYmg+3fAmcdepLMkqNNHMH0osFD08uI9TJPFbSWEKVhlh/
	 GBhwHo9BYt6XBlCsE8ZIhf+vES/Pp3HM7czc3eWX0ra9KmVPVL/7fuSDKfjp/N2UxdxLM
	 FqrRdGzT2meu/s/o7bdWuWNZqEZLxi6pRFicyizn6wRWbRe/LyziNJU1Ce0Uz3AzNV/Y8
	 26uajfawvSiHHVob0C73xQFoUug8h7lAox/32X0knRP9tr69aynnu/nwv4RAsGTzRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wRoOdsV0WvW7Cm1MxR3Frtsk61AkD5ARUhCJMMgP04E=;
	b=BLIe3j1rRUI80c6ZRaYug5MUzQ5TWHvV8rEIiU/haltqpA8w3QUcUMLbDHogN23uzT+e
	 tm544vQFzG2Y9djeV3YXyJaGem11Z4C7JucY4Hq/Rt0HFk32HPFXDaemfeiyGCebFmeOx
	 1sFDwXq5RT64ncrtl5jj4vPPB9DjoXXY0Rx8NnsGNeLlyG603KFukb+79vge4SYGQcvsi
	 9Gn8yoyozEEpzoBP5dz4jixjm12zts3ZySRSerZAJNuaFthVACmpL8UnHQ2MJcjNL2bua
	 Ip/p2pl4EttmBX08B/Np5hKWNnRKUF7+smTf2fhYiiBv0gcMJnpYUWixNgGLY+YguYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTGuP4un;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2929606A68C
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 22:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2929606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTGuP4un
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso61126455ad.1
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 14:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844380; x=1799449180; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wRoOdsV0WvW7Cm1MxR3Frtsk61AkD5ARUhCJMMgP04E=;
        b=vTGuP4unzkl71zvGXOU92DfW2n2TFDkSCyjEqu81/ubT08pV1gTjKPntTbBT097LwT
         A28rctR5pJxVtiF9vFVZYg+3wKTqEWTrf51q2NXj9D7ktzqnlh19uVeRe0Smz2JWMQnF
         b6iWh7e76EMB6yPmoltN3sNM6GkrWgGDECpAKxDAw0PYjYFHoBsO8fGmYdEB6uQPuMcH
         y8TbnxHXRd9CNfqFNLDQnfE9rCa6PmwtY/FJYytE1+WXdBGiUBDeQ/OXuK/Src4teVK6
         hjCTm2Syn3DWYN4/vhZQkDjDQX6DJSBXtZiv6CO3EIy2yxN4mJ6dDKW08cBIP0NSubIv
         e38w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844380; x=1799449180;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wRoOdsV0WvW7Cm1MxR3Frtsk61AkD5ARUhCJMMgP04E=;
        b=yZHZwc1aSHsJ9iTLftxpu838ojTIPlxWL7THqKgCuFoRsLi3wlAmaVt6ZBCCjxVXf0
         hdRAfwl5irzgjU093R7NkWtgK8CoQZjSOLTeSEYJnH8kOhpVuA5OoGY9FrEWuzF27fJu
         vA5he1c7RwUhdxPU7cOmVDJLGqGWq66OcXKLLcpysCpT6GnSpRhJ1f9yGimV/FxLj3TB
         7ZEeuJEsXlOUKyY34uwvm5OcIeF3sDseKOcF7F1N5BZF/DHghQSUzKvqiHMoggsz39kK
         q62FlhHU5Xn69j+JVmE5CXRqhJc5mUj7ZcSaF347lrY5eSw48KiDW57aB5UoNJz0hHDf
         fwFQ==
X-Forwarded-Encrypted: i=1; AL+hErEkdXWVbYBlkCu7qVduvXzAM2ELDltfL4Fd4PU8XPH1soO7npmueKyfmU6w+eZQo123+wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHglUtFkxowm5ri1KACpU5hoOgmLOefXbz4VfgdVIRFWsAqQYCo
	lATWZsMqfM2Q/7w/3BRVnnGNJIeQW2jkLkLXmLJxGAhfhEjmHFuJMujz
X-Gm-Gg: AZFdTZd03apBDbQj0qTe/16GWJ5vSMfKwfvNTR0rF/Yyyrxuc1ppcSQK6d3vw7Pr7Es
	UElR1rouSpJ/q29RaYJL+zfRNqKzcpl+ZpFjnR1tbIaZywj7QLeyfih4cJzFP/F1xM5ObHO9FE9
	jaPQqOM/j24aWMaGWP5FFALMKu6OpBEU1EDKKh+v3bFTjf3+fuwxIATlVIMBkIYxjgkyJIscP8J
	atG3wRODg5Y95h+/IvCfOJTK5GGWSRmnyMhkp9P8QEvMPenx/xmxnP1fPYwPTDOEzode9ZYj86S
	G5XW7Vq8y6F6R0WHnCcOrsBbsM4fg0lNE1zrqlYZRO33d4vVrEsbgZqdZuA3+fNZAJgbPWxjxLX
	PShMTegjhqgEY4coGE/j1axl3f8u/AAM0JYqFDTvqlGoqa+7UFOBq2prU108Q72ONj6KZ32Tz1J
	/az6vaQxptp+uUUtdTavePEWRX99/jf32Q+VRz5qcgqN/fXqc8rv4UOMjP9PtDpv8LZoGCpK1uR
	CpVkSXV6egu8SmHeZG/g7TpivW4lF8p6EutCVTcAEwH4h0S24rKTNyayE+96WmAK8y63aG2xq9+
	rtKAI36lghcAmn2gM9ShWPN189WeSfpmH596L7ezMKpQha/6Z8u69W9CDiMkmrm/1tLbefYbvyq
	qmRH1i2Oi2UrFcGyjDilPruNTMCJihvAJrSHeQf7KlKFFlB0=
X-Received: by 2002:a17:902:d54f:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f7722e886emr280166185ad.21.1798844379817;
        Fri, 01 Jan 2027 14:59:39 -0800 (PST)
Received: from google.com (233.131.125.34.bc.googleusercontent.com. [34.125.131.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm182232635ad.14.2027.01.01.14.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:39 -0800 (PST)
Date: Fri, 1 Jan 2027 23:59:36 +0100
From: Jonathan Nieder <jrnieder@gmail.com>
To: Ian Jackson <ijackson@chiark.greenend.org.uk>
Cc: Nicolas Sigounis <nicolas.sigounis@gmail.com>, git@vger.kernel.org,
	Paul Gevers <elbrus@debian.org>, Jeff King <peff@peff.net>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH 2/3] run-command: reset sigchain in child processes
Message-ID: <azgv2KdU62nccR1e@google.com>
References: <27294.41562.886194.838010@chiark.greenend.org.uk>
 <CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>
 <azfiZKc1uG1DfxMu@google.com>
 <27447.60048.603336.835346@chiark.greenend.org.uk>
 <azguoXE0xfcm2UAs@google.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azguoXE0xfcm2UAs@google.com>

Git hooks are not guaranteed to consume all their input, and as a
result commit ec0becacc9 (run-command: add stdin callback for
parallelization, 2026-01-28) taught run_processes_parallel() to ignore
SIGPIPE around its main loop. This way, writing to a child that exits
early should yield EPIPE instead of killing the parent. (Later, commit
2226ffaacd, "run_processes_parallel(): fix order of sigpipe handling",
2026-04-08, reordered SIG_IGN to take precedence over the parallel
cleanup handler so this could actually take effect.)

Because start_command() preserves SIG_IGN across fork() and execve(),
every hook or other subprocess spawned while sigchain is ignoring
SIGPIPE (including from run_processes_parallel(), builtin/fetch.c,
upload-pack.c, fetch-pack.c, and pipe_command()) inherits SIGPIPE set
to SIG_IGN. This makes pipelines such as "seq ... | head" in hooks
produce unexpected "write error: Broken pipe" messages and other
unexpected error handling behaviors.

Add an async-signal-safe sigchain_pop_all() that restores every
sigchain-managed signal to its pre-sigchain disposition, and call it in
start_command() between fork() and execve() before the existing signal
reset loop.

This way, child processes get default SIGPIPE handling while the parent
keeps ignoring SIGPIPE, and externally inherited SIG_IGN dispositions,
such as SIGHUP under nohup, remain preserved.

Noticed via dgit's defensive signal-disposition checks in its test suite
(https://bugs.debian.org/1146518).

Reported-by: Ian Jackson <ijackson@chiark.greenend.org.uk>
Reported-by: Nicolas Sigounis <nicolas.sigounis@gmail.com>
Signed-off-by: Jonathan Nieder <jrnieder@gmail.com>
---
 run-command.c            | 11 +++++---
 sigchain.c               | 12 +++++++++
 sigchain.h               |  7 +++++
 t/helper/test-sigchain.c | 18 +++++++++++++
 t/t0005-signals.sh       | 43 +++++++++++++++++++++++++++++++
 t/t1800-hook.sh          | 55 ++++++++++++++++++++++++++++++++++++++++
 6 files changed, 143 insertions(+), 3 deletions(-)

diff --git a/run-command.c b/run-command.c
index 2e86abf766e..0f081f7e3fd 100644
--- a/run-command.c
+++ b/run-command.c
@@ -847,12 +847,17 @@ int start_command(struct child_process *cmd)
 			child_die(CHILD_ERR_CHDIR);
 
 		/*
-		 * restore default signal handlers here, in case
-		 * we catch a signal right before execve below
+		 * Undo any signal dispositions changed via sigchain (such as
+		 * temporarily ignored SIGPIPE) and other signal handlers in
+		 * case we catch a signal right before execve below.
 		 */
+		sigchain_pop_all();
 		for (sig = 1; sig < NSIG; sig++) {
-			/* ignored signals get reset to SIG_DFL on execve */
 			if (signal(sig, SIG_DFL) == SIG_IGN)
+				/*
+				 * Preserve ignored signals
+				 * (e.g., SIGHUP from nohup).
+				 */
 				signal(sig, SIG_IGN);
 		}
 
diff --git a/sigchain.c b/sigchain.c
index cb55e8de3d1..3d12defbeeb 100644
--- a/sigchain.c
+++ b/sigchain.c
@@ -131,3 +131,15 @@ void sigchain_pop_common(void)
 	sigchain_pop(SIGHUP);
 	sigchain_pop(SIGINT);
 }
+
+void sigchain_pop_all(void)
+{
+	for (int sig = 1; sig < SIGCHAIN_MAX_SIGNALS; sig++) {
+		struct sigchain_signal *s = signals + sig;
+		if (!s->n && !s->ignore_count)
+			continue;
+		signal(sig, s->orig);
+		s->n = 0;
+		s->ignore_count = 0;
+	}
+}
diff --git a/sigchain.h b/sigchain.h
index b4e362defda..8651dd2e6ab 100644
--- a/sigchain.h
+++ b/sigchain.h
@@ -66,4 +66,11 @@ void sigchain_push_common(sigchain_fun f);
 
 void sigchain_pop_common(void);
 
+/**
+ * Restore all sigchain-managed signals to their pre-sigchain dispositions
+ * and reset sigchain state without allocating or freeing memory.
+ * Safe to call between fork() and execve().
+ */
+void sigchain_pop_all(void);
+
 #endif /* SIGCHAIN_H */
diff --git a/t/helper/test-sigchain.c b/t/helper/test-sigchain.c
index 1b3d7397db3..2086df74a28 100644
--- a/t/helper/test-sigchain.c
+++ b/t/helper/test-sigchain.c
@@ -1,4 +1,5 @@
 #include "test-tool.h"
+#include "run-command.h"
 #include "sigchain.h"
 
 #define X(f) \
@@ -57,5 +58,22 @@ int cmd__sigchain(int argc, const char **argv)
 		return 0;
 	}
 
+	if (!strcmp(argv[1], "run-with-ignored")) {
+		struct child_process cmd = CHILD_PROCESS_INIT;
+		if (argc < 3)
+			die("usage: test-tool sigchain run-with-ignored <cmd>");
+		strvec_pushv(&cmd.args, argv + 2);
+		sigchain_push_common(one);
+		sigchain_push_ignore(SIGPIPE);
+		if (run_command(&cmd))
+			die("child command failed");
+		raise(SIGPIPE);
+		puts("parent-ignored");
+		fflush(stdout);
+		sigchain_pop_ignore(SIGPIPE);
+		raise(SIGPIPE);
+		return 0;
+	}
+
 	die("unknown mode: %s", argv[1]);
 }
diff --git a/t/t0005-signals.sh b/t/t0005-signals.sh
index b32f85f7076..6b1d369af1b 100755
--- a/t/t0005-signals.sh
+++ b/t/t0005-signals.sh
@@ -77,4 +77,47 @@ test_expect_success !MINGW 'sigchain preserves externally ignored signal' '
 	test_cmp expect actual
 '
 
+test_expect_success PERL,!MINGW 'sigchain does not ignore signals in child' '
+	cat >expect <<-\EOF &&
+	child: SIGPIPE=DEFAULT
+	parent-ignored
+	one
+	EOF
+	{
+		test-tool sigchain run-with-ignored \
+			perl -e "
+				print qq(child: SIGPIPE=) .
+					(\$SIG{PIPE} || qq(DEFAULT)) .
+					qq(\n)
+			" >actual
+		ret=$?
+	} &&
+	test_match_signal 13 "$ret" &&
+	test_cmp expect actual
+'
+
+test_expect_success PERL,!MINGW 'pass through externally ignored SIGHUP' '
+	cat >expect <<-\EOF &&
+	child: SIGHUP=IGNORE SIGPIPE=DEFAULT
+	parent-ignored
+	one
+	EOF
+	{
+		(
+			trap "" HUP &&
+			test-tool sigchain run-with-ignored \
+				perl -e "
+					print qq(child: SIGHUP=) .
+						(\$SIG{HUP} || qq(DEFAULT)) .
+						qq( SIGPIPE=) .
+						(\$SIG{PIPE} || qq(DEFAULT)) .
+						qq(\n)
+				"
+		) >actual
+		ret=$?
+	} &&
+	test_match_signal 13 "$ret" &&
+	test_cmp expect actual
+'
+
 test_done
diff --git a/t/t1800-hook.sh b/t/t1800-hook.sh
index fca4cfc7125..682b89077fa 100755
--- a/t/t1800-hook.sh
+++ b/t/t1800-hook.sh
@@ -1279,4 +1279,59 @@ test_expect_success 'hooks in parallel that do not read input' '
 	git push ./parallel.git "+refs/heads/*:refs/heads/*"
 '
 
+test_expect_success PERL,!MINGW 'hooks start with default SIGPIPE handling' '
+	test_when_finished "rm -rf sigpipe.git sigpipe-work" &&
+	git init --bare sigpipe.git &&
+	for hook in pre-receive update post-receive
+	do
+		write_script "sigpipe.git/hooks/$hook" <<-EOF || return 1
+		perl >&2 -e "
+			print qq($hook: SIGPIPE=) .
+				(\\\$SIG{PIPE} || qq(DEFAULT)) .
+				qq(\\n)
+		"
+		EOF
+	done &&
+	write_script sigpipe.git/hooks/receive-report <<-\EOF &&
+	perl >&2 -e "
+		print qq(receive-report: SIGPIPE=) .
+			(\$SIG{PIPE} || qq(DEFAULT)) .
+			qq(\n)
+	"
+	cat
+	EOF
+	git push ./sigpipe.git "+refs/heads/*:refs/heads/*" 2>err &&
+	test_grep "pre-receive: SIGPIPE=DEFAULT" err &&
+	test_grep "update: SIGPIPE=DEFAULT" err &&
+	test_grep "post-receive: SIGPIPE=DEFAULT" err &&
+	test_grep "receive-report: SIGPIPE=DEFAULT" err &&
+
+	git init sigpipe-work &&
+	write_script sigpipe-work/.git/hooks/pre-commit <<-\EOF &&
+	perl >&2 -e "
+		print qq(pre-commit: SIGPIPE=) .
+			(\$SIG{PIPE} || qq(DEFAULT)) .
+			qq(\n)
+	"
+	EOF
+	git -C sigpipe-work commit --allow-empty -m test 2>commit.err &&
+	test_grep "pre-commit: SIGPIPE=DEFAULT" commit.err
+'
+
+test_expect_success PERL,!MINGW \
+		"hooks can run pipelines that don't read all their input" '
+	test_when_finished "rm -rf sigpipe-pipe.git" &&
+	git init --bare sigpipe-pipe.git &&
+	write_script sigpipe-pipe.git/hooks/pre-receive <<-\EOF &&
+	set -e
+	perl -e "
+		for (1..100000) {
+			print qq(line \$_\n) or die qq(write error: \$!\n)
+		}
+	" | head -n 1 >/dev/null
+	EOF
+	git push ./sigpipe-pipe.git "+refs/heads/*:refs/heads/*" 2>err &&
+	test_grep ! "write error" err
+'
+
 test_done
-- 
2.98.0.rc2.309.g53c45e8dc2

