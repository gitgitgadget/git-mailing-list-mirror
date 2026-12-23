Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017081;
	b=OKwQSZ5je16ZvRfVbFC6CsgArI/BlXvDw+rRCVE1qg+CoCHROUmM4JzH7sTgF613BgD8
	 kyEBGA2AevdG7P6xp4Dd8t48f3MZDfPROToBJErIrePz/uDMZfbUT14AJOXq36LErZJVo
	 sMsjUCdxnD0r6Qf8H1eARN5x9jVNYGKPlc1MNz6DqwbyIM6KDkHdkGX173BiqTholMxZk
	 BtbEIrgcFjTTVG01mQzj94azUIDao+bs/Z1KDgi2OQP26SNCHZO75ExvDa6Bj4Lkgn5AI
	 a33+os+6AFSJBKLePHmC7wBK/PNi9i1dBoabea4qQIsTx2DXXNk440V29PDhfmBrNpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TQYaYUdjywDBvlCwuw5XhCB4Ml8c5orthMj81rK9MTk=;
	b=r7uRMW5WyhnI8KO4PNFY4i2FC6/L42yBF6eQVJyAa8J4KFr/P3aqpOBgMicu/F6I7xu8
	 lum3V2Emw0XyLNEPaVv0KIsjSWk2Mpf50uNK6IbRRC15xbo1WbAhmQxtsJsuOgYJSI8p3
	 dOpk+8xegk7hjM9H49P7zg3hS1OQpqL17Jd4koe4CnDd+/kBDZVd1R12FnNzfZu9fSiUt
	 HKOeWPiyYY+qkXQ7okP9ugIW2fLx4unQXSybJT6mS0+vuYFQzYiVKnzhvSMv7MneBrqn/
	 ZT1b80kNpjyI+xGm7JqPE8PRsBkzcAISc873zJf65+JRqrxNMeT0R8ngsGABXRUBNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xt+qc6nx;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE20606A334
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE20606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xt+qc6nx
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c567aacc198so269330266b.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798017079; x=1798621879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TQYaYUdjywDBvlCwuw5XhCB4Ml8c5orthMj81rK9MTk=;
        b=Xt+qc6nxUW7OfmtWPIaD6lh8oeVemhQbKreg67tsQiXCjSjkdzSvyDsTPETAJmvMLf
         UNpyonDDtZpxoqOZ5rpuzzBUQVWojIziAZabzMPyfBG0ifNfarBih65+tzOZ8uvOku9o
         OZkvhk9j1xlEmTEQr5JUVLoHMfLeAzg8PxIV3xa9bdwOVxYPDzDHEa63jAGx2t1uPz45
         u/KJE4y/dy/kG1sFwb0QisPsw/OK3qg9L0mKxpL85pmc3MA6nVbrM2zBnYpzCIama/S3
         bDYSkhJKuOicbF9yZduInCX4+y2q/BuQJHBY0SU2Gu2GVc7jKDCjeYj5Hhx9g+oSGBeb
         3DtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017079; x=1798621879;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQYaYUdjywDBvlCwuw5XhCB4Ml8c5orthMj81rK9MTk=;
        b=1INcxHQvtnmmJg4fBZ39kx7dwyFqLGfLzIM2DLecdQmkl6CR38zCgbHxm1UdiuoFHZ
         qMRinyHY6A8kG82iii2GsE+Gi55gBgCdluIaR4vBSJ+tsYECOR+s2HaJ2ddB8QLW1Np2
         p5O9M7d42D2BJ91Zbpj1uRJg+gUv+I/ItVEdgRGnWJ3QYWMApVYrbqQ3rRQuhbjvIO4A
         nLWf8vAhZnHov/wIBxia4lsWwA5DLUZhX3DkepY4vuAGjGmu5MKiYxUv/eMM+5hWQ3Uq
         4/13aKxFQ4QC3k3ZlkwIp6cTGUhTH6EfP6LUOf5LJQOPmpYan1wxNMZa5XnzlMpZqWTb
         6s+Q==
X-Gm-Message-State: AB4q+uGlKblqG7OcGPfpERPsR2fXiS7qF5s/jERskJ0+V2gHAzr+NId8
	z5JXJw/AXPq6rXL2Bkq3xlLRaiUl3j5d37jTk1Ek3Syhe+Ht79zk7Hz6
X-Gm-Gg: AZFdTZd57CXaebw3BKCh6WIH25oJUVMIGhLqmUUoxn6TTzso0bQ7G3idaNi83E7XVWJ
	UYR3iO8cVyFcOlXLtfzmcLIw7yZhB7KYqYz9ahiGNwc6cOUr+HLwLCWmO8SD1IxJV/xOgmu7Hdq
	LvnikzXorKvDtUOb4JtiUlUFc7P4xBFbJ3sA/seuB9LSRr5+LBqy915qU53fd94jc9Qy8AO2CkB
	Aj/kLxJB8vdXcvkBmlItA5UW/sAAA3wbqovhSjNKp8gEWDckWFi0WS7mips9fXyrDNYVItrUM6c
	jhRnma85Cjd6BXnvpu/TPkn6Jcv3X/NDdUwf6WdI0hbA7zN1Q3au4Oj1glRJyAs+LBzVuNBXax6
	k62Q4iW4AFunTvoAWCgu8qri+NGzC/lcBhRC73yLybxkeVaAh0tmMMOHC+/Wo9PDXPRKnhESFls
	PslCI/claBui3os90seM8fkIqoF14NypgyYXyKoy8stg0Rb0KojwY4AtuIxjoiQWw5DRn7SLEoX
	p2VM7FTaioirpamds3BIqsVfPT3+V+SnEZc1+PP4X5++dVC5/eVjxFzHpBCRAxKsT/U6/gAD4/u
	JkCu5emYzyoYwgktYt2adCNIW2hLZr4FJQbt2NdOIodK1J6oUrl8hksGI5u/JnWcgNwxwHABT9z
	Qo8QGthsRWfiLUV03bxGWJEk=
X-Received: by 2002:a17:907:d40e:b0:c51:f967:649c with SMTP id a640c23a62f3a-c59ea7be693mr329297266b.8.1798017078834;
        Wed, 23 Dec 2026 01:11:18 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm320488366b.73.2026.12.23.01.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:18 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: "qeesung via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,
	Patrick Steinhardt <ps@pks.im>,
	Taylor Blau <ttaylorr@openai.com>,
	Junio C Hamano <gitster@pobox.com>,
	Justin Tobler <jltobler@gmail.com>,
	qeesung <qeesung@live.com>
Subject: Re: [PATCH v6 0/3] repack: don't lose objects to a ".keep" that appears mid-run
Date: Wed, 23 Dec 2026 10:11:14 +0100
Message-ID: <20261223091114.94063-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.13.g892ba88f26
In-Reply-To: <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
References: <pull.2219.git.1789385483.gitgitgadget@gmail.com> <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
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

"qeesung via GitGitGadget" <gitgitgadget@gmail.com> writes:

> We hit this in production (a ref pointing at a missing commit, on git 2.43),
> and it reproduces on master:

I ran into this twice in one day this week on my own machine, with Git
2.98. The repository has a bit over 30 linked worktrees and is open in
VS Code with "git.autofetch" on, which runs "git fetch" in every
worktree at the same moment every few minutes. After the second time
origin/main pointed at a commit that was missing, and 22 trees and 42
blobs of older commits were gone as well. The loss showed up only at
the next fetch, as "pack has 95 unresolved deltas".
"git fetch --refetch" brought everything back.

>  * in between, a fetch or a push brings in a pack identical to one of those,
>    and a ".keep" ends up next to it;

It takes no unusual timing any more. Since 452b12c2e0
(builtin/maintenance: use "geometric" strategy by default, 2026-02-24),
a geometric repack runs after most fetches that bring in new objects.
When several fetches bring the same pack into one object store, one of
them finishes and starts that repack while others are still in
index-pack, and each of those puts a ".keep" next to the pack that is
already in place. In a trace of one such repack, pack-objects was given
two packs with 859 objects, wrote 351, and repack deleted both packs.
Objects of older commits go with the new ones, because the fetched pack
also holds the delta bases that "--fix-thin" appended. So today the
default settings on a developer machine are enough to lose objects.

The series fixes it. I tested v6 (b87319ebba) against its base
(77904e546d) by fetching in a clone and its 32 worktrees at once:

    base: objects missing in 4 of 6 attempts
    v6:   objects missing in 0 of 6 attempts

>  * 2/3 adds pack-objects --ignore-pack-keep-from=<file>, which treats the
>    packs named in the file as having no ".keep".
>  * 3/3 makes "repack -d" pass the packs it may delete that way.

These two look right to me. Naming the packs that repack is going to
delete gives a rule that is easy to check: a pack that repack deletes
is never treated as kept by a pack-objects it starts. Some notes:

 * The file is written right after existing_packs_collect() and before
   pack_geometry_init(), and nothing rescans the pack directory in
   between. pack_geometry_remove_redundant() takes the packs to delete
   from the geometry array, so it matters that both are filled from
   the same in-core pack list, and they are. OK.
 * Every pack-objects that repack starts gets the option: the main
   one, the cruft one, the filtered one and the ones for promisor
   objects. OK.
 * pack-objects clears the flags before anything reads them. Packs
   that are only reached through a multi-pack-index are covered too,
   because repo_for_each_pack() loads those. OK.
 * The opposite order is harmless. A ".keep" that is there when repack
   looks and gone when pack-objects looks leaves duplicate objects and
   nothing else, because repack does not delete that pack. OK.
 * A pack that arrives after repack has started is in no list. Its
   ".keep" is still honored and repack leaves the pack alone. OK.

> Each fix has a test that fails without it; the race is reproduced in t7700
> and t7703. The full suite passes.

I can confirm the first part. t5329, t7700 and t7703 pass with the
series, and the same three files run against the base fail in the 16
tests that the series adds and in no others.

One suggestion for the tests: add a case to t7703 that uses the command
line maintenance runs, "repack -d -l --geometric=2 --write-midx", in a
repository that already has a multi-pack-index. The new case runs
"repack --geometric 2 -d" without a MIDX. I tried the variant, and it
fails on the base and passes with v6.

Tested-by: Harald Nordgren <haraldnordgren@gmail.com>
