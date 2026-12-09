Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808428;
	b=mU4LDkFcjIeU7pFc+Q5TCHWe7DOttwXtlISSZYMBoQk/B2kP3xQQa0m1ZyyWgo4d5LYw
	 g6HRH59y/iFuWNG1iM5JXugBvn1O/reKo5e6rEJcKmqztDzXtLkoUedHGU3CI38tfVSlk
	 JeFPsVUBxXyNafZFs8IS9l+WO2kialdOJkksoZKouBDo2pmIARmGKv+QBvAD+OzJ+F3+e
	 uPFIzV+QJoDG0VLKUs3RGOGHVEbDNpumZK2mGD58aAKdOCNLDYWGJWhJmpc2olvihgCbP
	 /rVSeIfaIWD1Oc8U9fcNABpbkFSYfdyVBcpdw5p0Hp92AqfbHRWeycBiCBQj0h2bFEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808428;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=FvWL/Pzuea2uUqIhAUbr4NhRKs4Duyi4EfXJKVNmKV0=;
	b=u4zHpiMiKShsew7BcPHDykWoZXrMbyZDb8H++cf425IhwrJrqg2KaWxUSFxUR85zR0di
	 apM7hgj13OSsh4Yy0xpULwUARFsR77hIxX0uyAJ5IKNPayBzzbou0OI1eTJkGtefoEv2y
	 X6AWqmx83Pcyyp8k89jtfNKnvJ1i066F/KyR3d0KgqecQqyxSfVVqZrwTIdracZoEbgaJ
	 TNYij+DpyYc+JdjAPWOM3ctnVPKF+6xlvKq0/iU5tL3tFzk0FwJzSdQH4OZDOWXuzOiqQ
	 F7z727QTe/CSdcPAxLqgYEjZ0ZKSm2pYsA2lxzfp5JRywrlKQ0/hQdZTxHcV624tF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.16
Received: from bsmtp2.bon.at (bsmtp2.bon.at [213.33.87.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAE3606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.101] (unknown [93.83.142.38])
	by bsmtp2.bon.at (Postfix) with ESMTPSA id 4jkr831VjfzRnlh;
	Wed,  9 Dec 2026 10:26:58 +0100 (CET)
Message-ID: <e1aedaae-17c4-449d-adbb-504945aeb458@kdbg.org>
Date: Wed, 9 Dec 2026 10:26:58 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Johannes Sixt <j6t@kdbg.org>
Subject: [GIT PULL] gitk: Afrikaans, Bulgarian, Japanese translations
To: Junio C Hamano <gitster@pobox.com>
Cc: Git Mailing List <git@vger.kernel.org>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes since commit a6457acb0f56cc2de76bcc12a5d18217973fbba1:

  Merge branch 'js/prefs-color-buttons' (2026-09-04 17:08:34 +0200)

are available in the Git repository at:

  https://github.com/j6t/gitk.git master

for you to fetch changes up to 6e6d75f468f36b3e8faa2779191bd9f77f9fb206:

  gitk: include Afrikaans language in meson.build (2026-12-09 10:23:46 +0100)

----------------------------------------------------------------
Alexander Shopov (1):
      gitk i18n: Update Bulgarian translation (329t)

Coline Vitto (1):
      gitk: update Japanese translation

Johannes Sixt (3):
      Merge branch 'afrikaans' of github.com:Topsy2003Turvey/gitk
      Merge branch 'master' of https://github.com/alshopov/gitk
      gitk: include Afrikaans language in meson.build

Stéfan Driaan Turvey (1):
      gitk: add Afrikaans translation

 po/af.po       | 1116 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 po/bg.po       |  125 ++++---
 po/ja.po       |  408 ++++++++++++---------
 po/meson.build |    1 +
 4 files changed, 1410 insertions(+), 240 deletions(-)
 create mode 100644 po/af.po
