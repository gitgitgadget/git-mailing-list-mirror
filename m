Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409238;
	b=NTtkjN5SZxFlbwJuzbh4cjcWuBVp0wYQxqN7boawUl52nongZfa21apD31LTirulJXB6
	 XKJHP8ew1u0DMevMqq2MXPehkr8/6U9jOjkGrngCO/ZlUTqVJZYtwVdaWaqhGjwNNIaXM
	 qouzyuSNGaZMqFW/zvG5y0/3p4Kn5VZv2irnpeUtTyFh5uLuMFgrisX7Gt7OvasDKPIlp
	 w14UsDA/EIJtCz41wdcCuxddV853Vmltpz4lorSSDrGGgJgFxVcIQzhwEDIIwj/oa12GV
	 lcDiGJpvu08jR5xnDFn6NkAcomqvC2RdAL55vpD7whhW8TXx/xRZdedwj/OwsFFKGRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Joa6uqCYesCk8xDateZ2YOCXYbzf+lEtGg4/jj1udi4=;
	b=dE/8fycSK3+0gBp1+HB225y5hUxWpBvBq1cnQQ5mr7f+R0u27F3Ba/CD0/pHbu+eClDd
	 1zCj/BWb78lAgULMzv5W1n4QCpWudJzDuFX6pRmuiUVzfOF96P/JmUothEwhhzqS4LiZK
	 ui0G4RAJupXxASqv31QMUTMN3CMoB1zoV4E04wu6BcjuU5/7PO0M/jcU1sACoYrLxfF72
	 z1x67xXS2aJ8HaXnzVc26NA+LtNrEnc/6nX7cpytTiM50D+V3tyGzGBdTUyl65t3XSp2L
	 tNAUlvxVh2rwt+pyfXeHGFEs8C9KhNBFZBWZq24xVsUvtcb2LmdSOvL0+T71yHTCVJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTcrAzQU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D696606A31F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D696606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTcrAzQU
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1598285c88.0
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 00:20:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409237; cv=none;
        d=google.com; s=arc-20260327;
        b=XUiKuJ/kC0xWLFSSDvRSO5rrxBvbkDPwYlF1XtQFHSCeXPAfiN/GRLWYdWTrpqLf3B
         jL72nN2//Ybr96csIpOhjcOsGfKF5W7/dxWccE2if6LVDwaxPgZ4E8YdVkJCI4uodLn6
         QkLFoVLxnMWckJSVn0/yyRO2UobwB5QcPiWd//H62JgvELygra9rQ3Lk3SoCuZ2F7A2k
         nmsZn8stDW3lk/ke34B6CVdWBlcAP7g76FYLfYtRHwsOZ/GKCRuIvAUW0OHfm+Uowjd1
         eMeX5haB2GHgFhr6AiklfpqD0kJXrPQIa7p4KK9VJw7zvwmNOP5x5P/ak4f42mzgeYTU
         h0Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Joa6uqCYesCk8xDateZ2YOCXYbzf+lEtGg4/jj1udi4=;
        fh=knvAd/zmT8UvpRYiOErMVdIFiCceR9khTwadte1I0qI=;
        b=AF+i12qKZ7/a7rcD7lIkw2bk67fHTb+Wu14aauGWcx1RFCSRENnORnzr6Ell2Qt2KQ
         8u+0tQqoL3JD7/w3boi5X/iZJbYH/4Kf0FL0S4D7mBLZC+/NlcYBGvyOb9qkg/mfHFU/
         hsrZ90yGeeirDIRip+95Tl7j5yma7IUkskNIlmv1q5I1BDIyg+NmjxDkhBKSLFxCzHUL
         5ItNKQyjuSDfFyR3XZTUWobw50yQVAfJFtDoIMA59pkaHq2LRiW4XO05X/x6JxlEZ7AY
         MB4t6LLNjI34a5wZUE0Bv17wcQUEXkDzqfJb2tpBa+BHOlkD9z9kTPVv0ygCXHH6BvTO
         87jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797409237; x=1798014037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Joa6uqCYesCk8xDateZ2YOCXYbzf+lEtGg4/jj1udi4=;
        b=FTcrAzQUWwueemaoNzQObNDl1EOP14E4IwCU5aV3uld3Vg/p2zxCckLQ0z9Fa32Dxc
         3B7/U9vLVAr69ysyyqwP4Qxn4cNn++v8LUzRKD5+XGnyUeK2D2i1fXFoiDa06NSwhDtd
         NgSmo0jHffEIXqk8ZEvWaWdprwA2N0y9Wt4WQADIGICbiq3UYEuPebd6qY2ahpb8tEv3
         beFp/0i1++8gb2gnf46uG9MRJIIyspq+CNy8+stsBrTQX5R34N4a8SmWIlVU1MTop6Yv
         tnKlipB4pfmixN6umLvX0xopBCmFEDKaWVxpb3W0exwnBaTt5klZZ4iNr1gpXQD709Ng
         fKOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409237; x=1798014037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Joa6uqCYesCk8xDateZ2YOCXYbzf+lEtGg4/jj1udi4=;
        b=BUlGNFZF1QTcRMC5XdKaFatQ5VgN5GilMUIcLL0CT4CYIIZaiHv7ukjPrgQiEBPfQu
         O95olh9KFM42XXK2dI9z3/n2RNR+oc9HyK/eUwCcRmVaqqGOEgTRDI5hQETl9l6O/X16
         9H38jQHKEsJsmqRubtIeY151jN25D+AMMsx48WuZp2yyCvEtp3T+VZ5zGdEYDrYPj5jx
         xEqVN0G9BNjzQCOLYvHO0B2p+BuerLPm+XQCBCWrcC5EXlBITTCuqdUfGSkESxHzdqgX
         T6OwmJ6CQq8KAioICx6cCpeOAquMM6OhIAVdQQArhogGWPsWpaSC0G5a8HxloI0UHEH/
         O7fw==
X-Gm-Message-State: AB4q+uEAEZbYs6CJavqt0PSc9bpxGKnAsCk/5/eCeg6VFK0JNde1AStp
	nnVBgTaoyi6K7uZaQvZznw4/GLsX8tSjCLSBNOYIRhPteTYfGO1RYwUYpytfeCf7ScOPe669aKv
	U3s/e3T1Deq79eM5zhCBVePQg1H870Ig=
X-Gm-Gg: AZFdTZesopGe5EmU056yvobw9qGctlptMGQknlju1DnxEcMJF+ZZ/kmQ4DCakO6Dnh+
	rb9Vi2lSDM+L6YuLiyDRfcVtSUgkVdIjBBxCWH6x0g0HO8yXMoVSksgroFYTdVnpEPPibBrKSNw
	WNx8o0YzMlV1TubwMY261NygFqWO2nfc6uDGAM7k6Q+9MK7ZHYlk93Cw8POxKc+Ly9Ruxrqo1wX
	B9tGwMlCsCU9TjkRjHmat0rZrh3TElA/I//bKt2T43i+Hj/oys5cf0Fjf8tfaDkpeeVXCpkFmT1
	pCBVxHRjzJkugx0Zfse2zm5KBkVgRaPYsnSuO4zZ2vk/B6PI0lZEKH5DtCQjR/uXV4N2w0wk8h4
	Zt694ZTT/WAbVEsMISEuf5A3pOg0pxuF3DD2676jT1RI3YZ2DskpQ5688uWk0Xsmoi/7wfeY04k
	0O/kQkpxg24iHDIhlwwKugPmGIlUOoPaP/1jEnfEAmM1aR2DtKKN7qjiW126w/8t4KHNoTCxjxk
	biS68b17gxr0OzFbuLBdMTnyk9dGg7mxd9z6KT7RXx15g==
X-Received: by 2002:a05:701a:6981:20b0:1b3:8814:8383 with SMTP id
 a92af1059eb24-1b857c08696mr2011543c88.9.1797409236935; Wed, 16 Dec 2026
 00:20:36 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGWgyh8cywUwqhDfCXhrD-R63vKxVgpJm-PmXQXT59wqSVHR8w@mail.gmail.com>
In-Reply-To: <CAGWgyh8cywUwqhDfCXhrD-R63vKxVgpJm-PmXQXT59wqSVHR8w@mail.gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Wed, 16 Dec 2026 09:20:25 +0100
X-Gm-Features: Aa3M54q6Wn6HCs367sNzkEJXAEoG2PvIBQLk2dzmMvYwv6tJCXVGp8BVJIfLE9I
Message-ID: <CAP8UFD1u7BfcFPrj7s9kkYBy4N+iggRPprmL5_q5oy7HHYOK6w@mail.gmail.com>
Subject: Re: [RFC] repack: design choices for skipping index-referenced blobs
 in --drop-filtered
To: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>
Cc: git@vger.kernel.org, Siddharth Asthana <siddharthasthana31@gmail.com>, 
	Samuel Bronson <naesten@gmail.com>, kongfankaikai <kongfankaikai@foxmail.com>, 
	Patrick Steinhardt <ps@pks.im>, Ravi Mistry <rmistry@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Siddharth and all,

On Sun, Dec 6, 2026 at 9:56=E2=80=AFAM Siddharth Shrimali
<r.siddharth.shrimali@gmail.com> wrote:
>
> Hello everyone,
>
> this is a follow up on the earlier discussions around `git repack
> --drop-filtered`
> aborting when a drop candidate is referenced by the current index:
>
>     fatal: cannot drop '<path>' (<oid>): it is referenced by the current =
index

Sorry for the late reply and thanks for following up on this.

> Samuel [1] and kongfankaikai [2] both ran into this. the die() happens
> only after the whole promisor blob enumeration has finished.

First I think it's great that people are trying this, even if they
have issues with it.

> A dropped blob referenced by the index would just be lazily fetched
> back by the next command that needs it, so I think the right behaviour
> is to keep those blobs and drop the rest.
>
> Before I work on a patch, I would like to discuss about a few details:
>
> 1. What should --dry-run report?
>    a. leave the index-referenced blobs out, so --dry-run
>        prints exactly what a real run would delete
>    b. keep them in the output in some form (for example on stderr),
>        so the user can see which candidates were skipped. this is
>        what i suggested in [3]
>
> 2. How should the skipped blobs be reported?
>    one warning per blob is the most informative, but with
>    --filter=3Dblob:limit=3D0 that means one line for every tracked file.
>    A single summary line avoids flooding stderr, though it omits
>    the individual file paths.
>
> Samuel also mentioned abount adding progress output to the
> enumeration step. I think this is a separate topic, but I would like to
> hear on this as well.

It looks like Ravi Mistry has started working on all this in
rm/repack-drop-filtered series:

https://lore.kernel.org/git/pull.2352.v2.git.1797014251.gitgitgadget@gmail.=
com/

You might especially want to take a look at "[PATCH v2 5/7] repack:
preserve HEAD and worktree blobs with --drop-filtered":

https://lore.kernel.org/git/a260b34bfe4b1c8b1a66fe725d5abceaaa96a92c.179701=
4251.git.gitgitgadget@gmail.com/

So I don't think it's worth working on a separate patch for this.
Instead it would be very helpful if you could review Ravi's series,
especially patch 5/7, as you know this code well.

Thanks!
