Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795896624;
	b=TWsjy+fk4Pgp5qNzNmT4LgNNjmuXCz2fjAy8fupDJ9JFGbViY53gL8buR4FytfMW8dp/
	 rkK9y1B9yKcN3QMWqBBHTEzJNxpGq2gH1zvLMzt3wi25BNks7LIQCSYbt6YIYY+EpF7C0
	 OC2ujOa8y7qLAEiMaIquekVBO8U4c+pgNqtfpODA+pjYYd+ZYNXUuIt1nU8CyrC81a5t1
	 cOWlhIPoXhIG8WaGxyc81WYWz2aqgoEJp7k7D2J5od3nCTweQjYvey49OMh+C0XBOlNJD
	 BldfE9vOHCOXIIHeEMElesgVVyNdtCMzj7pCwMbV1qumfLdYV0VoXILHrO8usa/zl2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OEw115XG5DHpTm8RIg5nVJ3cEVjso+b7hUWxBwenAKM=;
	b=xa7RflrnroVSpjLIwS2k3VBB4/lAJ2eKQbUo3j2DyMCyto5Twc/zv2CdQK9O7zD5vtJb
	 zW+2h3vhj3+f98lNNVg5h3/cs/+fi/Yl1m82BEUgcTmOFTRWHfNoVpwHHqF/EONdWHecv
	 wrpjnmiOIsKQOBU1Pe4sBI1X9RL9fcN7VGRm0m3L7H2te3c6WFmow7re2tJk2m/Z4q1OC
	 MO3eEjnNgJKyToE7hsoQSodsjrF6nvS6Kso7tEpTWTiRYviRcQdUiwgzT/sP1mr2vfGKW
	 XAt1aWCW5anQCV/NRF/fneXJO+rkl9Qk1rSUsDt4pU2w0kI57aOkWiHa7fa/X+K4kHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=theorem.dev;
	spf=pass smtp.mailfrom=theorem.dev;
	dkim=pass header.d=theorem-dev.20260707.gappssmtp.com header.i=@theorem-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="HKL/mB42";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04087606A31C
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 20:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04087606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=theorem.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=theorem.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=theorem-dev.20260707.gappssmtp.com header.i=@theorem-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HKL/mB42
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d427836e9so1196140566b.1
        for <git@vger.kernel.org>; Sat, 28 Nov 2026 12:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795896622; cv=none;
        d=google.com; s=arc-20260327;
        b=nUiZjPR/FMukAd6QezIMkCkVzTsAPH0tulUaQzdP3mt+ZaVvKjvuZXzc63skRDa9bl
         gNp1u/ZoIqxJWD+67ajZ0lwrzcVU0dCWP19i5TagbQysGDHDpM7ofVvllo0V+k0yaENH
         tlZqNPLyQNnDuQLh4JHCwSAQu6MBXO1SgGyf/GNYEuNkH7pQCgcgvf+3qypTCX2Vc7hH
         4P3IlL355+SrOJUTxHEflPUdbwggg4SNqMjbENfcy8pY2mQy1fYE5MSBBIOpdvyjzA6h
         8P0YfKGfsZ67Xakn8ftZb0+cTKbrm7NuyzvrTjoGFEvC9zjNHyQfm2cw1ERVabnm3BZ4
         mQyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=OEw115XG5DHpTm8RIg5nVJ3cEVjso+b7hUWxBwenAKM=;
        fh=Mpii3t0KJ+KwEsbiz+YXyqXbQgm76sJSR3oZJueSVdg=;
        b=iKYDyc1TSs8SaerpUOESCMfQdBvCmd3vAbWShBjeKqc8rsaAOGFc6MChJGM1bou7Z/
         ztS/djIDqpy5NYRyVPMBR3h1Td71NePQ+rAn3HpPTKzNVktOOJOAKpgOPpNmuoQ6vAIb
         Kbr7WwER0xpeBmCm7El66suQWFWpGpzdb++SJvKgNr+IO6f2rjuuyC0gciCIRGFjRzoB
         DUNsPAPFn2krODl7GcabEa66EjpoM5GJ2L3Hk+6hFLNRNZMxRoPj+FPSjLO6BPndS0LD
         ojjhjh8BmCvI3vdH63hCjTTyDL77e2eV/R8/kO2Xhkpo5OE+89+XBrovb2BUKTmHl73Z
         9UcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=theorem-dev.20260707.gappssmtp.com; s=20260707; t=1795896622; x=1796501422; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEw115XG5DHpTm8RIg5nVJ3cEVjso+b7hUWxBwenAKM=;
        b=HKL/mB42HdupBaOENwDc03Y5+giHiu/bAe+pwdzcbzzKxbejZaGPoK/ma3W72dhzrv
         qjjIaXNmaZmVflJJjOqkIlp8jXtYIl6shhUjW48soTobWJLX77U/XePIjd1VycZic/QF
         2LvNjAwIAhQGMuMtaxlk4Gkj+fKX6Tt8cZMZ5xKmDDDuiBbgzYpvO3BhmWHL1QKfoGRN
         dw1/wOv5gDiqGmwiflKZ2YeQ4fnsAoH9K3kCS39qDeFUr9Xhv9FY4JDVk8muisOgyI9Q
         L03r0V0391Mwd8SJvdcc91g4F5+keG7Cj6sNBsn37zow79rn4Zx7DINW/unTzELpBImg
         OqlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795896622; x=1796501422;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEw115XG5DHpTm8RIg5nVJ3cEVjso+b7hUWxBwenAKM=;
        b=VrLR74DyC9QIUMGHsMxIJQmINn+KDsZLUTs5QYU8G8tDThqMrwifEsBpKV/JHghpk5
         swADsDijpK217IUoF88/i20k5fiDrdEYyqDnvnQ307U01GWwtIj7XG0mc98jIXl/kEad
         TJyLyAZRjBY7WsnliC2gD0g6T42rkINBlCgELDYxmq+MqGU5pueqMVPvlGSj+ouj607G
         i8fA85tTaVuOD7rPKGeCtso1sK8HvB1hQZR+RDTKVhbJR+hsOyQokaKt27BhJt5k+UBQ
         OYUpP0B8z0ZXoGNYzxRjflqJAG85biCUXtvK3gXFRRd8QMWK8C+HfY87vPcD4zp7C+YJ
         36HA==
X-Gm-Message-State: APuU4Z8/yUK1yQkqRQaSqzA9muI0Zlk9ZmH/txZkB8SO3l5wIXn41ws2
	IpapjjuTGPVEKsuiQ1ADWdF4/RieCJDrNZffJzScS4jcm4AACQU1glApqAnvKGD9d6sPS8cYexY
	GmUWxnO0raadYp5bj1hmUUiO+up+YQfStZHYLd3qNkw==
X-Gm-Gg: AZFdTZcVQ3abxbbpXtxzwa8wtpZtKMpcAceRTwpAf43Xp+Y/CMXXqqY7o5jArJKISaE
	NEBB3HjfVYDUyIh5FCeFDavBYUdfNdqwMq+mRYIq1ulFh12T+xtOcqUX0YkwLODrybThXASZUdY
	HUQItk4EmwLJ23381DCdAvYOljpawex1RK2qBEo4LDabZw4RnKJLfEg/O84aVsYr3MKFCjbvxWc
	BUNDtLITOvAMbYoElTt0nVrRQOu7Ik/n8eS5RfYduGgzuSehxtwbNSWFFRzBeYIDNSQUecoVya2
	0TFSem/xiO/OCj+wnd/kbhk+P5AbOn97b2LSfqOmDzMhVGOLfn5rVLn4dKT/8tGHuFeED2fk/7s
	Is2X/cj8Cq1zvzUp0wLPY+aoOw/dOEyFVGOVP0fwtUd1EEklSE9FJNkVpJQ==
X-Received: by 2002:a17:907:3e1c:b0:c51:53bb:8d70 with SMTP id
 a640c23a62f3a-c5153bb8ed8mr1979471566b.16.1795896622309; Sat, 28 Nov 2026
 12:10:22 -0800 (PST)
Received: from 410317164191 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 28 Nov 2026 14:10:21 -0600
From: Sami Jawhar <sami@theorem.dev>
In-Reply-To: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 28 Nov 2026 14:10:20 -0600
X-Gm-Features: Aa3M54qd1q5luMxLD7BfuxcRS_71JSNYB5lneTAe835xMN0uSWzgHPET-Cpu2mY
Message-ID: <CAOJ8FdcTRUEOJhTnUzX5a4F2H+34PwG_GuXEtW-nO3pY-ULh8Q@mail.gmail.com>
Subject: Re: [PATCH] pack-objects: handle missing objects when excluding
 promisor objects
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Daniel Zoghalchali <daniel@latchkey.dev>, 
	Alessio Attilio <attilio.alessio@protonmail.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Oct 27, 2026 at 08:00:28AM +0100, Patrick Steinhardt wrote:
> This bug can trigger in situations where we have e.g. a combination of
> shallow and partial clones, [...]

The BUG occurs with no moved ref, in a depth-2 clone of a merge
commit. A CI job in one repository ran this fetch after a
depth-2 checkout of a pull request's merge commit:

    set -e
    export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com
    export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com
    cd "$(mktemp -d)"
    git init -q -b main origin
    cd origin
    git config uploadpack.allowFilter true
    echo root >f && git add f && git commit -q -m root
    echo main >f && git commit -q -am main1
    git checkout -q -b side
    echo 1 >s && git add s && git commit -q -m side1
    echo 2 >s && git commit -q -am side2
    git checkout -q main
    git merge -q --no-ff -m merge side
    cd ..
    git clone -q --depth 2 "file://$PWD/origin" clone
    git -C clone fetch --filter=tree:0 --unshallow origin

Exit status of the last command:

    d43b9acb05^                 0
    d43b9acb05                  128, BUG at pack-objects.c:5004
    v2.56.1                     128, BUG at pack-objects.c:5098
    master (acba8bf975)         128, BUG at pack-objects.c:5139
    v2.56.1 with this patch     0, and "git fsck" exits 0
    master with v5 of [1]       0, and "git fsck" exits 0

On v2.56.1 the fetch exits 0 in each of these cases:

  - --filter=blob:none in place of --filter=tree:0
  - no filter
  - side has one commit
  - side forks from root

[1] <pull.2333.v5.git.1795650160536.gitgitgadget@gmail.com>

Tested-by: Sami Jawhar <sami@theorem.dev>
