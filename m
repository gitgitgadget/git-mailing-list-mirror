Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980398;
	b=Rsz3FEy0PqeR7PILzQgN/dTnBw7RBlB4E4hto6zTXkC8kRSN0LgICqSLjidwuE9oXHZJ
	 j/8/h2k41z4xtKPvgHkKaMGTg1+5nD0nB07BK15yqvNKD6P7rKxFVdXxBCdM2cqxbsMUa
	 zvoY2CD/wRZ6g6GnjwFGvq0lrgR+2Y9NBpyEgVGL0B8t93sd6q5HamuWVrUjRZM2cwtjK
	 sk0Hkt7qstrRKoNs/1U2Ljr4wyZr+wsXfH5Ss9y1dABispuY0fnRJGx1TQL0oO+WzfLxB
	 yOs7matpcs2wpYxRdk3r9QgoZQ0bngC+N9bdk5zcYJ/EGf22qpzX53FVCpJiXeBxf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=2SZvSHKyz1Fiu8jb16aLL3BIr3WmxgtQyovXoYwTmH4=;
	b=f3tLgJlz4lZQD9SIl77qhSFUHkSNpkoY1SgQjeDfdw3mdp9+LMrKeUbVAdurxcw03hSB
	 9J/8AOxVY2Hr6kTy6OeyJa6kc9ttTiGacak+35NhXLTqQln2nFAblRzF+zqI/QtVVHvgs
	 BqVWI7mHVwzGQGIzkMG0aew/U00I/D/URE7HTYeDs4OgB4DSNHqYrWTKUAHqEpT7WTIZk
	 99f+/Unrvw+fpO/1WqmEqNlX+1bifW5ltQV0HfbstxfCHFaxgOUL0lD5ZRxAEVgQKaEUw
	 62ooNNHKzABNDlNF3K1fWK0ZLvcjVaKpMH0x8h98qEFk6QVqtsb1prE2WtkjlosBXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVhrV8tW;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48719606A336
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48719606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVhrV8tW
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5603d476bc8so13468861cf.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980396; x=1798585196; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2SZvSHKyz1Fiu8jb16aLL3BIr3WmxgtQyovXoYwTmH4=;
        b=LVhrV8tW6JPQUVJWWZq/UwT72rq1HSYvh9g7orH2GdLDpmo75JMLkoeJU5A1U6IfWD
         Bs7DiHnYg1cAnSf7BRL8KKciKjUTYEbFu23fUj2yk6t70YeXHwwZi3CW6WCM7XlT5B8b
         q8sOhduzOwt7snChbOQYCSnncSYegiXpaWB7Oy72ANh6KlD6gNh7fNDQyPUn6KS5ijhm
         m8y6TZNtBg9+Wl0hbukH00HWzOh81M/VYoTPjlBr1QThTJRr9J3oo+Ssw5DVSLtveNkj
         zjECIzfaNFQ2eerjB1PqzC+ChWdg+QMDKRBQ2lQVnwMNQ0oYG3s5ILTtXqIfNRFGgeJl
         C9mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980396; x=1798585196;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2SZvSHKyz1Fiu8jb16aLL3BIr3WmxgtQyovXoYwTmH4=;
        b=xQuoXmmq04XvRwKI3Q4Ia+llHbieAa2ThUYngNfNQksib1s4jXpQDglgq0Fe7kNloQ
         zhR21GbtwRI5+vkgATDmmDUzrNxZlzv9HSIXf8ntRNJVIGdZ07FbHOuY7o8PLkl4DBFf
         TXi1xvAumsLzkc0Ib7WFdOrpDPs9Da9bd6p8mPozuuAVHPOD1wuWSAoklOqpjkhaZ4rz
         ofQ7HnmxCJg37Ne+tNKC2CL0z374n1gHg2D56P3TVNFPEmQ4Q6fuLriP8WBL3vFh2tmP
         DxeUdbcNW8FLcXAb3L3Nh0lzZq0EMefR3i4YvBJ8q0U16cyE7z+6k+xj/coadHdEe1re
         6CIQ==
X-Gm-Message-State: AB4q+uG21iVgKO55zmKHS2EhD21CO6HdaqMB4XVej3YYHSYbnZmrN9YA
	3K9i+tFalUrWVaRwZdYvuo4N0/eBwRI2EY1DNd9mmkoaaIcLuDGN29JgH/Jm1W9A
X-Gm-Gg: AZFdTZd27EoykTbvXcTkCcU0qy5odoCGSqMN9sGGkbNL6hHawwLc6Co+K7PdaZrmJF3
	IX83jY22ns9c5BjLqH2yS2/f0rCDw5dRrUgrhBIUaVuXOjRijCCRCpa7AxJDp4azNB0Pm2XcSi9
	T3UcOUXA5+vhSwWpXbMDMRNHb1hlJ0mhi2yBWeDYYDSUqAwpiB3Mn8FNOsxGIf0FPe1tNsq7eG4
	FDBNF910Tdv8rXzPa7ug+/8RjbOy6g2BIHu0dLDFojidQgkWN+MzbkRO2ZMj0vD+pLcbAX+HWZT
	rgxaopqAHSsEMCp7aLzW4T7di41DW8gVkJ4vgI9FyRSuorFIy1HG4s9q1QgI5x8W5AOYzilexkc
	pGjnoITaUnCZ7f7POCKdC05F68/n5/4BBj3huda7HM2q4hsb6l73LzpN1Ke9GggdUp+aRgv1YEj
	Zhqq9Sc3ZBgVJjcionm/R+8yEbBahf+KRQIvRzjhrU915LdTgfz4Z9mFP+a1zwzSBC6r5oo4Wkf
	ziNA/zVJRA+ZchGjxjjWEGTjRRrEr0qpLZo96OP/DEF9UTOCASvnCpDDhHX0yRRJ3AJBvff+Op7
	WIaB2iUZrAmb9uNrFFQ1xXUPzNqowAKTxhBixNJEQcF0+fonde4C5qCq
X-Received: by 2002:a05:622b:1d4:20b0:55b:f621:e7cb with SMTP id d75a77b69052e-5608f46348emr57690631cf.21.1797980396208;
        Tue, 22 Dec 2026 14:59:56 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm16594996d6.34.2026.12.22.14.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:55 -0800 (PST)
Message-Id: <38359bc83ad9a7970b82a135476a0db726410094.1797980386.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:46 +0000
Subject: [PATCH v18 7/7] remote: default to --limited-fetch in a shallow
 repository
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
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Matt Hunter <m@lfurio.us>,
    Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

Adding a second remote to a shallow clone used to still fetch every
branch that remote has, since "git remote add" always set up a
wildcard remote.<name>.fetch refspec regardless of how shallow the
repository already was. That defeats the purpose of having cloned
shallow in the first place (for example with --single-branch), and
can make a plain "git fetch" on that remote hang or take a very long
time on a repository with many branches.

Turn --limited-fetch on by default when the repository is already
shallow and neither -t/--track nor --mirror was given, so that
adding a remote there does not by itself commit to following every
branch it has. --no-limited-fetch keeps the previous behavior for
whoever wants it.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-remote.adoc |  9 +++++-
 builtin/remote.c              |  5 ++-
 t/t5505-remote.sh             | 60 +++++++++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+), 2 deletions(-)

diff --git a/Documentation/git-remote.adoc b/Documentation/git-remote.adoc
index 39b9281293..2216a2a752 100644
--- a/Documentation/git-remote.adoc
+++ b/Documentation/git-remote.adoc
@@ -57,6 +57,11 @@ Add a remote named _<name>_ for the repository at
 _<URL>_.  The command `git fetch <name>` can then be used to create and
 update remote-tracking branches `<name>/<branch>`.
 +
+If the repository is already a shallow repository (see linkgit:git-clone[1]
+`--depth`) and neither `-t`, `--mirror` nor `--no-limited-fetch` is given,
+`--limited-fetch` is turned on by default, so that `git fetch <name>` does
+not need to negotiate history for every branch the remote has.
++
 With `-f` option, `git fetch <name>` is run immediately after
 the remote information is set up.
 +
@@ -79,7 +84,9 @@ With `--limited-fetch` option, instead of a `remote.<name>.fetch` refspec
 that tracks all branches, `remote.<name>.fetchRefmap` and
 `remote.<name>.fetchUpstreams` are set up so that a refspec-less
 `git fetch <name>` only fetches branches our local branches are built
-on. See linkgit:git-config[1] for details.
+on. See linkgit:git-config[1] for details. `--no-limited-fetch`
+explicitly disables this, overriding the shallow-repository default
+described above.
 +
 With `-m <master>` option, a symbolic-ref `refs/remotes/<name>/HEAD` is set
 up to point at remote's _<master>_ branch. See also the set-head command.
diff --git a/builtin/remote.c b/builtin/remote.c
index 4e181fa1e8..372d64eeac 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -16,6 +16,7 @@
 #include "rebase.h"
 #include "refs.h"
 #include "refspec.h"
+#include "shallow.h"
 #include "odb.h"
 #include "strvec.h"
 #include "commit-reach.h"
@@ -238,7 +239,9 @@ static int add(int argc, const char **argv, const char *prefix,
 
 	if (!mirror || mirror & MIRROR_FETCH) {
 		bool use_limited_fetch = mirror == MIRROR_NONE && track.nr == 0 &&
-			limited_fetch == 1;
+			(limited_fetch == 1 ||
+			 (limited_fetch == -1 &&
+			  is_repository_shallow(the_repository)));
 
 		strbuf_reset(&buf);
 		if (use_limited_fetch) {
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index 679d22fcec..61cb53a589 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -144,6 +144,66 @@ test_expect_success 'filters are listed by git remote -v only' '
 	test_grep ! "\[blob:none\]" out
 '
 
+test_expect_success 'add remote -t keeps an explicit refspec in a shallow repository' '
+	test_when_finished "rm -rf shallow-add" &&
+	git clone --no-local --depth=1 --branch main --single-branch \
+		one shallow-add &&
+	(
+		cd shallow-add &&
+		git remote add -t main upstream ../two &&
+		test_cmp_config "+refs/heads/main:refs/remotes/upstream/main" \
+			remote.upstream.fetch
+	)
+'
+
+test_expect_success 'add remote keeps the wildcard refspec in a full repository' '
+	test_when_finished "rm -rf full-add" &&
+	git clone --no-local one full-add &&
+	(
+		cd full-add &&
+		git remote add upstream ../two &&
+		test_cmp_config "+refs/heads/*:refs/remotes/upstream/*" \
+			remote.upstream.fetch
+	)
+'
+
+test_expect_success 'a remote added in a shallow repository defaults to --limited-fetch' '
+	test_when_finished "rm -rf shallow-add" &&
+	git clone --no-local --depth=1 --branch main --single-branch \
+		one shallow-add &&
+	(
+		cd shallow-add &&
+		git remote add upstream ../two &&
+		test_cmp_config "+refs/heads/*:refs/remotes/upstream/*" \
+			remote.upstream.fetchRefmap &&
+		test_cmp_config true remote.upstream.fetchUpstreams &&
+		test_must_fail git config get remote.upstream.fetch &&
+		git fetch upstream main &&
+		git branch --set-upstream-to=upstream/main &&
+		git fetch upstream &&
+		git for-each-ref --format="%(refname)" refs/remotes/upstream >actual &&
+		cat >expect <<-\EOF &&
+		refs/remotes/upstream/HEAD
+		refs/remotes/upstream/main
+		EOF
+		test_cmp expect actual
+	)
+'
+
+test_expect_success '--no-limited-fetch overrides the shallow-repository default' '
+	test_when_finished "rm -rf shallow-add" &&
+	git clone --no-local --depth=1 --branch main --single-branch \
+		one shallow-add &&
+	(
+		cd shallow-add &&
+		git remote add --no-limited-fetch upstream ../two &&
+		test_cmp_config "+refs/heads/*:refs/remotes/upstream/*" \
+			remote.upstream.fetch &&
+		test_must_fail git config get remote.upstream.fetchRefmap &&
+		test_must_fail git config get remote.upstream.fetchUpstreams
+	)
+'
+
 test_expect_success '--limited-fetch works in a full repository too' '
 	test_when_finished "rm -rf full-add" &&
 	git clone --no-local one full-add &&
-- 
gitgitgadget
