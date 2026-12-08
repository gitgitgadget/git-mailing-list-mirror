Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753554;
	b=pKjCqrQiR23wSh2QhJJvVCXFtA/Uu/IMs8Ia4RjxXdjKC+/bJM7wzTyBsLpHHrt1xL3b
	 L08kP011dmmD4xYDj3pQtNoEOJzcB7t3YBEFgbCuECKON9WxUkyQuNxEGfBg/IiG4rWya
	 TOpn5U8NU+5xCiRH9rko5+wf2+v+jW2tB/oi3B6AEfUp/QPeQGKzrD+gJ1Ti7wR7J1OIj
	 gY0fVcKEi1qbcVtJdlEwHcRaDGBAKZD2kZOaUYZ2H1D6JYajXygAv1vs0pSMNKyEEsjVh
	 4T/xcWDR1Kt03pjmS6z3kfKrHHAo92IVWMxSMuUwrTZJvOtgzesaZyz9y3cYIFIOTcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753554;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:
	 References:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=3rn3WECICCptWWO7VGkpcJaH9DZ5s4fZiNUB0Xj+kXA=;
	b=5IC2bA+3j7lCQEAVQtXleLcUYY0WPAhtPahIxBDiEttF/MaBjAEGyRCthsMivRX8jezR
	 NmopxWHOOJhfuBZX6SfhSrkk7ZWWEvq6INkZdT4Cje51YQy5u9K7Xp7zbAZWbjOahE6bv
	 BGrQ1PZO4IHDVf5YY7N8jJL7Y0Piry/6KtQ/1djPkIsocMQQ3bEyCbWvPiVyFem+45cXX
	 q9Yo9zmJmIk8chl5B4vVf2Rw+wi5C5ZL2On/GwwBoT/xypf8y6cWs0WkLnXr44FYgvld/
	 PGLrhQWysJBIF/7vARHjQAxqFT5jjiASqhOZrXhfWMza0u/VHeuA63fiS4SXehnikjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfPYQ9cO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A55F606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 18:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfPYQ9cO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796753554;
	b=EU3DkICyXS0vkf4bIORoH9y4GnMLExosgWGw9VDqPFoQE7rnMe1IS12MjNA7+ixFQE4v
	 vfasAzbDhcfFePXbTPXQjx96a6K1XC0q5hU//jMuvdPthw76ekcLuFRWPgfS+8JkEsLRn
	 ri7snezPN+j1h22H66ypneSfUij+cS+z/NuiBWr5LbSp2uMbUqAvjC7cqsN46sHqvOj0o
	 mvJBcnB2TiP3LHKyO/Mz/I3PsrLjA6ohtgG9iaNaIgukoxhuqEcL8ogxK/YXhAYes+g3S
	 9W0TUWlcIcgpJZxWFAvy1KPuw1AmXJitiW94rZFvCqN7WGYtoIOphkqMow3DnTqM+HA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753554;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:References:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3rn3WECICCptWWO7VGkpcJaH9DZ5s4fZiNUB0Xj+kXA=;
	b=EG7+EoXBwrv6awKfyP4Fs4iLCFYamy4pKFyDYEaXVMacxDsIUMBmCzEEUHbRWLhlNlsR
	 +q3WgF+dWq4eSxEbkrYfu2R91IgvMuF/FG6bQ1KyhRa05qyQB24WxvN299u+HB8oc7bHD
	 WPq/FrPxmxltC9KmpRVtKQFh8p19m/dk1QciZOJllMw+kUGdJEQAh+R63Yq0UqiCAYo6D
	 Lf022anjCQUd7qr0YX84/UG2l9cMGxTm9++Xxjv1MhXfeBwkZ3JKZdUxeHk3WY5QIPav8
	 +F9W2cYxeWK7+pmuAISlpMWOrXK+HWFa/rMxYoNZrthRGS8EtNScpT3QmDAf3gML4kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C4041F00A12;
	Tue,  8 Dec 2026 18:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753553;
	bh=3rn3WECICCptWWO7VGkpcJaH9DZ5s4fZiNUB0Xj+kXA=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=kfPYQ9cO6k1TzfnlEUsdloSyAeCtImc2r3nHog4m2P08a0GnHKz88GzFqq+XzDcLV
	 wXG9gwTgqr+IAtF8hjmpvu6AYTJfNpwn++eMM0+OIaXSQri/q67aZctpCEMd+OFtBY
	 O7pcqLyMqnu1hG/SdhNb/7tsUyrmjW4+pSJ/+l7WN+9zGLZcvLjyM/9B3n/ofKY68X
	 sqcF3huIWpTAegKYJVmW/go1+WFkVw8k6ohZRVA5vZbYQ0F3f2ECs6V99vhbh4MsFJ
	 qZyagOg4I9fMhdOp2vXZ/97L54NgWcBuWTjjary5TqhJYfaCFp6NsaXiLKAo8JgSaO
	 19yDkxbvs35ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F01E51460;
	Tue,  8 Dec 2026 18:12:32 +0000 (UTC)
From: Elvis Pranskevichus via B4 Relay <devnull+el.prans.net@kernel.org>
Date: Tue, 08 Dec 2026 10:12:32 -0800
Subject: [PATCH v2] diff: honor --no-optional-locks when refreshing the
 index
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-diff-optional-locks-v2-1-c8bcc406549a@prans.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4X07BpaRMCT/2E41HYrq6Yl3Uo0h
 H+34N1kLi95MzMLxkjI4lTMIuJETMFnULtCmEH7GwLZzEKV6ihVWYEl5yCMKXv6Cc9gHgyds12
 Hh7pF24jcHCM6em+rl/7H/Lre0aR1ajUG4hTiZ7ud5Or9f5gkSDC6cjllK5v6PEbtee8xiX5Zl
 i/+8y+9yAAAAA==
X-Change-ID: 20261203-diff-optional-locks-9fd99e458ed7
In-Reply-To: <20261203-diff-optional-locks-v1-1-ca3fa3f08175@prans.net>
References: <20261203-diff-optional-locks-v1-1-ca3fa3f08175@prans.net>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Jeff King <peff@peff.net>, 
 Elijah Newren <newren@gmail.com>, Elvis Pranskevichus <el@prans.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4309; i=el@prans.net;
 h=from:subject:message-id;
 bh=zfkCJwMQ1CrWBWbFsNgkUgws7J8vxcL2uxWjyOYiusY=;
 b=owEBiQJ2/ZANAwAIAVA2MjqpipzsAcsmYgBrGEiQYlM35hO4oy0ZXAMTeaZaRiABWcXIHilLC
 q5JIXFYwoKJAk8EAAEIADkWIQTBxwvgDTX/s9V480tQNjI6qYqc7AUCaxhIkBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQUDYyOqmKnOzyJhAAmfetD3dohGua0OjBaVwR0Qvb0BOAnuh
 +XU87ktO8K5r8IraN6UHev6umUWLb2efc/WDsnWnye7y7EOISEwQPoQU05nQ2ZslpRsytkhJbos
 nVK+Va9+mfEXb5VdVY50jxanSNlkE4OAeMxjIpTasSjC7cf370G0IjN+LDwaC27CvCYElXFNUe3
 /HFvvj/xIocirJhdMa5xFqFIoEEUXEBGbNVX3ZE1lPwfPibKqAxVr1+WGasVQ4k3rS5KwNkxvbA
 nsG5oORX9Rku3vDTwJmS2RzqUA17+txstNmygu+VQnTBq4RfMrdBqWoZ0KzT0qA+zfbk9S7nDwR
 iHvAGraGi/Mkv8Z3czHzT2PeKYbaFmJnO+J60gHUX2tOp3bDARqXzavsWDSwAF8f2orJYFguP9Y
 ismKUpPusKTRHJPi0qv7a4K1pETyzU18wwFzmCXkGWyXTI0jpQfRg7Sk3S2ziTKexTwgJdFsksm
 ypZWkaoRp8t/jnG3kWUfcUdqlrlOebNS2+NTbtIAAWKUgtXzYRT3LzScEvEqe53lbbJO6b3m85X
 G+a5Ud8ZEhaVfGnhcqCGIDksoqa9YrEm7RnBLP3ONi68beuP1/2wCO2CWm/w/TL+rs49zQAdAo6
 5Gpi/ygCGbCFWPK1+Y6eiJbp1+akjyS2WGfQYcngGBLHp8WqHzAw=
X-Developer-Key: i=el@prans.net; a=openpgp;
 fpr=DC5DF68AFF7AB9EFA5AD2E09C105B3AAFCEA6BB1
X-Endpoint-Received: by B4 Relay for el@prans.net/default with auth_id=1735
X-Original-From: Elvis Pranskevichus <el@prans.net>
Reply-To: el@prans.net
Content-Transfer-Encoding: 7bit

From: Elvis Pranskevichus <el@prans.net>

When "git diff" compares the work tree with the index and finds paths
whose stat information changed but whose contents did not, it takes the
index lock and writes the refreshed stat information back.  27344d6a6c
(git: add --no-optional-locks option, 2017-09-27) taught "git status" to
skip this opportunistic write, so that tools running in the background
do not hold index.lock while the user runs a command, but "git diff"
still takes the lock and ignores --no-optional-locks.  Fix this.

Signed-off-by: Elvis Pranskevichus <el@prans.net>
---
Changes in v2:
- Drop the note in config/diff.adoc; the GIT_OPTIONAL_LOCKS entry in
  git.adoc already covers it.
- Refill the whole GIT_OPTIONAL_LOCKS entry, whose first line was
  already overlong, instead of keeping the diff to the changed lines.
- Move the tests into t7508-status.sh, next to the --no-optional-locks
  test for status, instead of a new t4075.
- Link to v1: https://patch.msgid.link/20261203-diff-optional-locks-v1-1-ca3fa3f08175@prans.net
---
 Documentation/git.adoc | 13 +++++++------
 builtin/diff.c         |  4 ++++
 t/t7508-status.sh      | 21 +++++++++++++++++++++
 3 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/Documentation/git.adoc b/Documentation/git.adoc
index 1aa0608bae..1f463166fe 100644
--- a/Documentation/git.adoc
+++ b/Documentation/git.adoc
@@ -1040,12 +1040,13 @@ only affects clones and fetches; it is not yet used for pushes (but may
 be in the future).
 
 `GIT_OPTIONAL_LOCKS`::
-	If this Boolean environment variable is set to false, Git will complete any requested operation without
-	performing any optional sub-operations that require taking a lock.
-	For example, this will prevent `git status` from refreshing the
-	index as a side effect. This is useful for processes running in
-	the background which do not want to cause lock contention with
-	other operations on the repository.  Defaults to `1`.
+	If this Boolean environment variable is set to false, Git will
+	complete any requested operation without performing any optional
+	sub-operations that require taking a lock. For example, this will
+	prevent `git status` and `git diff` from refreshing the index as a
+	side effect. This is useful for processes running in the
+	background which do not want to cause lock contention with other
+	operations on the repository. Defaults to `1`.
 
 `GIT_REDIRECT_STDIN`::
 `GIT_REDIRECT_STDOUT`::
diff --git a/builtin/diff.c b/builtin/diff.c
index 18b1083e98..c70f93ba29 100644
--- a/builtin/diff.c
+++ b/builtin/diff.c
@@ -18,6 +18,7 @@
 #include "diff.h"
 #include "diff-merges.h"
 #include "diffcore.h"
+#include "environment.h"
 #include "preload-index.h"
 #include "read-cache-ll.h"
 #include "revision.h"
@@ -239,6 +240,9 @@ static void refresh_index_quietly(void)
 	struct lock_file lock_file = LOCK_INIT;
 	int fd;
 
+	if (!use_optional_locks())
+		return;
+
 	fd = repo_hold_locked_index(the_repository, &lock_file, 0);
 	if (fd < 0)
 		return;
diff --git a/t/t7508-status.sh b/t/t7508-status.sh
index e10c961268..968d27cb19 100755
--- a/t/t7508-status.sh
+++ b/t/t7508-status.sh
@@ -1681,6 +1681,27 @@ test_expect_success '--no-optional-locks prevents index update' '
 	! test_is_magic_mtime .git/index
 '
 
+test_expect_success '--no-optional-locks prevents index refresh by diff' '
+	echo content >diff-locks &&
+	git add diff-locks &&
+	test-tool chmtime -10 diff-locks &&
+	test_set_magic_mtime .git/index &&
+	git --no-optional-locks diff -- diff-locks >out &&
+	test_must_be_empty out &&
+	test_is_magic_mtime .git/index &&
+	git diff -- diff-locks >out &&
+	test_must_be_empty out &&
+	! test_is_magic_mtime .git/index
+'
+
+test_expect_success 'GIT_OPTIONAL_LOCKS=0 prevents index refresh by diff' '
+	test-tool chmtime -10 diff-locks &&
+	test_set_magic_mtime .git/index &&
+	GIT_OPTIONAL_LOCKS=0 git diff -- diff-locks >out &&
+	test_must_be_empty out &&
+	test_is_magic_mtime .git/index
+'
+
 # The fsmonitor hook runs while status reads the index, before status
 # takes the lock, and stands in for a user command that updates the
 # index at that moment.

---
base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
change-id: 20261203-diff-optional-locks-9fd99e458ed7


