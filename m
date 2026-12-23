Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010244;
	b=kC4JJl/ET6VpIMNAb++Bv8AFBG6fKgcE7F9lylJ46yAZ3amM45gWjyLXR5SSopyzOAXX
	 3+/rhrNRB+jkmH9dlMY+xYdiVkji4KWXZZvqC+WslWS/t3+bFnJ4Rr1Ew7eKiTEXiHdOQ
	 ZXtqMoCd+XB9atC1SBrZ0l87o2WjU5kBEve1OazEX8SM6Nf76hnbf+D6SVGbqy5G1P2O2
	 hni6UX24HQ1ThzCetI24jTt6+PPb97xeUOCmnYWJauyZg31tFwka/QZjj4TYJW7AMBrik
	 swgurV2BrinIq6dKKF2CJiJRwrnb3E/y9z+mVyImKWvTqinz1Q0gIRYp9QQbc+pYbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jxXdCrKOhkeNNJEO7vqX6P4JG/aS8bHg0kXtLARtU44=;
	b=yoTIsANhYAPF+lDDmN/EMsTnGefo3Aft2AoGCeyaUipsuIlmSf8lR6u7V57fB6uKxXPy
	 jCLniPNg3ZyHqYnQb9hSbp0ybogovTK/+IDeMprhWpgUwAEv8XV9MMRmmfLNGpnoaU/c6
	 RKUC80Jdzgbx5vv/5lKliakRjoYyq64B+4GGCgMU2dMVp8hquGhPyhiFARpaMKsymNcEG
	 hv3ZGQX42rPzvWGfO2JUuwfr1oi8/XP1xphzxryzJGqLpFY2Y57GbUb3gramTX2ma3Hxh
	 gJ6hSLuaxxgzPZZvz2z3IyPNcCfHLT/3v9/ZRqVRnWvwS4pKuVgLH4hi6w23oIvHXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrtFkquC;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D32606A338
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D32606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrtFkquC
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so1081243a91.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010243; x=1798615043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxXdCrKOhkeNNJEO7vqX6P4JG/aS8bHg0kXtLARtU44=;
        b=TrtFkquC+AP/n888LT+Sb4O/l3unF0u1ZKT1aEaAon1Fe70zEUFVZTp2eIv/lLbqMq
         hcSzOptUfaBtcql9/RGZ/gWPGRYfqlNzIrarDNC/i/ASuOJsBbaeMEuVcgmZwnOry0Hb
         uG36L0oTNg2iBSsuJM8yulMXuDuyNkNz9nHe/myfCZ7uLq1hbtER/PuZwsq8HG2iBzzj
         Wr4qwfNnpvrn6ZF3Z77V3uQUHPZstfiXmT8IAt9ifc8vTOXK80tCRfoToNpwG7NscZLc
         Y8cEBwpgEAMulOix25Nry499R5D2hiwRXqyteCXbJEchSfHBH1gPCVhLr3in2/QxmpCi
         34jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010243; x=1798615043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxXdCrKOhkeNNJEO7vqX6P4JG/aS8bHg0kXtLARtU44=;
        b=QgD7b3JdXC10mPPznTZKO46iYgoyO7ZYUQk/8yRHZU4hpMofmSahPpximqKsdmdP78
         bQp7+6PN/cKeo9zQCZ7ullvqeJvcIA/bRslSJ5ngTeXGP5hpZC9ZSUkbPmWu3YcyQMLC
         GRYfq0gs86eTkeIy5psH6yk8E9oYFdNjS8AY5Leb3T49d9A+Oj9apI4L3SvBMHxfB77Y
         pLG265jslVHR8iplinLRuGe+UVEI6gAnksTjjn2mt0KyQBaUq7JppT5y4+4PKtVWZHCk
         QIdSgvphbpp1zBhS77UcAn8pf5RMITLlz48GgeGVBuV/sO3Y9IY7xtaP1owO0bJgnknX
         bHjg==
X-Gm-Message-State: AB4q+uHfcyDnKuzasxru2bNK9wVXAIe1dgzFJ41zvb9S1Yy8uzm02JIa
	Cyz86N4buPJppyFMgND38eVUGQeI7MxRheUqi9w96JS/HIThp+KqL/UVgetagqoP
X-Gm-Gg: AZFdTZctZPnIzIxYu8TU2KU+DYG/zBqgKJtfIVL5tkwbgwy/TjLUorsi3HjDRi82nhN
	UaMLVHslbZ5ogbWzenzTUCY4zX68pSXq7eMB77h+lNRc34kC2WvX/+ARwqtG9hK0/oXzJDZJ2hg
	d83lqg0qBm7j03IRvEOuRUBlTcVuRWjbAhENgLRhw4TLaxySNGlPuNWMGdQFQRGwKjJusqt4wT8
	St8xTWMWftvo4ILl0ITHCI83qHcOBPYjiSp/0LDUhKvfnuiyfFVc4Abs+fd1nVfc/1sfOg6v+SG
	IKB+5XZTJ9011WaK+/Iiy9togBaJcoaNOiuhXVN8guuopU8aVqXSwTBEZNryWql8HYwh5/YAZzU
	n0x88RX87uLtdJuhQnPn1Bgi0MK7nnXnTecc9srOqcBbIbwarqu8b1TyycuAyaDnp4fBgs+KOvW
	MDr3pTyRKToLedCP7CJ+VTdhWEOy7Ob7Ru7Bi3aKFVrBtPuJ1dTTVpMlHPUYLlm1UKfSoFiMkbu
	ZZdyQQ9/2GkMY5ZlXLLB8Z054PEElMcgizIlGY625C3P4InFZLqKSliIWv5OxFoJ05p/IPi9c+8
	hnh5iWV8f8acf366/VWS0JuZEveKMY9SzSypmUZDQgJgn+qJdFL/NvSyfYLQBCpC0GAtNy3VDVm
	uenzHAOGgfhyINgfmuw==
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr4045287a91.41.1798010243425;
        Tue, 22 Dec 2026 23:17:23 -0800 (PST)
Received: from buddy ([2409:40d2:102f:1d30:b0fa:40c4:8ed2:1984])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm20636605a91.1.2026.12.22.23.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:17:22 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	avarab@gmail.com,
	claus.schneider@eficode.com,
	divyanshuchandra9027@gmail.com
Subject: [PATCH v3] t/lib-submodule-update.sh: use test_path_is_* helpers
Date: Wed, 23 Dec 2026 12:47:16 +0530
Message-ID: <20261223071716.80395-1-divyanshuchandra9027@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
References: <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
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

Raw "test -f" and "! test -e" assertions fail silently, making it
harder to diagnose failures in submodule update tests. Replace the three
standalone "test -f" assertions with "test_path_is_file" (which reports
the missing file) and the two standalone "! test -e sub1" assertions
with "test_path_is_missing sub1" (which reports the unexpected path via
"ls -ld").

Leave the two "test -f" checks inside "if" conditionals unchanged:
test_git_directory_exists() expects "sub1/.git" may or may not exist
and branches on either case, so an assertion helper does not fit, and
test_submodule_content() already reports the more targeted
"Submodule $submodule is not populated" diagnostic.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
---
Changes since v2:
- Squashed v2 1/2 (test_path_is_file) and v2 2/2 (test_path_is_missing)
  into a single patch, as suggested by Junio.
- Removed the accidental blank line between Suggested-by and
  Signed-off-by in v2 2/2.

 t/lib-submodule-update.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/t/lib-submodule-update.sh b/t/lib-submodule-update.sh
index f591de6120..4046fc605b 100644
--- a/t/lib-submodule-update.sh
+++ b/t/lib-submodule-update.sh
@@ -741,7 +741,7 @@ test_submodule_recursing_with_args_common () {
 			git branch -t remove_sub1 origin/remove_sub1 &&
 			$command remove_sub1 &&
 			test_superproject_content origin/remove_sub1 &&
-			! test -e sub1 &&
+			test_path_is_missing sub1 &&
 			test_must_fail git config -f .git/modules/sub1/config core.worktree
 		)
 	'
@@ -756,7 +756,7 @@ test_submodule_recursing_with_args_common () {
 			rm -rf .git/modules &&
 			$command remove_sub1 &&
 			test_superproject_content origin/remove_sub1 &&
-			! test -e sub1 &&
+			test_path_is_missing sub1 &&
 			test_git_directory_exists sub1
 		)
 	'
@@ -770,7 +770,7 @@ test_submodule_recursing_with_args_common () {
 			git branch -t replace_sub1_with_file origin/replace_sub1_with_file &&
 			$command replace_sub1_with_file &&
 			test_superproject_content origin/replace_sub1_with_file &&
-			test -f sub1
+			test_path_is_file sub1
 		)
 	'
 	RESULTDS=success
@@ -789,7 +789,7 @@ test_submodule_recursing_with_args_common () {
 			test_must_fail $command replace_sub1_with_file &&
 			test_superproject_content origin/add_sub1 &&
 			test_submodule_content sub1 origin/add_sub1 &&
-			test -f sub1/untracked_file
+			test_path_is_file sub1/untracked_file
 		)
 	'
 
@@ -958,7 +958,7 @@ test_submodule_switch_recursing_with_args () {
 			: >sub1/ignored &&
 			$command replace_sub1_with_file &&
 			test_superproject_content origin/replace_sub1_with_file &&
-			test -f sub1
+			test_path_is_file sub1
 		)
 	'
 

Range-diff against v2:
1:  7f8fc5a427 ! 1:  9845f32598 t/lib-submodule-update.sh: use test_path_is_file instead of test -f
    @@ Metadata
     Author: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
     
      ## Commit message ##
    -    t/lib-submodule-update.sh: use test_path_is_file instead of test -f
    +    t/lib-submodule-update.sh: use test_path_is_* helpers
     
    -    Raw "test -f" assertions fail silently, making it harder to diagnose
    -    failures in submodule update tests. Replace the three standalone
    -    "test -f" assertions with "test_path_is_file" so that a missing file
    -    is reported clearly.
    +    Raw "test -f" and "! test -e" assertions fail silently, making it
    +    harder to diagnose failures in submodule update tests. Replace the three
    +    standalone "test -f" assertions with "test_path_is_file" (which reports
    +    the missing file) and the two standalone "! test -e sub1" assertions
    +    with "test_path_is_missing sub1" (which reports the unexpected path via
    +    "ls -ld").
     
         Leave the two "test -f" checks inside "if" conditionals unchanged:
         test_git_directory_exists() expects "sub1/.git" may or may not exist
    @@ Commit message
         test_submodule_content() already reports the more targeted
         "Submodule $submodule is not populated" diagnostic.
     
    +    Suggested-by: Junio C Hamano <gitster@pobox.com>
         Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
     
      ## t/lib-submodule-update.sh ##
    +@@ t/lib-submodule-update.sh: test_submodule_recursing_with_args_common () {
    + 			git branch -t remove_sub1 origin/remove_sub1 &&
    + 			$command remove_sub1 &&
    + 			test_superproject_content origin/remove_sub1 &&
    +-			! test -e sub1 &&
    ++			test_path_is_missing sub1 &&
    + 			test_must_fail git config -f .git/modules/sub1/config core.worktree
    + 		)
    + 	'
    +@@ t/lib-submodule-update.sh: test_submodule_recursing_with_args_common () {
    + 			rm -rf .git/modules &&
    + 			$command remove_sub1 &&
    + 			test_superproject_content origin/remove_sub1 &&
    +-			! test -e sub1 &&
    ++			test_path_is_missing sub1 &&
    + 			test_git_directory_exists sub1
    + 		)
    + 	'
     @@ t/lib-submodule-update.sh: test_submodule_recursing_with_args_common () {
      			git branch -t replace_sub1_with_file origin/replace_sub1_with_file &&
      			$command replace_sub1_with_file &&
2:  173e507aa1 < -:  ---------- t/lib-submodule-update.sh: use test_path_is_missing instead of ! test -e
-- 
2.53.0

