Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023501;
	b=CKohDdWybR7C2oCYkklLCUHluyHBTtPcHD1rm714Y+4pMsLZ7m0RZvpT2qD5uQTgnW7S
	 3NGYCVoHnocTf9IetTkG9E7c32ycxohkKiE6GItM2Oay+PJR9dMcL6f6NxtZA3avVoKYq
	 JGjsBVZcOOnTyEHYFpa53h6763718BZEUWl6p4RyaWx/3NjoGWfTZFHPkeTIoT9kQ55cw
	 Wc+c/XLN4OGfUQFl7Q/SmNSpeCPTHdiyUOCZwrDJhDLrarNDFNauu1UwM7yJmPO8//e7V
	 I8o5J3FYHOynEPNey8OuiahtRseiV28ppZsZE5nil8DdVY53C1HU3AUC6tUktRTtTVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=SppvrjRABE0QKI+CkM3wX/Zvm1+oG59ElSfcHCDzGpM=;
	b=MlNfh8Ns1JtHit70M/slCNjg+OaD4qu5nhkAvwEE7E6wAJE9h04qDB4lK/B2t7HXibt4
	 2jF+76jBbGkxRUmTRSKPptq45GMJK8E2ZFRDMldBPvJY+zxhx0bb4AC7Dj73K7dgCT/Ek
	 c5N9LEUIE/9l7n2hQydi0Xoujhozeya6kSjJzD+guu4QVOYmY0yYo84DhFtIHlhDAcrYl
	 CBt9SJICcXDqrU0Rt0GSZJzrGnsQvuRQmUX9DVPSe4lSshXcZQbBOPG2hF4zDo1oKZ1U2
	 DTlRuuEAjM0xTXpBUKkHWl0BxKZxElbeFVenL3r9xOP7cAY86g+UrMPVtaQz62S743w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz81vbt1;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAFF606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 10:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz81vbt1
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923e1902276so13304456d6.1
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798023499; x=1798628299; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SppvrjRABE0QKI+CkM3wX/Zvm1+oG59ElSfcHCDzGpM=;
        b=Vz81vbt1kNg4YsmBaPVXW1b1/yAbOHWnhk71g1o5Y1OQFxKoGXufbrUZRCdlLvnPWs
         1ugume3GO6SUuWbPbd7HBHQ6TcPibaVAex0UqZUJmiFxrOO9S9pUy5r9rGNodIccpYYr
         RMjzhCI8DSRfhVqXe95spfGMXNOJytjlVhK+iSsqW7a9PvJC+2pqGSozk1puejpVD3WS
         l/BIR/78cWoHpjc5zudp1nVoK9KuN0EONQwLBODf9Ug2cH/FxlV0gdtgCzue7LFUVvms
         sbLDKBpYZOqAa+BnNMh5mnRJQ9AbaXkYY51gp8pDWrozOabAtrrRSFdo32JbL99vtUP4
         ltbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023499; x=1798628299;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SppvrjRABE0QKI+CkM3wX/Zvm1+oG59ElSfcHCDzGpM=;
        b=RMJjtgLkYOdLkIrD654JylnTFdnUJQpbHnnXW3vzAPL2QdKmvy3GKkRpsZwDSKrxiW
         NCYZYUkoecYsnVEJwH5q8cRB0eWCAKLh57xyHzvw+nhQG9TBZs+odnSORFnIqceNACBm
         avMH5hGgZwDw4nMutR+GypkBmvW32fzWETdsZTZ3tKBqFmwK49zJMsgt0PMrcT2bRM02
         p4z/SemkSyWbr87zwRY4NBsjiJOZk/PBxXhdC/5aE7Mp6LuCctYnXYOFhZqSpglRnQx1
         Gug2DTRC2W4xOkxonGEui+1QcPEbYuExy3NgXznUu2clh4adMWkNXQiVKiQ3RDncUxtU
         ZQHQ==
X-Gm-Message-State: AB4q+uEuotTvHLDDyDaTfM6xf0nEGfMjhFaqv6rKrNFJjj8cw65hV+4T
	54nuZKvoE2+s44XZPwwBxAHyRAGXNXTvzTxKeOYWAbGBEfJyExNaFnwSG3LYgg==
X-Gm-Gg: AZFdTZdYJhKCN5uAq71ZzymiVjahcDzew8EYiMqOqDX9eULF3uzXauUcP8cXDdA/nxR
	pZmowsh/JQeRS0kIaa3uf0nGPyuhv/6aDe4wkM/Zh6u8NPhwh2EEffxIu07R+T2d+lEgGEP+GnB
	NXrYfR7im7FL39mB21Waf09LD0XCwJo8W+3JbUWC9Ug9xJsUoBAbCvR4w5vFSSQWUG8z8xxuXoA
	plqHlWLIKMxJ/Ga5Bv71nSvI5Qu0ymDamR6VMglDrfivVMnc2jRBX7Ncl5UPkO5p2OYN3J7nVX3
	voM7HcK/6gdclbJ//iUMAQTXf+th2wYJTxlrLOemznoKw50xmBzFVmfMS1GkTFzgZql3VD1/AjR
	a7an8JoC1AW4WxYbTrHYvG/Vo71imqg3g3megS7wc6TZLHp0vIL8MWV9Yf2m1+s8E1nOzw9J2v8
	D9ED/bCjDAAVa/+Ro2z0fNkImvYcBYT8j2RWfNjZsN79bFYguKOEC4LarMT6MpvwoxtY9HpPnSh
	s1rg6rzcyrt9fim3DuhdZ6t/pHUGmLTepUskQjhtNsg+FkJDlOZ9K4Beu7lalEqjmys8Lk4sYiQ
	3JHyQqGlNABRjsz5Ld6ZkttDv9DUCgoUMBevvWNTKJr2gwnpQxn6xXte1GO8CXA/2w1O5svhwyo
	SeKrfUSeLho1WcPqbCh/Z
X-Received: by 2002:a05:6214:1250:b0:917:bfa7:2598 with SMTP id 6a1803df08f44-9249fc66c9amr91803306d6.18.1798023499500;
        Wed, 23 Dec 2026 02:58:19 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-41-210-138.compute-1.amazonaws.com. [3.41.210.138])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm104966226d6.3.2026.12.23.02.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:58:19 -0800 (PST)
Message-Id: <pull.2394.git.1798023498629.gitgitgadget@gmail.com>
From: "Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 10:58:18 +0000
Subject: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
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

When adding `git-psuh` to `command-list.txt`,
the tutorial requires spaces to align and separate attributes.

If tabs are used between `mainporcelain` and `info`, the build script treats
`mainporcelain<tab><tab>info`as one single category name, generating that
broken `#define` and redefining `CAT_mainporcelain`.

The example snippet in `MyFirstContribution.adoc` actually has two tabs
between mainporcelain and info even though the sentence right above it
tells you to use spaces.

Replace the tabs in the `git-psuh` example with spaces so it matches the
surrounding entries.

Signed-off-by: Aaron Fareed <aaron.fareed@gmail.com>
---
    MyFirstContribution: fix tabs in command-list.txt

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2394%2Faaron-fareed%2Fdoc-psuh-command-list-spaces-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2394/aaron-fareed/doc-psuh-command-list-spaces-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2394

 Documentation/MyFirstContribution.adoc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/MyFirstContribution.adoc b/Documentation/MyFirstContribution.adoc
index 6603c7127b..5029db0616 100644
--- a/Documentation/MyFirstContribution.adoc
+++ b/Documentation/MyFirstContribution.adoc
@@ -630,7 +630,7 @@ align and delineate them:
 
 ----
 git-prune-packed                        plumbingmanipulators
-git-psuh                                mainporcelain		info
+git-psuh                                mainporcelain           info
 git-pull                                mainporcelain           remote
 git-push                                mainporcelain           remote
 ----

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
