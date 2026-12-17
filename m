Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518658;
	b=MCZ5n87FQ1CRIduo4MU5l2YOO0e6HzcftNvuChknHgJMrM+pBZGAvY/y4m3dHuX9vCxi
	 ZHeKgLF/mErCK4tO+u/Z5unyQnk4Ua6HPAZyLsBUeDgOWmtUlDgEnz0bdfjtpyvsmZKFj
	 tCexH35pG2fVdrBbJ1DVF9raLD9iIVSSxhe5CI3TAmhL9xePKfsg7PFEBgINQG+EIaPB8
	 H0n+EnxL2728hn2xchDPdb/yF6SJW+8cHyGCXJyQHJLrUfEEjfsHZnVjQ9BDuzSpNaNTq
	 hP58/R+X46Thd9GcPAJ44FDTWqGYHMR6EGNoKxbVyGCWy6y+SBpjsKDhTWLgQZHAM6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518658;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=xS9j3PB1JAxyh9YZ9p8q+RMF6GK2LSsxMr6VjSCNs98=;
	b=iJDbpmvNALn+eWo6eXw1U/KKt86YRKeZZqQaqoaPNhydOkvl4IVFc0Q0uF4iG8Gm6pdb
	 68reAzTqvn6qddo3BtYucccS/8eFtudPU/a8sOx2ShlENKAjd8/fjE3DjY9kSpsF7mGG8
	 owrrQyAk7nvBcqqE/5rZ+97eP3HIPGZmESbeYhrzfm1h0n8iq3FE/GDKDd64I3f6Hk0o7
	 1rFptDIXlY2G4Tanb/M2Xjxdz5ebXthaotWUn8A3ri706kAHB8C8nDtRFtANywqASMe6S
	 GX0H4cMg2N5Vgs8c13/747yl7slPYbBDDc3CkNFtjYCfjqfoDtltdMkRUEXt85tEBAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="Dy1tM/oc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A594606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 14:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A594606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Dy1tM/oc
ARC-Seal: i=1; a=rsa-sha256; t=1797518646; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=fO7w8zexWbhdIhfygN5emEYCu1AX6yDjDxdrfSb/6WvX61w/SUtkqcM0Wk6y9WvDEK4cGI6dZu9OyV/mR9p/YpqV2xDaSyWnYYOdhcEmBzrR5HvClZspBicmOTBkxG9CGuq1GiMSbmMjIL2sgFa7OHcx/a5H+BMhfk9SGnpqahk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797518646; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=xS9j3PB1JAxyh9YZ9p8q+RMF6GK2LSsxMr6VjSCNs98=; 
	b=F/wTcx2wsGGxWQnPkBUtSGdqMs62OhbyJxu2rojCelpZ522rU6G2NzGPO67AGhahNCTLhdGa+pkRJbmtL3kKRQnWcHCf6CGnAnB7GzmR66PxBLENGj6ZVyyHB1zWmWzOzPIo1N5j1eyO9jZ4QArDBa09Y3WFuC83VVhZdJ++Q24=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=vmiklos@collabora.com;
	dmarc=pass header.from=<vmiklos@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Dy1tM/ocdn+9Y27o+gEEOebmVYNfYtPDmYU7Sg4GfCqXfhGomCH2vbfob3FKi6Mw10QrnEAre4AQdtJJn73Vd20BPW004cxfVocpdF//CmdPxW7ZXnOY/kWUNoQ+kKQ79NPNwO9/YHGzft1MCue7pfR64ZdxY4VE91BkzMUYu9Q=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=xS9j3PB1JAxyh9YZ9p8q+RMF6GK2LSsxMr6VjSCNs98=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797518644603808.1189905577987;
	Thu, 17 Dec 2026 06:44:04 -0800 (PST)
Date: Thu, 17 Dec 2026 15:44:00 +0100
From: Miklos Vajna <vmiklos@collabora.com>
To: gitster@pobox.com
Cc: szeder.dev@gmail.com, ps@pks.im, git@vger.kernel.org, peff@peff.net
Subject: Re: [PATCH] log: fix -m --follow=merges losing the history of later
 parents
Message-ID: <ayP1MMD5Guz5NMXS@collabora.com>
References: <axqDHI6KRQs7Qqm_@collabora.com>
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
In-Reply-To: <axqDHI6KRQs7Qqm_@collabora.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.506.65
X-ZohoMailClient: External

Hi all,

On Thu, Dec 10, 2026 at 11:46:58AM +0100, Miklos Vajna <vmiklos@collabora.com> wrote:
> This was 3/5 in the v5 series of 'log: speed up --follow following
> renames for non-linear history' at
> <https://lore.kernel.org/git/cover.1794078554.git.vmiklos@collabora.com/>,
> now on top of the --follow=merges opt-in. I suggest this as a separate,
> small topic as it's a bugfix.

CC Jeff as well, in case he would have the time to review this
(hopefully reasonably straightforward) fix.

Thanks,

Miklos
