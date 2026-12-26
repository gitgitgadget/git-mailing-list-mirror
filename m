Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297200;
	b=BYF3FfBBiwK1Gmkk79QFbaWZ28WfRBMify5GszX/HjJDAFhg8y+e+bmJ0HkHNj0LNuYx
	 LlYgJRxYaPtyEqN5xUGhZCt7H0DIhl2aZC2kY/W5lImzzk+VpUU44qtJZYLm3UGzCWZsX
	 EdShPRCRYW02KVxc+D1HB2SaTJkbRH1ILNfk1J6HYFFCo3cGmAlVN4mT49IjDXWuHDPVo
	 KTQzkj9jWq9WAdKsp4fyrUmiMiX6ae5v16NGF3f2HRFkLQxYSLMM6YAppqAxyswSkQuPK
	 q7WwtCBvqv/Mr6jY3imJp3SN8G3y6Plsc4AUUTFGSYthUowJqrK1z4yvHV4bTeh7qYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=K+FztTQqgXszVIYLtRhtJ9H0BOdO/g/CvuVGZqFqP8o=;
	b=sPLQS7BSTyJh4nznttKsApkcxrUTzVzQFOXK+1TcahqZwp4H9fmWKC4d+47z2T1J40wI
	 ejgfmc2cVySM9/14T2SBHJNMLUXfkJhn+LkVFyP2OBF4w1USrjMXCr7eA9hmnfpl4Oaqp
	 uqMH+XAW0LLEbDt84rkKhtg3HJ5q1W9f6tWGCvYvGmTaaUKvxpEiza9/WhD9jQIC+LZLh
	 56eRxMQ5SEX7FHNjV7Du9hsZzxNtVB2GxhZw3N5XZ0VP1aBkXqheQcU9DX+3XRDlTjaRj
	 tgwd4UJaJVH54MF2sYxS0xFM8rY4f8+holTGjrvqbG3vwAFYBB2bhOzMgYRzxzSdAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4RBl7PW;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F56E606A327
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 15:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F56E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4RBl7PW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so27458055e9.3
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 07:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798297198; x=1798901998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K+FztTQqgXszVIYLtRhtJ9H0BOdO/g/CvuVGZqFqP8o=;
        b=C4RBl7PWtitsevaoulMaLadM3uVNc4HbGMRbWFb+bFV08V0DjxjGRnZFh0b0XTyIiz
         EEbimjuw+Rl+DIPYdhERu4nvQ34sgWdh2U/RM1HVrrBa3RFXO+nrwLoqFHR+1HJmwzbN
         Q7dxHETBDVcJjcHaKvcLgmQ5LXDAk5wjI7IGrG1Z0q4bKMndj839aU7USs/I+7v0FRAC
         9tu461Ul/x+dv9oMHaC15BJe8gmBSw0wkQq5JoH4ZiHYwfWq5tX7mUr0Jjo/QzMDJHde
         7vO14+CEfAyn3Qgts9ZTFPcTTSFuqLJADkEIzHw0La3NaX4U06XQFJQIWYKA485Xis0M
         m2Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297198; x=1798901998;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+FztTQqgXszVIYLtRhtJ9H0BOdO/g/CvuVGZqFqP8o=;
        b=U3wGEfEU/RGt5rPihs7YfpUPoHOItDgmVcOd2Br/qo3Tq0esB8JKJotma5+3UurokY
         0ICDPyvlHL5e045GA83fVBvKVzNu1EqJIMfbciU+9TjyQMm9pylEjODIv9/GJRgEVE3d
         3k/6kZqgM9ZbXApYi1LfI/NHvcYTdtzV6c7XZI8iZx+zXXM+r9hpgzEqFq6t43q+dX09
         B3N2L9MFtEoLk0mEsYw2WdPsqEjqQwKo7NG6JB2+e/RMC3itf2G6PnmHlQtGsmeZlrl5
         jvBdLHoHBKmQO4NS+NuutzssVOSHRlQLEKaxEyVLIKmht9HWFYoB5mECMEKKnSVOMGBa
         reLQ==
X-Gm-Message-State: AB4q+uHc4IwKhajS+99s3eoKSsH1GlI1R58JjIIIUW2lUahWaKGFNR8u
	DN9HVBSTwE1fz5jE0rstoVvs8hXTipMsnNDjLUlh+dK0tV/+F/TDtcAn
X-Gm-Gg: AZFdTZezIBjecWhUjNykevIZiVPdCtJ5t+jb6bs6TlxBX8xpl+ommll0ce65ZKUK1oh
	fU7m5lIYyhxvCWw7xu66UztrZq1bNPVn6Wd+lz2x1bETlM0pLvR5t2hgU+mE5vhxFTVmrdK1hDY
	7v+nSne5n8VsibNyTT2CkBX8x7V/S0uGDp/D1AqMxlHLL3jS/S3x/s616KCaXaql5vObYl/rNd6
	s9t7+7rOKcRWFiDZUvaCpOs23iIeXwKQQbM+B7sG7shWHn9VSnYSsLxF+NDY29H3K+ySm095xht
	K3jYNGBIiMPCWxnPIvyROwNMNfW/abDptN8K9Ahdv06ZxYlcJA176PNdMKbMzDUUt5lHGqkeLeC
	/BxQb1/m2f0R0KL1cgUsWSU+vTuErfGp52NrHW4F3dQwBHJG393rQyySLgbiMe/VLekurxPxFdV
	/Y7Q5ssxNbpFWvWk4n8w6qCdtSv5UoB7rb6BCFh2tHtelIQL040OihtlglR6/++1N4wfisnvbX/
	KviIh4lGVEzMgNq5OhxWSQqJkV8p35Mufi1h23At0OaJABsdEChEFumfKYy/5lO4O3fPVaAN0j0
	2/uU7iF6ufgMOqJ9nlSEq3S2qTaj/F7kFEBGbAz6C1Bq54s1lVd0L0r0Wgwq6WN6Pa/lISKu0V1
	Bb0aFI/phOQeqA8Ez5g==
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr222418995e9.32.1798297198594;
        Sat, 26 Dec 2026 06:59:58 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm40874098f8f.6.2026.12.26.06.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:59:57 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Alex Riesen <raa.lkml@gmail.com>,
	Brad Smith <brad@comstyle.com>,
	=?utf-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41j?= Duy <pclouds@gmail.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Chigot <clement.chigot@atos.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v2 4/4] meson: enable BSD directory and fileno() workarounds
Date: Sat, 26 Dec 2026 15:59:53 +0100
Message-ID: <20261226145953.28387-2-gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ax-xTAtYsRZB6vtg@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com> <cover.1796971361.git.gitter.spiros@gmail.com> <2d1027e96fa3462ae7d066eb916e5cec137f7c47.1796971361.git.gitter.spiros@gmail.com> <ax-xTAtYsRZB6vtg@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:05:16AM +0100, Patrick Steinhardt wrote:
> It would be great to de-slop-ify this commit message, it's very
> obviously AI generated without much human attention put to it. I've
> already called this out elsewhere on your messages, so it would be great
> if you could pay more attention to this going forward.

All right, I take note. In the next version I will write shorter and
more concise commit messages.

> It is very unlikely that there are any AIX users reading this, and I
> would expect authors of patches to do their due diligence on testing
> this. When it's hard to test like in this case, I would expect the
> author to explain why they think that the proposed change is safe
> regardless of that instead of punting to the reader by reading docs and
> writing down their findings.

Fair enough. I will drop the note for AIX users and explain in the
commit message why the change is safe.

The workaround is only needed when fileno() receives a "void *".
Currently there are no callers in the tree that pass a "void *". I
tested this by adding a dummy fileno macro that accesses the FILE
structure directly to the end of compat/posix.h, with
FILENO_IS_A_MACRO not defined, and "make all" compiled without errors.
As a counter-test, a test file that calls fileno() on a "void *" does
fail to compile. The last such caller was in http.c, which you fixed
yourself in 80ebd91b83 (http: fix build error on FreeBSD, 2024-10-16).

So if the check does not detect the macro on AIX, the situation there
stays exactly as it is now with Meson. It cannot get any worse. If it
does detect the macro, git_fileno() is harmless, as it only calls
fileno().

> These two are unrelated changes, right? Should those thus be two
> different commits, also so that you can explain the latter changes in
> the context of AIX?

You are right, these are two independent changes. v3 will have 5
patches, with DIR_HAS_BSD_GROUP_SEMANTICS in 4/5 and the fileno check
in 5/5, which will explain it in the context of AIX.
