Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971430;
	b=5r9TorDGBTayGpd6l8cxTaYdK5Pmzu0MvW9DwEjjMSTwJpNB93r4pNTtOD4oREn4ziUm
	 ItXIwJiWwxEflSs/Inbid7jWXu9Dq75/s8+Gl3/gFaSEi0znpWySvYGDNBRzpm/xcxgFC
	 HFxZ9YvxsgMllk/NaLxQeot4P3tB+D+Yg683PcobRKAvwCelJsjAGsoZqqe8H7KlV40jN
	 wU9aK0pqZHF5TP3F2F/M73+fRXb9a/mOOjAJ/oyp+VVqwW+hg2AWdEZn2AZT5JM1Yvrl4
	 M7rBvuzKPCZRkiv+vVpCUGRJPTKd3ceV2omWgYoZKYfgUE1uD1Ykp6ghVP1LtvPRq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
	b=AL9PmwLtIcdtH8hpRePYyX+UXyIE3N1DDBlZvXXLmPfrQORG0M8/v2c46WxztSqhAXyw
	 AUYKUOktG02AasIyKoS33hhk2L5LQrp05qmUm+E2xVZ+FfI4fWXeKfKGnSzWpgZCubBIL
	 8z0xUYs4r8sCe6uK2WbVt3CPrmBfU+ks+4vuR03zV+tc/x6OGm6bhHjhneLX5iDdw7vTF
	 9dLNs8UFQ2ub4pkWM7UOeeOi1QUr7XAenB2ztVyOfiUmv01zUUckbEMBC7NKz7MxCf2sJ
	 qy/KnwWTPiqA1Fh27efHqunUVTu4fD5timlL/Z2QFbZk8OhQzIpY6LFtsCSoZI9cA8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sO8Et4s+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADA3606A331
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADA3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sO8Et4s+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so4656095e9.2
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971428; x=1797576228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
        b=sO8Et4s+eLlLqw+p5ej+T18wx3TZNcDq9rpHtD3eMPegWReAhq9iV9fvJQY5bd56jh
         Aql5Ys/kxo/jF6IErwyKlAV8qTGYgZvZ0VtzN61HQ5Rv3MKDXmeZVO7LR6QZjq+IPfVP
         gkZPRuHVDVrGIvRN0RNZbPkBpXkSgP6QIVcS0cRRAXcJY3A/wLLtM4tXTK+S6Z8dZwhQ
         IMEOSU5a6KO6g2jMKnRyFbHX/Xt2yrsz++WlZr+9jz0FFd2YdAP/j+FM1EpeKCNbSRgD
         gdE0WZyiWxdBdfZ1mGiphV9Rxi2QydBPrLBNKXnsXuej5E41T5Qt9B2yDNfV1lQxbblh
         bPTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971428; x=1797576228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4IzJT05URCkUZXD6oN1mfsRAAS3rZ/IUF4KNOwm5SI=;
        b=1+pNQbBq+Gsir2+J8RtGd9pW9prQxbLyrSi6ZTcCTuUEPpxhffJeIVR/QJlw4zTKzh
         Q5B0ODLZ2NMinx3V++0gG5HOEDDSCJb+bOHiALx6Uk/iI+aSi/TRaJbzI2ZFM4TlJaDG
         AwnoVmDs21kh7ovbNlskGDin3B8sGuU2boIvdDGovp7R2LTA5ywd26MfldUMtUEQxna+
         liE9XzT3yL/mw9R7/JjpsrN/I/VaYbb3hDIoP44BLd0hh0MnjracxYCNyQRbtBb424B/
         yALevJVCYBn4x7+z6nkAdq7E5ADjpZR04MGZD0vr2byFXSHOvJcB7MyDle+UiN8+7wAE
         H4ug==
X-Gm-Message-State: APuU4Z8PhS5P/rzuy2QsRV9KNzZ4efA6zGYvrZg8SElkBEjnhkKS2k3W
	MCn8p3jZjEMCu9Njab25RDbV73OfKIwvJyODzFC6FNkfIKbdDFxaDMQO/aARoQ==
X-Gm-Gg: AZFdTZd5cPZ6yCXYQ9NhBkvlN5fjIfrLqYzLNFhaXs1zp6aUXEQmUrqKYM1UWIlq48Z
	f+x0AeKNjoEbgFmF8TC9LYG7HZ9Sn1zygQ1TcIaJYoWJ2CDijydbG0YU/TKZC793vFcIrnqnQTp
	LshWy2w1IzivjrPChnplKwT8j0oo0UPUPDoADaRB+43sQcz501OSXJzMGvwuyUx7VN56kl6NWdB
	UlDrj341lVuyKv/cjFA6bwBsiB/veEYraYwgiJn5DIbW6oRWB3W5lqFnFKHVmllMod4nc2lU+PO
	1hen8bam/DxS1TjTqEM0uAbWk9htFt493cqJByjG0YXFQNFfgeoTaPtAwVybCbYFNUthfE2x1IB
	3+7oW/CxkqUfepNAZ29uqpYwq2fntluT4945ahnyDqwCh69lUn/8ewPg9xjYAQYin/4MvI2tuSu
	C5ThVB454FqofJp6tujhPg86yTUlpuuN+eMfX4rA9I6SY09POscg5jNRrRRag+QdtRikca+j937
	VJZkbOLEcKqn8YOmDGGtLT+ejDG6Dj9nKk366e+S7EpJ+OVmjZUyK2rZGt1PR4jeQ7Z9tCHb3Mq
	QUE6AID+i37WxQvCx+vxHhNqEcIVrKz8qO7OwOgn/iZq/C/I+w==
X-Received: by 2002:a05:600c:6995:b0:4bc:268c:ba9b with SMTP id 5b1f17b1804b1-4bc27a46af9mr27530095e9.30.1796971427974;
        Thu, 10 Dec 2026 22:43:47 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm22574595e9.9.2026.12.10.22.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:43:47 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 3/4] meson: retry open(2) on EINTR on macOS
Date: Fri, 11 Dec 2026 07:43:37 +0100
Message-ID: <956c565589799f82c06fe71d4b1be036e54dcac0.1796971361.git.gitter.spiros@gmail.com>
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

