Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.244.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029139;
	b=bh06cO6GB+4klrHr42GRl6G0876wTR0PANbwaRMtBJMAQ/ycTsV7uek4IXIglgElPoGk
	 VQZ60as3e34B0Bv0/3uJ8KedZEvZPQxatqmyd5fJ+egXnRFX3/NWyvDGe611aHpBMIeUH
	 1SKV7cUdRg6M5w1N9rwl4VhJKmjznjfDVNQnMnseL+YljyqqL/MtxeK8Inu8QbP/d6fz5
	 jVQ476/nYMKE6y5zDRN1Dkg3I59TdcbkFDvJ56raRN4JciHaLQfnGoZZlDwTbjRczwfXx
	 9vhlMyYgKb/Qd/vDgSD98tVYWQffjzAb6hAYmBOhmyg99dKABC3YQ/DebOyPguFctxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029139;
	h=DMARC-Filter:DKIM-Signature:Received:To:Subject:X-PHP-Script:
	 X-PHP-Originating-Script:Date:From:Reply-To:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=js3E1ECwnHgG6NWc3sKq7TUoMDMfVNjfpfMo27JmPEk=;
	b=MT2Yr/0o6kXO8XnYqd0d/TCdpdSNS0TRCx7r883AeVjAWAAnMenuRZdRTitw/BrqW/b0
	 titgGLbN4Rg8NAHiseSNn1ehXfcmSKvQ5l1GBMihMM9rK+dEOArL9yJfR8FZ5Pdlrj4qD
	 Ap8vMFoivYa15v+G2DBifsjdgCaHGlawtvOXBdPLjAQSM6Y3G4TDY/KXKcMHc9FVyw4gY
	 ShNCVPwHlxXsNmMLMqkXYZekOQrFNwKoP7uqcwrJIcDaYbdmqpgufuKW7dIcF1MrkNMGk
	 PE2UNzPz+QJRkllvrRQxTngnCgW+g5kPqs2o7LNYcYyfrPUXnqOjMd22LTaWPTSh/Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=visefest.no;
	spf=pass smtp.mailfrom=visefest.no;
	dkim=pass header.d=visefest.no header.i=@visefest.no header.a=rsa-sha256 header.s=default header.b=BDGVOy6k;
	arc=none smtp.remote-ip=67.231.244.115
Received: from nicolayleganger.no (nicolayleganger.no [67.231.244.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04050606A32A
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 08:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04050606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=visefest.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=visefest.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=visefest.no header.i=@visefest.no header.a=rsa-sha256 header.s=default header.b=BDGVOy6k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=visefest.no
	; s=default; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID
	:Reply-To:From:Date:Subject:To:Sender:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=js3E1ECwnHgG6NWc3sKq7TUoMDMfVNjfpfMo27JmPEk=; b=BDGVOy6kUGTyuW5ps18pgCy7sg
	T2Kc8r2Fa8Y3S2xSB1iqAfggSqyhKNE3YPc4k1mamec2PUPNT75Kk9i3LAlFuO35m+SVE9x9/eh9q
	g5BqMVqPKgc2BmzwCTWmvrXcu6jUESQ0GrdF4ZNN+nE3tWGLMhuGWtwzYnDTerZguZwM7/LOf2oBE
	t2VV2qx+CVhI9STOhmCbkKB3hUZg5u6QL6+YQlH82zR/VszteweS7gGRMCFWwiwqvHpXvzQRBMRpS
	upGCtNp2v/Rne9R6hWlNJ+TwnUCfBGcF44fx04FwwU1IRLG83RGVLKScnQUtId8rxp3s7wFQ3lhES
	7fHO35Xw==;
Received: from nicolayl by webserver96.turnkeywebspace.com with local (Exim 4.100.2)
	(envelope-from <support@visefest.no>)
	id 1xXxDn-00000008LwE-3Uif
	for git@vger.kernel.org;
	Mon, 30 Nov 2026 03:58:52 -0500
To: git@vger.kernel.org
Subject: AR Position/Remote Position
X-PHP-Script: visefest.no/g1xhsro/vpladmw/sflzhrg/index.php for 191.101.51.108
X-PHP-Originating-Script: 1009:index.php
Date: Mon, 30 Nov 2026 03:58:51 -0500
From: Nico Nego <support@visefest.no>
Reply-To: nico.nego@nicnegometalworks.com
Message-ID: <6a91f1edc2c0a070add3e6d97d56f658@visefest.no>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - webserver96.turnkeywebspace.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [1009 992] / [47 12]
X-AntiAbuse: Sender Address Domain - visefest.no
X-Get-Message-Sender-Via: webserver96.turnkeywebspace.com: authenticated_id: nicolayl/from_h
X-Authenticated-Sender: webserver96.turnkeywebspace.com: support@visefest.no
X-Source: 
X-Source-Args: php-fpm: pool visefest_no                                
X-Source-Dir: nicolayleganger.no:/visefest.no/g1xhsro/vpladmw/sflzhrg

Hello,

I am writing to propose a strategic partnership between our organizations. We are currently seeking a reputable firm to represent our company in recovering overdue accounts from our commercial customers based in North America.

We are looking for a reliable representative to manage these collections using standard, straightforward communication channels. The entire process is designed to be stress-free and handled remotely; there is absolutely no travel or physical customer visits required. All communication with overdue accounts can be managed entirely via telephone and email. Furthermore, no specialized software or complex integration is needed on your end.

For every account assigned, we will provide you with a comprehensive documentation package, including the invoice copies, shipment documents, and complete customer contact details.

Financial Terms & Compensation

We offer a highly competitive compensation structure for your representation, which includes both a monthly fixed salary and a percentage-based commission:

• Monthly Salary: A flat retainer of $6,200 USD per month.
• Collection Incentives (30% Total Deduction):
• 10% Collection Fee / Commission
• 20% Allocated for Local Taxes
• Net Remittance: Your firm will deduct the 30% combined fee from every payment collected and remit the 70% NET balance to our company.

Payment Logistics

Depending on the specific arrangement made with each customer, payments will be collected via:

• Cashier's Check
• Wire Transfer

We are eager to establish this partnership and move forward quickly. Please review this proposal and let us know your decision at your earliest convenience so we can discuss the next steps and formalize an agreement.

Thank you for your time and consideration. I look forward to your prompt response.

Sincerely,

Nico A. Nego
PT. Nico Metal Indonesia
JL. Kran 3 Dalam No 7A 06/05,
Gunung Sahari Selatan, Kemayoran,
Jakarta Pusat 10610, Indonesia
nico.nego@nicnegometalworks.com

