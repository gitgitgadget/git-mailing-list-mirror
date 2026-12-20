Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740133;
	b=AwnrI950n815Lh92iJfniLHMz8TNspUGEJprzA8FQFArW2t3QdZi5vs1I/peNv0/j3oI
	 TtgxuC8TOGNkTkaAtmEDryP3O4geU8KqRlVblK6/dlWL7ChlFS5lDz+9lwoPLVyeFEf/V
	 6dYPyRQuHmCmTIQUzzY4VjyiZDTg3pn0Rb1TRqT8ULIB0SM2z3JcONZmTuRWmt1EUgGRd
	 C1/j6iR9fgAj0Qx6cgCBgITWQ5H1wXzb8UofG//f11BAPFgt3aibxsOs39e5XaPCnI1Ld
	 TRFnE9qLTzdlPjWPhoxKpCgpPNY1Y5zJ3gJt66BS0PLNWWXJF3CHJ5g0g83EluG+mCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=6b31FpcgJJPdUKbFfGZItalT6wIzX55u1/5gz/FmbBo=;
	b=ATsz/f4WZ/rYTHQOrRRoeVvBxByw74BCSJD6//57yTxfpAE1aXXXzkGJ9GXGZT2L6Dt0
	 +N9iZ4wiIVyb+4LM6i3tDQ9QLJY/i3o4iWAVYzm86lTcX2vgX/9Rh09pwa5khNlWqH9Ku
	 /0VPBYiv3xoLWl+lOrghsdUWk97z9XArFT0BcVXZkFmRECmJeYcyF5emNSRwojmE6KHQX
	 NUStPE3l+zNkDaszktYCZ6MH8iwSQ73/y3H8q4r4PLcscFzxelKi4LTxpKj67lfnA8khQ
	 xFcKdcRDbzSdguIOOk0GeaQDhrxxfpxs0dtgd9R9duCJevexDD0JLlrmD+iKkD/YYVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/WIw/1a";
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5BC606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/WIw/1a
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5c0d8a835so29779287b3.2
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740132; x=1798344932; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6b31FpcgJJPdUKbFfGZItalT6wIzX55u1/5gz/FmbBo=;
        b=s/WIw/1aW7dDG3ISCYIHvL57dvfAklMtWcKmoMv0lHsiZJ46GfngMrnNMsqXjYhuHI
         C/C9Um0v758Wds69jhzXbO0qN5JFlRI6jXVNE6Qs4g4zT27Uv0+4ULNQUV2u9IDGdy0K
         SN+jbN6xsvDufCMwzerkkzitg6zdwY14jCaBhi44TbQeK67iwjZl8exrNIDVvegms4wm
         hLITZloGreJfS2Hz/jKcG6fKoBwXHI3+JXFO4Sxm2XdRlXgxN7VSlbPWi8DFKpRy9ER7
         tKtS0iXCi8ZPahH7i9WOfx3eO+tWius78MD9gtRWA34vOMwP1xmPN84A2/vAOcbMYiLo
         QlRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740132; x=1798344932;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6b31FpcgJJPdUKbFfGZItalT6wIzX55u1/5gz/FmbBo=;
        b=Clmt/cIIqb9kMKlMgrbPX75ZPweHD730kDXKZNx6/kknxfo0c0ghm3nZy858jj14G+
         fO7IT7SlL3FYrLBozx+CmVttJsUfbYljvj8E98qatpZlwGOhPSg/o/3935OcGa5AHUn1
         64MoSIAZL+SIqGITKvVE6swEAEngxl3OSW4yF4KFBglERZKpYcAeHGgTCMcLyUICuSSj
         51IFA1bvF/bcR0LE+cT8BVuVrWemuyun5GQDCDvRr4eI6L0VuG4PL9VBYnv9Jiy86qw9
         0GpWmyFvoB0xZOuxO5sVKuZjBjfKDxV0zLUT8ej5jmoCqzkymzNkl6lvczd0poDNhg1V
         oW8w==
X-Gm-Message-State: AB4q+uFje9t0DO21rdZxkQeRUYtxnYnqX+1yTjxNWWdMgpr40TWQ3WwY
	6z8jR//kQNFj1T3jqNYzXpHtA9KeLinUf7IMT4ARu2McwIekS/QKUqKFU+dIrg==
X-Gm-Gg: AZFdTZfgb9stlZTlPD1dirbf8N+g7MtxqUPCb7SH7TKhfOEWG8xJbqG6Pt8h52cilEz
	+PU/ebwBw/iEiDaQJd6W2NomvPmjj8HPUwhBjcDx1BIDpqc1RMh2/FGeZS6XxHFm88Swyb72PmT
	U+UjDOmPVgtZQ/OyP8L6xa1ZLgdXUfPtwB0UMQll3bNoE3BWdVsFzKB8Mo3Nbyp0KV5S0bFxOzN
	sGGoyt0O0Z0o84FioXsSqV0q044glf9F25xmDfL5CcSsGomj0Kd5URnl5M3wAbmHdd5IBF9/SXK
	ZgllFS8vq8QnEBEkGoBmsDpZ7czD0S9uiCuBRUY9fKR3XYQWkMqxMRkvgpfAEJ9Jq3/vL+LR4Ry
	z4mLogSxl8CVmEKs93bV+A7WICbr8I/pNJF056dteVjx5IqSoUH7YKLkVg0BnYDJ78gZvoB/nAe
	81HxBr/k7CGJSUh+vPQbkDWz1QOARLGbI/+pcbfjEdUDu8Vmase96fo7Ld/geSDps1MFB09d1gy
	PxajuudvXSfC6+pNV4YLHqxuqUWKjnm+2QzWfpLRKMegDdTl8wSzRSzUkySzD/cCG+i3AuYa9rL
	BoicDtIt1GoPJAFDznVvqBIUIOLRt8Y5KOw/YeAhiqlZr6Mn1G3v3g==
X-Received: by 2002:a05:690e:807:10b0:680:a868:925c with SMTP id 956f58d0204a3-681d97270c5mr881638d50.6.1797740131873;
        Sat, 19 Dec 2026 20:15:31 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6818sm1398916d50.16.2026.12.19.20.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:30 -0800 (PST)
Message-Id: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:22 +0000
Subject: [PATCH 0/7] 2.98 Release Notes Improvements
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Elijah Newren <newren@gmail.com>

This series tidies up the Git 2.98 release notes, fixing grammar,
punctuation, and such. I've grouped the fixes by kind to make review easier
(and to make it easy to drop patches if some kinds of fixes are unwanted).

 1. Remove duplicate entries (two items appeared under both performance and
    fixes; I'm assuming this was accidental).
 2. Fix tense.
 3. Add missing articles.
 4. Correct a test helper name.
 5. Fix singular/plural agreement.
 6. Add missing full stops.
 7. Miscellaneous wording improvements.

Elijah Newren (7):
  RelNotes: remove duplicate entries from the 2.98 release notes
  RelNotes: fix tense in the 2.98 release notes
  RelNotes: add missing articles to the 2.98 release notes
  RelNotes: fix a test helper name in the 2.98 release notes
  RelNotes: fix number agreement in the 2.98 release notes
  RelNotes: add missing full stops in the 2.98 release notes
  RelNotes: miscellaneous wording improvements in the 2.98 release notes

 Documentation/RelNotes/2.98.0.adoc | 59 +++++++++++++-----------------
 1 file changed, 25 insertions(+), 34 deletions(-)


base-commit: 2b8f67cf026274450a444a363100d33b45040298
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2380%2Fnewren%2Fen%2Frelnotes-2.98-proofread-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2380/newren/en/relnotes-2.98-proofread-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2380
-- 
gitgitgadget
