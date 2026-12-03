Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305278;
	b=nDwTcBPsBm3fUaoBbBAcQ3nnuZhlAiS+Plvn1pIpCrcqw/G4sZKdWhchbGEU82SX2S5I
	 DWjpPVNrmoruUxfAuouk4ylVeK2jHkBEIY43ZpeHvVspLRZm5SA0BRaoZ7wPBvuhnxy4z
	 HLH45ojU1spsgqLa0Uo5367SIjaJOCavI53o1lstlD6Vsp5mT7OIcqf8fkZvhsTOLdX3P
	 wTpn87tS6zhIpuehm6lIdeNPe5ZgKOUx5dRJsO6QQwPjAhUmj9eAMg6e38AmWJZTQCheL
	 uBbloxMDX8tXeji0u7/O82qWuTacGOjdulte/F/FhmG0FMjR3v4cGTqhE8dXW9tlN/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=JwJcxGzqwymrMwAnrMOFyYgDod5NS28S8gcG6vh458Q=;
	b=3dU4tXUGlMez1MLL2OzzajTyGEuGf5sBkPOCKgEm8cHKrN4EIKFxKpnnHUCktqMIy0Uw
	 jJtaHeVi+YyOlP7h93gws6pvAZrkCStJZKARPeHnhEPPvb5555A9EKPh+9rba5/nc3QEJ
	 XTKruzSpYPWCA124aYGONcqnnnc9AvuyeOc5oacsmMgnE5Z2aLBRi1ZDuaMt8mpoHnmzH
	 yIa/yY/Q2eG/opQrrD/ghT+jX5SZ/DVRItkwLJ3i7+XT8qJ1wCuG5IdjIJRLm54PRQrNg
	 QYv9Tcuf3DA3Tb4gdph5p38eF2PoCsVI5ybieem2vjymM4BtHDEJD1M7J9tjv0O0M+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9iv0aOj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A99E606A322
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 13:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A99E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9iv0aOj
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-46556b9e02cso739453fac.1
        for <git@vger.kernel.org>; Thu, 03 Dec 2026 05:41:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305277; cv=none;
        d=google.com; s=arc-20260327;
        b=SVBBpGDaIUYJl19Y8Xphs8u10T3UcbS8ksrYrWCuHU9gdlSWpwCxdl1MVDh28fxNM6
         U91NIQZkA1CPaVcZfcYOWM58MeaLmSEWAjG5B8iME/YUmTK/AFP+xmTTJJ2xIgs2Gjpn
         zrfvrw2PuV0nwmwN69Kmh66lqOMqC7gjympYdr0kTpPozfQdPKullTnOJi+M09L1DKBD
         Rc9P9yjvYXNbeb8hQJHu85mP87wKr3+hrfJNqsNzGYu/TFOaf2rQ+W0ACPreSHaIk1Fc
         i3DfSr/f/dU+Z+bbTQNkyg2HTJ06IB7ReO5o/bLKXd+nYQ3qRvr//LTGS2tlBdUcP5WU
         Pg/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JwJcxGzqwymrMwAnrMOFyYgDod5NS28S8gcG6vh458Q=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=NdFXLkfwWBqCPfbU3WkbruWJAF+cDQFnMyKGf+K9B3y41P53yUGXpdm0PAOGTZIvPu
         aPiR6mTXsi1ejDhm3E3NnjdxYYcksZSBAcqtesP6r5HavKekKNKWc1EODU8dDYvq8KKb
         r0MN/aLa4trRX+E8JYQ6d7XYrf49QzgrxUzCOSW/6oFr4jMhJJ8MByS14ftQ8vgNCnyj
         IdKg8GjfFkjT7GzQ/vEgiMkvL43xvy1Gvtdo1yabU7UXDWwaZPBBsuj0+6B+EL5glSBQ
         hqW4K2g9AyGeIZDGBltAn9Xq5QpnuTC+zfWR9sOC5enm/Idn+kKwcfj9GxT0AY7yrPeC
         IiVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305277; x=1796910077; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JwJcxGzqwymrMwAnrMOFyYgDod5NS28S8gcG6vh458Q=;
        b=r9iv0aOjJn3MoOZ6o1kw1xtHy/8V6wndznbQD/Y2LDHqBLRXY/0QBWKDzJMe4PN070
         1qrz16oBR3kypF0RrotRwr1TE/rT/WU62qXHaTEabW8dj+U84BbxXuLrJssZB+Ak6Wnb
         UbcOfBo6OywoOZ3ddZiHOsTdyGcp1hpdwl4IdMZZFppLSweiX+bjCYVW1UMRUTQQQjkl
         40nenOSvJWGj6NUD/cKmSwBzx8kTluQv8NNStIQHfYPxgZdRdxLdj51jBmU69MKpCt7W
         wJxoJfO2LYTPTJzz3sR4uK/PvRN8bWqbodnFAtSZz3jP7OtIbdilfaDTeIxufyZkm8h1
         gVuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305277; x=1796910077;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JwJcxGzqwymrMwAnrMOFyYgDod5NS28S8gcG6vh458Q=;
        b=YsG8QSsqJdU9WZZ89NVphhXD16sEbfTzgyGePBE+Sy/yiilrpyslRZE12fGyhjSE8N
         NWrY3acRcU8b7HWFTTt1DkluSU62f4K8QbDnEgUAHBR0gXm9QkqaXMkKRU5/XEZZlzaY
         mSui/X5WdO4DSAIKyCq2kfO1O+/6npvlJaUIUk8V78oZSnanK3woXAu/l3IibH2WR47s
         V8U+VJldOQXx49DxP3Nm+Cix+TIzRuCQbLdFs49OI28AsoFSv+zch8KDtLyX2axxPmDi
         7a11leSWVOn95pojgPS5OR9GFx2p3vcOOXUt8lGM/2XDhMNERRsXqtM92G86INoAmwHw
         4YSA==
X-Gm-Message-State: APuU4Z9kUyES+z6uYdzOBJf9e74bhCwjvjzNyKoiurfUAYnUkdN07EMv
	f0KGvlElcI6oidWnpx983mLvsflacNClWUJ0KcECEeSYCEdobjH0M9GGxZPs5WfCujv9ovVEheI
	zhTx52KCuLOfIc7bM6PVZ+ffYeuSTuvxXvA==
X-Gm-Gg: AZFdTZdW02s+AC4KZWLL8FtjKefOyaKXDQPG0nTjpQqVl3jsDSmnvmZlV0sQ+THJ3fw
	mUVojRgWMcmQsKEK6hIveSIiPBEXfyqjQ2l03dQJUNZINPHxQ/iq0PD6dJ4zzlI3AjB6xAqSrWu
	n05u4JdjOcrVwHjQelpGQnwUpM0XNV8H1HPQxU5JXDgOnzPFDn0QGtqhi5SbULnRJdyTmFB6V6o
	zPuLn+8aq6XcmMi5A15OmB/po84+fB7whqE4PFtQBcawBwmduHkfLTANw8YQ19bdSo82wJskGyC
	OB9s2X8OHJkmq6appwSeUmI9FVZi2wLoZoPQcWsHODrz/EZP70Tatx//jVv1BSTTp8ZvsMs/Nr8
	3gQgzPEg0PD8Zf+siIRdHfdVFCh5ANAVPGzlWUM0xL+6sVM6lSI/TdmEV82CfBmKR2Kc=
X-Received: by 2002:a05:6870:c2af:b0:4a7:232c:2b67 with SMTP id
 586e51a60fabf-4e0e0df16c6mr1528129fac.22.1796305277374; Thu, 03 Dec 2026
 05:41:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 05:41:16 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Thu, 3 Dec 2026 05:41:16 -0800
X-Gm-Features: Aa3M54qed_OOsUznbPKiN5qMH7LqCIp7ft-RTHwkr4tyn38CEmDCbD4vxqLYfi8
Message-ID: <CAFsHQ-bMu=9X=j7m3rDm6y6Ax4hxN4vYV2eUoh1F9Lx5HebpVA@mail.gmail.com>
Subject: [PATCH] ls-files: clarify what --error-unmatch matches
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The manual and short help describe --error-unmatch as a check for
index membership. With --others, an untracked file satisfies the
check. With --modified, a tracked file with no unstaged changes
causes the command to exit with status 1.

Describe the check in terms of the paths selected by the other
options. Both cases are covered by t3005 and t3010.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 Documentation/git-ls-files.adoc | 5 +++--
 builtin/ls-files.c              | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/Documentation/git-ls-files.adoc b/Documentation/git-ls-files.adoc
index 14ebad8b71..87b3b7f5e3 100644
--- a/Documentation/git-ls-files.adoc
+++ b/Documentation/git-ls-files.adoc
@@ -129,8 +129,9 @@ OPTIONS
 	in each directory, and the user's global exclusion file.

 --error-unmatch::
-	If any <file> does not appear in the index, treat this as an
-	error (return 1).
+	If any <file> argument matches no path selected by the other
+	options, report an error and exit with status 1. For example,
+	`--others` checks for matches among untracked files.

 --with-tree=<tree-ish>::
 	When using --error-unmatch to expand the user supplied
diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index b044520f9e..af403b3f5e 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -651,7 +651,7 @@ int cmd_ls_files(int argc,
 		OPT_BOOL(0, "recurse-submodules", &recurse_submodules,
 			N_("recurse through submodules")),
 		OPT_BOOL(0, "error-unmatch", &error_unmatch,
-			N_("if any <file> is not in the index, treat this as an error")),
+			N_("report an error if any pathspec matches no selected path")),
 		OPT_STRING(0, "with-tree", &with_tree, N_("tree-ish"),
 			N_("pretend that paths removed since <tree-ish> are still present")),
 		OPT__ABBREV(&abbrev),

base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
2.53.0
