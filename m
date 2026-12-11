Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971428;
	b=gIkzJ0g4NARO9rc3a4sq5c45vVZHEKkAtXWdYnsfqV5hKe3kQ/fY5nx2C1nEPO4SieHQ
	 WcOCz+rhp8bqs1vmkzKMYI70ACctHXfKH8+UT0Mqou1lJutqqavkXLRn6nzHq87z0UGqt
	 fNbSmneFMw4Xo7UrDHwqL5idYRyAsMegqc3lXA8spzPLDMJR6+Q233p+m7nJr5CbW2TSP
	 uHS4beXzz0J8Dgt1/4LrmaNVgFXRdAjMa0wCKzCEsm5CjXKVn1w+iULh1oFQnjM9EIaOE
	 1aQpYiW4qHiuiR1xKzOrRsd5pnTLmnr2vVqeDlIOGtTxOuUCBeyENr3ROjvkTJVae6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
	b=oGQGWNWPO1ewkBIc3L9czzEnCbGRtvgjE2WKB0py1/t0KBG9EqdvYFbZHvHrGa69lzUk
	 Rjx2oJNB1BdEIDJHt3nXR7WMEFZOWA5dLQDPrC9H758L2Zrh9hy6X+hDGQDFfvZYGs+IE
	 dmWMk1oD0MIb3tRC0sCdNJi4CJ3IjGLzk/GpEnuMF67fVDsx9LyrAG6QDvIPvfI0+42+6
	 +8PXl1TzecWzrM/y/0ftfasoUBk0Opqloyb6Osu4I3xxNTbsd0lDJX1iipy+OosfyXYgm
	 fhjLnQx2sVIn7d7QESBlOgvD3xF2LzbDfFbC32QPHXNBfpOx4XS8X6yv5/xG0RYlydQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMtYUL0W;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1185E606A327
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1185E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMtYUL0W
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5663905e9.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971426; x=1797576226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
        b=fMtYUL0Wj5Mi2UuffEike8AgE06pYxkPAtgIBXIuZ/dwf6T+3e8dbH1j3/Uqg5yaNm
         ff++P7FZleXd035yM3B3m+Tt/PHDLpnSvzaMVmPnZHb6ehfrODwaEDkCZlFWrUGou+Zt
         ugY7vKz13TmmZr41FWjxt5hC48m7rv7KbusZ7wZOTPchgktxvAjcJVj224OTryVNRfeH
         qR/OIP0Vm14vmyY2bQcspapE0rQBNdrFg3RxEugIz7vmKCDK9geZG1CqeRy9bKW0wNVE
         BPtEol14kbm5p9uc8QrqkRd7Uopba2JLOADS3vXRut8ecmNIcTf5DjYz4NXEotMhXG51
         Z7uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971426; x=1797576226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
        b=L64NSjwnU+T93u0ukZRB+/PoDsoBZ1J0GyyTTip86sfIxYb5c8TGwXRJmtOH8uWmRR
         Mh0RmVWlkEYDLh3VczlcK8pvpLXx3WCcn0iS8Ac3LagaSA9PjW/LFTVN3ErVHNTibxiM
         yKbCUgRDMNArBABQbwWLoD4jfTSH1LvhZTjsWU7I0evYxZBS7yUbdQtnZfCv/ceoQH2s
         mNTny+uMhvJJobTOvbi13AElrlol6870LQkhwKght5xEFQ+2ffMY5rbEFbVn4DVvDOpd
         zpaVNS4HkwagKugUjGjQkHryOMWGmo3cl417QWEACYfKBg/t5Jnjm81MvTXM6jxSdkEQ
         wKSw==
X-Gm-Message-State: APuU4Z8huoAp7TbQH8MuyPVfQzwlNUHuZWsK6Kdiab/fgZcHTgbzxNwg
	Fqjm5ijrlVfjHCKQ5wAQb2cazgMptgcWKwVUFHgiMLors97JE7PodgbAm319cw==
X-Gm-Gg: AZFdTZcH9GxjYDPweMvPBaL03w7pkYZR5JZX6Al8rEfspEOxdga8s6s+ObngN46Ijf2
	ydNisS7vFrb2DYpJrzwrZc2iDhPf4H5UDQslDAvShrQ2Rvw6+yyjQWv6zH35AJ4c/tWaXIh1p72
	FG8RzImuiw3sWo/WI/5nLQvsgsQCUUYU6UXhNAKewYRMXbH4JWV77sRwb6IRJfI50JbKjjJVxlj
	FnWU+ixBaZfHXkbQ3Zdzq5GuYz/9cYA5odfOaLgN35El1P0D4QlGtrYLXKxJZeke2IPIZX78I9t
	BdMH8RFIQ0laNdxneVlnaDNo1WJveNvQtRug8XtD0hgMmPKFhnjaTGlmHFfKrUjmjdps1HQErqi
	97wPlmNXkel53BHViBEVpm3RAEWFvK9Z/WI8Y3WgVQgKchXCnlqrVH/J+f1dErH12RB3FXIuP4z
	HTF46aCqa7mH2ViicMc8Z+aUPetoybkC6uoEr6UBeyo8QcK27+2gyqD6B9SgfrGuu+PwNn8R2xl
	uaFAsLoaeJcFh5G2j/BM0SEN+UFpWHBkZGPEql77OVSJJ+GOe7uBI7lnh3uwxSq+JUgk8aScqca
	o9nk5P30YQmrm+cBaYs9V2y2YIY/HbBd3zZciWUpOheQKMIQvQ==
X-Received: by 2002:a05:600c:620e:b0:4bc:1c3e:c345 with SMTP id 5b1f17b1804b1-4bc27a2e33fmr27067735e9.22.1796971426452;
        Thu, 10 Dec 2026 22:43:46 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm22574595e9.9.2026.12.10.22.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:43:46 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v2 2/4] meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
Date: Fri, 11 Dec 2026 07:43:36 +0100
Message-ID: <7d4370c8611d12c5b91a0353c30926e7ad3b968b.1796971361.git.gitter.spiros@gmail.com>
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

