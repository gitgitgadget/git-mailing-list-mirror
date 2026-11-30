Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046153;
	b=c1HawCf1lgw+lYzULsg3uxjJTE961VlzEVYXoAJ0/hpy0VZne8ovCifCegrIWpldfn8f
	 CijoyfQdQkmH53eJXyt5RGtT5pUS+8g+a1IxchCKdpaJ0pHRJyrrk4yNQMJpYGKVuA0IZ
	 IjPJkotnbtdl81p6sFiFWkQqwR7HMgiYdDql89xO+p1jyitNRHaD8RqbzMFdG4tzCJ3DE
	 mcgxSvG8NT0BMWj0m+PzoGKPPfGbCA77Rc+zAznaZIEUvTCu8KGsTkH7na1+EIfuFuT9j
	 aK8ZgZq6gJtDOUgdGufc741SGOh6qtnx7v0Q3Ig6Mw16BfKyKz1pb8T76FeUhIKfA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=OWsZXN5ZIDexySK5G4mrEmyXQuJiGEL9jUilZZoPuF8=;
	b=LBPrIw156UZl5ztXMlllID2SQ1rsdiarmmWzCCXq3f5R7Be7xsplj5EwkpfKGg1J2o42
	 z2+VcV/2hqtizOH/S21gjjIO9dchhcy1ORAv3MvK7aS4En8eL0xbW0nUdgwEOMIA7jAH2
	 EU+BypEgUSn+9ruGevR5T/1lZUBK5cmGY8MqDh3b2XLkFFEioe8HJOVz/5eZrhsZRDiTz
	 tWLY1RS3coMIEjW/qEjbo5yOtvJtukBpfCZS5ZRsFKJfKT75ZB9Dfl7tp2u26Pj1FHn8P
	 z9zKteObBUbKLs6oLrNy4S2Dsvf+8VWoteq7y4rZhwZxMi3B7mqR6pENy+BEnX8Qmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDEgVvC0;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FCE606A33B
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FCE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDEgVvC0
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b32daac9d7so56217787b3.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 05:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046152; x=1796650952; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWsZXN5ZIDexySK5G4mrEmyXQuJiGEL9jUilZZoPuF8=;
        b=cDEgVvC0O3mOY0NLQRj9D9oylLTWg4WyJ1AK6Z436psf+DIj/6gR8Cvsy4SqCzEBF1
         rk0zUi4/ctdZ/5iy42VQw3yUzgl/q4qR5wsMI1pu+uTEaKyfVOwOsVfC3Rg522hQtYx9
         q6DSekaK83oSvtytJE2xZfq2RRHPo8mfgGcjKibAUaUPTXBiBNZ/wqx/IWt0J8UlcO0o
         c/JDhx1QI4BGuVXfC3TrqvkQZEW5537svtGSNEG9KiolU8zQcD08ElRlQ4cNJ1/p4z32
         WAtDbo1PQbjwhzdXJWOSXWn/dEG+/oPAQgAa0lNCwbykRc2AlbycsWx7anhgwRH7yAV1
         mMBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046152; x=1796650952;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OWsZXN5ZIDexySK5G4mrEmyXQuJiGEL9jUilZZoPuF8=;
        b=xP0L6SnP+xkHS9OGj3QVYTuXxFUQxNyrD4Px2OsE1rBV/gG4CDBEdXNYo1C3aP++1h
         nlTQz3ffzmCpeT/hAoLPBkEkljBxlRJ5A3cY01c1NVc7Z/F3L1j32cyEj/Ir+Va5qu9U
         brlxdWavPrtSpAkF74NHK2ca/K0ZazmMeBRls8dESD4H7pXCplkx6ml/jDMLe4RzqQDP
         hpl73V3co3l/vpNz9DW6VcUUOvgt9JQEjF04scGxmo1HIq77JbYr6c+nVgA/k0fcAzLQ
         iLbxY16HTc1TguVs8Luh1ENpPtUNYVIcpJyT2y2tv0rPTHDV2v8EVKjTw5wXIKUxJY2p
         CYwg==
X-Gm-Message-State: APuU4Z+YXqc82adnISH6Gs3VdoPXneJd2yusDWx2n/n9u7bpUu03d3Aw
	vmuv++XXuCvb8AEjbp7iMKna6knvblm71hIRMFBaaepK7n34jND3jevOTF4pdA==
X-Gm-Gg: AZFdTZftZEcuEnqomskgnOqQ4F10SQsmPy6DcjZklLbKL6loqIRtLhe34gZc45cnA45
	MDiCbechog0cOvsmuEro3ngLwJZA8u8GJ3kUpVo9M5uGQrlotDyWqtFjJosysI67ygsce1GHf3O
	pH9Dh0G4O9sO3BGxIAoEFDNZWlfFm+g7r87In+WqjV9emEMhqsfdra34uRhmwgz3/99PJYlRKuB
	3Zk5ooIFiAD7y8O4odTA8p88VIi1HKNnsuMsisIqwSBPmN/xiVwIHA+/UrBtq30swcXYTSsoRdS
	DDeDpOJ//mgKpNE1vmuRs4ojIHI7Z3DRhpsy1BNiztilANNTGAekZj2KWwZKwcGevGskQRbnR+S
	0tjiy2RMxk0dwZwCrjG7mODMhPKA7/IWIBShL8sd3Tdu2QWvBOTk3+sRjLRbZ94REKipw7PaKw0
	K93yJ4FWb63Qd94H51z3W1bLy4cozoSmn6AJMg/+WLhK6iFm4EFo7/U1VcuKM2s3YTqJKLesEft
	47NdmkIHd9vEPflVX6275VWJulaSCfMWq6lb5MMr0zqiu5Y/D6qqBpcLGNWQJDeVjIkaKhyOPPZ
	ytA8EyN93vKxwqe/KFeyV/XjCcIf+kXOnF4Yczajfpg/hzQEwUdXqVcTUxyzgC8vSHWQ13JTdOx
	3tbxiNJ5mNakN78l4PuqWr9H039Uj+G3u0auN4ODvlvyT5a86exAItqAurLHZiinLOJGHFkLIX9
	aOQA==
X-Received: by 2002:a05:690c:6:b0:8b3:4dd:5fb5 with SMTP id 00721157ae682-8b518f3d09amr129351257b3.27.1796046151135;
        Mon, 30 Nov 2026 05:42:31 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:cc43:20f0:1348:c0fd])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm130477677b3.12.2026.11.30.05.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:42:30 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Ben Knoble <ben.knoble@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 0/2] submodule: fix handling of unusual submodule names
Date: Mon, 30 Nov 2026 08:42:20 -0500
Message-Id: <370F0F71-B529-4970-8F19-97D6E399DAEC@gmail.com>
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
In-Reply-To: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
To: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23D8133)


> Le 29 nov. 2026 =C3=A0 17:02, Yoichi NAKAYAMA via GitGitGadget <gitgitgadg=
et@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFThis series fixes issues with unusual submodule names.
>=20
> The first patch fixes 'git submodule deinit' failing to remove the
> configuration section for submodules whose names contain regexp
> metacharacters.
>=20
> The second patch rejects "." as a submodule name in 'git submodule add'.
> This avoids a confusing error and prevents an invalid submodule...gitdir
> entry from being written to the configuration when
> extensions.submodulePathConfig is enabled.
>=20
> * [1/2] submodule deinit: handle regexp metacharacters in names
> * [2/2] submodule add: reject "." as submodule name
>=20
> Yoichi NAKAYAMA (2):
>  submodule deinit: handle regexp metacharacters in names
>  submodule add: reject "." as submodule name
>=20
> builtin/submodule--helper.c | 26 +++++++++++++++++++++++---
> submodule-config.c          |  4 ++--
> t/t7400-submodule-basic.sh  | 28 ++++++++++++++++++++++++++++
> 3 files changed, 53 insertions(+), 5 deletions(-)

I gave this series a quick read, and the comments + code seem
like the right direction to me. A more detailed review is probably warranted=
,
but I figured a positive ack was better than nothing.=20=
