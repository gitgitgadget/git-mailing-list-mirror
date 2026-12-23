Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798034042;
	b=VnlOB+6LZRnLBxWyn0LPGEJIXp3NXx4Bki383xlHL/gWh2XDNSfM6kGpbFbP9UxWU3Qg
	 jKWc8YzUoMJjqGgDp4Qvj8NGK17mxkShAaWIeJaALGOmEIl5OIgxDbqEcQQDzxr3uIz0A
	 5Szbek4kzt0J3bBzxirP/WAv3uuHUmQ0QVSIbLpEUyHLczqcJLf3g3Tx2NUjwQyuYF+/j
	 BD81SyEgOGNnMUDX2p0N6grlW6nSgcPsJ7F/CC7hVhmQoShexD9PgriDe59Ws5sgWh2xC
	 HO+JUUlIy/Dv5/EoK+ZrWuchrPr2PESXkr95gD6yRLlFZXJ2DBQoCm9ldGywLqHCORg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tXPUEdATlbQTd46UQW8GiO559Q7P/onKU56b89kaHEs=;
	b=20QHFk2BAginjbu7uO0Xl6UWxZuo/s+Sc1j3yPzR0vo1EHGcoP3hj2zeaemVXhhY37P7
	 Ti03BGPqXrRdayZyrjNS3HVvgFUx92uc2L8dMbYmhyjBVllsrIgbVXmyv/KieNkhR753Z
	 w2MEZBMnKT2+EYVZMHYQ7gKQ+ZC8oai351tTOIketnBrIi3ZMBtfMPncTswbK0NKDKBtJ
	 fgslnxV721Oi4blN7JDXYpK1Pfbz/aS870CsOfywBa9sK2hHgxDnivBK4ByvLW6s2RlR2
	 vK4/XyjesHaCrFUv3VgnwSVSaR9dhEaUtF7/QMoeSN9zi1on2OgIiuJExsMYsZWAoWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2v4OCmB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CC6606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 13:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2v4OCmB
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f71d900664so15981925ad.0
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 05:54:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798034041; cv=none;
        d=google.com; s=arc-20260327;
        b=exZiN//BDRR/QIIHfJNMzMqs72ZZjntpuJwL/6aFITl2WxQNkVyJD0q/4g4fWssCWM
         YK8wpJwT525wlmuWUWg4PquMuDvo6rGQHxgXnfG73afF6PGSlebtFCO5THXq22Cnl17T
         YyeXaXecETnzPUsyizOY1kbPIZxwqyuvI7mf2o8gRbSyW1K4Rp6y+kZDWebOwoI/DFyi
         UJ5pUv2N1aOsfSaJ9bFM4jm4tVnnf44E8u1XeAtn1Cx8/DG/PgZVmYr0v0t8Of2ejC8c
         zT9UxNNsOVq+BZj8f+TYxYwPO4KsIBUT7yFH7YmtRHOl6JeX5azTAR2czNTZsH4RXTc+
         j9bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tXPUEdATlbQTd46UQW8GiO559Q7P/onKU56b89kaHEs=;
        fh=Xf5ZRHko7MFNAB/3kkmpAr2+z36Yo2Km14yPJJTWxj0=;
        b=F+yGrkLz4nlNocMTILZSrCyxsmeL1VglO5RTpt2JT20XHEVAhZfeQHzbnIBm7dSwf8
         lQxAHQLCUDOiK7QXzqI3DTs7ZwO45j6+Tu0ykVRw8FHudV0u+DfzOyibbnyvzjOTxoxa
         gTICp3t9ccB7pimalKMGQJeqlIj69egl9FdzBOEexwx1Q8h42bJ39IrngSuJtkc2zbco
         bLrlly1w+Q1/J+Zyot08/yrLXIPkShu85g6fbsP0Mi1frGqc1c5Gkra/eEGcjZUGMNNg
         m6+Ihvr1ykR3GTR9jPHP1ntwHDDG36tX8c2gfBwGN884aS1ckT9Im6k1/o0qjjbwakk2
         ROrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034041; x=1798638841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXPUEdATlbQTd46UQW8GiO559Q7P/onKU56b89kaHEs=;
        b=e2v4OCmBMEho7PwhtFWvaxHJIFDa7UQJS3XAizgfbE6mIeuqzZIj76Dx78I79vVFjM
         U9Q3uUkifO6eCOi0/2ZgY4NPXu6cLVxWOTM+vX39KOaPd+z+C5RgiO6OZvl6KHAPNmG9
         MGz8eT2eGBXY5KK3AeDF9iK9iM6yoE9aD5jvcKrUDapOdqVanMyVO+y0Ox6VQJjpNi0e
         xad4kAWSOqybP1YHZY2eAcePrjg5rfSwddPdDyiMCPlRq9F63WB+3GRrtbaZOURC8Y6a
         qG3x0T/HGONXyOphZLA954KDkHDIX9J4MWB43lFk+NPXONnNM4xH3WhIF1BAUmSM16Cq
         cSnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034041; x=1798638841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXPUEdATlbQTd46UQW8GiO559Q7P/onKU56b89kaHEs=;
        b=h7CKG/ffE0pGKe+C9UfsTZJYrjSXw5GzPMDAts9V/sO002B8vwdtkpfT5XvFYfKrkP
         VeiKlC6aJ3fLt/UyzH2JX3/p3mHDif5id1qCfVlZdEPoFDIU4C9GD9H2wKi3ZYO8IBGG
         p/zU0cIa2B7cznSkI1pSQgZjwrpmui6NHWQDaq2IxD3XOivsjGER1pzE8BGxqXZq0vJJ
         4dUov/sS3bUwvwXgIFnw/GfX3vQbvovijHN7yEk1YE2/0ZIveGWKSUGGGzYPAvfDK3iN
         C/S9kzmIQn0TegJP4wPSqP+Hd6CmguhIausXQ+ewpFYvdYuU+4K2nFPsdTFx7YNDP5mj
         +Fmw==
X-Gm-Message-State: AB4q+uH1L+8NIOq8UFYJDNbsu0ekcBdy47W8p0AiVlBgIdpVuNnvkhAW
	PQjOC3ZFQs7aAeiocekQZ3CmQn+QXmmiMD2PeWZLrTrq8o2BHKgCoeuehfmGE5zdmQxs6Gw6ucV
	06hI6OstapJ9YbnH2YfVeWySmjQG6TRfUQnnB
X-Gm-Gg: AZFdTZfFmngfhIJA0Z1k+Wc8QaRFDZfUKfh14pkNGEmL8buD5GL+jCx3yhFuIeTQjC7
	KpvUMbR6voWWwUtIUF6NlFbFJ2+4WUH4ENMBMO44YeE0VfC3H67CaZfeJkdd1jvD3UwS1Ui+oIQ
	knJ3BLbXkvt2MMq3IWwTdUcR+ZWsj8WG0+l966nuNuBdCsyuVIfMHS5FfAvsh02RbjHaqzp4ebz
	FiMr+pG9AhcF1fuX6ix1ufLMc6at2yKXZ7eW581oiFrkq6aAG+Pv3jctjUIbhurGk3kt0ASw9a/
	Js66kEEXxCO15m8lChmgyeJ0iuKthxIVSMM/TDBQaeYjNAZZGjSLUiejfnFJskblVhmC/aQKkGl
	ugkLv3DafyX7a69BDkgkVjMfomh1ii//ptwrx5wZoUAe6xhpqhsJmM3dD8Mn0oOEvEhrmYBYK4B
	kzfO3jCaDVT7AFOWvW8kz/NqtaOQTQlTIja+zjmtSm8qkmQWRQhVi4ADNoAaFDU3gx9jmzxwG7V
	2IpSBPS3sJmBA==
X-Received: by 2002:a17:903:1670:b0:2f7:12b2:5a11 with SMTP id
 d9443c01a7336-2f7722f9702mr51772535ad.15.1798034041287; Wed, 23 Dec 2026
 05:54:01 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABBU8buS=VUayc5snk7Ug-d3tnL7kWbHh7dmrxyNXAgBgWAmBA@mail.gmail.com>
In-Reply-To: <CABBU8buS=VUayc5snk7Ug-d3tnL7kWbHh7dmrxyNXAgBgWAmBA@mail.gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 23 Dec 2026 08:53:50 -0500
X-Gm-Features: Aa3M54o-aeMqPAWXnSYa7AJJlu5_ycLOuL7m_mV9muKYhkYAFfmRznVFT6XhsJY
Message-ID: <CALnO6CBjZ8HLZEwjLn_ipao5jCAyFvzKmMopYSVau-CjdY4sMA@mail.gmail.com>
Subject: Re: [RFC] basechangefs: Maintaining downstream changes without
 long-lived forks
To: "peng li (miaobyte)" <miaobyte.ai@gmail.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 1:42=E2=80=AFAM peng li (miaobyte)
<miaobyte.ai@gmail.com> wrote:
>
> Hi Git folks,
>
> I maintain a few local changes to a much larger upstream tree. I want
> to open the downstream repository and see just the files I maintain,
> while still being able to build and edit the whole tree.

[snip]

> so I can flag files that need review after a pull.
> Different files may have been copied at different upstream revisions.
>
> Has anyone used an existing Git workflow that keeps only the edited
> files in a separate repository and handles this well? In particular,
> how would you track an upstream rename when the old path still exists
> in the downstream tree?
>
> [1] https://github.com/array2d/basechangefs
>     The README shows both workflows side by side.

Depending on the complexity of what you need, Josh might be
appropriate: https://github.com/josh-project/josh (see the Git Merge
2026 talk for more).

If you're willing to give up "downstream contains only modified
files", then the way I'd typically go about this is (using
abbreviations liberally)

    git clone upstream=E2=80=A6 project && cd project
    git remote rename origin upstream
    git remote add downstream downstream=E2=80=A6
    git config set remote.pushDefault downstream
    # hack hack hack, commit, etc.
    git fetch upstream
    # to compare against upstream=E2=80=A6
    # =E2=80=A6by commit:
    git show-branch @ @{u} # optional: @{push} (may want to configure
push.default=3Dcurrent)
    git log --oneline --graph --boundary --left-right --cherry-mark ...@{u}
    # =E2=80=A6by file (shows changes on *both* sides):
    git diff @{u} # vs. working tree
    git diff @{u}.. # vs. HEAD
    git diff ...@{u} # only their changes
    # to integrate with upstream
    git merge # or: git pull [--no-rebase] if need to fetch first, etc.
    # to generate all my changes=E2=80=A6
    # =E2=80=A6as a diff
    git diff @{u}...
    # =E2=80=A6as patches
    git format-patch @{u}...

etc. Let Git handle "both sides changed this file", or "I want to
integrate upstream changes", or "upstream renamed." That's what it's
good at!

--=20
D. Ben Knoble
