Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373694;
	b=wuVteM4Pk89G8Bt7fBhdkObUfZA2enTX7rYJxKZaguRPylkCuHFakExDHugIQN6nhcAd
	 n3TXYu+4733gw26bFps3rJBy863Ze3yitGbRrjkM3wPWl2fTEPYly8e6BnMbTsUQO1qNR
	 fZNljujJFpigqE4b8P171G7nVPEmnTHiqXL05jclXs8V7MZnVBiZj646JdfPJFqsZT5je
	 J4dQXFOD/761/d5vP5envBT4Q9pyeqHrno2OhJ4MvRNCyApHDahvcJyyh2ab/MXtUHvZh
	 pl3NGeMcV84O9c9YhBF1la3HduoBi8us5OSbB4r/FKwsOjhUqViJPNePqR+IWLQbCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
	b=nfN1ylXmbzOMRyOgvRSFXoBUvXVMbGvNqy/hlNbIGgTlIGDhm+H+zsgJxFz8fIPfEtn0
	 YkhqAYlZ4AYvDGtkKw0GwG7GCyHf0HWGkLR8pjl5psPNis3KtYuv4RKGVJwuNwMRUdqQT
	 tHAMyradJ6LKcD7TkBNYgD4wLyIcuSFSgivRlomCE64Dems3MN3hlvuEZl93yHGlT1s1T
	 jSA5x/KTtOIGJdrCcoje8Lsvii1dO26nfQ7ZTFJSLCkUUQB6hov9Y0y2/FNYQN6wEhNe9
	 kSsw3bhJhRAPBIAn9VLGj9BpAXbV/webqj2ndJIsyZjBBVWKkpS42hjSps2WlTa8egA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwQDqkEr;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB10B606A337
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB10B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwQDqkEr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2629835f8f.2
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373692; x=1798978492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
        b=AwQDqkErpa0p7Iy1GlYHpFkANGoZhucohtuQiyaycW3ltfWe4N2bAnAdTX6rtVt1x3
         f2V99Usx+YV4J5MsCSw5uov+6wuZWSUlVx1T5mfBmqflltz75H+9zCvr4NnKhD6hyG5k
         JGUH8x8do5lTx0pkN3fGkyOo0TTVZ6vo95p0l4kHL9r+UWyf+LlsQG4gfOP5LR05HwI4
         n/zndEKOzkVqmJdeKmhArTUu4EonGSwrDiVXFXGzwjDNCIK62WIR0kSndMdEZqTLW1UL
         7G+qwjqfYt7GRanBDbgz1QR5r2nsGR+/LIzLboz27OYjYIcSPUb6Mc1KDLppGb77E9h0
         sSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373692; x=1798978492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=785lLdERLF981HvQjLLGxAvokO7XaWRJnvl3IuqFmjU=;
        b=zlQDTzx8t3D+XJ665AfgabBVH53VlXRrUHUNatBh/o3G8P79A9c5Pp+5ofl5hsIehm
         rWzSn0L05OrVnzIWsCWKrtQKT1EiPqeMD0zKMPlzwFsY/aUoROp5SwBOWNbWrc609EnU
         49Kv9sOSIovOvyOmpLW7lcNnGAGRYPN3lX5ZpkPAYHIce/caGaxKh41zuo8iGFo8HI/C
         CSOHskC98crKVfybLiPXwOLFuP0EvBMfTCVvV9mhIwcBdRdENdT1OREfpq8ChRQLgRLm
         2xLpMHjKF4ZtTAzko7Wl8pu2pV69SXQT4IabgV9Yv4VpXL/CSvf8pjiIRVuytiYn6ulw
         rp7A==
X-Gm-Message-State: AB4q+uGTPb9QDSqzxruQoxxAyzVAZJG9Fsvc973QyNhimHqKbInJCD/0
	enx2n9qMyxLoKeaFLf4BYjE8D2bod7FJMYrjYHeaFgfwQBV7W8jbKLrpgmVooQ==
X-Gm-Gg: AZFdTZdzBs1GjdZ+rIhmmqdNEygqy2wOwgUB3XKyOcnDFdfRnQvB57uRuI3p5b/LdIH
	ytT5/nTqHF1rRKTOUiG4SoR49Wa1K7afrUoP+zbZ2Ln3DWfSPLC1pgTKczfPxGMJndu5ptWOzDz
	Ls/tAmqVruH9TeoKyaNg/No+y149M+GoTLO478a+kDwA1QXXlZuEDyWyjbAv3emSgU1RFZTsqnr
	sFH7JjYDyRM5Xh1uL2E+4bdhY8PGFqGGO0umb8cgvlR1maNSX4pi/nKGr2XvFNhkshuvKDXUQJn
	j1T4ZX+YV92i69pUo9qzOoQb58+OdxXv+4EudFW2NiKfLNnKexxEkKLQdoh3SM2SZnQaN8sSpja
	ywAGmkxAZVTDIiAy7bgYYtp8ffE38BaovyuO70i1rp8jukTcOpNma44o1OlcAhvo2KsZrignneA
	YiiNHUV3jUM5sEGaU6HPpiNDCOLQ3fVviLAKuNwQcMIML1KFVxpAyHTJpf1anYT8lMIlK8OsgQo
	ItE9PJXUCimte8nmvukayLpxUXD2+EjcJ8PHvPTEsj9/3FWEu31cpzAZvqo+PtC2rGBPwpbUUsk
	/+Ojtw9rhVpnIvk2w/qft7SppF3KoW/lD/9GWQjbTtikR3lAc2E9pJFsMnWU+6F4EK4ZZe0=
X-Received: by 2002:a5d:584c:0:b0:4f1:5b81:4dd8 with SMTP id ffacd0b85a97d-4f15b81564fmr9855439f8f.5.1798373692306;
        Sun, 27 Dec 2026 04:14:52 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm35066770f8f.13.2026.12.27.04.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:14:51 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v3 2/5] meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
Date: Sun, 27 Dec 2026 13:14:41 +0100
Message-ID: <2dc07d4f0269cf0788cb7af75bf3474216094569.1798373497.git.gitter.spiros@gmail.com>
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

