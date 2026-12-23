Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060642;
	b=hvcSMvdYEo6mfZzxNUNPPE21a9eY6SvmIHOa/Vm+rOBeE+TqLzh91xG87heowO4UQOsA
	 DS9X3mY5vOPjYzvJU4mApsmI+bVZfm8RW41nNC7hz4nyt91J68/p0c5Oar8rO+OoIwGcg
	 eWlRgeC1cPvkDrXFmtzRgj6xwGjpcLABOla40clsP7hZy0Q+xqboDQ4ScPzUoZkIhnHoN
	 TpPXEL34QrzdvlIwbu+0CSl10oUpKOkWy1E/mX9Cv7dcW9D0Bzk2da7xLuZ+ubiWFzytb
	 MG8HvHbFuyQ41jnj5ftGJ8/qWCi/ol7h5wks6wQIdyKty0Y8fypJVa74U5Pq3xZvVpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=hE9ci9Jt+rLPsGV1l+kT+4U2Urko3mbvkXQYgfctnWI=;
	b=pVE6+YVBlDOBhjftTv//CzS/Mys6ikJuMQUFLmVVwHKAQibSZ8zY4GlxwKRmoUeulKxq
	 PUhYgpJKVR4U2PgIvjSgr081RrjOtLxrKVK3waylTareznUMi9wxvMOpMMJP6nJOYyCKL
	 Ji1SCpDw8vJaat7EOTm7+PVeQMkLyYR9ypj0I7MaDUasm4gpaQwUF1u0fXymz3cytXLsj
	 dQdSqDcUAFoFLCYjaPtA2grcTaVQZoemuD3Azne2NZsjZEj5+Db2oF99QL4S06AaaMnJ7
	 Uppmx+3/paCWuCFq/oxMM7i8le4rz0vTyYjpk4SNzoblPWamxjMDcpoHzEfPu0Ppiyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrqmvOjp;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB32F606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 21:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB32F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrqmvOjp
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-50b4d20c635so1488402fac.2
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 13:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060641; x=1798665441; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hE9ci9Jt+rLPsGV1l+kT+4U2Urko3mbvkXQYgfctnWI=;
        b=qrqmvOjpzaXcKZGAArCLFecNqd6D3DRF9QpZfNXMC5Gc6THjfSK1+DUo2+SCkQHaVD
         3P5F+due3MIw3HlZPDeyQBmEwSUhwGeUH89fo0nEAVB0fbRo1UjICQ+mKDsSUcr7EjvJ
         l2JdW3yL/E12bQTeD0Kv3pXMBd/iiXtPlKT4lLCe8O1rREzu0n9wKbvqbuaeepWxiyGT
         WT4UjTnNyQ4X2L650IIUxTpNMvBzBjE9gnwlxExj0yWH+ZhgMW4b4kzrNVNyRpj68iOJ
         W8GdvuclHbto0TNZyCsP9d8690GQZEAdpLmwfoo8STESSPVUahqVvN3NG/1qvSrTXIXz
         /xDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060641; x=1798665441;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hE9ci9Jt+rLPsGV1l+kT+4U2Urko3mbvkXQYgfctnWI=;
        b=ZH9IBvC/az7Oo+xErCV+d7mRfXX2Y17ac6oKMYntwB1K6O30OIuLbaDCknLdb6Yj11
         AbSxWNHDwmV9aWMVNK7G1+pcFZDTX07e/sLQyGtH9+RnAIFoOi6ppkdgqEkxAzB2+OuB
         N546gvRkkpO1BGGiPzlJgK0ZRy2VCdqM7QOZhSuyEisc9ElArsjg4e70X44Izd6YaoHx
         6YqL0zwTZ5vDy+yRbxNLj/lUf5OnwMrc49pvLtCTHrJtKzRJxudoBwEdspi2zvgXSzpe
         nGHP48ivmUNgu9lYACKchl3STD/Ql+m2LY4mIH+gBwcA9o3vK6nCqOSe8ll+j0BT78gh
         mWnw==
X-Gm-Message-State: AB4q+uFdoW5SApKdpSuoqQ9Ro8CcASOzxTpAWmE9bMw9gFBHV+MdXYhE
	vA5n78L3y6nAW0EjS1hzNUMc3cv9JqEYf37IAmMgae2Tz7t+w5Ss85+40bh+6g==
X-Gm-Gg: AZFdTZfncluey5tzcaeOTx56JIuyZdWiZLNtKEdcVvsSsDP5PIZfvd2gsLN9OpcXIqg
	iyBoaFZF7ZlfCgs7uHDZg7K6tU9/PTrQisQZCtUJqrep0x5BHOKroZLu7cK1MrIFCv3yEfiLXHx
	mL2PLB89YwYQe1ZUc0MPFz63J7YAOSXPaNc/zuNZfe9bjIsKzcBhyGWPyEi5nZnyFq3zz1M+Yni
	tTNPvhmaVpJz6x+rRM3FPViq7JkuKh46QaQLDc9xoUrj0AxnFVXyMsgn8OD4nWsOK5d+c6FZO23
	5CGJ16rPDO3s89SCbUFSTI3x79ala6q7/jVCEHbTmkkg1RW23aqmDZHEpqSAfqzFEq9IX4bUNjp
	ZMoi908s4s+T3ACKJbcswG6p6iDkxWdFtE0DQd3u5giR55h646bcE2rNCX4WQkaIiXP/GUVHD/1
	ieySRT1WCiYn6KGux28JnmFvUHEEN8ZzDNWiwWS3XNaTAdz590bALximN3mPutlvm883ziU3dYY
	R4cURdmmORlWKmaC0D9iLrOHoRmy3dViSpAu4Rw/mc79Gwl+/pwIfxNblmXmfEKqVUGlyJe9047
	EOiBdvZ8uj8uj8yHq//cZIViE8eRsImLhsfi/gf/1XZk3WMq/3DwkJY=
X-Received: by 2002:a05:6870:8290:b0:4b5:65d9:5bc1 with SMTP id 586e51a60fabf-51a6b6dc7c3mr6429574fac.0.1798060640248;
        Wed, 23 Dec 2026 13:17:20 -0800 (PST)
Received: from [127.0.0.1] ([172.149.48.233])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-518577e6248sm7971154fac.7.2026.12.23.13.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:17:19 -0800 (PST)
Message-Id: <pull.2395.git.1798060639073.gitgitgadget@gmail.com>
From: "Kristofer Karlsson via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 21:17:19 +0000
Subject: [PATCH] receive-pack: plug leak in set_connectivity_errors()
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>,
    Kristofer Karlsson <krka@spotify.com>,
    Kristofer Karlsson <krka@spotify.com>

From: Kristofer Karlsson <krka@spotify.com>

When the connectivity check of a push fails, set_connectivity_errors()
checks each command on its own to find the ones to blame.  It fills a
strvec with the environment for each check, but moves on to the next
command without clearing it when that check passes.  The leak was
introduced in bdee7b3013 (builtin/receive-pack: stage incoming
objects via ODB transactions, 2026-07-10).

Clear the strvec whether or not the check passes.

None of our tests pushed one ref that fails the check together with
one that passes it, so the leak checks did not notice.  Add a test
for that, which also makes sure that only the broken ref is
rejected.

Signed-off-by: Kristofer Karlsson <krka@spotify.com>
---
    receive-pack: plug leak in set_connectivity_errors()
    
    I found this while converting a test_expect_failure test in t1430 to a
    new helper I am working on. That conversion made the test push for real,
    and the leak checks in CI caught this.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2395%2Fspkrka%2Freceive-pack-leak-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2395/spkrka/receive-pack-leak-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2395

 builtin/receive-pack.c  | 10 ++++------
 t/t5410-receive-pack.sh | 27 +++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 6 deletions(-)

diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
index 4f8f58950a..f66c0cee27 100644
--- a/builtin/receive-pack.c
+++ b/builtin/receive-pack.c
@@ -1828,12 +1828,10 @@ static void set_connectivity_errors(struct command *commands,
 		odb_transaction_env(transaction, &env);
 		opt.env = env.v;
 
-		if (!check_connected(the_repository,
-				     command_singleton_iterator,
-				     &singleton, &opt))
-			continue;
-
-		cmd->error_string = "missing necessary objects";
+		if (check_connected(the_repository,
+				    command_singleton_iterator,
+				    &singleton, &opt))
+			cmd->error_string = "missing necessary objects";
 
 		strvec_clear(&env);
 	}
diff --git a/t/t5410-receive-pack.sh b/t/t5410-receive-pack.sh
index 8fbc0c6bc9..4ba9b6eaf2 100755
--- a/t/t5410-receive-pack.sh
+++ b/t/t5410-receive-pack.sh
@@ -97,6 +97,33 @@ test_expect_success TEE_DOES_NOT_HANG \
 	test_must_fail git -C remote.git rev-list $(git -C repo rev-parse HEAD)
 '
 
+test_expect_success TEE_DOES_NOT_HANG \
+	'receive-pack missing objects rejects only the affected ref' '
+	test_when_finished rm -rf repo remote.git setup.git &&
+
+	git init repo &&
+	git -C repo commit --allow-empty -m 1 &&
+	git clone --bare repo setup.git &&
+	git -C repo commit --allow-empty -m 2 &&
+	git -C repo checkout --orphan other &&
+	git -C repo commit --allow-empty -m other &&
+
+	# Capture git-send-pack(1) output sent to git-receive-pack(1).
+	git -C repo send-pack ../setup.git --all \
+		--receive-pack="tee ${SQ}$(pwd)/out${SQ} | git-receive-pack" &&
+
+	# Replay it on a new empty repository, which lacks the parent
+	# of main but has everything that "other" needs.
+	git init --bare remote.git &&
+	git receive-pack remote.git <out >actual 2>err &&
+
+	test_grep "main.*missing necessary objects" actual &&
+	test_must_fail git -C remote.git rev-parse --verify refs/heads/main &&
+	git -C repo rev-parse other >expect &&
+	git -C remote.git rev-parse other >actual &&
+	test_cmp expect actual
+'
+
 test_expect_success 'receive-pack rejects multiple updates for the same ref' '
 	test_when_finished "rm -rf repo remote.git" &&
 

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
