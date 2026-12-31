Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679987;
	b=cOEjhmK3RO9FU2VNf8FpMCGrid6AZscqoqlyPMZm5bWKdSJy7T8MSJ0W53sNAgtHJqZe
	 yUmcBxvtsfL+wQK8y9cj9OUyAVi6rWE/gKv83CO9gNTVnc7P4nhHJTGlpi1GxReWPFcYb
	 po9pvHTAg6fYbY9Ao8rh37Ee85BpaAfHgAKG1Nym17uWjdrakxJsRfN9a76DrefVQFcQY
	 UVZoLT/oy2Ez6sn5zJXUprhGGtAuQxjf/RtgUmnIi1OQbR6JWCQNl2GewEZT9P5uZScDJ
	 o8frO+iuxXY9gWsppp5AcKXi/zCfofR/jUCgsVnmUTHzKXf9SHST+y3h6RSkW3urWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679987;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XejW02LMTmNwX3ZNsvZcHzioTah+OQtqkhUgIot4Yro=;
	b=qdQ8wtco/AgL1aef2ZaJdiQ6bSX1tGs0VaF3HC2EtdUo3xNar0ujTnrQZWm6GWsyNLHG
	 5oBZDx3ViSkwJpf/UUudnUV513zp1THdexUJh4siW4cKjne78YQCKy/jD9QuzBW9XNFAv
	 EsfTtoVj21vs9Rdks3+yEDE6pT4X2deC22fTjNuFPOfoaqh6qVKiyHrMJBEG0gxwzvrtG
	 6L0yqTgldC6l1hMRMGEB/TOBWG7HqSvATN7Rz9ZddWMg8eVg+1Ug3LKXbrYZl4fu6zG2Q
	 vJD+driIthlb161AT9PnKYzM61ndtXEZAiObgtG2qvpCJ3uLaWE1tpxmbpFt6Rz2gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fZk+DwhT;
	arc=none smtp.remote-ip=95.215.58.232
Received: from out-232.mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F495606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 01:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F495606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fZk+DwhT
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=h3og0xDoRB6hCdUARDXvRYRNboRTuCjIf/AC36BKQkw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798679985; v=1; x=1799284785;
 b=fZk+DwhTvoTqCP5EspMqwbLRiyXUy6zbRvZcOg+nmHNV8Teg3r3vz0CtgcAyJ63a5Uma+uiX
 uYHBBuA/p0z5iop5+mfFYGnXE95R6BfXbIq1v5DUbnPolaufC4VKXiHvOaYH4YIqvZdZkfPcZU6
 iZ6pOwlkX2/7A9IFKMPmiFkc=
X-Envelope-To: git@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c8dc67c8b68e1e5;
	Thu, 31 Dec 2026 01:19:44 +0000
X-Mizu-Trace-ID: 2c8dc67c8b68e1e5
X-Migadu-Flow: FLOW_OUT
From: Daniel Pereira <daniel.pereira@linux.dev>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	worldhello.net@gmail.com,
	Daniel Pereira <daniel.pereira@linux.dev>
Subject: [PATCH] mailmap: change primary address for Daniel Pereira
Date: Wed, 30 Dec 2026 22:19:34 -0300
Message-ID: <20261231011934.371539-1-daniel.pereira@linux.dev>
X-Mailer: git-send-email 2.56.1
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

I now use my linux.dev address for my open source work. Map my old
address, used in the pt_BR translation commits, to the new one.

Signed-off-by: Daniel Pereira <daniel.pereira@linux.dev>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index cd3efa4558..76465c2bbe 100644
--- a/.mailmap
+++ b/.mailmap
@@ -51,6 +51,7 @@ Dana L. How <danahow@gmail.com> <how@deathvalley.cswitch.com>
 Dana L. How <danahow@gmail.com> Dana How
 Daniel Barkalow <barkalow@iabervon.org>
 Daniel Knittl-Frank <knittl89@googlemail.com> knittl
+Daniel Pereira <daniel.pereira@linux.dev> <danielmaraboo@gmail.com>
 Daniel Trstenjak <daniel.trstenjak@gmail.com> <daniel.trstenjak@online.de>
 Daniel Trstenjak <daniel.trstenjak@gmail.com> <trsten@science-computing.de>
 David Brown <git@davidb.org> <davidb@quicinc.com>

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.56.1

