Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590978;
	b=WYkgauZZV+akNukAD8joWv9kKzzppH00CyJrLJufCVtt4zGboWuKiR5WuLSvtmJSLRPy
	 EwDjLisy1UUNLWAWjHNROrs1XV5BatLt3q5m0gJ5XEn1TijwomuBIaZecNTgpiQ6abbH6
	 WWMtSJVMI3hkg8myUS99G+c5TaUmFgxeZIZGDDWwVh5QMVHfeceb4EjweTIbblZLCOasw
	 bU+W8hGVFL4OFYdse8SHOLgow3AB2q/Yl7apClc9DWaRme743fy2d46OGzut/EYYwlgz9
	 tBcAZKGzK6a+yUrzAzFB9CbGYsWVoEi/Bs+XHT8jtGyqIspQTltiIGJgTtc78dVx5KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MAdbB68UPOnc7rApIZ2iWnB0dgGn+Dcvwa9zcMIDNVQ=;
	b=JFhcU3bJpOX9R5p4P/oyg409WkHoNvoDk0ZuRtB4tZqLXcc6SCfPObUzICF8s1jbIIGB
	 qcF9G/Aa0RXc3FOHyWGiQ1RZS3YVGaZ8PjrAL/CwPabmVvMos9OSuvMVU+RzCYG4Ut9IW
	 ptzLaaiU5q3G0SMO7iZOiWD5GBW0EICtskAqN78/fGHmsRaRNyEGhHkktUeifYUYd5dYT
	 /nxGDi7P5wiNU6S2+TF1lSme3NXIBQb4uKtSaDU5HyHGizWNTdKR6HG2TyFCno+3D3YHv
	 JtN3Q/VFGcArzy/sWBV9Km+uzso8ZXkwkWWqnBGt9iRxy3iFRChYFiVlLq5S5DGT4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OsddYZA/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD146606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 21:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD146606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsddYZA/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso4470669eec.0
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 13:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590977; x=1797195777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MAdbB68UPOnc7rApIZ2iWnB0dgGn+Dcvwa9zcMIDNVQ=;
        b=OsddYZA/Yn2PI5bHtx5vJZvgV7zA6IZEszg/I3FZYkA6Z8TEFzeLC5m02m5ms+xFrZ
         Qc++g8WlNQUGHLFWgblLmJ1itxRPJoTWNFxYpFaWUqAMXY1wQpOoGO/hiQyVsoS+q2vV
         snr3VG00HdU1o8WPym0qIG8QNAmg743VlICjGy+QFoVRPgsZZQgQjD26a3hTadtuEkcD
         gRxf5PEFRB9/MlHN3IgKvDMP9mjb57Mpmmbyj5J8/wy1clWJZ0/EGyLSGUxZmK8/lYkf
         +MIPGS5vLsXioCQTzbC40Pxawj1QGEOOiCZBTsJWKZ9jlvHKYK+yQCLpy0bH0YIKxQp7
         O7FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590977; x=1797195777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MAdbB68UPOnc7rApIZ2iWnB0dgGn+Dcvwa9zcMIDNVQ=;
        b=gU+W9jLS/aH2mAd4cnALHkWQZL6SOesh30lJeROnr5s7HlVH6hIgiCuzDff4zgukMS
         Ye1PtOIrjjB4bS3kTK/lbEIr+EVd1HQXYRDZR0rSHtV0UpP71kCRWseyckybzKllZf3f
         sTYnu+SLhGKnztDgAfMXWwVh3ozN0J3I8PMEaYHrxzpkmTcLestP3Uymj+YisrTCrwSd
         EBbFvBcVo5AQkvMC+nmGAx0psvBRlQ1IYtyYR1bFci+oNCA2iqP0P1kBa3bdCBtSu+Wr
         dnka5v6xL/+TA/WmtEud8TJv0LdY7D7mWu+XXUY7syNiidxitzF1JJ2E+twWLSOwmabI
         wBMg==
X-Forwarded-Encrypted: i=1; AL+hErEG1Uzj5J8CHvZHc2rRUTkHzdHCgSpdzlbRNJQTj1xo0BILVBLXxfXWTury1hQQbVjuksU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP85WkIUYDTgH1PBA5Mt7Q38/NqtRSG/1JhWM+chEoIsth16e7
	NNv/KoSKl2u2fRJgwRqKFHTosqIwMf0UBXQsgiC+amw+f1n5LxZODOKt
X-Gm-Gg: AZFdTZfaQcWTJIDfS1/LhWf1Bk2SuCTnLMXkfmv8xAvP47ZUzTgfCucTxWoUKVF1EOk
	fhEZHeD3/Vx2tfO6rXuxi4VW+Y9tvu0gX6pog5e4RH5ImxCfKUo5zLQedCw3S6Jeej9foPdD/+Q
	MTz3aEbatrUNsBY77zl6SSHfNiv7seyr2cRX0VLriB2D9qOpkiNFB89HI81P1dJdNAqaGE/ANzI
	PxUK2V9b9Mbq/TYBS8AFGuXLmwTCbPI4PzcVl4vHrWz1HiW6SL7SXZSzpSmUN52Y6vuP6O+UNVP
	A1GMDb49a0onTwCdaEqM06P75qabuR5SsdNV5s1u2njx/Ay7QMj4C/aHiX7xfZlzkKe8nmNd8FF
	+1Ky9RXuayjRAMIIJgRy8MOx6PpAPCO0YFQ+W2n9aBeboI4mzw8GC1jmMph0SOAhmUuwtMX0Ylz
	zKqZZx1to/Duz23U3nd4IMjH8DxC77efRctytPi5OVhLmAsdF3lWuLcMGcMT6aV7tZrK3AqpLEg
	8j7+wqtHxDWKKCU7icGkdXmiJEPPCbWsMw1XhEUXC6hkqui+NS2vV9nNxxegSwMPyK3ogRhxtlj
	6YLM8HQ1QGT7pEdoeEJOyUiiPsCDqXO462JAzltchatpY25Z6mZmXnuK6dgAyK8MZjmlOnmzYPQ
	UJF1YBXpHu1DY7lp2aPnwaw==
X-Received: by 2002:a05:7300:dd04:b0:385:cf42:9b98 with SMTP id 5a478bee46e88-387521f7d9cmr9014952eec.34.1796590976857;
        Sun, 06 Dec 2026 13:02:56 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm40052208eec.21.2026.12.06.13.02.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 13:02:56 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Nikita Bobko <nikita@nbobko.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] history: refuse to rewrite branches used by other worktrees
Date: Mon,  7 Dec 2026 02:32:50 +0530
Message-ID: <20261206210250.75879-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <e526719d-7442-4641-bd1e-10529108efd0@gmail.com>
References: <20261123103911.98860-1-aniketgupta3001@gmail.com> <20261127173252.7794-1-aniketgupta3001@gmail.com> <aw7I-t56lb5S1Z49@pks.im> <3d2e9653-87ce-48f4-a154-2b5a1a31a84c@gmail.com> <aw-5UoMbP0WOg25l@pks.im> <e526719d-7442-4641-bd1e-10529108efd0@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Another thing to think about is what happens if we run
>
> 	GIT_EDITOR="git branch feature B;:" git history reword A
>
> should "feature" be rewritten?

I think not. During testing, "feature" stays on the old commits, with
the files and the reftable backend because the refs to rewrite are
loaded before the editor opens.

> git history drop A			git history reword B

Upon checking this, the second command fails with "cannot lock ref ...
but expected ...", the result of the first one stays. Nothing is
overwritten as the ref update carries the old value.

> "git checkout", "git rebase" etc. would also check
> "$GIT_DIR/history/ref-updates" as well.

The "rebase-merge/update-refs" file is already read by branch.c for the
other worktrees, and "git branch -f" and "git branch -D" refuse because
of it. "git checkout", "git switch" and "git worktree add" still accept
a branch that another worktree's "rebase --update-refs" is going to
update meaning those would have to look at such a file too. As far as I
can see, that is what a full fix needs. Since it is a bigger change,
maybe we could keep it for a separate series?
