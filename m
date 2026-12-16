Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428084;
	b=q/REd5mL9HhMB71f0vTXBXWEfcWfA4Zc+ou96YzJ2tSV4hk0nQdNwFaZs8j9ugJTS6pu
	 4akAgiOuSNAmGb/Usf8/WFjtC9bY1pqfUoZBWPcpXhBCfZIb4xKNPTPQWeHNXQIkxKYCg
	 ELaQhpgEqzUqJnzLUz94MI8kOIYmlJc2eiGrq0KAyVK1WIWDgXfeaqTEDiKHhfRLbiRv1
	 M6EzoQwPtT/hu5CregjP5m1bieNtThGQGgdCkEyrIX/QEyJ3eA81q8zvYtpgmGAi+TTeP
	 XXhQZhoWrmSmIODL5/bNfbRczGL8f4Bwu22Y00LpYr0BAUdEhzpXGsO7rI+9xhtfDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428084;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Spampanel-Class;
	bh=o8aZsxATJs5T9ILRi992LlaKUGZtFem9gTRYT0EBqX8=;
	b=0YVi63sPSuq49Zc3KREjIw5JoPkRKyc6ik+FWP8Ee13Q9IxTGokI3q/K6PH9Bkb/yR9O
	 UX4Ln5FVsTftJNKJ0I3GhRlb8GoCvIhPpYWd/jiVbcOu2PnEAX2bzz5n4FNRtigA5Nj/I
	 ImY9dThmXwLtRCz2Y8PlWp1VVo464P2CFp1aHeCUwDWb24MtbDtkOWHECI3sbahxOYvkf
	 nSCQsCBF1lKwjhj1ARN7chz6x7KzrVLTo2742FWxVGJyV9fgWk29lwNrxKVkkCXKzOY3o
	 8CXCtGAb3f8X5LVUkuehDYKqaUHSB5zjL9kebb/ymzRUao/AOfxc0xmz8r3leCfdYYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=xtPgWO8E;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EA7606A322
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 13:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=xtPgWO8E
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jqFJW68SJz18P4
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 13:34:35 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jqFJW4t5BztGS;
	Wed, 16 Dec 2026 13:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1797428075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=o8aZsxATJs5T9ILRi992LlaKUGZtFem9gTRYT0EBqX8=;
	b=xtPgWO8EZwU0l1yTFCd4/h3ixUU4YFXaJu4G6n80vPQ+y846vK8xl5KuPy/OiCXUUA6hf0
	tN69TP05ZrgD2xOfiWAL0ohHnPmSEtBg2YZ38mBzuT+atKy8MslMQsJ/G37LpojqFrIDC7
	ljaNc1gIXNq/Y50UqpavhHjNv7nG8X1VbBRNHYKm2bn3RlHt3k1+9xIfoLqI6LuyC8twjK
	2nick5lTd3eH63tHEbKn0V/02lUUf7LUJGQ9McThBEPpEZkrTTRZULpeYqZT2IKTq0Yvy/
	nzdOB/ngQhXSYAuPT3RDuS0clPGJhF4093BGCVD+nLUvdZDqJvzeiidCAn3j1Q==
X-CM-Envelope: MS4xfLC3JMOfHFMCYIQKTwMi2p9aqI9T4iCp/0luOqIOvq729BagpONBJfx1O00aSaSpkE/8EvNiZcspZjoEpl42WQZvaBUJY3HL5+ZvoMrmEE9bLtodvqFX VOLfsWk3CtTaGv19SSQaXrLc6cYgyNOekJuAw4K+Op2Bh3XzQt5hjIl692cQYKNBMVeLcdK7+3jyXDQPYVuo9LrSezd0vkvdcoQ=
X-Soverin-Id: 01a27f0f-d9f8-7125-8127-353c9eec574c
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 1770A1800127;
	Wed, 16 Dec 2026 14:34:35 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
Date: Wed, 16 Dec 2026 14:34:25 +0100
Subject: [PATCH] mailmap: change primary address for Karthik Nayak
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-mailmap-email-v1-1-d423aec5127c@nayak.im>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avErBNUzEVXiRamU02UiVYE0d2z2
 r1v8f4LEkbCBHVxQcSDEq0+Q5QF2NH4ARm5bJBcaiGFZouheTGB4TuYsk6qSmvFBYf8CRF7Or9
 e0/5Oezeh3d4I3PcDx9xIMnEAAAA=
X-Change-ID: 20261216-mailmap-email-4cd245664010
To: git@vger.kernel.org
Cc: Karthik Nayak <karthik@nayak.im>
X-Spampanel-Class: ham

Switching to my own domain, so map the new email.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 29b4890532..cd3efa4558 100644
--- a/.mailmap
+++ b/.mailmap
@@ -148,6 +148,7 @@ Karl Wiberg <kha@treskal.com> Karl  Hasselström
 Karl Wiberg <kha@treskal.com> <kha@yoghurt.hemma.treskal.com>
 Karsten Blees <karsten.blees@gmail.com> <karsten.blees@dcon.de>
 Karsten Blees <karsten.blees@gmail.com> <blees@dcon.de>
+Karthik Nayak <karthik@nayak.im> <karthik.188@gmail.com>
 Kay Sievers <kay.sievers@vrfy.org> <kay.sievers@suse.de>
 Kay Sievers <kay.sievers@vrfy.org> <kay@mam.(none)>
 Kazuki Saitoh <ksaitoh560@gmail.com> kazuki saitoh <ksaitoh560@gmail.com>

---
base-commit: 2b8f67cf026274450a444a363100d33b45040298
change-id: 20261216-mailmap-email-4cd245664010


Thanks
- Karthik

