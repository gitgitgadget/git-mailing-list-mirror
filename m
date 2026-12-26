Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798282816;
	b=3ShqTqpb+f1gOsaEArxd0XIxy3nraDqp0Ez/dNJvL4IJgaJwnMxKerzjhiOhj7v7JWSJ
	 pFl6EoumCbKadDzgcW/8afWHXZf53UmK3z00TvRvfdCxiDmGe47eJzvObotKlbMZoNveM
	 eP0WYX5k3dFxIaOHQ0L1kvb6VuJunVA7deZCE1MDS73V3fsxizwaXcFl/XcuJ6OYdxxIF
	 ZBjJnQHl5YVSPF0fJArsHdYO+kAdI6Ad8VI+DwG7B/DzCzyfsIjWfSIhRI6rteJRKZcN9
	 BZuFH/CYiludZPq2DGTFR44+8zxy6zDg8GXGDEDO2vplVmmfpTtHEktAgCYg+5dnjKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=eIbNb/Qu4eD00OfK9dQyIz1NEyXpGdp1yNiE6VgxETo=;
	b=uSr9wts0ZL8ljrSsm6lmdEBRrF09UpNkfCLA6f9NAC8UpdxsYUjwGU74zYna3ecUhVtf
	 yHyo357yhMXppiwLrdNptLQu2DO6EE6vPd/Hp7ULqJyB/flZaVVGN8wkFmQw0EIqBVahK
	 mKqr8wAd3TcdhkIhipoZrsr5PZXaDobNQUUF+NQ3GFUlKKCn7RoBlGeKdrRuPMd7gmJ8e
	 rAEoRrx1mz+1gNNKyqC+zAx/Z2Ma123uC0CpCdGnA3/e2pwtDNw3EqvEKEtT/sxMzQSFE
	 NfVecwadP7LOJ4gm+yXDole7n83+nfOje+NLReYkhsSDQ3gkU/eNRedkadsSn3jXtCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZCACfHFf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCA9606A31F
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 11:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZCACfHFf
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-560713a86a8so1055661cf.1
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 03:00:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798282815; cv=none;
        d=google.com; s=arc-20260327;
        b=hSsGr9aey5gzT9iVJ8T/xkiQwNb2mFgQgTxvRvYFoIJByr8lzzeWGlMl3WKWAm1Ycl
         NTKVUKpt4avTDsItx3EJfEH0CoWfMytZecjihLM1BFc9g/JJhQ1gMaK8AeCj47zsyE6T
         ftIEFH8SHyhbJ5upjxolz2fPH85B8ZcW/1a/PxI7QnKq9K0xspVh2Qy2nQ+bY/PMmanQ
         z03HDbmyNKVpogQlLpISop0+CN+dW70GSBmCprJ9k55UE3u71vudYYvpAWKteSg6Hf5y
         tJol94FAF2kuwASJL3+pr4ii3pI023YEvoQpwsl/5UjjVdkEGXfG8XeaoPbgzsNkivoB
         miuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=eIbNb/Qu4eD00OfK9dQyIz1NEyXpGdp1yNiE6VgxETo=;
        fh=oDqfHHEcxeXCO4p8OORkHqW8Z+jlzJAI79QHkFTCE7s=;
        b=qir8lQ6plaFXTYRSSn2JlirwrxsyiIcoaOHN9HnP9YkggUYXK/g2WUAr6Nz/rvPxPN
         DUjpsVs/X8CpoH2Cim59Mldd7EBeKk3b80Ho/CrljNqebMrvBOXu/uDY5FkKejNPGHME
         zJttBVVHKMsRnN+kvb8nnB7hcYtlhL9Qr//u/ldEGWTohMYiZWZ5VlayPmPeAG9rqakF
         XIpMssm4QPwmUCLM4n1HGIIfMcKDW5RCHbyVcV3bpDdKqd/2FO8dacs9fHX8PD1T6Rkb
         8gS31z0iERcL/X5CCpvTZYFAn9+xeD2dHPEdOpWFoYP+b/QVieeNTk5fK6ZMzG8Mu6Pw
         1CMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798282815; x=1798887615; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIbNb/Qu4eD00OfK9dQyIz1NEyXpGdp1yNiE6VgxETo=;
        b=ZCACfHFfVJd8TSt9+haNXtd/R54931zQKrK8CquTYu3qOclaZTurmQAVgaKXqhWvxF
         t75DG1qp6xohQFGLy5PhcrqsBA+l+q1hPWGf7dJcj8xuEs9RskytTgtvmmu3FEbVL+cz
         fDl3NSwKTkYnBEJVUTBQWRIAJdfxG/Ar7OS7ZQJygk8KQXOD+Y8YZBL5ss2EXHIMw1R2
         itVWaUvRGmzkdliyd7SdCVUBnRDbKqy7qmmja2SvGONnYRU8uNk29DIjYUzrUxJHPKuy
         noGukUKun1b/sB4Cr2zXz3UgrGx0177qQEO4nw87OPubWYtKstJFHP5XERI3fV8j7f5E
         kLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282815; x=1798887615;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eIbNb/Qu4eD00OfK9dQyIz1NEyXpGdp1yNiE6VgxETo=;
        b=F+1KKcgHayrf4loLrTo4ivW3NHNI/491v84lSA3XzGF8vmn26zwtE3JYCR1uP7zocu
         RazlInlXRGzjInVN1janCv4ZjoP3gIwHuT+shFPyxyu+MDwXC1zlqEhXvorB/LtphaVI
         LGth4CfvUFiT5OI/8llA14hBqrICuqUMlZ/8hSqZJDq27k+yyGvUCe6p7U7GeW2WMsIG
         TSYhXpH0EI36rf5emPAi4/YaDBn+qAohJ490XIeO7RnsIRWc09Ibjr8dCCLZQaZ3m2Px
         IFPhon0e+kt0uxaqbIdodaDl79dEkVBPoMipV0LdkiPUunDYHjrV3x8+gu8Pvof8e26u
         lX9Q==
X-Gm-Message-State: AB4q+uEd+xviuQtmHZZbEYgIjAiMBoMnvv6xLVcGphSaNJG2sJoHKLPU
	R/8snj+DsvjX2Le9FBuEj+Fax/p9CzQtCEaNmy5qokkPxbcz0+l8Kfbi/WOg/1Z4WdNNZt9alhY
	G58Obqs384lsQoDgRAhzViJj5zuSfNR8Ae5pp2F6gYp7z8eb1Q+UmJ1O8oj/D1Q==
X-Gm-Gg: AZFdTZfvcWA4fM6XySGYU+QJNHO0bpy5/Nb5kiBrK4gsZOcWugioP41MadfAw8AoX0s
	1TEW+JeU1t2Tc3RuNymIuOtSnIMqPr+sPAkrcImjdVCVrz5zHVsEtfrhM0ontr0Q1zH12vopeTR
	0wBzSX7oOQYcUKqyuBFuCjWkjev5MbJntuKh3h4iyPXMtuNYqN9f63R+p3hkMQpAb3V2Wjzj15M
	u7CsdCOoD11vkWMLbQGm2f3VfyIooTRlB64QWVKEVLGxbgU8xRuQg0KgfqRdVELs3K3bmfExYLH
	aBYWCCZzUdrOFClJP6jZPlSesw8llfXW/f3Ysoo+/JeiEXsVK4UBGBxu2f/YR4wwgc3m+UfojjJ
	83kdVZRnHoWQPI4hgAh6jW1WBAZgP2pYplFEd3OLunvV9MabvrgrB/e/V9CK2T0xUN19zQAvgln
	UqUoFNFWTn6qsinst9wPWtQw1NLShD9Tsg7FRxRs/0niBjRvDJ5tu8qjRsazhfq+qhVm++5rkRN
	Vol7pNZINQf0PEUcyuonLNkCwL3Z7/qb1qxrOBiNTtQ8b54O6IC0uHNC05s6m1+99ZwuHo=
X-Received: by 2002:a05:622a:8ca:b0:55e:acdd:e93e with SMTP id
 d75a77b69052e-5608d71bcadmr53662001cf.8.1798282814636; Sat, 26 Dec 2026
 03:00:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 26 Dec 2026 03:00:12 -0800
In-Reply-To: <xmqqh5gcyjcy.fsf@gitster.g>
References: <20261119192316.2688525-1-dmnk@google.com> <20261216135211.24676-1-dmnk@google.com>
 <xmqqh5gcyjcy.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dominik Maier <dmnk@google.com>
Date: Sat, 26 Dec 2026 03:00:12 -0800
X-Gm-Features: Aa3M54oFESIMkBJSF3l78AhZqWPV9Az5qpPoIhZEbHHyBikTZ3r7LsmGEu7L2ME
Message-ID: <CAE7N4SpqZ=Mr3nUkv-yauRnk-2exKdQis3sNuEWfXPnRTUaf3w@mail.gmail.com>
Subject: Re: [PATCH v3] filter-branch: check hex oids in state-branch map
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Patrick Steinhardt <ps@pks.im>, Grant Moyer <dev@grantmoyer.com>, 
	Michele Locati <michele@locati.it>, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 07:02:37AM +0900, Junio C Hamano wrote:
> > - Rebase onto master (2b8f67cf02) and cover non-hex target entries in
> >   t7003.
>
> Extended coverage of tests is very much appreciated.  I assume the
> rebase was due to new conflicts with the updated codebase?  Which
> updates?

The rebase was done automatically; no conflicts, so it wasn't
necessary, sorry.

Thanks for picking it up! :)

Best,
Dominik
