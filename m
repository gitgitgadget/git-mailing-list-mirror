Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842787;
	b=e2UbVANgDHYcbZufUCxakB5D6OKMNohKtTPkcNmEL4oEuFOt7PS7Wpx5w2bFpX+BwoIy
	 /FueOnN6NRDGUcwAE9bf0UMxyrzzJTiXcfpnJ+aV1jyy7PtOOrVz1QqPgQOLPWcEGFM/n
	 gAo7r4Mp5DiDy4tdJmMmjaZOCbbGAH2dMV7qDGugKUeEVVLjsEvxhgjtoggvFjtImRdUN
	 oytFFMnM1lwiRvPVC8gF10n54dyXrbKV7GvnCZ84XhYq+uQcR1o3WGBZL0TvRhqSQMOro
	 mlcNcE5BFzJfaPOrNzIYgbE2ceEBNQRo+mMx/o166uhLskkp5jkiolUeCygGPkth8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842787;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GblI0FY3PIKgAoCgMCU+XGTblS9iBv3caJxwKK1F9xk=;
	b=GN8vqlTFszaJ6TBqD5xU32MREKqg6ppaaQlc43YKR501Ct+NkbufuemeTqCyd75l/E04
	 q4/qWs/CqFmn3ZfU6XpjESqgibkpuyMYaUK6/lJQzTOEYpzvh4t7n0ivpr5/fc3KRGOfB
	 c0tmBztK5n8cmL1Y47qbcjKp5mJIPV8eVvjjx70PMfxEMnHZRfHUigzt8azEwkf+dSDK1
	 QQj2QJJcLGONJhn5Lg73F2kuYEde8RMAPltW+mANA29e/AteGXUvzB9l5SCyVhAtXRZfL
	 G0oMD78m95i44SlH60JuAStYFnR46PF74I+5J54OFgQxvjn7wwj+5wn7meITnBQN52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cmKJ3MCC;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E69606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cmKJ3MCC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797842783; x=1798101983;
	bh=GblI0FY3PIKgAoCgMCU+XGTblS9iBv3caJxwKK1F9xk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cmKJ3MCC2iLU7IgSGuz/hbcy3ZDZ3i4RENxWvh45uXptp5Xh+UIb3fI7AklZ6Tfxh
	 7dAPO4aDzn2fQ5CZW3z9OEz0AHdYrhpXehAm9KA2Kpu/ObGrs/Aec1qWJHbo8p9Zgi
	 5k5tw2mniBrOIeL6lOcZaC31i/hjyt9y3HOt7xuuQDNi3ZzrBdMmzMx2rqQW8b9dGC
	 4TAd8bkTIJ6lFNTkjaeCMZ7BZd7wII2LQQIiV7L/Mto/r4HZ0Bwg3GYx7wg82aETAn
	 L+iSzCSPr/5XDPPP7YIeqrougG1esbgdVv06x3vxMBXyqmh98eYT2RfcNBZjpTDhnU
	 t9kVVNy9m9PcQ==
Date: Mon, 21 Dec 2026 08:46:18 +0000
To: Jeff King <peff@peff.net>
From: unlinkedbyte <ygm03@protonmail.com>
Cc: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, M Hickford <mirth.hickford@gmail.com>, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3] credential-cache: do not return expired credentials
Message-ID: <YUJhiu1yCqeMUlSIqzSfRNhm96E4N2BCEHjsbE3T5qWgcGDnQw3rilBx_g-UzyfZiZKsZME4tRMXDq0zuVxPtUsb0snCq6VBLleh8E0ngdc=@protonmail.com>
In-Reply-To: <20261220230513.GA2789069@coredump.intra.peff.net>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com> <pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com> <20261220183146.GD2782574@coredump.intra.peff.net> <VZbmlyXP0ixQqYwEB6re7A8CIRJmLH_0b1HE9ZQ9NwkfpXiD-DDOy0jaVEvn_reiN0CxnHjLDWUjIey1IKlo_4VC4x4EwSbYJNxOFerr11g=@protonmail.com> <20261220230513.GA2789069@coredump.intra.peff.net>
Feedback-ID: 177953386:user:proton
X-Pm-Message-ID: aab59517cc47308f48c0a9e67efa5499134f9cfb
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
Content-Transfer-Encoding: quoted-printable

Thanks for taking the time to explain this! I had spent several days
thinking about what something like a cross-platform function to wipe
credentials from memory would look like, and it wasn't until your
12-hour example that I saw why it would not really make a difference haha.

It has been a real pleasure reading your replies and Junio's, and I
think I have learned quite a lot from the way you both reason about
these things.
