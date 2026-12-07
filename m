Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644760;
	b=xpHv+U6skcQem6jTsXFymet/HjvhpzJXB15j8VSS8XW83gL7JoCQno/J6Cd3gDamMlen
	 YU+yKdIFnDdPZRYh9mFKrjyG6dDjYwn22MfLeANxJMvGQLlRO83dsbzY/Q1Rj8YbtJmnT
	 IMtSTcN25zfyzJzSqLpdEds5fKb0pW5kR2eypzJfhO+tDhcUPzjy9dV14jKmnxUnNPNlY
	 QfwJv1pfzvyR5f/+AUlKS6peNtAs5NoaqBqERyBgdacHs5+vstpSuihJvpe3+ILmgL7bD
	 1YZP8K1fHZYoIUYusDwh5W+s8C2UE6U0DNfl+v5SQ6On93vGxYZosGPECRFIZDlFv4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644760;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7NWApFcKO1JilRNw+SUxpBvIkoqFbX3bjmmoZ4dhrtg=;
	b=OS9Zy7qcYaOCdR2tuW1b6lB1pULST41Ptvh1bhhTWNGxroJgKYcKO59/KzCeK9IBx6bJ
	 9Fajcqsei006oEtYwMeXwVHO5U/kw4wh4cofzUMvQtNhUTJscKnD9hJark9TChyzKulu1
	 D+qTOZ9CzSiekOmE1gt4ruveCEtZMCZrhDkQRzNtph/EyZWz4pxUH/4iKtpqYOgO+zIQe
	 cySkfQP1BP238JybQ4pm1xJuxQYpd+U3RjMVt3hl3Txs3T0A9dY0KQDkIw59alesPu+5L
	 uP1pmNu9CrUxf1JD0kL9CaX3BbuVg2mRhIFZ9G5M3gNUJcfLE/OhOs6mCSWD09YqmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FEfgtieC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C+QN5yYG;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EB8606BB4C
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 11:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EB8606BB4C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FEfgtieC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C+QN5yYG
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id C5E601D00296
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:59:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 06:59:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796644758;
	 x=1796731158; bh=7NWApFcKO1JilRNw+SUxpBvIkoqFbX3bjmmoZ4dhrtg=; b=
	FEfgtieCPN0NJfKlQx+ZiNLa7fJbpxDA9XRYcsBE0adWzmDkjncyFINf5QE6cFcV
	+yUu7YBgQyMjFBKyb92x6Eshhr4k/uYmbzMgq6Ch2VwjpLiIXYTrUgGPGZDxsMNR
	rf/9TwWx8UgbZU0tnLDIrG9FrSBiOJvAixTove2ZzladzlQba7Y+bOLxOq4bX+lh
	6ARNNAGpAuNRUZNy4nYfrSiw8cSSltDrhDrQXKzZbuX2P6JfD7MtTnVRnmJsjqp4
	q2m+p7lrVmlqV20WxxLDZ2O5gyZr9Eg0yCxnfukrGf52cBlaRgkFhgINrvBPXgAA
	ymzS3H6H4XFOsSeyzjk3cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796644758; x=
	1796731158; bh=7NWApFcKO1JilRNw+SUxpBvIkoqFbX3bjmmoZ4dhrtg=; b=C
	+QN5yYGgDCcQZYrX0/pawbWXB2q2Z2tdXTmQJsvREE/Dt2s6xEN41yRaSAYm/yl9
	3RL1YoWTe89fIeui/YFpwfDH8Z4TpF6DG3gtRqF92uGcog7kcgw+cH5ibp/I9oyM
	8wbzC3TZaPzjeRo44+Ab0VVQDuXNLTc4mgVVC+8PigNk9CF1CHoFwuSS1URZVeVR
	4mqAKYieWwrrS+PWcRmoc1tkruHdV9e2a3KZG9N4GeOZEyeCTBvUoSgvRHNsO90L
	aK2zC6WAqISzrlPUEGr3DaGx4UjLg4IjG3toCQzZUxc/dGJyAaIwNQQgmdl3sikL
	JqyU/TJI3Jd6dkkyM3WVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796644758; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FdxOBB/MzqRKCz5POqRsjFIURtrP1DVMnUWNTK0jWOamKNM
	QduV7Ebc/D8C6B+KBo05zkmxKkALLJAlMllHXMkP8kjpOTts6ErzgWNJ25n0ZIqz
	q8SeU3uutdgqA11pLP7QriXQxbslTZqEVSLlza1GJvK4Qj7Dt9G23LKvbNFcSjZW
	RhjLKgz+XCIBM8HXfPsCmUvjNRi43ZCaMOpfzSi/cunMCigcFjc5Xu8m28ZzqUdo
	1AEhvD4tiQII8IvUD/se/zcVmOkBriPUCurYyskgT4T0+H6AoNe3a0drGGbscrkm
	qfcnEbDg2d8wsmuPOBU7MGf/sfUxq+g5SYM9eBA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QDLccwJQIOhZ/PV3iI0xtnch2T6YvTsZYvo9/4O3vDc=:DRb1DexTv9a/C17R5bJ0/WUth/H4/W6s9cZFtf5Bot8=;
X-ME-Sender: <xms:lp8Wa4040kcw1a2kXDndfAl2frJLc3qWOZWfivmIw02PudsaLvHc9A>
    <xme:lp8Wa6i5Ho1MATCUgDa8Z4jGbNCrkcF9yIKdu_Ox7tQTYyMfzReWWaItnwhQq_qJD
    LNLJKre2l7HGBsOQFScrk0XzXAGz23vUb6xPywCJe-qhvrnjxgZDuWu>
X-ME-Received: <xmr:lp8Wa-QEQLwdg1MhdVsb2xStWlndAhkG99retuCjS6IcEgm7dIPGdQ>
X-ME-Proxy-Cause: dmFkZTFI6YtoKfAYFYZml7euYPGHcJ/DiDY+T9XSukwlVyn3e9GMq4R/ca2a2u2fezi2bA
    55NoKKfmCRiYjQKW0a6E7TBMyn+THf/UR6M4LfPHo/IX7S8CmQCla7BsH/hp6AlkhPDKJS
    wYOW6l7VI/umhg90e/iJ3eAE7WQ2c9xPA3p468YXgT7nY/t5N9vQ+YAic+3tIIXwH7aXp4
    3ckrBhPrsqH8W40VSQCcLZo6Ilo7MikUpHcLvR07CQhHKmiuQC42YLz1gEC17GdrDHClJn
    S/r+kp6BTpglxVkc6xoSZ88wMzT2pfLZUdOVEEI5RLdjsI4quEo1AhFXaGK7qz8Nmxu9ZB
    qXNmkK5QjaclJ1EXaeO2J7EIuy1jXnV9yWWTZ+YxkOIH+N4Sm60wYHqxl34l8+/HImreM6
    eS6iQ0E7Q6KYlRv9A7BzfDi+l5PIHszA6hNI9MYOPzzXAK3nOG1NX7fJyh8u1CVm7SFs4P
    Nz0ncxk4fltl2g/huX3L66VRSeMelEe9yVu5wRbeDSkIT+9DvWP3GjTsWnoGVdxoG58jOd
    HtATGB+KK6su1AikkuvrFmY4x5vu7qr/ef91zsU3MNRt66YAkXzNbeHTY0WR3sAbMH+HO5
    30gWRaWgZAk/7DyvfpWUkC7CgpO6OpZxjmXf549UxkZHAVkDRxStfOW9CNBA
X-ME-Proxy: <xmx:lp8Wa7hwoc5yg2nAf_buYcDjSSF1WUuzJVMbVuCEmuiX7fG4R4G8_g>
    <xmx:lp8Wa-7JA-qiLBoSlvmvSajNRMi0Cz3JEK3zaQ6ILPNL4wBPDffBjw>
    <xmx:lp8Wa4BPAqExsYs7jhp3HDsYVSSvzjZr4aAVGtH3oKCM4EZnlW_ddw>
    <xmx:lp8Wa1bjO1nm9Uc_ZgvE_-uNrg5_DUtdqLNzfAX32VrqUBccJSjkdg>
    <xmx:lp8Wa2_sK_cv4jPhj86sUYa6qlIN_CoBKbgMw2E5Gv3IsenAP4w-PDvX>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 06:59:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id df4d1c0b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 11:59:14 +0000 (UTC)
Date: Mon, 7 Dec 2026 12:59:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
Message-ID: <axafjZuL5afOfrhv@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>

On Mon, Dec 07, 2026 at 10:40:03AM +0000, Onur Gündüz via GitGitGadget wrote:
> From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>
> 
> setup_scoreboard() initializes the file-static suspects slab each
> time it runs, but cleanup_scoreboard() doesn't free the slab. The
> only current caller sets up one scoreboard per invocation, so the
> slab remains reachable until the process exits. A future caller
> that sets up a second scoreboard would overwrite the pointer to
> the previous slab and leak its allocations.
> 
> Make cleanup symmetric with setup by clearing the global slab in
> cleanup_scoreboard(). Each final blame entry holds a reference to
> its origin. Freeing those entries without dropping their references
> leaves the origins reachable through the slab. Release the entry
> references before clearing the slab, as blame_origin_decref() uses
> it to unlink origins when their reference counts reach zero.

This reads very much AI generated to me. It certainly has that feeling
of my soul being sucked out while reading it, where you're sitting there
completely empty and you simply cannot comprehend what you're reading.
There are words that read like they should make sense, but somehow they
just don't. *sigh*

By now I can really only give one recommendation: keep your hands away
from writing commit messages with AI and write them yourselves. They
don't do you a favor at all. If there is a language barrier, maybe try
writing the message in your native tongue and then let AI translate it.
Hopefully, that would result in something that isn't soul-sucking.

> diff --git a/blame.h b/blame.h
> index 3b34be0e5c..9c0d37b432 100644
> --- a/blame.h
> +++ b/blame.h
> @@ -180,6 +180,10 @@ void init_scoreboard(struct blame_scoreboard *sb);
>  void setup_scoreboard(struct blame_scoreboard *sb,
>  		      struct blame_origin **orig);
>  void setup_blame_bloom_data(struct blame_scoreboard *sb);
> +/*
> + * Releases the global suspects slab. Callers must release all references to
> + * blame origins before calling this function.
> + */
>  void cleanup_scoreboard(struct blame_scoreboard *sb);

But... this now reads as if it was only cleaning up global state. But
the main purpose is to release memory of the scoreboard, where freeing
the global state is just a secondary effect.

Patrick
