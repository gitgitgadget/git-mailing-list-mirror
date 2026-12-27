Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373697;
	b=lLjfkWJYh/TzRt6cgcxGdPpnVK4sY72zPXkpS2boeBd2d8uNEXPTp5X5Ux598PBfOVxr
	 S527kbAbEYWrsudyGvZC6DqJT3wnWnSYO/73/r5POrV+/vnOuf+HqECsO1cFdPXp4olUr
	 RvPkoNJb/U18gyZTA6pZ//dnL/9cpXnZs/sbMnzcRFwTXi2nzn/CY78aDjil884qnLqAa
	 ZzglX2EZ+7rkNhE+RT3icj+BF44CcSLSD+QNIMjxPuoODmN4uXgIXeHQbodTBkfMsQB20
	 Hl2J4fNxzi0wugPkH64+ZygTWi9h/xeYSWPvTkmQS4bqt3AIIEdN6Pmx4x9fRFUQghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
	b=z4aP0D2PMwj6KbIrll33Gb1XmlJG7FkRxCi+2HlJE3BgIMIpmeVReZ88TrM60FM1N3BK
	 hI/EVA3Ni/ZLIx5c8XMZKLdYPl3QokBzvWCdkLL+nr7Vo++dVrajdBAfJZR0/QbvA88P+
	 YkLcFXDAE4fO4KZbxwn8R2B1siLSGJBt/S/PRO+sqAmNYwfeGSrq420PPeknkatA8RYLQ
	 dwm/pJWicjL6Lg90xcZHwUJ7+bDL7kEtp9S/TU4tgw0E2GKsd9HzOHNPg9YpMmX46ZGX+
	 ZJGtm2QS/8asA4zbocrB8NRtrhjt5jI0wDBv7rbQ0vKiJpWCSkiAoJOxNjNr0R4IJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnEQZK1b;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA7F606A322
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA7F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnEQZK1b
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f154008758so1591446f8f.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373696; x=1798978496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
        b=jnEQZK1bhGb4SyfcHnzzIwmdDs8ylck0WMxdFkfnAVq+8iPHG3nWGQrRB0nQNVz315
         Upcw626Ds51gjcfGGMd4QBdz+OfgNFvQVhqyjlvfp97zeg/pPLLfI2Bi0+v8gaDxPNrL
         dRGZGTvxTU4HTZeXxMzvJattKEFFE8kdtwqrws+MF3FMACUTNw6F5retynK+HT+isgEG
         tGOz3yBBKrxOEcMwia96HwSBLebCl3EQ3YFH9FvMrunmJyywFO+iwIUtMBkbqbuucyjA
         xEO+D7FmQ+po44v9qqYdi0acMCcOvZN85aoAqfnwVYGue34+B0xhgAy9YYFJSJ3w56/F
         gYCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373696; x=1798978496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
        b=Z4DDWnp1DF9rznMjpbgpgzxtFcDoOWrcxUyQKLwsoIOf3MUgzRlwlAGvAJkpZwlIvO
         uiAtHS4Gzh8eipaogSjkFPwwvdWVFyxLqCbk8SQqxNeNyb0Yb9i3K3Kqk5ry/NZO2DCT
         hXy3b4gAW2BmfJL08HNcjDgLXZBTTPk4+r0qgbiMB3BZW5GY6OuzKAtqNL87tPEh+M84
         7W+u126n2hVm9DiOEExrDChXYhHmKvQ1syDeDi1cK40wBfw5XfgfsZIvLRwcbNZsSS/w
         iQeKxzCEH/JN0J7YOU7xm4fam491cX3zPc/T5NdOK/tQ8cYrPQ3kT/3DRuJchQBMW1iu
         uAeg==
X-Gm-Message-State: AB4q+uGKSrBrR0lk6/umES1RPQWaecPSpwzSftbf0dmB2tunKIpTj2cE
	Sw2wkvaC+yxuAi7mSdSP5+cx2DH/mJuA8NsfUJVkiJtfcJoiSNv0UNC2vjomyA==
X-Gm-Gg: AZFdTZdfu/I8OCV+lKAgFN1HzhvuzRDZGhzkqqb5bN5EizNwpTSjkMTsHQ0FqsPxe9p
	1D4AMcoidJ3kBim/vR3zlcJ+QFPa3tAukkbIRwFZ3kSdcB9VucPdoXA/PsyU/FrbI9okGVsrypY
	04lO6iIFk2mqRQQpG9RJKLFF4ggVSBJVyhhQ+8SNrj9VBOqtPDof5juYEpehO6Xk3Ud2mGL96jG
	IxR+u60+ie3h3xfOUJLQxX68lQfrkzXPHdHbWpMgSYISL37/jlrqfajXanEYwNJiHVzMVVith1p
	p3q5P/KYPGdsfdDFqRQ8DaRZP5vhlGwvZVrUYQQzeB/rbYCDRHyKo4ycmtXQ8kFRISEs1f3wAW1
	8vPmka2nL144rAN98DTg1HvhCjTCDPFoveZl3Lp+UH4MrkgbTBgU9nU9tiapcFK/WKDP8Ggl4Kh
	Nj7zhh+Y0CA2z2ZF0ywQ4TanLmL8Y0sVhXJSmJyHN2024wsYFh6klWG2/+Wolu/tHl1sx9qrOBY
	c1z/PsOcE8Tx6EytDS7NQCaRHisSMDxQL7flSRa1HMD9NNuomTd0h9/tNod2IVYqpN8TX8wXcfd
	VOHMHYohyqf8bc7jCm7Yl1tIpXAYxRyUqrgRV7MaOv2CTTgrJPpe8hZSHQi/H2pXIm1LNJA=
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdcf8b1971mr265832095e9.22.1798373695857;
        Sun, 27 Dec 2026 04:14:55 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm35066770f8f.13.2026.12.27.04.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:14:53 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v3 3/5] meson: retry open(2) on EINTR on macOS
Date: Sun, 27 Dec 2026 13:14:42 +0100
Message-ID: <a9e5cd648101fcb7e5fb8a1890efa23fbc207c30.1798373497.git.gitter.spiros@gmail.com>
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

On macOS, open() can fail with EINTR when the timer of the progress
meter interrupts it, and checkout then fails at random. Git retries in
that case since bbabaad298 (config.mak.uname: enable
OPEN_RETURNS_EINTR for macOS Big Sur, 2021-03-01), but meson never
defines OPEN_RETURNS_EINTR, so Git built with meson on macOS has the
problem again.

Define it on macOS. The retry costs nothing when open() does not fail,
and compat/open.c is already built, so nothing else is needed.

This is not tested on macOS.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meson.build b/meson.build
index f0bc077839..d0457979d0 100644
--- a/meson.build
+++ b/meson.build
@@ -1300,6 +1300,7 @@ if host_machine.system() == 'darwin'
   compat_sources += 'compat/precompose_utf8.c'
   libgit_c_args += '-DPRECOMPOSE_UNICODE'
   libgit_c_args += '-DPROTECT_HFS_DEFAULT'
+  libgit_c_args += '-DOPEN_RETURNS_EINTR'
 endif
 
 # Configure general compatibility wrappers.
-- 
2.53.0

