Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715196;
	b=VbjQwCs5TykpEUkCvnixguPKza6qkao0gHa2bZZqVJ1h3abe/F54GXESnxAxOCV8+voL
	 Boq+3T9amjV4qL1fB3LYENH4+wedLsMx8Ff+PTn5UP3+SPlXaC3/Avi1yLpXqln1my5gC
	 Ba8t6rQNJZ36kq5rZi5SbHux07egDhHS8UA9zTa0oi6bWzGWgIlrWUd/YXYcpwIkL+Vkk
	 qcgooLblkvtcHi0uSet+EdzINiskoK9SaiAU/Y925mlhEsYdEE2JCCeioLzlDiQpKUxWi
	 uLwLd4rl2V5UcHZRcgcIhwZJhMdjcrF3klh5LG1KOHow6D1LaroAjeKd9TsIkm4wG3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=KpHRBtkc8+bgAtPKAFWO4uHLK5xqbXU0GQK/XKKdj04=;
	b=OW7Innu5F2OOVt8uMYoIUppLUF2sPwA9blpvUXuiVlq+54tmpELdrkhIeuglUOw2htuw
	 Qix+O4heiR7gurjoX0gX6i+6OesOum7PqJ3gBIkQPfDy+nvGBv6spbdCRBAeOaR6mkVaC
	 91YvRCF8r+X2COL6XZwPPHMq+IzgBWMg3u6xOVqMqT9PvEz8KcoH2vGQHRDZxXbDzFnr/
	 l05/IACNOY5BkO1cvwxdZuWLoY0I/blqMlCDr8G4mQUycetjPhmTNnSPhitzIPHq6HdNP
	 aF5lKoRUxOIwksjL9nfveEPoTRkHcB3V/MYHrUvqwXoSlKUphd0nQcYf4TqnwHpfvPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tu18IbdL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6CA606A333
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 07:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6CA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tu18IbdL
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-46556b9e02cso478901fac.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 23:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715195; cv=none;
        d=google.com; s=arc-20260327;
        b=fySEkTjYQHC6bRIm0r2yz+NS9Xf4ewlJqRwCfPE7Bm7sYlH3GIx3ufumYGKMVbPLBJ
         sOPrVYH0Y2XWQG93u89/RDi9/38cRGRD3K3ukuehPjMZZCElWSxH4P99Gjmh0Kt2HnM7
         thJIJ+cWqvc1QngkBUglu+R5hJuwnX0tkpiKKonjHz30Hlc/dgNKMk0i3wnCci80O18U
         D4COYJuvCBn/x9w7SIyC5ZjNn5Z9uV/MAY7zVoSxbHnUeFOpOWrz5b1l6H5IyChaUeL3
         lMyhyiZuWlRvB1y8FmzysbGF+LnH0AG6T89m2dSc1WY6HK2QJ7mkeSE1rOAUFm3PBYDn
         3NaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KpHRBtkc8+bgAtPKAFWO4uHLK5xqbXU0GQK/XKKdj04=;
        fh=mKKDE1BltftIrVGBfZkLs5NTy7eSiPHLeuQL/NjyPzM=;
        b=DUXESXfX8a8JY+tMmyZu+SBxnQCDtSGDY8nNKBHWob/ZvFnOTR+05JPO/j5rWX+hYn
         nzJ1RMBm5v/H2S5hPcN/q5zDdCutJdobose0JfJCbxTC+VZRv94UlZjKN8MuIg+hluCw
         JrjuQR0YIngtW7sSBHmfYZQNTvwsFmk42gxCWvXXS/DmAv6Z/aQSF0PLkTOnR+FJzX2g
         T1+0215+BBOPc/gidPG2uIcT5XziRKhfdJ29Qt7i6FLNFiwF3PnoZzOnlUwzOwnddD/y
         x5lAAu/MlBMwoDO+NVCMqAmO4edsjsTNy9NAS21YG2tPfZsDU5pCaZqOJZB/ezqmzcb7
         0DXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715195; x=1797319995; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KpHRBtkc8+bgAtPKAFWO4uHLK5xqbXU0GQK/XKKdj04=;
        b=Tu18IbdLSBiyP/+0SwkL8rhCj2HB/T46D8ECfgw7+xDRuR4D2/IFzujRYWo0Gv/n9P
         s08Xr37NA4CfDmplPgoFW+mqGOrRHv8wsRriwBAaPjN5hMYkwan7cOuxCvlpN1BTizhU
         pPcF4dndYwlM0pLeeVbjNEG7K2iMKsyU8zbBcHHIApN2VlbgslllzvC9NxQC/uySoNRu
         IUwiCAn5mjfh23/Jxx/JOMXnA5h50bJZPhNxBu5OdhXtOO5D9LQv9G/TuMF+kTZAwGfO
         YS+i9LzQuoYg4RqtlVLwkCU1UuT6cfldOYxkYMPI0KSeSG0D23vUzbr1VQ4ZHqAnAn3N
         75Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715195; x=1797319995;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KpHRBtkc8+bgAtPKAFWO4uHLK5xqbXU0GQK/XKKdj04=;
        b=BBjVzRD9/VEvB2V0Zc54im/JKEprClLtRI0agufSJm1cANu+bDktrCiZAOmZf5SqFI
         B7SQfU6LGcRkLGaeJXnZiVfuNSV49p8OIHUnODMlu11PjF0bKwYPRry2WZz5C52I7Upu
         uA6GjYZIphWImbxg5EWKe9/ipZP4A/XpNXnVb1p2aBf39iFU3D/sufaEWNdODTlLSosL
         yPspBKUdt4qOH62iXJclTwmzUqLBnYCBhYOI5AbHJUUR4KIk8VRWRZlfUEjjEP+hpJmD
         /fnjttZGE1/3U5mUscjdDbROVFXHBSQA2mvdS8tvGYEflcUKhWrIw3lNV1an3WIAfUqe
         GjOA==
X-Gm-Message-State: AB4q+uEI2e9e60SW7HhFq4Z62+Mrtp8iVkV53aeuS0UBbrnStTc1nXzx
	y2kPuvmcZnnaVABq+mgrha9gbjXve5cKS4l/K2tZ5afgR/4PZwQFjQfuACeKEgEJqtDdUt+tyEt
	DNUPjuwoEi5CDFGHt2FoZEOEvvHpT09ABSGhL
X-Gm-Gg: AZFdTZfPFLSz/KU5s8dnToGMwrPdlc5UBXsKRjucWM7WLr8MxxpBSRZo8mzjE00wQFe
	yiKR8X1mUZmpaHhkuJKsCmkKm1Il1gUifYlcFsqgUb5mdYCnIugVGjDfJc2anfHO3pwog6Q1xU5
	L0p8dKZY8DhmUwkXCKS/pSRmbdfxYJt4PmG4VKXUjcLLd2qES1VgJ8ky7lbxnTiSVw03q3qkn9h
	zAQ72y+gYDA2Y1d2MuyVl2Z4x1Y/lk7xONP3UinD5mQh34wnNxp6eH4R+Re9JhjgPVtbyFG2B1+
	DL0QYBHYPFWqPldL1FBcCBHfubar7pE4hJHL/AeExlGum6UNYpGdQNWb/cnQoSyXRUR8ymXKlTT
	Vz4lyfBrT3/37sKoTV+Ea9h94AhXC0yf8DN3eLXZJ0En1sYmoKvr3o9v92QohHZOyVOWn
X-Received: by 2002:a05:6870:d0c6:b0:470:e97e:8f87 with SMTP id
 586e51a60fabf-4f1eb2f4d84mr1564950fac.23.1796715195360; Mon, 07 Dec 2026
 23:33:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 23:33:13 -0800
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
Date: Mon, 7 Dec 2026 23:33:13 -0800
X-Gm-Features: Aa3M54oxWD_onDejHKSmvklV7jpACazKeTt6u6KHigWaWmYKGjTiMT-3pEENFB4
Message-ID: <CAFsHQ-a=jtgm3pftctNvMgw3Kv_CrsbcSVV8wZd1qhvOZaysEw@mail.gmail.com>
Subject: [PATCH v2] ls-files: clarify what --error-unmatch matches
To: git@vger.kernel.org
Cc: gitster@pobox.com
Content-Type: text/plain; charset="UTF-8"

The manual and short help describe --error-unmatch as a check for
index membership. With --others, an untracked file satisfies the
check. With --modified, a tracked file with no unstaged changes
causes the command to exit with status 1.

Describe the check in terms of the paths selected by the other
options. Both cases are covered by t3005 and t3010.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
Changes since v1:
- Use <file> in the short help, as Junio suggested, to match the
  usage string and manual.

v1: https://lore.kernel.org/git/CAFsHQ-bMu=9X=j7m3rDm6y6Ax4hxN4vYV2eUoh1F9Lx5HebpVA@mail.gmail.com/

 Documentation/git-ls-files.adoc | 5 +++--
 builtin/ls-files.c              | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/Documentation/git-ls-files.adoc b/Documentation/git-ls-files.adoc
index 14ebad8b71..87b3b7f5e3 100644
--- a/Documentation/git-ls-files.adoc
+++ b/Documentation/git-ls-files.adoc
@@ -129,8 +129,9 @@ OPTIONS
 	in each directory, and the user's global exclusion file.

 --error-unmatch::
-	If any <file> does not appear in the index, treat this as an
-	error (return 1).
+	If any <file> argument matches no path selected by the other
+	options, report an error and exit with status 1. For example,
+	`--others` checks for matches among untracked files.

 --with-tree=<tree-ish>::
 	When using --error-unmatch to expand the user supplied
diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index b044520f9e..1ef77b59d1 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -651,7 +651,7 @@ int cmd_ls_files(int argc,
 		OPT_BOOL(0, "recurse-submodules", &recurse_submodules,
 			N_("recurse through submodules")),
 		OPT_BOOL(0, "error-unmatch", &error_unmatch,
-			N_("if any <file> is not in the index, treat this as an error")),
+			N_("report an error if any <file> matches no selected path")),
 		OPT_STRING(0, "with-tree", &with_tree, N_("tree-ish"),
 			N_("pretend that paths removed since <tree-ish> are still present")),
 		OPT__ABBREV(&abbrev),

base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
2.53.0
