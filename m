Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740147;
	b=s4lm7rXmYmvYg+psNZO0RErle/U2kd7W+nk/SWCiNY4A0p1Cc80zAXDNA/LaCJ3BXwqY
	 SaU5kC37EvJpffY2In5aGuISd5K4G68p3kIrpJ5vtnR2N/iIshv6dV3VoKG2jqaEpSCDe
	 KEfvfSJpLSHQ8p4PzrTGopvU0DFFFWncx0bdmZHqEBD9hvX12Y7iDmI6W56P6Ln35UJpM
	 kiPogfz+Swo+v5xszl2L+3RzP8SHfPjnNXLJxtTbnG6IScfZzgW+uDTdTR0hY8JThdS0D
	 my+8n7HihB+YXQXUXIeSzAfXNl0WyIQ081xtU48njC0r6vY/it9G8S4wG8g6Oajc7xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=uBM9Fc7siE0/g+XsjCz3Fb8VjID0odOTQyeVUYtoehs=;
	b=BAaDn8GVviRtav8+rQMC1u3ihosB7cuT47I/c/cHkBilMexVvt8cARSmX66mQgZMpCEM
	 SF+8DmKTBrEy2xlXsRAE7BHvenO9csKYvp1Cb1lvHzTFls2mv2KpvJReRpAMITQ1vk0jU
	 hmsSbE1zjt31HT1KNyizdiM0A3+ddwIlZ9XEk/SyeefBFpp5Kc2BaPSUjVX2jEei2Av9g
	 JBpHzey82UHKXRDoG6EK6dasfpM9CVWHbX6tGl7PKE2Ry7akH+rwfQCy9o3GrqfniiYCI
	 HDIAUcXh0uGV9eD3PmOmTDtgXJqabCgo/xs75bY0ddQsZwUPUq8RGCtda10tanbecmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kd6i2/Dr";
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261F2606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd6i2/Dr
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db35e7953so2622277d50.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740146; x=1798344946; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uBM9Fc7siE0/g+XsjCz3Fb8VjID0odOTQyeVUYtoehs=;
        b=Kd6i2/Dr6noqB2XVc5QndP0KgP6nVcyBFVmxrbF7WqLDVn9iI1qSbLaiYTlT5j/K12
         Y0ohRLxjI/DcKJ2hrtF0p0cMdNOjwvF80cBGuO3DkH24TWcrX1MGtFfzSKjaOmUkFYzO
         4L0uMiHnr860wmluNFSUCfWUBxRvqKHXbYR8vs5U9IQxu+dJg9WrqydlFAgM2qv5b5oZ
         9JOLjhU4xtp69/VujQ08jSQewhni6r8Q0bhfPr1N5mFeR+0YOB+jJxgl2dz5ufFTuaVm
         MEE0bfYZt5VDH9508ErxhXAJJ/Jccq2MMXFjwe5ATCETyGMVy9SVVn0nVVEmZNcdJD8r
         Qilg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740146; x=1798344946;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBM9Fc7siE0/g+XsjCz3Fb8VjID0odOTQyeVUYtoehs=;
        b=Jc3AeIKBqlEVfYSW/DD4Wq+bIKhnaq2Tt/j9Os0tmJLN0ScCcni/2UWek6kHiNF2ps
         1mVNNKcpVPMZTrcw2JtB4G2ynV6MtHx2/7QeLBzcAPsWmdlSzP/mL6a8d2MRqB9lqr4h
         4RaEgaLif+X+VCx3A8/bLThnqScm1YCedy49F6UqWrxfV0Kvqg3PBfUxyDQ8lDRHQM2j
         oZ7YXOQdlFc3uUNw/1AALpZ/a40poxp4ljMfYWah4xIe40DCNAZzAkB3V/XkfY533XeP
         QrsMuMcwN+IirMtvRgZkd/A4Nxi2ALFtAvqbLsdpjMcbj2ZpWKSioZT5UBq/HZLuzwPU
         SyUQ==
X-Gm-Message-State: AB4q+uEJxgDl7PmtytwYAS4n+80KrqVwzReqlkbgOfP84V5zarNQLtlP
	+1uliM5nwgeqfG9NW8YrlX37PqUa7W3+z1wYpxRa4f/4Hvv5/cMqIl0G0cpKCqmV
X-Gm-Gg: AZFdTZedrd22dc0zfLVyXIUQXRtPCvcoiivVT0cDliycUHOPgHyj6kr0P9abWTfVngM
	95LrrX4+AkMYDZbDZ116uqvqQ7CCeM9nSDLVDGiXuQbuWsKNW0nthJ0ym5dlAoXRLFv7XOb/lTX
	KnmGdMkKQ2KH1TQyY5/kYOWq2a8QA3fzoXBEg6Ygo++lISbVIfHrhNTUKfyTTVKp7Jpbbjh49bl
	3HscNvHjDA7xaxYtOcZu+dzslaNL7pt1+pxdITZPAq59+HKt+7NrJQbQ8aONTGpfGOVsoB5A0xG
	5IpWRpHWi8TE9Z9mlFMSq5ykjT5yiaR34zWCp9tIDeKCAtg1CRxHUQkU1r+mPXoOodev5Os9h8H
	2pyb/EjE0Mcyvbe2wvitN0M/6bfLxnJjHHrant6EfrTNvYZRgUver69kRBAJIDRrvqNf31Yp78l
	FzaeIg/Q+LEQSmEN3GCpZpcpIJ5MlmkZO7qRfvdOq5kDCI0PtsjAehSUL3ebGAb0XgLIOa8KTQw
	+swwV+a6gqcP201xWam3eWt7FC6TV8+49krpbHXK29gv/Cjib604DqgMAgG+meWLUnEcI98wDdl
	WHEjf+BvC7PanzitveRmbObhF7hbbMdGh76xSkY5ea6yB5G6otyuZQ==
X-Received: by 2002:a05:690e:120e:b0:67d:b3db:c88e with SMTP id 956f58d0204a3-681d9f22040mr992589d50.61.1797740146285;
        Sat, 19 Dec 2026 20:15:46 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm1321108d50.15.2026.12.19.20.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:45 -0800 (PST)
Message-Id: <9bd11232783322eeb89ac6a32a50770628b3f64f.1797740129.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:28 +0000
Subject: [PATCH 6/7] RelNotes: add missing full stops in the 2.98 release
 notes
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
Cc: Elijah Newren <newren@gmail.com>,
    Elijah Newren <newren@gmail.com>

From: Elijah Newren <newren@gmail.com>

Three entries lack the final full stop used by the surrounding prose.
Add the missing punctuation.

Signed-off-by: Elijah Newren <newren@gmail.com>
---
 Documentation/RelNotes/2.98.0.adoc | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/RelNotes/2.98.0.adoc b/Documentation/RelNotes/2.98.0.adoc
index 1e58169750..accc3617a0 100644
--- a/Documentation/RelNotes/2.98.0.adoc
+++ b/Documentation/RelNotes/2.98.0.adoc
@@ -393,7 +393,7 @@ Performance, Internal Implementation, Development Support etc.
  * The requirement for a 'SYNOPSIS' section in section 7 manual pages
    has been relaxed by updating the linter script, and dummy
    'SYNOPSIS' sections from existing section 7 documentation have been
-   removed to improve the rendered output
+   removed to improve the rendered output.
 
  * A test script (t0450) has been updated to use the test_path_is_file
    and test_path_is_missing helper functions, which provides better
@@ -609,7 +609,7 @@ Performance, Internal Implementation, Development Support etc.
  * The 'SubmittingPatches' document has been updated to discourage the
    anti-pattern of adding a failing test in one commit and fixing it in
    a subsequent one, advising contributors to combine the test and fix
-   into a single commit for easier review
+   into a single commit for easier review.
 
  * The object database alternate iteration code has been updated to avoid
    listing the repository's own refs as alternate refs.  This fixes a
@@ -875,7 +875,7 @@ Fixes since v2.56
    the delta base cache, which could lead to data corruption when a
    newly allocated packfile happened to reuse the same memory address.
    The cache eviction logic has been updated to remove these stale
-   entries upon closing a pack
+   entries upon closing a pack.
    (merge 8d596ea8e7 ps/packfile-stale-delta-base-cache-fix later to maint).
 
  * A boundary check in 'git fsck' against the big file threshold has
-- 
gitgitgadget

