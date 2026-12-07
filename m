Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628377;
	b=xrNin04+wrsEqY4z6EotP6ZtJe9phd8QKAyHwcqSs1SwN6bpeUp4/7iRqf0qiAwXJGX9
	 4oEQZ3+Cb/UqzTGa9vp3kWTlxX8R9E8nfkYXWPWdk+nEoYuMdVWJ8eSY2rcmgVn0+ULUU
	 au4FbD5MIyZb9VW1o0MGCGBmGecjCqATiMR5gfYFva8yO19sEExgs6iugvYAN0ZznJHHP
	 adtveaRd8f9A09b2yZkIzeM76gZmeXLsEcaeGn/KfxXBp1b4qhgDnVBfpqx0Ge3IMSfrO
	 GOJhQ9VmhS2pl0GdtRqrtjRL8+TNj384jtR/CYx0UWftHqfb+ruisW+C6qKBovm4ihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628377;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=D/l7tBN0X734YSGIvyGr9azo/+otl7PMJ7ow5U/JfiA=;
	b=3/zPzjwZJHk2jGL0NU2jSDgdZgkmer0uQ8e7EJLnoq4PJHF2ZUfGfSwkVcLMViGp0jNB
	 s+c0RTjEmlNOZCzs+FQCiuTCfkkxx0IouFJW9JMqaLUXqnyhwzwYVX2q7aeNWwKHX8eLH
	 1DS5/zdw3r+NW9W5i0BQ/ucOIy7+4/BVjlDoukG6QxJsTQw/IFK5RB1xHCTyf1sTrk2+O
	 xj2a4i+NqtVD9VCIht0AOylKky7lGnNOUfFQzkUx6aIer7XO6no3DmvcecRRTQgR3B44f
	 qAhpkFxVvtcC1j6FxEjgRH6jTyKEG/fQhiXtQO+BMgammfe1LEcwrffMcSxF6uQmH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GsMlMPl8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ane5NFJh;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A0D606A321
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GsMlMPl8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ane5NFJh
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id D0AEE1D00113
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:26:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 02:26:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796628376;
	 x=1796714776; bh=D/l7tBN0X734YSGIvyGr9azo/+otl7PMJ7ow5U/JfiA=; b=
	GsMlMPl87+BwhwY57ygsuX3KsANNS7sH5q2EoTK9eOzR5vE30T4SSlFyns+hyxmg
	eZyB1te4+TDOdmSWcSSQ/Fp6dGPTK0ByIwyUCNcoPYgGp5mqOU8fxk6khgHPhAdE
	+7TF301LZ+LSlZLJzKKbJY0wPmZouTVtKzlpEsFRpJ7Zr078Ugm6uslNYjoSFLXS
	4tLFjiDvN8mbImDNccd6qYNyW7UGCiUH5kyUwwRGqcBqC0oB9vX6baD0z1To9A4Z
	5S+qyI8OgIvs3ucGPsGOd7VlhV/CYkmMIyho7rimSAVS8AOogz5vIXKcxtCJhPm8
	XoEzwdmohzpBzf5z+QKC6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796628376; x=
	1796714776; bh=D/l7tBN0X734YSGIvyGr9azo/+otl7PMJ7ow5U/JfiA=; b=a
	ne5NFJhuMY31vfRJkLZZV1ZXB2zRuGZ3R72u+unEjZgfemUFnROgvoyfFtpTFwgo
	s0P2jeDlnkHl00hE9EDoUg/fARWMn2bz3O6/ttbQdSKqH4G/gNrmPjhE2eJGMtkg
	keBmW4UItdQLNeV6fODHVusYVhpZM+oAxtDVSLx23WPdIOByGeaYLBgc8BQYBduq
	9KSeivP8RN4VIeFchV7G02bnJ8sZ7zYpPl6FfBQhJS92SCX+iZZcjrRA5fDIWfhp
	s3iUdkh1fW56jwnmDTpufE3QZWiPVoKJzynR0tKaSXzC9jSliplF5+NkOP9LwYGP
	SurlIUfRRMQX6A7zBtmhQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628376; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:VJsO7FMX1rXAS39dgyYI3XZMiY/AWid0zKiIsbuq2pD6SYr
	AKek4/6P3ITbxb1YKWjxpeHHtBsLMMarUrGXa/rbue8fUE7SBZd5AadzIS91aX94
	MHdZae2FCQo7hQFh87Qq2PNKiDQ48AiAfhqwFmyDu1437zlJqjxblVoot2IgtMEs
	nxqnExnnLkHAIZ2nBS60vKOTcP8p3m3M0w3rL8UEEGx7jT826R9xrPaWDFOWffyZ
	KB1Wq4vAfT3U88u+kq6PsQNvCUqdcqwT9dB2JA6kV4sYYO+Jd6zyA2ISGssoOWjY
	2nL+tli+0XnTb2C/oKs61YI8tah7IpbiZUi8DsQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cbPVEfWdytI/Y7ahk0/SWnIy9KZbfl70QnxGsWCsC/s=:/TnFnzSOdF3/5VbuQWLJKcSy3v/MVDkC/D+tS2JivQg=;
X-ME-Sender: <xms:mF8WawTatGqxljbAwy5jr7oLXiWS15f3aDttJ9DxxBQMrHb4WQqE9Q>
    <xme:mF8WazwLJDeCZxEop1EStHzw89Ez4uuaQsnOIAton37ww215Qw2h2UOi31cNLWoxK
    34jqIjlvuOiHMYdu_DozPhFW3p_V7MZn-ivHEuYHtIvEyfUSq_i3Lk>
X-ME-Received: <xmr:mF8Wa7emCXS35HMgao1fG16hEX7BIVAs2FNuOOrMEZ4_FDon-KQqBNLVdyi1bmWtPzfJ0kU>
X-ME-Proxy-Cause: dmFkZTGgFDcevO8yWPNGnOi8/SItlb/FMeVLVk25gkikubIEcRn+hyE+5rNGZAR3w0giq9
    aMeVMLyqObuRGHxqF2AOfsPLP5h0UX8vOYgYnShgWKQAQ5MTnYhPiQwSJDNoAdrXml+SYU
    hgoI38FQDnJimlhZbgQRjlCREc/WDo/P9A8/KDoF1npvhIAk/5/e3vLmMkAJxTPimyRj6e
    wQzhlfCWAhx4SrzL5qzU9UXzh/F5w3eAGWUXLoG3/Ddj7mxrmsZD7aQ16MzPe38EmTZ9QI
    Hecd+VrQOZq7IpMmix96nLHLBva3Uu5TzkKXC4gKEsKyiM2831k6oyLHiLe4ds4unjENUy
    Jpa1cSCLpHVhih0SBrWkQlVsFY+zF/vELY8xC/QWlF3Q0Y7t9mnVVu2gi0hn1Nf32kj+pg
    z1rYUSgkzA9LsTXQu5X5qB0rhsKpJogs0d6NY2VLfN9atPWZWb8jmf0uSxDKTLXQLq8tgA
    q99sigmjuqV2uQChKx2FsCz6WMXgDlTNWdY81mscYCPDhf5Hxbq3XxGxqQuj3JT3IdIjMA
    hJ+GNs3uWMJkRCr7dqwaC2+I9ZnH5dh5O5FBfop7IPGNa/K4XH64xm3d+s3YfqgorFcmyR
    pgzu4MaHi3gjJlFsKEYeysAtTQBAdVSpR58XRvezoT/MZW6+D31iwU9h46Xw
X-ME-Proxy: <xmx:mF8Wa_Kucp5ykXNWiJx2MhHrHnaLcfSvQDVNeyFJBxVhHqWJM9N0zw>
    <xmx:mF8Wa8Fm4Izo_QYR8FeCjFQhNDa2OS5c6Avvl0SvtOpHRw2QxCxClg>
    <xmx:mF8Wa5oRYU3FwBOiuyn3qxR8HyFn9NAAQuK6VC98nl1BKEI7amm6jg>
    <xmx:mF8Wa1SNscmo4CdUf53D4-fTi6aTnO8chhSkg6M4_77g1IdA9KrrwA>
    <xmx:mF8Wa0DVKh5BVMeCElt08Y3UMc9m9jDsX-l3Z5Q3SDBK1bQQ7RsS7Z9P>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:26:15 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 0e285340 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:26:15 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 07 Dec 2026 08:25:52 +0100
Subject: [PATCH v2 5/6] object-file: stop including "odb/source-loose.h"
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
Message-Id: <20261207-pks-odb-loose-cleanups-v2-5-7783957b8d65@pks.im>
References: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
In-Reply-To: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
To: git@vger.kernel.org
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

We have now moved all functionality that relate to the loose backend
from "object-file.c" into the backend itself. Wrap up these refactorings
by not including "odb/source-loose.h" anymore and instead include the
file explicitly in all compilation units that require access to it.

Like this we can trivially identify exactly those files that still
depend on details of the loose backend itself and that thus require
further work to become truly backend-agnostic.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/pack-objects.c | 1 +
 http-walker.c          | 2 +-
 http.c                 | 1 +
 loose.c                | 2 +-
 object-file.c          | 1 +
 object-file.h          | 2 +-
 setup.c                | 1 +
 7 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index 87c3102e622..747af41b91a 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -34,6 +34,7 @@
 #include "object-file.h"
 #include "object-file-convert.h"
 #include "odb.h"
+#include "odb/source-loose.h"
 #include "odb/streaming.h"
 #include "replace-object.h"
 #include "dir.h"
diff --git a/http-walker.c b/http-walker.c
index 4f50dd9b8d0..05c02628108 100644
--- a/http-walker.c
+++ b/http-walker.c
@@ -9,8 +9,8 @@
 #include "list.h"
 #include "transport.h"
 #include "packfile.h"
-#include "object-file.h"
 #include "odb.h"
+#include "odb/source-loose.h"
 
 struct alt_base {
 	char *base;
diff --git a/http.c b/http.c
index d79678d01f0..25b5fc3b3b7 100644
--- a/http.c
+++ b/http.c
@@ -21,6 +21,7 @@
 #include "string-list.h"
 #include "object-file.h"
 #include "odb.h"
+#include "odb/source-loose.h"
 #include "tempfile.h"
 #include "date.h"
 #include "trace2.h"
diff --git a/loose.c b/loose.c
index 5d9cd77512f..12e5baac98c 100644
--- a/loose.c
+++ b/loose.c
@@ -1,9 +1,9 @@
 #include "git-compat-util.h"
 #include "hash.h"
 #include "path.h"
-#include "object-file.h"
 #include "odb.h"
 #include "odb/source-files.h"
+#include "odb/source-loose.h"
 #include "hex.h"
 #include "repository.h"
 #include "wrapper.h"
diff --git a/object-file.c b/object-file.c
index 6bc4f0ddaee..25eecb7b84d 100644
--- a/object-file.c
+++ b/object-file.c
@@ -20,6 +20,7 @@
 #include "object-file-convert.h"
 #include "object-file.h"
 #include "odb.h"
+#include "odb/source.h"
 #include "odb/streaming.h"
 #include "odb/transaction.h"
 #include "pack.h"
diff --git a/object-file.h b/object-file.h
index dcb643d9176..49781abf7c7 100644
--- a/object-file.h
+++ b/object-file.h
@@ -4,7 +4,7 @@
 #include "git-zlib.h"
 #include "object.h"
 #include "odb.h"
-#include "odb/source-loose.h"
+#include "odb/streaming.h"
 #include "odb/transaction.h"
 
 /* The maximum size for an object header. */
diff --git a/setup.c b/setup.c
index f9c03b6c47b..5fd46d4f62a 100644
--- a/setup.c
+++ b/setup.c
@@ -9,6 +9,7 @@
 #include "hex.h"
 #include "object-file.h"
 #include "object-name.h"
+#include "odb/source.h"
 #include "refs.h"
 #include "repository.h"
 #include "config.h"

-- 
2.98.0.rc0.245.g55e557da3a.dirty

