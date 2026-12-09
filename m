Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815573;
	b=S8QLAev2cuYKD+L2OIXt2fJN04VkfpFCbQ6jp2zL140jBgzGPwidQ67nsz19RLUsbQTF
	 YIldl5vjg0jCM/j4e4zm/SSRulnV2Kyw6AQeVjxw2FSQIAhjbKUbjNTlVAHWls5tmFb7T
	 ms2irtwUwkjHO5H6up1SHUWmwAeWB/SotbCELNXQ1lWjBay3GSEN+3kHBFxLc1hXiGyJb
	 pFf/i29+gmJk8n0LrlKq/iXf3lGvS+36qRhwsuskEdjohaTFAMMAMuiduDlK0vymMm2Gl
	 K0pp2AMNBa5yIPyWX0FdZGjWKSB6D2frFlep/fi+3Vj08h/+5x5RkxXscQ6MXQVvX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9rMPx733n54dI4yzfFK/8Uw+S1BQkWIWmlxtDR077MI=;
	b=tukNt1ge1BSMhAbONUsuBXutKVyF76S9W3NDw8g2OSuemwnGaMfGLvzal0ZysvyNU8bu
	 SfbwCdU+vaqLRnfGAQdVCopGKtdozd0jhQlzzWOMtIugL+hD9DS6ZgZlpY93WslklDeQq
	 UlGH1A3ZeIoBdDXJzEtdKSFMo2yvN2p8+K7+Rdp6REGyQ8+dAc/cAt0uf1M2IZS1Q2aQh
	 lmLCWodHeeqMKHQ9FboYiVcXwYqm+xn1V6u6UEVlUpK4Gwx7lGuvtw10xUH8e0LunuF+Z
	 XQJTDSSySSReCkdaotiYFP80+1grtQaeqcJGbRL/ItFv0UmJ941vJVxrcfDjWkIjTGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wizS7i0/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2C1606A684
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 11:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2C1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wizS7i0/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so5665695e9.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 03:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815571; x=1797420371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rMPx733n54dI4yzfFK/8Uw+S1BQkWIWmlxtDR077MI=;
        b=wizS7i0/bCRUwBAPSczxC1jO0a1BWpGUs9gMsq5AJNrz3D5bWoFgHBR2u/KCU/CjAx
         fHLhbPZxvg+7Dy9LYoifdqmcHqNV1h9AKq/5yiF7+TXpxkkh2Ea193TwQ1pC8PTkgzAe
         14FfvdgegKjTuGs13wm+uXfK0bxvig7yBL9azYL1nJWdiBIO0jUNQ7WL7etffZSv32DP
         AE36It2RojmKvHsqtHpkpQcSGZ7JAvCFnxBISNF51ylzPkSzRWq2v7HNX0dSStbGp8RD
         FhzsT1PBMgKVsnkBMTw4W1fiEMqa0HqHZ3VvYXawsXtPAJt5PqMlL73bdB9sYA/vhOkc
         AsUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815571; x=1797420371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rMPx733n54dI4yzfFK/8Uw+S1BQkWIWmlxtDR077MI=;
        b=fE20dTXwgYYweJFLC1dy2+lM4Z1lkDn8RIULFeRPa+wjD4dT1kdnx8mYjCdl3itntI
         OZ42C6p73AUB1Zgi4XmPfvYSIDiK/wYChlYGme1sFaMrMoeM5MEONspE0fyt84uKIrsk
         vpiP1Ufw7KoLUnLF84rEmiNmA3T9k7bfqsHb8YHpdNWXjUABOoFDU+oP11IqdJs18fGC
         HvmlweHgCflGWn9XyJIPsU0DZrCHC5HPgxVHlVI3E4dc89jh9rnPh8WFwfLKHR8Nb34H
         GYW8LRWu7SJ8Muf65JKMgyJToM02nrnNqOGh/VbbEPBsPsPyOUmbwfUacyRrLXf+dnJg
         9M5Q==
X-Gm-Message-State: APuU4Z8gSTWNYUmfqaWPY/lYTLaOeFmpQEU5POCsqAHeLfw1L435YWar
	N21VAxFhV+Dgx2iLTNBTTzltX/e+EbrnuqvxW4eQ7VhwD2Of8ECEy/2Tx9jmqw==
X-Gm-Gg: AZFdTZdsWQFmkfV+XpwDWbP7hj0Rp+QPL4b00V8kmyiACIY3o6BndFYHuHdh6CD04eT
	KfdAR3LYg+mcU2vXiugoaMBbv4pfFITJpLQMPyUUlZKWXi0DhfrFHqamPbOVfVP3CjJbspZCNdE
	4O3avnK0nO7p5UgRlsihqTdY2GLr+QR52enNSNkmRRYCH1wM6JScAbqHggmRzOx3fIj+3onrsOY
	gkIBdzPBnV3n67c5f3nE+VAYIOiAcQ+Nn3cFjYBVRfx3Fm/ZvCINXdc70/r/+EXOn3j9VZeYL20
	WTpzs91Ko5LDuWKi61V1S0om/ya3n5oEkbkC+ZtcRkq8NY4nyi7KgwvS+bcxXhlsLc3tEnNoyON
	FUVmHgIFtGzy3q4xH4pHplOawlFJE/HOXb9p0agq/LorrYZpQC3HrwX4rFF1sf2aKRBFUnJA0DA
	T8Jysnc0bZ8PRunQ+24IWbMdIxHRulymeI79g108aO54zLMY3tjLnTbUWjGDD301glnt5YwM5kQ
	yaxzzQI1QYCZZMHXnY+wcRtOex4iji/htQlfm8G/P8bEqEe4h1Mb00NQGk8wWdXUfpbCtMmmOf9
	vr5JGHyRA8FUe4R3OL+PXyi2RZLKwzkhDKDHCksnjFUgE3ZTxw==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bc0ec7006fmr48580385e9.0.1796815570991;
        Wed, 09 Dec 2026 03:26:10 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm5976559f8f.58.2026.12.09.03.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:26:10 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 4/5] meson: add an option to build without threads
Date: Wed,  9 Dec 2026 12:25:53 +0100
Message-ID: <aefb315ae0bb346353b04a829e9f0fcc9dd7e3bc.1796815302.git.gitter.spiros@gmail.com>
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

meson.build looks up threads with "required: false" and has no option
to skip them, so a build always uses threads when they are available.
Passing -DNO_PTHREADS in c_args is not enough, as the threads
dependency is still linked and the tests still see threads as
available. Yet on some platforms Git is built without threads on
purpose, even though they exist. config.mak.uname sets NO_PTHREADS for
older AIX, NonStop and QNX, and configure has --disable-pthreads.

Add a "threads" feature option, "auto" by default, and show the result
in the summary.

With -Dthreads=disabled the build succeeds and defines NO_PTHREADS.
t0052 (simple-ipc) and t7527 (fsmonitor) are then skipped, since an
earlier commit made simple-ipc depend on threads.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 meson.build       | 3 ++-
 meson_options.txt | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/meson.build b/meson.build
index d0457979d0..678efac5c2 100644
--- a/meson.build
+++ b/meson.build
@@ -1005,7 +1005,7 @@ if zlib_backend in ['auto', 'zlib']
   libgit_dependencies += zlib
 endif
 
-threads = dependency('threads', required: false)
+threads = dependency('threads', required: get_option('threads'))
 if threads.found()
   libgit_dependencies += threads
   build_options_config.set('NO_PTHREADS', '')
@@ -2389,6 +2389,7 @@ summary({
   'perl': perl_features_enabled,
   'python': target_python.found(),
   'rust': rust_option.allowed(),
+  'threads': threads,
 }, section: 'Auto-detected features', bool_yn: true)
 
 summary({
diff --git a/meson_options.txt b/meson_options.txt
index 5fecb97daf..7ebf2e40e1 100644
--- a/meson_options.txt
+++ b/meson_options.txt
@@ -63,6 +63,8 @@ option('python', type: 'feature', value: 'auto',
   description: 'Build tools written in Python.')
 option('regex', type: 'feature', value: 'auto',
   description: 'Use the system-provided regex library instead of the bundled one.')
+option('threads', type: 'feature', value: 'auto',
+  description: 'Use threads to parallelize some operations and to support the fsmonitor daemon.')
 
 # Backends.
 option('csprng_backend', type: 'combo', value: 'auto', choices: ['auto', 'arc4random', 'arc4random_bsd', 'getrandom', 'getentropy', 'rtlgenrandom', 'openssl', 'urandom'],
-- 
2.53.0

