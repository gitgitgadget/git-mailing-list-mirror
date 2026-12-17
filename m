Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489298;
	b=gki9L7mcAd12QO9Tn7Woq+vnOp1Yz1CBSJ8H9oIFJjYILy3lw9GFUtO/oOPxt2Aoe5iK
	 J0wt837fN/EE/w0oN/BQE6jfrJ0PhCEpfjwJvJimPm7iA1YgomQEhgR0u1DhVA4SZO2hH
	 XfGkZQfR/qpCJkoqVDU1bGbPKRqynaIIw18eFqQIvOmb6gskYrDdpo6l0sQ79KqCyQ1t0
	 NxC84r790N3c5EqNb2Lb20bv48JUyTvWA/pjK8dNP4oLnRhhlUVxXRDw4mb2YBZbmNjat
	 geqk5W46c/RmFgmDxaEk4eZNhK+Ekax75d0cKatrd9kEJ4If1MUqq9y4iIfWPLU5c0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=M82zTnwhzC4FARkdNGaqVNdFtvcy6cvl0J6R4Yc4Sgg=;
	b=09AAPcbtv1uC65kRX63M8H5RT3OBAQeGF5ZizajtMugXn7kCmCTuJWqFIwAgCcKnYcP7
	 TGnV/bohAwjGGHUOYqW8CnsOqkOlrUxk/3I4UQ8aEY7qa8ETvaRKzF16qzebf+0nrR9Qe
	 i31IJ267Pg9jcf8EM5v0HAC2Qsx8frOg4FyzO00VWTUORpP6Ag2+HA8UG/WIeY4TL/lcw
	 KjpV/7aoMe0sh3DSzsLMnkz+5KHDQmR+SgOozv5mz8U0FL4t+39318dBeecNr38Qdp96h
	 ctHGYjByCByHGZYpHk396XOlHEe7IkXLI5/8eO+z7+vRzDEf1lMdqX2sRxCp/G86RNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/vSpVvb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1264606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 06:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1264606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/vSpVvb
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8654b652538so220600a34.2
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:34:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797489297; cv=none;
        d=google.com; s=arc-20260327;
        b=rTEnF9dFMkJq3QOBk990ShnnchsFOvkr006TNxMg0f3VyBGqBRiwWQPlrWr76xAahZ
         g2xuLo+RPcpj4x2CR9KVT10bQsMNUiaXTQs51DnAl98nzRTipxcAaKpDuX+DdvZ+fAgq
         cTECaz/+pAdEpvTIzWyyRBcvWyQl2VX+vviPp0kgiXxgm9QabIaElBTWwiPHUJo4Ihcd
         8vmflzTLtd86ie1C3W04MW9fYaySNJS0er7Kms3dEgJzWrSwE4qabIaFhJ735O0aKqqM
         S08g56FqSF2MKmjcBXymyVFDO69Lf9kcgqEZOJxrX8H2PR9us9zVC8QH+xDPd4lLPWxI
         5zbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=M82zTnwhzC4FARkdNGaqVNdFtvcy6cvl0J6R4Yc4Sgg=;
        fh=mKKDE1BltftIrVGBfZkLs5NTy7eSiPHLeuQL/NjyPzM=;
        b=NfSlo+ZJ0eB1C+ioO+SXRxRVtTZB/lcVoVFT+1FNC9srYBLO5AuGpaMatFdv32ipNS
         8v5zW6xMRjQ5n6b6jReP1qHYRq4rQJWxrF2aS7buD+y1bOz+JHAFrFP/OrudZ6swPp+L
         Z4yfL/tU2yyQABQ+Cd0y43KPChaGrwsAGDXjZWZKGLhMHDsne8ne6dF0YF0mu6JyiQY2
         +/6mPLTEzS8GwIozyd42buSRpKpGPAY1cZVgbLRAnbIEv530UUp52CbVAn2QSIco1ZFe
         TlHwmWN/4Mie6nWB2INQpi6Krh917SrN96oPIEb83cHAAqLCiZe11Fs3OHdHSLE9YZwy
         gOlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489297; x=1798094097; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M82zTnwhzC4FARkdNGaqVNdFtvcy6cvl0J6R4Yc4Sgg=;
        b=G/vSpVvb4uMnYGyzV8XHsm35dfgIIaiAJt2HwnBwNH1eWN7q5i21ZppLVZ4SyoBNF6
         qZuNwz79sfOG6O66qGI/zZtARhynZ7SEL4AvfJXI4sihb43Hw6KCxEL/Gi8qfAT0vIvz
         cagRzj2lccxkDc6WGGubMnS/PZ9IxIKfEiOA0dHQHBBvj7CujiYAWQxzBhjokjEDfShz
         e6xE7eYPJc+TDUlnqLDg/T4FrRf2HcLyI9OWAlrQuSoMQwOZuoewzGyR3Ip9hUHtZiXE
         LGbI6onZSXhreW49CUDUceZy39O/sngugaFQ4QS6Xhrlji+v2A3y3eqEO2r/9kAu1zDj
         +J+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489297; x=1798094097;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M82zTnwhzC4FARkdNGaqVNdFtvcy6cvl0J6R4Yc4Sgg=;
        b=js54w5284viZWf0uWJ6K62ZM3dCPz9nxR5xEsPqw4GEMY9WSwrVh21MdJ1LYhiCXxY
         o5D0OZY2Sn9EhWttn/puT2d3F0y2JxoyDV5AQc7N1eeQ0zksNcNgYZxEo3Du/bN+BdCJ
         fE/sz51IPDrgkyMDQQ419q8uxCNLZ5WMi93CGKuw6y5oYCH8JEXd1Y0voucdSNaIQiF7
         cJGJ/FME9/G2hc7lAmTNJwT5lJEinW3xGDAgSTm8ec6ewiYvsCSzZhIg5Rj7EqDIRisM
         vxpaeUGP+JKtVVY8x+RiGxDSUJ+UDhP9spfpWUEZ1VVWu/9+AGRUmXSO1QGPGUVVAnNF
         SlJg==
X-Gm-Message-State: AB4q+uEbaCDkkv5hKR1jjx6MTB/zESORtyp77KQPsvNYNoibwTjZmGgA
	iEjC025Ck8jrvo7HIN/HOiv2OhSNjMm/9P1XVLAXzoypoQLDwL5Es506h27X1qH91r9C6AOat3t
	ebVaHTWWp3Uea0Az6jrkLQEVueJnE1Mm+vGCa
X-Gm-Gg: AZFdTZfWTc7G5Phqcr/RA1MJKuxsSp0Y0zWjg3YPT1IuS3pHmzkwcxH/eTiAduscXyz
	hRC4uhf0WQnOwYN1eP7StYM4L8XfXaFN2Zwm31r/FzP0CLeiKYHHg3MPkrwfYBkDkPc8qSrAMSi
	6mnZLPHelTU8fSHJrv+Ai1tx/tdzv9OcsJsxQfX1b/u7yfl93sZIZYdap3JYmmeOMn8FzycSF0l
	T+QJyiFagCe3dkWq5tudm4h6Sr4pCEowgqygYWtruHVwcQ9E7qUWnnVoF0Q55Stt2oRnF3uo+WR
	TDXYFpQs5K8s4c2vY3j3zYX50MAbScstVht6amRyU3W40jdhGqZuJM/UDQUMQFc9LugWicOcjDw
	5towrPm0JYOrO4aNtluEG3rmMJNoVasafWNMNDRFpRcB5YkJYrf2YftYSEK3JOaDOeTBBG5WaY2
	OxWdzlfVXoTp8sRw==
X-Received: by 2002:a05:6820:1385:b0:724:59ff:1d51 with SMTP id
 006d021491bc7-725d918385bmr665938eaf.57.1797489296556; Wed, 16 Dec 2026
 22:34:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:34:55 -0800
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
Date: Wed, 16 Dec 2026 22:34:55 -0800
X-Gm-Features: Aa3M54rjgbtjnZbTniCDJk_RPLKn3btI6jW0jaYc1xo8SXrUwRP-C_GLygiKk8E
Message-ID: <CAFsHQ-ZWb3M4VPCkaXEZY3ub1_zNnTQkAXwnwSz_MkO7X=U6JA@mail.gmail.com>
Subject: [PATCH v2 1/2] ls-files: use the advice API for --error-unmatch
To: git@vger.kernel.org
Cc: gitster@pobox.com
Content-Type: text/plain; charset="UTF-8"

When a pathspec fails to match, "git ls-files --error-unmatch" prints
a hint directly to stderr, even with "git --no-advice".

Use advice_enabled() and advise() to give the hint the usual prefix
and let callers turn it off with advice.lsFilesErrorUnmatch or the
global advice controls. Keep the error and exit status unchanged.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
Thanks to Junio for pointing out that the error itself is misleading
with --others. In v2 the advice API change comes first. Patch 2/2
updates both the error and the hint for the requested listing.

Review: https://lore.kernel.org/git/xmqq7bh8yen0.fsf@gitster.g/

 Documentation/config/advice.adoc  | 3 +++
 advice.c                          | 1 +
 advice.h                          | 1 +
 builtin/ls-files.c                | 4 +++-
 t/t3005-ls-files-relative.sh      | 4 ++--
 t/t3020-ls-files-error-unmatch.sh | 9 +++++++++
 6 files changed, 19 insertions(+), 3 deletions(-)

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
index b044520f9e..1732a8a2a3 100644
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
+		if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
+			advise(_("Did you forget to 'git add'?"));
 		ret = 1;
 	}
diff --git a/t/t3005-ls-files-relative.sh b/t/t3005-ls-files-relative.sh
index db13aabf62..77b91c330b 100755
--- a/t/t3005-ls-files-relative.sh
+++ b/t/t3005-ls-files-relative.sh
@@ -40,5 +40,5 @@ test_expect_success 'ls-files -c' '
 		cd top/sub &&
 		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to
git\n" ../y* >expect.err &&
-		echo "Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../x* >expect.out &&
 		test_must_fail git ls-files -c --error-unmatch ../[xy]* >actual.out
2>actual.err &&
@@ -52,5 +52,5 @@ test_expect_success 'ls-files -o' '
 		cd top/sub &&
 		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to
git\n" ../x* >expect.err &&
-		echo "Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../y* >expect.out &&
 		test_must_fail git ls-files -o --error-unmatch ../[xy]* >actual.out
2>actual.err &&
diff --git a/t/t3020-ls-files-error-unmatch.sh
b/t/t3020-ls-files-error-unmatch.sh
index ac82c9cee8..2649f50472 100755
--- a/t/t3020-ls-files-error-unmatch.sh
+++ b/t/t3020-ls-files-error-unmatch.sh
@@ -27,3 +27,12 @@ test_expect_success 'git ls-files --error-unmatch
should succeed with matched pa
 '

+test_expect_success 'disabling advice leaves the pathspec error intact' '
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

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.53.0
