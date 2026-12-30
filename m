Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648588;
	b=RKIvtZS96glttlRZOlQdQ3Js99c45w2lruCaNee5ABWvGKaBrw8Iu59qK61LXTcgB3wc
	 iy4RyXzh8CHGqK40btgoMs9U7fTD8QgyYYjTwusN7q55YvbPXxfnSZl/VEdqNd1LsYDzQ
	 oLcRpwn1SEaeKWtz0W06boa3k7My1bWFdrxzryx0/JgzAdrq2cpg4arA1gd8IhczaCGkv
	 8R7vm+0X75bJgzEDRWoYydac2heFLeoRUR1K6jr9g/HgAK/+9Wy0mndZvI7ts4Oiq3gp2
	 zBGPk94RwK4+WcqvjNFSqF4G3BHQ7lTeEK2vMBUFE2VVSHuiXatTrQ8JaJBXRKX+Y5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZWOrUlZkgaxbokksoyy14OP8eACqhCqd7liEje2+1y4=;
	b=rtfk6p8vNk3Nd/ZNBfepwCQoESOqKexhomw+EqGINUs4RoEKQe2Zzf8WAUF5c7zfwAqM
	 KRJyXr9evME16/UncD0dRqa6EIf7Kygn7PgOuvgZ/ImsQjecS8H35kotN3omXZek29sPn
	 H7fg3rLSm46GV6tyAtMS2fj+qa0kGZkyNoL1bjX656YUFOHgy/tDqJ/WpdcgVZ0I3q3eW
	 cTWxllENFWJaZAIQovGGnfgbhJxx0DVKED0Ot69Gev0M1jO/6pMwf70JefIBC3TaXcmAo
	 0UyFfTc3ZXj5OflI3jgosNnzlBCRuzOK1IY373b6n4B/yDf1fPci1afQ6wlJF+h9wYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYxUMIlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBE1606A683
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 16:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBE1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYxUMIlw
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3311262a91.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 08:36:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648587; cv=none;
        d=google.com; s=arc-20260327;
        b=qftifhd+ap8Upx1/y0MmWzzh9fhuGcKWrNliRqOMpAeAH6jvkfOVOR4u+5eB5AmO2g
         B2QFcCYF1oIWcqec2fUgyxwdin6BstEHwBM5wM/EY4U3escxhdML0k9V40rBob+caw/p
         7hrYGLTyahLbFFYdgad51P0XvcxlFpXJ5MLzix3XJjSXHD8l1r1l/RO2KJE3j6qMbWDb
         am3Y02h05uRRhLIDLy99nNzKSOM8CsH0kNi2UR9x64thhUwtPf2SsLloGKARkCR1hnyn
         o1b/N9rTglAABoij+0Fh+O3kYxsO0iSbobnT/LGBRUemKEvopDktWiMfXrVTUKmlMQHV
         imbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZWOrUlZkgaxbokksoyy14OP8eACqhCqd7liEje2+1y4=;
        fh=Dz7TzSQY+3LZlOqPA/mEy/YexJF8/Q/+EuBcFq10meU=;
        b=n1KY7w6Qls5Txl8Jyd3N4I0x5bFdrQ/1fefsfWsVxzfF5yElRIxPhm29hdcomXe5Sp
         +2zLD15LnU1jImHN3L3eoRDpg1E+z9KYh5TQlCYRM7GNVyMWecd90NG073n5BbpOU1Gd
         AZQp3jEH/j1sqPO5+K7zPj0q3vpbd4zXwnhlzt0YqZc98eihSRFZyoYVwrRM7+Mcby5G
         CQ6FevImEurr50G26M0f1H/T/IvtE+hrhJaiTDdKSQIvYjfBaft5w/cOR9ONwSl9DNmt
         FvS0gtZ2FwSyF4Tc422ZSWzWzmzqQUmUHw6hqCweXyQxrkEk3R8A530O41CXfgOvH7xk
         hHEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648587; x=1799253387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZWOrUlZkgaxbokksoyy14OP8eACqhCqd7liEje2+1y4=;
        b=JYxUMIlwQdgX3bu2uZ9e8gfnVSlosSDyx3309SoJuQPeYwmOk8Q8igDSuqzdPraxM/
         fUIY3YlNsHcoWX+EqJlDJJKbC72rysWzWQoP9qBa/uXODsBE32P6YZQM+TOiXVdo1nQA
         mKMe6TZbXRJjLl0SpYuSpwZkKRDkhtze01y4C+fIl0i4wBVCOVIYCX8yWmh14sCD6vrt
         F9vvCvjKOzjmGaPZR+nFlCk1+PAW0pOdNtlYk5sDQ59WDQFHgO6UDIgjGihKv2bqu6OG
         y96wD4caXSM5STPX+OmDLeGEn81SrDb7Mfj+NusZGBxpdoCf+DNKBI1HPhj2Z8EUxB9m
         wINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648587; x=1799253387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWOrUlZkgaxbokksoyy14OP8eACqhCqd7liEje2+1y4=;
        b=QG4jFQYgBHKfnhWlunPIANMAh2G3aLrzkkfabFWhzIyJTrTQTKjwAGcOEd6sHomtpy
         lh+JOCZxh4N9eW+pTHPaehmXsyuS8uJQ+dDkT2zWy7KfiJNoVGIi4p7jB+b5vodC40Kt
         KLkxrbcqxuNqJCgvExYCPQlWvF+7I2d5kbSZseblg0vvjfllgXC1NkCQJ7EjHBeaqD60
         WroreOT74GjqGJO+xsuUKhPUvxJ602IcWIAGx8nI6KllKUW++h+9D5+6hReK8TehCU/7
         nwv612Vj1ZJk3DV2/CtRLzxs5yV5toBz6P+Fb4qLnM2CmWFJv3kfEXtcSKlmOYeoDJlh
         pniw==
X-Gm-Message-State: AB4q+uHcD/vGUVgCydmB4Cxq2h1ZY5WbSyeSSMIWPXkCNjnCDPnfkas2
	+oiKo3ovQPmWGCZ4Fu3Kpth19R6Sn5MON8P4wIBIAXTDZtURZ8iCS4GeXvHz6WJxMJLKoxOqc+p
	Ab2qbYGYcuqfaZbzhpXyCkdIiuWs5dGljG2WG
X-Gm-Gg: AZFdTZfjmboQE+rM4BXMjyGt5fW29LXowr9JDQtN1LnnceTZ475C4eP4GGX+ZxhWvc/
	IDkKeO0WzVpPxaWhO63JFlei1DBOsaVwfaGeO8iHIA3h3IVVZiLFuhaE9+/YYEf/QVfzDd4zkt8
	MWWvv4xQSCdWVSXUYzg3opFqcKXSWwlnaX06fOwl4tWWsr7V3pWBkRh5fK1EBvRNBLLW4zp5MXZ
	nChtVIyU3fZmZnz83TeSbj7gIiwENar7v5NjLGZOT7nxLDiFotfWTo0q08j06q17eHnKExh4wRT
	agO0NCqlsIq5rrM1XTIz/aHQfoZWfzykSGbFTROLvuIr7rDFXTmN03XWRy1uc6T3HWuIrzU04/N
	Uxw9WNXnRl75mf9GlobTMuvFkc619ZX7Q7tX8WYoQva1VUDw5dp0cYJULGfzJpU3gmcxKgKGl9+
	e17UbYejX7y4qTJGROTL6ni33zxreiptyVf1cZhFduMfCmATsrEBGhE9qq2CVNod6GEFsvzUgEA
	u4W/6wX5pT6GQ==
X-Received: by 2002:a17:90b:4cc4:b0:3b3:b92a:aff9 with SMTP id
 98e67ed59e1d1-3bbbb8e29c7mr21196101a91.56.1798648587312; Wed, 30 Dec 2026
 08:36:27 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <azJknePGPM0Bpn3s@devuan> <azRWXZFOhpATedKu@devuan>
In-Reply-To: <azRWXZFOhpATedKu@devuan>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 11:36:15 -0500
X-Gm-Features: Aa3M54oRQqPsNgsmIzGdMfRhJfrZjdplxP8ByOkiiDqKNMzUBtXx6tIS85KexRU
Message-ID: <CALnO6CAy6EUYYzWPUZOLfFeZi1ctFFr78VCbt9MnYmas=5WQeA@mail.gmail.com>
Subject: Re: git-rebase(1) with <upstream> different from <newbase>, and not
 ancestor of <breanch>
To: Alejandro Colomar <alx+git@kernel.org>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alejandro,

On Tue, Dec 29, 2026 at 8:22=E2=80=AFPM Alejandro Colomar <alx+git@kernel.o=
rg> wrote:
>
> Hi!
>
> What is meant to happen when we use an explicit --onto to specify
> <newbase> different than <upstream>, and we specify an <upstream> that
> is not an ancestor of <branch>?
>
> I see it sometimes works as if it considered the merge base of
> <upstream> and <branch> as the actual upstream (I'd call it the oldbase,
> actually).  However, this doesn't seem to be consistent, and it
> sometimes doesn't behave like that.

It looks like the upstream argument is parsed here when specified on
the command line:
https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282375/bu=
iltin/rebase.c#L1669-L1673

There is a special case later:
https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282375/bu=
iltin/rebase.c#L1780-L1785
(when keep_base and reapply_cherry_picks are true, upstream becomes
onto; when fork_point is on, upstream is relevant for that computation
as well).

Finally there's the keep_base special case for onto:
https://github.com/git/git/blob/3fd958dbe133c1101192ab93c371de0d0d282375/bu=
iltin/rebase.c#L1752-L1757
(when true, onto becomes "upstream...branch", which *might* explain
the merge-base behavior you're describing?).

The last bit about keep_base + onto is described in the manual, I think.

HTH,

--=20
D. Ben Knoble
