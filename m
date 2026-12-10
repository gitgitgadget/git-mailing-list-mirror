Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796907173;
	b=ZmHwckWlJ2cTgtplQVVGTRrXNX3IYwD149v1RGo2k85ICDrAz7L/+ZVmTTaHlRd9pnVI
	 GOc40gx+1B3Pd/EeMwILS0rMcjTZI7s/p5scplMIfEWpJbHuDyXmRwvLhdTG8lUZDe4IY
	 rQUsBR+voR1ebnryMLNKbEK3qtaaLNzOnWTmPXnRD9Pe7JaoyZ5JwqtRmAhXYX1GBpWQO
	 ysIfd/8T119aTY+DA54VYC79R77sBjMCk1SxnJMa7pMbSMV4PNQWAksN2yA6YHvrrWU8m
	 XR9gKpxL7DpUroi5edXbOSrAVJkh8UqEzRBVaElXppep2ckgcz2awPKr/LUKoHZyb5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Hk1CwVMJWY44YA7h8bZ9C0RegDhYe8HxQ/sXOm+uWH4=;
	b=hNacXae0pfc55R7byozNmy312mxIs4FV0gD/kg1VkPXlf6Q4eNw4VdEp29MOF9b+uJb3
	 jprWbM5ClHj6STY5h9otvMlCniG4IsThPlv955eFNwKeVP0bf4FJFIew07dAUG8X/W746
	 0O8giK9UzXVwg6QhoY97N31JsSIt+ZM9DOJ1fa0am6lQ6XsZQGxH4o9Bs7pJ6Zfm5rFDe
	 kiAAE4kb0iRW+B3Dz1WK9hxWD3Am03yUytDkOTptw4qCyO69kYNQCDDb2tZ5tNn11GQEG
	 8Tq0LEHfSvkIOCp4yCs5nEAe2rBdh7rTxtMkpa9WhAKcb6lNWH0g+DN69kguEiRK/Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A34ZwAvN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F670606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F670606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A34ZwAvN
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f026820b37so781475e0c.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 04:52:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796907172; cv=none;
        d=google.com; s=arc-20260327;
        b=nsBZtAi1lQC8MRT724BZYAyXUPuiCM8tLfsg6XeleR/4byy4/+fKZsUba9eBrBeO6A
         p6SIWCg/jT1zMFUYUBFDif6stVeOvFMk/r2dOkXG6LpyfIAj+eO/yAT/GVbDGtIo1X/I
         GgYLgVQyp0XmbcE+lYF365eU3MeSbFKPGEmidewKRmmFBmRt+b7PgZesmn7NgNC5AF66
         GrhhwRiCGglS6of1dWwd/jQbopwi+eGIY7ysaPytS/sGBxuYlN/G2cG3prKCPDSSFIz5
         TUpaVhrnRQ8QxFkHnuRXZlkZI4Yjo2neoWw/jM9wPBFOFGsWwJuMCjYs0ACPJGP9196b
         2HHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Hk1CwVMJWY44YA7h8bZ9C0RegDhYe8HxQ/sXOm+uWH4=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=rTIujwD7DCxCXvTfclO3vpK5OKW95cXTEy/jmorATuV0zRyVhRup4r3D537ms0kzv5
         RktPkCaE1wCvsFf7T4HEObpUO+y2607PNoE4m6WTvd8li/WX5VrAEmrhArq/wYOj+42V
         7YM6iKt7ngAPJIiwcBsJWN5nG7ENNQzhx1yqSEFPSjIBeRf3k+qwgnhx23417V+5FtlT
         yex0QyxWrVZAG/VsWPm7Q3UJDgc+91iksSGuZ1P21GLxuq3vL3y+WjKZvGZQfCtL/MSJ
         G2FN8uc09qdOWCs+y6JPprn1rLytxkg827NCHXeESSBAzRwim8wOQDRkN8Qhh3rIhqhw
         eBuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907172; x=1797511972; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hk1CwVMJWY44YA7h8bZ9C0RegDhYe8HxQ/sXOm+uWH4=;
        b=A34ZwAvNoQNohBrjczC9rGtVCDUiJEQmAGF2XLAZJQWlCM8Rx33ratbgsQ3M5Mksfr
         64uwZjiDl8qubiPsXd6iA3N+DBfDUbczrXR0s2Ak68he2ZBRgRehioUktYHyS5Cs+rs3
         +7xhD2XS5NE7Y3GUtPe51DbDjNFbYdAfb311R/KRd4mHe2PSypCwYIs9e1wj4sZOZ1mF
         US6eZHUkeUn7GWyf/ytFh64ud1t6diZMX7nBwL7zj9tMyIZdtyN20EyHWUJF3a4cfzL8
         vP9LyHZMx9YZXpegwx5vuUhqmED5vTh1TN0iw1dohQgh4F3dFkk3Vo+STwiLtRDzXmdi
         cYtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907172; x=1797511972;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hk1CwVMJWY44YA7h8bZ9C0RegDhYe8HxQ/sXOm+uWH4=;
        b=JGSt6krE5gNuQTmXVmMsLDiY9abAzcJ10/GUgiN10VHahGuC7uXyOHm/XEV3RCR3Ph
         qH1enXmAOoDDLTscfCsPQHOSvNAZ8gUEIrRY+anGZYl2Yz4BLa0sc5MwIdK0lHS4s82n
         Nty2GPaVmpcw/RRn087dY53nfVnrIiA2MlOgDqV0ShpkFoNUyWj97FyTJBdybXj2zTCv
         09eLBUZ5idweMpcCv4109VnsQmyvl0bVs5IlHjVJww4KmY8G6WbRCKUIwE0+68CAS3uO
         bC6qYnSMAvzXwmx3xX+ipEZptTZjdAbjz5evTcKFwAHBZEj1bmdlrlQ/SxlT1RmR9Xba
         dM5A==
X-Gm-Message-State: AB4q+uEtKqYUPZkQSa2EOX4pQ8NBCr6m3TJDq4hX5NXhThC5OgFu1HYk
	9659+lJc8ZwI0Wp+H9kLOjcsd5db/W7T3u+gHZBD7DSEia88pfLi9k5cRmA+lOfq5GTwDuFmhIN
	TVfkLYKEDBj+p0VGcJrVwASDKUcRqSzPU334i
X-Gm-Gg: AZFdTZd96ihBpw+zYkrC+jhDPdeQxYb/CxkbUEor/HFU/no3MtkMpL9s8R3xH6Rxezr
	Q6Ua+VxBObKwPQveyuxwEe7xTyROoZfQ5cl4H4rmYtc6baiQKhHQEA7GckwfuxIrgXkhwo/s0aZ
	LpGgHxjdvD0xbCh2wBvSK1sxMiNuvjG1hbGsBrrqS9ngMW/AWbUc9r0WJLhYvZeXM/60X3u76NH
	1X4+tLdniK3/KZzPcZj6dESlReNcx02zSw/2DINCw9DABwyssj2lhXr9lrzlbYpyXBT2FrmZ0x6
	ur9DDL9Nju14gkxgfSKtq1E7yNCHojjLvyjkGtMP7NGQ+O1tXZHR9ct34AtTTOCXGW8GgpSXn0Z
	Jw9pSg4cGyut+JZQJNe3V0HYZgvvHwKr+naKxyw==
X-Received: by 2002:a05:6122:2906:b0:5ef:cbcb:3e68 with SMTP id
 71dfb90a1353d-5f05333b500mr3340938e0c.23.1796907172246; Thu, 10 Dec 2026
 04:52:52 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Leandro Dos Santos Ferreira <feslean@gmail.com>
Date: Thu, 10 Dec 2026 09:52:40 -0300
X-Gm-Features: Aa3M54pH4HVZLI0YE4gva2Uj7-YOy4f1r7VGC8Mzdp3w-MCci5aRNh511q5GMJc
Message-ID: <CABtYB7C-PW-zEpV+z7TvP1ND4_FschAnh5kBFDtTqAVXVdcjMw@mail.gmail.com>
Subject: [RFC] hacx: symbol-aware history and merges on top of git, for AI
 coding agents
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

I'd like feedback on hacx, a version control tool I've been building
that sits next to a git repository rather than replacing it. Its target
user is an AI coding agent, which reads and edits code very differently
from a person at a terminal, but most of the ideas are about how
history and merges could work by definition instead of by line, and
I'd value this list's view on those.

How it relates to git:

  - On first use in a git work tree it imports the history into its
    own store (.hacx/, kept out of git via info/exclude) and from then
    on follows the repository: commits, pulls and branch switches made
    with git are picked up automatically.
  - Changes made in hacx are written back with "hx git export", which
    is incremental and SHA-stable, so hosting, CI and other clones are
    unaffected.

What it does differently:

  - Status, diff, log and blame-like queries are per definition:
    "hx why src/net.c::tcp_connect" lists every change that touched
    that function, with the intent recorded at commit time.
  - Merges work on definitions (tree-sitter for C, C++, Rust, Go,
    Python, and others). Changes to different functions in the same
    file merge cleanly; a real conflict is reported per function, with
    diff3 markers limited to that function.
  - Patches can be anchored to definitions rather than line offsets,
    so they still apply after unrelated code moves. Tags record the
    stack of such patches since the previous tag.
  - For C, build profiles evaluate #if/#ifdef (and Rust #[cfg]) to show
    which regions a given configuration compiles out.

Why agents: every tool call re-sends the agent's whole context, so the
cost is dominated by the number of round trips. One "hx explore" call
returns the relevant definitions, their callers, the tests covering
them and the past change that did the same kind of thing, and one
"hx edit" applies a whole multi-file change anchored by definition
names. On one real feature task (a ~1 GB project, three cold runs per
setup, same model), agents used 55% fewer tokens and finished 42%
faster than with git plus a shell. That is a single benchmark, not a
general claim.

Limitations, to be clear:

  - It is early (v0.0.3) and has not been tested at linux.git scale.
    I would expect the initial import and the symbol index to be the
    weak points.
  - Definition-level merging depends on the language parser; files it
    cannot parse fall back to line merges.

Questions I'd especially like opinions on:

  1. Is per-definition merging something git itself could reasonably
     offer, e.g. as a merge driver, or does it need its own history
     model?
  2. Are there prior attempts here (semantic merge drivers, function
     aware blame) whose lessons I should know about?
  3. Is keeping a parallel store and exporting SHA-stable commits a
     sane way to coexist with git, or is there a better integration
     point?

Code and documentation: https://github.com/feslean/hacx

Thanks in advance!
