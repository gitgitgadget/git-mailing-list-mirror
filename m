Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002979;
	b=ieVOoaxAUblIZz1oh9jresUSlFLUFwYFSSSw3LGZSm5VlKVXfubap7GY+jZOqr8TxNae
	 jeU7bce16v0rZX1bdxuDoaPBlcCDTv8ECZoHPO+pHjoE1PGYXdDWNuskV7JLEC4sP98zy
	 p5fEZPWANZoOlxwVML8896RRXgrh07v6D6FQQJc201QvWG6eaAcCHvDSs3s1W2xvgXc+l
	 sJd4zVkhpTHexOA3QKNL0H/IhAHYJRha7xedm52r8JKl5Fyunhk12kYZv/+DwQWCv073G
	 rd3ltSj6OwwhmHSrX2yWkEclnVS9lTi93+1BpFLjmNA4Ox2wrc1QaXNuGKM0L/FPL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002979;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=pqeQOjRTBhQXbVMeDHP8K8DXr9gZIqdR0y10zXenWDY=;
	b=5dpyusjr3WqVxYndtya66lNPrS3ijpJJsEx6I333jLEULNn580UOv7U2evaulwf9JRyZ
	 grE2FRhdYFHN0k4ItS3gjO8AqkP76LHocuGXX4zbF5bNZ+csThLPv0ovaTzsBkNlehdq+
	 56k7tRBUU7qC1x4NRJ/i5WG3Syj7ShUzrTayHP/uz4yDOK2IjV6L7NYPTWDetD4F9Ofwa
	 SXJhMqSoUUjmnBmpDTDvYQF1V1znLvF/HlgdUWj2XxeyKrO6NTmlURDGTIR6kjB1gfXpv
	 QJEdXVcScFltdxBc6L5jcJVxDpZ4LyoXy1VaTyUH2eYtStHG9H0laoafGT6eLBJ20Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=UVGLr2+X;
	arc=none smtp.remote-ip=95.215.58.224
Received: from mta1.migadu.com (out-224.mta1.migadu.com [95.215.58.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C43B606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C43B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=UVGLr2+X
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aBg21C01neaamKv8PrNBySOGVQZkTkGMAGybppO4FOA=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797002975; v=1; x=1797607775;
 b=UVGLr2+X0YPCsfyagOJelXiTb3KubU7WBRnc4BwqrFNRY0KXnghfK5pjA/hf8Z0VN1e8YBYi
 uiI0WRCq1WmSg85yXx5xRRSjStUHKknqNkqWBkmy3KaviLiK5utwhaGypQRSwxrfEyA5Zxq5p2O
 AL8R2/TWkxczELdP2h+4pS1w=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 7289063bb78c4e4c;
	Fri, 11 Dec 2026 15:29:35 +0000
X-Mizu-Trace-ID: 7289063bb78c4e4c
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Subject: Re: [PATCH 2/8] odb: convert `generate_pack()` bitfields into flags
In-Reply-To: <20261204-pks-objects-builtin-v1-2-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-2-155ec19bdbae@pks.im>
Date: Fri, 11 Dec 2026 16:29:32 +0100
Message-ID: <87tskjrg2r.fsf@dev.null.iotcl.com.invalid>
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

Patrick Steinhardt <ps@pks.im> writes:

> A bunch of the options that can be passed to `generate_pack()` are
> defined as bitfield. This is rather uncustomary, as we usually use a
> flags enum for such cases. Besides being out of the ordinary though,
> this also makes it impossible to set those opitons via `OPT_*()`

I know it's silly, but I just cannot not raise this: s/opitons/options/

Otherwise this commit looks good. I like this cleanup.

> directly because it's not possible to take the address of such a
> bitfield.
>
> Convert these fields into an enum-based flag set and adapt callers
> accordingly. This is not expected to result in a change in behaviour.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

-- 
Laters,
Toon
