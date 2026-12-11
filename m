Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025854;
	b=fhKGKC6xLiicpE2YCbyOVr5dber8x9JcRelgDZ35+wz8LGWI0iJLzcpRPFoRNAMb+QBF
	 VHbKDRHSTpfJ1MyEry3gyBwXYeGpAujtdxU1lXF3SigtvFdza7r6A7Kd+qHmAJQvn3hAQ
	 uRNB2N7tpzwF1O6JgG7SU/b3CWX0FtjInAoLDBdnGICsGaOupX44oWe2EqknbJbZrJOZ2
	 T9F+Mx6h5KDP9laRzaH6oxINwOgSmFF6s8iQDJgDf/PLtQf1s6+gUxH/OjRp3yS5HMIIo
	 cK5aZEinw3MlroKboSCsf/opB+I3ftm5uWx+4JLgt6Ogl7UUCRD+qTdbegZb8MIFCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025854;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=DFtAWGdsI/4b1c1hX9qdUENkC4w9Ii7wgOBWGxFlGmA=;
	b=YDre9Kg5Tk+LhzdHkis5ByXorq1KaJVXRzNYe1SV/ZYCEPPNG4qGbS0HpFq6ROUfbFhm
	 +3rPgnDuI7WHhT5omoM+mj4Owpz7VE+eYrdBeb5s/nn1gLz5IK5jqDsQ3mOuSnM+r3d9a
	 WU+9KSrV+kOIwyWkyHwR8qp4QO7Yn//81TLmfMYN/Zv9wuDo8REFbAOijan+pqfFEjyIK
	 s0uveXz7ja1wHDZLRL7yXX2s16ByGlQoaIsxOVBUhX07zXIMJulngHlUULLLtS5q0MUOx
	 K9nlzmAEVRjhrArALwZXkemF9Sq9485NlfNxuqmvfNan+4Tk6Fq0S1Bt8XnJp/sLObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=RSEbFmFB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HAnNoCZ7;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5272606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 21:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5272606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=RSEbFmFB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HAnNoCZ7
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.phl.internal (Postfix) with ESMTP id 0667AEC01B1
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:50:53 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 16:50:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797025852; x=1797112252; bh=DFtAWGdsI/
	4b1c1hX9qdUENkC4w9Ii7wgOBWGxFlGmA=; b=RSEbFmFBNmTlLVqr63n15i02kL
	73wJARPviDvs9kKaNbKf+9630wN6qK0L1cEAUkUQaAIaClLSN/z2v6Qu5EQ5tqL5
	KFhpId6QSeY16Tj6Ao9jaihPbBmNhANG8YGPu2bxXIMpXxP8Yn+TxIJ/GOwhU4m0
	F/sXnxQddIpZZWNVGRH2nL6ClqBxTwhb3vp/G54eda+2hXBUnmYVmNMNW2pIJT3o
	nUYZ5mi4BUNhfYYW5oXskG8qE7Y8fcjdbeLaYrqodYcfw0AYZiuEEmcXXQf92lS6
	fpeOb4/kYWFqZ+Zqq+p2LTiNSk9KGO7YtP6PDEA643SOzVd+6XxH9/NolgJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797025852; x=
	1797112252; bh=DFtAWGdsI/4b1c1hX9qdUENkC4w9Ii7wgOBWGxFlGmA=; b=H
	AnNoCZ7o/l2/v4FwKdGBIr1dOrdDgAyPeZm1T44k5UAC8Np28P9sysUvHXPaicSM
	OGt3p50qFOKX0zmfV8/PU0ssqUZyKa/FpA3kvj0cRXP+B8Fla0PfEHsd2lY1A7jP
	VgqxoSA97Yw/FEUj+lgfCWZnS0+pS9x5q19cc2l0XWLPQ1axpP+jjo7g0oEtF253
	a12mRafG1FYhO2sJjfwNiiSppAcKg4RjGqnL/mKRAHu7Rrtswyciq41CZxcEjXkD
	tzfVouh0F7ZtzzQonMMlMJtAeVvsOUg2wlvCz61i2U/ZlEE5LsYx/8q6SIH4vWnL
	Fau7bsKyRm9vPqzj0nNMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797025852; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:C93VwwOz7e0C8vbXpjspDGxkvhs2tVGQOcJ9QyJaNtlKIIm
	4h+3B91trNyIjkrYtiRw1LSsO2F5U87b7REKy5SsUf2XlhhlziJT3tCXF53xzfm4
	dLBVhteGEio7XidrARy3xRKizVRWBRxWV8CR0fsq8fim9xslE85EO4+X97OGi1P4
	1PThrhFrAvSu6hHUAo022eGfng7xa6FI+8vVyrlzmKwxtepmnU8eBwDNUHAQBBIt
	iNnKuxd7PGhllcONXQ4I+3AeYmyiKvQP4N9FeIQ6gZuqJwVUFH1hwVpn6AIDD6ya
	oAVcmjMsEzMlz1mo7Ejnu1RuNr/tew/yZdDCygg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bwdwfL5WC2KvpWbTqDxuJulu0Ni32EcHFWwc17Qdbpg=:CL/O2SwJQqwayA2kxQJ/Db8fqunqiOb/sW4R1ZnwiiA=;
X-ME-Sender: <xms:PHAca2bDS8w50rX6VOxEV9paA6OZRwVGz2PWyuglWj_CW1Um47IIiQ>
    <xme:PHAca0OqZn_6hYos8HotYfE74-JKD_Wfr4MXdLTWUmfTbTRLQn_S7J9zHcwnmwSno
    o6eMsyVKrPsH1iDbGQrGAAJlk9sebqSggJ0XDcnY_jx1FzIBYwN7s6O>
X-ME-Proxy-Cause: dmFkZTF5f9eTPZ/LFa9jvBi/DtCA+tdDbwJFwPndDE9dbew30lrP9bxDRh8lk6nh13n80X
    LixiVlovfxlNbHOqheyz7V7s9UfIrYcl7+2GY3MjW/JzU15s5F4nFrja+LdE69HeO7Ebxz
    Q31lRTosJtDeNYH4Ls77oZNOx/DRrlVT7vJ1mwLknsBxOEHziV911V+iND484Qv/exDVOB
    CdbI8o0n5fEydkm0hIkO3/HkQgzYJTrjpv629/KoOw5gFbOhlJGaivYBsiAF1mObNt3rUb
    t1IjWExDpKZYSKA/WZGLke6JM+pNdWFkpMOSX7RSR/9B2WkE7QcmMexrddCugBaNQfqrJl
    YxIUeFdR5Ump82/4tBN/bXXtzHHHlx0lGdjXtpBMheif7hgd1oQRW857xBJLmHncHAY1w3
    k1USCRCAZ4wRTlz2DwSyKT51IL33l5oPbXysZzVJwrgnwaCjqIymKmOwUZ/OiumXD8vohm
    4WOX6SOCz9+wpH1NaBlQyVPRqbStvQB2dIj3mEH4BG5/7oH3w60iFdbOq0cVNJ8kJkkd/i
    StXfh6dZGE5Td+Qy3UB1g/GD3z2SSVCbRBDoHfID7fHdW6hfbtEKqupzyOQcdodP9Ypfka
    XroHeFbo16PNsdcIyufGh0wr8go1ye08BveYxo4fQPklWslC8RtjPMMXnBcw
X-ME-Proxy: <xmx:PHAca4S2w5yRCvig7Y3tdlZxMCaN3Z5I36cc6ZO-56lWQRk2gYRdbw>
    <xmx:PHAca2e8rt0l5x4fy0BLsy-iRpk5lzpnCm_Dm8Cfp0oLmisoZw4nUA>
    <xmx:PHAca0CWU6msc94Nw06cKjzAwItPSWgh2TGbu-I7iqJck6wwWx_Peg>
    <xmx:PHAcawnZ4Ya6ZP0PTIcF0lXwQDAhghzi0thYG768vWU-ileyQcwCjA>
    <xmx:PHAca1cDNXgufRz3Hi6q9a6VDNK_uznZgLhszbkUzGiaLtvgg7s3_4ST>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 05B531FC0092; Fri, 11 Dec 2026 16:50:51 -0500 (EST)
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
Date: Fri, 11 Dec 2026 13:50:51 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Cc: "Johannes Sixt" <j6t@kdbg.org>, "Junio C Hamano" <gitster@pobox.com>,
 "Birger Skogeng Pedersen" <birger.sp@gmail.com>,
 "Pratyush Yadav" <me@yadavpratyush.com>,
 "Marc Branchaud" <marcnarc@xiplink.com>, "Derrick Stolee" <stolee@gmail.com>
Message-Id: <6b234062-ed46-4be6-8425-62309156459d@slotsi03m44>
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
Subject: [PATCH v2 3/3] doc: document gui.GCWarning behavior change
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

git-gui no longer has this prompt; the option now exists only for legacy
reasons.

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
 Documentation/config/gui.adoc | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/config/gui.adoc b/Documentation/config/gui.adoc
index 1565c0af19..799656fbaf 100644
--- a/Documentation/config/gui.adoc
+++ b/Documentation/config/gui.adoc
@@ -57,6 +57,11 @@ gui.blamehistoryctx::
 	variable is set to zero, the whole history is shown.
 
 gui.GCWarning::
-	Determines whether linkgit:git-gui[1] should prompt for garbage
-	collection when git detects a large number of loose objects in
-	the repository. The default value is "true".
+	Despite its name, this no longer controls a warning. The setting is
+	kept for compatibility with older behavior, where it suppressed a
+	message box prompting the user to compress the database.
++
+If false, linkgit:git-gui[1] does not run automatic maintenance after
+creating a commit. Otherwise, creating a commit in git-gui follows the
+usual rules for automatic maintenance (see linkgit:git-maintenance[1]).
+This setting does not affect maintenance triggered by other git-gui actions.
-- 
2.52.0

