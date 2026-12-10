Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919297;
	b=eUD/9R/cWNjv59Kh/5Nj27kv0VTdJS9Es4OmtP7Uvd3ZIMfQXAJelxi6oKa+8troQ/NJ
	 heAnpbI+hbjhxyGQW82KswiTvACEvqhRyRb1bhVkbJQ4D46u2wDrZFfINUEuwHPzYiuQk
	 Fbfkfo7pp5E50cky4uEinUaI9+f0KEYkKTuM8Cpwr0YjMBa3xY9kodHZ6QZIMK66TUXf7
	 4cF1JqGpuTM3+dNFsilG+ofFVZw7Ifr+QI09gcLcpU+TIY3FHMx5pL8IiadSX674grbW2
	 NPgm9Whp0gCmvk6oeib7btThhFtP0m7nMviePLdRTAj7WqJ+fVZ714M9zdQF5mldoJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919297;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=sxNoxgmycKDD2kFZHVQfMjRblSAgSIZAbkVoeMABZLM=;
	b=QVX7JO1nurS/YiHwugyzswM+WAwDqMv32bnqhRO6U2G52hDCyAp4ob70pgmngI0v8PqL
	 keaeUQ2Uzig/lfl4EjA5Bp6flLL1sEjftFWtk29ecBYkpK/4L8msbmfLbfG5vRJDUr+Dx
	 I/KXHKjVAQrwCuuUbGO49T3sMPkQPu2KFWXRrC8R7n+dQRzdcREbEjbufKB+EfdnfLL4W
	 G5jFGhtQt/p252W0R0/F5Vn8kB7KL4K0wTTjicjzZkPkfqO8DUoYGwfb8QVk4JuSOUbPF
	 6ND7CeYhmjfSLWnBfWeiX4GwyB5+xI1M6AjtVGkrW1cLX+ROQ/FRk9EBDqNyixy+VmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=YaFbM13M;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZfD5oz5R;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CC3606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=YaFbM13M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZfD5oz5R
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6B54B140019A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:14:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 11:14:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796919296; x=
	1797005696; bh=sxNoxgmycKDD2kFZHVQfMjRblSAgSIZAbkVoeMABZLM=; b=Y
	aFbM13M2NMZRUFo1/Rr8NZ+/Q61UFlaT1SVyngiVu9BmhvC7QgWAq9gmJFsMPrPK
	HFlD6BzOQvQ5VhwyhJUskjw8v+vKqZaCAH9i1WgTdG8HKwQvEDUQbvPsXPZRhQYX
	9wG6xqRzwLQw2hGpE1AvaHrAcwSxGr7wH6RWucOwD3EarCBsgy1Mt9X02wZPIGry
	6v6QkUSIqA4QvhHL4ayvIKAqbMkRxwqaotAk3iMTv9AgpW1D+Ap+k9h6exgt8fxQ
	NC/Yf66iW+yohRNQpUEMLvaUMvTgO2S4PZKKixp1WsKppZ8187okfnY5wR2zxq7q
	/zoFEkZ+KCl5xw6yxGm0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796919296; x=1797005696; bh=s
	xNoxgmycKDD2kFZHVQfMjRblSAgSIZAbkVoeMABZLM=; b=ZfD5oz5RVXXeVDOCq
	ez7jEUR+yAKQiEPpAzO2l/Im8kUDFCYpfwCOOM7CMH/v0Qxgix7oxY9nSks2Eoo5
	o30uyo/2XWtzpNgYrKZw0tRbJR3VrFvaQpDhSUkW52ZAB5iZSRbYgWcZBlQ9AsvW
	VRYpMtemEjYz8hWTz+KvOKhrNJGA7B5fsZ6sdLF5eCjiNwAs21TfLJB8tk2Nakjc
	raaH1yfEMsTpOXyDbbP9fB+YZ1VmJIsfycTsmA9YbLNc6MW1GquQ551e9a3eSWwL
	20C9NAyhQRBB98aWx6IvDTxyYJzSE2UZ8QvlKykPVWMC/YZcw0QRAupAp4BxSKDt
	CumOQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796919296; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LeSwmc5aFunmUuTFme0QXrm3CQUYG1r/aem6BCpAPbdH3ac
	W/XdSeHAQXCSwQOy5krHUxvig/GeZmQJzT7o173+Hdyen1c7tc6rbwO/Uf8gxkLi
	MZuC+MAihBbH2V7RbaMe2I+zi61baqAbngCcj4DrqJbcYTxraMVhWHn4Fx32QxHw
	Acxva76h3oOGs5KfhahP+Hdp4fmv1cDfdhiEwEoodHDsSXgSaU4BMIfaYPucgE7d
	AJrWoyeVT0BU4zkThG0wbHek9WEUAWFNhx1I0iG+v54apmu9kHyEhE7kNa2W8pX4
	M2/4bjIWOvY51SbpSp99q5oWtGRy1eQppgMCoIA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pn9xxtPXqsKVC+Aj3nRUkgVAbXlr+8A5Xa/Xt+VPTDk=:91tNxrFQkytKk1HrpJEqLxW8jnx5+SWcGJZt4t107LA=;
X-ME-Sender: <xms:ANAaa__hcCyqUzZ2rFMdi18qrL2egd4nhLe1XcFydLfXywjRZU4ptQ>
    <xme:ANAaayk6XOveps2N6SFOO1IsAQDXDoc7ZdLdwif_PTRGLM3Ps5SQobmttplRA2m8o
    3Kavit_WAl9IFOeawO-iR5RrkfejN5PPSCQZFq325-BV5A9_J6FdfT2>
X-ME-Received: <xmr:ANAaa1UsZOF5mGspvnP5F0fESGmNg1alQEGqpvd0sRJoKBFAn3vWAxSosTex4dGgzeM4EW7T_7t35S5Ae9Y9WA3gCvQK2Y6L0V53xeNDr-n4>
X-ME-Proxy-Cause: dmFkZTE4HejRq3d2XW89zRU9dNPEx6Uj0g5Bd87aQ58rrt5wC0h6W49iy6XXAiRhzHkwuR
    sS8uGfBmPzD79a8f92IqXDbn+2wurMB8TLH85q2tZUM+g30jg5mKHqYON5/U3uq7KJJVvO
    VJgeEw+KtcDplS+1unENUthfSpSz97yQJu0NQDsxzi5v0JVsJy53L1+wdUDqDbdkVxkErn
    KplX4LeDjEAiMeaIp/GBxaHhzI252Lidq2dylBmd0dcWekJ7bSKVJ9j0Xbnth24MG1Qgx7
    +xS6Vk6QMg5Wv5R2WIrJe2+3xW6vQhdxxMTCG6YcdqIu9ACxck8AgfBaiUqh/TqXJZSJSC
    QZsBLTAw0RpqCafLETlNb4nFuMAUUtlXkww/9cQvG49ZloasTOzfzUMfsQE4tVvcc5Y9FR
    igzyBv6JTppdOLKtOH8NtMUTWab3Z9fII2ww/ElrCp2NTLtksUQfDjeKMuTk3Qai9NnOb+
    d4m7L8HS8pK0wMEGzzaA5iYoF375d5o1wbvMuuiiOSt79HNWlcCGHazOa4wQJGQu1eHMrP
    kENHS1vpjeYrn+l/sCiGGbbn2AAdvnNCqSFixCJSLS8OWVqn/wfvx2ziKVGaNr28bTZOud
    tIABC8oeu5jZV2ISExdVs+3Tr6plSExczoUIyoXitCnXcHiCE72t68VWvimw
X-ME-Proxy: <xmx:ANAaa3FoeBHuUqS-XIvDGUuK9EJV4UKv-ft15XJn9eKuRQ8mTnKwwQ>
    <xmx:ANAaaxe7Wxk1UWgeBbO8BIXjTC5j_BkCtc9sYiYBMdivJkpXeII3ug>
    <xmx:ANAaa4KsVaW57_YxOyCvqtDVzM_DbLBljC18F08sgwnz96hXuJX2Mw>
    <xmx:ANAaa2GHiHjqWfabduN-dcC-g970XmscsetfUNYG8paO88v5P-5KWQ>
    <xmx:ANAaa-Vh8j7ugDb3WklP4_ZJbPzOLO8SFo1-1W7t1em8HvweuEDizv3f>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 11:14:56 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: gitster@pobox.com,
	git@vger.kernel.org
Cc: jltobler@gmail.com,
	ps@pks.im,
	"Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: [PATCH v10 0/1] repo: add revision filtering options to "repo structure"
Date: Thu, 10 Dec 2026 11:14:53 -0500
Message-ID: <20261210161454.1330440-1-markchucarroll@fastmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130204858.3538546-1-markchucarroll@fastmail.com>
References: <20261130204858.3538546-1-markchucarroll@fastmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"git repo structure" provides a collection of useful information
about the information stored in a repo. In particular, it's
valuable for diagnosing performance issues caused by large objects
stored in a repo.

The current implementation of "git repo stucture" provides summary
information about everything in the repository - all of the
branches, remotes, tags, stashes, and notes. But sometimes
to properly diagnose a problem, it's useful to be able to get
information about the specific part of the repo that's exhibiting
a problem.

Add the option to specify a set of revs. If revs are included,
then the set of objects processed will be limited based on the
rev specification; otherwise, all objects will be processed.

Differences from v9:
* make a single exit path in the cmd function
* update tests to work correctly with different zlibs

Mark C. Chu-Carroll (1):
  repo: add filtering options to "repo structure"

 Documentation/git-repo.adoc |  31 +++++-
 builtin/repo.c              |  35 ++++--
 t/t1901-repo-structure.sh   | 208 ++++++++++++++++++++++++++++++++++++
 3 files changed, 261 insertions(+), 13 deletions(-)

-- 
2.53.0

