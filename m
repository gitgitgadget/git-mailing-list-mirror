Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327321;
	b=3i1KFeU6dj4ftpp2881rfWU1cXPDwkedAeOO80hBjsLiUzNPMAH56MzTm1sNpl5focKD
	 C0moesGSAc3Za/MPFHq74miDi9X0TO5LD4eppEDj+pjv3WI4MfDL6huPBGHMibtX/InxR
	 46xsSqwjKdQ2vyW8Fa1YmIDP05KRTanEzR8olRCLxTGMzYFNrQYTtaJhMlCLFQYc8d2ff
	 fcxmbAuUpNsmuLymvm4CcGnto1yzEBDNgfTV6F3CAXyxj6IrPu5Ge/qpUtD/8Cj4YAiyD
	 19bbNcDGFqhfOXj0t+t/QtUx8/afjNTjU8bSljD+VtxUnBWQvFrB8aWEwMcGM/5oM7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ntu3yHLgP6lBVo2BGmbaghvlAvFjmi1cnostW27JQF0=;
	b=yZS54mY4HVEsu8Ai4wYO0F5x0zBzBhAd77GdkSzwvZTHf3wtCMZHPvjF6oP6Zz6sna4e
	 Vu0sMzllJKaoiL/Mv+cVEHn4C7jTg7GRF9XUDR0y0X+zxWU+QTG+7JtbZ5aCX6P8mN4vT
	 yg2pueBVFcJh76pZYgir196JS9J+eXQZn8fCdYbcTRsZVJTQEU8lw/28LuDYyzglwv978
	 SG8DVzgDi10ZwZEbbxZJz3lfuRiFTlewuX60LM2p/DOvDtBfKph5f00pD2yUA9SE11/MT
	 TB9VZSzcSkIYKdgtBgBEib/c3AlRgtYVW6LbgOAExJsdt1QnY+x0iksWZKIMNL0HMtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zxH/dxKx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDA2606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxH/dxKx
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5588e01920so161431266b.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:35:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327319; cv=none;
        d=google.com; s=arc-20260327;
        b=S+cUDQX06OBRj3vNRV2uoOr4A7VA93MFoP0xoWMMnOPEoHmOCddLhx/45i9KjVhEkX
         aqmq0kjdzngBY5+lIPyywLX8r1BU2sWdC/ydrzVl8Ml/baVGO3sVR/nTgl68dOal9gEU
         fIpaobT172YC+yS2uBG8iTdS/L16+fsTRFNeSbKRmtb+Z/hLMpe+KL6ijYKTKXL6kR47
         3dFBeyBnZpFPCqhCY6mM9V8UHXVk4Tv4oNjLdthZJ9fwkMfnbRSIuYNXNA1ymFPPWPFO
         hv2Qnn/TIp7beHTB5D66SYjGx8K1VumLEvsaR7bbcqxm7v1Cpv7pmxH0AQb9X27arZIE
         I2bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ntu3yHLgP6lBVo2BGmbaghvlAvFjmi1cnostW27JQF0=;
        fh=Q3JJxbDNGDVAZjMJ/Aj/st843NCd8XzNyvTNWLF2Oy0=;
        b=VEfiaToztSHfiTxPsnBpMRRsP4xKLBcLnVsdeaOLd1DNl9r/roQPtFbCiT+5yIADFG
         wQojS2lwC3IvEHMtTGttgGAaxOVxFFBlbxCu+/W2sMVIQtEybEs+y4ClsJkjQL8aRRma
         bY0u6cf6/FzW52QsBqkUX2kC3g0vd9mbdxPwMU9qQ6KJfLcK7XhKPplKK9E+ywpPCPur
         Y2IX+vdL1BpyzneMW8fAEERAr/quP04x1fFKPFoRfA8qpSYSMA2BTk/K5hOFYYWuq/A2
         bKvyEcJrHW9buljsOBOZ+4jKZDeper35PyvYUJFsN5cHaZHvTsPDencabTjNYG26PRTk
         oCsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797327319; x=1797932119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ntu3yHLgP6lBVo2BGmbaghvlAvFjmi1cnostW27JQF0=;
        b=zxH/dxKx2rmU6tIXPN3rfRV0bfLgLNohMHWjlRgI1BHSP79oVZicfQNY8haryW7rHP
         Z/Kycu5UL39TNj/7UkVC+l/udbrYPcU29wrwzboVD1UgbtxoKaqAtVsubilYL8jbvvcI
         c/IFaagOf3mKBoFd8pn2AI7XI4Mlg8llIVuosHmwioaJpHbOd6d9DYO+UHowe3lgPCEC
         HrP+gqCwUiwJwETM5/bcHUb+QrnHezU1mrou2PSFFhCHAGVo0uyhrm0EyyfnQDjSaVg5
         Y+zy1JWUZxetlHgRiRCiZw5jJ46zpZ5S9H91TTJl73YG6B4vnRtGajsCk/vn28yS/EL2
         B8NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327319; x=1797932119;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntu3yHLgP6lBVo2BGmbaghvlAvFjmi1cnostW27JQF0=;
        b=xxUVYvzf/fWvqDcKYwE0bKRRDIBkWsXFt68ug58KFKhhkSBYLCpvFkywHW700fiXlM
         +bS9sTCw3kFap50+bD6mnsy0PB1mIoL06HVVswu0sP5lkJvOIuH1dDcd+oG/xj4pmdAw
         LNaFQbVuSjjkShtykWB1yp4FsBG4fGjPdugC4DZuETLPi7YV6zkjba5/O2qikisYlSjW
         ARm0aIbroCj9jnTTS5h4zICmZobODH7ySKmwvN15R2TWFkcWKkT4tZf979oPLSsVzjdu
         GyiaaNck1FbPYLIqpCKixA+YAnulFvblCLITc20Id/uPSy8ZkFlyScKCEh14Lm9+uFQc
         il1Q==
X-Forwarded-Encrypted: i=1; AL+hErHWjvILvd82Vihp6xwR20w1BhuLDyIaPRx4gIvb4AzLaMXygiteVejpte02QkjDuQPYkNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmZ2WTrT7Dt/YGzdZqd7LX8utjR9QIIY8wGT+7nKdyG7gvWUM9
	5wyWFKwblVcrPObhWLDoNchDrPWnJ0hM0L+eh6/E+zuN8CxEgjmnPa/PDG8Vy3co8R6FEBTS9gD
	qFedkLZHqDmVcDTCVonyGlch1LHWEDPcEgj4U
X-Gm-Gg: AZFdTZcN4c/apsn9J0/N8g5cD1pC2V4fuKin/D3eEMI7K+ie2+vcBuSNVgItG0S3Xab
	Ip78K6JT2AKuMw087kh3jiVtibAC+7MYzULE+lgcxRnQGFX/BizfUbI3UjomIngwYmAKGOJfxam
	eqPLri7Sl+XQk5l6z855btmdEIboJwRLRoMHNBTrY40OklMCOeMDOUw09ZU6/ayua4PG5lmaeE8
	MJQzgBrWm5yztcI7ZkeZr6kHrWzPBr14G7gugVriLu3mCfCP2RYyfftfC2/NAdVbIq0hH4mgt8y
	OGt+UN2ksz11wRnnM8NHFi748aUBnQE5E9Tre6b+6MSS4JNdGErmMry2GF91AnnMBQN5Qtn0JyY
	fBOgge1SjdBXkYc2HstnK7Y79Ytm87Uy1QmHh
X-Received: by 2002:a17:906:7955:b0:c55:1e95:d68 with SMTP id
 a640c23a62f3a-c564b442bd7mr144134966b.23.1797327318937; Tue, 15 Dec 2026
 01:35:18 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2515.git.git.1796377873326.gitgitgadget@gmail.com> <CALnO6CCv6vUGnPYjtW0N_i4E9dCewmBDy59cred7kzdfb=Nu9w@mail.gmail.com>
In-Reply-To: <CALnO6CCv6vUGnPYjtW0N_i4E9dCewmBDy59cred7kzdfb=Nu9w@mail.gmail.com>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Tue, 15 Dec 2026 10:34:42 +0100
X-Gm-Features: Aa3M54pbg-3yJEoBNJ5MjNgER_3ITpuzcZQ30x-pKXBvOR3cVsgOlRjBvKQlwlc
Message-ID: <CAHwyqnW0Atn6m+xm_KA=Cc32BNdDQ7P356YHRQqiJSwmww5umg@mail.gmail.com>
Subject: Re: [PATCH] history: squash a branch whose base has moved on
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood123@gmail.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> I don't know that I understand why we use --ancestry-path,
> though (see below) the <base>..<tip> special-casing might have
> something to do with it? I see Patrick suggested that in the original
> discussion to avoid commits not descended from <base>, which leads
> directly to the feedback I gave, I suppose.
>
> > Treat <base> as the commit where <tip> forked from it, so that both
> > spellings squash the same commits.
>
> This part I'm not following so much: are you saying that, given
> "origin..HEAD" (for example), we should resolve that to the merge-base
> version instead?

--ancestry-path is there so that a range starting at a merge folds
only the merge and what comes after it, and leaves the commits of the
merged branch alone. And yes, "origin..HEAD" is now treated like the
merge-base version. My idea for v2 is to say both in the commit
message and to add a test for the merge case.

> I'd be happy to learn what I'm missing! Maybe our implementation is
> pretty close to the bullets I described above already, in which case
> with the bugfix + some doc changes we're in better shape. But right
> now it seems like we're doing a lot of work to treat <base> specially,
> when I think we should either
>
> =E2=80=A2 Let folks use (some parts of) the revision range machinery to
> specify the set of commits however they want, and let Git figure out
> the what the bottom + parent of new commit is, or
> =E2=80=A2 Make the interface more explicit, like "git history squash <bas=
e>
> <tip>" or something.

Yes, the code already works like those bullets. It takes whatever
range you give it, so "^origin HEAD" works the same as "origin..HEAD",
and there is no need for a separate "<base> <tip>" form.
--ancestry-path is the only extra, for the merge case above. Without
it some ranges that are accepted today would be refused, so this patch
keeps it and only changes ranges that used to be empty.

> In other words, I think we should try to simplify this paragraph and
> the implementation (if possible): it shouldn't be necessary to explain
> that a range r1..r2 works to select the commits on r2 but not r1 ;)

Agreed. For v2 my idea is to drop the sentence about <base> being the
commit below the oldest one and to have "origin/main..HEAD" as just
one of the examples. We can also reword "Commits above the range" if
you would rather.


Harald
