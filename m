Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389093;
	b=K5UOpgMNFqB4RPT7iIhaMR+LBwOU2lC6WH+UAow0rPOz0pXT+wdOovahZ+DLYP4Zgxma
	 iSjHxOcKol1nKFMZMLsW2bLQhNkKq6OjBHkano3bQQzDtWFdX9pAmZ06F4RAL+DGe4rsU
	 uDk02/32z50sGiE2OOL9ORWeECfAMW96Gpg0XEQq8I0gn5NeyGWBkmo4j+oPcdZ59sGFi
	 uPCaXymNoY135otybCRrfvKtoOyvZJjGv7VqvML9SZYPgWpdpPv+kXwzp7yydzZBfgkok
	 FkGxrRjsbrHluLwFo574YoGk9zaYv2jJdcAFt0pNFBx5F0rlM47OsTU/+WelXYkJ7/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=8EIjXBTFwo3TZkikFRPHlGB0XH/gkzq/yLJpYS164LE=;
	b=TJkUHUKJaCfhGr7/kbbFlCUaDKGFGrXw1aF6QRa2XDXccxyVCWlVm0LhjDNEXulgnCOd
	 dD3ZBvnSeeUExtko3oY/9iFI6dz4yAMfQFfhoXXHL8o2xj9ikULe7DZBisay3qAd74VW+
	 f3OYhANzsxs06mDI4GdZUQ34c8GboAnFklmJS1W/2lAmeh+BiLz219pw6GjtsN1EzCG8x
	 wdoJsGteGmHITmA53noHD1TeBqKDo72ATphcnYsVygGldSBhteMIJpj+g2oIngWlk5Mo5
	 kIltqct7IEPdDksIfCj+isoY6M71m6jLHxP/bQi2m9QzPnefVDkZ0lsnfgHJ2/1wkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpwbYWTF;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D363606A32D
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 12:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D363606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpwbYWTF
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8ddcf080ac9so484525b3a.2
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 04:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389092; x=1796993892; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8EIjXBTFwo3TZkikFRPHlGB0XH/gkzq/yLJpYS164LE=;
        b=gpwbYWTFmVSNtUiyJznnqeH3BKzJAQeSL6sanBGTitAhxiVZzGAFxYBy1e+QALjSae
         I2dloek6pRVZV4+lRZ/28+YBrBOmrBclIBRA9uJijA9enxSixzi1tmVI13CUZEf4wczF
         m/b+B1dyOv3qgXPbrNT4+yIYk2WzKY/41kgGZUbbE1RiR/rCE4P3p+Que6dzQQgSQtxP
         zmUV4mdpP19/Txc5paPT21kBz26u7yO0wNUCP7S9Qv/RZU3eaxXAXQFI6RWlyKNNNXan
         i/aNuV4dIzu/w1H0JgfVXryP3wjDLmWTcWELzVEP4Ls6fF35hkJaLNhc+wJD1k6Tx+jV
         fjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389092; x=1796993892;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8EIjXBTFwo3TZkikFRPHlGB0XH/gkzq/yLJpYS164LE=;
        b=wdgWCJwXaXDUw0bbUErHiKJ5HWAtVeuTB8W64UC3oASzm0BvBreEmXvsHWyM3YMh1N
         isgT9miYn3y6wCcKzzAebhAztOFA8j7gAIhC+Wsz6x+++EwqnBaN0nhU8H4mMhlw2Fmn
         MyHnVAdYA0KVhETFfEdGYVo8zmApPkqSKfFY/paYYVeVTLdoez2EdNiOLQgmM4Soj4Tl
         mtFHKveAEnWHDOlzqd3qDzfwUYgGewymnPpnrlytWhgWaY4hFPYZf7n7f3z3fts1novE
         66tN9ttnHSYVuCOxIgCzw+1fk4tYcGLNRSCtZu1d8QIIqFdrzvgouDE/Yeld8STFiLOb
         e/oQ==
X-Gm-Message-State: APuU4Z/LuKrrxd3zfl6dEG+O5f19Mstwh/LHb51Kh+M2btNYgBZnhscm
	Q1zHKL+uRiATgV3QIqQCKEjfC8AklJ11M/XMlEzqdjiFn1zo53ksCe/EMkdmmQ==
X-Gm-Gg: AZFdTZdhJleFPovAZH4fVHG9/CIjoh5BBVVFPkuBli7q5Gq20vmcnvP69w7sX5iaj7/
	SFN3AqdmAAF3MfurpGe3Xq3gKGe2dTxxKpj8JMyiwPPkXCJv16WnU5FUb3n2cRF+Vlol5agkSBK
	apYOE7D89DZf/5snC2GazYUI3p7NHvrJys+7kTzcf+3TZCbRsOx/yNXBAsF6ANkgzfJMwXz4aER
	Ubhmw1iaIFkCJePa7CjgTHvONFVc6VNQLv2L9hc0lInsg9pvikUzAqoOZrQ7VlFZVABZFhPOxT9
	0NGSg23mcCF8/vxB/ffDnN0XOhfYFRpspAtZpHjVoge09a5qbWo/VdC62FaEeHAN4zF5UfO86p7
	yS1ju5AtswwiT2hLH1Xd0OQ4fH31zLcLsoGHw2TaY2IMNjD9Qb3WSsdqkpnwvV4oiXP8x6LQoCZ
	y15uqeXjvic/yBZtdlLd1S6WNhCBWNxZGN8rTOVxq1aka2/hq2r55rcC3VnDEwxRO6XJOq+073G
	jBeluh4KiKE60tuhVBvC45fGiOWMcii0uNpWU1kFSx5WcRgn+u45zmiXXNgAXrkEYSyDNQ1RSEj
	+6qEDtOXICH+xi5k3A7tq6xblUbbMg4mLm9LALGT8M4wE/JUbbcWPg==
X-Received: by 2002:a05:6a00:b4d:b0:878:38af:1970 with SMTP id d2e1a72fcca58-8de2ecb2eeamr1880931b3a.60.1796389092201;
        Fri, 04 Dec 2026 04:58:12 -0800 (PST)
Received: from [127.0.0.1] ([4.149.246.120])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db3470sm1505691b3a.33.2026.12.04.04.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:58:11 -0800 (PST)
Message-Id: <pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 12:58:06 +0000
Subject: [PATCH v6 0/4] status: report when submodule URLs are out of sync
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
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

When a submodule URL changes in .gitmodules, the URL cached in the
superproject's .git/config can remain stale. This change makes git status
report the mismatch and suggest git submodule sync.

Relative URLs are resolved as git submodule sync resolves them. For
populated submodules, the check follows the remote that git submodule sync
would update. Local remote customizations are respected so the advice does
not suggest overwriting them.

The warning is written to standard error for long, short, and porcelain
formats, follows pathspecs, and is suppressed by --ignore-submodules=all.

Closes gitgitgadget/git#565

Alessio Attilio (4):
  submodule: share repository-aware URL resolution
  status: warn about submodule URL mismatches
  status: preserve customized submodule remotes
  status: test submodule URL warnings

 Documentation/git-status.adoc |  12 +++
 builtin/commit.c              |   1 +
 builtin/submodule--helper.c   |  60 ++-------------
 submodule.c                   |  45 +++++++++++
 submodule.h                   |  12 +++
 t/t7508-status.sh             | 121 ++++++++++++++++++++++++++++++
 wt-status.c                   | 136 ++++++++++++++++++++++++++++++++++
 wt-status.h                   |   1 +
 8 files changed, 335 insertions(+), 53 deletions(-)


base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2509%2Fkairosci%2Ftopic%2Fstatus-submodule-url-sync-v6
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2509/kairosci/topic/status-submodule-url-sync-v6
Pull-Request: https://github.com/git/git/pull/2509

Range-diff vs v5:

 1:  35d9d09ebe = 1:  35d9d09ebe submodule: share repository-aware URL resolution
 2:  6db7dc9415 ! 2:  123289e0f9 status: warn about submodule URL mismatches
     @@ Metadata
       ## Commit message ##
          status: warn about submodule URL mismatches
      
     -    When a user changes a URL in .gitmodules, the cached URL in .git/config
     -    can remain stale and status looks clean. Compare active declarations
     -    with cached URLs while printing status; honor pathspec and ignore options.
     +    When a user changes a URL in .gitmodules, the cached URL in
     +    .git/config can remain stale. Compare the URL declared in
     +    .gitmodules with the cached superproject URL, then compare both
     +    against the submodule's selected remote URL. Warn only when the
     +    submodule remote matches neither URL, since that indicates syncing
     +    will not overwrite a local customization.
     +
     +    Emit the warning on standard error for long, short, and porcelain
     +    status formats. Respect pathspecs and suppress the warning when
     +    submodules are ignored.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
      
 3:  d80542df12 = 3:  69aed73e23 status: preserve customized submodule remotes
 4:  ec282a2a6c = 4:  bceb173f58 status: test submodule URL warnings

-- 
gitgitgadget
