Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397093;
	b=anzS0XKrJaxljvF3rpjN7lEtNVpANcQ+MZzcHtEs85hUv1+0OwZ7X5BYFI3ZApvxJUCK
	 ZM6Ie2BU9JzMiS2ZWiD5Qf7Gt9RK69AEpzlQ+Dav4xm8sO2p4USRWn21V32rCfTVzok3w
	 nX15d7Asm1A8wqk6i+emnBdARlyMFHKBV7zV3DXwqhND2CbdjOyhXxQRQJr/UyjCAStlu
	 wyCEq/5HI6RbDkxRg+SKwBwkMlZeTGQoHYuMbTXftd3TsDfc2TO973erfsTUaxyrsKK1y
	 dEBtwjfZfK+qzmiBJLBVLygeHex1Zu9ap2oD6ELYieYsCc1pfY+u7MP4G94vb2upQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397093;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=VruU4ydvWKb2n51ATLNzG0IZ8UtPZhkuBnaAnQyF4v0=;
	b=k3EvEK3SYeB9DzV/sWFT18MpnyBaLCz3NbkQu67qsY43lDOYAR/4RypwGFEYtWzjOcXR
	 2tCYtKvfE8YLG3LZOmgGiO3SLFIqW9AuoeZwnCj/aCi9EY2cAy41P7Qi32uUynCVVlp1J
	 crNP+n6lpxTXW7jFz0znCZaltzVfularTGEyOALZskQ3V9sUCu2Xh4KBK+pvP31mcX3Jr
	 x1oNyVcJHMi/aBXw+bHDwShky+sAv2ivEPzxSO4H9QqfRy5mhjieFf6ueoufhWaimLRdk
	 /O4pg9B0oVYgxjmuMzKvH8MW4WGoImSVg1EK7kYMxxdgbyC3N6px7oSKxaZg6tvdZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=n3VUtwu6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O1xNHmpw;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B88606A336
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 04:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B88606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=n3VUtwu6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O1xNHmpw
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9A93F140008F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 23:58:11 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 23:58:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797397091; x=1797483491; bh=VruU4ydvWK
	b2n51ATLNzG0IZ8UtPZhkuBnaAnQyF4v0=; b=n3VUtwu6v3ZybrA1aUsLE64qng
	EiDvJV+xfs1yPH/pMCzjEVSdq+i5noTZ0UgSi73P6cg6qoMhr3SxHQDpilO3HJMa
	G6pOsUOtz+FxlJrK25CjxgWIq0M4K+G6Vd5VRll2Xw9eevwWifOlg/VXrhUWwkql
	90WdGhElFeH3jpBDEqjjA8e5cJTGxCDhBnEOKPxPiHVniskFiAprXdgPZXYftEzt
	YJEhpO+EBp2NYR0TEtAlt/e/gyhszfofKzDlieeejNXVdubLddiMKbG/NWOdnvjW
	VtHa7m60E9kF/1RdM4HKD34369964KKGgXlEN6czMDxDZBQ+S5VLccOYkXjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797397091; x=
	1797483491; bh=VruU4ydvWKb2n51ATLNzG0IZ8UtPZhkuBnaAnQyF4v0=; b=O
	1xNHmpwntMNRQHd+9pJmv7sFnIB2FhtNDINux9ZsjX19ET12lJ6cXUXchQrliwO6
	zB3Px0Z1hAeJrTG4wnEjdFNT3Z/zEGhK9+Qmr2SoCm99Ki9+7qXoXAyfZiivAD8w
	hXqshYFPpD8fofbW4dw/5jy/DMmjqt5gAovNu4CnDLKeMiZQBtWo2irdzfLkwK5v
	Zm2U1S2PPRJTcrJo5pEiUlKIvpIjB5EJ3ypbkWXRf90NKf1CKJcuqy6ItqbsZrbV
	0Tb0M7AuJrJu46AQG5u8pr6Adiof8o4u2cSBxafTHN2pUAHU+1H545d8sQU64alY
	IxT7x0rVGYvZf4agMe72Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797397091; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EFQXTqaAUdIsLBx/0I74t+cQjan1fmzih8ajmGo1QkGFU2X
	QvUYIZDv8ckchrMhXUEE8J57J7SeeQfcR98dE/S1Jk9/7hGFjTEt+vhMtxzW29A8
	7+gqI5n/aTUy05ZUas/gg7acXX+N7t3ms3bgn+hyB4wdPliDf5Z3roiRTzPzBJ6C
	rx/ZEQeFILxjzG/XmsgNFcnlzx+1kqgLRnWWK1A9mvU9SCTDN0PMAcpuTz3nw7bG
	+om/+tPp+UN+fWIJLlEx+Ccy+5HBZfVBYxvEQHVdTYdaRHsZ2Qygv4C+m8RiJPeA
	sp65+t/0YdfYbxRi9o5Opmb5jwsfGBgll8JcbFQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1N7OJr0fhcoiD1hSDGVxK/3Sbk36VC7vh2g5II6yCtg=:s2WFop/du5Fk10NfM9KHRGZ10Jwj+7MRgvKHbkjb/Y8=;
X-ME-Sender: <xms:Yhoia6Avcailvqv5GGEAAPmn9fQN3tk2bURLnz2TRy8l5M5A2njhlQ>
    <xme:Yhoia_XaCexUoCY2Rtb5SxTt7vT1Oz_3bA_ypfBS2IE1BpyOi4qEuW9JZohMSnsB5
    li2MDdkYeTN-4sqkm6LyeKAkXVRrSAasxFggS5x8pLX5gutUebsB8I>
X-ME-Proxy-Cause: dmFkZTFBXdR8OQPrBXis8DULzsLsoapCk4CMlPwS6xtkHRT0CTKoWZ0zHAiVeYPzmBD7FZ
    gERTtMk8mwTv59lf4MBEAHo8H9UdkRfA2xe01a6tgiGy/mYg9iN+rS0hpNPWuquF2/XJtL
    zVAt6EhV33lbR+nH0/yFmAJuAAQYJRf+B6pn9D47K4DiNSxF1vw1gJkBgWLoStFpi5GpC3
    aL1tAZAhour/qbuITYDDaDWLJ5Gd1sB57LG2SrR5D9hkCYmEbKMpKlJ0tJ+mJrfZemRk0i
    YcXpYsm4t1r3EGa/24A+ONpp5yIjKXZx7RLCS2fbkNU8ziGD7BmD6/8LqtDKepwUPhE8kG
    T1Ohjr9LWSnRABcq9ozwGW6BL4heSWMvCeddUq8qJcUuBhFtN9f80WGKd8FTzmsOVpQhQ8
    zaxCWnMEfc86gGsbpIYN5kpZUhKR3Z4kRrJqtP95010/3ElvDIZ/RXk56uGaAf72hYNk7E
    xxK6Rx+OPAlezEtYMVNkJUTEfxwqQvT4dY7xVtms3O+YyUrS12jJRemdYlthA5/VfI8M6w
    eVqCC6VNMgNuxTBFfJrf4jCWmXF9eFAjqjU8y+6NA+MukRQEeYGhpYB/BZNYTGFzmLXKsR
    +//2Kzke9AIq3I45/RPdpgEDfPqCZ8iQDbuCiAMyvdWw2/+29Liz+lP/LTaw
X-ME-Proxy: <xmx:Yhoia8u-5jbGdLS2fBXjDdthT0AxDCznQSmQgvtqvWsFzcDpcFi3pQ>
    <xmx:Yhoia3bnp8Rl0EvJZTaZu0Htq1I7nxLslC-LnVb2b8xmH9aAFXoPtw>
    <xmx:Yhoia_UOADTZfeQceI3Ijc3jCz6K5YSvRka1WYc21uugWI0x7tWHbA>
    <xmx:Yhoia75n6g6O5_4CXzcB-WJ-irWx1e8Pmm7Sl9h8HAmHnJABArpwjA>
    <xmx:Yxoia8FRU0WHWHTzHW8m7CDD2wp1R0PBWf8i5zaEYGK2lJCSpVJuCP-I>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 938A11FC0092; Tue, 15 Dec 2026 23:58:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 20:58:10 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Cc: ps@pks.im
Message-Id: <eedebc2f-cde0-4eb9-902e-e75f81ae0da8@slotsi03m44>
In-Reply-To: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
References: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
Subject: [PATCH v2] doc: document gc.auto fallback for maintenance.auto
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

29364f1624 (run-command: honor "gc.auto" for auto-maintenance,
2026-05-13) made auto-maintenance fall back to "gc.auto" when
"maintenance.auto" is unset, in the same way "maintenance.autoDetach"
falls back to "gc.autoDetach". The autoDetach fallback is mentioned in
the documentation; describe the auto fallback the same way.

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
 Documentation/config/maintenance.adoc | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/config/maintenance.adoc b/Documentation/config/maintenance.adoc
index 165102518c..c505bc67f5 100644
--- a/Documentation/config/maintenance.adoc
+++ b/Documentation/config/maintenance.adoc
@@ -2,6 +2,10 @@ maintenance.auto::
 	This boolean config option controls whether some commands run
 	`git maintenance run --auto` after doing their normal work. Defaults
 	to true.
++
+If unset, the value of `gc.auto` is used as a fallback: setting it to
+zero or a negative value disables automatic maintenance, while any positive
+value leaves it enabled.
 
 maintenance.autoDetach::
 	Many Git commands trigger automatic maintenance after they have
-- 
2.52.0

