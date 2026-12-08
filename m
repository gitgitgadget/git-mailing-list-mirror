Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697027;
	b=t8TedDHFGSlmUtxiw7PpT/0WOcWwPwwQEUXlU71Oq63C4itwodtT8pJkVwNAXiuHslCT
	 H9t+mRicuZ77LSbMbDQNbGgHZ3aLu2Xe7gePiZSh7F62H8BOE9Jgkp0EflLAJaeLrGU3W
	 con9oHu7Y5+H92yhqYnElNb3X9UeoMusdvcJsnPfN8DFb5sbl/l3dXhnkm2bFlP7KF28w
	 69nDTgenMmthkbT7mQS/6QpHSScNsJaHLvWeEhgW106SXQoNDtO/4FOV/RaFrW+H8EcsH
	 UE7dWs5DiSQvNXJNA5F17xsTlwRSK0QE1lpnHCJJK6WCCbjBdLLIsJVwIms3uPWiMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697027;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KRKX3XqFgeSZjkooXLCy06QRPPrT3PusB/piLdTNk/0=;
	b=hqFZ15zg1Ubfu+xglpKZi3jeJtVDFiCf2SvrudtERpfwZULcdMhh9pjyqzUNqhQ9MEue
	 3tIyZg2ddb82hXlfEabjuGkzLILTQZuh4DMvu7RBhx2GMp0WqPCDK5DHH+t+DJInsKgcA
	 ZIiv5JZVh91cCGma2v6jk70JOxfwGc7GMlNzcPnREYTTF/OXvEYbaK1ahYvtfdvXTbxpz
	 Tk414FEGi0Y6dExLaHEZDRIJKxFV17CPi/PBKKWW8B9mQT9eLrQ/7I9lKF2loRFMWH8GA
	 eSaOWSpzA5kZr+zhLKOxsSVQuXnFowdNU0g/cbou5vLXinDnW/YTH3SswNyTVN7DIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=HHMVOil2;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C93606A33A
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C93606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=HHMVOil2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796697026; bh=hajjxZrMQr0jOyIvuGON9UNs7sU9dHDR6ne9QZOElYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HHMVOil2cQSrI7xk8oXEblBMnZlJdafx9de1P3aRP2i0v+1rs47I+FFPcc10jdZtj
	 aUXI+4KabBJMHcc5RexOwBIp8FS9aZjEb8NZP5NX0UuBIOH4gpkJvVhQlvVN5oXWha
	 pSLObeNy7dQbFQpLPeyiYrJMDJ4Uk3K9N7kah3Ro=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 01D356419C;
	Tue,  8 Dec 2026 02:30:25 +0000 (UTC)
From: Matt Hunter <m@lfurio.us>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Colin Hinton <colinlewishinton@gmail.com>
Subject: [PATCH v3 3/3] doc: remote: fix style for warn-if-not-<branch> value
Date: Mon,  7 Dec 2026 21:29:14 -0500
Message-ID: <20261208022943.3357950-4-m@lfurio.us>
X-Mailer: git-send-email 2.98.0.rc0.260.g8fecd35053
In-Reply-To: <20261208022943.3357950-1-m@lfurio.us>
References: <20261018235508.848-1-colinlewishinton@gmail.com>
 <20261208022943.3357950-1-m@lfurio.us>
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

Throughout the git-config documentation, parameterized portions of
strings are consistently shown within angle brackets.  Eg, the 'name'
portion of 'remotes/<name>/HEAD'.  A quick search for '$' shows it only
being used in shell examples to denote a shell variable name or the
beginning of a prompt.

Fixup the formatting for followRemoteHEAD's 'warn-if-not-<branch>' value
name, by using brackets around the branch name instead of showing
variability with a dollar sign prefix.

Signed-off-by: Matt Hunter <m@lfurio.us>
---
 Documentation/config/remote.adoc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/config/remote.adoc b/Documentation/config/remote.adoc
index 3a20d0f7524e..d19fe88ef344 100644
--- a/Documentation/config/remote.adoc
+++ b/Documentation/config/remote.adoc
@@ -173,5 +173,5 @@ remote.<name>.followRemoteHEAD::
 	accepted values.
 +
 In addition to the values supported by `fetch.followRemoteHEAD`, this setting
-may also take on the value "warn-if-not-`$branch`", which behaves like "warn",
-but ignores the warning if the remote's `HEAD` is `remotes/<name>/$branch`.
+may also take on the value "warn-if-not-`<branch>`", which behaves like "warn",
+but ignores the warning if the remote's `HEAD` is `remotes/<name>/<branch>`.
-- 
2.98.0.rc0.260.g8fecd35053

