Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798401;
	b=Vrorw+EWHtqPQhg0NwSZxWkZKUr51WCdsTLdxr0kou0Awbdtw9GVeFh5942yvn+cFUJC
	 yf13/ldaCLFk7cWbY0GWDEkRhcig0mVyA4W5FmwBdWt6pz1XMwibJRMnWTnMAh3cXiFUm
	 tFm+ZWYVt2Kl2U8wrH1NsdVGOd5OvbJ2MoLPtcIzC8iP6yKBJ95Y8iZlhcbFnE3asfx/O
	 /SGVsn9xatG6KL9AXqyVuL6QYodzlh/nAb59hPCuAzR3HDtxYgO+D3CXZj8Oc5CsjVOOC
	 FXCZ1ttacPQ3lq5xvRQvXFPzj3fdaVZk/0j2wqhUq5CDsN0y3lt6Ndt7sALU6PyB55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zCGgUVjxmSOrm1XfvhPbKNGGqRbak+u2mnKptoQxy9g=;
	b=B/rYzym9pBf03SyO3DhwC1Awu4jUMtKw6K7XuCxSFvRHaa20ELJUkIqXT6vFO+y9KzOW
	 i+VKuckyhb+FUWNIQEXKwT0/s6ah8taGvmV2fdNpYxMCPTIYhLdkgCKCKdrWGGQrBC9+K
	 LVtQnoRABUA1vFH8WnXT4DjIzG9YYIWHdRpfJ/NJXHxryRnpDIRYRMnB69qfMhkskuvS6
	 zPQs6SvxDOT8NGG1j7aGEHADaNnU3Y8JJg5Chi500RZtqPTyKx/NkWKNktKWB7ra+DiuF
	 znQ4jqlIKeURvlzkWPvQtDeT6hB1FWRZP6UYO5FZGeqHZH9r0nBmKW07G8Lvp6cBs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfPrWAhF;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61851606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 10:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61851606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfPrWAhF
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce28383aso5320456f8f.1
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 02:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798400; x=1799403200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCGgUVjxmSOrm1XfvhPbKNGGqRbak+u2mnKptoQxy9g=;
        b=gfPrWAhFEN8G+qVRfSVcpC7JaRQdw9QcLn7RQ4NGlahnLhIfLMVe7IbWxV2ZBolqIw
         ZgXJO+zWn2ea8yZYOJTFdm9IYbMB+ECp0DuAWa7AgD3jTfaMeyGEUtlraiypdQRt71lU
         NnyNGjdISh+xN7bGa9TamZZcVv/ErL8Ghnz77lqx9qYq0M6RbPA8rHhg/iBWEDevJrRs
         9yP9geP8P3hb0LNggWXuhzodsQbr8TEe8kF5nfbMskHlFG59S80iMC/3GxENuuB4a8s3
         LDDmmZ3BhgffYZJVL65ykMvcjO0pdmLImULvzLlk8xoFN/t823fF3K5YX1JghEREk5IT
         uLhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798400; x=1799403200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCGgUVjxmSOrm1XfvhPbKNGGqRbak+u2mnKptoQxy9g=;
        b=XRz2og+ivw4aY+Yd6/dzHjEgXm/rk3s997Ottc6D8U8uSf9c+iq1aXD7WIUeVCMHz4
         rXDGXL2YVnb2BCExZqyXvhnTnVjcZGQkDe1W4w1rEh0H/qDj3Q7Jb7KatuU13rRs7VxV
         55rwAj+NJ/A+UGbvITCiiiLfUVQxzqwLUJpCGR6yBkAbaFUUo8xufJLkOHYL/Go7VVb+
         M5RlleUwIfjOh13uwkidIKPAfoupufDq5SthEgqgTp/X1RZnQKTSg0Q4ilmaonPrVU4K
         OPjzEjC7XnNus3yWSsthRhuSpRekOHgIFOFyBwKWJJ7WiPoGLeX/m9QE8jkukLjFd+gO
         k6mg==
X-Gm-Message-State: AB4q+uFzt5yqhLIt8Low0izqoxaevZoqZZI0JNbp7D58Yyr+wrqwUjRr
	UIWzuvOtDGJmJj7J5e0WsSSxTEgXgukjhn9ksfjEEZpfUr5+OZMYYl+Z2jFIaq6rcWc=
X-Gm-Gg: AZFdTZe9lYfMpUUa9W1u4/fTO/zSTCpm0SSZzH/NwrnVOC9kOlkoofrmnSdI65b/mJY
	T9spIlim9JlUtdOBIsCaDexfr4dKQOn3UFWrxGvrZv6X61NvcFLfrC8vFvFRtQQt9el/BAZs6uB
	ZZOwM3gfKnUpIf2XsG83m7/YeifWKmHnbxC1iq6Z18xpr1g4aKLJSMv7zgSBq7y4CgNEfmggr1P
	anX7hisZPCPDmv4vkaApiFKzxanygntxodxcStfLeRAwP2MlheTYzFkTvBvD1M4K9iuOi7Ch8+C
	HDOvjiX0eeN33AS6z+oUbHhvRSg1cpQnX2alKQA6xNo9d6v3yOSQgjf6+PbCvxRIPvifWLVpQvP
	PeaELL0Cl9qfrYsyauSCCmgamZUrF7GxpR5nAOqeoMXfof195wd3AUj78Wryitng9rlo5nsB5o4
	5h+DKKDkbNySjAgpvO6jZDTmXOlGE+xvfRSlPWrBQX5JPI1mz1Pvci0E849clmf5i798/SWtiNM
	fDAQH23LKxaAjXBYB620+p/Hw+kvBQ1Elj0rrPGEX63z51R0Wpn7hPIFY2nTgyGINCsxnjgIRdY
	EAV2zO+Q/NZcHrG/Za+khbJO476aC4+HVE1p82ztB20t+GMvCqCyds6rveZlvZmbWfuMgyWshmy
	MPRzh/NvXebM8fSgTiqBlzTEDyQVLfCZB5stqxvBd8Bo=
X-Received: by 2002:a05:600c:4e43:b0:4bf:4e0a:b563 with SMTP id 5b1f17b1804b1-4bf4e0ab737mr14895755e9.23.1798798399681;
        Fri, 01 Jan 2027 02:13:19 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm29118271f8f.22.2027.01.01.02.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:13:19 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: git@vger.kernel.org
Cc: Julia Evans <julia@jvns.ca>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>
Subject: [PATCH 2/2] doc: don't claim that guessing implies --track
Date: Fri,  1 Jan 2027 10:12:55 +0000
Message-ID: <04ba3a2e19bb1993b879ae80ff66eb4699fff7b1.1798797975.git.andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <cover.1798797975.git.andy.koppe@gmail.com>
References: <cover.1798797975.git.andy.koppe@gmail.com>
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

The documentation of "checkout", "switch" and "worktree add" says that
guessing a branch from a remote-tracking branch of the same name is
equivalent to creating it with --track. However, --track would override
branch.autoSetupMerge, whereas guessing respects it.

Guessing has worked like that since it was introduced in 70c9ac2f19
(DWIM "git checkout frotz" to "git checkout -b frotz origin/frotz",
2009-10-18), so correct the documentation rather than the code, by
dropping --track. The upstream is still set by default, as for any
branch created from a remote-tracking branch.

Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
---
 Documentation/git-checkout.adoc | 4 ++--
 Documentation/git-switch.adoc   | 2 +-
 Documentation/git-worktree.adoc | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/git-checkout.adoc b/Documentation/git-checkout.adoc
index 66dd2653cc..66f330d34f 100644
--- a/Documentation/git-checkout.adoc
+++ b/Documentation/git-checkout.adoc
@@ -42,7 +42,7 @@ exactly one remote (call it _<remote>_) with a matching name and
 `--no-guess` is not specified, treat as equivalent to
 +
 ------------
-$ git checkout -b <branch> --track <remote>/<branch>
+$ git checkout -b <branch> <remote>/<branch>
 ------------
 +
 Running `git checkout` without specifying a branch has no effect except
@@ -189,7 +189,7 @@ explicitly give a name with `-b` in such a case.
 	matching name, treat as equivalent to
 +
 ------------
-$ git checkout -b <branch> --track <remote>/<branch>
+$ git checkout -b <branch> <remote>/<branch>
 ------------
 +
 If the branch exists in multiple remotes and one of them is named by
diff --git a/Documentation/git-switch.adoc b/Documentation/git-switch.adoc
index a0eee2ee59..d3e9ee8946 100644
--- a/Documentation/git-switch.adoc
+++ b/Documentation/git-switch.adoc
@@ -100,7 +100,7 @@ $ git switch _<new-branch>_
 	matching name, treat as equivalent to
 +
 ------------
-$ git switch -c <branch> --track <remote>/<branch>
+$ git switch -c <branch> <remote>/<branch>
 ------------
 +
 If the branch exists in multiple remotes and one of them is named by
diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index 36c93f388a..b0a0115094 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -76,7 +76,7 @@ exist a tracking branch in exactly one remote (call it _<remote>_)
 with a matching name, treat as equivalent to:
 +
 ------------
-$ git worktree add --track -b <branch> <path> <remote>/<branch>
+$ git worktree add -b <branch> <path> <remote>/<branch>
 ------------
 +
 If the branch exists in multiple remotes and one of them is named by
-- 
2.98.GIT

