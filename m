Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798342357;
	b=Xb2YDfhtOXmy5dzjiSyAeQiVlUH2rTCtptQF1RvnWls0MnBSNz9fVLuFcSXS7fsXPdU+
	 kmwahmiaoN/Enfkqgse/dWhjl4H+ZecX/SH4Wk6HDu1HDy75P5D2LkJ4VAbyblK0gtrYd
	 zT8dFQ+zh25pprGByw6kWGsW4J57A3zahTdxVCFPxKXOYSYYGPhLxaLvJbfRNFDRgQhzK
	 ATj592hsOF5mdHs6raV0kNyjk3SAjtRBk+6UbrsFHfRxhHKnnxD3En2uIrQJD4eYXMgtb
	 VP/gbVAZCO2Zw24jmmdawAkVo7R+2K522DGbQWhTePlJMYrBso5nfVNTM2189SsSvBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798342357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7QCGDez5PzE5vSAPo/lVZ6qPxyhI75dT9tuJ7rlb2kE=;
	b=y4eUeF8lXfDdbNS/aj/kDIMyycavSq0LQg3vdFfK+vCIVl4XkRIq1ZCq/Z6594VqPcOo
	 dqOrmQ6TV1OuLlp07OBHqSWCjppoFe6wSsawob+b034sA5h5/QPG4kWpePMXJKtX232XL
	 U3rvr/RqZLfZORKD9rqCMPA0E22EG9a9CsqLuD9EYtfB00tvIpVYIfgngl8t8M3eY2z8R
	 2Tg2DyWk2EnRDLhBkA6AeYaHljpBn+FEJs2eGFqrrOcEQOGVWPOWfEYKq3145vcECEW1Y
	 LhghrMF52zH5X1E2lFQn55XbLTnXacd6gc0VbDzMGxVCKZFiKTTy3mrPsc4zfV3cM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuZE8FmE;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F5F606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 03:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuZE8FmE
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2729449a91.2
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 19:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798342356; x=1798947156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7QCGDez5PzE5vSAPo/lVZ6qPxyhI75dT9tuJ7rlb2kE=;
        b=SuZE8FmELpXI3EelNM2o6i8RLqG52g4ZYuARrLNAukm3+y3cQ7susBgNsH8ZQ9hRVY
         3wZRXB2l8XhLdG8Roou530vY/kSuHjvaYVwpZ4y1igTsoCQBl2olA45zAr+8NUtZ5jgI
         64c06Tmw2qyr7+VAKO2e/5/OmHFMc26XxQ0a5bGhDzirmImiF1hn/3e7K2mqOWjZmdSP
         k3GDa+mo5tnht0nfNfjFhTNAWTH5y4QPj4hCjUYSc5+TEele7CHHKNGNhW8lZ4UM2GLc
         ooDzzBGm0HeYB4HdUxmef5NPAniV2K+VQFq+lYWhBsn7voji1+PYRhTGoeRdJ6pg1cyQ
         byhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798342356; x=1798947156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7QCGDez5PzE5vSAPo/lVZ6qPxyhI75dT9tuJ7rlb2kE=;
        b=HRt3nHaCv43WsSW8Yyzr06Xk78Fxrpw6XS0BDH+wdbjQEmfac14y+CvZDCk9Q9OzqO
         EshY3sjhssWxIKrRfqmZoeKq4Ft8VgHn9b1oS1/nxO7K71s7cy4MrIpjgM0W8DdeTcIR
         FSVZuvtEsqAYq0qMgM9bfmpbcjasa8JEcyz4LZngx797N8wczKDdpwAMblpkyCKiTTuZ
         M01/vNZa2JqTIXn2Rk+OxXcvOYKp4WznqiuvyElaWD5xEnWLwXHho8IwWvL2l9OFQSqY
         9BHMnoVrd5gjwPOI0bjPLVAUdGKPePO1MS5QCA9yODELZabkBdePyJhDzNp1dJFaVsXF
         L6ow==
X-Gm-Message-State: AB4q+uHNai4sk7i6owgtc/eAWfgoGpZyhtCF5JwalpqMD+sU6IMzeWd5
	Bu+tdAwkfYESzLRlCyAVfOO1fMwTFtwu9RUdVl38zXQ9LwSjFqkZ7E3omAFjn3QY
X-Gm-Gg: AZFdTZerIOIcN0sfnlcDhA/UORKgYJ0lzgtSOfZh47h5QruKm9FFiJ2tqV8DQNYL6O5
	9SR9Mjz8WgwlxQ4R2Ty1NYTQco7VPc1tHJ/DDjUwrZ/ag4n9xxyJGKmfkV1lIAPC9tQ8EmpsthK
	XHJHwl05+pOXVYYn1sG6nruG1lRxuhDPqkeZ9q7HSphByeYtvqi7ue1mLI2pq6NphqJhFLqoFwy
	jJDhfWALKZdF0fm3hR1jLRmgAwL0HtmHBWCpftyoY5/SOEIdxiY0G3+o4Mf/W4hJMTXNxCuu21K
	5z8Z/zoNRzhzCblWS0ABnrvAgmqbGxCQJxgsx5qrWxJ4Hfl/84v+4jefx1ITFW3B5pK4gaTmOe3
	WVMT9FHSUfuAYzmER5545Kjspfhtep406csifLSGX26u/WJj3zHp1niBIkyQaCDJoDBcIeMXjPP
	V2nl1Nu3Rt7kbtx8Zwoz6xOBQqk0Yy2xA877dwMLq9i0TguOOYPZ2WTm77Ibf4T3Vyl2WCAZRf6
	4NTHxw0a2mjG4ZenhHR6CH1ZzYb4yzOxrA4nEl+jzPt7PLxiwZbOFmUC238bKdSZw05i7LCCb91
	MvcqHB6iFFy4EH8lkZn4dlB0H1MzzFPSslkZpd+UO9OrnzLdNA==
X-Received: by 2002:a17:90b:2644:b0:3b8:b73b:7333 with SMTP id 98e67ed59e1d1-3bbbb8de833mr12984732a91.54.1798342356204;
        Sat, 26 Dec 2026 19:32:36 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm20220251a91.4.2026.12.26.19.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:32:35 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Juri Berlanda <juriberlanda@hotmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 1/2] shell: give custom commands their full path as argv[0] again
Date: Sun, 27 Dec 2026 09:01:38 +0530
Message-ID: <20261227033139.91818-2-agab0323@gmail.com>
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

When "git shell -c" runs a command from ~/git-shell-commands, it used
to give that command "git-shell-commands/<name>" as argv[0], the same
path it executes. c75841687b (shell: fix leaking strings, 2024-09-30)
stopped overwriting "prog" with the result of make_cmd(), which fixed
a leak. But it also dropped the line that stored that result in
user_argv[0], so argv[0] became just "<name>". Interactive mode still
passes the full path.

Programs that look at argv[0] notice the difference. Gitea, run as a
custom command through a symlink in git-shell-commands, now exits with
status 1 without any output.

Put the full path back into user_argv[0]. Leave "prog" alone, so the
leak stays fixed.

While at it, rename the variable that holds the path from "cmd" to
"cmdname", so that it no longer shadows the "cmd" that cmd_main()
already has.

The tests that run custom commands use scripts, which see their own
path as $0 whatever argv[0] is, so they did not notice. The new test
uses a symlink to $SHELL_PATH as the custom command instead, and lets
that print its argv[0].

Reported-by: Juri Berlanda <juriberlanda@hotmail.com>
Helped-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 shell.c          |  6 ++++--
 t/t9850-shell.sh | 10 ++++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/shell.c b/shell.c
index 76333c8068..17af7605cf 100644
--- a/shell.c
+++ b/shell.c
@@ -217,8 +217,10 @@ int cmd_main(int argc, const char **argv)
 	count = split_cmdline(prog, &user_argv);
 	if (count >= 0) {
 		if (is_valid_cmd_name(user_argv[0])) {
-			char *cmd = make_cmd(user_argv[0]);
-			execv(cmd, (char *const *) user_argv);
+			char *cmdname = make_cmd(user_argv[0]);
+
+			user_argv[0] = cmdname;
+			execv(cmdname, (char *const *)user_argv);
 		}
 		free(prog);
 		free(user_argv);
diff --git a/t/t9850-shell.sh b/t/t9850-shell.sh
index 27cc49bbd1..c18c6fb8e4 100755
--- a/t/t9850-shell.sh
+++ b/t/t9850-shell.sh
@@ -35,4 +35,14 @@ test_expect_success 'shell complains of overlong commands' '
 	test_grep "too long" err
 '
 
+# A script sees its own path as $0, so let the shell binary print argv[0].
+test_expect_success SYMLINKS 'custom command gets its path as argv[0]' '
+	mkdir -p git-shell-commands &&
+	# BusyBox runs the applet named in argv[0], so the link must be "sh".
+	ln -s "$SHELL_PATH" git-shell-commands/sh &&
+	echo git-shell-commands/sh >expect &&
+	git shell -c "sh -c ${SQ}echo \$0${SQ}" >actual &&
+	test_cmp expect actual
+'
+
 test_done
-- 
2.56.1

