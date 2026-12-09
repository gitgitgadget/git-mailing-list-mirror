Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815571;
	b=23iUB6cEDc5URXvo7Z0KIpPq85W3zRmiTYcbgAYR0MdgXHI4TS6bpV+fSGuNMNMmsGC8
	 TM2DYnSzI6FZ9BdHTtR5olLcj9Qa/noP9CfbmXklTWZM7kCBFjbgZJkIP/EyhmHoQkdwQ
	 lr6Mf7wWja7NtjFnkIGDNJUApHZasLhM1O4zduSGVF7Wu26tqAiY075VMtWwfYFCqYtGm
	 0V1XzkF/o+jbAVsoBLkDV2jGgdGtR9j705XGS8/hwBXKNwoUD7BYtpkDZVKQJy/Z0jbCt
	 abEJAHeqojklB1XQkrwpkGc+5x0CB47ovx4omBDjwIG+98pFYGifBCFCl1THHqqQeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
	b=z7KJBH2kdrWSmCNYUQ7t8kWd05GKiylsuubaYnfKKBXuL7cipKG7WoRwzZErWJa2xfBh
	 3bbj04h31GTLLmYrW+ZAH1inLHemuHQ2qRZVKFT2FhrLZGOTI4Q5Ma4yEz6z72mg8T7mu
	 Vz1s7mahm0bW6APblOTAqGgAnImytlkrPpDkJkLSQPPvsyHQe8ZhVfvG+7yKHEx6skxXa
	 61p8hDr67JCpfdPByv7wI2Dgocj9RgmuIG9FVuE/QIAa9/q3DwSXJ2s0u37qhziWU0p2y
	 7XOPIGIWBa9zoSc48Nu3UbNl2gxlxleX9RVCGV6bzOGJzlr7q30WzKcb7roY0lMMvWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjsMA0n6;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9732606A33E
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 11:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9732606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjsMA0n6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so688182f8f.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 03:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815569; x=1797420369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
        b=wjsMA0n6wwF730Pfj6Im9/utOvTNhhT17/n0UReIWqnhyN4nHVDuVeGmU0Eb0qbraM
         DW4ZNFR8VR8cEQ44oHAtA+UWUZtbNzkiUTLX+xwmo6AgvaeiqeHOWGmHA9vXlqw1oaBE
         QYhS9s6IvYISIzLSTZsd2SXVbME9AAlm6UA9+QKjAelZiT72BCVMUMxqguPlZpKjRrRd
         cEMkusfhk/e2yGUMDn7oJQxF0BvF8oJf2kdPa9fLnbbywmQ26UBlQHby2RXGt7KEESWd
         7oa9/cXurTesumJbiVT3nTwlV+jhTFjEJlr+GNicLc0lw0CCbGBu+EGxV2EUUnc1Jz/K
         lfnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815569; x=1797420369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
        b=amJ0Q88B0uBd7OaQnrP+VH+mBEuIdLL0SRcVuGjrintMfaUgeF62319wtahycELG8g
         +OZ3cuprtqQpx21B2fM2+7S0tjG+F4oCnE2XER/BjLujt2CXGz8qEuB1efOojzcg5ioJ
         wSwOFwIoAnzZePEqkE/yt7r2692pEKDtMgEt/WKn1q2qEDdSrSm21VKoTca41pqCQuUR
         q9GnFhXhBnQr1xqHScuKB9h6JXefwBOzTggJWoLXTwEB4YtC8MPrIKxSRvBCt4wUQi+m
         OXBTI7RAkhaUKAYGnzgHsnUGQwXwKsWvj8fn8td6IoO2CWFHb8s+1uwSBwJuNwCQqTRf
         V5iw==
X-Gm-Message-State: AB4q+uGrEhlVhr1ztYquEy6XjhRAn6aXghiTDsCu7XsKqjB5poi7ULml
	KvVAa8zTyNpP2EnfmiCLQ6Kfr9lqjh/bOq3Lk3MQnu4iVY4uqfhQAzU4GTmrdw==
X-Gm-Gg: AZFdTZd+PhAiEZm31yA7WcxBClsMuedq0JS6VntM48381MO7Mud7NIh2bsyYW1uLiCy
	2ZWR0Y6HRdvd1RwySG41PcqpqJNbraIaSXc5rdz/zfIlH8evu4HfSqrU4/KyQFocH6fFmvDJRjD
	KNjA3sYW1+Mx2c3arah42kc/V23c7stjFfLDCtIyWd7o44zmFSMWvLndR/U0bdw/bRc2FIKCy+7
	G35BtMeguMdc5o0Jh6tcJsivJvP0xi2qnsdTbqvwcZKjVUNjCDatjpXtac8p2rj6QT6KY7AIUQl
	hhsW36Mgey5cLVjibJvcv4pnDVKFHUzyUKSg5Z4zTFOfnSo9TQIdNKJ8HScaeE7F/IWhpJRex8q
	rscXCbeeBdc33aYpVsGNaTBqzQkQXiEIZogik4e326zD0YHKBLDj/GypkGwQ3dohHKucMVAHtX2
	2rJrrPYwNU5GXjrbhhjh3u0FuavxqDBhD5YnXNpgFkeRxbqM31AYBc71/+sgPVFh21BD7ijBi+q
	e202MBHVLZBkmBiwdu+idOjUank7szlCJfNDg0SEHSqaE6GcYi+X/5W41qVO7PP/AmPweRBland
	yUhHe0XLqA7Gkxy7k6bu4017USobJ0z/VHusXwOkOfM4AZVDKg==
X-Received: by 2002:a05:6000:1848:b0:48f:d7cd:a5ac with SMTP id ffacd0b85a97d-4e03b2afd2amr5467427f8f.0.1796815569140;
        Wed, 09 Dec 2026 03:26:09 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm5976559f8f.58.2026.12.09.03.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:26:08 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 3/5] meson: retry open(2) on EINTR on macOS
Date: Wed,  9 Dec 2026 12:25:52 +0100
Message-ID: <0f5e77d8d47d300a21214cbd672a2188f52e5b3f.1796815302.git.gitter.spiros@gmail.com>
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

