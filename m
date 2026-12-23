Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009610;
	b=uI2Fi4x3wqsD3Y1j/lVHul2XoWy2iQ42hSPJDT+3RnSMgcgKkhCkQOX0eJOCNSkE5qU5
	 zbrhxGcoOJjOPLSFyuJ4kV3FcibybXqgCoqkenuq/uYZKW7PM4jyg9De5Fxv/ha9tBplJ
	 yB8NK+3yXLS80tf8anhL+oSjSnJ6rA70PEpnVyogKIM1yXMNwDqp9qyK+9hVaAvQefDcR
	 pi2lHPL34jR8YiGtZ4XAdvGLLsZtNteocb6Skz90n71L7O86Io40KFZnNlG21QWogsWGe
	 1XXkiZnIl2mtu98myMkGANegv3Kt79Vj16THnxE1pWHMgnqXWTEViCrPqAWNpqqJodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E1pRxJa8WbT6h4vnrQPKQQKBGdWpffxEuYSlkl/DHbs=;
	b=NJFG2nQH/MoOnHPdzoegwoA4IK+I9ozakU8bnQ0QnXYzYj73ULhYmzDFoMgYw39RlSch
	 GHwP2+LU3vAjm/RZDgMZ4ZmW8cee+m5FV1wS0X2n/yAYZ/uz8++N5oJ4ug6uPNxWogb5D
	 aDOPKxjDhEDlxRxepd7cZoWx79X9QIJ9tTVotIBCkYLI+1lvOCaMR7QqmjtvBOBksWe0Y
	 HoZpwr3hGg1vBAKk0jd37gfKzuXa/k5btdEF4HtLx+i1FEXUG/hTGEOedUR0ri1uTWpre
	 9HO0o+/qOYDRbgPX8QntvnbAPHwN3nHP6k92cZDjJOb2L+FAiArbxchXPmDLfe39oLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irSnIsoS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D750606A698
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D750606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irSnIsoS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso913789f8f.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009606; x=1798614406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1pRxJa8WbT6h4vnrQPKQQKBGdWpffxEuYSlkl/DHbs=;
        b=irSnIsoSIr7mRZwlQbLNXwwQqbqjP1nRNxXiv4tU8a9RotwrvTczvtZ5/H/u6vOKo9
         xW0+OfyF67r6FgGylxifWiIfFIERQI7REZ60AsigUQyIaAeVOVtOlZGUvneHL9TheUIP
         kFpSJyvzXHWXPR/UoVISa8VC+tbxZmCeeeEIOvy9OwJqoYqYmi2AGAR0og5otA152xaF
         R6RUEFY2zztWCQDIC/qMkl8X9J+aWknN27eX7LctAJyVD0TX1OcN9/JkJRrL/AKXqmXJ
         OsLSWWsAtuQVLYRwZHubwlko3WwT8RiBP+z7+dKtv+NxwIazDUgobmOmr90O2e9053jE
         J3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009606; x=1798614406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1pRxJa8WbT6h4vnrQPKQQKBGdWpffxEuYSlkl/DHbs=;
        b=gWzv3rNuMbMRsiRSJVrViTIk3ds7cAO9uEygeloynu54Cq0ctJlu5TQAGdyKVkj9+e
         niPF8/q2dbDgRf0bBz2L/bFEaq4A9KF76P6oMjXBtj+wDRLk8pprije41xY4PGsQcInY
         86ViMeno0cmb9Y6ukLCk2/WLn3JK1zvbCRSEgN/1ajVCpoziFjWe3LckdMM8V5HTYxqo
         rt9r7ghUuO3XE17GRkN4dmdF+2usIWJx0PY/2GNuO43sSkLCtX5IdOs3kGjdeKpi171h
         gNmQpFJIXkv3OXWsJ12HK3Ie/z/PRW3RF08IHtGH09GtzBaEyr0bkcCHFFjy+YZAIn/K
         1dDg==
X-Gm-Message-State: AB4q+uGTon7+86qb6JkIDPUQ7oGdahNoRnV7Pt3mmq64JFyU3Ny4Xtkv
	yCarwWexpjjHOAx6XA68yzv6i2x1QLmNhR3CIJUY1xtHpNRYnlVB6qSfj2ednw==
X-Gm-Gg: AZFdTZeBesOrbifs8DEuoaWiL6GgyQQAQI2E3DEnp9lskEgu4R/+7BbAi72zLv/SuMc
	VyWFzOFlcikwH7yCmk4YuZgt0TJDu5ju4ZF9eKmayqgSsucqcuZiR2uS3w715r1j4/0ftaWwneI
	iKHMDnStbLyUiVsk/0maNtYoJEltLnPSaTnFoX1pVzx1MouuvDK9bS+MptuZp6l77BHE9Ti0RF4
	pyfcotuDf0WrQ6u8ToovkEXaizu/L+XrYzKVle3tSDzFu3+1cx2vk++zBLCa4dKo+ufDvAfPGTY
	BIqfDchkBdwrnLxibCjekk4TVOALZ4h3+k7LyuDC98ewPb4RXY304JVJhqgyf6sWhJM9CWn1gdR
	jxnl4m7NS1KvDnJUXN3iYs4TMVzSohwaqzkTSbqnyFwKjCZN3Xm/T33OFenZIJSYZXCbioYgdWQ
	AX7WipWkTIiw/NoxPgjbgCk52Ij5AYyOJsSo8AJb3mQuCP/ByIMec6y6oRUa3NdyvMTX7MeHuWP
	/phR9WRPbylXZChCkD5P8cOSitM3tJ1+GxZwMi37xXWHSEd7mGTBTvF8BA4TdXMYGGlV0NLvlRc
	coJxh8G56LU43wMNC/pwLoSx4kLsJFO2XBpyazi/u88AIg0LV7jK14M4O9bZV+9HXm+IJ0ustJg
	81dBMrtR6nFKO/1+b
X-Received: by 2002:a05:6000:2211:b0:4ef:e4fd:ad01 with SMTP id ffacd0b85a97d-4f00dee9f96mr7909464f8f.27.1798009606441;
        Tue, 22 Dec 2026 23:06:46 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm13196988f8f.34.2026.12.22.23.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:06:46 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v3 1/2] ls-files: use the advice API for --error-unmatch
Date: Wed, 23 Dec 2026 07:06:33 +0000
Message-ID: <20261223070634.3963803-2-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223070634.3963803-1-christian.sagstetter@gmail.com>
References: <20261223070634.3963803-1-christian.sagstetter@gmail.com>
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

When a pathspec fails to match, "git ls-files --error-unmatch" prints
a hint directly to stderr, even with "git --no-advice".

Use advise_if_enabled() so callers can turn the hint off with
advice.lsFilesErrorUnmatch or the global advice controls. Keep the
error and exit status unchanged.

Set the advice key to true in t3005 to check the hint without the
instructions for disabling it. Check for those instructions with
the default settings in t3020.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 Documentation/config/advice.adoc  |  3 +++
 advice.c                          |  1 +
 advice.h                          |  1 +
 builtin/ls-files.c                |  4 +++-
 t/t3005-ls-files-relative.sh      |  6 ++++--
 t/t3020-ls-files-error-unmatch.sh | 12 +++++++++++-
 6 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/Documentation/config/advice.adoc b/Documentation/config/advice.adoc
index 81f80a9274..da6e19a9d1 100644
--- a/Documentation/config/advice.adoc
+++ b/Documentation/config/advice.adoc
@@ -67,4 +67,7 @@ all advice messages.
 		system username and domain name, to tell the user how to
 		set their identity configuration.
+	lsFilesErrorUnmatch::
+		Shown when a pathspec given to `git ls-files --error-unmatch`
+		does not match any of the selected files.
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
index b044520f9e..3cd4b07826 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -10,4 +10,5 @@
 
 #include "builtin.h"
+#include "advice.h"
 #include "config.h"
 #include "convert.h"
@@ -781,5 +782,6 @@ int cmd_ls_files(int argc,
 
 	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
-		fprintf(stderr, "Did you forget to 'git add'?\n");
+		advise_if_enabled(ADVICE_LS_FILES_ERROR_UNMATCH,
+				  _("Did you forget to 'git add'?"));
 		ret = 1;
 	}
diff --git a/t/t3005-ls-files-relative.sh b/t/t3005-ls-files-relative.sh
index db13aabf62..0319e9ad41 100755
--- a/t/t3005-ls-files-relative.sh
+++ b/t/t3005-ls-files-relative.sh
@@ -37,8 +37,9 @@ test_expect_success 'ls-files with mixed levels' '
 
 test_expect_success 'ls-files -c' '
+	test_config advice.lsFilesErrorUnmatch true &&
 	(
 		cd top/sub &&
 		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../y* >expect.err &&
-		echo "Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../x* >expect.out &&
 		test_must_fail git ls-files -c --error-unmatch ../[xy]* >actual.out 2>actual.err &&
@@ -49,8 +50,9 @@ test_expect_success 'ls-files -c' '
 
 test_expect_success 'ls-files -o' '
+	test_config advice.lsFilesErrorUnmatch true &&
 	(
 		cd top/sub &&
 		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../x* >expect.err &&
-		echo "Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../y* >expect.out &&
 		test_must_fail git ls-files -o --error-unmatch ../[xy]* >actual.out 2>actual.err &&
diff --git a/t/t3020-ls-files-error-unmatch.sh b/t/t3020-ls-files-error-unmatch.sh
index ac82c9cee8..bf8746833e 100755
--- a/t/t3020-ls-files-error-unmatch.sh
+++ b/t/t3020-ls-files-error-unmatch.sh
@@ -20,5 +20,6 @@ test_expect_success 'setup' '
 
 test_expect_success 'git ls-files --error-unmatch should fail with unmatched path.' '
-	test_must_fail git ls-files --error-unmatch foo bar-does-not-match
+	test_expect_code 1 git ls-files --error-unmatch foo bar-does-not-match 2>err &&
+	test_grep -F "advice.lsFilesErrorUnmatch false" err
 '
 
@@ -27,3 +28,12 @@ test_expect_success 'git ls-files --error-unmatch should succeed with matched pa
 '
 
+test_expect_success 'disabling advice leaves the pathspec error intact' '
+	echo "error: pathspec ${SQ}missing${SQ} did not match any file(s) known to git" >expect &&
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

