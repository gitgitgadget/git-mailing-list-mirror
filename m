Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663812;
	b=nLnwrFdmgNW/EYIc/hOWWDhXFtEW2z1Jpq4Cm3F4xnKAMDr2bxIqpJPNGkpVR74XEGO7
	 ojGUWPHLJbzgR7CeU6A8scG6gh8wjVJY6sT7GSfnjn+q6vYtnjU8i/W5FGsI26cYOFuKU
	 MjEzSi4+ExOlBeT3m0xgnK1NxDy6wvmJjt9dmrwo0gqq6ATFkarJnnWCBjstdJf1o02tw
	 SrHcO5zFmKQ8KA7+h47l8bvuA4raL2wcQPqBzoway+qHzFBPX3M5lMUhBp0gObzHVIxTc
	 Z4yBB5ZZITV6BJnrqYMQHDzu7zaHfemU/mnnqX6Dcs2dmZ1OZJ1It31Q6D7InV6yF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SMovf5+3YB9VqC5l+PoQaFbGRd2ZKGxNdfAxk0HQoeQ=;
	b=LQMNqlyrRJq9Q3H/2Z+eOwZkzawn7HcLq6ndKehmi7eoLA0FNqBOtIcVL2crE3ch4G/Z
	 8bZemTJjNpKF/DQxZXdC3QzMo2ikL27UaUr7oV0R0O39v/xmfRLMDN2D8G486uAQtLV27
	 9qWeLvKsWg0w93vj04XK3mThR6SgmCcliVc/Lj3kCXhvB0nBHTXPuF8ATz5WaeCHRM0zF
	 fgf79m5Yfk/4FrtdzHw5plHR3n7HZ4AGSVvy5Du9fU/KqptZe7iAs8aGwqL1p0ch/Bt0E
	 2RiXIcQehu7tgwHSRIXqCd/t6O8CWMhXKVHMlRPRYrt4M7+K0GTJ3T3HddQN66qn/SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PQx/Fen2";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4A3606A33B
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4A3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQx/Fen2
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4214088c88.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 09:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663811; x=1797268611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMovf5+3YB9VqC5l+PoQaFbGRd2ZKGxNdfAxk0HQoeQ=;
        b=PQx/Fen2TPloRi9hj4K6d0NexuXB5/Kh3RDyetWyvdilogo3PPL21qZ0l8DM/xoHy3
         NJ+u3yKGiia+8hEISCjLDqFMQ3kowb7iS/nx895JwEFRUOvoQLNhnMY6xGCzNv5m2/rA
         mDRURf7cr+zSUHd/x01FZOQnNzeb5wiBiOhVD+S2219mIA9JN3Z2gwPcJYbjt04RKruo
         DI5P+Pg2VQMJ/iIqz+JEayf87+U09FAW9H4F1424fT1cfQS7dc8KvH4ULXPr4qTWa+v9
         nL2tg4VT6M1Gqotm/XEq3DNX6Q5RaMnAHk4pKWgsdZrfR5skPlmXUT+sQ3iQdS2xGUZg
         Mq5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663811; x=1797268611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMovf5+3YB9VqC5l+PoQaFbGRd2ZKGxNdfAxk0HQoeQ=;
        b=rOrh99Cg8CzyEZaVwJwqLh7casQS+i3Qw2t/VdY8BIFgdLSEY6onO+7933hQP4SfA5
         C9rH74jH6JwZRntbLW9Go8mTDnZVbv/uuSjodlSObp29cWSDOMtpMO5lQLHMuFvPTq3s
         1Vi1u4PE+cpmze6BUfLllFdCHPNr7qfIvKG81QaZs91qK77a0GTyKVT0OUk03i/VMOpA
         uOF6Lxwr7vB5CmO0oFeDI6VtWoWoWmblR1QiyKH43w7kSUMMkGr/DaSdY/qeebAR7d56
         OnQUca4C5PzRzFZ6/AOTOaORzMonXRzgkpPyZa0lKUe6HFn0D9QWeRKCn6DhMfP2PQzB
         kjDg==
X-Gm-Message-State: APuU4Z+F30WX3f99ISKqVTbvjcyDIXuqAibGNgg9Y9JQN0CFl8vbr24s
	0HrtvsHtPFYrmJaKRRqpYNxcSt9sA5Miuh0/50P7Gh/bQupJm1P0y+1C
X-Gm-Gg: AZFdTZfHjHPaipm0bzlRrIoQoc44ULSYgWuEzE/yxauyzaERDJWItTbg/Ire1z17T9J
	ZiNGY6+vDRROCzo7oxfnid4TGqhpNX7gSU1iYi21HGu7HCCEX0cSi2P0qlBZ5h7hjMj++djnBJo
	waU9/hyBD7jMUv+emSV90mhJpmR5p161FRCOnDoKPIPtIpjqcYdnK5Zjxor1aBjRMtrPvuiliif
	MnQwkUqn1DL7wwDfVWBfsYwU9hRbA6+5wEDKaRGWp4XI4xQPh8qMMFfGQxvNEyMN/72tYFoefbj
	uUUxixhukMG4rc+GX8TIAzti5fFOtw9r8hAoeOMMFdNFJgshNWl8mzTRbom3flLbrJ6P0gQYtJy
	/kX/AQ4BX9JfVUvgDWpbhdkm54qUYUOoo9H9pKrURIqXSPezUhh88d3ogo7/HhF1tKIBbZhTqV7
	1IPcu6y6nkU2WnrDVTTW9g8pAPhNImHO9anO8vS5lyLHvN4sFvF505IHbFSjQvFd3Gbs88D+Mvv
	wTcvIqoCjTAhGOw1DJrfzrm2r72DPWAfAcolFBO6LAEUWYFjQj8FfYSgsUV/ArHDGS/Y/Y+nZSF
	VQF4Ln0nfQTAf5qVPL6HuAbBxbsERwNBE8EMtcr7t+1sMv1sBRVJr47OpmXzTP8ClLR4t/QXPGF
	BqjFLa40p3s8a5z9wmGsAog==
X-Received: by 2002:a05:701b:270e:b0:1b3:b53e:b4cd with SMTP id a92af1059eb24-1b5d70f488bmr11155240c88.21.1796663810965;
        Mon, 07 Dec 2026 09:16:50 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm37219444c88.9.2026.12.07.09.16.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 09:16:50 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	John Cai <johncai86@gmail.com>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: Re: [PATCH] reftable/writer: fsync table after writing its footer
Date: Mon,  7 Dec 2026 09:16:42 -0800
Message-Id: <20261207171642.14606-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <axZZP8SYw2bzX0tw@pks.im>
References: <axZZP8SYw2bzX0tw@pks.im>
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

On Mon, Dec 07, 2026 at 07:59:11AM +0100, Patrick Steinhardt wrote:
> Let me know whether you'd like to work on this. If not, I may send a
> patch myself.

Would love to do it, thank you! I'll send it as a separate series so
this one can go through on its own, if that makes sense.
