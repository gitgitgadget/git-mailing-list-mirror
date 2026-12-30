Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798651611;
	b=qmQu5taWt6IZe5g9iV5QS8jtOLaHB/iZN4GqbVNAx3YaTIXySd2PqS4PHtWZq3HVBKUG
	 e2Ppgo0HnVcr/bExOvSm/L1DCk/aUludBCH/nt2Qzl6bokr+zcqpJH+FgNF0+/6rkAXe6
	 N/kmuyC9YeQH9G+u/XGeZOdxbR/w+95q/rTUA+U6vjMggL7NjORRt91N73LgX2t4oOhSd
	 +//UKGtBXv3mCVc3AU36wT+SpY+i7oHndGo/7oIui76JSHqDrJsaCWhqQDHNo8dT1Umkg
	 1U9VxkaVxpydtun7twLkqFYXuuQIC9CSGRK9qGL1n1rFJ+tbZDHSen+CT3LJjh1uawg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qtmDDgKEGIJjvjChNXDDepZ083XPut65kB19JvG4/yE=;
	b=vOD0B5SGeSA7woUImKv3iHDaAHy8WiqSJmQdCBysVIFj27E2X/LziCW8UjqsY57kPTqO
	 946OjMB2CE+bVJtss75TDllNo/90xS1RI1ZQSG9am6MFR6yR+/vTrYs5w8azXEk1Z+TVK
	 Vm2SxdKQzQkcseReul3QDahv6qSChtpIq+ydkvBUNyKPzMZuUGN/s2VZVVeBZmMroL0zP
	 ezQ5wdD69ySQI1ZXYMcljjGDAdFt6eJGz25wTYDc4T3ECYNobDthGDC1lvcQGtS/i/fng
	 4Y+qsPxmO6qeeLgXSTcYvM1fSKNX/PlgwFqPgz0d4wxJVdehF7fqmQsXiHLB9DpsgIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qo6wNkpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D3F606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qo6wNkpN
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f717c964faso59317885ad.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798651610; cv=none;
        d=google.com; s=arc-20260327;
        b=Jhqv1jo4w5ToPq2zkt+LwKHGz0k8DBl3Mw0d9EQmxInlEkjCVVMkjJs4hkEBTvnBEI
         XAwHHlLS9SLVlwoDp0rRKI2UgsuyP5q+z5vGLAu/wvwePSdcDBwImSiyaCUFstdVNdeI
         ojg5pDI6RGuevwfxSjQpleuNnRmqDluQNzoY5qRmpxb2TEMWACIuW5oYz8LewDPL7lya
         yxsNxHLU2Cn4SBVagAmO4mwpjIQvWweX7mNjfeccEA4SjLpEOiKLLHI7GTQqXSImc38l
         310mDDVNCh20RhRN/r9JAyhlqvdD9oexh10sNahU+rVDwcud/UV+jh5vJ1UGMFSrClZB
         SnJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qtmDDgKEGIJjvjChNXDDepZ083XPut65kB19JvG4/yE=;
        fh=ZppJpFLXg1Ft9GVJWswOG+Ou72kUMGxBTJwnKNeTiMs=;
        b=k7GeGwHaoB/pxehy+02why7fRebP0wwHcoBptXB5rL/Y/20rnL2dzL3ju5Kx7ev1Uu
         we++mNnZkpfQn+eyupXOXRFThaHbVED7KzJk+C8JWim+nshQjDg8a14SH9qA0dVBtbmy
         sVm4WegmieqeB1tJ8UwCbA3Fe/i4cdAxut1Kbn2ksKfqFZ0TsFdVkwuM0PsDu5eBelFN
         BwCxBY0pzgZm3rvKi4p4fEq7ZbFWv2hkkL70G/lIsOnVK8orxDxyd/jWjA6FCZi7pgOG
         SKWLhkRnEPlugXK24KsoytZvEiYjJ2ULwpw99qkpaiv00vboq1Lp/pou935x+ad1riv3
         WRkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651610; x=1799256410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qtmDDgKEGIJjvjChNXDDepZ083XPut65kB19JvG4/yE=;
        b=Qo6wNkpNCBiiXQU5bnVuvHpknvq+evAlhT/Gmhdf7uI8ns9OjxI4t6kBpqNr4TFlpL
         v/M8JcH0y73rVEqyk02DpMFQISYK3SJm27DIuy821KAJZMrmevPiETdJWllfAZmdm+2K
         0a1XWuo8rk4mPFL3nVHBufU2+m7fQjk+faiI200Nt/qs4KbxsMtc6vsG+Py0hj1AZ7Im
         f0AIzk5oadirFRIuheVyaRM0yVgQCJqCHv9P5HA4fNl5zmyR2gtPDcEzU0lS9um0N9U0
         8aEaqMO3z1hjRR61q5wx85MLKnCY7/tmpQkid5SwEJJ4XiCD4LEVGoqZ3Sfhoa2bCXdB
         In4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651610; x=1799256410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtmDDgKEGIJjvjChNXDDepZ083XPut65kB19JvG4/yE=;
        b=p8vudwyPHV2DX8NG06u+sDF18mh60ZFB+CZrWLCd90BP2nyrpOTaVkC6cQ72SSdFxG
         iAIMB4dX0fyD9FQy9oyQZ//6X0cy7czCUThkeKM4HWlDoxRWHzgrX0Iz4nAxNLBA69rQ
         6NiGgUwYv5McFgPq5Yf8/BRK3bvKVya363hPiAcRCOOhmi+y9URu4ObVF4ntXY8WgH1B
         ke8xIn5TCUJwrshd6jhF13ADlXwZm2+UJoVDlnxMMITlSowGNNcYH9GsgiABD7eIM1i5
         3eW/qqixV59tzWX4MJ0rUYdIte7xg9BOWKlc4NlMEwthhFePtjONyZrnT/bFFM7gjmJX
         OQ9w==
X-Forwarded-Encrypted: i=1; AL+hErG8YpapJe1TRKkqD2sZH0ZDzFSzoTdRSNnVkzkjccN5lNGQAvaJ40SwM4jmazBYOskxeUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4cn3oHQRyO0RE8C9sQRivoAo9ZJzVxIfwU5Cw3RdquNg04kaw
	sOlzNYxNHc9a8gqSbzSVt1IRSXAMxDzitSNcDsGbe/qkvFJFff/jr4tmZ9lkSS9rDAX2MQrP7Ig
	EtTTQIxoTXAqcSljgxlUOxY9zkasC0Y4=
X-Gm-Gg: AZFdTZcGWRmhCCQxux0PRfM04KQevCe6yYUO4rcnV+Y1PjvvATwSz061FlMAwporQ/F
	5EMlL6eNm2sDvdkafrPBiIHGpFpWqWPja/CZSFcE6VITTP6bUWAGAL19xXJiIDdeQN+A5+DnZv1
	oXnmO0nnR5VMxy4fozShx3D0rSfFvsEu+j3LcIUt2c18z7oOnZu1dhySctQBvVINSru4v9EuzuP
	tCX8qr4BZ+e0lhOuiv8QyMxdQ6TpQTz7PMLEQHRkacVf41mPLGq2Brgk2oVde1bh4KqIc/CGcg8
	agr4UwAMNtvBY3tvCvynRymhZSvpHPX3qtf767lW3D4VEiqRHXJ0LMRKhAbHWjae5X6usavVthK
	BmkVu0l6dJTfUDBy6L2D0ZiCWOlN21ng6brANCVQtPgClOlmf7BGqH/oMFwbewJWx7lH84KZqWf
	idsYkdgCOWdhsL9xnCSZTrE/Rkpu9XM9hO19GL2BGivjVZRS+RhB5PulK59hEMyhBtTh8BlHWVz
	xCq9cXkJ2Q6PA==
X-Received: by 2002:a17:902:da8b:b0:2f5:65e5:76f6 with SMTP id
 d9443c01a7336-2f77236041dmr220129085ad.43.1798651609615; Wed, 30 Dec 2026
 09:26:49 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xmqqv74v7ntm.fsf@gitster.g> <CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
 <xmqqa4m60ysw.fsf@gitster.g> <CAHwyqnU_8EcCs7Ud_DFEhfDftq5osmz253SqURv07Mzx--4=Eg@mail.gmail.com>
 <xmqq1p7hz7n2.fsf@gitster.g> <ayPjsodTr1U1yBEJ@pks.im>
In-Reply-To: <ayPjsodTr1U1yBEJ@pks.im>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:26:38 -0500
X-Gm-Features: Aa3M54qw2lEZLqrSK_Pj80XV5W9eJQ0Ikt1Wb61QskTSHW1r50-kzQ71YAn02uU
Message-ID: <CALnO6CAzt-yFYbDeWesdiePB8=dd78f=eEgZR8vQf4BgdY2Q_w@mail.gmail.com>
Subject: Re: What's cooking in git.git (Dec 2026, #03)
To: Patrick Steinhardt <ps@pks.im>
Cc: Harald Nordgren <haraldnordgren@gmail.com>, Git <git@vger.kernel.org>, 
	Phillip Wood <phillip.wood@dunelm.org.uk>, Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:30=E2=80=AFAM Patrick Steinhardt <ps@pks.im> wrot=
e:
>
> On Wed, Dec 16, 2026 at 10:18:09PM +0900, Junio C Hamano wrote:
> > Harald Nordgren <haraldnordgren@gmail.com> writes:
> >
> > > To me it's a bit of a mystery why we are reviewing before it's decide=
d
> > > if the feature is worth having. Reasons I could think of why:
> >
> > Thanks.  That is a very good way to frame the problem.
> >
> > > - It's fun to review?
>
> With the onslaught of AI this is certainly not a reason anymore. It's
> becoming a huge energy drain and it's gotten extremely frustrating, up
> to a point where I just start to ignore anything that looks like AI
> generated to me. I don't even feel like pushing back on those topics
> anymore as I don't like having to be this negative all the time.

Right. I find myself disengaging when we're clearly heading towards
"v47 of 13 patches"=E2=80=A6 it just feels more productive to come back onc=
e
the dust settles.

> > > - Fear that it might later get merged in its current state?
> >
> > For me, it mostly used to be the last one, and still is to some degree.
> > Many topics on the list have much lower design quality than in the past=
,
> > yet look passable.
>
> Yeah, true. That's part of the problem: it often _looks_ reasonable on
> the surface, but when digging deeper it very often isn't.
>
> > Seeing so many patches numbs the reader's mind, and I fear overlooking
> > rare good ones or something obvious to others about why a patch is a
> > good idea.

Numbs indeed, hence disengagement.

> Agreed. The frustrating part here is also that I feel like I invest a
> ton of time into reviewing patch series from other folks, but I don't
> get the same kind of attention for my own patch series. So I'm having a
> hard time making progress myself, which is of course creating problems
> with my GitLab hat on.
>
> The problem here is essentially that we got a ton of new people writing
> stuff (well, "generating stuff" is probably the better way to put it),
> but the pool of reviewers has not grown at all. So the reviewing
> capacity that we had before is now spread even thinner, and as a result
> advancing individual patch series is becoming slower.
>
>   Side note: I know that it is not a problem of the Git project if we
>   have a hard time landing stuff, because GitLab is only a small part of
>   the community. But my reality is that I need to be able to make this
>   work, otherwise I'll have a hard time arguing why we should keep on
>   working on Git upstream.
>
>   At GitLab we can of course try to solve it by redistributing review
>   capacity internally so that we put an even higher priority towards
>   reviewing each other's series. But that's not how we tried to operate
>   historically, because we want to be a good citizen and help the larger
>   community.

Bear with me on this ill-formed nebulous idea, but: perhaps we could
consider some kind of pathway to help folks become reviewers? I'm
thinking partly of Gentoo's developer quiz, which is discussed as both
lengthy/intimidating but also an extremely useful way to learn the
important aspects of being a Gentoo developer.

For myself, my bandwidth is constrained by time (personal
volunteering) and subject-matter expertise. I typically stay away from
reviewing code parts of patches in areas I can't read well.
Unfortunately Patrick that includes most of your patches ;)

I'd like to invest more time in learning the code better, ideally via
reviews so we all benefit, but it's hard to know where to start---and
even harder to make sense of things on my own, sometimes.

Some ideas:
=E2=80=A2 mentorship: expensive (time), but really helps folks progress
=E2=80=A2 list of core things to know about Git to help reviewers: cheaper?
I'm not thinking of "style guide" so much as "you should know how
object walks work, how the index code works, how to get documentation
on the wire protocols, what exactly the various diff-* commands do,
etc." (of course, maybe that's just the list of stuff I don't really
know right now). Could be supplemented by tutorials on learning that
stuff, but a short list would be a decent starting point.
=E2=80=A2 show me how experienced reviewers learned Git: maybe a short sect=
ion
in Git Rev News 1/mo? learning from the experts is one of my preferred
modalities ;)

> The problem for me is also that I don't see (and don't want to see) my
> own opinion as authoritative. I've got a bunch of context in a handful
> of subsystems of Git because I spent a ton of time in them, and here I'm
> often quite confident in saying that something doesn't make sense. But
> for many other subsystems all I can do is ask questions to figure out
> what I'm missing, because I don't want to be too dismissive there when I
> don't have sufficient knowledge to properly evaluate an idea.

Yep. See above ("subject-matter expertise").

> It's tough. With the current volume of patches I have to pick my
> battles, so I'm trying to invest my time where I feel it makes the most
> sense. And when authors don't listen to feedback or churn through lots
> of iterations than I have to stop reviewing that series because it
> becomes just too time consuming -- so you can essentially DoS me, and I
> guess it's the same for many others.

Ditto---I don't want to name names, but I do wonder if some folks
accumulate a reputation of doing this and become ignored by others ':D

--=20
D. Ben Knoble
