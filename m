Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025833;
	b=ZVQqMvasjnIIbKCnvGe2gIMCEyeJGAubC8Y4Mf5Ozm8IzdYsH1AmvhBebnHe0vu1mqOX
	 M53vrb5OnxTUrOvhFGz0l7xL4dqtlCNMyvFn6+NrggLwoVrJeWjc9oLCeTmItMXfRNLWA
	 guoYpIOueZZ0vS/d0X5nTJ0ibAZiXIGV4//eLOAPVteMO+Du+4hk9ltyppIPa0ZYpymcX
	 +cHX6xVY7/XlNjvOEgClQuOrzKcoBIllkpWpeuQY0K4D4Fk2OW3Rv2J6SeM70BQ3F07R8
	 IQlMMxPIRiPc6/iNoFS49n3hdSq6pjT3A7u16Wo3iBiz7TiE6lc95Fs9wSjkdOS8CIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025833;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=nP3v9l0v1etNmGMVBxe9akMlCDNIYuos2xehCyq8olg=;
	b=zoGBhZuOLnM8IbFTM27yiv+zSxGsG0I1AZgQ8hi/TVXn/8TjlJ2nyEb7ODcrnPeCD+wo
	 x2pAevSGSZexD/0gdVQJAGxPGNdWea8LN2ASWJ/zwh2akO8kpJrr6CCgqCW1w0yQ9T7bB
	 j5fcIAZYMOUaFGfj+0bEUFvAQCFZ8CVecMfygB0CDwfCbDDITGVo/qo6DJZjNHuWbiEQu
	 gc7EaZKKc1gZ32iO5GOXRysFE7+S9lEzzV899FhqSIuYhOcD/e4cafP27i/7s/4ct989p
	 R+F1z2Mo4h7cHOvn28YeDDmpqO7RKCWTVK10/rZEMsO9rlu6Oi4g7u9eEb/vj6cTT/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Z1b+8+qm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EH2fL58z;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45876606A325
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 21:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45876606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Z1b+8+qm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EH2fL58z
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6A1FA1400167
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:50:32 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 16:50:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797025831; x=1797112231; bh=nP3v9l0v1e
	tNmGMVBxe9akMlCDNIYuos2xehCyq8olg=; b=Z1b+8+qmkh7WdCZEwYeIOGLEbs
	ulDrR0IXsTOI7tnFCoGM1DdPuPCqBucWRviScsFTf7ZzuHnWwvn3+y/aN0cOx1xM
	dwbvc4/R+rh+zf0xz+uMRQy1ijq26Qja+MW7nUuDOaLpvb0VROzDLsQt9cs/AP8N
	DE+n0SUm9+6rvr8c83Qv8oeUuDW8GVzfVuM2nQpRCBRaVKnE38yeEbbCuxEktf0h
	SRn/hluGAKt7k7NKWKMSu08IOIaw/gxZw5JuDpVSLVd5n7Usm/d5Zb4buLI1pNmw
	T9AHJ3oLjxCyPTG41QkXW8BRmdXgbBfHKTxOOB1qBhc8g4PlhFxBdYOp8BwQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797025831; x=
	1797112231; bh=nP3v9l0v1etNmGMVBxe9akMlCDNIYuos2xehCyq8olg=; b=E
	H2fL58zplSmvu/ayayjRpskq/sklHxuzX/CJTjIqXHPHU2K1h2idTzKrvX3gB5B7
	N7SuDMTFkg0m+EFdgcIsVWzu4mfEi4FC8M2B2Z5kRB9M5WHJ+6uUt3Nt1uQKNS1w
	YWIAeOZnCxpaWzAQx9yOGeJO1B6SHxOMDwOkqsV4gu7z1IgNQM7sC0u7SkPOWmSh
	pJyioKXVUUecWtC3GzstaiU3YA+A9MNeLfbr6MIoVXpk4QlPUdlyPEl++a5Q6xiN
	fgtYr9Mrw97IWAFlCteMFej9j9q4lxLykwrrUFytALki09EZ+XM2pUo/NytmdqU/
	Wes02mM3KQzh+ounm1odw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797025831; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SFuHKeQQ7WliGPBpyWbSNbrcqNYBtKz3bhHQ12tmSIHEXuf
	RmiFlYLG7S9iHH+WztzncdTqE3PcZt3eTY76bsqT5Dg+m9nqXde14mTFwoQ0tjVl
	POTIuBy2JYFugSOHDroX0g2FItC7vh9BbEoyR/HD8zsalyFuyE79Yhy8S6uQllzj
	y3zRSocLcM91kjQBbeyMrTZrVk3r2bOK+yDe48mYLl33tuI0996V+vksog2mYuIV
	Gd8YJe2UTZPW2Ys7doj9LNTIwyyHRVAsZAAVP1W4Jm56zhvOg/RUikMMCC1fO+WP
	kbv51Yu9YyKUcMGcJqYF9vVXaYwK0q9JF55pSbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IUzq0NcD10YUOR2oLNPpIbXCVAftlM91vPeip/puxP0=:fRBpfyNzsEWpvY6U9Nn4TWGtUmHErhd/3cWpKCrfYTE=;
X-ME-Sender: <xms:J3Aca35H1uN8phFhJJnReq4VnGVCKlorV2wp0-HBJYSamc6cTui87g>
    <xme:J3Aca3t4Lo7Y-En2XsTR91GKU2TuDPzyMz_0Wuu1vKPIOixOv3-MLdDWMYgqoQJJb
    InQjc1hed0LE158f4VkMheZxiOVwBO2uAeJixHJJNOZcOsH5mVh2F6B>
X-ME-Proxy-Cause: dmFkZTEVqX8kIAGkzR2WESwOY2WZrO1t4HnpV+hk86O11a0dr7Y5U+DUdm8tmnfql4RKv4
    diWi4c0RGknUFZe+aQdSldyOHgyJbFliMleV6sj9Zt2qRg1kLOFIoAZffrhD+mY9ahph3i
    v6GM1aT3lDHLaGSSM2kIB2jfBuhi2ytbTyE6c32W+sEMPMpGJ2VFbLFmIJWOeJNg2x9Lt1
    vWakVPrpoLrqviha94ZyDg/vFHBQaS5eBO+qrtNqvqgUJk8eoA2WPmxbAYr8ZOzypC4yKK
    Ra1/gv4NwRfB5w2Arsvppn3T7qXK/SoqFtEm8nb953yoRC4q0JcGTF4n7NDOi+7hjFHXNZ
    iKy8DUkiVhooCDgABxswZnj++ypz88ep9gvmcKFRjA2C20JhFk2XpuKqx02Kra928d79Zh
    LK1+MrKMBxoShfoaXhiz8Rw6ORGnbefTWDR9GA7mftFpRSGdWIgONCXu1sUHaUNyWvxyV/
    uG0/bDdBOR9YTvk5oAweyedg+6Ya5XUm3zNdPvdAzUZYN9KCDsGoXaJwcKDRAuYUZIF3oH
    KzxJ+yI2eipwV3P4SsIftZJHJGG+wuCn7pxLP2LLTVjruUC1TSQ/pwIOrGHiA/glMUBuNQ
    JqalNjK6D7YhPnmAqnGS6vvwnPcXy8usYMXi4auz7nZUdTiaQLs+xj4ozwYg
X-ME-Proxy: <xmx:J3AcawNOm4q884icFjTCf5yjNashC2cbQzxyzurv5KWatK0ftksdsA>
    <xmx:J3Acaw8H5IUZ-burm0cN3C8JmzECcY-3f-kEfYldTVc_JVojw5Mb7w>
    <xmx:J3Aca94JgYxRVqSBdiQtYPIwINrqeKCnuVx3d9mfEIV5uf33fcYBjA>
    <xmx:J3Aca26lLj-dYhmWAXha3g6z77Yr5QbIH0jMFP30i12VJq2l_2ILsw>
    <xmx:J3Aca9re73MRIGI9KoCCvQJ-eTJHLNGWckX70LXkpXfKSr1Z03EeaSfZ>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 4BC5F1FC0092; Fri, 11 Dec 2026 16:50:31 -0500 (EST)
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
Date: Fri, 11 Dec 2026 13:50:30 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Cc: "Johannes Sixt" <j6t@kdbg.org>, "Junio C Hamano" <gitster@pobox.com>,
 "Birger Skogeng Pedersen" <birger.sp@gmail.com>,
 "Pratyush Yadav" <me@yadavpratyush.com>,
 "Marc Branchaud" <marcnarc@xiplink.com>, "Patrick Steinhardt" <ps@pks.im>,
 "Derrick Stolee" <stolee@gmail.com>
Message-Id: <d56c2778-8bc1-4951-8a9f-4c42ed5bb0af@slotsi03m44>
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
Subject: [PATCH v2 0/3] run auto maintenance in git-gui
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Replace git-gui's "loose objects" prompt with automatic maintenance after
each commit, as `git commit` does.

Patches 1-2 touch only git-gui/. Patch 3 updates Documentation/ and is
only accurate once the git-gui changes are in git.git.

Changes since v1:

 - gui.GCWarning=false disables running maintenance after a commit.
 - The maintenance.auto / gc.auto handling mirrors
   prepare_auto_maintenance() in run-command.c, including the gc.auto
   fallback added since the first revision of this patch (in 29364f1624
   'run-command: honor "gc.auto" for auto-maintenance', 2026-05-13).
   (Unlike run_auto_maintenance(), this always detaches instead of
   honoring maintenance.autoDetach, since I can't think of a
   circumstance where the GUI should block.)
 - Patches to git-gui avoid touching the rest of the tree.
 - Dropped translation file cleanup.
 - Dropped "remove Compress Database feature", since it's kind of
   irrelevant to the actual fix.
 - Dropped the scalar patch. Scalar still sets gui.GCWarning=false,
   which is redundant with gc.auto=0 after this series, but harmless.

Wolfgang Faust (3):
  git-gui: run auto maintenance on commit
  git-gui: remove hint_gc dialog
  doc: document gui.GCWarning behavior change

 Documentation/config/gui.adoc | 11 ++++++++---
 git-gui/git-gui.sh            |  3 ---
 git-gui/lib/commit.tcl        | 31 +++++++++++++++++++++++++++++++
 git-gui/lib/database.tcl      | 26 --------------------------
 4 files changed, 39 insertions(+), 32 deletions(-)

-- 
2.52.0

