Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798078673;
	b=e7DfLC3hcsLeFCHKmYXoZH7D9fWI5uo6RCHNoLrlsf/Eq6WJwDhPLf9I1govMDf0vgwT
	 3loebdm+jeo9sr0KKNd6z5uHqO7sUL/hAmx0K96xAvT9BSddd5XPSGgx3Wf+fRfE+KIA9
	 EYyef+ajsgciO3IMRHVcLSJe2dSYoPhyrMAxul7fAkoWMJqlarMm69i6xp/KAVvZzcwFt
	 TGnsV+L4tt8jNcTtwIGxntGOHNJPHKMCSby6/9T+9H5Jp3lpSuKdvMWwhgW9bm50dGy1+
	 p1IUJAFiJKEZRqA0tutYKMNg1ov6Mmhz8m8cSjz/Ip0NNdDOCJ+reIJndMcO0f/bEGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LZPGSA35xZ5xKkVm08fVi8mcy18uaAYy6O9831xD6CM=;
	b=kHrrz8UB/tX+EaoXrA5dkKFeHhjKHPP5+C7bMT374Gnv80GVyJbt4NYMuNZw87sM2NQE
	 4Or5rkEXT4KnSKvZEQxe5Ig1MdluxKcj1Jp7+UNjpfTsitHuBV8Al94gta4lh0Gw02zwQ
	 +eMhqt948zQLV1g63Mq5JUK4E1SHLQ5/J2by6P6OxFELvFErIpNQmMEIlTUsBmihZwtWO
	 MhqCGRGGrB4Gr5p2sLvPC0RRjDIc7GHQ7im3yF7QGqceL9Zasq9GW7onamkKzOaz7z4yW
	 jvKPgISjBi1ltXKut8PcmAWkoORFXCfxuzlLpY1oto4H/vb2hvP/b6iaC+bvyMubr1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWhQ8Q8i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0077606A333
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0077606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWhQ8Q8i
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92483006dbdso22464316d6.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 18:17:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798078672; cv=none;
        d=google.com; s=arc-20260327;
        b=Ak++A2OynBl97mr5onoKjC1T69xkwVnrbzc0amZ1ZPv3gaU+dHxk/vPTZG/x+4NqjB
         7WdtQkxjka9SJ4UM55YgV/t35yJIyiwydrRTOK4AzK+6Bg4pp6ZZpA/nbeQtct6Ao21S
         b4SRlWtYiMGFVc00eqaLm+KJEDYyuV+sS5+4Ck4rygpQ8UUN/LbwoWha1UJ5ILQfyran
         W42JlV700DYvLEJ60yagWIcQnE8J0P6siXBMxUEI3Ur1dZquzGktMDZ6ghkFL9bB6h+N
         1Jsc5/oQ3TiC19Y9icKX5MIxIwpsgLerBHf9rk8Dk12VCz6D2OJAq0sa6vyFInI5+wBf
         vylw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LZPGSA35xZ5xKkVm08fVi8mcy18uaAYy6O9831xD6CM=;
        fh=3HoKkIpYvJ4415QonAoPt6+OEmiI+wf3kvDju9bKEmk=;
        b=D7QZnytginwwShQIyCzlSxMMoD6IHL5JXa9fKMrkVwLW3EMCfU6CeDFiyeDomV2tXd
         M8kKK3iS6jr67hlrde4jp2rKn9aSVVdChdY3dwJxK3/P7GrOeqC0iPBYXPP5xJ+pjXn5
         1jMqYIXolx9W+tBUUEgtCyN+6642A9RHPkZAbtdqyNYngaiDQuNObwdneFlgHW64nZ+z
         BR5GGyjqmfcnzwragSeJY8kvSNvPdiEnrvIiJIWO/wp2xlvXcrxc/IOKb+wameLaZhdZ
         80VF/lMN1cPR1pysj+HQer2lj2EbS9jz57zdjuuXyJy9cuq7Nb7212dQy4oPJyxj2SJB
         GcUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078672; x=1798683472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LZPGSA35xZ5xKkVm08fVi8mcy18uaAYy6O9831xD6CM=;
        b=QWhQ8Q8iX6XeMYM5k8cVt0grbzhwA/cULUdnTfRenIfuUpkGeiGxoqGYpBSFrcqETi
         jErYVM9Ro9nF+LKpKWi0jdTfjKlfV7KAG9tXQM4RGCW22oi7Rmi8rV37Mzqv/aQBBDz0
         LHouJhpCaZHJeM8xNFILVsExtaX0yJCPjlPuHUPY3kmY+VhgX/SKxQfAuUCf00Q9f1BE
         v8GjdwJ7OlMdlEBeiCRlfNWGn1F/6o2TrjSZch5ZU/H++8BfsIkId14AexKCNDxx1CRN
         u6io+3O1FO3Bd0mPwJSN4BZBjEFrpKc++wLrF5m7gp0ztvntPEVg/ytIZA/P3iE4LgF8
         OA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078672; x=1798683472;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZPGSA35xZ5xKkVm08fVi8mcy18uaAYy6O9831xD6CM=;
        b=OW/YNn74vOGJ6rTi0m7U4isPUyDlOfinfFr+V+069ZI8lGyNFOgvl/Jew8hGx6QMor
         fUXNTMr/lr2h9rs42ZPBdUaZduRL8aoWjxaLHYRKl0RziptBHLBVR0rYnYqDhrlhq/tP
         E8q+xJLUNSj8ZvVruaVXha7v/58YKiSHVPrvbc2eQguK6JtzvuDkXDaa8wnqadvBeNc6
         DTH13ZIDh6A2fu056ev0FpvsFeG62PvykOTkeMySV3meXDuxPDd5M5+XA3vuw/ZObgmn
         ceW6BRcGggoONLmXzm6dhAsiLBpOEizMzcDuiP9LE5NjC7u67TTuHqjR3Kz39lHfXGyZ
         XyAg==
X-Forwarded-Encrypted: i=1; AL+hErE/AUcY2uZqdhJp5ecxmh5rRWnW37L3L2xR/IQaDJPOq37OapNQjciyK965pc/Cu4AHo7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTOsQ7WL4Yj7qglIfc14dGMQESXymSWNp6043dwHsiN5QNpgaP
	zdxIrlK/CzRzy0OflA7jwETuYx7f4iURD0sLvKl6ChCBj5dG6i0YAiNCpYDmQtE4F4pgXOFHWB4
	Dlt/RmC+JFlYD6pk2uXBhvVftKtMe7Vk=
X-Gm-Gg: AZFdTZcwE9WsbhyN2/k91yDoJvaUZbJwEMQkG/900flk5t9XmbcEngewopuXK/pOCRu
	W5NfM1vN+6y1e9Gd0Gl+hSSqT0La6SG2qcvKHzuDCc3CICQl2dKfhsNAmabGCFXEjaAfpkWsoY9
	Ij5U4jhdm6JbPh0j+sEsRpd/lTOfTv7UjDcJgOrZ2TL6RY56qHubxzXwPv2nvYcwEc2X0ZceSF0
	JDOzw1kp/MqfgFtuJtmwLuDUuiie+ioXSPHiy/ohe3PGWADkaKAhMU3fJRu1wj3e/Gml8s0qGAU
	iDQ2B2nryUHbVpHtvAmT/tk9p2MZxeGPNoMHPE75DeE4AUYCjt+qP849ebYkOfiY15aNzgHjkwI
	ni5k8iSJYW+A4Xm6lVyLqEpGfgl4T56MqBqteBFRuB/XoxzjvLBY/rtRcdj58oybCj9M1z39/Lx
	H0e6WFT6BNczOHMnugrO+SGtUmkxJoK/UuNWrJe3QqL8hySA==
X-Received: by 2002:a05:6214:4a88:b0:926:56de:3f5f with SMTP id
 6a1803df08f44-92656de405emr48861776d6.29.1798078671880; Wed, 23 Dec 2026
 18:17:51 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2386.git.1797913158736.gitgitgadget@gmail.com>
 <xmqqh5g4sz1w.fsf@gitster.g> <08658fb8-6d51-4c87-8296-1351dc7861d2@nyanhelsing.io>
In-Reply-To: <08658fb8-6d51-4c87-8296-1351dc7861d2@nyanhelsing.io>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Thu, 24 Dec 2026 11:17:40 +0900
X-Gm-Features: Aa3M54qc1eczebvGSLTx8Q-jW-z7DYwh4yAX3NPU-49llijJ1ZrTx96ha2goUKM
Message-ID: <CAF5D8-vktWt-KXQu7NqY+ANPQ+atdDE_5JkkN4C6wJVTe3a05w@mail.gmail.com>
Subject: Re: [PATCH] submodule: respect worktree config when updating core.worktree
To: Nyan Helsing <me@nyanhelsing.io>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org, Haihua Yang <yanghh@gmail.com>, 
	Adrian Ratiu <adrian.ratiu@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nyan and Junio

I tested Nyan=E2=80=99s patch in my local environment and confirmed that it
correctly resolves the problem described in the test case.
The code changes also appear appropriate.

On Wed, Dec 23, 2026 at 11:20=E2=80=AFPM Nyan Helsing <me@nyanhelsing.io> w=
rote:
>  > or are they pretty much independent issues that mixing them
>  > together is a bad idea?
>
> I think a single topic makes sense, with this fix as its own patch.
> Yoichi's series handles worktree-specific submodule settings in the
> superproject, while this patch fixes core.worktree in the submodule
> repository itself.
>
> I tested the patch on top of yn/submodule-worktree-config (bbf99fea66).
> The code change applied cleanly and I only needed to reposition the
> regression test. The regression still occurs with Yoichi's series
> alone.

Nyan's patch concerns `extensions.worktreeConfig` within a submodule
(a repository located under `modules/`), whereas my patch concerns
`extensions.worktreeConfig` within the superproject. Since Git handles
submodule configurations and superproject configurations independently,
I believe it is appropriate to treat these as separate patch series.

Thanks,
--=20
Yoichi NAKAYAMA
