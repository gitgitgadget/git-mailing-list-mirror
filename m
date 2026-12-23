Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023801;
	b=sgFGj/rRcAWSl+FJ+gdqF2G7vpFY8ODJpjqCaiOkBfPShspGnr9/uZAUxGWzYWRgtcXo
	 mTxDZxGtSlH734ZH5T+AufD6yjXo1FCoReFsqVpK9iMtxkutlSMJCU1/IAP+a9aLAQv5Z
	 AS5YcIKqs4ZNyyb6VSvO4suKEqKl9vl0dOAYCKWsTf1iFv/KFTjJ/5okmdAKbupk4MJNh
	 qgU4/Wmvg4zUfTZoXksjldnfQhre6Z8s3fui9tQB9AaVYeKXuydyYJsgt4zB8wPcR9Roo
	 F9b/WLb0y2L/VQz0WvDhvWFmoCGj6ZaidHKGmXCWNUUpxn7EHlzmuJ1UWO99lNBkLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023801;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SwyUGJWNGtnW5Zp56A46wPn5fNengoSr67azqywz8Ig=;
	b=l88WpeKpde520Lb4Nvwtj9SXfZT/AOATpB/IvjcykIpCDSOErxgdzNlJtT17CTQ0o+Iv
	 GaiVovjWA5FZeNvlqVtvGRPPLMAneAiPBbZct0Qk4PXL2Qqh687LN0IdVt1lQAwB8g47z
	 b1U/2MiCFUQzvnvKicTEoEuC9hJ9aGIvSxBVV9yDFx/IvvsvFpy8jiPNQ2Hs4kdl41ZtR
	 k96/WZLTCkkA64x1/CMaPhTnqA1XcoNOw3LEqWeE4pQgJdBqEcvj8eM1B/XT9n6Puq89z
	 AUuFdmHol8vs57jddv0/ytdF3rSaNvb+HxzLWopPAbWNrkaa9vEVg6hwSnfIqIfzxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.16
Received: from bsmtp2.bon.at (bsmtp2.bon.at [213.33.87.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A65606A333
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 11:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A65606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp2.bon.at (Postfix) with ESMTPSA id 4jvTcX57gVzRnlK;
	Wed, 23 Dec 2026 12:03:08 +0100 (CET)
Message-ID: <32576850-5f50-442e-8ea7-76a5d4b3751e@kdbg.org>
Date: Wed, 23 Dec 2026 12:03:08 +0100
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
Subject: Re: [PATCH v3 0/3] run auto maintenance in git-gui
Content-Language: en-US
To: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Cc: Junio C Hamano <gitster@pobox.com>,
 Birger Skogeng Pedersen <birger.sp@gmail.com>,
 Pratyush Yadav <me@yadavpratyush.com>, Marc Branchaud
 <marcnarc@xiplink.com>, Patrick Steinhardt <ps@pks.im>,
 Derrick Stolee <stolee@gmail.com>, git@vger.kernel.org
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
 <20261222215311.8DDA51FC0092@mailuser.stl.internal>
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <20261222215311.8DDA51FC0092@mailuser.stl.internal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 22.12.26 um 22:51 schrieb Wolfgang Faust:
> Replace git-gui's "loose objects" prompt with automatic maintenance after
> each commit, as `git commit` does.
> 
> Patches 1-2 touch only git-gui/. Patch 3 updates Documentation/ and is
> only accurate once the git-gui changes are in git.git.
> 
> Changes since v2:
>  - Does not set --detach flag, to preserve git compatibility.
>  - Refactors prepare_auto_maintenance per review discussion.

This round addresses all review points and looks good now. Thanks, queued.

We can come back to the documentation patch later when patches 1 & 2 are
merged downstream.

-- Hannes

