Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632598;
	b=aJcANh0e2szMez0eFTVncDyLtLt6faOKB27oYgal/FuO6GGnFJg6lCg7nBU9k1zH9+dA
	 Zpdq1dbfnLzKPq8olGwDQTJgdiJlqsbMbAlignU9/7Si7Ek5JhTdAMrE7d2Ihu/O1cOvD
	 folJiyLftpm5VaWvbeOu0zOiZLMc5WTOaIygK1HlGdjP20iLcOA42rN5biIL2eLx0ZicT
	 rd7t+XD/Qc69HiVxz6G4pROagfwe0BYQc39o20nLCfInGZ1lxGwpVNFUObUPg84zdheEl
	 2gORR1Sk+RvoId3F4RMeiieqF/Qg2GAbxlwz6FJ4UwrHvQ76umOfaSMZ7sMGj8PfEug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632598;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=yygZM46l+119CBsHoTgxHGJ1fh48dtkUsOAAMIkemM0=;
	b=IH4iYiJ0mV9Dmu3htEmiJfsRld9XNUZ7Wf8j8uAhuLiZXV4zqQHluoQoWykLUyRd1+cF
	 I5bSAJz++0kBzx4ZbkEtphUjE39vrpj+zx04Wf71QGoDLJa/dk2ZugoYRbBTr/UsaVs0v
	 AT01evRkHwd/r8IeUlgDq23W/ef63nH9kU96IMMo6P2ZcdnKJXvEs5JgGMkAfhKzhhw/e
	 qaH5anle8pjo2O2RObtqCX7mCGVKHLZrYoC5/Xe1eFI/PqtxyImBPJVHudoYf4bNhrTId
	 lN81AW0aCwNh4qAKY1kyWKzRJE3rN+ylQymneobg4XZMwaNqS3kXoVboJhyHqWAGH+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b="4P/mvWJP";
	arc=none smtp.remote-ip=95.215.58.89
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BC3606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=4P/mvWJP
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BUIDzBhwS80+jtDHTpA6LqUC3Y7kMrnK4f2bSQfKqec=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632594; v=1; x=1797237394;
 b=4P/mvWJPO+D7/z1YiOmqv5dlJ3rRTQSe5kbVIldcGl72OXfjSGgoevAfWy/7Qh7dFfr1LSEW
 KARFzpXwFHqGRz+hqhavAqnz4Lk2TmQc3y+44uOsJg1whFhROwa8InO3GcXThmY8so2D7Q5gUEm
 Ut+TtSS+45CbcLTnVsYJn0wI=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id bf77355d83141a60;
	Mon, 07 Dec 2026 08:36:34 +0000
X-Mizu-Trace-ID: bf77355d83141a60
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>,
 Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v2] setup: use SHA-256 when experimental features are
 enabled
In-Reply-To: <xmqqjylmc7td.fsf@gitster.g>
References: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
 <20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
 <xmqqjylmc7td.fsf@gitster.g>
Date: Mon, 07 Dec 2026 09:36:17 +0100
Message-ID: <87cxrdqygu.fsf@dev.null.iotcl.com.invalid>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Junio C Hamano <gitster@pobox.com> writes:

> I do not think it is a new issue introduced by this patch, and it is
> very possible that it may not be an issue at all and I am simply
> misreading the code, but this tweak would happen only when the config
> reader sees an entry whose key is feature.experimental and whose value
> is true.  An earlier feature.experimental == true cannot be countermanded
> by another entry fewture.experimental == false.
>
> Is that what we want?

That's actually a very good point. You're correct that's not introduced
by this patch, but this patch will make it worse.

Let me add a prepatory patch in v3.

-- 
Laters,
Toon
