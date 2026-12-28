Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450365;
	b=CwCtAjgd2JxPwvnAJU0ROTGDb8iJzbD7uDct77i/ePQeBcAFAhez57EwEjCEUN7ofS8j
	 oEYI+0GXZQ43DhvTayXoZE/kDXwjGwbJO5OMw0C5ry+sewRcZc+gb0m8YJ3A3xiX6+P95
	 Q1/Utu26GlOGf8LCf+f3dV9CUYyC8itAw/g8kmfBLduWwSooPbj+OX7f0GZdKgTytab7l
	 zBTJw6ZJgUd1Ma+C/ZZTsJJqHwSNTJdahvi9Vz5YDl5ywNyaule6sRcVNIlDY8Dr2Mt3a
	 XufjZXKkFDXR6r6ndvInbMP1x+lABGCU/uxKQ6mso0HPd0obq30s3AEjdb0xVJ9ecbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VTURUXKqqKEchsCsq3GGBqMFzSRNcAGdYQLfbptsFSM=;
	b=JTCvD6OGxPJ0uTdN0Rf1JkdmENzz+D8tD1i9w6b1DqFBG7IOQhMt40NcV2t4guZamyJK
	 IGQVcNYU5zEX6IDcmtHQM4QUK1eqE/rlFnEDFMF7hqb5VHJwrhkQDZXUVztTgEwy8LB1Z
	 dtDkwJ7BOFBd+tgCKV8h4AP0nTFREYCLPqNG6hdRqAOZfFe3Y+IOm7WWtVqj6ia5t6chg
	 yPE03I4SHRB2wun4ZN+IOXH0cdpQtixc3WqzeNTSptI3yWXK8dgLhiZRnObrZBImEpC2a
	 iQkVbDPD/5ByEYY9n9FAfIdCOAHHQfnBFZY4UCn2gGUN+RR57rlZKst+ympJIwiS5fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pATEeEiY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B42606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pATEeEiY
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d6231bbce7so3648970c88.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 01:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450364; cv=none;
        d=google.com; s=arc-20260327;
        b=OZvTdSfRF93ts9vvK7lKzKaZnkdiRvSCzYPSi+xbv8B8LJ/HlrfLSa0EVTzuhUu592
         MWyqAT7a7jXvwEAQw9g+cKPWHcxyPIcIUPfoecubofm/3HHUSoh2Rb3x1cCrPTMKNtsM
         jcdpztRXVtiIjSc/DPcVbR0wc425/u2WMDM4AwN7bKCjuseFIhI+3Tn6W1vasTG//iS8
         SkNbAIGuLAwdEjk2k4nTyyPf4/orS26SKSmOxTgePrTeDn1d1744yOqI3SZRDzdZQTQN
         S76bWADWlc8zVuEgC7pAogXrW2Olaow+gnQfZHCRaGerp4F8HnV/GMtc6nrBXPKXJL4q
         jCWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VTURUXKqqKEchsCsq3GGBqMFzSRNcAGdYQLfbptsFSM=;
        fh=WJh2CIzw7CeS434G8bRI1nhYbsQTe5HaEjGh71m/jRQ=;
        b=MtBLBlyKaHYBr3M0cCj+TCeXmPyLOEL/Jrr1qWmABocHRr5ElVZl02YnDh1anJvfub
         5lAfb2DRE2KqZC5/jW1US30txHQu7JJ+0GkkHV20YAAPQ5lMZ/J6JZtMFp3x0YMKQT37
         4x3Xguh9qACzFH9Yg1P+JCgRlakGJhaCPh5vl61G7xFvSCl7poAxBf7ih8JnrFx+DRbm
         HOWkd56/Fi8rf3K2fVl3IW9yPEZQZuYwG+gdBsQuIU3qhZp37O7hRxaK0KICWlQZMYcK
         sfK7sOzKMqn5S5rqOlSjZ2i2MJF9pkLqj/YRGG2DQHIbjDcn7/1rgQKHGNa/kpqkvG17
         fatQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450364; x=1799055164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTURUXKqqKEchsCsq3GGBqMFzSRNcAGdYQLfbptsFSM=;
        b=pATEeEiYchlqoTuxnZjUiBC+Ygr9pBMG4m/tUnw+koqdXYKjF6bLMgbUBilqtPwS7o
         H3k6EDlMwwNFUlPq8U947y4MGFmcCgXFxmLtje0uunZQrSezRb4FFTYAvcRc3cL73owe
         0+e+dxv0EwutWl2mSfazzwjfMNBC/atgqPmXB5UWeNN10jTqUAJqcMvR83BaVitl9xFp
         wb1avHnsIlpG2RfLMIdto7x4m2pPTyTcuIGTDcAwN+6zRZ2/51ur/cABY0rfD8mgUi9s
         ajy/5DHwiU0xJjRYBmnhf6VMOvx86YbpuQlGNNZmPFrUTypq8AQ4RHf2WA9FqTHXaoTc
         /a2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450364; x=1799055164;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VTURUXKqqKEchsCsq3GGBqMFzSRNcAGdYQLfbptsFSM=;
        b=bN4O9bSz1uAIMXrTgvxQrdaj131rpNvxJqqVEUl7Mv6dM6LXB5+JK+KZU2G0GQljJq
         8gNfq5EeL/ArecEFBtXjDxBLR77YlwtPgOKrEbVUoJ3oJylwW/itNHoEhQDgnGZIdgt+
         BqpWP6GcFPFSAzlSOj2rxGp/1p+qGcsB4KcosHxZgKvdpW13B9iD9ohPfOlR4Kysk4A1
         e0iJKbdzByy/vLppFh/zpM9K33R0UnOTUGK0IexdV5Ct/BqS5FVfog+vWNPuNKn1eB+m
         zNLO0AqPNf/MgoZxbIVTNuN+llWRTiyhOHZ/1ppBvGfC41sH6eRjYAc9iMZqZoGsEPEC
         PiiA==
X-Forwarded-Encrypted: i=1; AL+hErHeLRka0VLnXDwgXrBoBoPgF/9Fy58QuJrKo5xhyLgLq/L7OnjGa6oGQYnbO5I9XDuzCwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTtYPfIReWZdVrpGot01e5n/eeAcqiyGt8EPgg2R7gBMuzd9Xa
	eo4uAu5FlNBghI3rVF4Nip5ClENlbUz0QrVCkwp+CpYHsoa7TZ7xTlXwgADol8FZP9mubs4W+jL
	dpXvd42HCn2/t3NIj8UE3iMcQw+pcFoY=
X-Gm-Gg: AZFdTZcNnkSzxBN2vZm7uLBtWRSOiz8nD3/73OK91+gQ9hw6ru1dqMvHj6KuWjlZJwC
	GNFJjhp53vh+AQmhUlmLExdUepqB6GMoyIyxlB9P2jFFyhDQx8yr26mbSiLjMwZX+GVXktIIsb8
	ORb/yMxO0VMBf35tiT9JuBRemZgqZSo4j6SmabrdnJKo8foVkUDHcn1W/3/2cAmWQ+E0kbgY0c4
	m0AfgT9lVJhdnO68pq9KWzEZuWMx8//DkTpYaei9ergyVDY4YJQCCpMP1iv7CJ2Y2YbB67mtlyj
	QBePDovs2E0Uip/miB6dAj6hTqK4Fd3tj7kHLeXY+xp+RgW0emDNMZ45e2QqG75x4DjEZh4D5Dt
	I5sfhxMyZKUAmO1OCsEGTaFc+0EDppudVuGX8eQvzo0YO/i4KYbAQiTbyXKu6Gomq+ca7s3zGUm
	m8sCBR8aZxoa9VyM1qYzIzWIdY8zCWigMnAvoaAO1Y0sjrybCaTpaKCF7/jTX+QYbwy7gOZcxk3
	DcBouNlE+5vK4iXunVDEnKLSs3dEkySov6Dt6IgMJozUst/GauivWw=
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id
 5a478bee46e88-38c6400f907mr18884854eec.6.1798450364140; Mon, 28 Dec 2026
 01:32:44 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2397.git.1798255681328.gitgitgadget@gmail.com>
 <E4BA6859-4617-4446-8FBA-06F8286FB0F2@gmail.com> <CACTEQEmrW35=fUAunMymh8mjvr711Y3y8KRXvO93sPOC3E5GLQ@mail.gmail.com>
 <CALnO6CATTOVqDqgspExSC7HttSGYKXgw3-ZTKpkfcQAqp6Ef+A@mail.gmail.com>
In-Reply-To: <CALnO6CATTOVqDqgspExSC7HttSGYKXgw3-ZTKpkfcQAqp6Ef+A@mail.gmail.com>
From: Sumit Kumar <sumitkanpur2005@gmail.com>
Date: Mon, 28 Dec 2026 15:02:32 +0530
X-Gm-Features: Aa3M54pgtY7UsBs8g1RpH31I2Z7uOtFGAaD9ZSZr4o5ekYiQ6j-hyI_IyaoDOAQ
Message-ID: <CACTEQEmcpAEnhXZ3c74R6vPtsnCWsd73n20EiFC69-866JGW=g@mail.gmail.com>
Subject: Re: [PATCH] rm: avoid rereading trees for every path
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

Congratulations on the newborn!

> we repeat those reads for each of the 100 files?

Yes. Under strace, "git rm 'a/b/*'" reads each of those three
trees 100 times before the patch, and once after it. I'll use your
example in v2.

> But I may not have understood the original sequence?

It already checks all the files first and then deletes them all, so
there is no read/delete/read/delete today either.

> In that case, wouldn't the gap between reading the "c" tree and the
> last "c" file be even longer?

It can be, but a tree object never changes, and HEAD is only looked up
once, so that gap is harmless. What can change is the file on disk, and
that check still happens at the same point as before.

> So perhaps the concern is that "git rm conflicted" must work in this
> case, but the diff-index check would say we can't throw away the
> changes?

Yes, that's what I meant. If both sides of a merge changed "f",
"git rm f" works today, but diff-index lists "f" as "U", so we would
have to handle that case specially. And you're right that our side
normally matches HEAD there, my wording was confusing.

About the manual: the text below that example says the null side is the
one from the index, and here the left side comes from HEAD.

I'll change the commit message in v2 to drop the diff-index part. The
code stays the same.

Thanks,
Sumit
