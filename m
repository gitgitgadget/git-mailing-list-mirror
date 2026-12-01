Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156363;
	b=ueQpgxq4BZJFUh4xtM6MNQhzYw5hqZ9YjedbmwILhy/tOWYsTzpwGYn3J69r8VIuqmec
	 saUm0p6h5LcWcY+prhAOiBbS8bsKuA2tNwNoC/99+UBw+aO2K8ZYQiMrMuMknTeJzwA+Y
	 ztinkAVNiYhIFyFbkahXNY5j9u5304lah6Yn1bSImlr3gzJV1E2iHMMQlZZQ2vkPILo7E
	 9IsZzsMQOFxNCbIpaunNk1LXLH2SzsNFkm2h1i3Vk6kloswXw5GOxyVfTMxirdW3rHFgX
	 gP3lkeoPuuc7qLfyD4YfDhYJVeazs1qDe3THeJ/BRchEoo3KAG1bypoC4o0Qayecjyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QWLCcx2h9JOHTuZQIkzeduJUgRdkbgYdLmCBbQgML9s=;
	b=dPrH+OSgFxmbN/v0fA8JThdkkDzlftIw8PcjWM8amtGYVwxkhgbJoa6B/Jxybx6jgkw5
	 B2WjXEkRLwSjUr9Hjs9vEhtD1Ve4f5y+TKZMAeBH7YjKRsDZFBHE8KE4bwQ4DNTU57rtj
	 pTqbdMELcohwZsF13Fz4IlLQLlQVi0ny6rzv10NPudZYQ5hCbChA6i1GDHutXIuXPJzY9
	 +ASbI4tW8/zzGeCUmxF8wDlr/lc7sxqpfFI2uxDEwunduU1ZLjdzgoLuKIOjiGhCGlNAL
	 M/UFsrjDzqImbF1jGdFR57VlyV/rz72ouz6DGBcDCMVdauxKG/E3LEPx1XdkhXweh8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=or4gYY9Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AA4606A32F
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AA4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=or4gYY9Q
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1413089e87.3
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 12:19:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156361; cv=none;
        d=google.com; s=arc-20260327;
        b=g/ccHK1TK8nhXDh/sCN22REyifI5bGYzEu1weahrTj+gnXNPrODa4+8+NaeRMUfTKo
         Fljm7MDHlERFGIF9SCV16tTE+E7KFg+tJlz32FNdcw1jOMSGZBMWM9YwmvKFOoq1usYh
         beMCvnvqwxzCdwuZjwbaQMtFuI1HIgdLtgCOn3S3aX0Vr+9U3wmySLYAnq3B9sgL7B3V
         aLdSQKFyGBS+bRnoKgFWL4lcf8KOi46UFjP8FY5vcORg484WptCB4unPrCBe9bl1GZzB
         jQC7RzmKaacC/0sAPrLkkmxieD+VKp4hFue7ddnsnAp/PqydgA18hEYlkUWyItVAoGx6
         NSLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWLCcx2h9JOHTuZQIkzeduJUgRdkbgYdLmCBbQgML9s=;
        fh=dUeMhDTbqA8Ujxubgh45qItkV8MpgMWAzBjd204Rg/A=;
        b=svsgDvS9Ed8t0F/kcc0KYyNb9Ce2iFf3zZkqjbKH0QXFoWWkkc67NMds5OY5mpVCvz
         Dw2eJrMwp54tJfkwwzxanlBRWZo5/19nRZYZybD1QBkwrSRiJkHxjBMAPJTV2JBAPI8F
         DyYPlzLeTVTi2YH5YGbcPJhKnLGH+t7PjyFe3Mr9u/5To3miI7lgHkTCNHk7lXgoUzU2
         rkWEwKmzKQGYdfjNNn3d5weWwRph/lSE7AhgHvxhHsxFwYBJrMKrUEDnblkiZvxPZpjP
         90ehLD2W8NtKRS1u/YwSv0qYTqr1emcwtQ9xUxOzS97QpQ5iFMYvy/oqKxepfUkAckkt
         B4EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156361; x=1796761161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWLCcx2h9JOHTuZQIkzeduJUgRdkbgYdLmCBbQgML9s=;
        b=or4gYY9QD1N8s1qgYXzJ8gyVU1oNEmveby6smGB55MzShOOTN+4vxE8QDEtCCVIQAu
         KzfnglHaK0unXwb+ezKix94TwIQu72H43Qp/67+9AXGz/SmNJ34kZLJ54g5e7I3CUGuQ
         RUpIEOh73J85XxFKfgnkxiUZneay23MhsQBT3dURK6H6uT/e4+tnt7doVbeheYwF6x5p
         EIbaKejin2MYwPQoj2K9OY4FMnH65PP/9lvF5GbznzQC71E15RXp1bHRiD6yNClVEBKO
         BST9qYqRwnuFN6Mb+fo+s2Ip7DS/J/Ha6hSK8rKjhd4l3pVJ224QOAh2XHC+K4mIHQ0+
         /B8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156361; x=1796761161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWLCcx2h9JOHTuZQIkzeduJUgRdkbgYdLmCBbQgML9s=;
        b=sbCGQpKTvGvrXnRiIEHUWmrsok18jrKwQvbBNrGINxNfeaF9t3PQo5uaOPjEo+R9In
         NIiDlFlSccj61SNi4ghLr2EyHnX/CXcMI1igfGzVgYSgK+W/+Y04yqRNp+F4cqLm1KBB
         QvRAJ07Zstp9CeChE4T6ih+0QNa/PPPCBUy9ofyseqOhym7ws117KJ5+hF+4i4Xh2oY4
         PO4Bva3w3SdfAG7TVlo3gxsFfhQVbHfH+s5Sm331BYBlo0MxgPYDth50VKZF1TGrNYIC
         p2pRK00Ujd6uNBQpT5z8xYVoVvDOuI9hWnGBX7/JwwFIdPzoXYCAq1wArq6VDyiArhJG
         5E4A==
X-Gm-Message-State: APuU4Z+4cDTtX9SnKCn7QAmoMysZ5pcfs+AKevQiiqzCAbcYZzj2ZiZJ
	ckwTuDcWh1BPh1DlOw+fzVlCRnMtmYMPUKKqQGodrKw+ghWbbv7jT9tZ+MLxcsgQLJ73+x1z0XM
	pgrzv4/CRFYhHRLTASZxMAzJZst83Bcs=
X-Gm-Gg: AZFdTZel9PJsIRVWMyakiYhM58sYhUfml5kiqgH+wE4yjuvbKM7kDF/XPVWoRSlEt2Z
	A1+G0QVyFNtE9LdNEutIlssMk/KVnS4C6ljLcTxydSE+Go9mR+LRERmNwD5jLpYo7I9Y0Dgz/rj
	B0vGkALtFNHmW6WxgevobxQ4O9x8LEQsX58CUDbAIdb2+mripvDjj5vnolhQZhFHuVcTrmD/3po
	XK7WCoVCWXs5Ifw6oLqRUgwh0heiRbLFIdSDT8vT5oIzT9PLLCE6tWliv+mEfd4KgSGCEi7OEqP
	85234y48KIaqG6IkKppX5wPWcaBkrSGLMU1j+ketrPXQtKeExQhgN5gkDAsrA9l10FeKuquF9NT
	Lt/H/HPPihspB8eftPk9pfS2l0CBOdaeE2ApdcDJrDm+yVaM118/LcfV/hSeADDebl5XcSWIx4G
	7kNqvh9D5fjoi8gU5Y+gU1RxE5S3TdYCnwMP6qOPzORSLbO+VXKQowIQ==
X-Received: by 2002:a05:6512:4011:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c33a8b0c3emr6264594e87.4.1796156360914; Tue, 01 Dec 2026
 12:19:20 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <87mrr486sg.fsf@gmail.com> <87a4n3ufqw.fsf@gmail.com>
In-Reply-To: <87a4n3ufqw.fsf@gmail.com>
From: Andrei Sova <andreisva2023@gmail.com>
Date: Tue, 1 Dec 2026 13:19:09 -0700
X-Gm-Features: Aa3M54oQ-c0jcZH5jRAkIQWPPXgRQQ2pEQ-7K0Yj0u_hSAvY1aJpKFv_PdU1KHo
Message-ID: <CAErXf6amBPx+403LpuptBtNk+PNCOarnAvxrtCZSgxZ0DB2E5w@mail.gmail.com>
Subject: Re: [PATCH v2] builtin/clone: fix --revision when remote / local hash
 algos differ
To: gitster@pobox.com
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Junio,

Do you think you could take a look at this v2 patch when you've got the cha=
nce?

Thank you,
Andrei =C8=98ova
