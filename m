Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249823;
	b=1PRXZ7J0Dwd1y5XVP2s2j3aYwbP/TYuMPIddYfIM/vJjCQsj0gryyYxn84IYqtb9EvLq
	 odaqI0lKgjBqVZ2H8Z6m1cwfhIzcc0/J33EqgNus/uVI7vIkJF8keQdbp0eIQfGSSo5rO
	 wrfAa6XrJvyBKaYLDaSGOw1L0CJrYEEhRh9laU5msPZaHLVjYLqJW8BI2SGiDJ0JKqxoW
	 gBE8dW49WTvBOE3ZPnRVy34qCNaMXLsJikytqc9RPhMSxz7TzPYfo7yCLheE0ejwPJSeq
	 YmpFjd0WLW9P4nsa+5pjDfQkGYgt4n1OxqNTlRr+/1m+3kVDUFDgeT675oQm929snuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249823;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ISc5Yjz9ZsKhJdamNDg0bim1hzdI4ui+2xOFTiW56p8=;
	b=In7eM7Lo7RJSXABQE3cZqrSmNEPscp5ngzCub0Sdkwj7f+DVVEFyAw1tF0hZ2mGDABaW
	 XFXOW+KfcTFVrxnbe2u8P4uhqhVCp60MazBO+K5Xihoa7IsF8de0y4WchQ/28eiqVALUk
	 TQHASEhKdvjZwFMYNzgma52YTkbiVKZ0Y6GtoH3hVkgTK/YvQSa2eR5wb3gbckmWzH61i
	 WFFVu/dufuF+zicwN54n75WAFEmzz5oIsjpCx4gBkmAWpM0CwDYgkmiFWa6nQ9v2cu8YS
	 aTnZVAw3Ka2jI16Ru8PdSrhjZIP8aq9pDdUONWJ3gtJux9Foq3r6CkAfFvqFDotuRxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=ldYxBJYl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YjvGNgEB;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2E2606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 22:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=ldYxBJYl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YjvGNgEB
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BF2EB140011E
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 17:17:01 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 02 Dec 2026 17:17:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796249821;
	 x=1796336221; bh=ISc5Yjz9ZsKhJdamNDg0bim1hzdI4ui+2xOFTiW56p8=; b=
	ldYxBJYl2Ij5Kf71KtvQCg4JGDpOzb0f07XHX35Uq+gOKZwYjPpa72V8S1jrNp1+
	FwKolhSgDwW9/AcRo+jilLkZFVTTZEK1EHVrHapi5xqY2nGJuOZKWj59er9yr86Y
	+qcHOOTHe1txTQilIbYh7QFgyw5P2sm6BrTixhcaSNrIUI9dTvv2RRhJ8yvYrjGv
	tEGU7Haj1fB4v5ghqaSnaoDaB4l7uBQqs8feHsaeD5OyNY+OmJCHhu05By7qW4LW
	qESddFZzEniUEreyqfb2kwcuDKX9kSXINQdqBAkZBaYZRPl7N0YT56pVaesjOM+/
	psZK5dkNZPjLQQDsZquTAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796249821; x=
	1796336221; bh=ISc5Yjz9ZsKhJdamNDg0bim1hzdI4ui+2xOFTiW56p8=; b=Y
	jvGNgEBHNXCcuEITAg0ZuZr1Q3g2YyosNuCnvH+hWq9j19xalMCd49kFpO+zNmPY
	0SjPPTK0oqoEYFNtGozurCmHK+U88v/SD/Ud7ptXhonizQc9vVl0undofK7gPI8k
	jNuI6QKpfu+Jzg8guug9puI8kbd2WYR0vePUz7hNU3jt3sjNh3Wqw1RjrsZCwRY6
	Tg7SWBYqaTPP51y4qoxCyCrSAxRgzDobFUQRGidoFKsa3XQl4Khcy6OA/9q1stgJ
	uuFYRMAgKvXHxXgHCClPJ1JpWFgs16gV6TPc7siChYPry27MObzPHeMCWUHM0/mf
	BZ8A8Jdy0tnNpsKwEQ99A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796249821; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jVeBuTM6iV6B6CMmwFEA8lN/AowoSY13VYCHgqdy94nhYTj
	Ir2uJlYAFWhwenM1hzJlBocRvPiJ4IIYeFXlzaDR+Cw3sOjrnBVjy8GUbdt5CZmf
	Sk86cfNwmCQIlE6jsLS1F0mnzB2FrlKQZMb/PG+xpPrAwOYv3k6+7Jvjh4N+U0wT
	tNI+pXb/18Y7fu5FPhfHpR0BNauY4aBCL39BYcDcnosDzUPVlFQ+//Glxy/gJQPA
	M95xZSP+/+/SBvhU5w5HIPMSe5nyyYDWJa2u8I/n0y4nNsR8cmo3f/AL0969Rfgy
	x35tsjvWAefk1Tv90ytleyC4r9D4Afq7aI6kPXQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mwdYo5aiNdGNnktOv1yLIc7rCoE6JimEVprdrLqGhsw=:SnQ2WgVct7bk0mnxVWEcfjxxLbqEKpx9rqIIfHLEWmY=;
X-ME-Sender: <xms:3ZgQayi67e0DdKfMbdL9ADLTpT7shlk_nSSRUzmeI1q0PbrgIdhE9aQ>
    <xme:3ZgQa5DS6whOBvzSQJ_Wli24P8dTcQ7bfwuHiqE4KnCRBhTUc1-U5nr7ZXgcLjcFd
    wxTB9gBxvagJRwraagHl1BYnh5dU-aDLcRLve7XFR4kNYVqLEvou3g>
X-ME-Received: <xmr:3ZgQa3v9nty2U-DYkEyP1mrd0s8XRYdSYorSURCnhked9owdzNy6o2ZVF-daq22O1acHh-shttEM63o5yjb6hICOEmVQVxkFZM_4hIEw3T5p_Q38lWxKhSY>
X-ME-Proxy-Cause: dmFkZTG27Ml/YuSbYnCd5JfQbPXRQsveRIRnRksGK3W/LMKAsg7tBv5xwlO8/KksamYNW/
    iaaKP3oAF70H25kF13D9XP9asC4mTz66qiN2ekbjQni/1V5SKngH7OykbafzvIp2k1txrV
    iU2Qlk79MVlt+UQ40uFaD+dCjKdzm8vWS7hBPA8UKTNOHj3RAEHslasbvU5RgbvhkgQLon
    2fsSERldBhZsD1m3LtSz8q4M0mwlkdxCA2aPR53P7NphBgvwxbeWt1QfUWXhL5S8eJlG0z
    0aeceOPhfOEXVtZ3+b7l6rUjx5k2E3z8PEH7ivaFghW5xw/Qlr2Sizzk3XlIm8tlPD6CWn
    AxV58gGmwGn5WRI7gO0FNvjk54STPz4Ly4kEWfKKiHkg4YXTVpqRtOvVOXAyMQ36m72eb7
    2ku3VBC0LMZvwIOrs82JntkD6vazIyby6J79hPetP3tlQ+uriRvFXaJPNkyV315oJMgxLM
    SrYFJViH01631qAVPwiHXkv+pW0b3TfwwMGZCAutwnLYty9ZENefo7hV2XHIae8p7vN6gs
    PWiRyy2+mYfmPgq44TQjVcDCYHiGswMOFjcYcKHaiGhMciFHpQq9uGAEHq4VzRADCcM9/H
    KJuEmAEdLB0IvX4p4G4YC1ECL6H21b6ZDkT0cwrDMWNz/51JdU43faXbhsmw
X-ME-Proxy: <xmx:3ZgQa2a4rEZXunguGayIWghTI4VfFZ7hkmZ8E0gu4rMmcAcoVxFTXg>
    <xmx:3ZgQayWlBKE-qQ23MNC8awTBjJdcRk4YZhDCrqeWbH3PFtU3g7LWvA>
    <xmx:3ZgQay56Da0TAPuAIwtk8QUWm6m7KXgSUyjFkBhsSK5Vu504VIid3Q>
    <xmx:3ZgQa1gMfyxSk2TQqQRk1QjTSNBLHd9p56iV_Sxr1Noja3-6m2ZHhw>
    <xmx:3ZgQa178sgS0go6LQHrFhI2tjEcizFAqVMD8PfSIWAUBRnqdlToRo8sf>
Feedback-ID: i8b11424c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 17:17:00 -0500 (EST)
From: kristofferhaugsbakk@fastmail.com
To: git@vger.kernel.org
Cc: Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: [PATCH 09/12] diff-tree: flush each diff when --stdin
Date: Wed,  2 Dec 2026 23:14:17 +0100
Message-ID: <flush_diff_--stdin.df8@m5gid.xyz>
X-Mailer: git-send-email 2.56.1.5.g155936fbb2a
In-Reply-To: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
References: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Kristoffer Haugsbakk <code@khaugsbakk.name>

'git diff-tree --stdin' handles both commits and diffs. The commit case
is handled by log-tree.c:log_tree_commit. That method calls
maybe_flush_or_die(...). That means that with e.g.:

    git diff-tree --stdin --patch -Z

We can feed a commit to the commit and read it back in a loop without
riskig deadlocks.

The diff case, on the other hand, calls log-tree.c:
log_tree_diff_flush(...). That function does not call the
IO flush function.[1]

Let’s call the IO flush function so that we are guaranteed to read back
a diff after each input immediately, just like with commits.

† 1: The “flush” in the name is because it calls diff.c:diff_flush

Signed-off-by: Kristoffer Haugsbakk <code@khaugsbakk.name>
---
 builtin/diff-tree.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/builtin/diff-tree.c b/builtin/diff-tree.c
index c7734f7be63..d516c496521 100644
--- a/builtin/diff-tree.c
+++ b/builtin/diff-tree.c
@@ -11,6 +11,7 @@
 #include "revision.h"
 #include "tmp-objdir.h"
 #include "tree.h"
+#include "write-or-die.h"
 
 static struct rev_info log_tree_opt;
 
@@ -60,6 +61,8 @@ static int stdin_diff_trees(struct tree *tree1, const char *p)
 		      "", &log_tree_opt.diffopt);
 	log_tree_diff_flush(&log_tree_opt);
 	log_tree_nul_terminate(&log_tree_opt);
+	maybe_flush_or_die(log_tree_opt.diffopt.file, "stdout");
+
 	return 0;
 }
 
-- 
2.56.1.5.g155936fbb2a

