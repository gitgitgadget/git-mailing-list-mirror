Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740140;
	b=GKACFqBSH/XQZv2fL45Hu1uzM/icPgLzjXRa3E45RKwO49FkTOpvHgp4+CGC/IjaSaJa
	 s/WuAgWfNRuA6G8vlHho2N1agmh256/jRIx3koQa0CqfIuxnHPqv5LwFrPL/qLcq7Zosj
	 xp5CzU04XkyUyOx8PxLOK7heOq8RmoYsNeS3+K2XclYgukQEefbxyBwyP8+LU7FETJNb+
	 hGOA/nzIksGfmtxiwdND6f8NQVgsMa+Sr9ahW6fPbOcmj5R//ZfNDg31Un3r48kMu9W0z
	 /C1I7WvVekc2ItOrJtgwuFz9LL2SBdrnClgLP1SgV3ClAVkWUS6iJWvbO82EZ5gXwQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=QN9x9jZSts0jG5JOQaDFG88CwhCPI6QwF0lgXsPoqaI=;
	b=Om0mmdCxJLOGn+a23CL6Qv/cGtQC011yX8KaXZo8KiE83FBn0cLfMBmh3RE0d0iKo0vh
	 7DG/7t35f49S0WFtQrdXsKDe+Nqpkz0WtRU9PeHFHpPpgSOyCu5SjnCOZYlJOrjLMKlJp
	 HgvYf4Jm5y0eY/u++UWBQfSSsVnkGqQIy2MQPZK+W1+ALcBvYH/vPB2X0J4K9TGPxsIEe
	 RwiLea5YCwlNV4IWGlNgeRejqnrny+sRMwt6hQW2fH0En1rl7NDoiWYNd5NwnEYVi3brD
	 uMop3c1oV++tylEGHzwfYNO/Xzw8K+S8dDDpKL4ee/d150TQER1pC0Lz3ZVe/QQ9GQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeM9Rs5O;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20255606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20255606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeM9Rs5O
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680a8ef2164so3399342d50.2
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740139; x=1798344939; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QN9x9jZSts0jG5JOQaDFG88CwhCPI6QwF0lgXsPoqaI=;
        b=FeM9Rs5OXQmrWe1enF0ILekd+nGilvFeaZY1DFpsS/pSZvap4T/M1ao9+pNH2ByMEY
         /vsA+JxQw+jNsq09WGASrmX0DJnucOgIv71fdNWH6siOcY0AYiqDxXarhae/bf+ZUiq0
         tHzsfocAK9KyFgVAoz1OVYwjIGNYDH4M3dQ+pyII455ORlgTdk29/PPjMiAx98aaVqwn
         bjTF27RBs+ot6vaMfFHI3+NS90O5ElIOm6Iulb8ELcyv1MxVuwnKHCJaJDn9bkkH6JEm
         6tzDzBE1fQj8vN6wymPNX4R3ql/6HJNyyyRkFMNeSmMvBVc4SbJpnTLrxtxijpCqErJd
         FQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740139; x=1798344939;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QN9x9jZSts0jG5JOQaDFG88CwhCPI6QwF0lgXsPoqaI=;
        b=QrTlZ9gd6lERQ7Nr+3cc6v/+I5VLrU7E0FDZUH2tI077yCcdWJpRCtzGnluFHiHJWF
         YDZp2Yo8YFWMyfvXT3SsP07vZf4SUpn+dI44L1IdOzksqz7YR4roetMRknBXZdQdxAId
         zVxtpmY4tb8THazcRUJ8oUoXEJG9VOCrxLxIgSdCh6QATXZlLF4sggpo983zjgUN4vmY
         midhMSu8xo8a1vR87fGoj5sVxU7r0pcceSXo000RVIUfOltgBa9EZlujFEIu6ujdxCHu
         Tz+Ev+5FjLrJvX+5bg/cUJcHk/opByE+YddOckCj3jZO1iwXuzWI3lqm7/G3vJNjIxKK
         3G4Q==
X-Gm-Message-State: AB4q+uHtxSIYExD/Kqif9rIE0BmGT8leBcJnR7Cjezq+IU8Ypugydp5e
	Eu0wAz7/bUycCi5QF4YemI0sedbVPZErhCai2li0EB5BeCRfcUFRiIDHNblo4OFO
X-Gm-Gg: AZFdTZd9r7JqqGVUEgv0bmx+jmSbgTWrkUcvRi7LE/Lf1RuZF9zQV0Vc3Zg7fl7hzj/
	YW9rahKDaMakAcZ3YDvFVjn15TE8RTCK0Z2uVrxjNzXL/CpmBH38xeOYGknDninajGVZq4MdVSK
	urYhwpE/Svsd+nx2P0bScUsDiZYTTilB7BxEugC/fhjUB9wH6tILSFRwSN936p5nB4qMJf3X69w
	jztSv/JJY0X47q/E3L7Fl4TEuL/SaajLT7rxo+blh7TMSkMkwmPJat4aarDPCCOaagldAE2ux4Z
	WEjYYShnfbQVkf1P9kWkIfSMtifEp4HXej6BXO9dhtyKFIfuh/3gtq1rIqSpJyhzKtwQgoN/3mb
	386agwwblxARZru02Ub5U75H7/bq8LMwTftK0cO6+zelyWg36gwVaHzc6MgT98dh3biVBqj999Z
	O2yWYkeTAHxHCPGGWzo7hdrmrenolO461JI9Cx6HJpH41p9Y0YPD73u/gjfaxyyNjigjOhaihtg
	4gVF3Ws7n26h0KqyJVXClaEh3wgqalaCaUsz08AmJRJ6xX/rI5ypFylH5G8xt4DdP2Owkft6ZWD
	27gi9DYJJ0joESzMQquH4tJTDfBd1mvdymy54KxLc5SkscxYBvc8IA==
X-Received: by 2002:a05:690e:4501:20b0:67e:3e6a:5911 with SMTP id 956f58d0204a3-681da8fcc85mr735006d50.73.1797740139197;
        Sat, 19 Dec 2026 20:15:39 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6004sm1292747d50.5.2026.12.19.20.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:37 -0800 (PST)
Message-Id: <4db0a5befd95ad6aa33e88c1352e26de96e78183.1797740129.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:25 +0000
Subject: [PATCH 3/7] RelNotes: add missing articles to the 2.98 release notes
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
Cc: Elijah Newren <newren@gmail.com>,
    Elijah Newren <newren@gmail.com>

From: Elijah Newren <newren@gmail.com>

Several entries omit articles before singular nouns or definite
references. Add them and rewrap the t1501 entry to keep its lines
readable.

Signed-off-by: Elijah Newren <newren@gmail.com>
---
 Documentation/RelNotes/2.98.0.adoc | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/Documentation/RelNotes/2.98.0.adoc b/Documentation/RelNotes/2.98.0.adoc
index f60e4468de..8d5b6e9b98 100644
--- a/Documentation/RelNotes/2.98.0.adoc
+++ b/Documentation/RelNotes/2.98.0.adoc
@@ -45,7 +45,7 @@ UI, Workflows & Features
    passed in place of a file.
 
  * The @{upstream} notation had short-hand @{u} from the beginning,
-   and @{push} learned corresponding @{p} to match.
+   and @{push} learned the corresponding @{p} to match.
 
  * The 'format-patch' command has been updated with options to
    configure notes specifically for range-diff output, allowing them to
@@ -62,7 +62,7 @@ UI, Workflows & Features
    introduced to allow 'upload-pack' to lazily fetch missing objects from
    configured promisor remotes when serving trusted repositories.
 
- * Unicode character width table has been updated to match
+ * The Unicode character width table has been updated to match
    Unicode 18 announced on 2026-09-16.
 
  * When recreating a merge conflict using 'git checkout -m', the
@@ -123,7 +123,7 @@ UI, Workflows & Features
    introduced, and other commands that could encounter conflicts have
    been updated to link to it.
 
- * The error message given when pathname is too long has been updated
+ * The error message given when a pathname is too long has been updated
    to use the pluralized translation function, Q_().
 
  * The obsolete 'gittutorial-2' documentation and all references to it
@@ -383,8 +383,8 @@ Performance, Internal Implementation, Development Support etc.
    subcommands, and the 'git refs' command has been updated to use this
    new feature to categorize its subcommands in its help output.
 
- * Fix definition for the "--all" option to use symbolic constant
-   in the options[] array passed to parse_options API.
+ * Fix the definition for the "--all" option to use a symbolic constant
+   in the options[] array passed to the parse_options API.
 
  * The shell quoting of a lazy prereq script was quoted incorrectly and
    allowed variables dereferenced at the wrong moment, breaking the
@@ -684,7 +684,7 @@ Performance, Internal Implementation, Development Support etc.
  * The GitLab CI and testing frameworks have been optimized to reduce
    execution time, bypassing some intermediate artifact extraction and
    redundant processes, and utilizing reftables to speed up tests
-   dealing with large number of references.
+   dealing with a large number of references.
 
  * The test for 'git worktree prune' in 't2401' has been updated to
    avoid using 'sed' string substitution to mutate worktree paths,
@@ -1091,9 +1091,9 @@ Fixes since v2.56
    'git ls-files --format' and the documented behavior.
    (merge 70da19118c nc/ls-tree-format-z later to maint).
 
- * Teach t1501 test script that object names for EMPTY_BLOB and EMPTY_TREE
-   are already available from the test framework and it should not have to
-   define its own.
+ * Teach the t1501 test script that object names for EMPTY_BLOB and
+   EMPTY_TREE are already available from the test framework and it should
+   not have to define its own.
    (merge f8fde77c97 rs/t1501-use-lib-supplied-empty-object-names later to maint).
 
  * When running under '-W', 'git cvsexportcommit' has been updated to chomp
-- 
gitgitgadget

