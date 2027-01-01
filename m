Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798389;
	b=WwYKAp5qcgTzQKhBjqS8YNlwytVo+X4lFKfk4Ct4URHl7ZrBMR3T/vlW0BKLnTSpqsiS
	 GDK8IpYqrKGS9/RPpG13TnJhnBOSC9cXs+ERFatajJP+5Z+J79q3KyFMuKbnL5VnSdn/z
	 ORkrR4mfqFzjyu2zaGopBsWlW4Zxtf6wnUjRSoBEcGPXdV1NSsmQ7Ti21uYkJcDyAmxDK
	 Ye9Q7vyIiwcu/d+k9ipVeYSJjE6AtYT2BSW6p3P4K1dXUdODsKeueZxYL0fXgWXgkAsre
	 XFm5hIX9MrXIyRw+OqcloBa5izLGOvSnFYN6C/Wxrf682UOGhvi5ykFXKe2Se1Ti5lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K5l5uuKX3dA/IieWz022b4gSnKOfW/Y4tJ1SSWhIZpw=;
	b=wjEtfZ9YAT9C/zczl0wuYzvT79KkDB/M61GfejbMCfI1TDvEk4+GxZLHww+IBGo8MVyp
	 prgC0McPSW8qESwZBgG+93u5qR9CtpcXxTzEvjz1jTot5T5prgI0HGlbL8S4pB0N0o582
	 89ebxhy/4ODVi8OT+bn9qoub8De6Wm4JW93NmTzD82OhC7v1BIrRCohRb4HeGRE8QOzIz
	 nBYKKONHcDQ8WvSxbhivEczdP/4j0bJoCoDb4j3FIV5J4AMxBFvXY7e+ws3TQmBrpFGfV
	 PMNuz3/7MY58rVHOOdU/IcjS/KJ/vh3axYrFnwLCtsanbc3owvOK/c+icLQ2w/2zKNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiXjWqxy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03E1606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiXjWqxy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5075624f8f.1
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 02:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798387; x=1799403187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K5l5uuKX3dA/IieWz022b4gSnKOfW/Y4tJ1SSWhIZpw=;
        b=yiXjWqxywLNwdxIpSHKtb9B3KBYxxr/le5iAX1ARtySgoXRaJkatT0umY+1Q+YfaVn
         +Ui6VJKmSbim8u3OiOrZWcO2C270naQWhkUCZztDziH1ScVjBTZiTrq1bSUk3iu1S6x1
         HRcwujUzcWVik0EAKOdCIGsrCL4oCg4ms3Z3bi9vThxiSKGtkSg3gvy1kyyD8CvbtuuJ
         NteOyopQgnXVIGTI00dG+em+v21/qZbxI6cj7yXsehK8vr8tz4pQPuiOL7kH4V56TwdU
         1RtnsW+Gw+m54GNW9XMAVCNgdhsdp1IlKUkrWRIQuy+tzaZq2wNafIZjHTGOwu6GqtiI
         l/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798387; x=1799403187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K5l5uuKX3dA/IieWz022b4gSnKOfW/Y4tJ1SSWhIZpw=;
        b=ATgYXxCq+MJPFDR94rqoRnAN29aXIGelYpcO4qpQuv9uThGbbQkLqcTc88nchqSame
         HRAAbXCs+6VPgUWiXXZ0LIRwpA4fBFW+o1DiwjiaFuRIPgX/b7bwOFfP1Gb2IGUr65I5
         DXSY4TuM923OXtoL3UXrVCoZhr+O7xGui/uE7ME85ONx2a3Ife1FP0HiRhO7NeiI+Fa5
         vtSRagG4TwaqO2NiISVFEgn5cCWLMGRRkf1C2GQpfB3vov+1bbtPrCdKx4DITFAbpqs3
         j65Wc+Ly+Oiev4GdhqhopxxNvD10XYDmPEux4jTVeOMJj8hAGZr9fJm/QynPvPdjj6aW
         3/Aw==
X-Gm-Message-State: AB4q+uHPfe3rU/9SNFa4UYdR7JvTDEL8tyWA1Kl38fj+mEsuHcWxVW2o
	F0Fj9U6W/J0cTfSiqtuIgYQD4qg1IeGZgUl9R+CBk/Bb3Lt92tOS3XtUQDUOcjDwWTg=
X-Gm-Gg: AZFdTZdkrYatETuV2thH6CyZozxOVGtQEs2sdjUSWiCDJVt6qrQRJOqw8bO6M7EsFRT
	3duCey2JZ9ZITcOgCn/03fA9tGEFufzeM75ujC4VtpKeTH8FmI4Ugskd562wkKOU7YNMFCOvD3A
	O+tX1gEduUn5Vc9Z9zhTjT/hz6BcY7nnqEmByFZ6scDiu8E4JwspM6rhxkITrIJYprvmXgTco+u
	rnnFYK4HLIeS8BBFGJbg+HdWDcQg0RS82j910B9nmZi8j251NPoEvtITXHWnJ09ATtVmXrkuYwt
	K5ZP60OGlz76HUjRO+uozL9/FaKUzFmTRTdmwKt7hXzLa9eatYkZlVkJLGs0qUpxmxMlVCDpG9S
	GO5B4HXK9SgjwLZ0H2LMc/qPslNtJ42bCQYfQhSNkNsH5a1TXCETps5B4OPzDDSrYz/9zJj8ZUF
	0gQQ46PRNlE45bg0UFk93MukGp4cnPHciZpmqosw1MGizGWHaJkOCOcxd9kS20Spo04iEnzKQdf
	nJEgvUi7a4Py2nbPOJt2O8Y84sYZu/E0ZLxGC/8wSbWtAIFPq4WHSQzWaDE2K6Z0CFdUk5le+o4
	4UHPwX/fY6TxcrfkTbGtYfMQt0xiP3PZI/OrNTTFvn4S3c3d2V5O1RTczRZn9w/bV5H26iAdZA2
	NsDek+TA2Ulu3XhqHEGwK50Hzqtld+ldHRvcRHKlcA9llWZHmiR/pwheAQ6JEhFjD
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr388557505e9.1.1798798386937;
        Fri, 01 Jan 2027 02:13:06 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm29118271f8f.22.2027.01.01.02.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:13:06 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: git@vger.kernel.org
Cc: Julia Evans <julia@jvns.ca>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>
Subject: [PATCH 0/2] doc: clarify upstream setup for new branches
Date: Fri,  1 Jan 2027 10:12:53 +0000
Message-ID: <cover.1798797975.git.andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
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

Creating a branch from a remote-tracking branch sets its upstream by
default, which isn't obvious from the documentation of "git switch",
"git checkout" and "git worktree add".

Patch 1 explains that default where those commands create branches, and
adds it to the "UPSTREAM BRANCHES" section.

Patch 2 corrects the claim that guessing a branch implies --track, which
isn't true because guessing respects branch.autoSetupMerge.

Andy Koppe (2):
  doc: explain default upstream for new branches
  doc: don't claim that guessing implies --track

 Documentation/git-checkout.adoc | 12 ++++++++----
 Documentation/git-switch.adoc   |  8 +++++++-
 Documentation/git-worktree.adoc |  8 +++++++-
 Documentation/urls-remotes.adoc |  3 +++
 4 files changed, 25 insertions(+), 6 deletions(-)

-- 
2.98.GIT

