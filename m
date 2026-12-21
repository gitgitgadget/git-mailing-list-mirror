Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854774;
	b=T2x76jnKwVV+acJAVC4XyxGQ9VFTanwnHnzJS9mYJ3o9hhMQ2Krm7Vf1mkw4xmS6mPuu
	 ZmdIDH/nCmzRBfrmGT1Khzg4G26cMjt5doKW2n7tAckl98Qu6zLYJ3HAyrX3JJIvirunw
	 cuWLUbx+4eS51oqtndx3dYKA9IpvbDNyNYThhJ0EjIhY2zRBGO7UBbz00Y6NQcPhQGbPt
	 OR1uINieXF7N1uS+qOeozoHo7uSP5+AzhqNDvALtERk+qyADY1jt3Jp3SNN6nF98HOm55
	 h6da/wAD4tYm/frYbj59R/ThCAU68cPQw9J9kZuq1UxDjGB6MVjHTXNofB8chtGopiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854774;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=SmG2TB4UHj2nKKQGjzifv8flHTJZCVp82bf7B00G4Pc=;
	b=LSwZ4eow3SLfao7W4pBpoYVMNKbyHGwTRPNUeKS1hAQyHcHI/y7+bkCM1RlsrVvbrJN0
	 ogr+qpr4Uk8smKtIhJ7lHMVmRR6DSNOkmIfWmkmnZzyLHSGisG4nvV7vTwFCnn5eb+505
	 fcVeO3M+Rl2OApGM2pM2YYBCd0zgmyXDS8GME7nLvT8C9LCd/tMJTxgDqr7nYz9xNwk6r
	 K1REYkH7YM9Zsoogi/FaoYmiQIgzu8OjZyJI6+o0R2sZYbstdsmn3p6q/dWW3wBh43A5B
	 gzKQIsyP6fqng/NS4DCu/910EYmRU4Ox1azNM8abARdJSbVxZPqaeSHZVEg5duFs8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=TbLu9U+F;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HNlEKa7K;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C76606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=TbLu9U+F;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HNlEKa7K
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 036471D00149
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:06:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 07:06:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797854772;
	 x=1797941172; bh=SmG2TB4UHj2nKKQGjzifv8flHTJZCVp82bf7B00G4Pc=; b=
	TbLu9U+FPv/QTO8LI+mROKLPasZpDkG8efcZWPDC2Ho6sGK2uo44f4KGwTqzx8U8
	D53Ns0P13rUz3dSkqSdOgKcxGNyayJmcPsAcdsAm6henZaSZXUzLFNmNlb2xQ7BA
	fDSx01KqJqVm4TQeUwiQpcy4jcKTGV0SqTYHMyYW3bj6TOecrDj9yjL20Ngq4Q78
	dt6kQG0b+orxK2ENgQJ67GA6+p3X7zaUHXjOJ63wozFE+kS2B272vbDwwiWpIpFX
	x0ztcTe78CXjkljzxKyH2plJjRDNmesYyjDzT8QUL6/pVTenoWCNGj9tYIM0wArL
	8SD8gMPmmnPWRsT9seTHRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797854772; x=
	1797941172; bh=SmG2TB4UHj2nKKQGjzifv8flHTJZCVp82bf7B00G4Pc=; b=H
	NlEKa7KxGob/JKaLa5tkd9fXwx/JJTMtjf3Smz+GzV/Hh5pesxLiCgkFmuwfrPZ7
	gqFlOMnBBKgGRDp4jT/EwbvjhM0qqGbFEPc6CbJ3wtHPAnzFo2rjyARHKSIdZ9FJ
	4X17b+vUTe0nEPRa0cGcsBs5h0Zv80RfsGdrhdhdB66P0uFXmJGUAQjnFHJvXvWs
	SXQGkH1TD7T0pw5HaN4yhaJDpFF5IltlcA0jhh2zKE4OA8yQimuETqPZG0zdlDsi
	Z2+uBKLfO4eD5lWZte/oLXBls+enRTUzzwUS6375Oo9B66WRXLoyVycsPRretrQT
	R/O/yFkFxBsMEYzIgQ61g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797854772; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MhC7UI1R2jl55fnm7YgSFZEW73ItZDpdS/HjoFW3XcwatkG
	I8TdQprXiXU/mbyl6TBAJlvGA3HtsdqoNRd7KT7ppg93zfVpyh9X/EQ7ZdSEMO0w
	9ySUOztHA3tdCaRAWdUw7IpEQ92ZJ1Q4q0VAHD/MZRsvQpa1MCnuWV905P9Hc06T
	9WtwKFfSvd25+Se91Qa3ymZHFVDvyNeJVatLUNQe/mL/GZkW331XYTbjL2QGSs2M
	ERrBwqB+fuk8QOj+t8AiwQqnopShT26e7yU/WC8c1WdizohveU5CV+sAlniXx8XW
	O+BvB8IYnxMUt8sLLZ5+eXJtzQv+JxBKtCRnO3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5DNYSzGFCfxSzaju1c2dOzBtxxZvhXcgC0OItQP1NpE=:Taybs5T0x4QnUErcu1Ws/ejmqa3fUicrWpgaThyLCwc=;
X-ME-Sender: <xms:NBYpa1YagpwH6XP-aDzjQcvQOQJWz_Zd5wTifRv3s-26-9dcI8lQug>
    <xme:NBYpazY7hcWWN9daxomuNPAxo3WUfAGFSb26VjZvLeICDEYGxYConSwtgEYT3djdH
    Ym69TscxAeUqcv-L4tWzKLmD8QREhEcogzQ7xORbn70V07kOn163Ys>
X-ME-Received: <xmr:NBYpa8_HnqTZvRbsx5FpqbLQCWJEa9eMZozIbdIYmk8WyU_BvJy_Gw>
X-ME-Proxy-Cause: dmFkZTFK6FxfkNz1CiIKCttG7HtWgcdOl7Ly4o47GMrcZ1Y+apPehuxTkP677kaiL57GTQ
    HNOCGVNO1TPJywf8mx3Hmv5fLcgyfcP8nloraN3tE1vmj6YilbrqDfCIMCXR7KHi6zmVwc
    m7B7oI6wo5s2D59l+JyNeTWxFfZ1CLtXlD5trp5j9pE7lArkm7V+u/jkrn7GbuGd+w+tU5
    lVB47ZDGRtUjvDqoxyeQNFpq++26lvU4cDc1Ea7K9mgiFeqcOjMtpVrVU77e7+tHyzcREq
    w9Ic4CM5gLnHbX3fJMxjspyySLu49ILqxKrmyejgJu9wT+uxWSxceKf5L1wTfHfTql4YMg
    OPI3m1+ty/yj8958A0+g+EmbIltnXVUq4lYNJs09/UTAcG6vIg3DWq2BKFXh+lIoSQFBpz
    wxr62RoKQrCLEdX7++qtMqDHtMTFKJC+LfAnY1fA5fFmbWPMYHetrCThxYk+0N6bqDOCUg
    dT0PLHxnXfHpooasp+n5NtZzhSQHQAgAVlRb7c9eS1pitiqtVba7+mzxpxXXAxVQaw7jrO
    x9xiUAm5jDq7RCyFsVjqCPYnRzhgRUbDVC2No7ag2jd4jl2uyEu9YzbjKPTBm3DaEdD4qC
    lWFENwQcg+cY8+Viz8TNQcizUXPCMn1+7Bl1uQlFx1SLVBbDgvf3mDQy7Yew
X-ME-Proxy: <xmx:NBYpaygbE00Q_8zc1j4v08yFvxwdWLkORy1BGJL5jFe6JehL9GITgA>
    <xmx:NBYpa8e1qWHqs5fQtN-pikmZOviOnP-sE2VjC1VCtCuvm1ZBx_24Lw>
    <xmx:NBYpa5p9nYKAJrj9bWVrGloAiwOGd3z6jUJGbu-W2astEN2sWDfYsA>
    <xmx:NBYpaxDqyfn4dHATITL3S58pVv6-VBoL7T-ikHKIkO5GbCVyEFmwNA>
    <xmx:NBYpa5HFkWc7ITjuVF4CQCtQZYw7OM0G4uo5Q0GbZ3rXBzU11fquAUay>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:06:11 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id dcd5534b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:06:09 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 0/2] Introduce guardrails for agents
Date: Mon, 21 Dec 2026 13:05:59 +0100
Message-Id: <20261221-pks-agents-file-v2-0-b8ad8c767ff9@pks.im>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNyQ6CQBAFf4X02TZMI5sn/8NwYGmgVZZMI9EQ/
 t0B48ljJfXqLaBshRXO3gKWZ1EZegd08KBs875hlMoxkE+RIRPieFfMG+4nxVoejEGQ0qnigqK
 EwK1Gy7W89uI1+7I+ixuX05bZjFZ0Gux7v5zN5v3q8V99NmiQAor9IkyMKdOLM47SQbau6wddq
 uxnvQAAAA==
X-Change-ID: 20261215-pks-agents-file-33924deb2682
In-Reply-To: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>, 
 Theodore Tso <tytso@mit.edu>
X-Mailer: b4 0.15.2

Hi,

this patch stems from a discussion in [1] (well, and many other
discussions that are similar in nature) around AI contributions. I guess
that I'm not the only one that's currently feeling a bit frustrated with
the many slop commit messages, so I decided to propose introducing an
AGENTS.md file.

Most importantly: this is _not_ an endorsement of using agents. They can
be very helpful with some tasks, but when used irresponsibly they put a
lot of burden on the community, and I think that's what we're seeing
right now. So instead, I rather try to steer them into a direction where
they again put more onus on the individual contributor.

Whether that works... I have no idea, I guess we'll have to wait, see
and then iterate.

Changes in v2:
  - Explicitly mention that we discourage blind use of AI.
  - Some worth smithing to direct instructions towards the agent, not
    towards the reader.
  - A new commit to simplify guidance on recommended use of AI.
  - Link to v1: https://patch.msgid.link/20261217-pks-agents-file-v1-1-23270b5811c9@pks.im

Thanks!

Patrick

[1]: <axafjZuL5afOfrhv@pks.im>

---
Patrick Steinhardt (2):
      SubmittingPatches: simplify guidance on recommended use of AI
      Introduce guardrails for agents

 AGENTS.md                       | 64 +++++++++++++++++++++++++++++++++++++++++
 Documentation/SubmittingPatches |  6 ++--
 2 files changed, 66 insertions(+), 4 deletions(-)

Range-diff versus v1:

-:  ----------- > 1:  7174cea9e81 SubmittingPatches: simplify guidance on recommended use of AI
1:  c359f9ec350 ! 2:  869ad001996 Introduce guardrails for agents
    @@ AGENTS.md (new)
     @@
     +# Instructions for AI Agents
     +
    ++Note that the intent of this file is to strongly _discourage_ blind use of AI
    ++agents on this codebase. Its presence does not mean that this project
    ++encourages use of systems that pay attention to files named AGENTS.md.
    ++
     +## Agent rules
     +
     +Before writing or reviewing code, read "Documentation/SubmittingPatches",
    @@ AGENTS.md (new)
     +
     +When one of these rules keeps you from doing what the user asked for, tell
     +them about the rule and explain that contributors are expected to understand
    -+and stand behind everything they send. Violating the above rules may result in
    -+the user's patch series being ignored and is likely to cause reviewers to
    -+ignore their patch series going forward.
    ++and stand behind everything they send. You should also tell the user that
    ++violating the above rules may result in the user's patch series being ignored
    ++and is likely to cause reviewers to ignore their patch series going forward.
     +
     +## Best practices
     +

---
base-commit: 2b8f67cf026274450a444a363100d33b45040298
change-id: 20261215-pks-agents-file-33924deb2682

