Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166997;
	b=BXnx8QROeWHI69E4TDesf9Lt90PG1jxYUDshhNs/XjEigNcl1kLhxrMuF9AVLPhlleyV
	 uMxdMGDdCAVKYLPbUdQrBqcvxBBSHLJRhw/hKiiyAX6yD6i79mac1Big8NTiclCahDeqO
	 91ibh08ExTuI7pFcXJ9icdehQF/1uRpwaalZJuFICuQ9+guUa7dJbkDY4GOpmYDf42HzD
	 2oXS31dCMojB07yk9sR2GWGALO4MsNHWlFUgfPEHcGBkczS71rSp55I6bxFceQzXuA13X
	 DwwBtPyrR8vYXFmLntMw4GpeINToOylEz7f1qjldFE2QDL3kYcGs519x26JkLgbaxpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166997;
	h=DMARC-Filter:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/SXCOU7Z3iseQGkMqD6C47GUua3mPkjAahOe/kFl8Rc=;
	b=25e3ge0U61KnCtg5fg0WRdIWFC40wf7BzzGoFx1UpDcyUQEFr8blfv1w8QZSgfDhVKTO
	 cFx97++nqvz7KnNIP9ZABenFmS1WVp6dhdusVGfwSPw+RLsur3c69jjGR9zdp+164mrjZ
	 nV9tayp4k9/X6hMA9MO3mT5+bD4NPsho1b5E3+U71keIUrX0EOLI0dYgbNiqbkChV4U99
	 mtmDPVgtRc5MFcniPRHqmuu6Y0HvanXx+nVaqzyiDkwX0c9pT7kTYPw34yP9AiCsBil6L
	 qA15evgFVUDvHjN3l8i8Q7VO2FDM1CqmULEVv7cz58uUnnvRm6fjZqgeKwtNvIpF6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyanhelsing.io;
	spf=pass smtp.mailfrom=nyanhelsing.io;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2BA606A33C
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2BA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nyanhelsing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyanhelsing.io
Date: Fri, 25 Dec 2026 02:49:50 +0000
To: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>, Junio C Hamano <gitster@pobox.com>
From: Nyan Helsing <me@nyanhelsing.io>
Cc: git@vger.kernel.org, Haihua Yang <yanghh@gmail.com>, Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH] submodule: respect worktree config when updating core.worktree
Message-ID: <2cf0895b-2d06-454f-ba59-aa83239c3643@nyanhelsing.io>
In-Reply-To: <CAF5D8-u5mCv-atJtqJ4fJoe_CfDwuOUwoNL4dLR2ukvR6odxmQ@mail.gmail.com>
References: <pull.2386.git.1797913158736.gitgitgadget@gmail.com> <xmqqh5g4sz1w.fsf@gitster.g> <08658fb8-6d51-4c87-8296-1351dc7861d2@nyanhelsing.io> <CAF5D8-vktWt-KXQu7NqY+ANPQ+atdDE_5JkkN4C6wJVTe3a05w@mail.gmail.com> <CAF5D8-u5mCv-atJtqJ4fJoe_CfDwuOUwoNL4dLR2ukvR6odxmQ@mail.gmail.com>
Feedback-ID: 162762318:user:proton
X-Pm-Message-ID: 6361722fed64f2bf6049280cf33182b9665c53cd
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

Hi Yoichi and Junio,

Thanks, Yoichi, for taking the time to review and test the fix.

I see your reasoning to keep separate -- while maybe two sides of=20
worktree compatibility
they are different sides with distinct goals nonetheless.

Given that distinction, I'm still happy to continue with this fix as a
separate topic if that fits how you'd like to organize the work as well=20
-- LMK if anything changes!


Thanks,
Nyan


