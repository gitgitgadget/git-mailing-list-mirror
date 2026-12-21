Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854775;
	b=pKZo/BuLXOQiQuIsb9wY6N2DQMjIrPq9LzU6oidLn2aSmPyvGHbGhZBxTx6Nc3qqnZGX
	 HvqcHSguWhDoAt+SX7o5slPnA7EppH0QlOBiHEOp2qUVNCZIUFRPv5iJetZzS62w5HZSS
	 6gEo15CpmKD6cdQPwUYMrhwsI/8LE/tIRGLZQwEa3V6ZQnstgh4ApcPS+58T0EuOKEdgX
	 p5mbaOYsxPYNy5UCRR2g/HyAMhcPzLNxHi6hX9yELa1PBoIfoeGQCoGgTPIw2ISQV24db
	 ZXZyFqiZ+CJb63tQuVr4rqg/u1GZgOQqrz9v79Gll1zqLZ3jeyen212pvHlFPlXeULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854775;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=HKyDYCcip6aDwmsyQ5c3xoiFR6MhDOwa0e5vawJVeAA=;
	b=N69YIfgkeEFkv9+ppytXeN5RibOenvJLp35wMJFIyRxFJLWaafMRK0q8R5XZk9eGVU7+
	 J+S4vJ8562VhVmZFdp/GvEBHUpX8yAPgFPIGiV1+ueBLRSnBqSOmd//jrjZ2gRgZkwbr6
	 ci0l7lBxrTzNYYFIAaDH+sYAWTIvH8HlvH1TPFPBi23idyF75J+6sDfjesTslBDK77vQk
	 ehDP9WQPkhiKKO2+4t+eOxguxwxO2vcGx1OAIrOquZk7ccryW3gCLMNXyvTSNLHRId6im
	 FSsPcItnGeX/9c2R/ppNomCi1nJ1yE7DPcJuvCK1OGdTYYBq/y+KsHgzOLH+mErt6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="gflT/4I1";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="eJ+68ui/";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACC3606A337
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACC3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=gflT/4I1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eJ+68ui/
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BBAFF7A014D
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:06:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 07:06:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797854774;
	 x=1797941174; bh=HKyDYCcip6aDwmsyQ5c3xoiFR6MhDOwa0e5vawJVeAA=; b=
	gflT/4I1+WwgwZKNZkxAj5HUfoMLo8DszGYGzZrZCUNR4uewPVcBlcLw2WP5LMT1
	NEeOi1Pp3kLkguCgIMpvU1oJiAvBu5a77P+RopBDEK1BN4nP3eIs2f9yes5i6tqB
	J7dC3weOL6Y1LStPWbrIICf/s5c6tGq/7kzzZDI633zagRIHMT2snLCwl2qI/8vD
	ectSyQD6RAWc9TMZ+PD6XikvC+1SVXe60lyVyLxMAuccex5/rIGVdTHYXvC95fR8
	rv/+rqpd5qmO/NsZ9HazaUUKZQtEozPZoWOf7lwhZhm+GsKuVzaimO9Uvw7b8KjT
	9RXrv2/zAuMR/9QwXtctIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797854774; x=
	1797941174; bh=HKyDYCcip6aDwmsyQ5c3xoiFR6MhDOwa0e5vawJVeAA=; b=e
	J+68ui/xQKu0vXx5EcF/Jhzld7ECNjbbfeDB+gMNOaNUL25wUHzC574fW6ceO3vh
	FzhYRmOgqlrbIH8D0JjywUPnm3serpIR1gITMWHl0mZ1KACQI4qPHus5A+hYBDtb
	6zzJY7RhNbEE6qtEFkGohfiHiQIkS07txUN35RQE3ffec3obcUjoJqwuiCIunf5N
	iiCr1XSulkqec1JjI8R60GScPNvWyvRmyBsork0KiR+tLZ/Y5oXhmDFkI9pCJu74
	8zpd5sHig7E+ikIjY3VNNvNT1I7gNH9lWOESeRVDmyNVpuI+Edt+G377emmJeI0G
	EwyIIBf/6BNl1BnVTZ0AQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797854774; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nG/ESA+bs9MkGFEPKqVgo85Z79ASgOG0R1ag88ca1vzeydk
	vK6NhT2GOoviCaUpSJd2hKATpeR5uxy8Zgm73kVu7c1mTY8CJxUvwRUAjQ77O3y6
	yV5NIj9i2pvGFc95zFJF9/FULv8omlExxs1B/dlbezMtVAGpZcwR/A1+7FmW9JBS
	q6mXwuyuAibLLCTzfBShYU7IztDmbUggkZl75vLipy7wzmbneEF+ZFRlAaA1JEUJ
	zN+pAYC4f90niEI3D2iVPSK/FKqV7mXmB49Ct6YMrx1x+76nA/ALWbEzwrlhnBrr
	uvWLX0GqLzML0FbApENq1QI5+DBG60RcZrx2p3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qdgsX5HusKAC1Qv+l2sgFb1KHOlBu3mIYWJo7+LV35A=:sF6PDtEPHqv7i1Xnhp8iLsNXddPH9VZ18Dnc5mR+vSw=;
X-ME-Sender: <xms:NhYpaxLqewAcL6FN6_jTcolhAtf_R5PxhY3n3ptqHvfmsRMTzB9Kyg>
    <xme:NhYpa0KW1VDGNmVxrwc3M_k7U3dx7xOcFNv1PfD2ORudIJPzouDAheeZyCK_3YLk3
    MgunRbsuU_0xm6xHwfmbz-N03G9ILoZmeNf1HEB-RQvpeV97ACSu-Y>
X-ME-Received: <xmr:NhYpa-tTsn7prFsCIEbSg30DN90AoliBEvuBHeTowiTGQQ67fdnffQ>
X-ME-Proxy-Cause: dmFkZTF5/GUYPD7LSvJ3SdAstvq7rfEcYnMkInDyNFVrHtYNYstACByrIKIi/Sdz5+bGFC
    5kWw7YcbQNU4r2ecK7Nm8aBmJmDTiqNc8pc0Sy8YgO9tQECdGpjQoq1sU1POOq892dWqSj
    YdNTNmYsFjzRSxEhsDdZZa5CAX9NmvXizlFMoZv+A0bz8jwLUeOJeuqD4+LW3FccRyzwBe
    3kG3/LbBOJzEOHAEVGIkbB5k4u5+BqbfkkDXHqf5PDn3sXxQMi2wvY+f6TjSPVbVzGssSo
    vU+twL7sNftMz+VSc26GUG0Hp5dtCh9g7uO6SwCQpHpRIToNmBSgOxwCaRnl/2e28jZFVb
    1VIGXNffqWOxxrkNXwec3SIE8blA2sQThdC2TeytMAOzXAX35Kz6+aA90Tb9iFRT02O/y7
    jugOCr0f+skEI8UmhzNde+LujNnUgQ5AB5+UIdbBl6dJP0KG86JECoKIHVG3/RlEeZwGUu
    xkobAOxalGiDuSLL5WNiJ1bG21Nz8soJinsMMiV0ciK9vu9O1whflh7Y4mjEWF35DDEwno
    uP+G7CQRxq7xgvqqCIAT/u91nYyrZWHO2Wnmn4oegxRJ4g+jADl3QToZ3HnMgYT6QXl14Y
    grl4KKhQvt50S9jAsbanREDnfxM6RJe+bL8Qis1XjB1KCAdYAH9adsN1+jRA
X-ME-Proxy: <xmx:NhYpaxTrFimvrk8YNf8J1ybwc-vJaJsU4Q8hCKRVU1HFGarWktmAuQ>
    <xmx:NhYpa0NFp9EGn0VCr8CqEAsooPgL5Zq59wGASU6EnNm3H--rm7rjGQ>
    <xmx:NhYpa2b9zM7JKiJYwlszaiUI3i5FrTZuYXY5d65zhsa_CMBFfb9xLg>
    <xmx:NhYpa-yb5M5M42ObRlb9fp5wf9HOUdO5GVd_wii9vbcnwOFV4E5-_A>
    <xmx:NhYpa81lAqI78R5uQvpJCO-cDqQL6X8c5fv2uxqoe3XggnV03ahmtbe7>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:06:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1d269aa4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:06:12 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:06:00 +0100
Subject: [PATCH v2 1/2] SubmittingPatches: simplify guidance on recommended
 use of AI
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-pks-agents-file-v2-1-b8ad8c767ff9@pks.im>
References: <20261221-pks-agents-file-v2-0-b8ad8c767ff9@pks.im>
In-Reply-To: <20261221-pks-agents-file-v2-0-b8ad8c767ff9@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>, 
 Theodore Tso <tytso@mit.edu>
X-Mailer: b4 0.15.2

While our general guidance around the use of artificial intelligence is
to use it with care, there are some scenarios where we deem them to be
useful as per "SubmittingPatches". One part of that is to perform review
of ones own patches before sending them to the mailig list, which helps
the contributor to avoid a lot of obvious mistakes and thus reduces the
load on reviewers.

That guidance is written in a roundabout way though. Simplify the
wording to make the suggestion more obvious.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Documentation/SubmittingPatches | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/Documentation/SubmittingPatches b/Documentation/SubmittingPatches
index 3238a339320..f30a01dcde8 100644
--- a/Documentation/SubmittingPatches
+++ b/Documentation/SubmittingPatches
@@ -600,10 +600,8 @@ We strongly recommend using AI tools carefully and responsibly.
 Contributors would often benefit more from AI by using it to guide and
 help them step by step towards producing a solution by themselves
 rather than by asking for a full solution that they would then mostly
-copy-paste. They can also use AI to help with debugging, or with
-checking for obvious mistakes, things that can be improved, things
-that don’t match our style, guidelines or our feedback, before sending
-it to us.
+copy-paste. They can also use AI to help with debugging or reviewing
+their own patch series before submitting them to the mailing list.
 
 [[git-tools]]
 === Generate your patch using Git tools out of your commits.

-- 
2.98.0.rc2.307.g244b56dba8.dirty

