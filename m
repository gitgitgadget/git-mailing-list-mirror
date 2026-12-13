Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166170;
	b=GyMJyry19NZYgSSjRJi1l7lMH7X3/RXrcH7qt6ZrmixqCjUXoQtVQGANUWjWbcSAX3lr
	 PM3VRzTF3fTQUzsJd65SGd2qaFq92w4mjftwl2TFrCD/DFXuJyKzK6yyG9TN8fN5G7CD3
	 MdGc/EfwZgYb6U9QCvsvJXfTD/T7dSYClc1XvsxiPpX3CZxzOpdeIYJGCdu6bJrGUqnr/
	 L5f7Gft7uF4ohg/H+asFCb6JI1T1H4HlUu/RlR2tB9nUVeV/DVyV2/494b0FGFMQ8/MWE
	 gwDWjpv/zfHHYOJtPKhbHcgjFywYT6INj1fmWmrXAEZiqQom10zGON3ZPQNNi4Ue49Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=7/bEZBe+PoG96Vh7CKWyP6uBcyFXv3TRCVEfp41I9Bo=;
	b=SAFkC60D513WdAvntiCUQYd3FQ3fP2bYjq6GWnFZx1NXsUYW6hKPy3UjmHA9ka1Prjzp
	 Nqcoup1uU1k7dAMKzPGK6RZlaNO4qVC1rNsvauY01rjvt7jxswnpQNfF0cgmFlebfMjkG
	 9UElOMfO0FgzCK1v6frwTR7VWBAUXuh3eJ2+/AK4nObn8B1VWrvbVkWxqXJXYv6b+T7Pn
	 BAggn35sGCwB/iwXLCTtkWZ8I2JmTAzHRCTTnJILfXvfpDVejJc16MmQitXxwg6DqZhKn
	 vuOIzgwYuaSifOy6Vbpj1R9PlDpl8otZUlY6k/IW4nCqis5xrIJFJToNTfOQ8jCvFPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SipzTGoq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2C2606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 12:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SipzTGoq
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b76a7ecf59so12520207b3.2
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 04:49:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166169; cv=none;
        d=google.com; s=arc-20260327;
        b=mcGbzrCSDaMxlxeAiy2z2OQZ1PMG2aChkPmvjaFvhE957OKvOQif3dSFKl91REISFl
         DXImo2yDA1QsIhs7Rlaju6KM2/k3TE753EzFS7C0ot5c7b/0mQSO1nuKymjGqoHy6U96
         AB/vQfQO3crspIvs5u6Xb8b+8Uh+lqrNfGR/B2tIfAss6UO3eLd1QkUpFOcxBe7VLsvV
         Z0dje+CaXQbdwNzCQcqLunRuMY0YlOmF17RVcj+1ZyItlcnD/hcUaWv/EeFM6DrUWtjV
         Y9hhY+Di/BNn9wRHV60WpCl+NZbbRqG35Y5XJDOVZxmJiNzxEsBb0Cf6M53CjGUXb4RY
         XX9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7/bEZBe+PoG96Vh7CKWyP6uBcyFXv3TRCVEfp41I9Bo=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=RCPR9pJIfp6RoQUONFJhLwD+lvRVWzlYKRj0oaE0zdUg/bzYAgdN03y3CX1MBbUZc6
         Yp/dn6Mwg2RJ411Q063eDejpUxPMtEigAH1Wz7JSOjxznHk3Lw2U52pzfFy7tHAYs9Bo
         ux/SkWp1mfc1XQfzI9FaJjasFwUxqdKQC+wT0tU/ujrxFuW1lAF/J8pB+6i9p0mmlVAv
         cTTk7qn7Ns3gSMv5tgXqfOcaLThM94SLdF+oRw0Iz5+0Ad5OqGoBHfxobX1TQWTPr901
         vmg3swZa0pSvGt+6vO5NJVR6NEBeW+xJRf9Kd7hMA1FwvDak5r+D7pE24QzWE1Tv3q1D
         33rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166169; x=1797770969; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7/bEZBe+PoG96Vh7CKWyP6uBcyFXv3TRCVEfp41I9Bo=;
        b=SipzTGoq+V9yokq534klrT5UMXKAhKk0BS8yOOb6BVqRTASKu1tWbi3GC7cQkmkqW3
         TlVbeeJjdWiBIybARPpTQYRZZTYlsSReYuHUisC/U+LgEd5MwXci7cjzBE++M1mhME3q
         zsB8wOVHY63OQJ50SI3YTOuMF7Um7cir3QVMmHp87Djy7URzWdGT5Ih7Br2rI0lWkHAG
         ulV/Kbh98HwuMVLdV1f4Jr1mVhRFwPvV0Yhn8Cd0YN6g72YRnZcm7YAfXkud6D3Afr0M
         qMhxjGq7pN1VHA/tr/sj++1+CbQeF1G/BBdzMxbrGREg9sZHnbtccWamR7QZ3YEgozQP
         +3zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166169; x=1797770969;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/bEZBe+PoG96Vh7CKWyP6uBcyFXv3TRCVEfp41I9Bo=;
        b=MhSZ6CD4okm6FXRPnQVteMM0La/BGHO4JuGSraVA+cDTPmEwmngqfVaOHorbXD/nOa
         nWFdPZur2APPWGt0fVX09mRjwgomADV4rnS2Lnrchz9raBABBubTktSk8U65PzvaIfkd
         BS6FAy8wWzKjXb43wpmYX/bgZ4jaAlOgplmNalFZ3YWEaVM+6rFg4PAOohfWspmCkiZ6
         thKWkd/njBZvuJM9kdklcwM7mOdLHNzRUgpnROp9t0pWMZ4v4p+rZXVvWgq3HkWv7Ukd
         cxlKwnIVuQ9+Fj9iBXgB7tpT2G/KSmIt084uk/jmY/PEsSoGlqAHScrtWG4UmdUknqRq
         dPBw==
X-Gm-Message-State: AB4q+uFb3Bx9XrJ5FraEY/fMrqLdtJOdcnSVZ9WTGWRkISk23AT/XZK2
	37YPUeqv7E3dnyAseruUhHc+0CvqeICc0DT5v2Y9uZnmz1oRwgAn3DidgJIkvgGy9djufx+rAlF
	Zqa5XZYFXUyRh3X+vUss1C2iALtslEalXt/EtSfY=
X-Gm-Gg: AZFdTZfIbqQSnCIgrStDpC5viihJjWj3UKQQ/xstopasMRW5WPRZe0PpTBdAeijEGaD
	VZGCJq1rN84uk3OcT4WQ87BS0Kq6Avji4BfvFgayKmp67ZnDlOx7K9zTej1SB8W5QE2DWLhw48y
	dVHBb9QUWWOckJmzn3sEHdCCRH4mnotVhoUDp0nWH71VdrKktLkPslI03Jl0xKTE90VQkmTe8/b
	u63f/ZYikFGsV1dEEzlGONSzAKsQV5ZmYcS0jAaFmhn8JlRIvpelTflOetYMZvx/7L6GsWZmGnt
	atOHL+GKCHbkY/RozHWmjWpid6YchgUnP0rXgLh3/nxmGw1pRp8+ZJp+ykAYrwyHLCWbTAtZvFY
	nBM7REyJYmeN8K+h1zh89E49s6SId+bgKjH9VdPtO2HLgbV9zLeQgZJvIoks=
X-Received: by 2002:a05:690c:e:b0:873:17c9:b054 with SMTP id
 00721157ae682-8b777501dcbmr10691417b3.21.1797166168902; Sun, 13 Dec 2026
 04:49:28 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rezanur Rahman Tomal <tomal5085@gmail.com>
Date: Sun, 13 Dec 2026 18:49:18 +0600
X-Gm-Features: Aa3M54ov3ezQ4leCT20_THjyq6HS5FdJ1X5uvHlgbVU_Sf31XeePcYgDwtWiCZ4
Message-ID: <CAJViUnFZV9k+ug7t9SjUU5hOZwKJHVYMq9h8PAj0oG5+HbaqpA@mail.gmail.com>
Subject: Question about reflogs for dangling symbolic-reference updates
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

While studying Git's reference transaction implementation I noticed
TODO comments in both refs/files-backend.c and refs/reftable-backend.c
concerning reflogs for dangling symbolic-reference updates.

The comments mention that Git currently skips creating reflogs for
these updates and suggest that it would be nice to record them as
zero-OID updates instead.

I traced these TODOs to commit
644daf7785d6f2fa74330fc246d2bd4d3f8bbab2 ("refs: add support for
transactional symref updates"). Its commit message notes that not
recording a new reflog entry for dangling symref updates was unchanged
by that commit.

I also looked at the existing tests. For example t/t1410-reflog.sh
contains the test "reflog for symref with unborn target can be
listed". It exercises the transactional symbolic-reference update path
but does not explicitly check whether a new reflog entry is created
for the dangling target.

I wanted to ask whether recording a reflog entry with a zero new OID
for such updates would be a desirable improvement, or whether there
are semantic or compatibility reasons for the current behavior.

If this enhancement is worth pursuing, are there particular semantics
or test cases that should be considered?

I am not reporting a behavioral bug. I am trying to understand whether
this would be a worthwhile improvement before preparing a patch.

Thank you for your time.

Best regards,
Tomal
