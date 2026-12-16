Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442758;
	b=eIjK4THjn6+SZH3kfb+rZ5YbGfZpiW9mNABMHHlCJuMOzWlwlET9+HGWrCcmtx8zOWNX
	 JEBisqn1PyHye5xXdDraWoMol5BhWUMWUxguTHPp7R1Hws649AEU/Jn1rYL5YAD+WNISx
	 ZtUSGp5ZbCsmopO+daynfN30qWGJ7HnZlrwBDPNWM7lIsQM2I5X1QVlQm50WLM92HgL/M
	 PuobzbexffBNfIKHhCKK0bSSjc64xZ4tN0IXAVRv2R9NUYOQWL7ufPl7luES/iRr0O1iQ
	 2z8B0nznpBidzy+nO/BVXA/bRxpNbKuUttUhR7t3xi0f/2sDXfL6T9+eIziLgEq226Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Feedback-ID:
	 X-Infomaniak-Routing;
	bh=4+nl57VpwguuwW8t3gvp4wccmw4IFyrXoyQxm0bM4Uk=;
	b=jvBmVxPU59tukKxhJMKnnexHGHsXOgcAjJx3kdhspzmpths1ZRysB/zVReEKMuChft2H
	 Soruo08odtA6y/YXiGdDT8QBpdTMsJkUQ4xet3R1oSUHTnHecjOyNzrG+hqZPxDVwcemk
	 KioORhVH9zq2+e+1Ua9rl35Pa5lIs8mfEuuqC0PQ9+MzJt1aYxfvj+/W8rx+ZOxmGqNrr
	 cv4ONBDrdmoVUN2k1nBZ1fyNz8L2R6dAKsDAvYuGKRrRxR7iHWfPDwsKcOpprhSWBKLp7
	 ferujy2MzIq8P/nVtev9Vt2LZuTE3bEs7ZiV1AwfW8SEKdlMwc5i4cu529hFaTeZfRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ik.me;
	spf=pass smtp.mailfrom=ik.me;
	dkim=pass header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=lW5wi8i2;
	arc=none smtp.remote-ip=185.125.25.9
Received: from smtp-1909.mail.infomaniak.ch (smtp-1909.mail.infomaniak.ch [185.125.25.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCA4606A327
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 17:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCA4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ik.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ik.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=lW5wi8i2
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqLkn5vbJzlGX
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 18:39:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ik.me; s=20200325;
	t=1797442753; bh=4+nl57VpwguuwW8t3gvp4wccmw4IFyrXoyQxm0bM4Uk=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=lW5wi8i2lAoCostJ8LlneOw7MTEq/jG9mNzh5XJz66E58mMZiVQFYhbYS6h6CI7a4
	 LtcNdRIBlmXWgqcFnYaS/qkdX2psGKC20bRy15KQ2M63S2MVXcWQ27Epulwv3RHgkK
	 MuZU2hFPYIuKeTlvVmTW3S3uwPF7+PFyNarQFlHg=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqLkn0Yjtzdcp
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 18:39:13 +0100 (CET)
From: Alessio Attilio <aattilio@ik.me>
To: git@vger.kernel.org
Subject: Re: [PATCH] ident: add persistent identity mapping from remote URLs
Date: Wed, 16 Dec 2026 17:39:12 -0000
Message-ID: <179744275240.436003.351296224586206527@ik.me>
In-Reply-To: <20261216-config-identity-mapping-v1-1-344f08425aff@ik.me>
References: <20261216-config-identity-mapping-v1-1-344f08425aff@ik.me>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Feedback-ID: :42ea0a69735b069:ham:8f527eb4d72d9df
X-Infomaniak-Routing: alpha

Hello,

A quick follow-up on this patch: while waiting for feedback on the
overall design before sending a v2, I have already reworked a few
implementation details locally:

- remote.<name>.url values are now collected during the main
  configuration pass instead of a second repo_config() call, removing
  the dependency on the_repository and USE_THE_REPOSITORY_VARIABLE.

- The example addresses in the documentation and tests have been
  anonymized, and the design notes moved cleanly into the cover letter.

- Added tests covering multi-remote repositories (origin and upstream
  matching different rules) and submodules resolving their own mapped
  identity on initial commit.

- Documented that process-lifetime caching of the resolved identity
  matches how user.email already behaves.

I will hold off on sending v2 until there is feedback on the general
approach.

Thanks for your time.

best,
Alessio
