Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974513;
	b=BX8MgvZo48escjEmgZX96qOMFa8/uXzIp2yf8wvBXlqPxI8qIMsc6SR9/OQZnjZMJaKa
	 H4tEj4x3vtJLfaPqw5nM4RNvOdd3CUCIBsbDtThGwTqBVtTIdx4k1KmpD8ezypMQdzTdE
	 rj6SlcC3wRQYdoxMRp6Yef4EkPMAVsYIjTsnP/mmaBF3NXXuhydI4Lp3i5crVTUYaM1Ep
	 2qRkaI7hz3960cuUU135eV7XKC9yX6jYPuiD1qqyHicJ3ZyxqN6Kt08YolVHZqXezOpc5
	 Abxz2R6jBaVH7oZuVN5MxaHgNQL6P7Njmhdiaby5lYWD9QCCD8Kx3ydTHhNWngiWbAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=lbteZmIleHd6IB3HnIVT/B0Ww+z5F0pYgzyhQ6pgO+4=;
	b=PcZph6gY381gGqcKdynox/ErI3k6tHVKZ+lvF00QzEZTyS9xwD3pbckQuq+n7DzSG9PH
	 C5ROTrNr7emLziLDM0LWs0iKbfP5wVEn2mcwq4oljnoQhg80tY6Qs6l1KyeJjbqpKCa/f
	 x15WjKnsiEN1L1Qj02ZMlfNzsSmhIK3m7ZPMBxNSFwEvX9MkA5nPMJdXKujhQ8BpirU04
	 P19Gwf3dPAXqVnvjQvX5XNSU60n6oJXqaV7ra0yLB2MNdfmTYeTOuJchetrQoUkA8mHhj
	 JYnzIkOcum1XyfjueYJUDNa/8gQK2MdkaLPn1v1Vg2R6s8Y5y4YzJMcTNG2QOiJpF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOJHlsxv;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9380E606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 17:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9380E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOJHlsxv
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-572a102ae27so2531788b6e.3
        for <git@vger.kernel.org>; Sun, 29 Nov 2026 09:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795974511; x=1796579311; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbteZmIleHd6IB3HnIVT/B0Ww+z5F0pYgzyhQ6pgO+4=;
        b=nOJHlsxv4gs0c8doutDu3dkCFHXU99sIbfZa0QkwgIV5dd6jMp/SLImtEL0q1RR2Mu
         weqURd8mgQrqTLJauGURqKu6xgDabpb19TcFqQ6zXzSKH5RpH728gsmJ+NzIdbmTwMDB
         NiwsihMxb56QjQWqrfrrN4bUrEy7CULACn4AycMFxeXb+WTmz8mEFUgroB+DrBMtb6ib
         8OooR1GlJjPkHPTzEDFo34dptHj8ssGCbHBRAF6E/UsVz/XQte8ViykhbzToIClnUN65
         7lCQENNtpdCJDwfdv9OWbEp0aQwDkAyP4xeDtrVrdDyREmynVnCl3K/izIHmy6rT30ry
         LSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974511; x=1796579311;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lbteZmIleHd6IB3HnIVT/B0Ww+z5F0pYgzyhQ6pgO+4=;
        b=JjFxp11rKxitCpf5nQ89sFgI3JK5LbLj27tGhY0nA3sH2mKaeXoBx/1pphr7o3PP+u
         Xty5+mAgC/9S1W5arHCPIEoXfg1OgN9pnPqPNp96c0ylkhs/uVBMnlAZZnfFFLb5h3Hj
         HdUyZWPl2b6igtk4kO7V8BZUzh3WSwOVJqg01VQvhnygSy6d8M5pGc6MOAAcr9q4n9IT
         EO2MJQT1O6NPR6SoFX3VtEe2RT3MV0UqqVmN3hUPWAToOAkFrdJquCDiE6FC/MkfbHs/
         /nA8LDxYCzSWKqNKq04TNuXOfWJy8vepIPNlpHK1u9eyonPsS5HajSPMDsstYI5xJM/I
         PGBw==
X-Gm-Message-State: APuU4Z/1HcBVJgDHCtWa1rFDUlVFea03UyfSkzQ0hWUdMJLfg+laMczb
	5hP9r+7a+jr+mfbZI6dznWckBSnPv8UZi7ux1+W/9lHVuZHNcK2ZUFjCxKi7yyUU
X-Gm-Gg: AZFdTZf49s6Cnv2pRD2ifm/xB4vzGL1O3gVYX7135pqFkH1mx28vWfrDaozOEOGcwnI
	Enfoo+ju7ZLbySO3uZ7Mq2dPMNa6Jpv6t5x5K7yK6Hn+ihFtJJI8XK3DwlUFlPeAM/x0zJ9upQG
	Sz/AomlYVvL9ST+eG706aG3XLidlY58QFCWYDiQf5UrJYI1GslAH6AXV5/yhjYaCkhXz0dqDZv7
	7BV/ZBL+KXkNQ3usRzT6Dv4q7Ct0cnPpY7v8spxhhx88OvZkSG7UfW4TXRrcgjaOWmnbQp2qVfO
	T/P3PJse3Fno7UQXZA5Gvg0XxovDFqnVOlwzw0Np3jp876nxRZGEX3cmeWbFA9vhW9A6VY0tA9A
	yPNp7MOQFIJlqTftPZqfHTOOukv4vb+WqKthq0kuLaWzUtiRvECEvUCA3m4X7J1ZN8hVSXqnJla
	uqpIqCfCR58ZunImwzGzhYAF72XykgtBWN0U0eTKdX3HIbIbukHksyQ9sxgE1jxQJi8aQ5R0xRf
	kl58ncXGq2O0cZPLvIfPua9i72/J0+WNXzmuKCC9nNOkK+g2vbSKrTAZHPVI3itjmD7X0ZXokfT
	nvTfuxRy6iqe9zUowEsekoLlKRTsDKSiXA==
X-Received: by 2002:a05:6808:1306:b0:573:c73e:6102 with SMTP id 5614622812f47-57a0bb538damr32174253b6e.49.1795974511418;
        Sun, 29 Nov 2026 09:48:31 -0800 (PST)
Received: from [127.0.0.1] ([172.171.15.17])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bcf0794755sm26075852fac.10.2026.11.29.09.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:48:30 -0800 (PST)
Message-Id: <pull.2335.git.1795974509492.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 29 Nov 2026 17:48:29 +0000
Subject: [PATCH] ci: use sudo when replacing dirname
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Ubuntu 26.04 already provides /usr/bin/dirname. The dependency
installer replaces it with gnudirname to work around a bug in
uutils, but needs elevated privileges to replace the existing file.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
    ci: use sudo when replacing dirname

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2335%2Fkairosci%2Fattilio%2Fci-dirname-fix-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2335/kairosci/attilio/ci-dirname-fix-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2335

 ci/install-dependencies.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/install-dependencies.sh b/ci/install-dependencies.sh
index 10c3530d1a..fc506c436d 100755
--- a/ci/install-dependencies.sh
+++ b/ci/install-dependencies.sh
@@ -84,7 +84,7 @@ ubuntu-*|i386/ubuntu-*|debian-*)
 	# See <https://github.com/uutils/coreutils/issues/10508>.
 	if test -x /usr/bin/gnudirname
 	then
-		ln -sfT /usr/bin/gnudirname /usr/bin/dirname
+		sudo ln -sfT /usr/bin/gnudirname /usr/bin/dirname
 	fi
 
 	case "$distro" in

base-commit: 1630431f326e15fcde608827b5ff38422528eb59
-- 
gitgitgadget
