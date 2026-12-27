Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373701;
	b=j9LBYv+V9YKJtUEPur7MOxjEvb3rGn+SPRzipSFYKcz3hMQcCy9Ubw5mseQe355iZlIS
	 wBgQWJPaI2fxbnEx+VmT75p55/qSkpfgnz9Mtd8NweTB6wd3bfA6ESSgQWB+8ftO3otKa
	 YkyQ8HuOqAgMIdUaJXAtxXRb1SJJpPCJCjmR1JQsZTgqbSHlY8WeDC2TV3SRsXiXEOlo+
	 wDie/UvCLfy95RD46s1i+pEcQ8YjGIYABKM16qQzX0DiLfFx+Z5WquErCuG9X4dt2Ib/z
	 AlXRrtjACAWE7rCc8vNQuFA2zw78VaVexzRoY76c/sFBBFXVflAZqBJqn2vbANCq4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SpD/CCge2h2SQ0OLyRbx+TV8MP4KQ2480GHVCYLxOhU=;
	b=mCr7dNjk9BjPhDloLwGV89/zc8udO2EiXe7rC3gorb9XpSDqbig6TxfGXUg5TZaOIxj3
	 Ewuz5osF8kyq0v0Xvc8iXF1+cXE89jg2pkKk05QKpt91WHdqdzgfSymr/dKV30Y8ZTBp7
	 PJaKkkXiorBrNUCUgkfFE+h5hS6mw3foBsrXXP//OwWzDQv/l5ZkKdzASIfWn4K+pn58n
	 uLwryTLQaEn7zU832J0vNF1eW6Qv30E9Yf71xgkFLrOKOnK73cD2lT4Azx9sP5oWQ6mG+
	 KQhvz8sO2RFc3YZA0C1gzwy42mBGzuTczLYuMtnS3TW43PZ1rSKHjWMLs0HmP10siYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EP/U4C7k";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFC2606A336
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFC2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP/U4C7k
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso34230445e9.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373699; x=1798978499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SpD/CCge2h2SQ0OLyRbx+TV8MP4KQ2480GHVCYLxOhU=;
        b=EP/U4C7kFqpNRX12cj7K8rU+xk/PGhy81DgGH9qe9d/oUxLhb2OOIqda7lN3wHlrql
         FagpQxvUidTsY4lUIYHgxoU0Y8iapTUfeJrwl+9FPoXMjFeqyyESkFMB8r9pFHYUjZFp
         9RhB8Q8X8EQgZHQT0Q/AILVOZzGvoRZMfSFohMly5ytuogOnb58URr5xdI3O2iL4s61a
         xX6wvhlzK9s5Gyr9u+7aw3SKZc0RRVtTmZgRwLli8iDqHPDdJX3EH4mrxZjDSeCt1xKl
         jwTRc6W9BIgLir2dy6QAnL9mSt7CWCdSkECnB+Jq5YNGWq8TvL2rtj3DiL0MukdhoH1j
         LQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373699; x=1798978499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SpD/CCge2h2SQ0OLyRbx+TV8MP4KQ2480GHVCYLxOhU=;
        b=HfwxqtD55ub2GbuGjJSoqOFmmqFYRRqThXxr9G/n1yav2f79EIqI6DtsqRjaCL7RTb
         yH+gs/uOLfWvZyWalRuPScr3Cq90Eav9fm6w7Z+wogSSE11d7UQ+y5jO76ET4bsNvEDY
         Q4dlO1hmjI+mog7BYNtyfCLIrK20vbDOWJSpv1jdBIxvTVmhuGDxOKv2PSj2HWyhukbb
         7EcfNm196ql4gX2Ap/FnwZu0PgcL7nk2dZ+5sJqtTRNxpnbOAfqXuINIm++K5XT0kEOO
         JdaPgPu+JpVwGOGkX+dcMV91khXYvJhboQLVF/3a6degwNPNE1cWAeKqjwuSsVn7f5s1
         QNig==
X-Gm-Message-State: AB4q+uFccPMe+sHtuLYoYmes+EjBoc1fKN2cF5yT0cPcx55dGAtJ/ru9
	dLyL2qX9MJSpkVJtprS0DFVgwUPCwQLM0sM9Rv/wCmYa9yL73dK9YWQ9opXY7w==
X-Gm-Gg: AZFdTZfK1keJjXmUQBZSoxO96r9oZiX1nha7luhB0SCuVRyXtBG7U/IQ1S0mlW8uZf9
	4LLXiFqQktrG1QzrUvqPIkgNPY8H+ROIidunKOUmSIP2qEx6hpLxdC9To3vOXHa4K81VP9InJIi
	IMeHdInAlkqAn6U4yPbeT/RUUe+jiO8urKD/vZJyMgoztHcxlJTWNKRKUuB/OoigOOroWnmuXDj
	1qYZGCn5Dbx0fmJJwhF0xtu+uRoyPNoL//XFLaNGThJrI4xqE7BIB+eY9vfCROCb1vJX39V/mcB
	b1jphf7n/wZToOeND+x6+KHRjMQxiHKPYDegJYu/23wjVuWPJhJQDEWH7RqiKUYIz1d5sCvogqC
	zVm2T1+9SvsA/MO7YlTzcStL4qvbSYKRYhkLw8T9bTt3NiviShi3kephSwQwCaMLGlLrXbVFsJZ
	hozFP6OkZtpKFsbXxg1ukg2bAFUsUi279wruxZYnW4AUdDHd3gmhWtXdu8YF2wQ/eiCLCYNv+I8
	JpjzlH2uMaIXLPhqBO4cVIWEI+dxQMNULjYSNiOqDyBfzK1yniwg4ExJLEBTfgktw2LLELkfI5J
	TwJGay5Gak0b1P2mV8uRmoky3GZQtbhJCBO0M2Tw5RZ75BfGtbZNnTW+WXKMYn5zahDyK8o=
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr276769715e9.19.1798373698990;
        Sun, 27 Dec 2026 04:14:58 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm35066770f8f.13.2026.12.27.04.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:14:58 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	=?UTF-8?q?Nguy=E1=BB=85n=20Th=C3=A1i=20Ng=E1=BB=8Dc=20Duy?= <pclouds@gmail.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Chigot?= <clement.chigot@atos.net>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v3 5/5] meson: detect whether fileno() is a macro
Date: Sun, 27 Dec 2026 13:14:44 +0100
Message-ID: <a11761a97cbc05fdaeb2027ca7513ada18cc789f.1798373497.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798373497.git.gitter.spiros@gmail.com>
References: <cover.1796971361.git.gitter.spiros@gmail.com> <cover.1798373497.git.gitter.spiros@gmail.com>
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

On some platforms fileno() is a macro that reads the FILE structure
directly, so it breaks when given a "void *". 18a4f6be6b
(git-compat-util: work around fileno(fp) that is a macro, 2019-02-12)
added FILENO_IS_A_MACRO, which routes the call through a real function
in compat/fileno.c. config.mak.uname sets it on FreeBSD, OpenBSD and
AIX, but Meson never does.

Instead of hardcoding these systems, check whether <stdio.h> defines
fileno as a macro. A list would already be out of date, as FreeBSD
dropped the macro in 14.3 and OpenBSD in 7.8.

This is not tested on AIX, but it is safe either way. The workaround
only matters when a "void *" is passed to fileno(), and no caller does
that today. The last one, in http.c, was fixed by 80ebd91b83 (http:
fix build error on FreeBSD, 2024-10-16), and the tree still builds
with a fake macro that reads inside FILE and FILENO_IS_A_MACRO unset.
So if the check misses the macro on AIX, the build stays as it is
today, and a new caller passing a "void *" would fail to compile rather
than misbehave. If the check finds it, git_fileno() just calls fileno().

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 meson.build | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meson.build b/meson.build
index e7b076c5cd..e76d1d6a09 100644
--- a/meson.build
+++ b/meson.build
@@ -1309,6 +1309,13 @@ if host_machine.system() in ['freebsd', 'openbsd']
   libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
 endif
 
+# On some platforms fileno() is a macro that accesses the FILE structure
+# directly.
+if compiler.get_define('fileno', prefix: '#include <stdio.h>') != ''
+  compat_sources += 'compat/fileno.c'
+  libgit_c_args += '-DFILENO_IS_A_MACRO'
+endif
+
 # Configure general compatibility wrappers.
 if host_machine.system() == 'cygwin'
   compat_sources += [
-- 
2.53.0

