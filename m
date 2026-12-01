Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136386;
	b=WXnVokzlMZciUp3PvNUHdQ8rq39uLtVPgkPZbN9pb73VfpbQtIGO1EtXT5g7Jf1NvpcY
	 CT2A4GF4O0IPt9tjPZ8oTJSbq+THJtdzMMLGDH9/Ko0o0uMfZLrdaq2ApwYmex36sj/Cs
	 Aooy0SruDjNSW65WD6OtLcbv+uScZ6TvcF+lzCjKEXENK7rj7fsX0f8MjxK9++wan/z+V
	 nxerFSzpM7v0KZDSBBefi+OwINH8DhWk8zumHrnHWZnoWCYfzTNWZ+RTbUQ+r3SGjw3yc
	 TCTy1D4EEcPc3AGDABCbSlq8vdeQ1jiRP998K1fw4MESEX1jxcaLLeL4i/Y8b9VbGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4iDKEofcrFJlokpKRUmnR+o6nEpXLarU03CoyxOuFxk=;
	b=hhC8G8RMxr8ynTjO9rPYXF2A8mvK9K0kMZAVDfHRuL3b+dpfSZT+LTF0dOPauyNX4pKX
	 brtiXLa1VI4DWAkGNmnuNR7CGm8E8rz8944W83bUkXUqbDhRxSlIR/xVlzRCknh5fcVQm
	 eJR3d2PLKpZkdb9aCrOrfGgFJCoSIsjw9VS+imfW/MaJdsdzeKsj/EP1t69OoZTOJR8dM
	 8PCElcBvG8i709vjwXz4x0TJx+tum0Ow1oZlbhoPyurXmD8WQ3rkGsDQVGF8dOaetxdxW
	 vOxdzVD8/cTESB48VJecLHif58J0YGCdz+LgxdgkcL3dS55MqUQDxCSAGsxiKIcJb0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CluG/vLh";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C54606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 14:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C54606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CluG/vLh
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde84cb8803so3567351a12.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 06:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136385; x=1796741185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4iDKEofcrFJlokpKRUmnR+o6nEpXLarU03CoyxOuFxk=;
        b=CluG/vLh+QF/cQ8lNNf8ODGnOVSebcC9H2rIbz94FtNSTLPOsr6eOjcKYtriH/8s+z
         ltL0Ce2EeRbo8lPl3Gu3sO3TTmWiBYXxT+InSHq6PTSbqZyU9oYBiov1ZUWe5nvQg/+X
         5leDIqShcqpNGFiKPa0UNLzueN/o4imDMVNgADZWPUM48nPa9ZgBEP0TNtYyPWITD3pJ
         JGXZATxiwdOzmTsQYdVtZyno2QDeaIimNhbGAqPtp+WXyEs01LLcGVdSJcT8oJ+1pjBw
         UW4k2hE1I9aFNicad7CAIyVTJVf8NJKZQGluvEJTfTig+oF4xuZzzO6weyyuXs7nTppN
         ObXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136385; x=1796741185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4iDKEofcrFJlokpKRUmnR+o6nEpXLarU03CoyxOuFxk=;
        b=LruTT0moWgdFtG+joDp8K7HDhyPleYZ/Ocv+3eb3REv7F1luIa8pVfQnKuGyX/Nwj5
         wN/pD1a3yUta3UUu8YzeMwJKH9GkPB5c35SH4wMcGGcDV4iy38lnENpqkRq85S91+p6J
         FSEJ7GcTDbKr3ayizOTCTppdz1u8GXjWgQtk3rn5Tpeun/ua2a3y9ZJVct7+7+yiyOi0
         m2xIQ8F9Ihsgdn0B4KMnz7TujNnmJ/Y9MVfiywaoORDQseQy0RLsf7wtk/rho0R8jMrI
         uggusfCOPaAUdYaec64dv4UhE3V/4Z8Psr0FoFHHLUcKkT5gj3vhuxf0EmDC77d+hZgr
         RGiA==
X-Gm-Message-State: APuU4Z+Y/CJ/pJ9usEcKkUnW4QibXhbj8/7HaIEYS5+OevmLSQOK8Kn7
	KSRfalJ3J1Q9hW658nTOBIFpCyR/aNrqa3B9lo6JmOd2xNqlJ2V+EzTF
X-Gm-Gg: AZFdTZeH+KAob2lEYM12/GOH2Lgk/cTgFIrYbFe0meNsBzuZePXakd3b2+qD0ahDqgK
	BBY8vDv/Tqm1QxRcUg1C5ZRNWdALF1aPIl8O+k2lIvtPUyy8UIzcuxiKte1fNjIx4lo1PahkGdP
	eQLCg/boEZgP76rWMkyyVuiJoJLhXgMPIoAFqVmu5ejqDo2ZXLRUKdP5euWDJzr+gGgs+vxzhDh
	Y4VUSADRPYQAZxsq8dFZDe9GXMwc0c8UKcFGCHeRgl/i6yQdM4woHJVymTO9lJrbuTB3WbX5g3k
	NKPrS/SDG5tImJp6Q/1Ay2Xx/fd4vnCru7qUSCHTauE6L3wGUBmy21NDqx8BFAC9GE6E/VA6Otp
	EF3RWmox6uUjDk4OXNzXeN7/D8+wTyVR+GIdhERycQFMR9xpAyz8laChGnUAIs13syxC8aK1n7+
	71YFGg3LrV3Xtay6RdzHr8/KFti5FKu/u/0qEFcbP9k+A6cPcaaZRNcJMgpcdEjLekh4VEPg7NA
	VYMO+SZCd/W4m753xhGdqtUloNfVJk5VY8jzihAuc+tRNgA4Eo1o/taJQE7/IP/wniVjJxdMqAx
	fK8co57afNy/ldMTyRSycPCj6FjO9q7hLYPfv1/8XNJ6Z83ZkI5pOOBcNxJKGppMcajTBW504gh
	02BFRsXEBD8bHIHxC27WMFw==
X-Received: by 2002:a17:90b:5543:b0:3b1:6cab:f68b with SMTP id 98e67ed59e1d1-3b41c8d49a0mr37480207a91.11.1796136385332;
        Tue, 01 Dec 2026 06:46:25 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm58044780a91.4.2026.12.01.06.46.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 06:46:24 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>
Subject: Re: [PATCH v5 0/3] bundle-uri: do not die on unresolvable relative URIs
Date: Tue,  1 Dec 2026 20:16:19 +0530
Message-ID: <20261201144619.26830-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aw6-7tJO2kOwKL7U@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com> <aw6-7tJO2kOwKL7U@pks.im>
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

> It would help if you could also include a range-diff between the
> versions so that reviewers know what they need to focus on. Tools like
> b4 help greatly with this, as they manage most of that bookkeeping for
> you.

Thanks for the tip. I installed and tried b4 on this series, but it
seems that it needs to track the earlier versions itself, and v1 to v5
were sent without it. For v6 I am planning to add the range-diff
against v5 using "git format-patch --range-diff". I will use b4 for new
patches and new threads.
