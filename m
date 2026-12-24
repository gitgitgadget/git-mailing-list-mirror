Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798079175;
	b=r+g8Orph5Pjt45OcyEq9dL9ADIZGt8ztVo2lr2dw8rSncwB3jbJjuSa72C08yosh9639
	 FfMJw35EMMlQlWkQopTfBGCke28yVFkPHoXTs5KWlJirrNWvATamv87uF8P6Eqavx2Wv/
	 f2veRF1JOo7EuoPWd3FGheU3GHCr8SO2P3qA2ZcUukByLkKkopSVki87rleUc3Sg2t2md
	 h0orndtTtOXyYWGbplOGPQSF0cr3ICnwOuQ/9Kl8SBSadce9rkhbUpHaAhqY9aNNe4APQ
	 zTGDl6eb2IxnGgLoRHakEo+8HXICyMSDpUMod4YANsVKftPK/RmOBPNqTopXFaSPk7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gvUUW5ECdYII+/k6vyoQffHDdpKMsqX24YbCYXgZWR8=;
	b=T80FgOivtPLXJiWypIRB3hNTdgWw9tETv8vG9DN5mMQjiCj4g8yau1yIMMsb0EJT5kAF
	 ooOOaNr7y3PdGV68LHwA09rPkqAZqwugOnd9bnytXFIhyCWNeptbNj8Kxkn7HopGx9SNs
	 uTSUxlyZYoOd4/hGXq19vhyVL83YRKRURReiNlXF/Ra30NiTY1XlFLB9ZAdfv10tosByE
	 AvDb4b7hbFE1nDv0/QAtY13xpnoZXGz8xC2FEWipb2//rg38uwyK+UTo8rCpfA2uH9JZp
	 m3DZSpXeJUqKkvYM/ZlDpztu1B/vSBzsP7JoKwL7p0eWEoYEkb/s7kAHfLSka0JoJEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9DSfRS2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991E3606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9DSfRS2
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560a9616537so7615101cf.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 18:26:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798079173; cv=none;
        d=google.com; s=arc-20260327;
        b=MBoJaBqMskvL4OTZOTAJxyZZ2FMAomsNgG9ksbjGhr0tWS6Okkfxp0RaJDa9wJPb+E
         XPnP2zsy7DX7MBpknS1dyRlFrIMAbjFNFiRnCnpw/kd3Lty13Dugp/4LEU+KNFZPM9Dm
         3jNEoGR/+3HUCQYMxVqUI4FfVuKSmV0gjhcSD98K8eNX44dLt+6o9nnlDKREB64+N9hQ
         OvhurRQ30LF22AVhbIGHf1mjq0Fkn9nXqzuDRxlzF4paEx7n2iO9vBT2kI2Hk2v0YcXJ
         qjKpDgmAvrmFna0z9QHTwvvEMKPT7KBlDT3N4bzYEkF0LE8ZzSf09ImT2NEHUg+0oK2V
         AGOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gvUUW5ECdYII+/k6vyoQffHDdpKMsqX24YbCYXgZWR8=;
        fh=LDz8+MQNJGTxhFzPmyNsDep39mVx1aKE/MRvyRlnPTk=;
        b=CVlCVBdkANhbgXA3ug4I9an/Js7pFTwhWQ7sugdfnh7GzNPR28Vtbw3PGXbP6Ib/2T
         OpYHzR1HuDufRXe1rU1wSWTnSt5onYyWeYd0VoqsTq8HeI8a5rMUpvmJoRugJKCr+cGI
         MAC0K2EUjWiZbesZ+B9knKkVWplPYOCdZDq4cPe+wWRPRgPQGh/KaKcTN2ZTVoazuwIa
         Ty1Ze0X3XmSQNAb38RaDHKBp0Db/FbJyVxEGDZAZap997sM9VIMf7YhFFYKrq/B7/vju
         s5ZSpPi2q2OwIzDYw3w3pUvaPnWBB7aThVjCuRcNUW/SwSbD603ruBJuuA6DXWRhsqeE
         NkDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079173; x=1798683973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gvUUW5ECdYII+/k6vyoQffHDdpKMsqX24YbCYXgZWR8=;
        b=x9DSfRS2y0BJCbJONHVQ4YpWuUQVqkyaOMwb+xScKoxgFw8qyRQkkPCFH8aSxIteaU
         SjgQK7k1f3rxmz+2TCLS2gc3ioDW9VeP8I2QqGAJ2cSxfKHl4B90KVpahP7sQqeSAEH0
         7KV7darh17r9QOTIN//eET3EJ6Y2Pvyzx4/KljWcfv5kcqkNpatDn2dwRfliTqmYv7EF
         E5vYMDpo+ri8RkbLtcZGVxbZ3B9aBHuFWQqdyhB9oydo5tpNojszTqoSHhXBth29JG3t
         HlFEddLyhQTIFSJfISUUuZkDFURCw9Df9V/yKOpWqt3gjmDZ1yj3wpq/8AL3skMN09sO
         PWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079173; x=1798683973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gvUUW5ECdYII+/k6vyoQffHDdpKMsqX24YbCYXgZWR8=;
        b=l5LR+gFx9AJnv/FCUKyXG2lg4yzS8ZkH3asL5uwYRGnIeqgmKGgSLYphlZH4GLLYWT
         j9OWC7lz8I0xsTyVSKpqCJyu/uHMWMDAsICY33QSBYnd9J5z/5xzjCwKF0Ktrj7zGKl8
         XvH+rtoA24+JO34/pUdcPAXZakjTAivSEE2HUqIavG+Ab1IfHuSrCCiYqfWhH2h8vq9X
         bwKsx8ak5Aysrr7PkH3kegauazSUpq7+ibYVHH+nuJOLyfw9iwMLvRLLeWwUPvHRWIVM
         bLMgDXTBtkLO3U1xriHP86kor5JGxebhxpu/NWebwOuAn9amWxoDXBK5SivHlARbgzH+
         f6mw==
X-Forwarded-Encrypted: i=1; AL+hErFEtmIIvH78EYl4pHPUPRA5TtVHrnRu7Z3rah5RaxCK4dH7DeRLxUUlgPbvXN9+k+/nWlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa9D0OYKro7TpOAQ/ENWXQuPvx8xXXFYae64zztlBPb1omYkih
	STQsoBpTTAvUnUDKKMMp2HpAA0nDGmSboFYxkczxqr+lh/YD1fm8ycmEBpqYsp6dRWPpZG/Nm85
	3aIpeL84kx8A/1jGFPwz1KpupbcW5Teo=
X-Gm-Gg: AZFdTZcGwAZiUFGJtp/vPRUqATv04TtVC0FMPCXCa1MAdlN9fwyDB+8Ps28hDWx+clY
	xgJ3iaIbT1v+appeFZ/Dt5n7dsAgXhTiOHZisMC0ZUf/kpCMsoVeMLK+OB/ysOF61ZtgjvNv9HA
	cZvI+WImot47FKeQmLQbap/XQuLbYre5pMEruOi8SLVBsoXVqz8bwdjbXWAlx7wNbAP0/o+5AnM
	jNltjfLTQz6WQ4rx8Jurznd0iQXoBswnezIvjxZVk56HnE/3wxiwshvxmS0cIQZxSZkZZS+S4IK
	xgB6xLahgNHg+dVELO9r6zwtbQfmTOxfia+5QmI3BrVLJmx/KVylH0uTTjN9qAYJpqpDGuvgyyy
	SCTuwPzZ/Ej11Zbj3+sccoub4gm7fbVHRdUAa+m4KvevyebFR+wrV22+AckEezNSirAeKiIJJsw
	j3KpxXMZn5fuL7aCmk09XQSLfvLhqT26iF5HW/ifvke7a5+Q==
X-Received: by 2002:ac8:5f92:0:b0:560:a273:adc8 with SMTP id
 d75a77b69052e-560a273af3bmr63043241cf.34.1798079173660; Wed, 23 Dec 2026
 18:26:13 -0800 (PST)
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
 <CAF5D8-vktWt-KXQu7NqY+ANPQ+atdDE_5JkkN4C6wJVTe3a05w@mail.gmail.com>
In-Reply-To: <CAF5D8-vktWt-KXQu7NqY+ANPQ+atdDE_5JkkN4C6wJVTe3a05w@mail.gmail.com>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Thu, 24 Dec 2026 11:26:02 +0900
X-Gm-Features: Aa3M54r0_D4BfkcyFCXIgJzXa_fdp6099bfba5PujsXAdzDbA3wJ0B2Ur-jKTaQ
Message-ID: <CAF5D8-u5mCv-atJtqJ4fJoe_CfDwuOUwoNL4dLR2ukvR6odxmQ@mail.gmail.com>
Subject: Re: [PATCH] submodule: respect worktree config when updating core.worktree
To: Nyan Helsing <me@nyanhelsing.io>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org, Haihua Yang <yanghh@gmail.com>, 
	Adrian Ratiu <adrian.ratiu@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 11:17=E2=80=AFAM Yoichi NAKAYAMA
<yoichi.nakayama@gmail.com> wrote:
> On Wed, Dec 23, 2026 at 11:20=E2=80=AFPM Nyan Helsing <me@nyanhelsing.io>=
 wrote:
> >  > or are they pretty much independent issues that mixing them
> >  > together is a bad idea?
> >
> > I think a single topic makes sense, with this fix as its own patch.
> > Yoichi's series handles worktree-specific submodule settings in the
> > superproject, while this patch fixes core.worktree in the submodule
> > repository itself.
> >
> > I tested the patch on top of yn/submodule-worktree-config (bbf99fea66).
> > The code change applied cleanly and I only needed to reposition the
> > regression test. The regression still occurs with Yoichi's series
> > alone.
>
> Nyan's patch concerns `extensions.worktreeConfig` within a submodule
> (a repository located under `modules/`), whereas my patch concerns
> `extensions.worktreeConfig` within the superproject. Since Git handles
> submodule configurations and superproject configurations independently,
> I believe it is appropriate to treat these as separate patch series.

Just to clarify my reasoning, although both patches address
worktree-specific configuration in the context of submodules, they
modify different repositories and different sets of configuration.

Nyan's patch handles configuration in the submodule repository
itself, while my series handles submodule configuration in the
superproject. I think this distinction makes it reasonable to keep
them as separate patch series.

Thanks,
--=20
Yoichi NAKAYAMA
