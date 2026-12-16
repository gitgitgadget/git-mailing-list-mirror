Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425806;
	b=t2ZjeUVOkLt8hCd/vOFJdzpIpcCR1Z2cOJaE2mxaqwVfgYJBFuSrfg58uj7fKDveYfMc
	 lTcbt2ZAD5dm5oYnpfyrf085xiRdnEMagkXmzl5tM+D4w+8kP8nS98px4gKdfTrK3nTy8
	 1EaGAtNkpGQA9U59jqHW6TGJ+GzzbaCmdZ8WQwiB9PfP+ClHpl33nrJNod0wSPUsHLtoi
	 xQYuL79phE8uRcphWWplb1g9jLIDNUResuOzgfYapmOVlGmQCFQ33PNZQWKkSZIm8dnah
	 sgwyJ6dP8D2XZGNfNVaqLg7idt9+hjqxsfv3iz1QA6qTetLYvrPrlqxHBd9n27280nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=bSO0s1zicqOQINZNZB12Zpb+b9nhOIfBC574+CyYWjY=;
	b=d1tBobfhhaW7PV/9e4nJc29mxAibUl4f61kMWud/X2ucj9UvQaVl7ISCrW26tOGV997/
	 X+cK98ZaiGXJUh5XWvIxkmghGJzkaJWjK4TT6HoNZH2bVVI0Y+QEx0uu9tZH6w6/autgS
	 E/NHpgVlDPly06I9IjivuYkbJU0y6IoW5cULhDGeMQUvnak9P13Tjc8kQ4OGpmBYQQGTj
	 iWJ97aw9wezo83z71ltOnfhgrCO1CFzoh3g8Hyn066A/6etZhxrQXZ++5NujvMuXUvg24
	 pGp2oFF0Bp1qMhOILHvclxJ+ek+OFQXYdK1UaZGp2wPbJYSJzViAhRwQ8pLJz6u6YuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5SHHYC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DAE606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 12:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5SHHYC1
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-49429181ce9so1169023fac.0
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 04:56:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797425805; cv=none;
        d=google.com; s=arc-20260327;
        b=RpsV0rwb2djqOQlxbpa4sI+845LxMQ54/vyP9lUVrHGzprfccKMaxYKfq7lm6f9ZyD
         MA8e/gPYNlpWDpBlBXCyfa3iw7TQ3tFlNUGLwnF2wyLqIFwXX+ekMsbQCrrmOC/zFw+x
         SJEF9a9eEH2SedbCSEK4+Sr3fZfqI1cVIRGRuBhQ7fXSgksLCXsII2Qo+OXgiuVeuZX2
         ZbUkmVFq36KREaMKkKeQ3vwdxvLdD9eE/imqv1JHttkAX2FVxSyy4ArdDSuTO8IfMSgA
         YT/NH9X0W3ji1c12Unb4VsqLpksvJIfrCbg+H0TiLPuCAtwNcAEIMkIJuvbBw22evMjA
         UG2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bSO0s1zicqOQINZNZB12Zpb+b9nhOIfBC574+CyYWjY=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=pxxX7cLQMQ3cd2TBaldTuBnVnde6ysqYb7pMoTyJQ3zLG2gEQ5AzQEOmmXYtY9fUXI
         urOaa0lxE0fRTXvHGDjDteBV13GXrbJK24G72V3/FgqEWssIomh7fqqibQGDjC3pMZiL
         3iba220m8GgBxPs3MFvnh4d9vsfHOo2JlApAxmmalKvzOZzxSr12VbNVv0ZhS3ODw2jg
         0mblxdMdhm0+OSft6t3nPXzFjRyaRRw9otnZz9vdM9u8UysHKsuXtHXuBppSFNjoiM2H
         PMHbd52jZL38fPPYXce2doM6QbnMIWow/UCcglfJ/ERnGs91xy1y2+fXIvLLe71TN4UM
         JYeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797425805; x=1798030605; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bSO0s1zicqOQINZNZB12Zpb+b9nhOIfBC574+CyYWjY=;
        b=z5SHHYC1nIZ/kR0+/s0dk46oxm7iMFJrOci79EVm/GdV4GH/QegUzcnUEpHNWM/MUC
         Ief6q3DCPhVczFwOT9Zyxd9WqPARMq+AuPAlnNYbSVQUufIxVt8KtyFGWO6cExkZOzH9
         q+GI88TOjmSX4cTrGLB/S06yu4e22cNjLWOi70DrTJP6GRISLgcj9xPCZ93pXV0Fx6vZ
         bXAVi/kTWO0lpEIa0CGon36q66CUk3xpeNPkZtfD18+iWwuqw8VRhgClKwbWNC1XNpMK
         dcycOk/hpbw//qABgWgSo3+xssVj0WbyA7a1wIVVE54Ly7QGQzqqCJNx2p+pHWXfNQGf
         MOQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425805; x=1798030605;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSO0s1zicqOQINZNZB12Zpb+b9nhOIfBC574+CyYWjY=;
        b=Y/Jq+L12a43SClYpBKrR1DssKtRnCV7h+PU+XYVx1OC0ZyMrXPrGqA9mnaMatcQhPq
         VA6YZnR4O2tVHNM+/4xV6WyyCZh/HZfG/lw0F0bTsZB/VB8tJB9+PZFxph6AJ+EeRg7G
         h7Lco9DKNdj4DQLxuaG8oqdOr1lGtUadxgsDx4p5bl1L2yB+jnRHiATyW5Wn+foR4XvB
         AQ1KBecGFybStP6lih/PNlmH1RNXxTvOSQAcmTgiMOvL7EXNcepj/qqCENIV9+H+1Zeb
         quNqDvCiY6JS1xGZa3rsePCCFYqIv9iNIoISikKNBhHRJBb5ODbBYRd6zkaNDTLDtnyv
         Pw5A==
X-Gm-Message-State: AB4q+uEhQ7Z+BkeWTGDgFZdcIaVSniNUq36CMFJ/8gBVaeQ44S+v033p
	C1t5vhuDLPIF0OWGh0i2arGGh4JJNPeH6isKx2797nW5U7Q1/jfaFURWeCjenFZXi/l97xfBbG2
	XxiALS1h92NUNiPUM8rH8QkVf2kZ7k/k6PQ==
X-Gm-Gg: AZFdTZdcZP+jgkRpQDCwhKG0/UHLY/CuupRFrt2c9u9eru7qgg0Q11kESsZkmEZcuF0
	PhTRwp/w3+nPKN3aSuNFupxpOwiKEnpCrKf2RxqmF65bPIW9ayTc8OcfDmkhJCZCcL5CI3HUuFz
	lAO54pH9ZMB5FnpFTE7QBn6aj89pEnkQPAj5xn7IHLrCfWpmyNk7PMqWxBX3D5uIDRGGXfaW7lF
	b9D+UGdToN43a3eRIS5aHc/LDit5MFiNsG85CoTsJqxTkObEHbKPAnZ1q5c3bLfFco/ro/YkXDj
	h6F6ylCYBERs03DwGvp+E9hKEpNf1djxjl2Nb1Yo50aTBCXqkDILVAUznV78fi9XBZxqTN++9nE
	4P1fOCccC86ZeLFsEyGQAi3eyi66Kaa9M4wrtEE2KboPmJ9Kpwjrd/x+SMCEAr7wGzfdDnJzJBh
	uXlnYKgqHAMNljlj/KpalzrQZqPPCbYYIkE/E=
X-Received: by 2002:a05:6871:c927:b0:4a7:d2ee:7eb7 with SMTP id
 586e51a60fabf-508c38f80f0mr2865128fac.39.1797425805103; Wed, 16 Dec 2026
 04:56:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 04:56:44 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Wed, 16 Dec 2026 04:56:44 -0800
X-Gm-Features: Aa3M54pwbdPnylZIHMbK2VdVRAZWOIX82yuWD3_Ba0oR1qyrRvGcPbhneGWgZ1Q
Message-ID: <CAFsHQ-Zz4DAW3NOW9Uzw7pfB7nc5cxSJDmPxtC2vJX-SVZwNgA@mail.gmail.com>
Subject: [PATCH 2/2] ls-files: honor --no-advice for the 'git add' hint
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With --error-unmatch, ls-files writes its hint directly to stderr
even when the caller has disabled advice.

Check advice_enabled() before printing it, as git rm does for its
hints. This lets callers use --no-advice, GIT_ADVICE=0 or
advice.lsFilesErrorUnmatch=false while preserving the existing
output by default.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
This builds on patch 1/2, which limits the hint to index lookups.
https://lore.kernel.org/git/CAFsHQ-bb3Z9rGXTRK6-BhZEd22UmurGnfcX3jdbdzP=a=D0i0Q@mail.gmail.com/

 Documentation/config/advice.adoc  | 3 +++
 advice.c                          | 1 +
 advice.h                          | 1 +
 builtin/ls-files.c                | 4 +++-
 t/t3020-ls-files-error-unmatch.sh | 9 +++++++++
 5 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/Documentation/config/advice.adoc b/Documentation/config/advice.adoc
index 81f80a9274..11ce34ad20 100644
--- a/Documentation/config/advice.adoc
+++ b/Documentation/config/advice.adoc
@@ -67,4 +67,7 @@ all advice messages.
 		system username and domain name, to tell the user how to
 		set their identity configuration.
+	lsFilesErrorUnmatch::
+		Suggest `git add` when `git ls-files --error-unmatch`
+		cannot find a requested path in the index.
 	mergeConflict::
 		Shown when various commands stop because of conflicts.
diff --git a/advice.c b/advice.c
index 63bf8b0c5f..271bec7b71 100644
--- a/advice.c
+++ b/advice.c
@@ -61,4 +61,5 @@ static struct {
 	[ADVICE_IGNORED_HOOK]				= { "ignoredHook" },
 	[ADVICE_IMPLICIT_IDENTITY]			= { "implicitIdentity" },
+	[ADVICE_LS_FILES_ERROR_UNMATCH]			= { "lsFilesErrorUnmatch" },
 	[ADVICE_MERGE_CONFLICT]				= { "mergeConflict" },
 	[ADVICE_NESTED_TAG]				= { "nestedTag" },
diff --git a/advice.h b/advice.h
index 66f6cd6a77..7932be1832 100644
--- a/advice.h
+++ b/advice.h
@@ -28,4 +28,5 @@ enum advice_type {
 	ADVICE_IGNORED_HOOK,
 	ADVICE_IMPLICIT_IDENTITY,
+	ADVICE_LS_FILES_ERROR_UNMATCH,
 	ADVICE_MERGE_CONFLICT,
 	ADVICE_NESTED_TAG,
diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index ec3435f0c2..d0ea99bbbe 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -10,4 +10,5 @@

 #include "builtin.h"
+#include "advice.h"
 #include "config.h"
 #include "convert.h"
@@ -783,5 +784,6 @@ int cmd_ls_files(int argc,
 		/* Adding a file can help only when looking for tracked paths. */
 		if ((show_cached || show_stage) && !show_unmerged &&
-		    !show_others && !(dir.flags & DIR_SHOW_IGNORED))
+		    !show_others && !(dir.flags & DIR_SHOW_IGNORED) &&
+		    advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
 			fprintf(stderr, "Did you forget to 'git add'?\n");
 		ret = 1;
diff --git a/t/t3020-ls-files-error-unmatch.sh
b/t/t3020-ls-files-error-unmatch.sh
index ac82c9cee8..e7c0279148 100755
--- a/t/t3020-ls-files-error-unmatch.sh
+++ b/t/t3020-ls-files-error-unmatch.sh
@@ -27,3 +27,12 @@ test_expect_success 'git ls-files --error-unmatch
should succeed with matched pa
 '

+test_expect_success 'the git add hint can be disabled without hiding
the error' '
+	echo "error: pathspec ${SQ}missing${SQ} did not match any file(s)
known to git" >expect &&
+	test_expect_code 1 git --no-advice ls-files --error-unmatch missing 2>err &&
+	test_cmp expect err &&
+	test_expect_code 1 git -c advice.lsFilesErrorUnmatch=false \
+		ls-files --error-unmatch missing 2>err &&
+	test_cmp expect err
+'
+
 test_done
-- 
2.53.0
