Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217617;
	b=NxziVAjJgq33P6iK/HFuMAGvaNzaq9dYHwOWqzxKgDgbw8wMzKOMut7iPsNUgEabfzn7
	 EMswJm+BOoS7Sn8oO6pZIALhpFtNJEbxLFXfxQMBX5jQx7eDxLV95jspZ+4HSfmDctBeg
	 N/CLwkBXIvfGlUfFUwOaVuAAVuQb7AAN2wBf5KJnIFrvOGXo3S1dKye9ToCdXSDjUTgAS
	 lLlxqNUzbwqxozTi9/WwLI3TDDUJaco4tA+o8imw68k88uXxyMDXgcG80ulc2IwgACX9m
	 BDfQDvmimOnUPSnvKKaKQ2g+9L5+phaBDS6pajuhFlW6w9cvnSQYj/Vi4gXz1TVfO3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217617;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=rdXrCmaavei0j42fkbd6vdbCgqfj1byRPEW4p/v4Ft8=;
	b=Tcb7G0wy75WGEwmDGok8jU+SSV24OoMmE7g3YbB7GQmK51BhJyubUuYLk2B6dkvxj614
	 v4MLZeY47vJR0JQOUc8UONvVSnoUleX2w6cAnoJa3tO4fq4EHbNh9lklQ/NaSj8FXHimj
	 kJ9z+lalBBv2lpWh/YD6TdiOZw0X68XJqKmnjViM1sbPnyQwepf0VAUmG5gEYDawMFVhm
	 EhJyA6G9nVFOxh2I/Nr8V9TkrCGmuT7G2GtZwEfz1BCNAY/f0LUUz7YNuzXg45G/qKcqC
	 MBCnaOjYyzOjgRl2txMRQVFpFII8izkGUn/hLWS0IEj7rHtbF9FMfz/3NfYi8C7d5/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=lq9LZ97+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H5+T2dj3;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57054606A323
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 13:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57054606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=lq9LZ97+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H5+T2dj3
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id AF4EF1D0014D
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:20:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 08:20:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796217616;
	 x=1796304016; bh=rdXrCmaavei0j42fkbd6vdbCgqfj1byRPEW4p/v4Ft8=; b=
	lq9LZ97+cOE8WFO/CgevPYit2sXKPiMNfsPxnH8aXo/uWYT8iXH6YxnZZrpKijtC
	Y0thXPvYQk9C16vOQo1/eUgYcwfeWSdRQo3TALVNgBAMsG1oC3IyOIUFhSIIxZun
	GIfD4WUu+OP2kX52g22sIxS2VODRHAzhcavoP4aca2EFUTkQG1fZsNx7PBtBASI5
	TLnSJSIeNs/7OLzoH1B8DZCFIsATsxzUYvsV1Z9U4N9DxNF18tOHvwkUrYX+oNw1
	GuvN1vDm8XTxfJ/twkpXXiey0D8yLLNLWdy2jp6wPu/M4IXjbbaTM81qKQkbljqP
	dDQORHQH4LMPdNLGW/1BEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796217616; x=
	1796304016; bh=rdXrCmaavei0j42fkbd6vdbCgqfj1byRPEW4p/v4Ft8=; b=H
	5+T2dj3m7mXBbQtsZBbduJ9ihctJqIY6XLHAnHTowUmbYJNkOgXhxovqYNEcHIZX
	YOYy+pQJo9pTi9jgNNu/G49f2zCAiFA2MWIVvl0NmoWocE1fsGm3qyyAdkKgvem6
	sxFpS3Nhr200UmfS8/o2wRkyRVU5UdgolgLZNyjDBrO7TstXk0WHcdK/FdjSZ5gR
	QVbYyHEGF90MZCDxoXTTgH694CbarPsNzo768OC32tVOEa7+0CXTI6SqcZ5m+0/6
	c2ZNJnPIxqy8TKQaT6heN6/Chv5gNH+S6WacoYSPu7PfLn9ykexAORhbCW0gAG+i
	SMmyHbW/LwoSmCTq0+wtA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796217616; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:b5XUozZ/FI5zuRPYrBPB229P44U7GskIJe3ft5z5rIRoSmh
	Y2MpAS0kzQaGM1sREAYS77gCR5k8f1DbwoLQV1IbQ4nFo/+GvADb9WvrBqByXdi0
	6gIlBLaGuT7vdUxh/2Ze5n3ilHOF37YO+3CQyUKLNi4Ew9GjXUCFcGqEmv2SB3Ip
	EBC9gIHUoSxUEnv0P4pPvdrEnv+aq1FpvZIUlch1HqM8yrXrB1MqVBqAeysqXHEY
	eHoCqD37a1v+9CUBMjVbo2c5/9dkt/R3phP5Wt9DOsLN/oXpd5VhScYbDJUALaoJ
	k9MxcTPF7orXW9/JKOsut6GTT8plUf90b+c4AwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sP1t/k6wB+X3Vz79hmw/+iIns8GW/9s1ckogMw26eCw=:IkTZEn0qZWyh2Rwi7ERqWqZdOEUoOIvZQGJ3SAvHXIg=;
X-ME-Sender: <xms:EBsQawr3mNTY9Dl30YizoRoANAG_K3YknSxMEZhSTWfe1za6-1wByA>
    <xme:EBsQa9rrer-Z-wwr-rXY3OxIV3e4wqoebOi5iz6PsvxjYjgg0cA-QvjrIgFjsRgeL
    uq9jOAyzp0Ueq_PqpXisxHGRdDqqpaplxcNRl_IoNOne3dEmNs->
X-ME-Received: <xmr:EBsQa6NVHt5n7zgLoK92m8UClz7-A6JJqbVntM04juztzsmTNS3Y7A>
X-ME-Proxy-Cause: dmFkZTETubb6onizVBAtr7JcXbglCvaT3nBt1aKv5ZsZ71Vn3bY/snMS816RQJGtLNvstK
    s8NKpKv3YKOerp74PKLxm/7JFt0lZ1+1r79YNv0we2qi+zR28E35rE9KNWLQcfG6bNticU
    KbxLITIntwST6Q335njRNhp2DFtX/tha9M13ud3aYSFFH4fnwbFux00P/moGz68zNDYZgh
    qjVGV71xcIJExByrt9AZ0DIJUkLE3H2xPsD0v+wi+w/LCOpAadjnQ7V9Ro6sRvqL9Bkiv+
    iXCE8K7IW/xKot+4ZZrWj4/QJKE9y9bVafSo3FexjKXeILFE5m8c1kmdG+Lzuot8pzCtku
    tk7gTlKXxkeOldCioUlBsWdlJK82uin/cgg3gxyxkQp4QnwgeTtgYiTEzuV+RkEF/7D2rx
    NAjVgHP1YoY1S2WHkNU8ZSBDkg45kQuOW59bOqC60qfFUAotEOtvOTTOEho32eiNyuTOAF
    +l28LyPcuHAt/2FidTfaH+T0WX+YsfXCdgPXCFjS732qNp79tZb03o7K4P1EcOtTyX/Iww
    SPLNDBH9MQsDWE3yAUvFcvJku3ibo2Z0fXIk2OdOB0y2kSlaq5tH9HTibNy/Vm/ciy69eA
    CVDmfllXS2hfXzRruPyHu3XDHKRmvGiXfyC0vw6ZxFC2lLbg+DeO3K7dY+JA
X-ME-Proxy: <xmx:EBsQa2z2PvkRYWsSMwTxvdlCH2XgLR9jfOi-vdjk4Nr4sY9nRZMcUg>
    <xmx:EBsQa7spBTIH8V2ODjlvSHrA859rBAPqfE3uVux-Mhgkc-ezBUo4Vg>
    <xmx:EBsQa34Uq-ADxeV4CFBJOps_K10WMHQxa_1O0dt-Z5KRrAb_5OzV9A>
    <xmx:EBsQayQBVA3it5JVqXYbT7zEfYY0zhJ0Ys9G4n4w0e6pI9VCfXudHw>
    <xmx:EBsQa78pPxufVlE5GNroXem6uXWUUSxwj8vlK2AMWbB3jqZO4pS43xZu>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 08:20:15 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6d32d756 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 13:20:14 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 14:19:42 +0100
Subject: [PATCH v2 7/7] packfile: skip closing packs marked as do-not-close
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
Message-Id: <20261202-pks-packfile-global-statistics-v2-7-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

When closing a packfile to maintain the maximum number of open packs we
completely ignore the `do_not_close` bit. That bit is only set by
git-fast-import(1), and as that command allocates its packs manually it
wouldn't add those packs to the list of all packfiles, and consequently
we won't ever try to close such a packfile via `close_one_pack()`. But
that feels like coincidence rather than proper design, and the result is
rather fragile.

Skip over packfiles marked as do-not-close to reduce the fragility. This
should not result in a user-visible change in behaviour.

An alternative would have been to just drop the bit completely, as
git-fast-import(1) is the only user thereof. But we can't because it
calls `use_pack()` indirectly via `unpack_entry()` on its written packs,
and that function will close a small packfile in case the mmap window
happens to cover the full pack. But we also call this function on the
pack that we're currently writing to, and closing that pack is of course
counterproductive.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 packfile.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/packfile.c b/packfile.c
index 5b1358182c1..6323c44c1b9 100644
--- a/packfile.c
+++ b/packfile.c
@@ -414,7 +414,8 @@ static int close_lru_pack(void)
 	int accept_windows_inuse = 1;
 
 	for (e = all_packfiles.head; e; e = e->next) {
-		if (e->pack->pack_fd == -1)
+		if (e->pack->pack_fd == -1 ||
+		    e->pack->do_not_close)
 			continue;
 		find_lru_pack(e->pack, &lru_p, &mru_w, &accept_windows_inuse);
 	}

-- 
2.98.0.rc0.245.g55e557da3a.dirty

