Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628382;
	b=i0Ru8SzKV/P0OfkCgBgaLRHC7Lcm4SMg51YZ4Y0bT7Gg9lP2B2Kf0m8um/madUtxHEfX
	 rG57kc5QnNrLMrUjNIL0StC2Q6m5AaMh9u7xFwek60hmbeKRZ6Pe7RNrsHVZgYoD2rb/v
	 cFEJZUxuRihgkI9koU7xRtoeibyfL9kvlatVLWzPDd0SV9JD1LkSzc+fI6X6IMce7U2ku
	 jjYUpPo+n3RYKgT0Z5s/skKPyy5LbJ1bBUjxIDZYQemF4B8C2GwX1oSV49FFxtBxzlv3f
	 +lxLZ5QJ54kyeK3Q8SyEm6jC+hytUVFrcBhiAseyuocnXLnzfIRFA9UXwb9CvNTXaCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628382;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Pb1jSW2uTs0xfwWYj1VN1emNG5Gd4pr8UamUHqMCCa8=;
	b=oi8D93uHh0yOGlCtJq347CvEe8y1d9rp7j5BO/zfunVIC3cBN5L5hajjBajUVqRSFcGy
	 NdISp0AQsxOMLf7YFTj18bhJ98We5yVIfIiZiHUdb15TZ7xp16zBXnOJ997rBiposAolp
	 4XsTWWNsEKzRr5jNAVLsUVlSPE69JHd3M5/k1j46MlCQyqnkTiicwH0glSkApK79ccOBB
	 IEl6TnhPtx2eMxKG37/GkjprD6V0jG1UFOIIA0Qgxmnz1O7cZCZ4MSdF3TVbBDU1NHjY6
	 Ak0ItHLsXbVLJ5GajhSPlSr/fi3c4/uEJz8lakrrddovf7yM4B+LT1E9MJGpSnyZ55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hEqZlfjM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kzzv64E7;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA733606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA733606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hEqZlfjM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kzzv64E7
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 1509B1D00113
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:26:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 07 Dec 2026 02:26:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796628380;
	 x=1796714780; bh=Pb1jSW2uTs0xfwWYj1VN1emNG5Gd4pr8UamUHqMCCa8=; b=
	hEqZlfjM0UH+rvl0bDCCgflRWXgoXPLEouOZ7UFzy4cC2Hg/BI2badLcdU3L779e
	ge1GBx2mlQERdiy43yLeM7tMVLgq4bkacxFv+1DekGI3M3+qia5oyx7r4ot1/RNB
	9YDbaDt+5Pg2JSal/RKPc65xOx/aL7K10t4pVaDoVeiEkebKref2e0NsZ6+u+cgR
	jTR6xyALVBnZ26Cndvw8oyVAAwbcQSc9gEO/iljkbnUVQzY4LOoxOjoMy+aJzeSQ
	Oogl9cT5aGj5vxhONNLoLxS7231eGAW2CFw1qWY542bDq+8/xVh2/EPdVLF63otJ
	L9ubigsGxWvTvB8gDcfBWw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796628380; x=
	1796714780; bh=Pb1jSW2uTs0xfwWYj1VN1emNG5Gd4pr8UamUHqMCCa8=; b=k
	zzv64E7na7HS9SIIOPJvkNM8USIN9VbMuD4/wQq8oTC+P83MD15y/BQ8OUv3qeLy
	dOeO6G5uuiNWexjxx2XsoklVqGoB6M4F8jaL30xFTALzB34nqEPAKDJmWck6L3kQ
	Rp3dSz9bKNJmLAI2ho4oasVbZRgmaBYTdU83xxu6ovaBAq2oqkAhJ/ATpUVQpA1V
	Uo3hrWQgR4eVDMVIbnTbL6DisynVuHQoR/MsicoT3UT8c46SOBeQtf2VVwuKOmGO
	B8JRp3VibWB1AHsvjQCPwkFCKvDq8rZkVtPLgrlZBXOqzbRYtNPTA3xBmdBxLaKP
	aN+xvlC6DE1YUNFZxMAhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628380; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Nx49QiUH8aq7FNMHVwjySfoc5LH9XLzjWZPs1pahFwCdfWv
	ZI0huFzkm1peEiN4kmxw1amr2rBQpXxsl1dZrc04uAGGJebc6e2V3uwKjyVCOyKf
	vYjxBPJDfxK5Kx5Tydzn/OP4vVqbCPJj+GvbsfDzpS+KVkV8tatTvimU2wOVh6at
	GSA9PxTJKKwmZ7oRS67hDv5riH2MwsqeE+4tgXufatLWMt5hSzLPGVJ5DXuyFQKy
	bSvsWgE4iTpyZWqGVSCa5JlnYvTwebm+GrivMEhVY9Qy+VaWHghaEQCVkMp+J2Dn
	idK+18Sq5kbG5UpXgeaoi/kAAfel2tbKxFNufow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UTraoRZcMya91eC0xQKo80LQUyGN1sHoLitM4KYvEhk=:bkhzBAAMbs1/2jxierhjv4BvXh8GlmKaE5/84aIqfQI=;
X-ME-Sender: <xms:nF8Wa2v6SbM8GVc_5xfwLIzulYPpzXVxD0bV-xKZxzZqmnotVhJMXg>
    <xme:nF8Waxdhs0qKsfxECQ5igN2AJrWE1m5YDWm1i4yGuuPGwWZQMFnKgAKKG6cwl7_f7
    ZXdEWTYDzyS7eHrLgUpAxhxuljoJUevyCfCesjjhUOV28Q0GVs6QPw>
X-ME-Received: <xmr:nF8Wa_b2F59vCjc0Ul17SwMcFooe3Q5wD6rWRu-rAmM0AdvJJiLC7MEax0IXAUB-sluqoj4>
X-ME-Proxy-Cause: dmFkZTFOaHzQt44xT8fW9mFmG4dAK0Ng3wasQy9jW6Sf4lBHA92irf6KDFKigoPWMQ7PSW
    VGmZNKPScnRsTCmZpsWCA452IlFmTUmo+jqYboZvkNyul65DBw4GXYnbB/YIUl8ds+tLdZ
    x13Nfp5tFuv+yQBvjzvKyBuMU2++c1/pjJKLmXohGdmZ3iETxwkkpVVAfyxbnuHcxs1S6R
    CAZlMMRvx/MPW85pmeoWleK136pK011q7MgLhanRiCpOR9m7wW6bkht+iWx7j0AphTmtj9
    Vh8uLhPqxbiDMw4RHiWMZm0rFb+s9yk2ugLf15Fcwuak8d5ZuEnxZrV7tS/W8I180upZpt
    tIK+6/IKZ4UW7XHciLXBp8Lkr6T9Bpkiek5/kQj98+H+oD3gnXjl6y6Lic/qm9Ga1xU2IN
    hOAkVAo2FfUDhM6XnUKA5JWjRDjsoLJnt6MTAwuZrLaCD3RtYeSIdnZ0/7g7HWMYnHnAuU
    usbzgUw0++tFAdL+T669pQkxylA18EkyRPudKiVTPoczd7iO+lN2AHsCoVs0rhJ49PUj6A
    hjN3RN5CH71dxneeuAiTp76gO6n49dL6v4Io0XxCJ8+OUqwN97+q7S3+MD/i34SWaTY6/D
    ZuC3UAJUv9h9YJPdTEW2k7oet3yiknN5LeRb055zw6JzgfmUvgnYkcpTvvRA
X-ME-Proxy: <xmx:nF8Wa8Vzt2v7g9FE_bl8hIC26pcLuz54FBBKdZ5cSn_PqTKiV_uX2g>
    <xmx:nF8Wa5jGgSgeVc7UmIeZmZH2oMZH_XmCjcwE1VlfEKQzHJJ1ylWdrA>
    <xmx:nF8WayUKZlkrEd53arb8ZMS9rxjMrklBb8bh4A2gn3AgJtnvd5nKAg>
    <xmx:nF8Wa4NCQAnwnYh5o9-KcfG31ew5pYT3MNKQElK8goJH8yYnOjn9pg>
    <xmx:nF8Waxdk7amagFRCSG86vrusm-rINXeKv1asPOjp7LU_XC-4uKklDN2E>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:26:20 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c3032c75 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:26:18 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 07 Dec 2026 08:25:53 +0100
Subject: [PATCH v2 6/6] object-file: stop including "git-zlib.h"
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-pks-odb-loose-cleanups-v2-6-7783957b8d65@pks.im>
References: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
In-Reply-To: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
To: git@vger.kernel.org
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

We no longer reference `git_zstream` in "object-file.h", but still
include its header. Drop the header and add it to all the other users
that implicitly depend on it.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 apply.c                | 1 +
 builtin/fast-import.c  | 1 +
 builtin/index-pack.c   | 1 +
 builtin/pack-objects.c | 1 +
 diff.c                 | 1 +
 object-file.c          | 1 +
 object-file.h          | 1 -
 odb/source-loose.c     | 1 +
 pack-check.c           | 1 +
 packfile.c             | 1 +
 10 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/apply.c b/apply.c
index 677c01dc026..8aa029a5d4c 100644
--- a/apply.c
+++ b/apply.c
@@ -21,6 +21,7 @@
 #include "dir.h"
 #include "environment.h"
 #include "gettext.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "xdiff-interface.h"
 #include "merge-ll.h"
diff --git a/builtin/fast-import.c b/builtin/fast-import.c
index ab5d2a23448..ba80298b7e2 100644
--- a/builtin/fast-import.c
+++ b/builtin/fast-import.c
@@ -5,6 +5,7 @@
 #include "abspath.h"
 #include "environment.h"
 #include "gettext.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "config.h"
 #include "lockfile.h"
diff --git a/builtin/index-pack.c b/builtin/index-pack.c
index 0264c18c5f8..6d758a04419 100644
--- a/builtin/index-pack.c
+++ b/builtin/index-pack.c
@@ -6,6 +6,7 @@
 #include "delta.h"
 #include "environment.h"
 #include "gettext.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "pack.h"
 #include "csum-file.h"
diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index 747af41b91a..5630e785c4f 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -4,6 +4,7 @@
 #include "builtin.h"
 #include "environment.h"
 #include "gettext.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "config.h"
 #include "attr.h"
diff --git a/diff.c b/diff.c
index 6f92c97c172..8820992b779 100644
--- a/diff.c
+++ b/diff.c
@@ -18,6 +18,7 @@
 #include "diff.h"
 #include "diffcore.h"
 #include "delta.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "xdiff-interface.h"
 #include "color.h"
diff --git a/object-file.c b/object-file.c
index 25eecb7b84d..c7abb7b8da5 100644
--- a/object-file.c
+++ b/object-file.c
@@ -15,6 +15,7 @@
 #include "environment.h"
 #include "fsck.h"
 #include "gettext.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "loose.h"
 #include "object-file-convert.h"
diff --git a/object-file.h b/object-file.h
index 49781abf7c7..a7ee75a5742 100644
--- a/object-file.h
+++ b/object-file.h
@@ -1,7 +1,6 @@
 #ifndef OBJECT_FILE_H
 #define OBJECT_FILE_H
 
-#include "git-zlib.h"
 #include "object.h"
 #include "odb.h"
 #include "odb/streaming.h"
diff --git a/odb/source-loose.c b/odb/source-loose.c
index 8df04e89b7f..64a1507b1bd 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -3,6 +3,7 @@
 #include "chdir-notify.h"
 #include "dir.h"
 #include "gettext.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "loose.h"
 #include "object-file.h"
diff --git a/pack-check.c b/pack-check.c
index 605811b7b09..c6c3d7c9c0c 100644
--- a/pack-check.c
+++ b/pack-check.c
@@ -2,6 +2,7 @@
 
 #include "git-compat-util.h"
 #include "environment.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "repository.h"
 #include "pack.h"
diff --git a/packfile.c b/packfile.c
index b32b4cd75da..59e0e0c1c91 100644
--- a/packfile.c
+++ b/packfile.c
@@ -3,6 +3,7 @@
 #include "git-compat-util.h"
 #include "environment.h"
 #include "gettext.h"
+#include "git-zlib.h"
 #include "hex.h"
 #include "list.h"
 #include "pack.h"

-- 
2.98.0.rc0.245.g55e557da3a.dirty

