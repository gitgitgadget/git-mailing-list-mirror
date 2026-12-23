Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.149.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041216;
	b=4aetjsBZC8mLIeLhUrr+xK3+pw7hWYk84GGsx7Pyzqne1vBKssJdb+6DCcZ/whvcJT7O
	 QCpswZ1mGI3P5lE4rT55ZcHx42FyJMYV+O1x/uYCNTE08iTsViNy5/qgbbMkq8yVIIH4e
	 Bnt6rjfOSpxzm3PwtLWRuLrH0m8SfyJPK3L7fWr0ER5ahAYwUC0NECEW+v4Q46r0Lo57L
	 yt1pf5u1nC1F6T6M0tRGo6h8vnPSQaxbn8IcpdnAp9VU2IUdu015Znuq2FxWhbxZelXkm
	 rOzBgPS2Af9LlV4fcwyI5izmd/NSUzjPFUdA2hO/K+dNnK23WHOtmiVHO4VXN3aF5Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041216;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Smurf-Spam-Score:X-Smurf-Whitelist;
	bh=gtN5J5gglPJRTFp6y91uXkDV9j5yJXWdhIfYja7d2zY=;
	b=kJNLqw9NmutE1UIKOzK2wrjA/I4kVx4W6UqAr5uJXVVkLk+qWgqXAFGLN8f7jLsIgTDq
	 K8nC1j40RrdIRrpFEbUwsvpMQHjLZRQuHCvzmEHq+9ZNk2Wctti5Jiq/95v1RHVF+C9FF
	 VxfIp8m/ZOXzqdBzsKvgvejiSZ2jY+2iZ84Z6BWFahy68gkPALsw1dASHDIn62T+FVO+X
	 sE77qU6/d1TqIXVHVT4upk90Cti6Tl86kGWnKidSwyhnXFS69hDNkuIotgeCOuHQY/CBC
	 kAk+JXyVBua3dhQjUolNs+yyjn+hmOAsDiJrqQrWecTnG2teYwc/wY5lWUfqr9l4LdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=urlichs.de;
	spf=fail smtp.mailfrom=urlichs.de;
	dkim=pass header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=GeS8iQNQ;
	arc=none smtp.remote-ip=213.95.149.21
Received: from mail.m-u.xyz (mail.m-u.xyz [213.95.149.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D394606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D394606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=urlichs.de
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=urlichs.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=urlichs.de header.i=@urlichs.de header.a=rsa-sha256 header.s=20160512 header.b=GeS8iQNQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=urlichs.de;
	s=20160512; h=Message-ID:Date:From;
	bh=gtN5J5gglPJRTFp6y91uXkDV9j5yJXWdhIfYja7d2zY=; b=GeS8iQNQ4XwASfl2zhiV72Sxov
	NZ47hqn5ZLSWpOFTrj84rae+ajrOJBntxaWSOnypq8Sd/Kx3CdumeQjvP5EMPP5SIuTMZk3GwQ93d
	y0VGWE5ZrYGOjFkChmq5qyY5dk67J/YAunrShqPFno3xokHW7+REqfL1/h/8sYgHVbxrjAX9aXlAS
	oId+yosOqo9bik80d1lpEzsXRhdszLK6Q06667dpZbOGOmiNXlUgodugGhF6EMr9qrwtaJlvMPD07
	dAhNi4VhTs32nf9rHptU7mN8AdNNFfNv7TEdIakuHRB6QtsbHsayn7HLAwhirV55V1MlFB33NgKmY
	hQ7pNWgAAEWwIGpYYVZ7fyVCaQVziNFYIRSpQoOoBSsAqj0DZEwupd1zS58sWwLBsSB6HruP+8URP
	ct4q05EhtTrJ9jCZZoZyLmX0pRWKKqg5hBO3woQ3g5QhGpX/fdzGGgk2ePSIX2+bjhvx5wrGp4OR1
	5FC6vtyPverpfsFMNzr5rSSi28Ew53ZI38l17Mt0dse93eezYl7FvfjU8WO6fAXw460+t/ulSV0qk
	2vft/6CYBmEhqu4p/xqSMjsAL253uRXuZTJWVyKPNienCsDdfTFfptP0rA3BbrzG5fncU7tyeBxor
	LrBbWiSz1Duvr0mfUSOLYBXOXdhxJFKXr2eqZZMQw=;
Received: from bea.m-u.xyz ([2001:780:107:300::3d] helo=s-bea.alias.smurf.noris.de)
	by vm-mail with esmtp (Exim 4.98.2)
	(envelope-from <matthias@urlichs.de>)
	id 1xgOOw-000000003n0-2jDj;
	Wed, 23 Dec 2026 16:37:16 +0100
From: Matthias Urlichs <matthias@urlichs.de>
To: git@vger.kernel.org
Cc: iayaou@groupbees.fr,
	me@jaspermayone.com,
	avarab@gmail.com,
	gitster@pobox.com,
	ps@pks.im,
	stolee@gmail.com,
	Matthias Urlichs <matthias@urlichs.de>
Subject: [PATCH 0/3] Move + rename worktrees with submodules
Date: Wed, 23 Dec 2026 16:36:17 +0100
Message-ID: <20261223153621.3834-1-matthias@urlichs.de>
X-Mailer: git-send-email 2.55.0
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
X-Smurf-Spam-Score: 1.2 (+)
X-Smurf-Whitelist: +relay_from_hosts

Teach git to move or rename worktrees that contain submodules
*if* that is safe:

* removal is blocked if a submodule is dirty, bisected/rebased,
  or contains local-only commits
* rename is blocked for cases like "the submodule is itself a worktree".

This patch series requires the 'jm/worktree-rebase-bisect-checked-out' and
'ia/worktree-remove-untracked' branches to be merged.

Matthias Urlichs (3):
  dir: respect worktree config when setting core.worktree
  worktree move: support worktrees with submodules
  worktree remove: accept submodules unless something would be lost

 Documentation/git-worktree.adoc |  19 +-
 builtin/worktree.c              | 331 +++++++++++++++++++++++++-------
 dir.c                           |  12 +-
 t/t2403-worktree-move.sh        | 254 ++++++++++++++++++++++--
 t/t7001-mv.sh                   |  21 ++
 5 files changed, 555 insertions(+), 82 deletions(-)

-- 
2.55.0

