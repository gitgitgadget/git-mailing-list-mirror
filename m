Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798257641;
	b=nCc7IJWw0tfI8CbmlVHNqqUp7vzaaFxH5q3UF51ztMlRI9nKogiGd1t6CtnyX1jo9lWQ
	 btbFwK8RtEZRqDa+DFCSdWkxS0U2cKtJhtYFQ5HGzndOC3AAcW4cSBwds6LkrX7p2jA46
	 cM9Pb/746PRB/8s1K6tQUugkexerAaIltsBM2EIJPgyV5H5+g4WQv989gB1XYDrA/jZfT
	 q3R2rEPWXoAV8NxmZaXSORYmzgDahNgux+UMv1Mh08hPd1hM8fOjpC0cVd1hP9Vdn8u3F
	 klYbiC+YSxLX/R9sjbile+mjMLZAaSr2b3QmltFHqDo2VDOQr0YbJW9PrVV9qs9TGqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798257641;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=D+WqLPgGfSaVSC3ArWD8EdpdWMv5zQUY7LoeNf3sCCA=;
	b=cyccEmuyI1cn/Ab+sZlI3aFNA2L3OVfIiIpwJcnWGJzBT3BgcWHnf0lCYnzjpyLIJH2r
	 2kaw2duysjUWjtO2WiPNEB61fsSdyI5QGaSMZ17slMZobQNeXwDCSxDWkc5pEAeBUB9Yt
	 6+n5D0sjM2KLUXnvVFcxYI8iIsRsJ9G18nHKufs2WmrUjvEQ0d5EZ3vnQHa1T9GRRHCyd
	 iTe7pzyCrM+5zO4xThEdChhJjt9ALH/v6c4WwT48ikgbORvV1h7/2SRtM6DZmaJ7OZ5ra
	 IWLVxJoJ4vSBMGDuvyAblJABi7OCuSpsl4GW1nfhOEKEZfWkqCbtA4jPhjfqL1dC2lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=bRNO6O0A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E7A606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 04:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=bRNO6O0A
ARC-Seal: i=1; a=rsa-sha256; t=1798257631; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LsXg9w9UhmoyVn6rpZaYQcD6lZk3R7qQFbd88PAPkiy22c9R8J+6qQHRL1IDDQEvjjhZFHTBC829yL3xZGN2g+5Kw1CzCtcC8XXExcrQ4aWFVnN6Yb5NNmo9M59ot8sV0RQJMAUMQfZ20SrFT12pgORt+FhjrJKwL2vqHcA8TtQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798257631; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=D+WqLPgGfSaVSC3ArWD8EdpdWMv5zQUY7LoeNf3sCCA=; 
	b=JcBniIMrbgjM/yQmAN083L8x5S8CBs7xAf5ZGLSMzvWG5S5pjWvvJlW7LOw577v6LVcNBRh9TPJfNeIbyWZhYQ7qaYL6ResZrjvfw3q9/v6hJqdikjnj+ClSiB7YUjcwx+mAN4ThRfXQueF/b2aULPQeEDCeschJxNi2IJSyQxc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=bRNO6O0AYvMurw8RrN+AhwsY47zZuVJ7VxV689oC/0eUDCEHVBRsViPSa2relZXsCshLXOvPs4zOHzgGfzNlJYdejzplYnmiVNMIIaD09cmPfFs0VQfp66A/iCBG1dRg/vbN8TQ1cQmRU24FrJw3sKLszKqb1bmpzIO67YZzUhk=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=D+WqLPgGfSaVSC3ArWD8EdpdWMv5zQUY7LoeNf3sCCA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798257629023436.8424993739435;
	Fri, 25 Dec 2026 20:00:29 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Sven Weiland <sven.weiland@tngtech.com>
Cc: git@vger.kernel.org
Subject: Re: git reflog expire output inconsistency
Date: Fri, 25 Dec 2026 20:00:25 -0800
Message-ID: <20261226040025.74302-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <b46cbce8-d2bb-46d2-bdd3-545422813d6b@tngtech.com>
References: <b46cbce8-d2bb-46d2-bdd3-545422813d6b@tngtech.com>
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

Hi Sven

> 2. git reflog expire --verbose --expire=now --dry-run HEAD

Thanks for reporting this. Just FYI it is now fixed in commit d1536ac3e2
("builtin/reflog: say "would prune" for named refs with --dry-run") and
in Git 2.98.0.
https://lore.kernel.org/git/20261024013850.66448-1-laveeshb@laveeshbansal.com/

Thanks
Laveesh
