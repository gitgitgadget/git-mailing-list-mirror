Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652159;
	b=vXH0SoFmpuVrYgq11NCKcMmnCw3lyItOK7KO4mlZnAMREvU7QdfOBhRZUAEOZuFO2dRi
	 JPAp1Tk3oTvSoe3Av1ouWBczbtOmQ0qEO/D8VaNiVnMX1dHRR/r6nsL2veSe5wNtUTtic
	 T22oryLSl2dFAKT1sIOBgxZA5+gnx0w5AuEh3nXgStF6n9l5S5pRBdSQS1E0uxafe1NQ1
	 P0FwMv46mqX3JlE/jnk4zHGxJ93iy5aUhwB4PximBPDxlflMycjAEQk+PFbOxVy9qaKoc
	 yY9Z8PFeQbdmrkB6u7WoiadiDxoa/lNps5kzI5D1bj6cl2L+n+U4GsB1nl4bdLWADiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gPrMq20ngwcIwSbL0rd4k8A6Qnp5vP7bqQzEWJcut6I=;
	b=MutlfEqfPj6dRscrF5/CuOABTaOglR7J9Wyp6hHGtyoqLYKiBbCIgpQw6ac8SASZddwB
	 KtXGatk2q/1GwBOmCtgkSrcR0XJngy4HJoWPZfykzlJgF4cxsjaEm2AmIOBjTtICw9kKn
	 8Dvq0Rvl04MM48ny2sn78Y3z3WQWBKfOz45DVDLvYkPjeWbtAsBkmoBcBDUUbsDyi7x5G
	 HFWncWfanvz0GqbSBXjXfNaD3rZaVv3JpucatV5JEkzogq1n/P4Mpqgos3413TSKUt236
	 g2dTu/+1Uu9XKaFu+oq2jRE/XQ+1u2dmNxNdpy/MyNc87FR5JEOtagPPEhZ/V5FSFMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1hXMl5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25243606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25243606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1hXMl5S
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso5148246a12.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:35:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652158; cv=none;
        d=google.com; s=arc-20260327;
        b=mlp+G0qLBVui8uKCySAd6dPunP/5tWSzrIEgvPQP88BCHVoja5EGHKKb9BBxIRsghV
         UIJi1e9iQ/cufMXqgnAnEaxXl/vZvKa2t67kSuYbR3pdBW1DR3UsOIR91eaGYNNa9yWK
         4xBVhucwQtO/+puvIRySaAz8//MGHKTpA6uKTYPc+oNEnKLZsgJzG0fTVOSA7NwIa1Ui
         KmKuTOu0/XE+QqFWgi731OpxJS5sklHm8PpM8kLQz47ea32q5OEFy54O4qi6TV+mJWIn
         n12f+PKbXSsK1P9Xj8a4+3+PL6hnerM8ZvjlQcV6yJQ8yoAZxL+7iXWyv2Rik3VAdNH9
         sH4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gPrMq20ngwcIwSbL0rd4k8A6Qnp5vP7bqQzEWJcut6I=;
        fh=aP2QgShx32CrwpEv/UtDCBPPCGKitT7r3wh8zm2kQc8=;
        b=k1dYGmmKTQBbL3+h+3j9kb3Dx3HPqY48DSBneTmHQ9GIqURz1+4UHMVWjCxpu5GkZW
         maLqeMgEN16clcAlwmFSU+GAGBhXwnzujkgh5XBAH0eMqNXQO0LfNKEQt0+HLcQjMwHM
         DB/m2A9JowS4wfogsjfJOtW+R769GDf5XKFB8dn6aOGFaGDdpCw8D4bjZs3CYOeLc34x
         cj/rtUMt3RvjsnJiZLXL0/EseLBC5D9pRcrfJZOp4TAizMOUxxCJhV8T1Bs5VHBO/tIC
         ZM4MKf/XEZByfwT5pwrxBU4i6rsMVJvz/WksNB7Fi/VWnth6obJ5GYrNF3UoOrcy8J5B
         zH3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652158; x=1799256958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gPrMq20ngwcIwSbL0rd4k8A6Qnp5vP7bqQzEWJcut6I=;
        b=S1hXMl5SpHJQwpz6RSFvduqoak0D4QTquSaXW4EYO3Rwg52OD+q3ot7ec7UXpvBgLf
         JS0S74YLH0UnmaOyurvaIBSK3BVM6aFyAQwfXHagfFzFkB+yEDfX3HNtn05SagM2S12X
         Bl/F0jnWzRHNpwclCdBDSaNAsXMTX4ft6Y7FsmN8D2s9LgCN7MyKWH7UuR3m5zVsJ+A9
         Q+hGz2E9B+mQ6pXETRtNrdC2aR/Twy05LXjF0EnRwt3kbU7zUrVcnHvO9CK9a0qnER4H
         w4KZF9Z6J1WbsqfGABAYOeTQfveckh26XoiwigcbSgfHdxIiiZEnCqYSBGpTtZ54SHHn
         Mu4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652158; x=1799256958;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPrMq20ngwcIwSbL0rd4k8A6Qnp5vP7bqQzEWJcut6I=;
        b=jFc8f9/zeIrB78NItL9w6U1vFPlOxsk6vOxOlBXAnF6WSQEbEZvi4FeYJHyPB5kKUF
         lUi43b6lvl+Pjq27o3ZgkT0Lj7CpSbivyLxx1b+xyYTnO2BdLHgECLgpxlRzmxMWX4d2
         9Pl64Pku8q5uMSefIbrUbj5OduxMVjQJYrl1Dj0l2M+ZhHdcpzeFst+WhTIfQDT8dtEB
         mWJ4IrxjLIIMFnoLm4RQIXVVRvgHqgelcWiLALJoNlgcFEk1kClZw7eCMMHJO0bD5B67
         +l1z0n9VKOsgLC6RuB4ndYP4cnznR2uJv/pCyyg+ZaqE/T+JHuRi3BLbHuvauT5jSBnk
         v4pQ==
X-Forwarded-Encrypted: i=1; AL+hErHa6Kv0j+9piMNkhQzDZldOqITspgJWZxJ7KH7sJ1xrmsHWTS8wjVzjsRxWjYRJHzD2jwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbZgzgICoyd9fOTtFfr2K9rtU5xmv1jKh3ZnzSHcG8Dat6QQLL
	+GaD5aCTve9JoNy0Jgom5Ncm7/Hd1l6dOk2/w4diVk/ZoPSYAlcpmeUYvsbb4PtrcGICvvM2IZ5
	hiVuP8DrjEe5TYRlkBITI5hwKzSG1e6YOKQ==
X-Gm-Gg: AZFdTZd51Fdt4yQSD74sTuGIPchbWhxQVamuVelTrCg0fSYubiXjAc/1AxXBzNAnuOb
	0QzidUx+7ROn+tI7POjg7dMUJbih7kaIcEUuG3OVUfgYW90ErandrqkErg9mc5Rgdm8ESZ6aSX8
	oCvwFviOa+T/ujn1YjaJG/lcZ3nrDmF7XWV7BPh4upGQlapHyHYqdRrm7vQWXbKKFIYWLkoSN6h
	43M1WtEbYsG1OIy8BywYlo/hAN+WShiOZEJL4YXZoIWr+N8S0xwZJ44a6XeXbZiUy7Ro+plpg2b
	+AzxsnvR16BQU1XNa8/oWCVDJA2icSfcihBMFsPGHajOblCK8wWuHeOhmiMr6+uGXqi+W4eDMVN
	d8TSBEvgCrgh5DuBYn7ou8tTDI26je/UHsEEfgozevffRqtTC90caF438LltlV2Ts29ShpS2u5x
	OzLA6Kwz+hEpIMZvwD6auYQ4ZHg3h97Tl2DSdqcXkqE/13V6vP9dFi2HCyUOAx6bgx9CDIlTWHu
	vdQh2yq6wAfQi4=
X-Received: by 2002:a05:6a20:c915:b0:42e:2ca5:8bbb with SMTP id
 adf61e73a8af0-430ddb14986mr22434645637.51.1798652158410; Wed, 30 Dec 2026
 09:35:58 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120145444.13061eb7@gandalf.local.home> <awC0MJDYS88yEtgm@exploit>
 <20261123160009.61bf0bce@gandalf.local.home> <CALnO6CBXGn4SneyZvSL6PztGBkFJ9r-PQnv3CkVL9CYvm4F0aQ@mail.gmail.com>
 <xmqqse0i6mm4.fsf@gitster.g>
In-Reply-To: <xmqqse0i6mm4.fsf@gitster.g>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:35:47 -0500
X-Gm-Features: Aa3M54okh9_77kJ8qFfW3wgnhQf4kKbyuG9YlWlj-GONUVVPgC_U-hmzZCfKpr0
Message-ID: <CALnO6CAL3QDRKkbzTVzKCCmz82oq-dC0=JoHO68SF02=v2F-rg@mail.gmail.com>
Subject: Re: Prevent git reset --hard from losing data
To: Junio C Hamano <gitster@pobox.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mirko Faina <mroik@delayed.space>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 4:22=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> "D. Ben Knoble" <ben.knoble@gmail.com> writes:
>
> >> I just wanted to update one of my branches to one of my devel branches=
 and
> >> did a git reset without the hard and at the end it gives me:
> >
> > [a large diff between HEAD and working tree]
> >
> > Here a simple "git restore ." would restore the working tree to match
> > the index (which should be equivalent to HEAD), right?
>
> Everything in the current index, yes, but I am not sure about the
> paths that got removed from the index (i.e., the commit you resetted
> to did not have them, but the index and the working tree before you
> ran "git reset" did have them).  Wouldn't they become untracked cruft
> left in the working tree?  When you try to the "git checkout" back
> to the state that have them tracked, the command may refuse to
> overwrite them.

Right, good points, darn.

> If you said 'git reset $another' by mistake, when you wanted to say
> 'git reset --hard $another', which actually have happened to me a
> few times,
>
>     $ git reset @{1}    ;# go back to where I was
>     $ git reset --hard @{1} ;# go back there again, with --hard
>
> is how I would recover.  With the first "reset @{1}" the index would
> match what is in the working tree (so you resurrect the index
> entries for the leftover files in the working tree), and then "reset
> --hard @{1}" goes back to where you wanted to go, but with "--hard",
> the paths that were in the commit you were on but not in the commit
> you are moving to now gets removed correctly.

Nice. You also have the intermediate opportunity to look for anything
that shouldn't be throw away with --hard.

--=20
D. Ben Knoble
