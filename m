Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324426;
	b=4ttXBgOwNjDQ904EDE3V8cYBR6wq369yPmmAu0yOo4EI9gnksZVZh0uHsyfhvSCJTsq6
	 cfg6C9RyrodqKTgrUytBEIsjFiE2rLLUyZUBbAfiviAYXYqwb+7XFrni7rzUV3cMjacqd
	 hG8wj2mzoh9ustPWmB/PUgBiFK6OICHIakY5hkSQzSVoUR3KID0VUfIEER1NYtP4FAtNL
	 M6+QILBUJs8nFiETQAapdYjFf45sUdeGRlwCfEQTjl1dvb6a8rtvy1LRqXj51zq1CvVpz
	 mbP/btSQMwcU05X9g75Ul3qpe39+YWV/u8fs4TaC+YNIPQpDYwy1oUFU5LeYmSbR7eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324426;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Subject:MIME-Version:
	 Content-Type:Message-ID:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=y7ex2p+OWP9dq1rRbjHTtzv+S3FUlPhdn/g2oFmWmxY=;
	b=ix7cwKkYFYwYCZb6QIysHRFa9noeXA3rrHO7dFX887u/zCTGhkwg5vx/p2g9fYLX4v4m
	 fC2e1UH4KCe/d6JVsI99A75oz2doIzLYUAwCPU8FV09SEMCH49l9ddKKa0HtiuqobN/eH
	 Y4YduSWiRxtA5AJfkEWy+2+hmcJRE6ACeHAZ6THNlC4qIuadeX2G1g7Pe/WczgN/vDRwH
	 5hQfwTbxCB14pLAPZaVJM3aRI4NtigjTxfkGJI1ApSK9fMJcFXDbl6fD3qGlH2jpc+wdv
	 WBlXK1eb1hSWlDIrZirjPhqz/3iu7hVUsWLhHdPJjifro+FKccMqy8zZp4Iajeq0LAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=rHXXGmXW;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB0960A2614
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 19:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB0960A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=rHXXGmXW
DKIM2-Signature:  i=1; m=1; t=1796324423;
 mf=PGpvaGFubmVzLnNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:ovobE23LnaZHayUt7fZ0s8BY+z0z
   cChP7iuje5PHSS+mvwpeXovTpkXKIjleGTm1n8jBUB6LhfjUd10AiXmRZdxl7V61xgI6YsOtpCE
   2K/5cZQJqxiKnNhCH125kaphzf4LJvbJymEL6v1/GbicCy5J00g+HiOCZj8dVvUBUf+TXB3+TdC
   1Mp/ue5vKWUQIbqtOklCdhY8w2fUMy6ErxtA4M8rJ7G1ksdajie286elQQ0BDNPls1UPAypJc6n
   NIl3fwFfUgzqnYUoBx78z9Tt9pe+O7E94esjgtZ+wTDHSO9cEVxr9QWQYksNbv0I8mWRW/t/CiJ
   vy1t8YU07YLMfw==;
Message-Instance:  m=1;
 h=sha256:
   MLzGwnVzGq1mT9yXSKk/p8zndpflDyDD92yX5cI6r9c=:
   hVa+6ILHcykQ8xn4nFN0bbowezZz3IBu83q9OLsx5q4=,
  sha512:
   8C/9ISwfmtuQ1cSoJzW2n5Scj2SklekzKpQ5hG7KN9uO99zHabtfBtGn5sGPL0FBNpQ/Ijdv+hKHh7qDvobu9Q==:
   7R0tw+JBZKh6Mwy7+Lpu9lyy+x856T0TApr+cvI9Dxi+jGZd24OU3zwWhOoDEz5smPpWioe0RNxRB70WAtmGjQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796324423; x=1796929223;
	i=johannes.schindelin@gmx.de;
	bh=y7ex2p+OWP9dq1rRbjHTtzv+S3FUlPhdn/g2oFmWmxY=;
	h=X-UI-Sender-Class:Date:From:To:Subject:MIME-Version:Content-Type:
	 Message-ID:cc:content-transfer-encoding:content-type:date:from:
	 message-id:mime-version:reply-to:subject:to;
	b=rHXXGmXWlk4LizpWxKA7KMi5EuWfRuMwCaY3MpC+jlndj+i1d/FcYCartvx31uV4
	 C1Zg7h9D1azhzDYP1y6LxAmzcXQnUN0FeetUzpO9fQTr3Ms2xj17Zyx8HJI9zTrX9
	 WQpiUaTcj4nROuOH9WDIT7m11fQCMmSdJM3mRceRSZaQvDSr1g8vdL2wXikKTjuYO
	 5benthF9nycb7X1xEVAdfiGKt6A3OlagisTNfKpN6YvY1iL5voRZFU37BtW9RfvDB
	 tMf4cyTq4A2keuaP56MXOEWWya3IDpqYVk6fsQ3G8dHHZXmK8d6p8PzsyxxNN/MY4
	 bdqbov/A3Lvi/85wEw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1McpJq-1y8o2X0xEo-00eKse; Thu, 03
 Dec 2026 20:00:23 +0100
Date: Thu, 3 Dec 2026 20:00:22 +0100 (CET)
From: Johannes Schindelin <johannes.schindelin@gmx.de>
To: git@vger.kernel.org, git-packagers@googlegroups.com
Subject: [ANNOUNCE] Git for Windows 2.98.0-rc0
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Message-ID: <1MBlxM-1xlFGt1C4C-00GWzS@mail.gmx.net>
X-Provags-ID: V03:K1:ImRh7Y+Z22iQImDIwYdFQDwTQs3LsHo+V5NCmcMMGSMTc3Hkykm
 WG/mOlEvwrVDOMMa1jRGqNNRb1zBNNi+TCVB/4N9/RrAttEezWLq0tYJXkCkzXqLZru34rx
 xGliVZBZGHrDAscqu4APp7RI2x90f6B2VYrkum4fIPV9EVLof7FZMh8Q/Twe9uZ1AxRzAeB
 QwnsrPanw619XS+RPqs/g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:pwogtj6D/m4=;7aqOyJIB6aU+YWVNBVO/9SKJbtL
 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
 ZP8=

Dear Git users,

I hereby announce that Git for Windows 2.98.0-rc0 is available from:

    https://github.com/git-for-windows/git/releases/tag/v2.98.0-rc0.windows.1

Changes since Git for Windows v2.56.1(2) (November 30th 2026)

New Features

  * Comes with Git v2.98.0-rc0.
  * Git for Windows? launchers, including cmd\git.exe and bin ash.exe,
    now start faster.
  * Git Bash and the other MSYS2 programs that come with Git for
    Windows can now run inside Windows AppContainer sandboxes, such as
    the process containers of Microsoft's MXC (previously, they would
    not even start).

Bug Fixes

  * When Git for Windows marks loose objects as needed ("freshen") to
    prevent garbage collection from deleting them, they are now no
    longer marked as writable by mistake.

Git-2.98.0-rc0-64-bit.exe | cc193fb0dfe9b8e5ca178ab8b83e362913e8fc097bf00b1ef379de0de3bb0308
Git-2.98.0-rc0-arm64.exe | 72206c28a53809bb5ba54461a1a2e59688b42be8baf9d38f138f663b60bace39
PortableGit-2.98.0-rc0-64-bit.7z.exe | fc8b99722345eb6919713b455cd9054776f173f58c1304775f50936bb119cd99
PortableGit-2.98.0-rc0-arm64.7z.exe | 9322a267d121d855433e1031a5194afcf327f77cadf53a8faf85ccd5b9e80971
MinGit-2.98.0-rc0-64-bit.zip | f69d51dde9ab0362cdef12d683a9137401c1bbd25c6f088d527423413bdb8f1f
MinGit-2.98.0-rc0-arm64.zip | c8f61e860ffe3465db464dae5f453a1ae863a4e9df71920d50499c03b475282c
MinGit-2.98.0-rc0-32-bit.zip | 8fd79702470b065a88a88dfc1f3280a46b77e94b4d64399f53987b140e172682
MinGit-2.98.0-rc0-busybox-64-bit.zip | e5235c220d053315f5d171ac3e827a8b9bf1eb329f7d0169de42d0fb9e1275ec
MinGit-2.98.0-rc0-busybox-arm64.zip | 9d5e1a787317ca7141a853eb817117b0e7effbe4b23135773ef2d9f83c4a1e31
MinGit-2.98.0-rc0-busybox-32-bit.zip | f1b79407a890c389890aa9191c49513cdcb9c08c52b5a39e9408bde7750ac918
Git-2.98.0-rc0-64-bit.tar.bz2 | 135661f0c96a622a25c598fc18b678422525d1908ecedd690eabafeaf18c1192
Git-2.98.0-rc0-arm64.tar.bz2 | e5e38cb5e091bde8ecceeaafc170f71281d40d4597576c4b44485880f6cda194

Ciao,
Johannes
