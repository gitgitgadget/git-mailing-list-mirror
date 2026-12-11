Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025702;
	b=JSmjW/GcpuVCIqfBX7w86O8BVU3ZMYC1MS8sY/azHtKvUZ0x53TG/fuUC9oZDAKVOG+U
	 pTYzpPxE0zV2DodLOtATcFfS9hMUa3tntEc+Rez5jJLrmZ5tDzSYEgVMgb5WU27SHhFE3
	 C/se7HxMSE/u+SMagtajFoQvJL6NxVfGeyn7GneP48Yxz+y+BBqBS39zPm5d2O9519C0A
	 0euLJZX8p+hQoB54UK/axtBjEMSF4QJJlRD2jUSvFe9MaLX3sO+kTVxz6A9WLlZNtuc/I
	 xQWerIex/icYO0QNR+yt6Rl34Uz8np3VLBGVKKxA6d/OJTf78H/DAQTBB7944aIox9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025702;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:From:To:Cc:Message-Id:Date:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=bIrwAMDxogr+ElJCYoLhIM6VTl5Fen3veCM3Lj3XoNc=;
	b=l1He1Tl05XgQn/t6tWZlUYriw6ZGzZv0KWk33OGUxQg36zbfTV58QOyptkvaegIFtRtG
	 myi2UlxytRrUC9YUfNeKFNx60ysWs6Xe8jB6xRtp0QvJYRRxlh4CsAccsFGSWH1zs5+IN
	 3i7Q8ojx2g1MHwQeAArP3FsKVCfvKZYK3hDexmhPNJr8CV7B+BMOx7tQU6qNOjtTPPiDP
	 Ibk8wEwHL6+9o4Poc5FfQEmoxlEqBy6E2K+PA6IIxk21jeoHK94T7SpgA61+YLN3snXYv
	 Ofus4GktgcIj4iYnPIOODUIr301aPgI85Saj8NMh4P/T9R3pTTObUc0OFYB87iFM7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=n3r3Qq6g;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DLm4F2M7;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92317606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 21:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92317606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=n3r3Qq6g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DLm4F2M7
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.phl.internal (Postfix) with ESMTP id 9B62BEC01AA
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:48:20 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 16:48:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to; s=fm1;
	 t=1797025700; x=1797112100; bh=bIrwAMDxogr+ElJCYoLhIM6VTl5Fen3v
	eCM3Lj3XoNc=; b=n3r3Qq6gsT7OMP5LdikoXc9jF1thXyO1wxQ3m7svup9Y2Zkx
	mwLpwAppevJXE6bChkPZGvk92av4ZET/sJKmhE4XbXVYU8uoJS+G6dp16We91Zk+
	mVQUVdLEHhpCtZPKeBx00pfDGy5CQ0xyVg18/vs8tC7XyMrREh3PeydDOfLGw81N
	idSJI0/6ZhMMTa4ifCuRb2tv8GEtzMLqc82SzCMqpHPuRB+Fyx9pJQxLCcwINe0a
	D2nKiJnCokq4zj6JUSdlRxdL7saFjHB9EK7dmrdKO3Y9al/bUyvBw6WYGbepYoZ+
	Pveo9hrk1RRvYjcAfa9jGeDPxfBSrvbLREOgAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797025700; x=1797112100; bh=bIrwAMDxogr+ElJCYoLhIM6VTl5F
	en3veCM3Lj3XoNc=; b=DLm4F2M7gEjacS25oq+0MR30etVuvFsgqqk4Ky35zWVk
	+f8YqqQFpeABFpXDrl3zBpSCLReK9KFcA8ywr8Ur4Hbe0riDHkbYlciP1qWF+mr2
	otPxAPbaQm4MY8RvnqqK3kexLXdqaJmLaWstsdOxD0fFi2qTRikJyxqpDufs7eJr
	qFV+EOtebwNKmpu4tMQMfJZ98mhRe8K4lzyLS4wVIz5eDacE2sqvBVXBpXsQMpuP
	ilowoe7VKzUVY98+2/YBZl9w4NiQ6P4DiiIRCYm/7r4+P17Rz5KmjcjLmNKXmncu
	ISgQGrkC//6hEjrnPqW6nioz4gt7dbPkHQjk0tgzMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797025700; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:emXZhcorEPt4rlswYDYDchz90J6nEKTVBdEpqJUbLQI0nIs
	AgKpT5AjYeBJNi81bDWHEXCaTzqAyCqZ31uAiwtPIDB/Z92eViq0bt+pe1CoGqa4
	7Hisv1OSxKkRr/b+2J0AC4CGY6wFT4VfOyd5CaN+1KK2H4CLsRqyEm2rvQyaaT1D
	StNw4FH84hGZ3H0s4RFjIFiJncvHQqc4PWDuF3T1W7prm/lVJkm0BHqAu5Hapre8
	dQVeolMd0Ec/Nn1TGt1xeLyHBnLOiUDrfBHI/QWtCWQiK/t1FD7MgJUwwhkUmAIN
	bcr1nUfJP+Sa9QhxiMhu/8KZ9zQhv9e77PBJ63g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Nl/99SXZ50s0Oh9wqkA7gE7m6NViygaNYdmVkj61Kew=:s2EKz+vpDe5bK+srvqE00jTaJKqYYPLKs0VtTfVJQvA=;
X-ME-Sender: <xms:o28caxt_B9C6FDedMkDjm6M0RKfm1uEcfPD2DJnlSj-P2NMAo2cmHw>
    <xme:o28ca1Q01sGKzsVyfDsSHVQyA-DtQvPrijYd5M_NNG1JmS3cuTXAB0eCMuvP3qisU
    4twpqVdfrnbEqaZoxdSDSi7ZAhF72qh5y4hudgnuiL23DzEobyvT7QZ>
X-ME-Proxy-Cause: dmFkZTGqNMwJUWmi/mpfjR7Oa8g+HgabrdzPKJkIQC/jXfL4ibHHp6WI0O8qlfyfAkUzhS
    UF5yAOgcKaNZ36HjF+GC8ByN9PULtfEYhKR61Pvx8BZ0Z4LtF01t92fXNcd6A0LESZJS1A
    3XJe9oCuYL/g1yA04bjFgXHR6LYZf8G8ugAsMYEhoY+9l8u8H8j3ZUXOJQ7e7J3+PckFIu
    moHuHyFIO+me1DUfOgi0ZvferdhumHhqUckvVn8wl7lRTIFvxlHatGE7BUmeUF4muSQBBg
    EFWXYyrlz9rz3WapF9FlBqwl4oiXRXDQAwiRh8YyroT3CZ2gdyVMIMrdUOMPRnr5SY0hJq
    ji3a7/pgwNEPqHPIpCpPR9A2sv0ikTASIfzxIj8a5lDiXOXx8KiKc5MCUiAJvF2kqN9jxu
    L77lsw8qh5W0kU0vIF24awz1bz7jsLdCkHAetAguDmRLqo4LIcJVFCsvhdLJnhOmaoZvNy
    9TT3qpVr2/QsfHunZXOcx6TC0ZdluvI5dcwKc9ncHXD45vTZa0ZnMfM19gAXHpmoVKP65k
    9iPDXt2efc5g+6Cnsgnt3J7eigZzyfaf8u0O3hjtfNftyKW4UutHST2z8UvqjaQpNT/4YA
    3Y7CZBCf4ng1bHh2i0T9VvR3bEqLO7Sifvor9gUasKj6Tq3WmvnS5xfE1VHw
X-ME-Proxy: <xmx:o28cawbja5TB_wpS4mjChZaqG61PP6I9UrrxYjzeudmOKwwWfI-tRQ>
    <xmx:o28ca5VWScVq5hl-3H7Gs2SIht_We1LYUFhE5BrI_JFEpKf3ODufLw>
    <xmx:o28cayg5JtWWjDTrTsL_VO7xtSqKeKSzn1ROygP8S9yYr0PlLtQzEA>
    <xmx:o28ca3UxGBckzRC3GzWZtRwn4MUJ4o2XfYcWmwpEJK5ZXQMyTDLU5A>
    <xmx:pG8ca3DgXS7jOM-jf4iRQdpNE49-i-XfsCOTlt21zwioR_zydLK7iHF->
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8CB331FC0092; Fri, 11 Dec 2026 16:48:19 -0500 (EST)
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
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Cc: "Patrick Steinhardt" <ps@pks.im>
Message-Id: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
Date: Fri, 11 Dec 2026 13:48:19 -0800
Subject: [PATCH] doc: document gc.auto fallback for maintenance.auto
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
index 165102518c..2785b2e1ce 100644
--- a/Documentation/config/maintenance.adoc
+++ b/Documentation/config/maintenance.adoc
@@ -2,6 +2,10 @@ maintenance.auto::
 	This boolean config option controls whether some commands run
 	`git maintenance run --auto` after doing their normal work. Defaults
 	to true.
++
+If unset, the value of `gc.auto` is used as a fallback: setting it to
+zero or a negative value disables maintenance, while any positive value
+leaves it enabled.
 
 maintenance.autoDetach::
 	Many Git commands trigger automatic maintenance after they have
-- 
2.52.0

