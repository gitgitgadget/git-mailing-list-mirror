Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887805;
	b=Mq2lyiBo8m88IjhRhr6AOd0V9wLAdWtJPqWAf/HjSgTG4zR+VY97UsxuJIXzuxfJP6EW
	 nTaIP16wvmaBAY+YsDFLn9WzA+qv9+ZF38R/FhPFrt/gU4u26w00Wo0VvSggoY41jwC5B
	 D2j0upJ3JtIGsuz5Up8yRPSx2pB217A83fxvMeoyKpB5u2zmy9K2EbyCq0/jbkkU6Mq7v
	 ZGWMyNLTg+Gn8+AnlvFdjN7lG6Gy7VqIT13EpO5bsEmpcfkPpB0jKIjyEmAImRA5fPkQR
	 VWw3Ao7kyt+KWAx+1tmu7fvZV+QFzvfZvpcIxYqvFNGPTWRqIRj5qKEuDHksMy0P9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=riYqDlF0sOm0cFJFGLgscVI6RiFwzZPv/JDQNnTCGlo=;
	b=sADCeJkSpR56BDiUK7L0M6Acnp510iiCpAU0usyXErHG5BrIDw5O6beciYcTKosxpmBx
	 S3tDWXzKYKGzIPO1eYOYDAzRYlIwXE5CYNmnvtWeqi/0r4XnpFh7AbEGkKGBdhQXmvHHH
	 BH82kAuSKjtjMbirz7FqJ06apX1n6SgelnM7N9GKx0CRZ+27kKDKuYvyzqirMLNPt3tkD
	 zmL9IeBpvIHgd45Tt31TtjizEQHuFwwyYOqS+WicjJnq83wLSyEo4fvNi0lJVUYQHcfvd
	 HrrDIBzabwnlZOUzoN3vdq04Hg+uHVL3WQroiif/7lrY/tJN+n31DJa3MPYMgEOBF6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8rwTpP9;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06794606A31F
	for <git@vger.kernel.org>; Sat,  2 Jan 2027 11:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06794606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8rwTpP9
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56b64846dbso1640702966b.1
        for <git@vger.kernel.org>; Sat, 02 Jan 2027 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798887803; x=1799492603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=riYqDlF0sOm0cFJFGLgscVI6RiFwzZPv/JDQNnTCGlo=;
        b=j8rwTpP9VLiY1cT6kpigLbTICJfHSq5UAvA+BxTuFPO0JDT1R1++hnShch4E03FbG+
         0i9DEtIna5RUJBMeehACdsuBXWPGFOsj6sy0stmoocOyYqQ4FJE7KJk5i3xOOA20N8SN
         ruJ3TYFYYuI8ajnVugcE0kbQr5b+gRBT/uzjJesHZCHY2YisEpbi8GDMltkfozgdNoM+
         6wZE/KsfH6NpD0row4pDpr6nxWCokgt1fFLJbxxRyoQNuYX2AZnyeKvxs714Af8lzat8
         TKJtC2y51wuZZoPRNqQoJpH/ize3Wegf7+9ylkfflUSR5bG4IiwlADRGGpojONkrK3tq
         6mjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887803; x=1799492603;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=riYqDlF0sOm0cFJFGLgscVI6RiFwzZPv/JDQNnTCGlo=;
        b=KTjZ8r6uOsD2nMQQ04AUhRy5Af42SiJ7gWAqnWxp7NG7hkODQYfJw6K1nEi38ku7jF
         znoFC0cqRs0MSgPOTWQmL0bTLEPcmOWye3O9cl8ZxbXcyP8wxa6t9oDWD9gV+bqb/wAp
         CCuGc33BXSKTceUEhXbPsPEqHCxpcxdsoE/h1klLR++z8CbuUIoOovWD+PwUw5bwR+6t
         hAcDBw6Y55fCWhCMDmtiC7kl8tJt3SlL5ihIqSpoYkyvOy0UrQ+LwOZBOdllSUOsoZ9d
         9jE7Rt5eVi7kS7ETDVt14Lvba8EmQ5i5zKD/M1VjfQxiiT/ssT9DlOSqp7n81+kF4Ybx
         lnDA==
X-Gm-Message-State: AB4q+uGZvDO3ZjaVD6JKE4wUj9gy5gUbyc34CeSVoHMGs5+jh8/qzRb4
	oCmwvOqdT2ujOepv1rjkYDsVvrg1tZAPZmuxEFUWkKimPJRjQ4Yde6Yq
X-Gm-Gg: AZFdTZeqZ+V5EsPi5IludjTRmb0XyLofOPd/s/8SpSPorNF20njoUDohW0A5YHnN0YY
	BjgKOa80YkJdDFoQfhID6/h3O6HuvI0uk1Xnxju2lvYnGnTTk4xHRfNTtVb+lH2nyAc1i6lDFBh
	gUa+syZ2a4ghViaiaEa7t195s5xv90oJk8dqYHeDbbT+7VjBILaOD0uEsVQfuJF4W7k0OppQzFp
	fWn28CX74JPFbkW3NxcCWcrKFKP043zfps7KycGckrZAcszQbxe7j7EEMpseK1DnI/8i0ynq2Eg
	BIkGh3rmfaHg/eT/CC2D/SSQAbudL+e201HBxhn76ui8j3forI7Zkaw5ZGwzXQfuGgFoooiAoJt
	r09DceEOMv+Pkv+6WylH+7o+TnKyt0SCq03g1Rv6EJEzZGvCklWV374YU3KQRv0g7b2mDsJcZ1z
	GjjW/EWNdrlgasdHfXn5wAaMu/0QbhYvmTYR+Y4NyOt0nvudyvuFv7VKBguT288euOQcC0vNiGh
	k751ypg9aoBnb8gFZeMZEr1qgFWWHZ4eXlI+7xbS9ygZSMLrompa2DsdOXV0iJDZU4XJiJMKr2p
	VzT4+bu4qjSmGk8iM0DOs4dVFIUUMQZsIxdg0DX3VLQ0XEvs+V/F+PtOXjyXsm/jMZ3A1rzY4Cn
	ZpfqoL+ZRslc/ea8rWDKIXx0=
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c59ea7f83cbmr2161076666b.11.1798887803173;
        Sat, 02 Jan 2027 03:03:23 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59db6310e9sm1101132066b.70.2027.01.02.03.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:03:22 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Qin ShiCheng <qeesung@live.com>
Cc: git@vger.kernel.org,
	Patrick Steinhardt <ps@pks.im>,
	Taylor Blau <ttaylorr@openai.com>,
	Junio C Hamano <gitster@pobox.com>,
	Justin Tobler <jltobler@gmail.com>,
	Royce Remer <royceremer@gmail.com>
Subject: Re: [PATCH v6 0/3] repack: don't lose objects to a ".keep" that appears mid-run
Date: Sat,  2 Jan 2027 12:03:19 +0100
Message-ID: <20270102110319.80775-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.80.gdfe081ffbc
In-Reply-To: <SJ0PR84MB299303CC556B625C8C2F9EFADD26A@SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM>
References: <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com> <20261223091114.94063-1-haraldnordgren@gmail.com> <SJ0PR84MB299303CC556B625C8C2F9EFADD26A@SJ0PR84MB2993.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qin ShiCheng <qeesung@live.com> writes:

> Thanks a lot for the testing and the careful review. I will add this to
> the patches, and wait a bit for other comments before sending v7.

Two suggestions for repositories that have already lost objects this
way.

First, fetch could explain the error. When no ref points at a missing
object, the first sign of the loss is a later fetch that dies with "pack
has N unresolved deltas", which gives no hint about what is wrong or
what to do. When index-pack reports unresolved deltas for a pack that
fetch asked for, fetch could say that the repository is probably missing
objects that the other side assumes it has, and point at "git fsck" and
"git fetch --refetch".

Second, the geometric task could remove stale temporary files. Each
fetch that dies this way leaves its "tmp_pack_*" file in objects/pack,
which came to 932 files and 2.7 GB in four days in a repository that VS
Code fetches every few minutes. "git prune" is what deletes stale
"tmp_*" files, "git gc" runs it, and odb_source_files_optimize() skips
it for ODB_OPTIMIZE_GEOMETRIC. The task could do the same cleanup as
prune, without the reachability walk. Royce's patch [1] registers the
temporary files of pack-write.c and pack-bitmap-write.c for cleanup,
which does not cover the temporary pack of index-pack.

[1] https://lore.kernel.org/git/20260925205633.530651-1-royceremer@gmail.com/
