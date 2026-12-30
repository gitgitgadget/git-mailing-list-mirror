Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798651969;
	b=ye/0hX7fSL4KK7yEnEZ+8w/whJEuhwb9EEjzm4YW6a9esi1jXw0aGDxCJI4iyu5k4259
	 OonHdoBtBG4po4jjoXFjCUc0WIC71FTCk0VTQYFOoZ4l7DifvJ3bNUgyVoAutn2Q7/+wa
	 +bLsxLmrsV3+rqeVqiLOFUvEe+L9l+yPlF/hVecUvqsLgirLOC+Z1941K1EeU8wH2CBfo
	 gF9AdndelxUmmG23dl5wEq7V8rXAkR4Tjuy1DZgkuNja5vS14rGii52lCzmOKgq42ST/3
	 I9n8CQgxWmntHur5wVlmao7113SeRMUrp6gPU7VtrK1pES4qLvMWUgn+nH9UWWwUlBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rF/zzQnYdaKe41utIn0vkdtZoX/G5uOFikAMnqrYwiM=;
	b=l3vcVuVBAscyjIzanXZ5joQmDW3VRqCbaBZGpoCPd2Pdc4EpWUptc9bTzQBcbAg3D4Ze
	 bfpsdHtOUFEfTn8uY4mH0Dd6KvJpbZmxnquismh1VwhO9ibKtgaxCGJVoE2o2laKstr21
	 u9Y9u6k6QMUITpkavQNub93qYJPD2+oVdVzMtohRc8KcjWAP9B8oxtOzTaTsp95b/B7PN
	 1jMr81d9JzIcC85C96qpKO/RQATqUh8TYmkkei8yPxFvWEFY1ffDy9ZsM1hvD26cQb6bL
	 b+46S9zqKRNCuuzzeA5WOxorFPTKti86rDcitMgXdQdL2e5vG8VYn2NjThO8CmHU7KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdiPWt29;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82F7606A684
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82F7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdiPWt29
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3106572a12.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798651968; cv=none;
        d=google.com; s=arc-20260327;
        b=q3A3cSinKVM3ShOm9eBk9nZJ9sm/myNpsqVDpGBpjDLhTPOiSTjzrmunS9Ak4PZnoC
         LzSF+vgGC8tvUn5x9KAcx31fmuTrQ/JYC2CsGXsYSdUdEe+CHqpGK6UBhK5XAtuNy459
         Whm1REL5lt+kevpktNzxzRzKgn/yMhCYnYUE1Ybvr3CySXIplaEWf08egV2dmAFhjiqg
         1J4SFYxJ4ALP5x0ufJtD7hFL8SCo4FinTk9VgAIfRI3fasdkdRn4Elf8wTNguurm72BU
         kEexKlLnOUfIMp7dP0FqFpPcxYlCqtqUC6Hn3wHSiUjBcr1IYR6r8bLGFoMk0cmtdQsQ
         AI+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rF/zzQnYdaKe41utIn0vkdtZoX/G5uOFikAMnqrYwiM=;
        fh=5tTLndPZhQv5K237BManFE+12Nf9S6wFUkLTv5YMFpI=;
        b=rO+h4LhOaCQOvEnSChfZKVLfcYShf070fcmc1ARPLFqwEoc37cC8nLe0AYaCFRHDve
         At238ND7M9efmOI6THqehdsEthdr34vcwrBXPvU4mhShwSVOzOglw+g9P1jZajHVI/At
         7HAXU9rYnrWstE9FZO1wGLPZp608q/t3PjjaAoeJ12M8cm/RK61J7UdeOasa318FFMah
         1zJeMBqnVSdK/Tlz4xJBpnoZ2VfWkOrLEG2rqAdtIxIFkOpp9xt50bBq7Ze2MLIYQ8ZR
         T9dy77+PYRZvUwiR6LkazcZWjSmsoMy2ZF2lkR0h2/0Bio6rssdxWg3KeFhUszOMS8eR
         9olQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651968; x=1799256768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rF/zzQnYdaKe41utIn0vkdtZoX/G5uOFikAMnqrYwiM=;
        b=qdiPWt29HSSN4pmlVSRJizgH3QhKiRf+pbc4l9Z9OGKEHDU5lRq9pU9gbQLpazv37F
         psKbfY7e+qL+IfwCM9MPwugE5IuRd31jWleKPBrjxawY21oacsu9omnU1qlzIzJ5NuTN
         ZMfamXUrGRiqpvTAMN2Wuh9lL0NX5gqNFPbF/oZW9EulXKQSGQflVzNAURKbGWlQRcL+
         cHApzJBMXwQ1O/ZhmWmW6HRtjd/ERyVQAoNf+x60F7xw6zDTdzC0Px2Nky+79Q/Oeg56
         IlWLjAF4PrKVh37RV4HAK4y3PGqT6yz5NNwJxJxEL97lPjIqr5nnlFzDI9X8nvEKqURK
         qfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651968; x=1799256768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rF/zzQnYdaKe41utIn0vkdtZoX/G5uOFikAMnqrYwiM=;
        b=Hv80OkrrIk6xNK8uXdVtbmIWuo5gG37zpxcOLSV5H4lDxYSzSmxla9i6Z5bBLi45y0
         ZEzQJhkSkZktKw3V0BXqY6u9hFHq5aIVxboU52mo8iqXDM8kIcEhDtjR++FmNQY8WKLh
         KFB/8BeR8RRVi58NgqtXzg0MMK1hOTVvWcJNtDMltxxW75suBzGBtgh8QREA6sswCj6q
         SZiX97+rR14cAqfFHVgH0kvQniVPw7VuDomWEU/ehfXFH+6zEFvt+RSzB/FzLZNR1p0t
         AbxqbRemp3QhEYL69E//+5psekoBWXxPahVTjfkdwGLREAcymFSwpxWBtuglmFAkPz95
         ss7g==
X-Forwarded-Encrypted: i=1; AL+hErHFMc2svtmqGrXtIYkGnj752orfkOueFpIBUpVdj581Nr2QopZvqqdAMZiMwtKbsBt0Z6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRPjizNOuUsmsYQTxNfdm+z8JwHf8/PKQaL6fDOA1XVPeNw6/W
	NBnWhZHtByfU+cmoZ9aD6I0Wzu+Z2cq8q/xznZoQpZ0l5TaA2y5YuQuvFT1AcAiP8bAneMngRAO
	3nxCvgB2EnWv6SClgK1lm1POY7n6fOeSbAOXx
X-Gm-Gg: AZFdTZdxzx6WfEkEWhaR6DVWij36LQp78xpZWl9q4DWwYCpWi/SC+oQ4NbuD1STc3gx
	qFBwQOJePDHMVcxUbb4eVUolcLOyS7qiiGaEhnQLBfeJcqhddRbEUvm5eedf2wPFTt3ADswUzu3
	SEEvvHgetncHzt12RaknHZEgAeeI21XWreUuJvF5/RHKL8YVrlOhTALzOj716ecmM1I4vymxFGG
	HEMWhElvp0gRbghoRtBL74lN3gwzYS04YswlkEGH1K1b7oPLUWaQ7q94gv3bDiGbtn0OV4mW8Cr
	N4rIdQ47LITYoh/2aGTq5G7kOE8YwWDsccNoAZaa5FA25RpRzdRIIG5WRx0BWBtSt0LepluNDET
	6j2oSmob9ZjsCVQHWyvwt5hyuj5LlVxj6bP1mXEZyp/vA9Q+oPDFiDC7XGl1TP3aS/jmzXVHzeu
	64WsrS8vdoWBKrHdSuWVBEg9Q1jcESRnU/TQLRmcKcPA0U3RScqeb1F9YU9O7hZn9Pc5cFSKU4E
	1b2L7NBmMS2pw==
X-Received: by 2002:a17:90b:3803:b0:3bc:e1de:f548 with SMTP id
 98e67ed59e1d1-3bce1def966mr3349761a91.34.1798651967894; Wed, 30 Dec 2026
 09:32:47 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
 <ayVr0njYSN8fzM9-@mit.edu> <aykKiEGJg9B3LQ7y@pks.im> <ayoLAxUmXeaYsXz2@mit.edu>
In-Reply-To: <ayoLAxUmXeaYsXz2@mit.edu>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:32:36 -0500
X-Gm-Features: Aa3M54r6m0V6V9YtV5cZpTUgJ66X-g6hVo96Zw7PudO2mZXMvLjjEY8A1rMWTXQ
Message-ID: <CALnO6CCYf3esjaMYUHd3YZ3Ld8ij8zbnpzAaLVzL24=YAH=T5g@mail.gmail.com>
Subject: Re: [PATCH] Introduce guardrails for agents
To: Theodore Tso <tytso@mit.edu>
Cc: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 12:39=E2=80=AFAM Theodore Tso <tytso@mit.edu> wrote=
:
>
> On Mon, Dec 21, 2026 at 12:16:24PM -0500, Patrick Steinhardt wrote:
> > These read sensible to me. But I'm hesitant to pick up guidance like
> > this before the Git community has come to an agreement on where we want
> > to land with the use of agents. It feels like adding something similar
> > to the above would encourage developers to use them, which is not in
> > line with our current guidance.
>
> It's not in line with your patch, to be sure.  I would encourage the
> git developer commnunity to consider that if we believe that AI is a
> tool, then it should be possible to ask reviewers to use the tool
> responsibly.

I'm quite personally tired of the "tool" argument, which really
ignores how tools affect their users. cf.

=E2=80=A2 https://benknoble.github.io/blog/2026/09/02/tool-dialogue/ and es=
p.
the inspiring article
https://deadsimpletech.com/blog/no-such-thing-as-just-a-tool
=E2=80=A2 https://benknoble.github.io/blog/2026/09/14/what-for/
=E2=80=A2 https://benknoble.github.io/blog/2026/09/20/turkle/
=E2=80=A2 https://benknoble.github.io/blog/2026/09/21/once-more/
=E2=80=A2 https://benknoble.github.io/blog/2026/10/02/reading-notes-configu=
ration-work/
=E2=80=A2 https://benknoble.github.io/blog/2026/10/28/resist-summary/

> As a maintainer, I've had to deal with badly written commit
> descriptions, from contributors whose native language was not English,
> and I would just quietly edit them to make them better because telling
> human beings, "your commit descriptions aren't good.  Do better",
> isn't constructive.  The difference is that with an LLM, it *is*
> possible to ask them to do better.

Of course it's possible to constructively teach people to do better.
"Thanks for the patch! I reworded the commit message to clarify things
like so, give this style a try next time!"
(But fixing poor English should never be a reason to think of the
commit message as bad; that's too anglo-centric for global open
source.)

--=20
D. Ben Knoble
