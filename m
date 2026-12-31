Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798721711;
	b=0FsWpxTetd5T1X8WQUX/XPjzQSYD3wim2roC5aCQgriVzzfTkf9nxipRng99WypCKQ+h
	 7O34KBA09ZQnD96rFOiO4HLhr8Pnp5nCT30yWRPryoYYcfUQOcNWdktdBfjWIh7RIrMPG
	 BjiIUljAAOv4s/GV1DFxtXnI9pp7a5Y4TuJoW656IQdajYRnLd4Td3U7vpphMpNw6Gv63
	 ss6K+k/5beZnxXDdu6ta1O14RE7ArlzEdeOum5p1FhdBZ3uxDKjfSiDKcbP1CCCB56D3a
	 iAyokm3i0OP3I9GJvKb4UhVrzbi863swTEeSTTkGBmQJ26H/pMYrJ0tLeSRybX8SBOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=AE+0547gEpxMV/Q+VFAKEpT/3nqmv1Gi9E/TLMLc1Rk=;
	b=sV2QgzGPPZwOOI7bu5mT7KT13xfzfogZHsoDtLy5YCAY/t0E/Z3M5HfbHACpsqERwbww
	 NZTD+Bcu4fXnFBfiXZmrZZrWy6wjudIooVoY9dRD8bjDYUhxRS63apZjOvLdR2DRvPbrO
	 RmiXtXoVLi5V+gzG1ML2Um8uTyzzgzRYlAMajuRUFSQofllvQ8ThMJawLBmmbdkx8NExm
	 gSc2/7ziF3lVQdVzv7qo1Geb8/9yPGP2B92c5uOJM8HgvJv2Xc5C4n2vLG3s4tvBvGKNy
	 BZOCAyzMSbX/bgJFbUB3gLXgj8x6EOBEHrElVfsYAn0rJfFeA1D9PHtCcrO87Sexjxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZYQQbBC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA44606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 12:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZYQQbBC
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12631217c88.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 04:55:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798721710; cv=none;
        d=google.com; s=arc-20260327;
        b=bwGoeywj2HVUVwSbPg58AtErth6ozhg6P6rU50/SqQ+g2N6Cod2Pw6xIh60hVlxLZV
         BpfzSjy5RJrCI7bYJ4Wznfjih0kxhbBO4EMW3DaeXH7rw1g3At2KDMgpzfYqWLLcGHpZ
         USKS0ewYZ1e2XkuPXTdqLuiZyR4I1UKO4Z2NEAExrZdBSjLwWzt60IVDQHJ7O0Zz1TDb
         +p4QpE2rwlhS/zmW+GE/CffblIHPpiP9KrVoJzHAYMQufBfUnk2NbbT8ZXDANUb4BJb3
         vYerOC5SG3Cmu1FZn2BGNtaLVW+eEXFu4NGNSBa7xKPlw0mrMlMstxblcw/DzX6Xgzbj
         DXQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AE+0547gEpxMV/Q+VFAKEpT/3nqmv1Gi9E/TLMLc1Rk=;
        fh=0DIfUnL1zaI1GcWBtuFQDgg18MO3E2YpC6J0XTgYKM4=;
        b=jjE7TNVRJwAQWE9E1Kr6qOec0PfzmBYTeiglLJcG0AseEXUv6qh1nByF8A+5GCbwXL
         v58rVD8i4m289jZucGyzBCDNnDDSUuPlDExzy424p5Rq83xkfSmEmIyEtbyUTbaczv3B
         QVjngFGQzpYucZdg00i93xuZ2tHXIRCCsQnDajwqLtdfMOZKsAfycbumdDL/m9/MuPku
         KnpdhPKkXfye5RvZmOHzpzQmtppUao4l7JR5rHNANzngpexMvBNF/oKhqsoX0KLJ5l6e
         Xh+VMw+O0t1j04vDL4fYwc6Bs9Iu+33tWcexwK6VTOgYNo8wRD6zUCxgUy5v/XuGNN9C
         WUNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721710; x=1799326510; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AE+0547gEpxMV/Q+VFAKEpT/3nqmv1Gi9E/TLMLc1Rk=;
        b=kZYQQbBCB2VFRa2OS+SgEZr8u/lr4Q7Es+XU224ZYsujMiGy3viDnUCbJO+gsneR07
         D7knAH9R8ROzgebijI315PMYPr/TxO2fZhlGJsnsduzsnPfrmxkFEg5AR5C73uV2iys6
         o/KuW0z3rCjFHlygeFLQ47Xpy0Vo5rWLmlzSQUy6oiFCpIHyQAjt8npaZG5rz/tMPRM8
         MUDgdDZbBZ2YDDW2ToaPMHmheAuhUU5FAzAc2FdoeC/SyKTXt6JkvXKD2uDFXubeeUiq
         +ND7RuAGGIvI7ijF4rLY353RYAUITIJZ+sG/YEOfBrR1GqS7A0x39QBj7mRRRhUTMfey
         daGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721710; x=1799326510;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AE+0547gEpxMV/Q+VFAKEpT/3nqmv1Gi9E/TLMLc1Rk=;
        b=ouz6OiuyMwfwHRNSBH0IVtQBxYct/XF0g6C/9KBjSFYPAAh6OcU3Bm9o04IwOwwkYf
         GPgR7rPuljvdqVkpG9SSkeNFyIY+dw072VHwrIBevgW4gnOsfDTNpKro/FrOM30BAimS
         cCYzA+sR0A4Qd3ZhtOSARalrMmc1nqI9yQQ62CzZhSwKg4UU1eXTE+mxvTA91B/yo5Cg
         5BXVzxf2RxrbWFkx0oBRvbuyJGjmfbkjbARqh+kZMLEEdsbJkuZzjvomr1uE6B1jRyc/
         pydeSC/3fhbzKF6BiNPRld1tkVwO0HVS4TNgaD1LQhTHxqoOZIz4W/OXJIjA9D71Z5e+
         8O1w==
X-Gm-Message-State: AB4q+uEH6HwoEL9X9MhK+FUtVXwodRNSZv5lv/fM8N1MozBVdrM3m94W
	lRbuEafb9AvfrtUw6Mr33EzIsUt9uXcabz7nMvh6b2zp9YmcFDtDPzAW8Tsgf4aAb8pCMnB8L4O
	EEPck/l3Exb/WJBBz0/kmscJurZBo6ilfSGTw
X-Gm-Gg: AZFdTZfvuk1UiCdv5ROjnWplwCxbxBys3XiZvNzO0CdKpr/PaLAx6JVhxKWmxeZVPYg
	mfnRPQWhbqPkSTXmW9Zf7fjA6SHR+BImmSq+D9i7C7EGtBfvwU28+9+o+3swULLoDbexzNETAk1
	egEqo2vCJzti4DRuDY+jlzIxVW8ogTdiJCwJOvk7u2b0/5Wkz1g01SJRpou479tVa4JRA0NsF0p
	nBHGijB/lajpfvQ1hQ2zkN52UyljuZxg/YWtPKqJeXh7BVza6HWGsFv5wo0iXOhC7iLhpjuZzMy
	Bvh75EVLbw7Vw0TBeUcjCxMXxQT4Vut3fStj0Ii0I0lwhA6R+ewm+VEqdHub8QpJlfOIZozkFN9
	+CxdXwn5yvL6eFnSg6paVtJhdLeu0fMbGx+M2kom4nimuNIaiSAWVv0xV7Vn4w9NUDSwx1SRjKA
	CFu2irwJcs3QQNRyb7hBPkJlvvEyyDU65RNpqfFwwyNTddU3Ooh4sr+fwy+18dQbmKLdr2x1Sx6
	OsOZJbTcqMLoc71OkZdAt9ywat4CHPIIDcgM1cJvKT+ZQ==
X-Received: by 2002:a05:701a:6987:10b0:1b6:2b65:a590 with SMTP id
 a92af1059eb24-1c9b81886f8mr32275149c88.17.1798721709973; Thu, 31 Dec 2026
 04:55:09 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Couder <christian.couder@gmail.com>
Date: Thu, 31 Dec 2026 13:54:58 +0100
X-Gm-Features: Aa3M54rdLlNLjrn-A1ZOgTo6m3L6uHMwq49fic_tNjWv3ig3Fq5m55MGMU9crsg
Message-ID: <CAP8UFD1ePo2BstHhn0+06wQXy3i2HwhBvB44oYSvD4_eTXoGHw@mail.gmail.com>
Subject: Draft of Git Rev News edition 142
To: git <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>, Jakub Narebski <jnareb@gmail.com>, 
	Markus Jansen <mja@jansen-preisler.de>, Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, 
	=?UTF-8?B?xaB0xJtww6FuIE7Em21lYw==?= <stepnem@gmail.com>, 
	Taylor Blau <me@ttaylorr.com>, Johannes Schindelin <Johannes.Schindelin@gmx.de>, 
	Patrick Steinhardt <ps@pks.im>, Patrick Ohly <patrick.ohly@intel.com>, 
	Kristofer Karlsson <krka@spotify.com>, Derrick Stolee <stolee@gmail.com>, Jeff King <peff@peff.net>, 
	Toon Claes <toon@iotcl.com>
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

A draft of a new Git Rev News edition is available here:

  https://github.com/git/git.github.io/blob/master/rev_news/drafts/edition-142.md

Everyone is welcome to contribute in any section either by editing the
above page on GitHub and sending a pull request, or by commenting on
this GitHub issue:

  https://github.com/git/git.github.io/issues/888

You can also reply to this email.

In general all kinds of contributions, for example proofreading,
suggestions for articles or links, help on the issues in GitHub,
volunteering for being interviewed and so on, are very much
appreciated.

I tried to Cc everyone who appears in this edition so far, but maybe I
missed some people, sorry about that.

Jakub, Markus, Kaartic and I plan to publish this edition early on Sunday
January 2nd, 2027.

Thanks,
Christian.
