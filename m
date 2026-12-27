Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798342371;
	b=zqBo4E07T4tKxJhMJdpYRchF35mgMQyI6uJQqxgqHM2ztGnnoqskPHduIUI6u/EcBHkb
	 HVY/10wSDInu3nf+ssSThvquip9+v24GiubjMAKb8ndRACZU09DaUOi9wOvKLOiGbpqUQ
	 57D4muNjM6KHhSJWCbnbIGLkShxB71P/1d+Ui11QmkNjolxgCYFSsJYI+RSdJxfn5wRAz
	 0eXWFQRwLRzRO/RzuqeA1WNQcryW5l2AbrNcoJfS9mGMS6W/g3XHxqGgmLM0svDJVfumA
	 9BnoILez/KSX7agp4beZ950ve41cbSqHbVJ74MFbF9eaamjbekwcnhjORHDAjHe2p+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798342371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IngRy72X/yQfZfx2zoPLUxLh24QCUBClmU8ipzprkD0=;
	b=jzV8lc/RvAnHJsiCJQpzDG6wk1u5QuFX+zR95qNpUeHKWEuXq7kkuZ2uwgdt5Yov9nCv
	 7JYBwPAXx2P2Pw8MVdyQOIl+7R5BTWxZo9XylWmhvDWQBurjpYvpCTutybn1l9NAiDZYJ
	 l08dEO4aq2Lko9Vu/ieN+et3fUiSSNd/QKxdmUDSJRY8KBWITgZJQF/TM6nfJf2163aGW
	 AqHDJ6ZlzPpmrLXyqtNoKXdHgkDLYAqqTVlpXc9bdz0jzrhjXcTInha1oWtw7SgFgUEGm
	 I22a+bFNAphh4Cg8/2qcXLzfQkf2SE0WH9A03mahwqkPDUD2o2wFPRDW2WKD+jlSObg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cr/VKiH+";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF09B606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 03:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF09B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cr/VKiH+
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so3005543b3a.3
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 19:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798342370; x=1798947170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IngRy72X/yQfZfx2zoPLUxLh24QCUBClmU8ipzprkD0=;
        b=cr/VKiH+kU7n2SgNwlFJusLzacxTmFwuM1FoUFBcdrUscdZZNG2TXCRDkhR7HSUkBQ
         avqWJ90irAZ53+54bFu5JsneuaCBfhA36eJPaRDHDTOsnOr2HfFSRmS2I8w3sws+1htt
         OnRvuOiGJ1YzYNn95AYCBTuCakiAzT51MiOg45YorIrw9tPdyxQDloaEnahzIVfdBj5L
         yPSRUGJR4bdr/zucTikV06yFolH0IxEc2QG2J7FqSv1gMUiFtlPQcJcOQ/J6XGkFTK8d
         Yy0BLoWytHmdJ26ni2dLCJc2c3u9OCHcG8SW//9RpzpC59g/woZ/BGbuXMywqnYRFTvL
         Tugw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798342370; x=1798947170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IngRy72X/yQfZfx2zoPLUxLh24QCUBClmU8ipzprkD0=;
        b=QFS92+DAk+Re/5REW5KXyb3Op+W4pSgYtHlch7/G3zce/jABnaDHUt4FnKIXdEXMip
         G/u9CrkFYm3C45V8/c8BTFIqMcFH1LH4P9r2KUxEvIiBuZh9ktv1dKJ0B+UvOWhr5rT7
         1yzZXerMD42d6vRff+M+x0sfYpoBM7k5PWcaQAkCrmo3raSSGc2bJ3mhEQt5nyF8JTim
         /X9710BHCsXGIs9ZqtTPut5wPuW/yy+QOitJ1Pzs5enVThtcS1EAjvurqLKjI9ivfkEG
         +GHSXAHiz7c7exhnTL5wt+rx5QlovBZS2DFnwMx5kiZJ5cOHL9KCaB16jDNH3XZrN5vS
         NDDw==
X-Gm-Message-State: AB4q+uEoZx0hQJWjEH3TC0OdujS2TAO7jaIp58Gysh94FCEIQrZDwlJQ
	u3sdzegv+CTGBv0l4qBNyVpoZ8XieT3hWmZwg10Riu8IsMJxWYznvDSpiHQUNVnD
X-Gm-Gg: AZFdTZfn1wv13cIxXo4f+IDNAFOhBcV8jdtODr3fUHqVv/6y2tPJU9JgQCgbbytZ8C8
	EOIbf8/JNArnTZoZl8NOCzV7eFtwfU+oCn8uKdeLym5e4/UGgIucN9Vry4eRGkRwASL58/+/lQz
	YXLiS6zwSgG2I0dv3FRD2HqdQ0V5io8wSVW4haND3Tts/pXQqA1NnEFFTqCGbxSBQG22VOcNItv
	2atWVN4OLBvNQ1VYVO6LOBS5+9/je44UtTABTYYiQhqXKV7SXKyj3bVioEed+tLMCjeQ3yy5hRl
	wADAZCRPpuCgM9hb+BygyUvAp6Ifr5dQMrJNcWhIbS1qaRUsEud6KeV9KKDZpF/X+wPhZQ6eJ2X
	nHMDccSQ4S0X7EQzcrAqwpVy19bpFnisfBie6aifbQMsxpGjMPmKEopZoZhKKvVUpr6jt5AgwPr
	FegPjWA8+it20cdJHjxROTERYC61VFSg4tQAhHFMNQFfiWmPrg05ox7aGG1GWhGctzWGi1Kau1s
	6d0pCzMNK0iiHqpks+noCFySw+iCCVCj1NS+THv4PIof/0DBBwHys1dGRPPB2GlI5dq1dv6YCWF
	roagwmxElIa0byz0rdnqzgfcIGVVpOx8mqJkMOdSxw4DI51k+A==
X-Received: by 2002:a17:90b:380c:b0:3bc:3119:10f9 with SMTP id 98e67ed59e1d1-3bc311914d4mr4858895a91.0.1798342370141;
        Sat, 26 Dec 2026 19:32:50 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm20220251a91.4.2026.12.26.19.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:32:49 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Juri Berlanda <juriberlanda@hotmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 2/2] shell: say why a custom command cannot be run
Date: Sun, 27 Dec 2026 09:01:39 +0530
Message-ID: <20261227033139.91818-3-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227033139.91818-1-agab0323@gmail.com>
References: <20261221130808.787818-1-agab0323@gmail.com>
 <20261227033139.91818-1-agab0323@gmail.com>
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

When "git shell -c" fails to execute a command from
~/git-shell-commands, it dies with "unrecognized command", whatever
the reason. That is misleading when the command is there but cannot be
run, for example because it is not executable: the message makes the
admin look for a missing file.

Die with the error from execv() instead, unless it is ENOENT. That is
the error for a command that the server does not offer, as in "ssh
git@example.com ls", and for the user who tried it "unrecognized
command" is clearer than an error about a file below
git-shell-commands. A dangling symlink and a script whose interpreter
is missing also fail with ENOENT, so they are still reported as
unrecognized.

With a file "noexec" that is not executable, and no file "nosuch", in
~/git-shell-commands:

    $ git shell -c noexec
    fatal: cannot exec 'git-shell-commands/noexec': Permission denied
    $ git shell -c nosuch
    fatal: unrecognized command 'nosuch'

The interactive mode already tells the two cases apart in the same
way.

Also free the path before falling through to "unrecognized command".
It was leaked there, which did no harm, as we die right after.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 shell.c          |  3 +++
 t/t9850-shell.sh | 12 ++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/shell.c b/shell.c
index 17af7605cf..215f3e4f9c 100644
--- a/shell.c
+++ b/shell.c
@@ -221,6 +221,9 @@ int cmd_main(int argc, const char **argv)
 
 			user_argv[0] = cmdname;
 			execv(cmdname, (char *const *)user_argv);
+			if (errno != ENOENT)
+				die_errno("cannot exec '%s'", cmdname);
+			free(cmdname);
 		}
 		free(prog);
 		free(user_argv);
diff --git a/t/t9850-shell.sh b/t/t9850-shell.sh
index c18c6fb8e4..5746bc813b 100755
--- a/t/t9850-shell.sh
+++ b/t/t9850-shell.sh
@@ -45,4 +45,16 @@ test_expect_success SYMLINKS 'custom command gets its path as argv[0]' '
 	test_cmp expect actual
 '
 
+test_expect_success 'shell calls a missing custom command unrecognized' '
+	test_must_fail git shell -c nosuch 2>err &&
+	test_grep "unrecognized command ${SQ}nosuch${SQ}" err
+'
+
+test_expect_success POSIXPERM 'shell says why a custom command cannot be run' '
+	mkdir -p git-shell-commands &&
+	>git-shell-commands/noexec &&
+	test_must_fail git shell -c noexec 2>err &&
+	test_grep "cannot exec ${SQ}git-shell-commands/noexec${SQ}" err
+'
+
 test_done
-- 
2.56.1

