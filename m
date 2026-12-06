Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599762;
	b=PFdw95VVSmlTD/MDO7xzj4tul0m5ho8Qf2PIeaiwUlstDfj/JqH2sx5nW886K/NMjK+z
	 jCsAxVgrZBeqjjFHW/X2Rl4MPTSKlEWWojex0ZMnM5tY5yzsH87wyciUyOTarqoopNH9V
	 ft3XXSS5Px7AWUcI+GV0mQC4qltxxTiC863XJ1/DHzft8/EU8QNEzogTqs7N5D2Ue3KYS
	 UCVH6lLQGglwykyWk2urMjRnco0wNB9XVggEIxvMh/DJDkwfZRUvb4jkO/ISYA7MkZ3FS
	 YDdDxm5duVy80FyM6qgObk9jDM6Yt8LvOgyXfQMsRuj5LI4EKU/AA8YGCHeDjLIdsTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599762;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=u3RRKCEn2en915rFTM3Vji2p8zjzw1Mny1C/HwCjKXw=;
	b=I/aXvv7/oYmO73+Naz8hZtZJH0uUwpP+tbpRD6YWsbkANltjDjW9OhyY6Z+zvxFYW2ic
	 qoriUu7AHaAlK7ClXm646tP8cHvrK7ccTFloFWpyInXC/tYJ2L3RExJ+0MF/DOJZC4gFL
	 6lAidM4vHBNBo9QPITny0AzJ7f9LZWmgleBy1/BgZriViZA+9lhTcAuCQx7gQddEAGg3M
	 5fRbcIrqUIlQdZz42zdh/W08vwcSzOfQkd2dR+20qmhMrhkKhBuQpDZsyLnkuevVd8QFi
	 T1kdmuQjjeyeNLt44NpPJKtf4VNCVTYB8j3Vtp33WJgnxo6IPV8RKxRVInsFmC/uFcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QC8rpo8L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sJdgvQ7b;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86C4606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QC8rpo8L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sJdgvQ7b
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id DEBF0EC036C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:29:20 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Sun, 06 Dec 2026 18:29:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796599760; x=1796686160; bh=u3RRKCEn2e
	n915rFTM3Vji2p8zjzw1Mny1C/HwCjKXw=; b=QC8rpo8LEqy0e/fWApcZHgRGXG
	skudN8dCmaTVRiauJv7UV4b+x/xUfnL1/CWvviD9U3sq2YYv1uojxM2xn8PIa+0z
	HW+Eo36ZL0mwytF5+1Q+0bvKvF+8kd/dChLvh8lp/4ERYYRzFMaNAygiA5bL8Hil
	MoHh1/utt8gFY0AL8jRm++BGlWqMBQTEMiKK1QmuTOext94jlN/FtCz3asT3lZ9/
	HDxlltoCmx9pQk8d0tSRqBgp9Wkg9i8CtPP5yL1kj2mqppJZ+QPyziGYcfcbXjl6
	lVyWq25VoLVzNtV6KqZ9vhCeb6R6wAIOZrDjaLZbWgZHBx415+YTyiiYxKiA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796599760; x=1796686160; bh=u3RRKCEn2en915rFTM3Vji2p8zjzw1Mny1C
	/HwCjKXw=; b=sJdgvQ7b6lrO+THQbN+XP2AJPE1e5UXCSPfqYEkC/Ry06tUQ+wP
	9fz4EHCj435ZadFZSIS4u1GVvbN/d51SOBqkVMocPlMV3pHHgxHl/fX5YUGpzYqf
	+wKZyexC/51gPROKClj5K9b1u2Jk2DM8cfIKeV3CutfwswMpzpephSugUP1+vIMW
	tRBXi2R0cMJP0d69i1HUf4r1KYFpuo1i6jyIHonCNXo86PuFI+u0ZEklNHA6Tf/d
	SHi+JsNIQFSa3OaSV5HbAqPxkZqnSWFp/ze1EQjYmGLhJcOs/3vuxLeODdKsaSZr
	mFFYcPQz3Dv220bcyNfLwA4MF0VWD3KzHyQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599760; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EH32tgiKJyuclfe2f9N54Bgiw6ocCziTNcIuqpp3sPFSt7r
	+FWXjmBpEG7V7K1katW/hzj0gNKQ780h0tdzFGfq5PzxCBwO/J5Kb6wupZGLFEQs
	1+sn1QCA9A+C2qN/mAp3FO7dj3ZrgV+YphPctEEm6xjeiQCBgDaL1+UtvmydnO4Y
	JziSvoNF5MljMTdakdT5yxdiZAP35m5cDvGx3stYCCbPjjjA/56topAdWbuCIEb/
	RaErrga8Xt+ZbA00m5GdHqlNrgb6gp5GeWo4KEvK4IRepX4WylCulriB2Y/MdoXO
	JKMx46FbetYWx7D7zVHo5H1oXh1jfLcNtp6c9yg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:G7+/HNIrsy1QVD9RZHTO7++oIMDpj4Znrid4L3KZ4+s=:+mNJDMgalvHzNaOp9KeQCQCJzrlvviVUvn3Z+Ognzkk=;
X-ME-Sender: <xms:0O8Va1aPBaZWG-Z55ZS8vucjb29eU-dRqPA_GrK4HdaInO4IV-7fHw>
    <xme:0O8Va7dG1vQjQ5gcN7yGWV6LW_0oS06eGR1_p3SrIe57viEpj-OAHSFRuW8L8Q9am
    A4seB2vliuMl8mR-g8dIoa2O5ApJ3sSzV9X9Ri4Kuwo0C-80XKKnh6P>
X-ME-Received: <xmr:0O8Va-JDBTnf_WHH8sydL4axGaCeV1POa_sT5TfSbr7mrjKjQ9pZR8g2mViZuyAi93NjD1W5OR8Up01-h4CRgceZyULvNSeRzIKH>
X-ME-Proxy-Cause: dmFkZTGdq/wTlxli/lVfZCxdbYj1IALgnayfmppvmdFGqwPios3CJdzo/lTfohDXQo5tP3
    SftPC0ZkN2qTIpmpHjXms3nfuV63hakSDRsULAopu8rN0jTc9XThqvyPQwBmrUCSelRbUB
    bTAsd8LOHGDKTMWBUkDirrxdCdJmhVdnxeIwxN6UragWsINNmPGPJKFIXCwhKv3Xaz+Wq1
    yzz9ieps97glwlyAiTMgUlpaRDvzNGKMndqj8/jg+pW373Jh7+XECrgbuqi0K+G+r/BmW+
    kjeNFzfxJV8wTxS1YDiTUVAbSKY0YXE1/h9nWMQmgInhx6ErgwTYzaXeDGtFD9tgK6nRf2
    pVlRO+bnAlWpd12kePNY8bPM8MZWhNJzyemysPTU5/kGQi6hS0ge3S1RTNNz4Ew4HUYlAQ
    iRKjnqn5lNFqYoMw96YzXJKwfcYrzaR9zecMeVKMWvKRKlV5reb3Acmu+AQdXigG23Atys
    8m+zW1b4CX+O5cEtxeHRgIGBVcJi9zLnAYkgECDwwJnObVHw84nfy/QzwlaJpYNi6L/u4M
    yozCZQfi0JsDiR7dJdXOANnNuQ5lvzfpvZqQ5O3cyY3SSoVkEtJd0S9xfXucQY19iGOK2j
    sN69rh+LGeNq9UueMWj4TfDzHxd7KCuQ4mH/TXFOarcsCCKj5vc6XdI66Cjg
X-ME-Proxy: <xmx:0O8VawIRfAciPVCjQr6fz8j5hzMZTC7JtXaMjgYNmwCP2-bx1Dlfpg>
    <xmx:0O8Va1WYMTkpLDJ6oNY1abq74EAEXh2RTcb7JQLdamP6uYEkIYzMIA>
    <xmx:0O8Vaxk4Du6KDHLdaKrsJvTJXJyqlwgGbmawkQjmlxahYfl-RI2r-w>
    <xmx:0O8VazmpQwpNbPXgfdPDeNMKBBAFsm6or-Uowa8gzVbQJRWPhZqZ_g>
    <xmx:0O8Va_bw3IKpTSE_aN33WZBRxcb6UyT8y9RwTw466FnMyiipQljIgtAv>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:29:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Cc: git@vger.kernel.org,  christian.couder@gmail.com,  ps@pks.im,
  usmanakinyemi202@gmail.com,  siddharthasthana31@gmail.com,
  kaartic.sivaraam@gmail.com
Subject: Re: [PATCH v7 0/6] notes: start passing the repository through
 notes.[ch]
In-Reply-To: <20261127220445.45639-1-okhuomonajayi54@gmail.com> (Okhuomon
	Ajayi's message of "Fri, 27 Nov 2026 23:04:39 +0100")
References: <20261126213306.87466-1-okhuomonajayi54@gmail.com>
	<20261127220445.45639-1-okhuomonajayi54@gmail.com>
Date: Mon, 07 Dec 2026 08:29:19 +0900
Message-ID: <xmqqecbuc7jk.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

Okhuomon Ajayi <okhuomonajayi54@gmail.com> writes:

> This is a preparatory series. It makes the code in notes.[c,h] and its
> direct callers work on the repository stored in struct notes_tree instead
> of the_repository. It deliberately does not convert the whole notes
> subsystem yet; it does the bulk of the work in notes.[c,h] and leaves the
> rest for future series.

Framing the scope explicitly and listing the remaining globals across
notes.c, notes-utils.[ch], notes-merge.[ch], and notes-cache.c makes
this series easy to follow and review on its own terms.  The v7
cover letter is also threaded cleanly under v6, and the range-diff
matches the commit-log update in 3/6.

One small discrepancy slipped into the updated log message of 3/6 when
taking the wording suggestion from the v6 review.  Otherwise the series
looks solid.

Thanks.
