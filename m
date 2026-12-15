Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311995;
	b=I+eFLBhtKnhguhgNis58qFbLcBHk4MHbl1lQBDVcEiW49I0Nrg4lfTlOEJszzhNP7LAe
	 t3nIAWVAYO/ave0t1jIGq50EAzjOiFU4F2Y03Jvtr6UEY4Luw2b80WcObN0gFgMJq1Mi1
	 RCmr/Fnwni3kLJ77JSjhkP7vA8+N8wf07MGKpKtBBkc9rasZKPC2Z7wwo2MFuLdb1Uz/D
	 HfZDunxEhZndyHzb9M7FDADATzok0mbgpGspErKfqOVaTC1RTQqEE8QTIiKhYgWkXlRK7
	 GxaIHo43lwFxvHkg6LCL5TmbRyGSqZzS7cW5Z0rVJ4bdrQ5u80TbZrMvqiEwyPqzCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lZrV5QZO0Vy4yvXaUNZlmAlU4SHzOxiQbcWDXZO1bVA=;
	b=saUlUiOI8/IhakJC+Gzz3p00iEXeY1lALhBrS5tjn9agWNixnqQ9AuGuzopPT19CMT4/
	 +PbYn8vLQ9wiAPWnYs7Ft8q9qt14jPeb6zqIE6pC0TJlhm+HTOoEydexc+F+suF1OHloX
	 HnfILIs2n5Rm5AGSZLzRBwthnaMe+9v7ZuzieQ6yjf0n4EJOwanLb5OmrX2o+CUyfBWy5
	 IgNhh+7zQ2BthMRNaZdSa0sJ0bKW6bXdWHCccHTQAhbncZlssL1XXs1xhEJmVpdCf3F9L
	 s9wTtkVUYwuPpr3ImnWGOKhWD3c4+fX+W11p5iAY6Lv2FsgaePJszDBhGeYENz6rvnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=filalDNg;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BB6606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=filalDNg
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso242192b3a.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 21:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311995; x=1797916795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZrV5QZO0Vy4yvXaUNZlmAlU4SHzOxiQbcWDXZO1bVA=;
        b=filalDNgvhyLTD7wmlTLOOBEbbtissIjpnxxuaaqyGhoa8THkFvhtTr70zC/ipVyPk
         FfLWhvI6iVce3pMbY42c1KelTanf9TEWDlXR4Bx/8xnhvNbm9bM+rCcvQkdphnV+nN8n
         xxYjur4yEuMMj5sE5jTDP07KpUDQQ6jI2ptmBqt+TrBSv50iZGZn3k8VJi5MiclhXg5g
         V6CjzsK1ggazELOentNRgD8r0+7p2RBUs9j4UrVqPjFQwYKl3ymVcyddipJdX0T+HPKp
         glNUyDXXU3MmzbGd0fXPPn6SxlkrRolyw3mfVSGOXqX1i/Wd+NEnTndqn+4P9lmPtVRe
         4weA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311995; x=1797916795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZrV5QZO0Vy4yvXaUNZlmAlU4SHzOxiQbcWDXZO1bVA=;
        b=BiciXab56N71/QT7e0HVHbbZzyJLFo8fwXh5qRTgLIBa5nB/Y97/3WLVfs6ZHLSZ4Z
         0zf4Och/BS83upvvpziuIqGsN3UrEJoeDV/6rPYrTQrnxjsXavGKsxwV251vIdYeVK7P
         pAXzWNiKfkRifhJfNHS5IKEyXVM9zGNtkbNg3ryqOJ/vYsaM2GYcMgusKVMOshtzdBAk
         WjMwYbbreYKirYFdfuikpg3bAdElmMmJAyXHe78qUwG+OT0D38HhrJH5qnS/bGdTCSGc
         ewfl4N2JHAFXniQ8Dd39I0BNRMNLj8oj2Ue6lbAzzIoPQYWpwgJYWVIhdUd8kyFibBoa
         5z7A==
X-Gm-Message-State: AB4q+uFO1E3NCg4lG5Tffs5MspBq0kwyfmLp8nTezJG37HCAsQ7yj895
	YPULTTX+9pRuy2ZLzWa7if6+KzjfX65amknYGfb/+A2t3XEesTbrsSRH/os5ML2e
X-Gm-Gg: AZFdTZc/0ydbuzdy5+s5qMXcdqQZVTsk/A0coUv1MeW+GsE+EJEWkJwxzVS+2TWwxFn
	MOl2kdMpvXlF/Xz6IfQLo2D2iLJTQXEcEYIC88FNekF/pzzVS+R+vWNclqqL/LrsOFPOM1Ia/9F
	XBISW0ZOb0GKRyfVPLVUUTQ9aOXEPxbVBixDNrM9z3QSdwSQ5iScp9tCHk9tqqndtZglsTh1LRi
	BXsdUKq3FejPzEu6T1khPk8TWCD+DSr7whASHeDlmlwzEPcKTqOnhRvKNO/mzX5IsTyYu45iYmW
	30O67fjWNeFY5xnvuPi0N9zRLS8rOmVFRr9ZxOrurnTe5g+DxxZCt8wOUX8VIbGzBl4+cYqXnPz
	M7PyI4SUK14Nucgz4y/wrQjA2IKwJpqnjWR91WtgU4K0Ss9SzI7bOi1JYA3hU8l1oBve4Ec4XTa
	frD5n3MLnFvsxWBuRuzL1ueQxbzwsWrlJRLiAbOADWtpHjs8Kzu3T05BBDj/6nGA2Flk0UI2xbq
	S8vqD4StO3foI09tAUSAmzBTaAy1Cu+O65PLtEYsBZQJGQRm/7p1Rl9oI54ZZ9qlyOwOFXLEJn1
	aXkq+xVHGMW4ebx45iknhP4XiF2fs9yZM6uML5eYe3fIgpxqkXA=
X-Received: by 2002:a05:6a00:1250:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8ef4f306feemr940330b3a.35.1797311994519;
        Mon, 14 Dec 2026 21:19:54 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm635853b3a.17.2026.12.14.21.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:19:54 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Nicolas Riebesel <nicolas@adamatec.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: Re: [PATCH v2 0/5] fsmonitor: fix rename handling in the Linux listener
Date: Tue, 15 Dec 2026 10:49:42 +0530
Message-ID: <20261215051942.9122-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com>
References: <20261206070045.12607-1-agab0323@gmail.com> <20261210145455.1460923-1-agab0323@gmail.com> <295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com>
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

Hi Nicolas,

On Mon, Dec 14 2026, Nicolas Riebesel wrote:
> For 4/5, a test seems possible after all: since Linux 5.11 the inotify
> limits are per user namespace, and an unprivileged user can lower them
> in a namespace of its own.
[...]
> If you think it is worth having, I
> can clean it up and send it as a patch on top of the series.

Yes, please send it. I had not thought of user namespaces.

I tried the idea by hand here (Linux 7.2.15) with v2. I started only
the daemon under "unshare -Ur", set max_inotify_watches to the number
of watches it had, and moved a directory in from outside. The daemon
printed "inotify watch limit reached" and stopped, and after that
"git status" gave the same result with and without fsmonitor. The
limit outside the namespace did not change.

A test that only runs where unprivileged user namespaces are allowed
is still better than no test for 4/5, and a patch on top is fine with
me. I have nothing else to change in v2.

> I would keep it: it is small, and simpler to follow than the lookup by
> path.

OK, I'll keep 5/5.

> For the whole series:
>
> Tested-by: Nicolas Riebesel <nicolas@adamatec.com>

Thanks for testing v2 as well. If I send a v3, I'll add it to 4/5 and
5/5 too.

Thanks,
Abhishek
