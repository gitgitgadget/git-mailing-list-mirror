Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815569;
	b=CcMTlR707gIggl98Hj2+8zCDksMvYbIZt0VOMJjoThpFezpmZWpGmqJ6JB28ZLAnSipD
	 6CvKkIF5y2SGT12+Mpsk6eOQprhuup7lv/JN8k+W2zPRsgPlZtg2rmoHiDjxGi5+QmMrW
	 y6Rnal7LtCRB5/wP7PYaH+y9RytYi9kUgqEfDP4N9BXq1mhbsjUnS5PcyCv/I5+6XGAEi
	 46IYO6P/sNZ1ntAdQUfY3vtvh8mQ43lsw8hbpkKynxPAlEg1Nt7cr7ZKv8Rlw+fRz3AE/
	 lOKB5/xrqbqsUK4dZcsbYwq9tS29a1Y2ybPERimcBrjs7VV/wbh0q56VDjRe/PHmoRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
	b=i5feMyNS9oA7hoypZ3uRzgf+4xFYmCSXVT+jK5aGlNmTGEEbOmPhBtb2IRqcB4mEtakI
	 DiYQ6oKEBlxdIfvcvApoOw1VbTPVBqYC0XFNRo1Fv/ZUiMzW4KqpgBnmbJGii9B+prUmm
	 Dul/hqg0Rm3bvORf39lgnSr/GeJQyZRJNFHDf/3TruXL0gDda+h1EIIMDAwjq8G00FZWK
	 lpUt+XWXyiVimVxdBYzP4i+Gttml9TbrnC9VKXSfc3Sbn2zEAcLYoBBajw4AUfVcXAq4L
	 JQqN6jMuxbxmWpHYe7bibHvzTstmPSsKXPFBNeoVrHzHPgeGLwptn4IEXxzFqiJQoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQ3TWFFZ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9D5606A330
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 11:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9D5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQ3TWFFZ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so5065565e9.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 03:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815568; x=1797420368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
        b=AQ3TWFFZUfB3kc/o1rX5Nurvv+8ZYSMEP/xWTEENdni6Tjs+SK39tPN9gSeH2urt8B
         M9iGno+xYvZPF92ZyACoJxiOGSlKtkuOEtklOpAmWXiVx+mYxuV0j7OlJLFiDq3ACM80
         bCRO4uZCEPFJLppfw6d4lIKOKHpvHBPkQkKOZMHps3h6kaRU95loYiMyHIuUkT0NrAvk
         iPkyAm8+fWwacOW+fCf0q1SGzReqdj5f9VW0pM6DNgTtYA1mmecLYjQan1trfs8YKhmF
         9JccrKo7LRYR0lxRWmINIbldW8yzDgbiklqpkQoxsu+KOLFvOgJUYTRZrEInretjGBdz
         QYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815568; x=1797420368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
        b=yAzhP3K8FrWO/TbW6DRUsiwDJNKi8mXU1HwVujpS3rYphEiCgaE6NypSI9bmXEjA4t
         ic5mzc7XYSie3jIlNtoLrVM2xqHdbs5ZHqamHBo9lyYl7d+k1lBIBqJE8ZfCON5ItUnT
         5reUiB6HotuuZOSr/2LuktVJTywEPaygaTn2PtH+NurXSCZmEqc0p/nnZEUkLm+LXBI3
         9qrCC0iL6JI7RYo0mnS3SB4hhhgUsZHbgip0toPuGVyeBGLqw4Yg/OqRJYq3wywpe0u0
         U0Wh4sAshv2LALgMvzWKzADR+vRVpZxL1XCQYitKNAlCQIGt/pLd75go5VbvMYv3LoZl
         1r2w==
X-Gm-Message-State: APuU4Z8fuMnhrS3RdXjJqdHNHddi1JbclNArGLNWjv15SWhEI5UvcXly
	+YEvfXxLGp6ixblzUkrE8phV6jQN7hUxZyRD6Kpvzc1ZDLWulNfKpiVk0bPfGA==
X-Gm-Gg: AZFdTZcVbRLmmT6LxO6IDIqtyzdWsjnlS7Jiv4h6wRreTxGuMdRWl48sOZzoD7+QX+y
	xF7M7hrS/7YLXpGOhB66CmklPBcHQ44qUx1NDhOlipuK3OXPWUa8m+iVnngF8SIbXPrqnyj2Hwu
	+DOwhksfqFlySC1r5jDQouiXQ8JLj/H6jvrjZLQFjM792SDeELAqa300bxf2sm9UXdxVWClhV9C
	tweijT/VP/snVSppsWqoVrcaH3MUVF8XJZa7tg4gBeF8QqfH1khcc2xGAg0eRfJPywpEOWGHLfv
	YwnlzydawtKJcFpb/zSUVzTsHenjgJ9ZrH9codgLHOlQiL2L1hEKVyEbdYLgzU9jo0anEV+acJq
	3LnYiv3t/cRSZLYl17ZDe+DL5uKA7bH/VJCU8E8mFX0ElRddfM4j8zY6k5cQou5c8OXkgl6KBT6
	ExNgODp7CX91Yd5suZXOSZllWJgPYfKlbgV7KE9gX0wkrwXzBa6JhZZgZ0fgllfvfQIbj0Oid0s
	nTIzeEc22FN0dewbY5sVOs86Z54zxkEBaBlS3EbjPMdR35o/Lv5q5eidmcljkhtilJnRGXLjOgS
	oKjqWflkSmn48sfFT/yEqHGkcKDebyzeS+i+FNxaA8BO1NPqZw==
X-Received: by 2002:a05:600c:3114:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bc0ed14be8mr48215245e9.6.1796815567583;
        Wed, 09 Dec 2026 03:26:07 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm5976559f8f.58.2026.12.09.03.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:26:05 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH 2/5] meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
Date: Wed,  9 Dec 2026 12:25:51 +0100
Message-ID: <7f6e8ef858f1f9690167d05b11dfa91ef923a798.1796815302.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796815302.git.gitter.spiros@gmail.com>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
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

With -Druntime_prefix=true, the check for the BSD KERN_PROC_PATHNAME
sysctl defines HAVE_NS_GET_EXECUTABLE_PATH, which is the macOS define.
exec-cmd.c then includes <mach-o/dyld.h> and does not compile on the
BSDs. The right define is HAVE_BSD_KERN_PROC_SYSCTL, which exec-cmd.c
uses for the sysctl and config.mak.uname sets for FreeBSD and NetBSD.
The typo has been there since 904339edbd (Introduce support for the
Meson build system, 2024-12-06).

This is not tested on an actual BSD. I only checked that exec-cmd.c
fails to compile outside macOS with the wrong define, with
"mach-o/dyld.h: No such file or directory".

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 meson.build | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meson.build b/meson.build
index 5ca6bb30a4..f0bc077839 100644
--- a/meson.build
+++ b/meson.build
@@ -1743,7 +1743,7 @@ if get_option('runtime_prefix')
       KERN_PROC_PATHNAME; KERN_PROC;
     }
   ''', name: 'BSD KERN_PROC_PATHNAME')
-    libgit_c_args += '-DHAVE_NS_GET_EXECUTABLE_PATH'
+    libgit_c_args += '-DHAVE_BSD_KERN_PROC_SYSCTL'
   endif
 
   if host_machine.system() == 'linux'
-- 
2.53.0

