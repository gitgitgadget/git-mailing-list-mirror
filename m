Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815567;
	b=bTD4n6pt4UUo9qV6tUGj4IhFtB4rmLauaG6VHcQ+9xnUr7oGLMq2h4Sqq6NjW+WahWGb
	 RCpVnZgyx6jk6Wc6Jm1heqULiFm1OQ+coA6qZOncZwuQ4Ew/YfMZuk7NrviwjIxt1W3j3
	 lZPoiGGzTlI+VOwfJb8HoMoQrY/ti3KxGTckG8qeFkhUsVacLs02eK3AaBUNl9lTbvxM1
	 s1sJtY+QRscs3a7q8h271xHr2XvZBOdJ2RvBSssgobtDaRjHwFE9uiijc6rXx+zba2XCk
	 iDqWK+sWxRHoTNcE3ffr29qYePThAE8uR0R0PrQ5mkDFF7bdh/2sXZM8f70VuxH4neA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
	b=xjf2nAzfpn0kKfWWg0LH5w+xsuIDoaLrBlgFGING4mqeTdG3cuHxbScncZ7qu0O+Z1/Q
	 OC5lsWoW5NzSM+yo3XYGZRUq4O4wLIgO3iZIW5u/9WUYemuAwtwtZePTFBb1w6tqYXLB7
	 PiKzXnn05+fzUGQPyL2LNqZQynMv/T7eqUSFr6xsot8g2eQ/6zRKYnDtkJYrnwSUnjXTC
	 MHi2fw2N8a8z7tgRaihk6S3BIl7AZqrm5SuUMe9jnqM2qZyC4UPQOmOPSIpt2XeJuuu2H
	 O3AZRQGMSS1qzahnb6MtyVzN1jRzo7Qr+mtMSfxw4LwksVAST+jNcMOQmeUSnngOJbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl32CELO;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A618E606A339
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 11:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A618E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl32CELO
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so396636f8f.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 03:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815565; x=1797420365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
        b=Yl32CELOYeR4nhrtht2F0CDwQZ/JudYY+94R9zN7eX7Mxlov6VCkkS3eMiZjhAnO8N
         PSLcnG/UdzTVFydGwSIdqFbXxuQRscucyGKTcXb4tYb978ZvG6VmV8Lu+bwNCxA/mYa9
         4L99NXSbWtZy8ZDn5DRe2H8XGeVxQdd8aKr18DM66+XHOsKrs+RwoFtbT2XsslamaHTZ
         6V8ccVNtdjzIt5/K6buyMntMhO7+CMmZBmDjXfZGCxune77Fss9/OfzD+ARJA1seILkc
         crz469xxO+dnvtlJ7Zo7ORomYnWes8LYkRAAkabeJjHtW7/9QlgKUy65LmnalFR9rh/N
         pvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815565; x=1797420365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rzshFq6lsLYXVXWRLXIXHNaoEwbQ/hP3KPSU7RbspPw=;
        b=Hkpyw//nqhxHnRjMywk07kDqwivdvcS7VDnXpuTkgsxOwSxpAHRzoRFgajwy72gnmG
         10WjKY1WEwTwmwgBPE8kN74UaRNl0UIa9CZgLs5yPsxHqztv0V+UVwypGgaYHR4Nu+Ba
         6EUJYXyfQ9sIFL9sO9YeUGHy1OzUgbVC9oshAwSCG2iJUDKoLj0BKjzzqKhYycvQGvWG
         y296oDfujHzG8lKG7duTs7VqLLhg/JBcyuWHoPLEaiMegLt28uv0jaaHYMbm6ciFn6sg
         k4lT0P5zmSN1KeVGFpI3ja3EYlor0IqPoLAmQ80KxLHCTM/lEyxm0etaQsjbStkMevUq
         h54A==
X-Gm-Message-State: APuU4Z9XTg26zXDOyhvBeWoX74i5mkLgSqPlBcezEtgXUEgQlBCqZ1hT
	m5YulAZj1hDGg13vWJzvkpc7dvXmXp8WONy5RjMb4pTn1RXdbPxthiS5q4KDEg==
X-Gm-Gg: AZFdTZdXi3XGh9vvJ1XI9d1g8Y3mpwzKkY1HuZCct8hXvMzGiGlPvJ/qHAuM/QKMln6
	nOOynJkpxVYrsn6k+akvS0lJ+B53efRALx+r+pwX7tEZS2nOcSqLPzO7sIUuc4jP7wNaW8ErY+p
	JTFoZZ+MoIQ7WL3bKnt0ucj94YZInarNcpYV9hndbPj2D898PokHfy5QAPe5XMPpfEDeCWN/r40
	Dxuv6c35KijUWdW7Qw3rtXEOmFFhMRwtXUJwsNG0nev4x4YYNd8roebZ7WPsIr0EyLov0J5Z9Wg
	DJ4rWtTeod7rvG/LHyHw7PwR9PjZqLy5SgWWBDMJMKPd80LeJxP2z0ez8SHEhdR5DMJW12jKHGa
	mPVvPg2V/fj5yZlMheQK+KAHXEx5ucS3XG0+OgH5t21VYW2unt0GdWe35eKqQN9UiYWpaepa1RE
	WPq+VvMxDfx+JKxQhkVaCuFUeTbYpHGk2+bb0J+BAdeffCZgEFihGziJN3JF71F/r5BOp/NqiE0
	92EpnurrCgmkJIxEbAWpSTrMDQsLDLughMu83ETFRMhUH/eydSoFKNOMe8MEWyejlm1nQMk/2q+
	YSSXI/i/6knKIsa1tzykYCjX5kqfqwgU115Oa4S6oM0TyfpWDg==
X-Received: by 2002:a05:600c:3e0c:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bc0ed124ffmr47601035e9.11.1796815565003;
        Wed, 09 Dec 2026 03:26:05 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm5976559f8f.58.2026.12.09.03.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:26:04 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH 1/5] meson: require threads and Unix sockets for simple-ipc
Date: Wed,  9 Dec 2026 12:25:50 +0100
Message-ID: <fc7f943eb5aabb78e1074a94bf92406bf0972fa3.1796815302.git.gitter.spiros@gmail.com>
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

