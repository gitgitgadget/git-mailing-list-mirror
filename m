Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971431;
	b=QdW885ynTv5VR1CmkyoWH3erhGIrnyMCnLx/mpFJv1WN6wWMtAl8U9gPi7oEkMorC687
	 bpeFZCPtalwEHlk30sjzLiBiEew1Oc7OP7tVcJFikeLeiuhbJgtMi9OOJjJ0Dy6CINVk7
	 uoDgWMazPTNNIJggJfrEdiJ5nrdeYhyVdQqpuEZnC4HlcN8d7tvyVxRpgYWbwpg0C74aU
	 2V3HWApvuBjWbpW+zNIrNoPOZOwdhO8wDH7DJ/fk0hg81R0CP8Hl/bvriTWoNyLlvr9xP
	 51zfikL3ra9DP8DzVDPZ0iJgrfaFToftEETiA5HwcCSDbxvUJcwnqL8k3IxcY9ucioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zw1x8BhlJC9UX7jRMAnjcpDXkA+6PvhVGaafi+PfP58=;
	b=UYmIdC9fJfQ5pDMX9PZsBGIRl8u5UMdAHfngnpXIezSwulSKg1Lm0lGSgsm3rjbsVSJZ
	 bxHDoyTJkV8WbFUBMm46HGybrjSv7ScQq8uM/N3kbK2RQEzcj5zfzOCFbcpyrIGnRAq3t
	 sxvxetgMacVjoIdBtZs0lNIZPr+gi92bOnSc6VxiTeNyfi6t7lvy3M8bSM5jaBSzJpE+D
	 cl+19czkmjriXgiMclXkUOXMMMvuD4GDKLOl+PCDF/gC1ohKLBxYgxaEwlruQCT83Wb39
	 ibZxy68GUvHRSxCQyG5Z2n0vMyof4yMBq2j4EJV0T7HDacXP7gF965GSchucpwpEi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P874Ecxt;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50919606A32F
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50919606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P874Ecxt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so4399625e9.3
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971430; x=1797576230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zw1x8BhlJC9UX7jRMAnjcpDXkA+6PvhVGaafi+PfP58=;
        b=P874Ecxt8gU7Ijj9nnwKzM76rHsZr8yqdGwmBOT0v6T/4JyZULJLdDefyC2gtko2VB
         l2vPlI9stB1wc+UGA3CQ51J32BhgEdTNoggWcQ1tW3UC4LsquFIS0TtdGRiQyC8HzrgY
         zIZf2ESLOCw0CcINpKDokF2aefcSqnRHHyEsXuDzGW+mFdfyOdYvDKw1H7BSPpwoOTph
         E0pOhGBwS0V/u9U6bs7iLX/0sv1L+zPH1UDp4ouyFFA/6HnFZy6reTDXZrVPX5Ef5gJf
         1GmmLs8FOA8qNapB6T0P7zOjb3Y0I98jsuxt+z2itq07pwq8cIc+gP3nBSmpQLnegolh
         9bzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971430; x=1797576230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zw1x8BhlJC9UX7jRMAnjcpDXkA+6PvhVGaafi+PfP58=;
        b=c+jxywmli8wwBt0pcsipggTqhrpKaMGCcRl745nLkHBzP4A/T8baIee47bL0ATLvN5
         voN6yhxUmpoPbfpmyVUwBzGubKXu+atZLUmJoD9xVu0odb8gU/wCdfuyiT2O3AIJ6hj4
         0+GFRiIXM8D8+7BofdiYTzge7uvUgdAO6BAGDqry40O68mhMaA4xPVpR607HYPyyj88i
         oESZcOrJBOsLOMiEwp99UsHKIjaV+MZvBV0HjQHYaoxrfoIZBarK9dfzn5KgBpvP1FnO
         VB9ON2Qt3HbZygC7Xi6St3rO74QTBQujfxcJzeKCDs6suHwIAQ2i0PQLrDIy/gSxNDPy
         qZHg==
X-Gm-Message-State: APuU4Z8GXRG7NWz3wq9OCs3sfwe2PI6P4PHAKNuieMWAY3dHPZrJYNli
	sMtUuv031o5fd2mLGsnvHyuGbjmHgHOq5yGgvBOs/LrN9AbvGmpaSrkYhtFhDA==
X-Gm-Gg: AZFdTZdtPmFWdNiVoa5bTtnF6KVRlZfgzFQYQlmseuBp8cRtD+2419IJhdJezDXRTxQ
	lL5fJwsjO4jeUhsJ2y9IBX18oDaFlbCuz3eVKbjJl/DWhy6gEIc1MOh1Cut9tDj8b6tJSBIVLaF
	S8kdqci0fl6VOXx5tA0MYZ7mDKvXbsV54Mch1O8Adr+9423yJbahj+abdoOtT7YTu8HT6T+/u8J
	VgaPhdJrHVcXrkVeyMA8BaCC/X+ckIUwJcTJp2DMT75XUg0ajP4dPOumVrYJQzkwoNtxxOxz7zQ
	SsIQa2XVxe+Oab0NMvILV3mGekzQRhJHDUA8TVkveWRHPoJMraIVxM8802DIF/Q3Rwm7JOt514A
	qwiBQJV/E2pOlUVqWJNh0ZOp3qDTOhhmI5TUSk+T+YpT4VvyVFn4km+oeftD05t3ihzXam1hn3P
	MdJy8wFcn1v0DlcEwWTQFRAM+4D/s4YWA6Pxv0sxn9fknOtYMGafu89LTBUCbNG14Rd19H02Dup
	w7D/NxwMSsLiUciYoQ1ZDL1SHFr6Dcuh3RsDcZJbxeSDgbPB4rFk9+05LL0G6yVQS97Py4i0AGL
	JVahzCz9oNbR7RDBQ/PP5/CE3S/mmgOkwBhzqrLZKgfRwKJsFQ==
X-Received: by 2002:a05:600c:3e0d:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bc279f2411mr30619405e9.6.1796971429674;
        Thu, 10 Dec 2026 22:43:49 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm22574595e9.9.2026.12.10.22.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:43:48 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Alex Riesen <raa.lkml@gmail.com>,
	Brad Smith <brad@comstyle.com>,
	=?UTF-8?q?Nguy=E1=BB=85n=20Th=C3=A1i=20Ng=E1=BB=8Dc=20Duy?= <pclouds@gmail.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Chigot?= <clement.chigot@atos.net>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v2 4/4] meson: enable BSD directory and fileno() workarounds
Date: Fri, 11 Dec 2026 07:43:38 +0100
Message-ID: <2d1027e96fa3462ae7d066eb916e5cec137f7c47.1796971361.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796971361.git.gitter.spiros@gmail.com>
References: <cover.1796815302.git.gitter.spiros@gmail.com> <cover.1796971361.git.gitter.spiros@gmail.com>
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

On FreeBSD and OpenBSD, a new directory already inherits the group of
its parent, and an unprivileged user cannot set the setgid bit on it.
Git knows this as DIR_HAS_BSD_GROUP_SEMANTICS, but meson never defines
it. adjust_shared_perm() then still tries to set the bit in a shared
repository, and "git init --shared" fails. This is what 81a24b52c1 (Do
not use GUID on dir in git init --shared=all on FreeBSD, 2008-03-05)
fixed, when t1301 failed there.

On some platforms fileno() is a macro that looks inside the FILE
structure, so it breaks when given a "void *". 18a4f6be6b
(git-compat-util: work around fileno(fp) that is a macro, 2019-02-12)
handles this with FILENO_IS_A_MACRO, which routes the call through a
real function in compat/fileno.c. meson never defines it and does not
build that file.

Instead of listing systems, check whether <stdio.h> defines fileno as
a macro, and only then define FILENO_IS_A_MACRO and build
compat/fileno.c. Such a list would already be out of date, as FreeBSD
dropped the macro in 14.3 and OpenBSD in 7.8.

On Linux the check finds no macro and nothing changes. With a fake
fileno macro forced in through -include, meson enables the workaround
and git_fileno() ends up in the binary. Both builds pass t0000, t0001,
t1301, t3900, t0052 and t7527. This is not tested on a BSD or on AIX.

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
A note for AIX users. Git's headers define _XOPEN_SOURCE before they
include <stdio.h>, while the meson check includes it bare. I could not
check whether this changes how fileno is defined on AIX. If you have
an AIX machine, could you run these two commands in a Git checkout?

	printf '#include <stdio.h>\n' | cc -dM -E - | grep -w fileno
	printf '#include "git-compat-util.h"\n' | cc -I. -dM -E - | grep -w fileno

If only the second one shows the macro, the check needs the same
define in its prefix.

 meson.build | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/meson.build b/meson.build
index d0457979d0..e76d1d6a09 100644
--- a/meson.build
+++ b/meson.build
@@ -1303,6 +1303,19 @@ if host_machine.system() == 'darwin'
   libgit_c_args += '-DOPEN_RETURNS_EINTR'
 endif
 
+# New directories inherit the group of their parent directory, and the
+# setgid bit cannot be set on them by unprivileged users.
+if host_machine.system() in ['freebsd', 'openbsd']
+  libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
+endif
+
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

