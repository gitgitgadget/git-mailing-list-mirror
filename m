Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495860;
	b=x7xifBabi9pj5ofCB2X9FFCJhJk+tXQOx3xblrJG3JaE46QXHDJ/FjDP0g3vHMYt5k4v
	 ELynDueHQby6/AFmrp2gCsXP24t+LITgR2sHI9TigiszD7255KoXe2FUZQTjB64CbS3BM
	 Z+DOnkOYK5mfKxReUbsbMum6OlNFGQQ/f1UatAZmkg00xVkx2pobqEvV64kEjWcC2bIfE
	 oBMUJvvm3SbUsfN56UCGI4R1HD3MvgZFv8XXHL1tFuq0gBxqUewu9A9vB3IboYhyrUkip
	 cz+74ozHry8321G+fo1Xt9EHafad6se5FxV0QjLj5S6p/NX54hbjPlrZ7sPuNt4xBdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495860;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ:X-Apple-Category-Label;
	bh=1mVIUmYEvxH2UzAuwBsK7qCdMGDDmtuZRzEnQEDwRY4=;
	b=qSHS26lPQinin4bAKyFhTYFIcQwg06sYmC7LPf0mHt78u76+SycxpRHy2irkkwLY0iTU
	 EnUv5FgbT/pZGqwGjV6Id0wySzS89t1Dkip98fr2qQ1eeFcrc8C8IG24creP+LKmE5l43
	 0boAMQPj4nCyQ92n1ymNUOjphyhol8qBnYeWzAirOofpCTwnc/SnanQNylZFqoWago8+O
	 XhXlnSkihy8UWRQdwyuCCg/UHgXGP1iIcfHVeJOwIdLaOxc2CYUl5ZJ3bq5lxg/OEUzQ/
	 RuJqbfKg1hgxmE+CayFg+p3Hw+knicKzWRxBaWNaRf8Nz5/cZn8JOxMytZr9PCF73/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=z2nTPDnF;
	arc=none smtp.remote-ip=57.103.68.136
Received: from outbound.mr.icloud.com (mr-2002h-snip4-5.eps.apple.com [57.103.68.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99FD606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 22:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=z2nTPDnF
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-7 (Postfix) with ESMTPS id 5CC6C180015D;
	Mon, 28 Dec 2026 22:10:58 +0000 (UTC)
X-ICL-RepId: 01a2beb4-ee66-7d26-9659-e5d3cdbe020a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798495859; x=1830031859; bh=1mVIUmYEvxH2UzAuwBsK7qCdMGDDmtuZRzEnQEDwRY4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=z2nTPDnFqLKXzXiMww8Vm0o2TJkcIONv06CksTFIlEIjCaH+2RNX3uNwe69TbVpEch8rnbTgmvwaPy3SirHGkST0pT8jOx3gPTF8E0FTVCMTzt2FyzVF5azlCxsjI4y6MQq2+acN8AChDd4gykKyTvKaLmo7b8VYiL1ELdf85n3Y/em2XUQLPsV1sBBXI5PrzTkEttYkrQ/XaUmaNaHWf+DTJYaeiiMXHhXbTugIjPyTGbnKQlVtKrt+Jt/ba0z9uB9uIO9hBlotkpLANPMt/ksAzImogTCgK+U+noKJ4Ah+SnIYViDdhlc+eTTIBG2J4QTnbEGd3jbJXKFFQeIvHA==
Received: from Mercad-LOQ (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-7 (Postfix) with ESMTPSA id B4AB018012C7;
	Mon, 28 Dec 2026 22:10:56 +0000 (UTC)
From: Mersad Shahidi <mercvd@icloud.com>
To: git@vger.kernel.org
Cc: Mersad Shahidi <mercvd@icloud.com>
Subject: [PATCH] doc: fix typo in SubmittingPatches
Date: Tue, 29 Dec 2026 01:40:50 +0330
Message-ID: <20261228221050.1486-1-mercvd@icloud.com>
X-Mailer: git-send-email 2.54.0.windows.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4NyBTYWx0ZWRfX+hxg/Bfsvjf3
 K3bxM3/lrb/ObrOK7BZekW96Kfjm19j3WfuFeA8CYe6pTgjpZkDjrbb6OLixLBsQnzLsB5Z8kXu
 iqHj1Ii6XF/uU8EeUDSJbiJ212o7ygg=
X-Authority-Info-Out: v=2.4 cv=XLKl2ghE c=1 sm=1 tr=0 ts=6b32de72
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=J_htAEvrHoEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=66zDSPFCUvy2ELiaIz_N:22 a=NEAV23lmAAAA:8 a=v3ZZPjhaAAAA:8
 a=s_E3qNnCvU7dgOZgSZQA:9
X-Proofpoint-ORIG-GUID: koV9MVufBEX8yy-lGxxjckZi5JmsafJ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4NyBTYWx0ZWRfXzaI4Swvlh7B9
 /gGYPggCpYMLC03DSMrVDeslg2LYoG0m6W5s0A9ueWFgcKWoFkAZTVcI4Q6Z64r9tpz4Nkb28if
 lZ0dAcsqdquk1PvWdKF88FP0RDi4TC0rYmQDOfqpODA6kixM7e8l6nzcA/RlpNYqfbboxgTEbg+
 jq1DdM6Ca00tcog+PJxw2vHEfTSS0TXklhTZ8vn71oSbP6r9wy1jeDRBwgHUNWaCS8emktpcZt8
 Bcfs4FltDo5e4teArC5ihzlKLmc2jtSmCapKyWrr4MwN8zN6LANQ6udDc9Vu7IDtkkqto+ZVrIw
 mOkiTTUebeEUMcjhY9Y4ESm9QzAPpEodQgxYw3CgO1GDNLvHDGFjboKgu1X/9g=
X-Proofpoint-GUID: koV9MVufBEX8yy-lGxxjckZi5JmsafJ7
X-JNJ: AAAAAAABruVDPEvJpUgw8Ik32WiuG1mYu7xbBLsxFGtDcsaFpGQP4k/NyArYHFQWlcOCSJ
 vZV0e5IKyQzccsxAeUcsz7LX7C/lODtxsPNotELnaNLAPDbT//3UqQJwodsi1fvMpLKtT+
 PYFICeAHiq3nFqu0H6rIM5fOPP+wx9MEPx5EAFH9COInGi2iL606KFTtv6uCrUddZ7QuLD
 KP4Jh4zgRADKJWAC/lL8349xtohwQ3vlwX0LEmdUqqF8hJfx6Sp/Wey6OGOwRPb3VWN4mc
 mMInPn9spdgXGLr7jrpmV/nWz4nashx6OTTCiSElaCXnjlRmgcNeKVibY31cI2bMed0IVh
 dxi5uiipKYccJoiwcs077iW2YU0VWI/Eret09o59fnqNRYfEMOVtH+x76LbVc4a79euHyF
 0eNnsY8vxjFf5/66G9cuuE44ksU5RdbrT3W71q/ps/jpL2LzPEjQ4WOe3h3RLSi0p4IaBt
 v9ICtXe/a1VEW685ev7A0ETApQEohpu7j6MyUtFErDEAUF0INwjIAvpjFN217GBGenap/9
 aP0phuLf+9mTJnr3FYr40UYzpxdU928RD2cfiTn+9egLsj33u3tWcjHosIZ789Pkurfojy
 OPRJnQInBj8oVS+LfPIH2kV6SR+z7jBl30rMuHEctcMs3MQMuLI9h234taSNSJMIxJTGFs
 UC/HcDDXAkbUUVwmUzmszbEmVtvBIxsnws1f8K+JQS5bNHNXnsBs1ZAhSVNCrXaETZ7NnS
 okrguy452GYqFensP4g1yCsVskpc7laBsOLWu1/mLaKWjSLZFsZ/WTP2K+f/4u/0iKSagr
 0jihFAqodoKE7WT4DPjBJy1ugrGXSdzdCB7MfLvum8GVm7fXzB8j29jhKUEpGJ23Cul/Wi
 2VMUR7Qn7YAkIY9kBIx63hGBtYv96k2c1LIfzUwRpnWoW883JToriSLt9U0mRRttkRT/zs
 oMt0uc/PrCHusu0F1Z08GJSynemgwPChmWvHhpE9n1co8cs8WMup7iKKti+JKzN2lfYBFV
 UXsRsPffTRlbQRBkZ5zLgiNAHONlDGQTLOZiS9iObCsY76DErYXTZYjQt2Md5Ggsjtzea9
 rk1kRpWRkDlLmczu60skHwAFUPln/KGAzY43PB5PkdEnvZCqUko+Wsdf/P376aTWPcAHaY
 Q97bCuDw52GG8=
X-Apple-Category-Label: MjEwOTgwMDA2Mjc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Fix "Contibutions" to "Contributions" in the notes about the
git-gui and gitk-git repositories.

Signed-off-by: Mersad Shahidi <mercvd@icloud.com>
---
 Documentation/SubmittingPatches | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/SubmittingPatches b/Documentation/SubmittingPatches
index 3238a33..a79f44d 100644
--- a/Documentation/SubmittingPatches
+++ b/Documentation/SubmittingPatches
@@ -880,13 +880,13 @@ repositories.
 
         https://github.com/j6t/git-gui
 
-   Contibutions should go via the git mailing list.
+   Contributions should go via the git mailing list.
 
 - `gitk-git/` comes from the gitk project, maintained by Johannes Sixt:
 
 	https://github.com/j6t/gitk
 
-   Contibutions should go via the git mailing list.
+   Contributions should go via the git mailing list.
 
 - `po/` comes from the localization coordinator, Jiang Xin:
 
-- 
2.47.3

