Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808439;
	b=m2jCNHf+4O56k1QHh5RhlzUCxS2Z2e2YzUPrwwKDRr/AbF7PF96Av/4HhBVzREpoRaa7
	 6meH/ZVD/t99AiX8RKJ5u8zunseIy5YogWSo/K80hLb99cIhaYRQy2wkDLNbudCCC2rTL
	 CeBgT0fRIRQcLqvqAFIIlyQ8n8g1zM9BHAwkrHRpi5zBKNq0U1AePnOk10hWSO9OB3Xsm
	 OTSrw5upfgD3X4JOlPL3x+PDPrhvd+S2Uw8WBhkRfuircnIlhXI+SLAdFPWgkBPOcKh/a
	 Pukix1iFboaAni8Z5ctz84m80DPS1GaOc2zYqVWLIHu+vDGaMnUuV4RJK10xgjshrsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808439;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=/fpn0guJsaaG7o6VK9e5NN3Y/rJIYvVKUAZ4+nDmxSo=;
	b=Kk9rs2S+B9STRxIK8vd2+m3eMXq73y0sSyY86xbyzZo1QsK//XUoVojgiCAxGC+YN+7q
	 oU9z2hwnjGqNF3fowrZH4Qke6GGi0q04JNqAgymXldYbDG+tP8Ug9hqW/uZklkv3m4SPK
	 W5dbSk7iaZDZBqJThDlvk8r5zSHrTOpMMd3Eg2SU5KiiXn+zjU7akvSHkrlxZgWaKxjrf
	 CwQw8gCLXJJoCt3Bo2FeCB7ZAVvG+PY22T0ERI7AYgn8pRX0b25QOBermCQGptJ1cmN4m
	 5dl1jprxbLnWIoXurAsqqY9x90I6LkfbwNLIn50mK66iYBBgKHkrJKFj6UBnRxT0oGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.14
Received: from bsmtp.bon.at (bsmtp.bon.at [213.33.87.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B924606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B924606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.101] (unknown [93.83.142.38])
	by bsmtp.bon.at (Postfix) with ESMTPSA id 4jkr8F3XklzRnm0;
	Wed,  9 Dec 2026 10:27:09 +0100 (CET)
Message-ID: <2b10360c-9a64-4593-bc82-d785469abe62@kdbg.org>
Date: Wed, 9 Dec 2026 10:27:09 +0100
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
Subject: [GIT PULL] git-gui: Afrikaans, Bulgarian, Japanese translations
To: Junio C Hamano <gitster@pobox.com>
Cc: Git Mailing List <git@vger.kernel.org>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes since commit 5dcb97869546d600a114ef422a135e2e909c923c:

  Merge branch 'master' of github.com:alshopov/git-gui (2026-07-16 11:05:03 +0200)

are available in the Git repository at:

  https://github.com/j6t/git-gui.git master

for you to fetch changes up to 37a93f518b4b52492acebe39b1ea6a7b939d37c8:

  Merge branch 'master' of https://github.com/alshopov/git-gui (2026-12-07 21:33:38 +0100)

----------------------------------------------------------------
Alexander Shopov (1):
      git-gui i18n: Update Bulgarian translation (562t)

Coline Vitto (1):
      git-gui: update Japanese translation

Johannes Sixt (1):
      Merge branch 'master' of https://github.com/alshopov/git-gui

Stéfan Driaan Turvey (1):
      git-gui: add Afrikaans translation

 po/af.po       | 2156 +++++++++++++++++++++++++++++++++++++
 po/bg.po       |   34 +-
 po/ja.po       | 3232 ++++++++++++++++++++++++++++----------------------------
 po/meson.build |    1 +
 4 files changed, 3810 insertions(+), 1613 deletions(-)
 create mode 100644 po/af.po
