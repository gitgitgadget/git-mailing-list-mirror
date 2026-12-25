Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178194;
	b=jyzQy040BXC9bpPUpZcezTwdpEdRmr2aPr52WKBn7qaMj+HzeR9QUn59Y4STiHDInUFT
	 I8yvCpnFukbWS7i+WM3xFgE2++KkAJQcyFA1Vl0gij5KWAvOh8OBVStJai63PZyMzRCSK
	 aHiKLc8MTcVKtPK1gga40SStThs4cmdCYemEFGER2v63aceC8DiHq1U9+8wiE1TYLZGIl
	 7Ke4f/kH8PTXa6ukJ9H4PY+Cdz7bjisW/c/DphNH3kcLMX6z9t6aGKuf02r/gwBKsN/u1
	 4X3IkgZACROJvB1tCTLQwWTn/PMosCvMDwHm62hBncdXaRr3hbJ8J9FCbYpgd8Rl1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=OKdaDzLHIP3ZHU0Qhrv5AzaN1xeG16fiP8Do9rP06V0=;
	b=fCjs14k6NDg1rBpHKyJyHl0R83R7SwRpdZWCkkkjCVgxviWnmK7NbL9y6d+z0fDbvtY2
	 LwgolVlHN4XwWpmAq5abUrLYDpg72wurp3RuWWrXf9jdKrD0CvEYGq3L/dD75MOdENXDS
	 Fpw/CyuwdGjYWATgKSd7TmhWcx4AZhF7ANlOmVAjZw+XDXobdE4XtBl6yMGwP/CUf73B4
	 SOGCdbCav2Ovsb8bxf35XuNW08IP1R09wW3e5hV+AhQ/M2fs71VGCW8hbMTDmBKk7q885
	 nBrPV5AxHpuYfqYkdEx/fL5X3Sa+lRTMuhvhRVToCzrhVQrOCyxLZqVyoX+XbC+iGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldHzUPfm;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35311606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 05:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35311606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldHzUPfm
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866668b9765so1552446a34.3
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 21:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798178193; x=1798782993; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OKdaDzLHIP3ZHU0Qhrv5AzaN1xeG16fiP8Do9rP06V0=;
        b=ldHzUPfmeEgZWIss6Q7qtwR0MoS/d2NlWnze/opampJ6nJggopeFRQwLnYZGdI6JwQ
         Om7ZDw7Tn7VoQUDKY8Bk9Rz9iAB2yMnsClTz90tVsZpfqJgFeLloGQLQTt2PRVlJZfBe
         qyi5E963LfIttSlOeD775UvXAhpp0FcGcXPmSnPrfRtVhmApZZpIDjRZc2PE8qX2RG2i
         1z7bAX7ugJ+9FQFAs/5Fntd8bJU+FoM1bUxIEMZKgQSnYSmNg01VL3OmWsm03LYgrmJM
         4mBtKo9fYFWPhd+vuJL694fb7Mp8OJLaUT5tghbF1DdFP84bGIuU5Yu54srK8U0b8bTj
         YszA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178193; x=1798782993;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKdaDzLHIP3ZHU0Qhrv5AzaN1xeG16fiP8Do9rP06V0=;
        b=LYkfvojTdPX+jYF7O0nKSsj9Nr8Eo8LIEjZNidHKvmY2np/vcSmUadHOZ1KZugjp2n
         yGd5q5xcR4bWsOn+hoJdEgjFZ65VSFvhdPOCPMq9nj5aNiubHea+TddsGnAYo9y0ELX8
         eDD5EGK5E4ly+9Ft7dAU4eNAaRiKp4hcewkpsp1XITdx9xn6hVRla3GH8DgSmXVKi1Pd
         UFlnQc/xfa/WLCZ0mNKrB2LwIeZnrIWnefmVp4QdNX3NnKw4ps7pXaRYPAAmL4HpsYG5
         ODFyWPa00vQifQyx1WDat8ARUaB3L6SblG4toYn8Bty1dSjYLHLJfBMTuhQSMwQPlfT6
         5ocA==
X-Gm-Message-State: AB4q+uEqrH/Kl5c7oQUEA/EQLc3eh6yGmvbUL2DhooxYskspStl5m2+J
	Oq6waOCGImOTXLLORO2uvaWuqt2WCkTvXInRtggg/NZoE2v3uvTW9m+uI2XjzA==
X-Gm-Gg: AZFdTZet8lxAKylG6AGCrztdPU7HKjCIfHr4FX7WExLsSyYb9GXSA88BqCCEC2QtF7+
	vaNNq7NgyNDI6TzrbASXvfUu1XbpQ7V1Hq7n5Efz1i1lNHEFdx2dDjGevMRnO5Mv0ogDrI7WCcN
	hENxc1l7IDXZZXWrWCZAiCXLVVe6S8MBBtl4RhiiK5+DAW0U31QhoQAFURmKU7VPjrQhniEcNKo
	VWBiqmEEGewbLilf3lUK4xPj7svxOTXr3mEmT4+ehGCV8LM5DCgXoITg/cVN3zjWt35ATm1US3w
	TK7D7bc67X3mP/xifHlM/W+73h8UiPclEkNeMO5OoZBvy/r2G4z+DO24rF4M8XaG0CYUOg18bEP
	Gx9f5/YGKeRxfQ4/CHYQZ9LeyAhj1FNEPWAaRYz0YJ/SfxcbX04v5VlN5ftZLjeHuoReTOtD0y6
	6cb2u9uxoe4BKCfieR+vAKyluBuHVDB2GKAJBGymx0j4AfSN9rvPC/X1kl+76iZpbwbVkOaohQA
	caedGsaCamhMwNB+Lj8gUhzvyBMq/j1kC235/tXJbKROJUeRnGug8h+0XV/tinqVKpZX3WnfvFg
	31qRgZtMgk7sqB4gnIQyA+S0doA/zyGQ3f6ggcTui5glSNrSlgs=
X-Received: by 2002:a4a:ee06:0:b0:728:559:c802 with SMTP id 006d021491bc7-73ac40fac10mr7831811eaf.29.1798178192980;
        Thu, 24 Dec 2026 21:56:32 -0800 (PST)
Received: from [127.0.0.1] ([9.234.23.69])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665a34eb0csm16610694a34.11.2026.12.24.21.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:56:31 -0800 (PST)
Message-Id: <pull.2384.v2.git.1798178190192.gitgitgadget@gmail.com>
In-Reply-To: <pull.2384.git.1797865631248.gitgitgadget@gmail.com>
References: <pull.2384.git.1797865631248.gitgitgadget@gmail.com>
From: "Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 05:56:30 +0000
Subject: [PATCH v2] MyFirstContribution: fix check-docs errors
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
Cc: Aaron Fareed <aaron.fareed@gmail.com>,
    Aaron Fareed <aaron.fareed@gmail.com>

From: Aaron Fareed <aaron.fareed@gmail.com>

Following the "Adding Documentation" section verbatim causes
'make check-docs' to fail.

'Documentation/lint-manpages.sh' requires every built-in command
to appear in 'command-list.txt', causing 'make check-docs' to fail
with 'no link: git-psuh' until the reader updates 'command-list.txt'
in the following section. Register 'git-psuh.adoc' : 1, in
'Documentation/meson.build' so 'lint-docs-meson' passes.

Signed-off-by: Aaron Fareed <aaron.fareed@gmail.com>
---
    MyFirstContribution: fix check-docs errors
    
    dropping the 'OUTPUT -> EXAMPLES' change and updating the 'NOTE' and
    commit message for 'Documentation/meson.build'. Also changing the
    quotations from Markdown to plaintext by using single quotations (' ')
    as per guidelines.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2384%2Faaron-fareed%2Ffix-myfirstcontribution-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2384/aaron-fareed/fix-myfirstcontribution-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2384

Range-diff vs v1:

 1:  bd8e5a4852 ! 1:  506ee8cfb3 MyFirstContribution: fix check-docs errors
     @@ Commit message
          MyFirstContribution: fix check-docs errors
      
          Following the "Adding Documentation" section verbatim causes
     -    `make check-docs` to fail in two ways:
     +    'make check-docs' to fail.
      
     -    1. The boilerplate manpage template uses an `OUTPUT` section header,
     -       which is rejected by `Documentation/lint-man-section-order.perl`.
     -       Replace `OUTPUT` with the standard `EXAMPLES` section.
     -
     -    2. `Documentation/lint-manpages.sh` requires every built-in command
     -       to appear in `command-list.txt`, causing `make check-docs` to fail
     -       with `no link: git-psuh` until the reader updates `command-list.txt`
     -       in the following section. Add a note explaining this so readers are
     -       not confused by the expected failure.
     +    'Documentation/lint-manpages.sh' requires every built-in command
     +    to appear in 'command-list.txt', causing 'make check-docs' to fail
     +    with 'no link: git-psuh' until the reader updates 'command-list.txt'
     +    in the following section. Register 'git-psuh.adoc' : 1, in
     +    'Documentation/meson.build' so 'lint-docs-meson' passes.
      
          Signed-off-by: Aaron Fareed <aaron.fareed@gmail.com>
      
       ## Documentation/MyFirstContribution.adoc ##
     -@@ Documentation/MyFirstContribution.adoc: OPTIONS[[OPTIONS]]
     - ------------------
     - ...
     - 
     --OUTPUT
     --------
     -+EXAMPLES
     -+--------
     - ...
     - 
     - GIT
      @@ Documentation/MyFirstContribution.adoc: You can also check that the documentation coverage is good (that is, the project
       sees that your command has been implemented as well as documented) by running
       `make check-docs` from the top-level.
       
     -+NOTE: `make check-docs` also checks that the command is listed in
     -+`command-list.txt`, so it will report `no link: git-psuh` until you
     -+add `git-psuh` to `command-list.txt` in the next section.
     ++NOTE: Open `command-list.txt` and add `git-psuh` alphabetically above
     ++`git-pull` with `mainporcelain` and `info` attributes so it appears in `git help git`
     ++and `git help -a` and clears the `no link: git-psuh` check. After doing so, open
     ++`Documentation/meson.build` and register `'git-psuh.adoc' : 1, in the manpages dictionary
     ++so `lint-docs-meson` passes.
      +
       Go ahead and commit your new documentation change.
       


 Documentation/MyFirstContribution.adoc | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/MyFirstContribution.adoc b/Documentation/MyFirstContribution.adoc
index 6603c7127b..4a0d382b63 100644
--- a/Documentation/MyFirstContribution.adoc
+++ b/Documentation/MyFirstContribution.adoc
@@ -557,6 +557,12 @@ You can also check that the documentation coverage is good (that is, the project
 sees that your command has been implemented as well as documented) by running
 `make check-docs` from the top-level.
 
+NOTE: Open `command-list.txt` and add `git-psuh` alphabetically above
+`git-pull` with `mainporcelain` and `info` attributes so it appears in `git help git`
+and `git help -a` and clears the `no link: git-psuh` check. After doing so, open
+`Documentation/meson.build` and register `'git-psuh.adoc' : 1, in the manpages dictionary
+so `lint-docs-meson` passes.
+
 Go ahead and commit your new documentation change.
 
 [[add-usage]]

base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
-- 
gitgitgadget
