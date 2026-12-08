Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720084;
	b=HQeoBdkQ/kojgMuy0JfSA4TB6pIcyq0rpfXKKKDTVWiF1A8YB7TTCAxqM+bhPoLVtYfJ
	 ucZRNqgjAAZtKjUH7ddWR3Sy+SpuI8K2vQTXGfIOGCyjVld9hsOY4dz8LgTbB8u+0MHBE
	 b7F0pZfhMqya+CrN4iw7ZsfTbpANIUIO4Uau81uSZ2YIDSqVHCFfC8xUAbkI0KaHIZkOL
	 aIxzoSotdIfedsE7M3on3HGT5KP055h8pCGzg7PnfNsS13u0CD8pOTF3+1xenStqVk40J
	 /vSDXfVZ0z3Hm9GqLxlqINWqj5uNTZXrTkfAnlPGtDJDPolDCdEPBMTOStNjWRd1QVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IogC74u+83Wwc6Y54qISI1PsRik4L2ZCus1b1U+EnNU=;
	b=SF8oxrs+5zCA6fkL7CwZe2zajCnfUeqKKjAo+94Kh1MYkOMxVqQ90mOF/wNbEH+doGMS
	 P9G32H1olRihMtCsOF67+swIZ0aSBGrg0p200ya8tRP4QxNU/KoYepqnnJJXOl9GbrA5j
	 XnLpgZccxIo/Gphg57yX8hEkukCOXGtnlX00/Ghmg5n+vf9urDUQltvIvc3X+lHKo1ATF
	 +XLllQtYm5qVug29ohdXiY8727BC3uurTQpDVUIcSODNCop5D9zMMafy7I/cBMbHDLN+C
	 3KpMmZifqsYYSFBSa5vh+kkJqD/Zn+K5HRnVXBkwF4Jt3NEINK/UzoELFPya/Lqhnyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=spotify.com;
	spf=pass smtp.mailfrom=spotify.com;
	dkim=pass header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=O6au4jzL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00057606A33C
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 08:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00057606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=spotify.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=spotify.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=O6au4jzL
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-677bc4704cbso4375970d50.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 00:54:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720083; cv=none;
        d=google.com; s=arc-20260327;
        b=XWBG4xWm6HwEhqX85Eo9II/W9ZI8KTuI5Weycb29Npn9jXKH7UdIKZ27kwKnOTab3P
         rSVD3+e/O2oY2XkFVttIDmJXJIcTA0vc3faSaVEU6ChAmLbojNvfePH2Dxsc3IFa6Lyi
         YacVe4bvxAkeLKTSIqTL4PVGmr85KEMf1vs9cYVGTggemlf/PaSFKtSwI+kqXi0yQWm7
         3EU9a78BwEbUR1pGNcvrTdk0506VeUQOCKmCsDHI4otQnlCS6MBX5VHA7Mi5A7VSG3pr
         ReNczXP72aNbastqYw2rcDY2jYjLVWWdjsPJ6sGLzbq2VBqHkBfQ0jCrbSBaH/Qosmk+
         u2Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IogC74u+83Wwc6Y54qISI1PsRik4L2ZCus1b1U+EnNU=;
        fh=BrstIafJdyycL0p9oQuSYDuGbQoBt6tLAH3iBuMbwW0=;
        b=DfZrLdwg6xLw2il7dw5dXnsqPhjKGJmsp+yA6K4Cukvn82p8+Z0sBthK7TrerAJNGo
         fnmmbTfkIdhh3/K45I7MHwKefeFiSQm/48nD3iKXAX3NOADBe1iL7ehChotY8Z2WQUZf
         iyatco1lOUL8mi/rxsvbO5LOHZni50U4hJIUg2d0bkjPFgr4pRFMJ6SiVx86v+ROVI3T
         WRsU8Gtq0X4ppJzMXuWFSBdu2VxLIjGuG7icdxoFFfwJiN8C2E9DMlM6dNKv9StGlpCU
         toQNPtnp1gr/ZuPf1JKOrmgzXS6TOfR9GOkUB0N8ZDCIMLFAjATELQgbovZwM9AP5IhP
         2Vjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=spotify.com; s=google; t=1796720083; x=1797324883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IogC74u+83Wwc6Y54qISI1PsRik4L2ZCus1b1U+EnNU=;
        b=O6au4jzLzpKVYdUg97rEHveS6gk7RDOCKMpFIVkwOZTVhhP5SWuJ6PD6Bl2EXOdHue
         a1enlLAzmppZF2TfbDxp4IvbFgHoPVQJoMt38gGbkpcp7hBcI0QcZP3MDk1pPr1dUYgH
         mZRTr0SAeSKvMLc9D7pUfWo6EnlbKKBXHo4Fg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720083; x=1797324883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IogC74u+83Wwc6Y54qISI1PsRik4L2ZCus1b1U+EnNU=;
        b=pDaMNvag+40CnJglxBBWoP8D5VFzKT2LtufExg9CFYxw19UouiHoade+8W+Yj6IW+v
         iu0rj8z9yz7iy2iKcIrjE+yarY8hV1BOi2J1eAmxcByekTs57zXxUhqh2HUyfJBSsocw
         g0I4Wg5H4SGqziiGqmhg1+8sH/gjYQ9Ygn1TL11o1Wq045QyT98tM7/oTsbySh50+alV
         bj/NOXyq37gCSFrf6QL7zCFNloqJ3ORcfjdcWXfvRnzTfx9KHTtWYeEy6srcLrgNd8OS
         ai3aeLhcCS/SwsdtceVDf1PhxC5XO7MazhNxP1a14cBWATshmKhiV5urrWqRApErvmRD
         NqbQ==
X-Gm-Message-State: AB4q+uGpheUW87kU0ihqTTEkWjAGxYNEdd7iFMUIA9DYx7hDXFG74n6X
	nR5Lh/rkgRqCgzOTN/N0xxwMrBuNyyXDpH3EcTJyfkHi3HX812PvbDFHRVY3QrGIhYRbFCOlUte
	KS113ehOXaGrAEs2YT1L/9/1popxxlUrPjL6mQE6gJBW/oiGmJjbJMwsOEA==
X-Gm-Gg: AZFdTZe5UOwFKuoPO8VeMp2LFXKqbeQRXcXw7HoSAmxTjFcbG8RkGVeOAl0SA75ob0i
	SXoAQq+fORbt5mVucpTqM79ApipRen1jsWHF1IIQdexciW0GNCfHz5glHm88wxGm+1H1a1XjOyK
	9pHt1anINjNNoUQX1QwQUV0CC0ooYR141p2UWxSeVO93xAzt6c+XaRBRNN7wREDizosi+fCBd92
	P882I+gJp0FpP88/kxTY9ow9c+m5UNqcd9JjYekbDykaIbTpLuK9yEu6fPdFMATpoETlA8Chefd
	6BxEy0lzzrWDD1CPE19eHaZnw4xx2KqD1n3cKopZxgdQTyYDdILL7U/HCwXjvZ1ckQqKHHJbcwq
	R5J5BkL1gEG0p8B35Lc0D01u9HpCbXk6wA6z83Q==
X-Received: by 2002:a05:690e:c89:b0:67d:a750:ef7b with SMTP id
 956f58d0204a3-67f72479d50mr4691691d50.132.1796720082964; Tue, 08 Dec 2026
 00:54:42 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261031065525.19883-2-torvalds@kernel.org> <auiGP4XhObUzC9vD@pks.im>
 <CAHk-=wijLfduoJyOM+AW6FS6c02cuEFRAuQWLE+uf7SGhj8jXA@mail.gmail.com>
 <aumKXUS7_x0i7ZU1@pks.im> <xmqq5wyd4epv.fsf@gitster.g> <xmqqo6awzgk2.fsf@gitster.g>
In-Reply-To: <xmqqo6awzgk2.fsf@gitster.g>
From: Kristofer Karlsson <krka@spotify.com>
Date: Tue, 8 Dec 2026 09:54:29 +0100
X-Gm-Features: Aa3M54oFAsD3jFULKwABCLp8Ud0CzkG_5UeNGHoksGzyq6pQ8CLMtgDUo_i_iuE
Message-ID: <CAL71e4MwD+OgY156_3NvO8rSeR-_PyXTfKRSj2KR-3BteBXCOg@mail.gmail.com>
Subject: Re: [PATCH] describe: count the distance correctly when commit dates
 are skewed
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
	Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 02:50, Junio C Hamano <gitster@pobox.com> wrote:
>
> The test failure was holding the topic from moving forward, and in the
> thread follows the message I am responding to unfortunately petered out
> without producing any applyable patch, after we discussed possible way
> out and forward.

Hm, I wonder if that's a ball I dropped, since I suggested an idea
for fixing up the original patch.  I think I initially waited for a
reroll or reply from Linus, but then I lost track of the topic.

> +                       env_override="-c core.commitGraph=false"

I think this is a bug -- we can't have a git option here...

>   test_expect_${outcome} "describe $describe_opts" '
> + $env_override \
>   git ${indir:+ -C "$indir"} describe $describe_opts >raw &&

... because then this expands to "-c core.commitGraph=false git",
which fails with "-c: not found", so describe is never actually
run.

Moving the option after "git" is not enough either: with
GIT_TEST_COMMIT_GRAPH set, prepare_commit_graph() uses the
commit-graph regardless of core.commitGraph, so the CI job would
see "known breakage vanished" again.  Locally it works with both,
"env GIT_TEST_COMMIT_GRAPH=0" in front and the -c after "git".

That this went unnoticed also shows that test_expect_failure can
hide unintended breakages: a describe that cannot run at all looks
the same as one that gives the wrong answer.  I am experimenting
with some type of way to improve that, will send as a separate
topic if I get anywhere.

Thanks,
Kristofer
