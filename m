Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373693;
	b=u5HWqs4mhZSWygS4ZHz0JUKYeaCyMLu8BAvZyG1Vbvl3ERupFqrY42L0skMz4QbTD+G1
	 Q2eWjPG4v2Gomm87eD3KX7EQgbNOFr0+MP/HIM1Lo18BsRNrz1ibo9Do7mad+ItLMpwsL
	 m7JfuvVdpN2dwv9F61q+FoR65PJpnkY3KSQ5CnrZXflRq0M8sB+2oLCZKErqtcnqTqc/D
	 ulPT2uD31w4crMKS5B7o7489m7Mq2dC38WVkR9iwqQMSWEeFbl6YGCs3/iGJXsQTPI30l
	 hyfdUF43jaBGGEfYmm1ZU+DuVXGhyh6Y720jFmo3QTWXeO4weEbioEyg4zcspjkLusw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
	b=H/ngj60365pxnsUwbEh3iVLwFX5WLIkyYc7+Ks1WeYCgn7H/aZt98xMcsqm706sOJR27
	 NEjFGKqaiix4lPJi6N3ssu7N/DBF9m1iIXIi3Fnoq4aeoOfnHOwLGc3JWmwU/Lmyk0gDD
	 fMbTfscrvCGKTqLsIrbHwoIE+Joh4ojV7bAMdmXVjinxKhoWueDuTLcvxU9WWGskVSIAx
	 ZYlr/lCXuzikYbGHJsjKZl98TweSF0a+pkd30AgzN38AfsqQp5+jwmpDNDcC/2bSRjfQI
	 wjYWywZgV29V/Joe+uizdfSxKTs00711B4Y1tbK7vlT7/BeR6Oi/HFJ8fZFu1i2+Rsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVvmEMdf;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5383606A323
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5383606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVvmEMdf
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f154008758so1591423f8f.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373691; x=1798978491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
        b=RVvmEMdfAr4p7MOtqr5P46u8/111ZG0KeTvaXI8hgiKcdB4CsLpJ5eS5TxK7UnHgy0
         kyBB6OZ4QlK2MAE9CyncFWw9Cjy9GPazFnCJeyinJfKK5/H/t6quQsrxWYb4+pujNbn1
         DCLhG/1WMDxPWoUsOW1s8/GWZ5RAvNi0bCqkcLd1b8r/sdgGB6ZerPr8AhYNDnKJ+w5Z
         kZ3Qk7YmpDkawaUbTSchUjp3QdjlFLNZpUJoBvqlb69YmRj37okeVm5Qrst0WmmJfIll
         NzbCXevVf4lObXDQEego4r5PC6CfBGxAOdGkkaChixP7u22iux2IQAefaX19ObgbfaDV
         bo9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373691; x=1798978491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
        b=HE5Hjk5YLzMVQV3Z+OuZnszdcc1os3GIdqX9RkrXSUZeK+uyQRMbNrmAWXXPw4a8DW
         3EJL47aHIr66xFRxXLrh1utN9Z5QfWbGF+OeZnX4Il9HXMdzdQADyWTx8kH/yAQefJEq
         FFol4bMxlibFR/WgkKuZx6k6l7963lS11m9jg8Za4kRkr9t6d/mYaAS88aEGxgnFRCbD
         0j/ZdaO/cvNzEPz/EPqQq21Hi1aAhhBgqF754JO1Jwsxmeq8EuOyv9phE546nWPPwO1D
         oB6yIQZ407Qe6hBeo3i7jl9u3Q0gra/gC8AjlKGjs1oPY9rgMGBn+wO9HJWNs1DU1/qK
         3bBA==
X-Gm-Message-State: AB4q+uF7+vCtnYHsT/+60V9CewQcrGcK7RV7narmWR/zhqM1sfzPExT+
	PshuMl6zvInCgV3KDf0MtIbYzzBB1UlIZJ9/+oEcrq353WOM8kPHdggGtQxxvg==
X-Gm-Gg: AZFdTZfjY+E5XJ3dW4ISnnhEX7/WKOr3m/pvokGn3Q03WoWDSc8XI1dpWjx0/4Gxc5g
	lBDteZzZOI+5/c5pTNfNxtqqVrRdisNCNqtVUcSSINzkVxQUyylqLQx4VTi/FN9l45Pn0keYm2q
	klLpylBrbrAuO0QboeGB4v/kfWuBqquft/S7cPQJ30MwFHcyxp/Zz8ycxkW0K2nD7hrj3qVJ6tj
	FhdkehEa3aR9benGqM30NL82YpRS7/Qk3FZbCReKeWvtStbag1CD/KY3LQ4kdtGOyIjmYhzXexX
	EK9vErmWUqoft2/dGbxALYGboVb8hzRQ1EqhVOMPTo318v8P+O5cSg2KmNoe/1CGVj2aeVOgvkP
	Z162WHCPN/H5cnkJTLzZ8xAHrXfH2eadpvAYob5JxYSeriJuAXwvBOnpW6C0r59pOPiJCOfkE0q
	G9fjDv9FqET/Pq7hXXIykF2y7QSaaf2w1UthW8GY/6LMUySIsjj7aMqx5ft5Hi+7ohYUeQ0HXkc
	OXjqXIu5PpEEFJcUl54UhGkVK327+9wmxCyHhFnxQ61KVUkL5VKScdj3ImqzJON504tZ6ZBLYAn
	kPGDBs4yE0gxgmjLhwVxTypX7w8MxmNBAo908Vq1uBuA/WqtN71tcrXDf3YDgLqbIHLtoXc=
X-Received: by 2002:a05:6000:3111:b0:4f1:515c:6e98 with SMTP id ffacd0b85a97d-4f1515c7422mr15980568f8f.19.1798373690946;
        Sun, 27 Dec 2026 04:14:50 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm35066770f8f.13.2026.12.27.04.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:14:50 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Paul Tarjan <github@paulisageek.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v3 1/5] meson: require threads and Unix sockets for simple-ipc
Date: Sun, 27 Dec 2026 13:14:40 +0100
Message-ID: <1c610016ee609c8b0cab444ac6b4eb71db38c6ea.1798373497.git.gitter.spiros@gmail.com>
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

Outside Windows, meson always defines SUPPORTS_SIMPLE_IPC and builds
ipc-unix-socket.c, and on macOS it enables the fsmonitor without any
check. On a system without Unix domain sockets the build then fails to
link with "undefined reference to unix_stream_connect".

Simple IPC needs both threads and Unix domain sockets there, as the
"ifndef NO_PTHREADS" block in the Makefile already says.

Only enable simple-ipc when both are found. Windows is not affected,
as it uses named pipes, which are always available. Without threads,
simple-ipc would build but could not work, as thread creation is
stubbed out. The fsmonitor on Linux and macOS is built on top of
simple-ipc, so require it there too. While at it, fix the "fro" typo
in the comment.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 meson.build | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/meson.build b/meson.build
index b5ac4403c8..5ca6bb30a4 100644
--- a/meson.build
+++ b/meson.build
@@ -1284,7 +1284,8 @@ if not compiler.compiles('''
   endif
 endif
 
-if compiler.has_function('socket', dependencies: networking_dependencies)
+has_unix_sockets = compiler.has_function('socket', dependencies: networking_dependencies)
+if has_unix_sockets
   libgit_sources += [
     'unix-socket.c',
     'unix-stream-server.c',
@@ -1370,19 +1371,24 @@ if host_machine.system() == 'cygwin' or host_machine.system() == 'windows'
   ]
 endif
 
-# Configure the simple-ipc subsystem required fro the fsmonitor.
+# Configure the simple-ipc subsystem required for the fsmonitor. On Windows it
+# uses named pipes, which are always available. Elsewhere it requires both
+# threads and Unix domain sockets.
+supports_simple_ipc = false
 if host_machine.system() == 'windows'
   compat_sources += [
     'compat/simple-ipc/ipc-shared.c',
     'compat/simple-ipc/ipc-win32.c',
   ]
   libgit_c_args += '-DSUPPORTS_SIMPLE_IPC'
-else
+  supports_simple_ipc = true
+elif threads.found() and has_unix_sockets
   compat_sources += [
     'compat/simple-ipc/ipc-shared.c',
     'compat/simple-ipc/ipc-unix-socket.c',
   ]
   libgit_c_args += '-DSUPPORTS_SIMPLE_IPC'
+  supports_simple_ipc = true
 endif
 
 fsmonitor_backend = ''
@@ -1390,11 +1396,11 @@ fsmonitor_os = ''
 if host_machine.system() == 'windows'
   fsmonitor_backend = 'win32'
   fsmonitor_os = 'win32'
-elif host_machine.system() == 'linux' and threads.found() and compiler.has_header('linux/magic.h')
+elif host_machine.system() == 'linux' and supports_simple_ipc and compiler.has_header('linux/magic.h')
   fsmonitor_backend = 'linux'
   fsmonitor_os = 'unix'
   libgit_c_args += '-DHAVE_LINUX_MAGIC_H'
-elif host_machine.system() == 'darwin'
+elif host_machine.system() == 'darwin' and supports_simple_ipc
   fsmonitor_backend = 'darwin'
   fsmonitor_os = 'unix'
   libgit_dependencies += dependency('CoreServices')
-- 
2.53.0

