Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243934;
	b=YRMJUXdmQb5lMUI+3CySTsz0+58E5Ntm591nifyes+djms2fzYZD3MwREerP7eiIWcpj
	 VwVjVJV/SnmNlMPEEOaev5efj8t425bIcOigeOKPuQFQAnysk0czfpzgVkeM1euQsY9sl
	 rBlDi6hN0KjRb7tEAcmt2CaQjbWL72XevbCVdYeR7qNK4hpH6cvxmQdRKDg8ugw1tnsic
	 Gs8UwVMHppIi6bul+x9cDFlKHhxf78hQGoLeFi4oa0oTuFaaIOgyNVZM0p2lq5Skuq+0H
	 SRx2quwDFXa+iHoaIwWLD2jbCDLHAEpSnPlp3QtMIUhXSipQEAvvMNgtIK00y6+DtnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=4p5KRJ1soWaTZ7+ru8qk0hqzmp/4o+zXaxU5/k1TKLY=;
	b=iaDEFiGhEexbwtNMF8LMD8IkJ7FikMDaPyLFe/ZjoCjRtkZObsgHRuVBRmV6+E8/VJtJ
	 mE1cdbOaUnYGj3YZY6sYzynkaACJT7tbQvhTj1T7268BHgIgnFHOnMD3TSfjontwC5Xxd
	 GJyUhqjrruskFd5ndohaQYq69uJEf3X3rL3M0mmYlBgC+UR2THH7iw0mt8jNoUU5802g8
	 89r4uNEzI8u1ZwbJNAnGzxZ9IKCgOZ1uBh6YOQNAM4yTY0qQ+ufWvZL+pdj7lWGLBvBE0
	 cjQAHFz0IenSyfeLoBAxq8vOtuenSGaZ0HGUparGiEticdHJbkNANSQLHfC3m3BPFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsY7U+8x;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E68606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E68606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsY7U+8x
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so2119892a91.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243933; x=1797848733; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4p5KRJ1soWaTZ7+ru8qk0hqzmp/4o+zXaxU5/k1TKLY=;
        b=BsY7U+8xdlQ2TVib99ZHia6mKpZzurRAzCrB9p9cyMly00vwKvUyk/hYdetcYCjYYv
         q22A9nwgyef5NaSjW3NgydLjigOHzHZZksZEUaE0J4xwK+rJNlTjNtb5YNsNu3+WSh9x
         Xb9dyEhdhJjfrm1EuoXSDhJVJG8QmzJoaojznJXmC2y9DF99wek1Adcg/mZ80QjJg6ST
         yE01kJMGhhFz38KRWZJBrtlrIepD0B1E/ltYBqsX0fUGmuu/nqdFdfnwjEQ9Afn4749P
         J47GaoxJh8IEV9s2lRKc2go/AUPeQiq+htSb2bbUetVtog0ke1GFR4o9wYH7vHT50Y+I
         n+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243933; x=1797848733;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4p5KRJ1soWaTZ7+ru8qk0hqzmp/4o+zXaxU5/k1TKLY=;
        b=sLjONT3K3w4fqofhKtvihUJmcRsK4vV0/tUb1HaGJHgtRBLiYYVAJncipBPOg+VMAw
         kJKuOBP1e3PKmZYkj5PxJ2KuloUupQD3CmbWwMMpX+EHKFb9WsXMPwyLD/jrpZFW84Bh
         N+f+BdMt/jf3k1LrT6rud2skwoCMxc0S+gRFCPu7L6OXsbHuxIyGMWbOHUBnDaUrVXDo
         JK3K3UPlKfjIgAJDAhoiQfE+Oy73Kp+D9iC5iTeqqpIGeOm77+diAGTya4RyEF3d6C0/
         E8HFVYGt5nf8K8ErldCjXc9XDFqWoI9nCrphiBt8Y/xP9T/lM2oFV7XaxJjmh6rqYkwh
         dXSQ==
X-Gm-Message-State: AB4q+uFopEW/84B9CPmhFuTFlg5YZjaeBxPuaqZuah1vYDO0fwuTmgA3
	nYUIHN5NuzJ0rYPj2j0GKHSZwGrSFuLORpVlu4Z6WQy+MnplH/WwszLS6sqCBQ==
X-Gm-Gg: AZFdTZeTAQsGc5ESFJUCrUTCMTR2+ikabwbqae6CZGAGro3l/Z3jTGhplX7R8GV1LvV
	0FwrYommUdz3jmAHWExfI4qe/ncjx2hU01y/5sscIZ79w4LHqtlaT4uShB0q1mH/IowtU5N19f4
	8l3dvZMkl3ywHixURVB0AVT9mxb9YAhdPkI6oA6oPU2BOJtChxsDBPEf3CGvUC9q3K1u2kJdg/H
	JP+Jfg0N+pi/blQIDQ1pnoMIo0/Q0dFM7Bi7NJbutuswZ+V1cI91s7ol1D6PTsPMGO8eYmjOMaz
	R+0dYX3NyzJvoPfixfFw6Ns/+Gxw/ahz8eJZymxmnMc/2XWn9xzI9PRln0Z0/FrDDMEauBl9blI
	f72HIlrskHI002f41Sglw+HkKPLioV//6GnGPn2OR1Zu9MeBg/LZR2qzAkfoJIzn6nRV3KLGwW6
	UzuBMm+oqi2NmGmCYaJ+uHma9KmXltJqLTBpYMvJRbw/9Elt9QmSn7qLukFp0ydTXOe/0cicvWd
	6E+joNSM+dEh96T27QDPSmr9olnCUwiQiLAX+l81VQPI7ecNZjJxTE+otYmuIHje7vPFpLXqXh6
	AQFEefg+FEK+zvUGI3fpSWNWA09BTy6HAp3/MaOBEn56CZkr+K6tUg==
X-Received: by 2002:a17:90a:d888:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b8ea026cadmr4183649a91.51.1797243933419;
        Mon, 14 Dec 2026 02:25:33 -0800 (PST)
Received: from [127.0.0.1] ([52.190.141.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5525713a91.4.2026.12.14.02.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:25:32 -0800 (PST)
Message-Id: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:25:28 +0000
Subject: [PATCH 0/4] rm: stage .gitmodules removal on --cached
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
Cc: Alessio Attilio <attilio.alessio@protonmail.com>

Currently, 'git rm --cached ' removes the gitlink from the index but leaves
'.gitmodules' untouched, because remove_path_from_gitmodules() modifies
'.gitmodules' in the working tree.

This series adds remove_path_from_gitmodules_in_index() to rewrite the
staged '.gitmodules' blob in the index without modifying the working tree
file, wires it into 'git rm --cached', and updates git-rm(1) and the test
suite accordingly.

Alessio Attilio (4):
  t7610: use update-index instead of rm --cached for submodules
  submodule: extract get_gitmodules_section_for_path() helper
  submodule: add remove_path_from_gitmodules_in_index()
  rm: stage .gitmodules removal on --cached

 Documentation/git-rm.adoc |   3 +-
 builtin/rm.c              |   9 +++-
 submodule.c               | 111 ++++++++++++++++++++++++++++++++++----
 submodule.h               |   2 +
 t/t3600-rm.sh             |   9 +++-
 t/t7610-mergetool.sh      |   8 +--
 6 files changed, 124 insertions(+), 18 deletions(-)


base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2365%2Faattilio%2Ffix%2Frm-cached-gitmodules-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2365/aattilio/fix/rm-cached-gitmodules-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2365
-- 
gitgitgadget
