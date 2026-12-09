Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810377;
	b=xsO5OuK06royL15V4PLOcz8N4zFguUOuKK553B5sKgg0+8nWAsp8TXzLWm5cTe5AbThh
	 valblbZFCJHArdr6j/1ojBzd6tYoAqHiw4mF3ogn2/7h5DASU17EGdoJ+zyw9vsFf904m
	 2u4Pdz3Gh4PtJb5UPv5zyKi+7FQ5ZozUqmcpUOl9jX6DnDH0tPOAQXcmTOyCXJ6JDoqb3
	 qqIq4Hu+c9oLZcdGJ7DwIUr77FwSRa7PFNfk+XSItlpe64efAh0Jt3AupplaGt+ldkw8w
	 BrHmHWS1OKLlZGuG+2hZc3y55suZk0I8S/bRB74wPVj6GvWm0jna9WhSi9yDdFccPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810377;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=KU3r6Y76ihRkx2eDqh0n0mi8y4+ARv9S/WHOZ+e7sEU=;
	b=QctXvI6KAZe6Y1LvZSDo8/JmjbnKeJZdBjCV7qQIN66MLkEnUY4uhQxupFAdINdUqkck
	 vVZsQlJSrgMNAgxHnke4hNgBjrhanAh6OYZN5K5yj5dOjSUYs4SEi+N8Ctx27tdrWyf0J
	 VZRuSeu7XV2ZdlXt2qbyCkSoYYjmZmslV3rYTNTRJQqFbBPsCXtE9CaLA74TMPkh8p2zq
	 /GZ/9dhbH1QMCYLWfjVkuMrpR6/uPtRM5MMTIDEjDqNXiiok1/LFbKH3Mc4doUv+6U/W/
	 YIe3CiqBLmPMi/CqVGiMIPgrdbFzlLbCpC41WBU48G3RuV9Y9oejhoobWuKyGEoO1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="q9Kn/IR9";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yFpInkun;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F56606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F56606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=q9Kn/IR9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yFpInkun
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 710CB7A02B7
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:59:36 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 09 Dec 2026 04:59:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796810376; x=1796896776; bh=KU3r6Y76ih
	Rkx2eDqh0n0mi8y4+ARv9S/WHOZ+e7sEU=; b=q9Kn/IR9EtdxTIc5dABzcWnxs4
	FakToci4bTRCFeyO2759UY5lW3jfbxSkaCHlA6c5QuEMjPxU0w4UsRAyv3aEw0Zl
	H5T2nwjzVchKN7ydIpttdtwGE4lpUkKIqljXCNvLedKKjf+Clny2/4S8IwK3U7cg
	RD9R+LMrEOaTOn8Gsr70TklFlwVKjloyzTuJ+Wcd84hZ+dPeJB/DIOeddlkxq8uX
	4RSpCC8ZVdpYjEdIgVqqjECJz6T4S9uFQJfkeXVRts5Go0+Ov948Ql68DqsfMF/L
	IkSHtdpJYFtNXYxuinj0M7eRiY5bNiyD00Py5k05PWSLFaDya5bUXJDJm2CA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796810376; x=1796896776; bh=KU3r6Y76ihRkx2eDqh0n0mi8y4+A
	Rv9S/WHOZ+e7sEU=; b=yFpInkun+DSyre7hmztezad/DawyAlN67D1SYr4lk/4k
	n6ktpryX8yklq7AAG6ire1CgUtJzxos51CjCy8iU8jd5QcY4PUA8wi9ulJwNwmfD
	x8jWUP2nIXvrPh1xB6F/8zQgyXPFAmpF1Zgbn1kDXHU92uxxZHGFk2+qOohOcLL0
	ucMWVQnb+UAaZdJa3CoGxMfdqPDHYg8/PsZL3QJma6OsHlEhcYQUSsCEi7bgmKS+
	kBqsEYNi7gDLmOqpzBr15MQEgrfCPdghSryqGiQRRnmiGL+3Xg3rDwf80fSS/Hdb
	ja9Y7fv7rthH7nDaO39HlVzIXSeziFTbn/xGiBIqpw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796810376; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:q9PtfO1BxN/5kbO+HW1OkVV3S5cSfC8sCTN4O2GCIZChrdn
	/+tmcWqyQ4iUrRzH0voEM0a/k6xCNdR43Az0wkktCkDt01mW7r3oxISX4AXTw4Gt
	W65A8yoNXv4qdO0bo8blPMiIFTbgW4PJA098FeOYNejx0T0EpgZjRMXzkqe68Bj8
	WIuLD3rHyzEhYw4h+RZ/OCp3r5emB+06WdqxoevrKrWU3OZASO3m3orBILRi0Kn9
	qw1UJY39c9TdkkNnJXA7sbMDwE8eAqYuHYAVKlQVybZ0OdcUXypvnuLTpLgzWxP1
	/LlIlKNycQ+iiiuOTFw3dk48pAfHLqq+fa0nMow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Z22NLqvEVPmsE1PQ81cpa6cIlBQ9hq5JVE+kUElKjVs=:gHT9LySoG0Znuzwyq5W3yiUtFsSUCLlPI426szH97bo=;
X-ME-Sender: <xms:iCYZa7dYEj-oIWgsFQBrfu9zmu_5978Y3nFwKdrrT3w4oHUaBSSsOg>
    <xme:iCYZa4JE2HeyFA1C9_Z-ZHlqNjJG8ShEXDyhu7MqQapnMCDuhwrQ-mqhh6yYZ7DnV
    2VvToY5h2HsNARgG5e6LvkjkEaQfsc3Y3XBGKbSBP4Wki-PXzgafQ>
X-ME-Received: <xmr:iCYZa6JinLQ3XPgjfUN18sEZW-BnqkSzl3Bk--SEBGh2NqOwzq5V2FW86njEAEsUpreHfw>
X-ME-Proxy-Cause: dmFkZTE4+VMT9lUSEtYbWSf+lamGmjdVUjMVHGPhMAyCrDgorMGlrHjkE7Z0oUwabpjH2F
    c+ALnCE/pvVe8VNy6KE43UYwT4Nt9DtN1W7ntzgGefx9tu6CoMaBuDPND3kBU92TiPNXZO
    xR5Odyvvg+jdllNG4WGKwwfj3beHjNTTgTQiiweijAKB6xVrtcp0dJdloMYr/eK1Js2te9
    i2kJ436pca+VKbS0Ja64Mutjxf9biY8rTQct2PEgaMGYc+CuYw9N1mgy/BczNSVDiaBQUb
    5PWtAZwwnYpMSAsuhmfT9i0KGHSoayWwpExeL6O7NBZxPHWFHbFqCrnD7xfEiiXKse7IaH
    0nO6fSp4OexfTFAB/i+OeDFzDaKpCGPNh/6hVxOIgkdkSl5LUMwdGVdnY0sYzEz0672E3T
    Dqu/h07XYSTV+PwXj3AS4wDxAnXgKcXiXa6YlOzOr8KNQVJQeo2euq8Pc5WRub+k1k2B73
    crtd2CMKkxlPGocNe8viBVlFT1TwF/5Qoo5UbZMbiskk+0PwelMRtl5No0WP0wIcPXLqoZ
    kSxdS5zF9/X6/JP4GtnOjja3OVJBoIZCagOKN2AX9Jm/g5ic018uzzWGg5teD2vkCj5nGv
    eUNLZufUIrbNJ5aPPC2fbf23C7l7tdrddv82tsF74aP7Fb3xEfj0FqulsBDQ
X-ME-Proxy: <xmx:iCYZayEMATmoqLjv0PB6cqrT8bafNyVmnt1hu5dv_p9au7tCtn2VJA>
    <xmx:iCYZa3nF6KNTYQC52EMtQcxKNh_EqEi5Tq7VAYqcTTXkNZkLTGPoxg>
    <xmx:iCYZa3K3vaY3yiSuQiDxy7h-NJI2XG4I6zC16F9Uyv5N3b4i4a0o9A>
    <xmx:iCYZawaRrnnDDJa4adVQyB-n8dN9OqJo3Ic-sROaEjurXmVto3I82w>
    <xmx:iCYZa9OlRLwrnsHd3v8OlmLiSq0KP7ck8e3Ookneyyn2RYfXop7TTmM2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Wed, 9 Dec 2026 04:59:35 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f28f6868 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Wed, 9 Dec 2026 09:59:34 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 0/2] fetch-pack: honor fsck config with partial
 fetches/packfile URIs
Date: Wed, 09 Dec 2026 10:59:29 +0100
Message-Id: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDtgQlXsVUoXOk7MKCQhY0tBv
 Lux3b1v8f4dlLOwwqPaIfNHVGIoMLcKyA9hZpSpGGxtW2PrHtOq6Hgjj2mgFX0MMaPTMk1rus7
 eG0djD+WfMjv5/trP19/6Hhem7QrCcZxGAoRnfQAAAA==
X-Change-ID: 20261209-pks-fetch-pack-honor-fsck-16177245fcb9
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

Hi,

when performing a partial fetch or a fetch that involves packfile URIs
we don't honor "fetch.fsck.*". This small patch series fixes that.

Thanks!

Patrick

---
Patrick Steinhardt (2):
      fetch-pack: respect fsck config when checking only objects
      fetch-pack: respect fsck config for deferred checks with packfile URIs

 fetch-pack.c                    | 24 +++++++++++++++++++++---
 t/t5504-fetch-receive-strict.sh | 21 +++++++++++++++++++++
 t/t5702-protocol-v2.sh          | 32 ++++++++++++++++++++++++++++++++
 3 files changed, 74 insertions(+), 3 deletions(-)


---
base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
change-id: 20261209-pks-fetch-pack-honor-fsck-16177245fcb9

