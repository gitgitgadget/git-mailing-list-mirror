Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798727712;
	b=Xfr9GvwtVZt1Yq2j31C4e00ZeLRoDFCLMczPtj+Pn7DJo9BhpSV6QXJO0gIHXb/9OWXl
	 djoKuq0qjH+/1nCBITRQXFbSPlz+cV+B9WqAEuM/Zvgb2ohhrHNO463ptHXHD8yEJrlT7
	 Oo/GSoDvpL63NcEHUcKCiqQn8jP6XYPBmJxB0y1kHPmuifbBVzWB4ku8sBa/4m6wTKEOh
	 yXoGKJkNsmDnNoY05h/evGwU6il/7tXqAYdMZaf9GemPIN8kp51j0MHUOo/EqaV2PSFx4
	 SwtvhZg8HMjfGRhEKprzfRNqnkKq8mvVkfQkM11r4XPrhkInFsyV6tSs5MZubX6uvgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zAe4ueVnX6MyzoqdboNL7oXMBXmT6RvfzgQD+KynWz0=;
	b=yx1VWvJdhdMNHJwP3p/ImGMnP30IAivPXrys79vjStJqvZNFIQhW5DYtfXOWqn0tlbrJ
	 1hnrH4OTgefSX5N/tcXzxQVcs7+FbdVjlXDEPkeKoHyTEmLzo3aXzy6Gq2/wccGZLnjt3
	 7raXgkM7Y6PoeCxBvui5fCRaSFdJWN2wwF9qDlI7yoPR1fpZrV5podieoyueqR76LGrCn
	 FtN2fjJ+W1oAW5l+OQMp4Tm7k147QlQPY3QOse8PzM/k0XV2M109LZC3fyxOvZnuYBzVr
	 xtJ7WiNVqkfs0a9XGqv3taIu5W5cB0+SBB+XE1QGsP7RzIqejBu4KDkMK0+AApyMQSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6G7r1PD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309A7606A683
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 14:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309A7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6G7r1PD
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3bc15456ac1so1894667a91.1
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 06:35:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798727711; cv=none;
        d=google.com; s=arc-20260327;
        b=f8WWywt1ei7lGomfiTFdqOCMyvIppm8GIqrVg/RdAwT4oiiyonISBituixexszVE9h
         lrWyNmWXxZUcaWKF531d5B1BT5RA9tyZb/fzk5aWFlWUbKI+MwbomoFIaRycvrH34jsg
         6pGAhSSPa4Hki9mRlTekdLP/u7rjklu1ltrSWo+NZVOeQgNIry4KT5NKwP7hwJADwLRx
         AyqDEMAoOL5IXFJav7A2tYCWVZ/ZhGfk0hBhi7to0CmusonAlFvUJItywNGszxIQgb+f
         x8igroD1RCOUB4gZm+WNBivrv04ZuKOxD2fpvjR20kT61+DiBTg6vhJmvYOqXHdnUsPz
         Y81g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=zAe4ueVnX6MyzoqdboNL7oXMBXmT6RvfzgQD+KynWz0=;
        fh=IV53Pg90enUx6eDpdyFud2kNnw5w4sMFeV+4po7C3SI=;
        b=XIe6S6UeSR4NQ3b5HW7bdCAJG0j5ySIeNN3Dy4y8N34qIDJWvkDwKz6OOZfjeKz2TT
         v5dTPNdpK6r59/N8cfVEfWHLRiqcD715GGP/1ULEHVxSTonM2ldvf6pD3bzvyTikiY73
         w5mQjjs8dZsJCeGotZWK+khuU0HJzGA5512HGRQ2QPCr2wJGtK/fzvUYQPC5jFB54+Lh
         ttHDGqWHie/MQXLK2dMqEBoObn1BP9W+i5pPL27NUlDLxBwUtgcwUc5GvQzXCCW5sCQe
         RKWWokYjgQnFjJLTA5lwzTfEDHf7crqOZEILnoysSgAEl0Fqs5Lb+X7OYtSwAf9C+1/N
         kWRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727711; x=1799332511; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zAe4ueVnX6MyzoqdboNL7oXMBXmT6RvfzgQD+KynWz0=;
        b=h6G7r1PD4yabqeqmtxBbY3XwndedGX0EA/awoyX/PJvoCUNEO/KEPqJ9I8F1e8BVGd
         FQnSAi2gV7lgM3vhf3abjm1+TM4AQxK0lwQ7zX0cXDVlRzpfOM09TVcHaxE94zGDFIfw
         w02G5sIOK6h/tIroqKQU+aejofEqPBc0iEyxJA/LjzmfjhrG4RZmbV/rgIibarnvTNCy
         OPM3SqkCtbCCjcqQKvK6YmODsAPEyd2NMUpqDcupHEVbzEJajTSD+4SclJ1658C1Pm+v
         8+w+Y+vRxTEfD0T1vpOxmNzNsWEkQ/2jv+slMqgQ58Vkw5elFELQccesv9Aw5r4Irmj0
         CiNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727711; x=1799332511;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAe4ueVnX6MyzoqdboNL7oXMBXmT6RvfzgQD+KynWz0=;
        b=cmoxcHUmbxthH9jsKUUvOPQb2YWMAfTL+TBXnfQHetY/29moIVo2Y+e+SUiNAr/QAk
         FM/yiq9cqgWc8W6iJoC6Xkg6f4iCd0Od3ELb8RYufbPcXcqGQpPdr/lbObPdE3VuMnzS
         4iwbhNWb+dKUNebdQarOmx0tGqZwZwVplGHLKYRViORTq+hokBVkUuj5svzjU+ttT/dl
         SYagq9cvO137/H5y12YgkJzQejtOBrYTKE4mqLJob+/0dDz9MpIxaRV+/Sc0kgW2LlEY
         rc2SUPwhzmYE2UWVQCkiEa9QKHT2Mncr+vlqf7q8BUEW+BHujSdw4KE9XaMfNsF2FLUS
         Exrw==
X-Gm-Message-State: AB4q+uEo4FtBuJ4WA0UVl6hjcXdIOZFWKQ/35j3gcJPysf0ejuMJKPWq
	zxORTui42QfCejti1jTILu0t+Qw1Hx6vdLsysM3HB6V0oM3H3PP3vZUtG2EsLJe/oEAVHTce58F
	R/pJgY5m5Z8MwZicX74x3+a806Gcz4tvZgZBjmxfWHQ==
X-Gm-Gg: AZFdTZdphRxEc46DON8c5hKhP2eGt63A7c5VMtBXIzhpcew3XW1oWH3QfSNkBEjeiMj
	SF19yfVkzeMLJCOnbWPCxzT506zbi01j7k219jBBuxAml6O871ndWwHITkFFFxKXSQsF8McdyvW
	HDLrgrJ5yFAlolpt1xyXNVSEgGvwDo9M8IjaaDwtrL2gW82cueGd176Bc5DgjsHfwUjl8965iB5
	D25Q5ELbkJF+aOMkBnQ1svy5XPdqxEbS0jD+oCFpXGIWmcSRK7I9tXJ+z0k0YxfagqEXILFNGaN
	stdGT3ry6zZHg5SO3mnbJGFGt0ibdw+nWncJVRQ+imNtguSyKuEtlfXe0C996COhGS8yNCEo4bz
	C2TIA7XO5LMkKL/2wOJigIBpjtxMAHJw996dRbcOtN4e0H96tkBoRy7CToUE=
X-Received: by 2002:a17:90b:3c83:b0:3bb:ac94:3435 with SMTP id
 98e67ed59e1d1-3bbbb4404d1mr23256164a91.15.1798727711098; Thu, 31 Dec 2026
 06:35:11 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 09:35:09 -0500
From: hxaxd <hxaxdcs@gmail.com>
In-Reply-To: <20261231090816.275959-1-argenisleon@gmail.com>
References: <20261231090816.275959-1-argenisleon@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:35:09 -0500
X-Gm-Features: Aa3M54qC3Wu9YzlqFQstPvyEZFOMiv4TNPnmQhhzLnIkJhW6hqR6OQX83Wk6gIM
Message-ID: <CAMHfz2ULeGMqFinU+DzbLmB13LrneLVaFLwgzzCN3-HeG2tfww@mail.gmail.com>
Subject: Re: [BUG] pack-refs --all can lose a ref deleted and recreated while
 it prunes
To: Argenis Leon <argenisleon@gmail.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Argenis,

I reproduced this on b8df996a24. With 1,000 other loose refs,
refs/heads/a disappeared in all three runs of your script.

This race appears to date back to 2006, when two changes to ref
handling came together. When 9688460152 added "pack-refs --prune",
it checked the OID under the loose ref
lock to avoid removing a ref that someone else had updated since
it was packed. Shortly afterwards, c0277d15ef taught delete_ref()
to remove the packed entry as well, so deleting a loose ref
wouldn't cause an older packed value to reappear.

In your example, the delete removes the entry that pack-refs just
wrote. By the time prune_ref() locks "a", the new loose ref has
the expected OID, so the check passes and we remove the only
remaining copy of "a".

I tried checking the packed entry after preparing the transaction,
while holding the loose ref lock. If the entry is missing or points
to a different OID, the change skips pruning that ref.

For the regression test in t0601, I used the "preparing" phase of
the reference-transaction hook to delete and recreate "a" after
pack-refs writes the packed file but before it locks "a". The test
fails on b8df996a24. With the change, "a" survives and Git still
prunes the loose copy of "z". Your script also passed all five runs
with the change.

The extra lookup adds some overhead even without concurrent writes.
With 50,000 loose branches, "git pack-refs --all --prune" took
about 150 ms longer (median slowdown of 4.5% over 10 paired runs).
With 10,000 branches on tmpfs, the median slowdown was 5.9% over
20 pairs.

Given that cost, I'd like to look into this a bit more before
sending a patch. If packed-refs hasn't changed since we wrote it,
we already know what's in it. The part I'm unsure about is how
to check that cheaply without missing a rewrite that happens to
leave the file the same size.

I'd welcome your thoughts on the trade-off, and any suggestions
from the refs maintainers and others on the list about how to
avoid the extra lookup in the common case.

Thanks,
hxaxd
