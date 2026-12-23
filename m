Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.149.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041217;
	b=c5MOcHpfIG8s1+NeP97uezXME6KsV1CGZMVfXnU7h/kijjyR9brFV8D0NZGkmiKi9Euf
	 /5BssZe88tnbKK7M3R/gy0Avp1TUXH+/3jPXzIbWbFaRNtrbjKIYtXjd+o4lAcmfQcJTc
	 4jhr6ATdA2kEzYpgal0qoM1bRIooUjtU45qRaCFolhQcEMbq1XiLq7TRCtjnn4wEJ8QJW
	 sNPtbOslXGMIq0bEVHN6yzyaPQKUK/+nnwQZH8eC5USRRoucmuIZETPK3yvE6JHD0PbE0
	 A8koIpp4BiDzMI8ObYA1BsupXQLGdg2ttD3u4n8M83VaAzdlfJPwu/wR511mMyiyIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041217;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Smurf-Spam-Score:X-Smurf-Whitelist;
	bh=OK4XbMhveW48OHFPpc+Hh7nAcOYCduygvwEapvB6wic=;
	b=d2xQSKxNElPON8TXYFNdQieb7vhqaEQi9blsOz4AdIxKTXQh3nErveGWk+bknPim2JfO
	 AYI5pwALFoKGfT7+FsU2n/zuvZrvcrW9s9vLuEzidRsDpq5r6MsESRikW8P9gE9NeU87C
	 kLWL0wo9H5IqDy6a20s5PPKZLMUlnvi6Vy0I9mXL63IFeCg/duxLNPafGZAxJRWX0oD86
	 jYneFQZFxxsRZO1LwsNU/SMUPgzup2ugxkv7lrAgA6pDR8QK8RpT38jpFTv659FIHLUAG
	 UAK3MmXRZ9TyCy8IzjxKHvigF2tDDlPnNHR3RziqhBjnCywkgC8JpPlcpFe9CZcGTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=urlichs.de;
	spf=fail smtp.mailfrom=urlichs.de;
	dkim=pass header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=hAKkYlxi;
	arc=none smtp.remote-ip=213.95.149.21
Received: from mail.m-u.xyz (mail.m-u.xyz [213.95.149.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960B4606A338
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960B4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=urlichs.de
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=urlichs.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=hAKkYlxi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=urlichs.de;
	s=20160512; h=Message-ID:Date:From;
	bh=OK4XbMhveW48OHFPpc+Hh7nAcOYCduygvwEapvB6wic=; b=hAKkYlxiSqasN//H/k06iFwLlI
	3/JB/PALaHVei2RXsK4tKRvG1poNS7AK/NQRcdrNb6EcCl2hQxr9cX1W8DsKF4YPHSlX4rvzUYOFO
	qX4iNBXSAB0NN8SzR4wSeLR9y+BSp8l7qF+y1tt9+sxWE+uwlLt4dhw6GM79RbKJgBIiPakDzQL+q
	LC2zzztai3+3LQ5BJtU+JhFh/F2+FDe/QW29KqO5KaMC1TaDtkdoS/oKOX5HTZGTsmBiCpRsC2ES1
	sfoSf5STL2PDPxYsffcjPIvrHR7Us9MhMPBEg5/HNkM9SySxC2bmSMd3YMKgt//u9EENalAc3E2ft
	v1EZClkgcmoqzd9UYf2qZAohO5o7Mt4x0SKSJoq7KmKUuBu2kbN49RCCj0rkCxfIVBpDKBTXrG+25
	cV+HktE02BahhQS++RmasaPjg3NJMu+oz1iijtjtxgGoN/SyWke9Y56RsfAuGTS24y6ae7PT7jN96
	wM9qValn0S5sqKYYUBpsInUvVKBsBNqhRZA71XdcWa5e2gynf2OE4yUpVUi4qAYznIEfGqx4OiuvX
	xqpB4OF8JklU2UIVSN+VCk+W1dHin3HsoAjsDBvt9muS7KZpdNNXV8vsaIwkdmLlZtlSrcg/InSNL
	wgBvUy7sCjjJa1tP61ULEaq5F7q6uyFk8dkpm34ak=;
Received: from bea.m-u.xyz ([2001:780:107:300::3d] helo=s-bea.alias.smurf.noris.de)
	by vm-mail with esmtp (Exim 4.98.2)
	(envelope-from <matthias@urlichs.de>)
	id 1xgOPA-000000003n0-3GJC;
	Wed, 23 Dec 2026 16:37:31 +0100
From: Matthias Urlichs <matthias@urlichs.de>
To: git@vger.kernel.org
Cc: iayaou@groupbees.fr,
	me@jaspermayone.com,
	avarab@gmail.com,
	gitster@pobox.com,
	ps@pks.im,
	stolee@gmail.com,
	Matthias Urlichs <matthias@urlichs.de>
Subject: [PATCH 1/3] dir: respect worktree config when setting core.worktree
Date: Wed, 23 Dec 2026 16:36:18 +0100
Message-ID: <20261223153621.3834-2-matthias@urlichs.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223153621.3834-1-matthias@urlichs.de>
References: <20261223153621.3834-1-matthias@urlichs.de>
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
X-Smurf-Spam-Score: 1.2 (+)
X-Smurf-Whitelist: +relay_from_hosts

connect_work_tree_and_git_dir() always writes core.worktree to the
repository's "config" file. If the submodule has
extensions.worktreeConfig enabled, a core.worktree in config.worktree
takes precedence, so after e.g. "git mv" the submodule still points to
its old location and is unusable. In addition, the value written to
the shared file applies to all linked worktrees of the submodule.

Write to config.worktree when the extension is enabled.

Signed-off-by: Matthias Urlichs <matthias@urlichs.de>
---
 dir.c         | 12 +++++++++++-
 t/t7001-mv.sh | 21 +++++++++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/dir.c b/dir.c
index 269dccb967..1265d35ef4 100644
--- a/dir.c
+++ b/dir.c
@@ -4194,6 +4194,7 @@ void connect_work_tree_and_git_dir(const char *work_tree_,
 	struct strbuf gitfile_sb = STRBUF_INIT;
 	struct strbuf cfg_sb = STRBUF_INIT;
 	struct strbuf rel_path = STRBUF_INIT;
+	struct repository_format format = REPOSITORY_FORMAT_INIT;
 	char *git_dir, *work_tree;
 
 	/* Prepare .git file */
@@ -4212,7 +4213,16 @@ void connect_work_tree_and_git_dir(const char *work_tree_,
 	/* Write .git file */
 	write_file(gitfile_sb.buf, "gitdir: %s",
 		   relative_path(git_dir, work_tree, &rel_path));
-	/* Update core.worktree setting */
+	/*
+	 * Update core.worktree setting. With extensions.worktreeConfig it
+	 * belongs in config.worktree: a value there overrides the shared
+	 * config, and one in the shared config would leak into the linked
+	 * worktrees of this repository.
+	 */
+	read_repository_format(&format, cfg_sb.buf);
+	if (format.worktree_config)
+		strbuf_addstr(&cfg_sb, ".worktree");
+	clear_repository_format(&format);
 	repo_config_set_in_file(the_repository, cfg_sb.buf, "core.worktree",
 				relative_path(work_tree, git_dir, &rel_path));
 
diff --git a/t/t7001-mv.sh b/t/t7001-mv.sh
index 719562a118..69ff17601f 100755
--- a/t/t7001-mv.sh
+++ b/t/t7001-mv.sh
@@ -569,6 +569,27 @@ test_expect_success 'mv issues a warning when section is not found in .gitmodule
 	git diff-files --quiet
 '
 
+test_expect_success 'git mv moves a submodule with extensions.worktreeConfig' '
+	test_when_finished "rm -rf wtconfig" &&
+	git init wtconfig &&
+	(
+		cd wtconfig &&
+		git init upstream &&
+		test_commit -C upstream one &&
+		git -c protocol.file.allow=always submodule add ./upstream sub &&
+		git -C sub config extensions.worktreeConfig true &&
+		git -C sub config --worktree core.worktree ../../../sub &&
+		git -C sub config --local --unset core.worktree &&
+		mkdir deep &&
+		git mv sub deep/sub &&
+		git -C deep/sub status &&
+		echo ../../../deep/sub >expect &&
+		git config -f .git/modules/sub/config.worktree core.worktree >actual &&
+		test_cmp expect actual &&
+		test_must_fail git config -f .git/modules/sub/config core.worktree
+	)
+'
+
 test_expect_success 'mv --dry-run does not touch the submodule or .gitmodules' '
 	rm -rf mod &&
 	git reset --hard &&
-- 
2.55.0

