Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058139;
	b=DOzc052Qr6kuuA7jGk3ntGnQOkihGOfaPsPyhQvWP283amqMKL9zxgx0beKmK7X7/OuV
	 oJ3bXjSANw6aTugNJ1YasMkDEZStpqURWgizNUyrswIcHZALQjU+jErVvzaO08/K+yA0O
	 AxRFRqF2ka3Y6CVc1nHPzjVzmIiWddjOjsSLcjR4ns4V0xkcCSlHu009WKQGCVni6Mcpu
	 eF9x1olMGs0pxWWS0Shwj0AJInNkQrrHkzTyWj344ka7J71EG+tfpretPaXS9SWL2PMSA
	 KMwztZNveap5LsEHnaY917QNFt3xVlFTvOjbJUG8qWNrpAJIR4mZ07BFW/vMzvr2qKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kFNUdMwazqciRnBv+rz8y4ciGeQBYiYKCYc8rl49zT0=;
	b=hEoH6W6VHQK4wzIHkObvZ56+LZuIJxk1tDnkVKc9hSeLvjMHd5EBevHn1xrt7OX1UDH1
	 4FNeki9nIB/Idc05o+hnEWtDPC51FPRaO6yINmGg/4t2bEv8ehuyB7f9yXXSnAlNZgmSy
	 O/pHhemccPJCLIBlUt2m6Pjdc3VozYwa8s+Jr/9QaLQpXJQWlfagkEWImks84/nCaA4DD
	 gkoYgs+4uLxXR/7g8xdWxiVm0QJGuB52RjeOfu5O67W73wa+BIg5MwsjGIIZW9E9FOveu
	 oiVssbs+Eg2J5c0WAwY5anjeiDTKTA/NOWwop4sMF+1AGSH0MUwuvxvxMMHBSm+ZTbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0E6EkCSd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507E7606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 17:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0E6EkCSd
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413997581so7432620a91.2
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 09:02:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058139; cv=none;
        d=google.com; s=arc-20260327;
        b=XRbsyudpbNNyAcaX4V1tiSYNMaBcBPa4BGqM4HUoQgX3k2PfxRlhmuPMSSDH+GUcNU
         J8s0phheSLbnG+Kd6mTa8yT63Cye7y/8AMtOHCbb6xDUS3QQjguKpr5fFh9A9vmsukF5
         3KEpP7b49ZM2MrSTbnt9njvJUkeiMoMX8tR4mUTXxUU3N9pZo+zgsJyJGWTLzUM0iPk0
         zOv44Lx1CrkEAAuxnjtkOcj8WOqKv8r9cW3rNY1rjm9zpsCgD+2fczxYHq1EeW/YE0dA
         3eqhbMZLq5+Lpki0pCRtOrbFiNtLSURZB/rmi5QPbVKNkhTrjOnbf+pG7fjex/pi9VVt
         dj8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kFNUdMwazqciRnBv+rz8y4ciGeQBYiYKCYc8rl49zT0=;
        fh=V15g25dQ0Z8NAYfnKi4FHqeNtPtvnIvT/pVDW497QhI=;
        b=VLY7o3+FOdRg9H3zi/PRjrb48UAc0zpZSytzD6fsTmc//gebOk+7nXKBSNKvfxBDAH
         sUzbhIa93JosSlKOO0WBQoIkXS3Bpz9vWZ6Sphu5thoA+T0cDFrGHWg0HigoF84oif5k
         37goMQGqL5jBZfFgfxOyaHCJcM43wC7dFcYRMbX6uifcc6EqPuTz1zK71srPmO84hSQD
         WEHbg0lg2O2x2UIN7xj1mhpOO/Mwj1hayY2JmP28xAWLx+PG35Z/vaSwm53UmVHQmIxD
         NW6wLn3L/Ujc50D47KdY0aF2xJrACtsq6Nr6uozSwIKUfb2o/YBlVudiFudfylnXIE0G
         LvVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058139; x=1796662939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kFNUdMwazqciRnBv+rz8y4ciGeQBYiYKCYc8rl49zT0=;
        b=0E6EkCSdp/P57v0PH+duDntcF5BGWKRpsW90GGFPPWNh/VlFmM3HOrHs3wk68qi5r4
         DFuAtasxBOeekYpjdXvdcJz1iuz2QRKHVGEBVR9fnGt5Od0V8SPXyd1nh06gqoU0BgQc
         DVrSx2+XAfKDNHXbr0YW6rLcfvzz3fQkmjyLRAAtu88q52Sjwo7aF+pZgSKOyqrmFN+p
         8AZt/LE5cGNlhxqbFvy/f0cWZhOP2zbn6MuEmJMTvh6yyIgT7CN5ywlEqbq/qua0pef5
         DuEFjs1GYE0Oe8wVmhPZl5bXlrEBJfcj3J435Q8BOuWcFL6wCRKkNpQ/R0WAygaUT9z5
         P5JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058139; x=1796662939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kFNUdMwazqciRnBv+rz8y4ciGeQBYiYKCYc8rl49zT0=;
        b=iencnECN3FiVflcV98KziEWjcwcnVD47V9z6lyNk/2v1MySWmg37cabHzHfq0Pz5ki
         4Q2wmnznkLn5scemfno3+DLS8gNGF3yYnmQxPrVdxqDmG4xv/pY+BPQVIJWEhB1Qbmtk
         UgnLkJAxUvmdpaJ8t18eH/oga39+BPBmOaYW4pZo9yYBL4IhqRPCJ3bh1eCuTn9UhDkm
         wKETTmjVZ4ysOlcZSmyIMjGVWOLFWKJHSTdNN21oSLy5kuiRY2ojgXFhdEQOtSf7dMHr
         Sq6WbN+bi45+8RDouUfTTsNahPpBSWF0sGmt0Xd69FS+mXhsVgHpgQPhUZAc8vLz99Hy
         yTGQ==
X-Gm-Message-State: APuU4Z+nuDwDP8iZ/T9cNMCRgpJnLTvX45yeB8kIhcvbuIvLVjIZPDYW
	wpcp4mHOEg9WUGIjNNjumfV4EjvTPQCIkqBaK+ymPKhWjBPEfX4daOAYFyslMPPdBWKBrL44Dad
	PYG7+qlYDUooYwdg6GEh+3eZBmV/sMoc=
X-Gm-Gg: AZFdTZcG/GrFXY2Q6cOEp1adRfa6FhHBadxD1CAaFkkMVE+/om+LadLkbM0FlZdye/t
	S6mxGMIzqZR9InO+1Y19cNz5i3BxqJGK4RfS9JsI7cUzC6UXHTvuV+QLF31nJiwoWFlf6UEwQCB
	vxXqBIEeKMRRQCSI+Uy8Y15SgfZ+EYtG2dvBgSyUHXh/S6LyZzCfx1WXtWC/1YyzMgat6g5w78Q
	/dWWbAJ2CE29p3ogC9cNrGVnBlhrTCOSIKFfsvde85YS7I3i9J/ujJgRDCIzkE0gnTazmgKhcVe
	k3iqMYtKHcGUCUzkZQaOLvT6rcPvzXXOeTEDtnLMbhd58RRdA4hjBMmPLtQLzY+qB7sl8dz/eQG
	JEOOFgL0/6xE5Q90bQIi1Y1/4AupPF0qMFQdvfnXXx0LUQqK/5x5pI3d5wK2VwMXKX55m9jg12u
	vRBPMFcbOonUehKsloAnFIA2aBC13FRdhopPlQ/fCrYAbJtimY/JxCwDcAMJLVpWN0blYVr7+jr
	U+joTKL6PxEQQ==
X-Received: by 2002:a17:90b:4d86:b0:3ad:4a8b:c6fd with SMTP id
 98e67ed59e1d1-3b41c93b159mr29160351a91.28.1796058137961; Mon, 30 Nov 2026
 09:02:17 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ee7de58093c69fbbab686a68b5b781bc60d90a2b.1795798429.git.phillip.wood@dunelm.org.uk>
 <CALnO6CDyTh+O_S6Q6Nq46wckLGXdvTKJmU6uK_SKn5S=p4X20g@mail.gmail.com> <27a384cb-7279-4061-9925-c55107575f6d@gmail.com>
In-Reply-To: <27a384cb-7279-4061-9925-c55107575f6d@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 12:02:05 -0500
X-Gm-Features: Aa3M54ptjAHRlZanwmHvIBXmdlVBIMfc0C1Q2WqsWna7TLxWAyqHPivqoMEPO7k
Message-ID: <CALnO6CCKMRx8=LS34kadG75Xeh0q6DVO8sEGNO1Mv1ty1HMyXg@mail.gmail.com>
Subject: Re: [RFC PATCH] quote: make sq_quote_buf_pretty() prettier
To: phillip.wood@dunelm.org.uk
Cc: git@vger.kernel.org, Harald Nordgren <haraldnordgren@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>, MD Nahid Hasan Sagor <nahidhasan141400@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:39=E2=80=AFAM Phillip Wood <phillip.wood123@gmai=
l.com> wrote:
> On 30/11/2026 15:19, D. Ben Knoble wrote:
> > On Fri, Nov 27, 2026 at 11:54=E2=80=AFAM Phillip Wood <phillip.wood123@=
gmail.com> wrote:

> >> +               } else if (*q =3D=3D '}' && brace) {
> >> +                       brace--;
> >
> > I think this simple counter may count wrongly for scenarios like
> > "}{a,b}", but I haven't tried it myself yet. My shells (Zsh and Bash)
> > both do the following:
> >
> >      $ echo }{a,b}
> >      }a }b
> >
> > and I *think* that brace=3D=3D0 when we see the comma here, even though=
 it
> > would need quoted to avoid expansion.
>
> We only decrement "brace" when we see '}' if "brace > 0". If we see '}'
> when "brace =3D=3D 0" then we quote everything up to the next backslash
> escape or the end of the string. So we decide to quote this before we
> see the comma.

Doh, I missed the "&& brace"---thanks!

Some other time, I (or anyone interested) should throw a fuzzer at
this and see what happens ;)
