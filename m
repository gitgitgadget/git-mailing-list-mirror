Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440847;
	b=IB47DDRA5gfWOZ6deyM7GlkFdtUGxl/LndDIIk9KssBkR0peEqpGcAqiAeBMDGGnVe/V
	 oD0lnUWc+YnZ4eXGH8X3rOeiWp6hkXsXp6WIz9/C72zW/NRcuKjYRWPAVKaEVifccQ9CT
	 aaxKltvqQtTDHF0xNNxsza7B0TkqcBO8p/he13r5pZ5w4KnBTzk9uZT+LdAms0thBxeXP
	 CJ4MNqtjPKDMgrEZiH1uO+AkoaoSvy7rIQebK5HQ0lhQrXkA548fTWpQZV83axVlTsZeE
	 vv7TzEftz4k53mHZG60BytC0rjfiPLQUDDYyu6RskTAw/ly+cb07M35z4Izxw4vKAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ifDqGmWo6FXikwmEiGu5RfgW13uaUgqnpaL9hfTSAzw=;
	b=yGL5q5SUPO/RJw3Q9VFlgEd2hB4GdQ/qFMWbYgyeId89gzZZx7St+uWgWb8zUgC4hucs
	 2FyiPF5pC8ABSaJGZ84uzu+Q8HEmbNxijkuu7BXaFHRKwz5MlMvQC0wDf84ROTOio+Qhu
	 32iPIRI4E3K8/vI/BXFkghf0LOMKigHGdRubqcOxbihxHOjgTm6YRECDNrcJ09utd8LfI
	 UvVff4buMJAamzUJz9w9su5+DCaSU3nf+wisM7QgprdE7+vhgp9K1w/AfH3btppL13zTy
	 XZrV3GAY+VrqWGQWfX4ikLeSxKc2J4f2+FDYpURT3L6cplicEXVkO26yROGVmx5GucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba4NS4kb;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EB8606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 17:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58EB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba4NS4kb
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f47a86637fso13039465ad.1
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 09:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440847; x=1798045647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ifDqGmWo6FXikwmEiGu5RfgW13uaUgqnpaL9hfTSAzw=;
        b=ba4NS4kbrS4JxklZnjxtdL3StCqi5A82c8uVtfIIIRPkx/TKA1kYuN18KZkZmLZE4j
         0//tZAU4qENfVFy9hB/Gmemiyf7VuNbQzhjCVFDpL0hBQcMm9Jm+ON5caQAueaeVjbO1
         ODWBZAmU/CSMAuNQotMGhbKvIJEPsvW3DfiPdysQl84I5q8QHnB/PRBKikd4TTbjar8F
         HWXRRfZN3z1wrD152xKgLag23+9nS/iKHJ1Tkz/UgTgp51kiiYY4NJH3ws4juCtPWpUH
         q0s6wK2bODRTnMUTLORJHrCPI3O5reBGdJf0O1WkAn+BLJY3fBWJ86C3UXklg0Dr7tdQ
         /dPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440847; x=1798045647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ifDqGmWo6FXikwmEiGu5RfgW13uaUgqnpaL9hfTSAzw=;
        b=QSJA/Ekzij9OrSmxojXjcPmEGr7oZyJOvkb9Wv7sjp2xl5D625O3aKFK4OZseJhVmA
         KHG24EOuEnedZEX8+x80QcvUa1VTFXVr3RFuTn/ngb8F/cBm4Ks3y+mfuAa7XkvqqaJE
         uc6mG1kBBoLq0ADLBDOAtSHqm4cCxkr4rSGOVSeSLP8ZVbGqhprOt01Z2SaRQL5kUHkG
         LUkMqIqq4RczC+ALL8iVaxgEweRSi9ENB3oqG1G6eFMLscCqCxzHj/avK6Q5sxfBDVfy
         Y99TUKIV/kYd2oV62uZlAWp+KBJoilX5edB9Gavtrqz/QmpoVB+6kYWDpbS+ABPjP6Cc
         WjGw==
X-Gm-Message-State: AB4q+uGougbJ8YI3eSASGZtBJM2Cu5oGNM9WiVdHUL1G3skSazMzMF5f
	GF0/Xqo4QrTZ6hQrfDsYgOlhryZ4lr4uef1To+Tx+sZh3CI58KGsbZyidh5+f7koULo=
X-Gm-Gg: AZFdTZcuFKkBvEeANsNAKV9XHKvkxvCy5/wXyxbb8mKMaU1a/hDKjWjfr5e0R3qk+O/
	180YbZI3+bj9MzIZU9dQQI3j1sdTxb4YZKwVeklw1CrGdhWhMr0u8xwM9Hg/8Em/OihkyZ4MvFW
	bG8rr0m3hw+lLVRBBoyYO4vNaf4JxkKEmb6oLDWMg35rgwUkUzf/8xNW1Ol+kLZVeVs3wnMQoFT
	x6XAmuol2mCng1XD3QsBbfyKCl2wKTnIF+cOekMsVKolFmeR6QnM+aFCpsUIWHUGZ2aHQ9k+RDU
	kJ9m10Tt5TtvngL+wuuZ2GI3Dm2MqQLLpZF9At/whsjoQL3YYDMoz4mFtpwsQSkQ+FLdzA7L5C7
	NLmNnG+9ngzt9vEkkMyusYg49BxIiN0O/pw9p/6W3zApeS232NpSDt4u5jL/bbBHse/n9fz44ij
	yiPvL8aHBmDCd0NtuDLxaR0SorbC6P2+b3TlD0MFAglwEhBQKOaQRbHRtz0GTO11xfRTd3Vp44z
	8GOFKysaKgKueVrJBg3bkgeBSD56V/1T5AY3QSXGhqVmA0taZTGe2o1xqTxE7yOC4Iu4SMfPo8P
	nqwV6NnIhjhHqVVgFh0gBMbIMphuMOjUgf+dX/wsY5Cdtu6Sa3AzR+rRIfwwpGNVJahvUVDzwNJ
	DpOT3K5uQgS2SJK6y4qIv33tjsjFuwhm/CONxpSq/w5lWJ7eIrOPJiBgd45r4hHHnOhfa0sA1VY
	YEChnzpUV9b6MnJXwEETHrsObqGstOEzNJ
X-Received: by 2002:a17:903:388b:b0:2e9:4b65:369f with SMTP id d9443c01a7336-2f51f635587mr30372695ad.34.1797440846499;
        Wed, 16 Dec 2026 09:07:26 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:12b:de0b:7c69:cc67:7bb4:f319])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm52757145ad.61.2026.12.16.09.07.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 09:07:26 -0800 (PST)
From: Manthan Gupta <manthangupta109@gmail.com>
To: git@vger.kernel.org
Cc: Manthan Gupta <manthangupta109@gmail.com>,
	jltobler@gmail.com,
	lists@haller-berlin.de,
	ps@pks.im,
	peff@peff.net,
	newren@gmail.com,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH] object-file: recreate vanished leading directory when finalizing
Date: Wed, 16 Dec 2026 22:36:28 +0530
Message-ID: <20261216170706.15260-1-manthangupta109@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <ayK-AT03u-AHzfsG@denethor>
References: <ayK-AT03u-AHzfsG@denethor>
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

When receive-pack migrates quarantined loose objects, migrate_one()
creates the destination fan-out directory "objects/xx" (or finds it
present) and then calls finalize_object_file_flags() for each object
in it. If a concurrent git-prune-packed(1) finds "objects/xx" empty in
between, it removes it, and both link(2) and rename(2) fail with
ENOENT:

    error: unable to write file ./objects/e2/2d7e6b...: No such file or directory
    error: unable to migrate temporary objects
     ! [remote rejected] HEAD -> main (unable to migrate objects to permanent storage)

A correct push is thus rejected, and the client has to retry. The
same applies to any other user of tmp_objdir_migrate(), as Justin
Tobler pointed out.

This is easy to hit on a busy server: receive-pack itself starts
auto-maintenance after each push, which repacks and runs prune-packed,
and that removes every fan-out directory whose objects got packed.
4e00f13e7e (odb/files: be less aggressive with geometric repacking,
2026-08-11) made it rarer by repacking less often, but the race remains.
The regular loose object writer has a similar problem, which that commit
describes; there the window is narrower because the temporary file is
created inside the destination directory.

Teach finalize_object_file_flags() to handle ENOENT like the vanished
destination file case added in d7fcbe2c56 (object-file: retry linking
file into place when occluding file vanishes, 2025-01-06): if the source
file still exists, recreate the directory that is to contain the
destination and retry, bounded by the same retry counter. Only the last
path component is recreated, with the same permissions as other object
directories, so a missing object database or a missing source is still
reported as an error. Report the errno of the failed link(2) or
rename(2) rather than one from the recovery attempt.

The tests use a new "test-tool object-file finalize" to start from the
state the race leaves behind, a missing destination directory, without
needing to win it.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Manthan Gupta <manthangupta109@gmail.com>
---
 Makefile                    |  1 +
 object-file.c               | 40 +++++++++++++++++++++-
 t/helper/meson.build        |  1 +
 t/helper/test-object-file.c | 26 ++++++++++++++
 t/helper/test-tool.c        |  1 +
 t/helper/test-tool.h        |  1 +
 t/t5547-push-quarantine.sh  | 67 +++++++++++++++++++++++++++++++++++++
 7 files changed, 136 insertions(+), 1 deletion(-)
 create mode 100644 t/helper/test-object-file.c

diff --git a/Makefile b/Makefile
index db8f7f5c60..d934a0b020 100644
--- a/Makefile
+++ b/Makefile
@@ -840,6 +840,7 @@ TEST_BUILTINS_OBJS += test-match-trees.o
 TEST_BUILTINS_OBJS += test-mergesort.o
 TEST_BUILTINS_OBJS += test-mktemp.o
 TEST_BUILTINS_OBJS += test-name-hash.o
+TEST_BUILTINS_OBJS += test-object-file.o
 TEST_BUILTINS_OBJS += test-online-cpus.o
 TEST_BUILTINS_OBJS += test-pack-deltas.o
 TEST_BUILTINS_OBJS += test-pack-mtimes.o
diff --git a/object-file.c b/object-file.c
index 4c3e9d960e..e07cfb7316 100644
--- a/object-file.c
+++ b/object-file.c
@@ -380,6 +380,41 @@ static int check_collision(const char *source, const char *dest)
 	return ret;
 }
 
+/*
+ * Called when moving `tmpfile` to `filename` failed with ENOENT. The
+ * directory that is to contain `filename` may have been removed by a
+ * concurrent process even if our caller created it just before: both
+ * git-prune-packed(1) and git-prune(1) remove fan-out directories of the
+ * object database once they are empty. Recreate that directory so that the
+ * caller can retry.
+ *
+ * Only the last path component is recreated. Returns 0 if the directory
+ * exists afterwards and `tmpfile` still exists, so that retrying may
+ * succeed, or -1 otherwise (e.g. because it is `tmpfile` that is missing).
+ */
+static int recreate_vanished_directory(struct repository *repo,
+				       const char *tmpfile, const char *filename)
+{
+	struct strbuf dir = STRBUF_INIT;
+	const char *slash = find_last_dir_sep(filename);
+	struct stat st;
+	int ret = -1;
+
+	if (!slash || lstat(tmpfile, &st) < 0)
+		return -1;
+
+	strbuf_add(&dir, filename, slash - filename);
+	if (mkdir(dir.buf, 0777) && errno != EEXIST)
+		goto out;
+	if (adjust_shared_perm(repo, dir.buf))
+		goto out;
+	ret = 0;
+
+out:
+	strbuf_release(&dir);
+	return ret;
+}
+
 /*
  * Move the just written object into its final resting place.
  */
@@ -430,8 +465,11 @@ int finalize_object_file_flags(struct repository *repo,
 			ret = errno;
 	}
 	if (ret) {
+		if (ret == ENOENT && retries++ <= 5 &&
+		    !recreate_vanished_directory(repo, tmpfile, filename))
+			goto retry;
 		if (ret != EEXIST) {
-			int saved_errno = errno;
+			int saved_errno = ret;
 			unlink_or_warn(tmpfile);
 			errno = saved_errno;
 			return error_errno(_("unable to write file %s"), filename);
diff --git a/t/helper/meson.build b/t/helper/meson.build
index 5ce0251b45..6c24253ea1 100644
--- a/t/helper/meson.build
+++ b/t/helper/meson.build
@@ -37,6 +37,7 @@ test_tool_sources = [
   'test-mergesort.c',
   'test-mktemp.c',
   'test-name-hash.c',
+  'test-object-file.c',
   'test-online-cpus.c',
   'test-pack-deltas.c',
   'test-pack-mtimes.c',
diff --git a/t/helper/test-object-file.c b/t/helper/test-object-file.c
new file mode 100644
index 0000000000..a82d3601f9
--- /dev/null
+++ b/t/helper/test-object-file.c
@@ -0,0 +1,26 @@
+#define USE_THE_REPOSITORY_VARIABLE
+
+#include "test-tool.h"
+#include "config.h"
+#include "environment.h"
+#include "object-file.h"
+#include "repository.h"
+#include "setup.h"
+
+/*
+ * test-tool object-file finalize <tmpfile> <filename>
+ *
+ * Move <tmpfile> to <filename> with finalize_object_file(), so that tests
+ * can control the state of the destination directory, e.g. to simulate an
+ * object fan-out directory that a concurrent git-prune-packed(1) removed
+ * after the caller had created it.
+ */
+int cmd__object_file(int argc, const char **argv)
+{
+	if (argc == 4 && !strcmp(argv[1], "finalize")) {
+		setup_git_directory(the_repository);
+		repo_config(the_repository, git_default_config, NULL);
+		return !!finalize_object_file(the_repository, argv[2], argv[3]);
+	}
+	die("usage: test-tool object-file finalize <tmpfile> <filename>");
+}
diff --git a/t/helper/test-tool.c b/t/helper/test-tool.c
index a12a7120d4..1f53c25e60 100644
--- a/t/helper/test-tool.c
+++ b/t/helper/test-tool.c
@@ -48,6 +48,7 @@ static struct test_cmd cmds[] = {
 	{ "mergesort", cmd__mergesort },
 	{ "mktemp", cmd__mktemp },
 	{ "name-hash", cmd__name_hash },
+	{ "object-file", cmd__object_file },
 	{ "online-cpus", cmd__online_cpus },
 	{ "pack-deltas", cmd__pack_deltas },
 	{ "pack-mtimes", cmd__pack_mtimes },
diff --git a/t/helper/test-tool.h b/t/helper/test-tool.h
index 32ba51e394..32a575d345 100644
--- a/t/helper/test-tool.h
+++ b/t/helper/test-tool.h
@@ -41,6 +41,7 @@ int cmd__match_trees(int argc, const char **argv);
 int cmd__mergesort(int argc, const char **argv);
 int cmd__mktemp(int argc, const char **argv);
 int cmd__name_hash(int argc, const char **argv);
+int cmd__object_file(int argc, const char **argv);
 int cmd__online_cpus(int argc, const char **argv);
 int cmd__pack_deltas(int argc, const char **argv);
 int cmd__pack_mtimes(int argc, const char **argv);
diff --git a/t/t5547-push-quarantine.sh b/t/t5547-push-quarantine.sh
index 3426aec531..273d8c70a4 100755
--- a/t/t5547-push-quarantine.sh
+++ b/t/t5547-push-quarantine.sh
@@ -163,4 +163,71 @@ test_expect_success 'rev-list --alternate-refs in a hook skips own refs' '
 	test_must_be_empty hook-alternate-refs
 '
 
+# Migrating quarantined objects creates the fan-out directory "objects/xx"
+# and then links each object into it. A concurrent git-prune-packed(1), e.g.
+# run by auto-maintenance after another push, may remove that directory in
+# between if it is empty. The tests below start from the state that race
+# leaves behind: the object is about to be moved, but its destination
+# directory is gone.
+test_expect_success 'setup vanished fan-out directory' '
+	git init --bare vanish.git &&
+	mkdir vanish.git/objects/tmp_objdir-test-x &&
+	echo object-content >vanish-content
+'
+
+for mode in link rename
+do
+	test_expect_success "finalize recreates vanished fan-out directory ($mode)" '
+		test_when_finished "rm -rf vanish.git/objects/ab" &&
+		obj=objects/ab/cdef0123456789abcdef0123456789abcdef01 &&
+		src=objects/tmp_objdir-test-x/obj &&
+		cp vanish-content vanish.git/$src &&
+		test_path_is_missing vanish.git/objects/ab &&
+		test_config -C vanish.git core.createObject $mode &&
+		(
+			cd vanish.git &&
+			test-tool object-file finalize $src $obj
+		) &&
+		test_cmp vanish-content vanish.git/$obj &&
+		test_path_is_missing vanish.git/$src
+	'
+done
+
+test_expect_success 'finalize fails if the source vanished, without creating directories' '
+	(
+		cd vanish.git &&
+		test_must_fail test-tool object-file finalize \
+			objects/tmp_objdir-test-x/missing \
+			objects/cd/ef0123456789abcdef0123456789abcdef0123 2>err &&
+		test_grep "unable to write file.*No such file or directory" err
+	) &&
+	test_path_is_missing vanish.git/objects/cd
+'
+
+test_expect_success 'finalize does not recreate more than the last directory' '
+	cp vanish-content vanish.git/objects/tmp_objdir-test-x/obj &&
+	(
+		cd vanish.git &&
+		test_must_fail test-tool object-file finalize \
+			objects/tmp_objdir-test-x/obj objects/no-such-dir/ab/cdef 2>err &&
+		test_grep "unable to write file.*No such file or directory" err
+	) &&
+	test_path_is_missing vanish.git/objects/no-such-dir
+'
+
+test_expect_success POSIXPERM 'recreated fan-out directory honors core.sharedRepository' '
+	test_when_finished "rm -rf vanish.git/objects/ef" &&
+	cp vanish-content vanish.git/objects/tmp_objdir-test-x/obj &&
+	test_config -C vanish.git core.sharedRepository group &&
+	(
+		cd vanish.git &&
+		test-tool object-file finalize objects/tmp_objdir-test-x/obj \
+			objects/ef/0123456789abcdef0123456789abcdef012345
+	) &&
+	# group permission bits only; the rest depends on the umask
+	echo rwx >expect &&
+	test_modebits vanish.git/objects/ef | cut -c5-7 >actual &&
+	test_cmp expect actual
+'
+
 test_done
-- 
2.55.0

