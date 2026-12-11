Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009241;
	b=cuyBKkZGcU+YWakQj49zHUUVgqgD+juRy/WDtAO4cIHMrhXkyJ1Ir/aBBNcRw9RBoayO
	 Rg0jkGuNnKp2X88JcUFKY/db0IHT2lG70RPAGt51yxC5+Oub+eK2haC+5OV/aao81POgf
	 crOuLQVlfF/LTjddF+/wnLuTjF9z8IRLHZPkb8G8QPcKhXovk2D7aNMNCz/qNSgIU/1Vg
	 BU1aREDhoOPgGcyR0yVrpamQzbI+AiTqoJF3nK71nkILBkq1HJtjqWD/UL0bC+08Z18/6
	 yAXwmdheP3rLKyNXaJduEz4HKZTGxOnzCmos+mv5Ld9r5MTT7rwJ7Oxl1jwRfIz1TTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=m9Lquc0qB1kgMTX9oyr/5/PWyVIBsHbm1uWBMAXdpKw=;
	b=ajO/P9ViH7NB1iyKTj+7CwZS+g2oHWRF11cG2bpYgf7HdQ/XA4uUzC3EUHlpr7oPNIiN
	 wFa72gp+5j/2w1W7yVBrJ//CyRO1dTMLGXT3Iy/j7VuApwzr0hsXCAPOBSKJktJmlD3uq
	 4Vyi1noKxb0vEa0Ep6DRjt4VL+uCbGsmQe2DbVY0n/X7hWMIowwJeVWxzuAGhC7QSnCqP
	 2S+qm3elFKcs0P2NWIko0KGHUNSm9RDvom+fMfDRGlTTAd1E1lVj1v75IbF3RNMQ2TibJ
	 Ah79KqjSVniSJqDM3/Yv2T1RWPs8PqdSQiaTbZCaM6aAbl7hiJPW23Tt6VuZiF0vDeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2QP+Z8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF96606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2QP+Z8B
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b32daac9d7so6761327b3.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 09:14:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009240; cv=none;
        d=google.com; s=arc-20260327;
        b=NPhawUKU2GjqOpQSoAwDGoZXISrwEB3Sq+yelly2ATy4DveXdLRUG4fgDMOiJwS5bq
         5PKETfeusSJrWKT+LcvjAX4p8MECItbpnmRe1w7EkKBa13i1z62DR9SuFzxNTRyzwczz
         8lOqclhVPuuSfKJSJrztcqLPjawChEQM5QJJFYJH8+lB4WmnuT/ItDlyRu+6q8uxzZRM
         dr2y9Zhme9HAPgvjOtAp6dtSoTStuzSX4aiJTDCYZiWIm8HHXYGToCfgWIeoim05QePO
         HT/2b3vwsfHpMs2ddaEq4WAeV3RxmT4Hs19+lDzV0eESNQ1MQrYLs66RLoecGo0RRHZq
         5wtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=m9Lquc0qB1kgMTX9oyr/5/PWyVIBsHbm1uWBMAXdpKw=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=FnzsTU0tLCWdO2VyjRCF/fPr7P4dzusUOfWdhsGZZVEJoufNXp5mqq7nmEu+eGrqpH
         C8GnI8+8lxq5MCECiKup9K4jErrwgJiiezIhCY7ReAwtX5uiCbgnU8Ln8z1GkB46oOkX
         4FxQlNCLPWeq5ZNdTyjhT6pZ+nbX/+UYe8dUKJ8gw15I2s4J8K+E0c2erB1/vCtPrJ7r
         9y/ap95/KTmI4ew3qpEF/8TmACGduNcWCgEbPgpt48knp6pdKPwP0w9NKcTuh+LSGJS2
         4mmFhkNZ0zGHqZrvSkoysYuwOx0DvLuDzCFUJMD1olIWjjBtobpkIbgUSClolBpGa7o3
         Pbsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009240; x=1797614040; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m9Lquc0qB1kgMTX9oyr/5/PWyVIBsHbm1uWBMAXdpKw=;
        b=y2QP+Z8B3z5x5+GRjUjFbne9g96CsNHqY7L8DII8roejAdpx55oyKUGZWhNn7eftxS
         AKLDVErKFuOxoUhfW7mK5UJXhPuVTq1zVwY7Vh84GF95Z+4NjwYGivedeToTdkY4Ab4f
         07f88uOxY3cU3595RxcVn0MI3BgSEuR28FaVES1/2Py27xn5Ja83R8vGLQHvgy3xFVj5
         5+sWJnGj9OKsX1rt9c+XURbbEK+PzS2g57HIfflafbcTThI0SMaK3LrrOnoq7C8UWeNd
         NbWajklz/M96zknZu+381FEabUm9IQjdjx/h/+i09Yt/gtIS4vABfd7RAt4NqVO6R7yh
         6HlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009240; x=1797614040;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9Lquc0qB1kgMTX9oyr/5/PWyVIBsHbm1uWBMAXdpKw=;
        b=GQMbGBMOpHwPkt44+j1lbStmiWtW5Ig1aCsg4Vow7A83GShMSuwSKWY4mbQqAMVUDF
         vIl4e5bXLUgb+SQyYfgo/NFcdauBdKvtwKh/9KodiE8ZQnVvDipVNKJY74ExNduFbjFi
         MyQ4deBziDNBugKl1cVxdKcW5Urq5LrZBsPPvBWKvPZc7FvyhVfwI5eHeLARjMKT+xnc
         t1Vmbkah9JhQrR0hD/4cwUcU2fyat5qu5w5whBDPaGlc36SxwCuclO8zxXBGx4UnBfCv
         vFkarLoF0aBnsBAj3rOcQocQdmefh/luqJ1Nl44urdxlrZ9fuylSrKkTOke8mx4yT+yb
         PiJQ==
X-Gm-Message-State: AB4q+uHwhqIEQD3zWmXm999X/GG8CkzukFkHqIvqUHeD2Ka57uih1Y7p
	fQDAxDClzU3V+gihwS3xlQv0PJuuTcYVv2Vzcf0pCIlJ+/qASf+7rIVovWTPiVmwuez75kvC2Oe
	x8J28I29iec49v6BW20sRj84WbwfuY6G5nJPx
X-Gm-Gg: AZFdTZeMktL8n5CpXtzofzP8g2mn+GG1g2fWGL41oau60yW5mxfqZyE/89m/fZmPCh8
	4q5EVRlKVkoKGv23lnPR0VPQoAyY9VJMVLPP//Gpp7FrznlPpzCczYtaJ7GtfeyaUbQXxtNtNgN
	1134+XKZV6dCfgpuITO+Rx7L0Y63w6LfNPj5hnsRIT5mrTGCglQrGZw55f3E/O8hZ+0b0v0dHyv
	dMUibMq2drIZVw0C7PUgtfksqoV4VBcxPrjGrY4zA3Ip7o3JAvzy3uk7pisHBixWY07t9M4u1iq
	1rJqLKPbAplAoB/6ZrGPBO6zSf5WWN469pzS8MD/7z8N/ebbs0ZUqIuQLwQqbdyNNZaP35eS9My
	0R+g5YVrwiQDuIS7ez8pdneAuKZ99ikh8wwu7rtbjh9var6b9l3WNkMFqcDq/byjIJDN9DWOaxj
	R+k4n9sVLyg8rn6GebQIf8Eo4=
X-Received: by 2002:a05:690c:6983:b0:8b4:cbe3:292 with SMTP id
 00721157ae682-8b7627f31efmr13669927b3.4.1797009240091; Fri, 11 Dec 2026
 09:14:00 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: vansham bhatia <vanshambhatia66@gmail.com>
Date: Fri, 11 Dec 2026 22:43:49 +0530
X-Gm-Features: Aa3M54qaoBMwsj1Zau_wYE7YEhs40hvm-gz7j2LCMewxITuFpO_3Zq4xq5D8isA
Message-ID: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
Subject: [GSoC] Introduction and microproject: avoid suppressing git's exit
 code in t6407
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

I'm Vansham Bhatia (he/him). I'm 23 and work as an AI engineer, and
I plan to apply to Git for GSoC 2027. I've gone through the GSoC
rules and I'm eligible.

I use Git every day, and I'd like to help maintain something that
every developer relies on. GSoC is a good way to start, but I'd like
to keep contributing after it too, including reviewing patches as I
learn the code better.

So far I have built Git from source, run the test suite, read through
the contributor documentation (CodingGuidelines, SubmittingPatches,
MyFirstContribution and others), and spent some time understanding
the code and the tests.

For my microproject I picked "Avoid suppressing git's exit code in
test scripts". t/t6407-merge-binary.sh checks that merging a binary
file changed on both branches stops with a conflict. Its setup test
pipes the output of "git ls-files -s" into sed in three places (lines
14, 24 and 31). If "git ls-files" failed there, the pipe would hide
its exit code: the setup test would still pass, and the failure would
either go unnoticed or be blamed on the merge tests that come after
it.

I plan to split each pipeline into two commands, for example:

    git ls-files -s | sed -e "..." >E1 &&

would become:

    git ls-files -s >out &&
    sed -e "..." out >E1 &&

so that a failure of git stops the test right there. This is the
same approach as c6f44e1da5 (t9813: avoid using pipes, 2017-01-04),
the example given on the microproject page.

I searched the list archive and didn't find anyone working on t6407.
Unless someone is already working on it or the plan needs changes,
I'll send the patch in a few days.

Thanks,
Vansham
