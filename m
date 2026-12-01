Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139806;
	b=n6XkLm2yW6GVk5b64qw5HYguDFcUjrVvJdTBzODbjRA0JC8c/I4e5M++dXAC9rVKAo6u
	 c82S00VBiFSKNqtMjTjxwqlX9ZonNwdY9Yaesbl/FeUhk49EEXhFdJcNnJyydzBhpEHrr
	 1EhgHl0uAxY7XYaZjzSnpD3ihmj/s+hUvHRxSzUPnBQE0VkvKbPmA9DRPs84gC980tOAc
	 J8lf9c1Rb2bbPtelgQDYPRBtgwV1plJQLCDZbMNlIOXq/fkRsqmiLE2jv9Ws7Y8N1WGZM
	 MciuWu97yrixzp0WhjHtP9ZMwHj0q6AhP9zmvTZolGFVwed4xn5hwAABB9NN1pF8cnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=KVz+/5+sEOEt6nknou8shy1+1JMnFaOsH9SZNN3hzTM=;
	b=3ct4bz4/HQdv1jeNhsQlPp7Dv84CwCOzagoJLJcDo5Md2p2Kink1JC1MRumYB5OBVyJ7
	 cmWfZYHJ4BxsQm8ehTYS1KV/bV1qUgstCh2Rcfx7iCTiDIxhJhfK7mGWpM/w0x9lTtUdF
	 bLQsbOgYV8S8t3r9CNe67QpLCd9LgD3dDQppRC0eRa+CkyKDxUkDbt1Q90ZdvDkOqtzSO
	 urrbuD1xUyBU2s7dNgvCzka/Y7+CG2G4XAMChYy3xbAeRlQUMLpNSbpBv0dPbkMUyIvQz
	 QKLR6CkCDNDtEZ5j/WQ4OV/mqM6SfoF2YyTkJWU8QUduLFygCVSUjnmcP4rGaxNmvIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=iRuXzFJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.16
Received: from sender5-op-o16.zoho.com (sender5-op-o16.zoho.com [165.173.182.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57D9606A325
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 15:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57D9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=iRuXzFJ0
ARC-Seal: i=1; a=rsa-sha256; t=1796139798; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cMGIwDetGUQ5nj9gAdtkIkdRUYDZKuTB4d8KLYlYWRkUUz2c1Gi4dh4LLBMCdCIRvTPPijXINOCidGiUe5zgzXHGaDNKkKJZaMRja//CKn2hT9GPbePpctOrFJX0MUWOQOf1BnaCm+tFNwT/WIaSLVxTBl8RAFLdjGM73HOR7xU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796139798; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=KVz+/5+sEOEt6nknou8shy1+1JMnFaOsH9SZNN3hzTM=; 
	b=Y03hiEE7RhEUdWBM1B4FtILhAkt1icCuFvRFhMCmfggoFYBqHZTW2PRv3VWU9N5Ka9i8osRXCy+ZoYZYcW5y0laPAWCaiMtpvIU2PhRb+Jj/3KxATG+vjoMjjthgkGcUNfD7skSudBJbCA1Npu93HE4P1+MEjuIq5GqU7lQS8qg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=iRuXzFJ0s+HbY3DMWQBLnN6FzsZL4i1ENtLv33swbvRuQHiCuqeoPaJEqMkXo1QjP5mHg6FMdXW+1maOROvYVWyw68AElYafm2qnsrSVK6qBlaVXPHXsPG7+I+D+pqvtPTrhmFbl6T8mnGqnkEbO4ydzk7yYCa18/MtboN9DWSs=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=KVz+/5+sEOEt6nknou8shy1+1JMnFaOsH9SZNN3hzTM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796139795062752.8672451896379;
	Tue, 1 Dec 2026 07:43:15 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 0/2] builtin/reflog: expire each reflog only once
Date: Tue,  1 Dec 2026 07:43:03 -0800
Message-ID: <cover.1796138650.git.laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1795290319.git.laveeshb@laveeshbansal.com>
References: <cover.1795290319.git.laveeshb@laveeshbansal.com>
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
X-ZohoMailClient: External

This series makes "git reflog expire" expire each reflog only once.  1/2
puts the --all and the named-ref paths in one loop without changing
behavior.  2/2 skips a reflog that was already expired in this run.

Changes since v3 after review [1]:

 - 2/2: I added a NEEDSWORK comment that says the check does not catch
   names that reach a reflog through a worktree prefix.

[1] https://lore.kernel.org/all/aw64_jhQf4a4JJQX@pks.im/

Assisted-by: Claude Sonnet 5.5

Laveesh Bansal (2):
  builtin/reflog: expire --all and named refs in one loop
  builtin/reflog: expire each reflog only once

 builtin/reflog.c  | 63 ++++++++++++++++++++++++++++-------------------
 t/t1410-reflog.sh | 37 ++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+), 26 deletions(-)

-- 
2.54.0

