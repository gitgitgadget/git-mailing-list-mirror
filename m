Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325259;
	b=JEHZ8TgvUYoNmWP8ljNJnhL+0AnCWfN1g8N4YZ5uZ02Mdzvw7DChjI23v+mtX9osTVTM
	 a7IHzzH0PT5oo9DAgm2k0VZE4V4aMvrSMVrI8q3bU9ka8FhN3+WkOvcShKATndTxphFWO
	 pAdy5rvZ/13qEacAfTRFXdK4Oewol8JPVuMPy3CDx77t54MV3I8JR5h7FT4gmgRffqoRn
	 xHArqSrJ4shjbQSbufIlKf7eBShy21GutcNYWBrm46eq+Z10Rql0sGE9OuK3B0fdx9R0Y
	 k/3dvY/9Um/1Ast4fuSNoS0UHqkk5KWuxiS995fvrFEh23CM+/FycH05wuAAgm4/s/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wNIZVJdvS5fpoYr7tR91ruoN5/x66WpVjtdSTkT631Y=;
	b=Vy7ksWYC+GSEwXeTr7GCDjx6kaMNCfj9avydKe4WKLtSLZhSg0w7/2VSKmxFa613RPH2
	 0xGUOLWaOoSdS6qcNQxlowa0j6OeIZv2+UGO/xleF9JOq9pMntNQcnGSOWGdU5x3m+svP
	 ecHgq/OWyy192dAcJOfmVLf75Dnj30Vvd0kByxL85yqxNP9wzrRlcYGIKg4uVs87qlSqZ
	 mSICD84R2ZIWZyrK9ohS12TT27GUJ6ZyMYflOWiQeNyryq8D1/eDT/mzdF1isSKzLVDsq
	 Or6W6pPwtqV4PrZROFRyUAMUCJcUtmFM/NwevB21Ri/NObb6bEX5YMe0bh6BLuXDWsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8wMW0eY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DFC606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8wMW0eY
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559e9bf774so71188266b.2
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:00:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797325258; cv=none;
        d=google.com; s=arc-20260327;
        b=hq0ifD8/e/Ta2sq2O4cr0jLTF0VweKhpaLWVFoXEahI1TLB8yIsjE0ahSj+pO0zHz0
         RIWJ7bCpVoLn1eMu7td/uLnYo6EVHoPBdhaV/91IDz0iKC1QipGr2haksNNqS7fPtNTW
         jibr/bcsxoek3jYNI0QzhmZMOUL5WvZlG8CvtFT0Tdbp69HyMNM201vC6CNhqUB9OUms
         ewMq171I7o0+sbkMdqOYu0zRLz19UJrq+yhUVOFdUDpg+d0SiZs5hZbeIh929+gzLr7Y
         PVDGTM3u5AyfNlKazv9gvJNKc+8zw3eybt+dHKte7/9a5RJkG+617mrveRbVpI+OBiqt
         ZfEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wNIZVJdvS5fpoYr7tR91ruoN5/x66WpVjtdSTkT631Y=;
        fh=1/4WGUIeDsVo3P3gTbr7FTuybScH24NsIhlLVuxKg4o=;
        b=ddhXBvSriEWYTpVrLLGm4F1eOGKQvdR/P6FcqMv/1589LvB7/PolVs/ZW2KhWz5bec
         oFqlY838T4b8xPTvO8J27oSdAdVOLkI4HcHgM6xhNnS/mOYgYe5r4SgfxrHPUYVBiYzH
         opaFGcWOakiC55mv8/H/+MwrV6lparys2jtfwv28ceXQI3CJCe3/MQ9B1sICcPhw1u8A
         jR5y2ZynIbprXohVPRk+8swBbMN3jx66IfMqBc/dEJCQV9q0GjCd9qvpgoTtVpI+C8OX
         77/ypkx3eyRDvtDmtOXk48CKCq+M6eP8mU1otcdf5mzIlnjXgVXbNEB4VCypuwng9ENm
         BY8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325258; x=1797930058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wNIZVJdvS5fpoYr7tR91ruoN5/x66WpVjtdSTkT631Y=;
        b=r8wMW0eY4DXnfM4iptpFQZG1+8HfZ7Vld1ik4BrwN2KcPfDWjyLaJmJiKnlPIyPbO8
         iKQv2I1T06okwFF8I2kkfP8c8Ic66oAiGu3y/kv5ZK0fE6rI9+U3gC6cttd0VqcD1AtL
         ktnC1fae+fSa3Py08kS7eOciomZOBXPFUAWL39+bqsCAlzkQPiW+xYpttPPyuq8xrLYk
         flVHg4eRbqLVHkzNBY++A8w2T7twzKVpsizFwfbqvhvYEAj4UUqCkoge1HOKSqG6HV8J
         aJ5A6PxHuvcxEg3LMiepHuQv2mJMxmfJ8XOJa0X5n7UEHc6NhkgzH1eMNu7POvaTvyqQ
         cqQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325258; x=1797930058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNIZVJdvS5fpoYr7tR91ruoN5/x66WpVjtdSTkT631Y=;
        b=SAaokRWNsDY0wCqUeKawB4KkaHlvTKPK2pSa8vEw4AP/SWKgBUo46jCZWjXw0Uj5fQ
         OFQqvU25fRAZV8BUIwkJo5juD5mbRtWQwj6gNA0xpyPdzwl2Hb6Mv6XfosxrG6Pr4zVH
         HiadJVKqqDRyqvzk+Bq4X0R/1pyJT7EZwiJyOn+RIXk8Pu0TYYu54qYRnoNxiDCMSagn
         MwVV+gJOYFx6A6HgGjgp69GgJ/v0YwMMXlsnqGym8f0IiU6nIO/AJzvc/6+X+f/tfKki
         Ox1LXPzpGy1tbphA9I1rDMLZT/VxCBt0XAWkHk5QgJCTwtc2yxswvA2VKto1xCAJsGDf
         wkhA==
X-Forwarded-Encrypted: i=1; AL+hErGW0dsUW4M+Z70iyZfKIxbAf4BJHWuJ+YcOPSE4ZeDAdxueqFEa7LVIZn675D6KTSuBPrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1wC9nTI9LAcw3nMYC8Twt/eKooLEqBnMfcwraxOPPdhjKkXJL
	B+jSjqw7qPxKrzB6O9vifVBadRVcWfXS/GkFaSu1KYECfriyBw4y+1KbOYQb77P4ZYN8M+ld/BC
	pygmTptbN9KAGjp3afZUo4qqWoVOgbs4=
X-Gm-Gg: AZFdTZcM5uXLTCvspdT+4OHWD7BnF3cALegB2RD0dxbPuMeyC0XAtvbPOxa6vuq4XQ4
	6cB9DoD0OOdZFbjxVUcvjNTIGAlUJ6jlUalJ0YBorcZXiimswqYl2OU3tNp03KjNbfpUkiDFYra
	pl09QRHOscr8BE3qDM0kvu6CH2Wq+7z+O/JohK1sa2IsEHcJ6Wmcj/5MKJcdv+hWpNsFoHHdV/q
	BT6K/rwgEsB4HCtIzdQ078EuWZwCMsGNAbPBwGLW7GSaOYAi0yervCEjQK/1UNZ1vM8HL6lMjiT
	0wMVUrd0DdAmc5oluxyTsv3sbovdD9IzK4gjf4eo9WAZeeBvOkaR7JlfWkIw6Ty02J6wnH+8b+o
	xlNWSajpXW2ZHMkjCb7k3xQuONQQDbFpLBAxp
X-Received: by 2002:a17:906:c141:b0:c52:6c3a:58e7 with SMTP id
 a640c23a62f3a-c55f38642damr624483266b.14.1797325257438; Tue, 15 Dec 2026
 01:00:57 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2463.git.git.1795633401382.gitgitgadget@gmail.com> <aw7sH9-JCd43kCDX@pks.im>
In-Reply-To: <aw7sH9-JCd43kCDX@pks.im>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Tue, 15 Dec 2026 10:00:21 +0100
X-Gm-Features: Aa3M54qJNEtaBe9nggPuzchwVLrVc0Uuj7xsSAktaJ7XpUMuIojUEo7kaQgRdXI
Message-ID: <CAHwyqnUZAzKvvzXTP3O4OU=trdh2doLttio1WVS=4XeqDT9zCQ@mail.gmail.com>
Subject: Re: [PATCH] history: squash the commits not in the upstream by default
To: Patrick Steinhardt <ps@pks.im>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:47=E2=80=AFPM Patrick Steinhardt <ps@pks.im> wrote=
:
>
> On Wed, Nov 25, 2026 at 07:03:21PM +0000, Harald Nordgren via GitGitGadge=
t wrote:
> > From: Harald Nordgren <haraldnordgren@gmail.com>
> >
> > "git history squash" with no arguments refuses to run and asks for a
> > revision range, even though the commits to squash are usually the ones
> > on the current branch that its upstream does not have.
> >
> > The subcommand added in 6fd039c984 (history: add skeleton for squash
> > subcommand, 2026-09-08) started out on the list as "git rebase --squash
> > [<upstream>]", which folded "@{upstream}..HEAD" when given no argument.
> > It moved to "git history" to take any range, and that default was lost
> > in the move.
>
> Yes, but isn't that a good thing? I wonder whether it becomes too
> magical when we start to assume the user's intention like this, and
> users may have a hard time to recover from such an operation. So
> honestly, I'm not sure that just doing something and hoping that this is
> what the user wants is sensible and I'd rather prefer to keep the status
> quo.

Makes sense.

Let's abandon this one.


Harald
