Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971427;
	b=vt9rDwiEO+ecDzT8Lo25zRJCmFjOC+j703UQOodakQSrOxwUxSZvnWXLGduobx3o4nnp
	 m+8RtT/tsZLKt/AJnScp/2g+ep7/G4MvLbDllMbnHvct3JhBi0UMHThFXHZfG4PGYkWTl
	 Oz/sFjfoFwCtH3fHtK7ghKHmxb0oFoYH8Bz2xmvUN8Xjh8GxkBcuvhXgftwFo1kiYbCc9
	 uhWEcz1n+xG07LV8M4sOKKy+3CJtNZjv3xujQa2IqlLzv+u1uWoH8tV+ETj+kXBQoWBYM
	 1qAA37utA5lKh+l7l8y3HtJ0rcqyyWCmDl5zYgokftCKlg/yC+ws/jrG9+kpbgZEFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
	b=do0gaoXiYtbu23kEmhvuRW1DLSHMMWl6kDBgVMBTdO+KEAK+ObK8Y8YWKmsIdxmfL8r7
	 5YqoGoAeKHXmTv60Zln2k9ym5claOkxzlAMQVxPoLcJvJ5bBd+76bZ/Ohcngwxpzrjoul
	 om5VXsdFP5ZePx6mCbUSul0hUZBQaZAIynAAX3b4lAPu7L3rX8mOw/ZnI8fE2unfqYgeg
	 SY+UkJBao25/azrDs4ARAl5lhSfGF41VvldwP+pEdZYTakctBlQs7Y5wRyDKqox2/r3ZS
	 W2kP7QU2UFyK0gvddWOR5HTAU1WlMBdasbyjKNqDln2sfwua0ukJizRiVR4EOGnZZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIvmi4oO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373C8606A330
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIvmi4oO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2837155e9.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971425; x=1797576225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
        b=xIvmi4oOxRXZz4gBRaPmS2DFPZ17PExQhkqst+9B2dKpc9F8O/rwYKyEjaQfnvGRYr
         Vi1+s0lALFjq6TA6/787uXY/5FOHsM/9pWID2c25AS+4QoIULY5nRcz5HUmR5P/ubTPy
         vJBBB7GGjxHFDsYkHamu8fuWONzGbwl/p2nBtPp/P8ooaYSso0vHbq4KtO0f32DgAGNX
         3WF6AkDAHS2+4FpTMwnAHLFPsIkQ1/b0l8d3H2mxjZd9nw05Tib0qWtDlnTDkPfBbElR
         YesEuXOovjba0hxFhKNPnPL21Odao6IqcL7X1Ity7loi3bYMjf40SZZi/uMV/NRbmJHD
         JvTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971425; x=1797576225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
        b=jfqxMf3ZhQtFmXiO5pzrLhPv8PgWJ/OAf3cS4r5HBBbKjYGyf9Qg79FiyPxTLbBLuG
         jMXRVaLCGgxdRTxan0ANNT4PthkRtzMY6Xd9/9ajiMoJefkMP6mxfBvjGNmjg5YwXXsO
         CXGAJwEggV98KfmpXBuMkWIKn6TCoJ2HjVt44OmdzElF1AOrI1D3EBm9ecJQ/ISr/Wsi
         8dOLHB52GxUYCzSTrnxgo472E00QuG/WrIkeFScjCImorc6lcGZxSF5e8B/vjWQctgUC
         j3S5+q5C8FWtna/M5yLj8v8P53AfMzjDrO5ck9kXEIfNCdHeALw/zxJm9kF44xJLXlU0
         5DIg==
X-Gm-Message-State: APuU4Z8QOx6M9hev/XHpMUV9vlDJVImZT90xasdPYFRPcq3BgQMCQ0UF
	J2qUtT3yyq03yfS8Ews4VhGYR9SGiUQlPXc9QaVaYm9zoxm1O9WXPtuHy7QD0Q==
X-Gm-Gg: AZFdTZejyku7VUdxpQYz4lH5zOTY7v0Kh602sW8N5TzlCLO0de/MX7qyKWcVbFc3O9g
	4S4WI3mbTfTphgHB+kK8hv3aOUsUKl2/gGOzL52vq0lK3ZS+pUPxJvjgYpJIzmUmPTkriYjkBsy
	mQTyEGlkWaYWb3vACXYeD3WqYPF1mKr0aHImq0gcB5RVP5dmoLEfLVRWxDmKBt/1ZdVz4SPbuU2
	3jkvZVPKefmWr1dD6pjkKA4oa4gjBMpAffMtkPBmec03TokevT1AZeGIWR1kA3MkjBwc/s2gCmR
	LVERFw35694njTBfIXN3CH2ajPzkrjOOUIzoql7hJpIB2IwONiE1t6OpByze8k5fE1DNFmhmYEp
	U5av64cytZd0aVpylP685Z0GC1HDusl/1OdwfKIgX8X40hfKGbnBzMHu+GaOJvSyIWq/eqRtMHC
	6Mg3hik3VAxhu8LF7bCEo6cB6EfstVeTXFYrpyjXCCyoKElhFtJiuNBzD6N4r24FfuJAbVjEBrc
	rARghHreakNDVhKyWaOuqAfvrHPPt0KUtdnOcJqVlKDwRthHoAgZnN3U3NJNRLKSxpnZh4d9ymo
	PKL3kjN9Ptnk/XPtAR7W3avs/Oyen3inwsAQAA/uN/NXVwu4K/jXqxug578tS0sYxRFus/E=
X-Received: by 2002:a05:600c:19ce:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc27a3f220mr25473465e9.29.1796971425367;
        Thu, 10 Dec 2026 22:43:45 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm22574595e9.9.2026.12.10.22.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:43:44 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>
Subject: [PATCH v2 1/4] meson: require threads and Unix sockets for simple-ipc
Date: Fri, 11 Dec 2026 07:43:35 +0100
Message-ID: <fd18f10b1f9a449ba569ee20a5f19e89eb9eaa65.1796971361.git.gitter.spiros@gmail.com>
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

