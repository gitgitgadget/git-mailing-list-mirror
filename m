Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892687;
	b=D9xLZA381mGr/RNmKWaGA5bJa29UTkT053JlZUHoG40f7JTv0PC4As9IEoSu3waGTGWL
	 5Qzc7jH4PObQKU9Rqa/CG9hw6Gtet5W7QUSAtramlUdysyYbkV5KsGNyfTt6SVxICrUuJ
	 YIpfwJv93iq/1bI6lVWm10sU3Lv1Uij8izxpNlJ9uyJM32Ur7kJuieAxM33rX0u/FegCm
	 wYKw6ozEK0fa510CnACc+BI/hXXAcAAHfGLaGjRm1/E12dXAPn/H8TIDaz/nMuQc88niM
	 jIfZr27klPdP64fhm5UD3GWL8Uou0UVVlO7aq7w6d4l4i3e4xF2oQty951Rp+nYmJRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=DuNFIvgg2k7bsF3m1Bh803194VF1F4L4ES6/K9eiRk8=;
	b=Cnzqrap7xMlHdqk/PM8QxzjzX2yPvgbjfVofzhg8XtwjJYa5sIt0K+LLodFGw2ZZaanb
	 UtY80guqYm7OXebzR51yUHhJMB+uX6CZ7M2rrUo5jjTBJKMvf6tkzwqMZQkagpjjKRzxw
	 arfqAfNocp0f71npQ0NUbQ1bkZxxibEn5SNGVXGPv6XaWxhCX3zyofbhihaHXnx5drnn3
	 8M4Ce5QdUwiafbw81FKVZLs14TYOVVPayTdclfnBC8cVbZdLnQKER215V/r8/7e8+uDMU
	 GtMvDMhP5g6KtJ7tJP0MBPCMXypZcD2bItD7QHrVAK8blA15wvLE45FY66E52tOjY2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JwdwWYpT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2ESp0uJb;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACAD606A336
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACAD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JwdwWYpT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2ESp0uJb
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3665D7A02D0
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 17:38:06 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 17:38:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797892685; x=1797979085; bh=DuNFIvgg2k
	7bsF3m1Bh803194VF1F4L4ES6/K9eiRk8=; b=JwdwWYpT4EhzJCsSV/rZpe+UlR
	PKT5co6n9DoDKx6VFvALypYKVfkwudzjgpWDUpj8qO/WUWvZqpFm3cyNo3e3RgPT
	LZkhMhOsUu4F83Fv31jo5lKQN6OVU22OA5p6eKuJqxWc+zcHzHVvwLGk1RTLa8+a
	D5mog0DBCkbN2vWH1eQQBTw0j7bw9sSd6EmEBwNiDSZVC7+7OEAAfE5KunaPNxN6
	8NmjffMRr0YCwBbttKZeUGO56civTpfuIo6FAM+2y6yTMwGN1vrFSrI78cPKEkZ2
	TmJd8H+RAs+xY5OEGq8lfG3h8Uv5yrbgFaJ05sEOUagrDRTwvT0DMOA0BZWw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797892685; x=1797979085; bh=DuNFIvgg2k7bsF3m1Bh803194VF1F4L4ES6
	/K9eiRk8=; b=2ESp0uJb4zxfDtSXtx3xomKC9/VaOwgCX7oWKcgkJeRiyAq1jXy
	btg4eMQImDwbHXz5+qvjake60Wwo/R31vwC0BDVsJrHHB78zma7NTPyUefNdO8wa
	s6RrMz1W9BJLJXoLBYUE4vQpAkLaGskXjPjoNp7WsyHZ5pKFrPBMp1P6m76gaPxk
	tcCWxh8wyL/f2w1HqoLWhT7Eq0fTs6KLEC2Dts8xnyN8GyppPjSNPpF7oLGfveqd
	F7yzhM4euwt4VyWv01tEy8z9g0N7XKTm5GpxsRyGRFJcWkTIKIZrvYzxy1wfXctc
	GS/uQydHegkHCNecFUPMRvqooICXCMgaWGA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797892685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:dJSIZ2qHI3qT41TP9tlZy9Vg0m0QbTasofjvmT3HcARfGL7
	zPZdbMVXa1FH9OhnAWTAS8mXLbRz/hiA7O3Z1leYvmqSdfLdt8eRg5GdWJ5PRxu4
	ep/P+ol3Lbd8JCuI/PvUcHiK3dwA2+HDznFNuxBTNRuinXytgDqW9igM1mLH5a8H
	18X0A6FzSM3gtlBnBafOkhuVEvWeBqoBaMo52JjGeRp2CJSKndCNrIlRkoNpNcVf
	x54Y6oefEzJaKzkS5SI0GPAmGe6ZaBf7a9HngS5L1p7onBLUh0yaAil7FDvcsJVv
	Wz+8G6tK5aR0U5mnt6A0jRctt2jXuOMbH2QhZWQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:BgfWbcSYbTZkSqem5V/bDzPiV53a37RnqT2CJymerik=:Xirux+E+ofw/+htI1UFkyYK6xAPl8oJcvEs3xflQEpE=;
X-ME-Sender: <xms:TaopazlAfwkENbCzqC9M7vgTzwN80v3h_dTIygS5NUQu4jDAH-j40Q>
    <xme:Taopa5ZuITSbntY58o5FY4KUEsEeopnpY7KzWxVJHyOLzZxrD931iSoTFzzeXuSMa
    IGxXbS0QRWbUdz-tkhFzALmHS2lSIhM_9mPxTJEQowoe9jpUIrPfQ>
X-ME-Received: <xmr:Taopa9Su_Mj27tt41qgKZ52NJalyNuSea7WYXWlfcr-7cgtiLsXrvBeseF_iM_bbK0iEkUbmsAo63xhS6_2ERJmNbQr7kZs4UA>
X-ME-Proxy-Cause: dmFkZTGBrQ/hHf+bTnRi0ag48T7FTtxHUs5YUTjy4+XiXr9MTd191xkhLsRK2diuVtUyE/
    BbLjlzzaU0CbIWU8nxxvsSXuLY3mO4h0klAfVRK/fLWAqQEmzKVmL96dD1tfovaEs9Et+g
    h+W/7lF3RcC2PrjrLmeC4OgI9UmLiO2J8bLDKGAfFqrrPZH58ZXxReR7VI0owP6cTZPU3q
    ZVcFtEPTrw4TWvrwsWwUdKy07Rj5MRroyPvd5tkYVPfcsSJ09jxtqvn1Y9cdYtcFFHO/lz
    a5GUlakXLtcj1IrKa+OMMJL125YthBfx7K/TuDfP/Q1EbSj+dNb820MeuICnDbnbkJKqMd
    IlsHjeq/9S9Y3TK8QCh7jz4otlnq82kxodDu+hV4jlXczRZV239M5VyqzqaULFa+upHmz2
    GymLgcNrX24iDva+hJ5kPErRAr2BboL0SINd7UxjqtP4E1F1Wp9nwnj+ky9EvQvnv3RqMI
    /W7kxzPZXTkIaNCUk4viXCq1KMNgt5klvmYqbL0zYv7ldQVsqdV+e293WUTCEizZP36A0W
    rjZ7gsdXfIg2PApLI4wUM6aW1Tagpq7wo2fZK7B48lhKi6n3cuG0oAq/+GsSXxDdDAYdg+
    93bxj2/StpssJZS1N4C+8hWIB87DcFTpmTTheSEK+/oMLfqUuAhpQafmESLw
X-ME-Proxy: <xmx:Taopa7udpalZBAMy_sHWt7AVe9PiE4CVMur8A6WAoMk3-psIcM9j0Q>
    <xmx:Taopa3FaHhtjK6sVlIVh196axhvSELs8sEYQrYxQLyDEUouE-yQNkQ>
    <xmx:Taopa0y--0CZ3u4KBOTiBlSwAsqBphjTFsV3X2J5g3yjD5C7Lf13pg>
    <xmx:Taopa51KP_eSOLJ9sv8R2urxtnf-qH-Q4H8vZoZqe7NcRfr0CY5zHQ>
    <xmx:Taopa248kg7-L_3LQ_pOQAyJb1Av3qYeakeq_-A_SpPLsATSSdF6VSdF>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 17:38:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  "D. Ben Knoble"
 <ben.knoble@gmail.com>,  Phillip Wood <phillip.wood123@gmail.com>,  Jasper
 Mayone <me@jaspermayone.com>,  Tuomas Ahola <taahol@utu.fi>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v12 0/8] branch: add --delete-integrated and
 --remove-worktrees
In-Reply-To: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> (Harald
	Nordgren via GitGitGadget's message of "Wed, 09 Dec 2026 17:28:55
	+0000")
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 07:38:03 +0900
Message-ID: <xmqqbj6e8dkk.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Changes in v12:
>
>  * New commit: --remove-worktrees, with -d, -D, --delete-merged or
>    --delete-integrated, removes the linked worktree that has a branch
>    checked out and then deletes the branch. A worktree that git worktree
>    remove would refuse is kept along with its branch, and so are the main
>    worktree, the current one and one in the middle of a rebase or bisect.
>  * New commit: a merged branch that is checked out in a worktree is reported
>    as Skipping 'topic' (checked out in '<path>'). It used to be skipped
>    without a message. Jasper asked for this in review of v2.
>  * New commit: --delete-merged and --delete-integrated list the branches
>    they delete in name order. The order used to depend on a hash table and
>    changed with the set of branches.

It is a bit annooying that the scope of the series is ever extending,
while nobody seems to be interested enough in the topic to dedicate time
to review it carefully.

Anyway, I took a look at one of these three last patche that came as new
patches in this round.  I didn't look at the other two (and I presume
nobody else did, either), though.

Thanks.

