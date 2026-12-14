Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244415;
	b=oQMztLHR5Rnrh43ymtaGShnhDOwvECzRK0Ttw/7efDYB6v65fB5zQB5thmYbqi4iR8+d
	 YJXQKTOobjgeDBPG6mXrZoNnaPe6hAzz3UlUX5MCOkg0diiBCorqc+gxjEQNBwCSw7Ig3
	 nGNJdHGXDVd8cGmMkhmlJcuXR5sno0kei4WBje2Pkb632//U7D/cRdvhOiOkOebl+EMCl
	 oRMdvs/ocgPok78fmj0phamYVi9X5nK9kcRcI4vKfyS+hLG87CnLWpRMu7OHch5570gaV
	 DcNgsFbrldoFiboBWd0nxD1uWWMNmUrvOA41/vIf8NGRAEGdbdTQiy1+/KoogSDtxFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=JwlE9I1Xglh95Krqysv2lkEHpH+vbrzUw2kAtnQdgJk=;
	b=GfkWAZ1S+nPNL+5g/1/tA0cPC2VsA6pyo5TZ3huHUdfAZTAyHPUzAD/tLioqkRlLIvvH
	 YWkxNsoKbpAPniRV5Q4SoUzyOLJBKg2y2bj3c9tBatd1R2uLnqejoK1WbBmAoaO3hmWCm
	 dz0SClzsCB0CQoXk1z/xlxmNAfiTPWNlpNEA+KI++t5bwUxABSx4VNIthV/j+xFyItJrj
	 klcWcwcXnhp7gyIYjj15e9aWZpMkIPPigykqc2xG2knJ73Da6qNVgpfiz3fkg8g5njdvW
	 0xliHIelXuITm+LQB9iFzWVTpJfIKBerXhX6IaG08F3AEPw7hdoQD4bQRdCVYBK27Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nbcwbY/C";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA59A606A32E
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA59A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbcwbY/C
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1487048a91.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244414; x=1797849214; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JwlE9I1Xglh95Krqysv2lkEHpH+vbrzUw2kAtnQdgJk=;
        b=nbcwbY/C2x4VUO7ykDSwhRmRLOvOeCa0SWWMY7wP1ZWEA+Unz9wn7B7AXWs4z7t9iV
         jXya1aJGgiFHcZDB4Plgx6+NtMJB6+pStA7OuMHD0PrYWYAa5pXPlpa2+bd9TpPM/HeL
         m3gczj0KSxW60D7d8xFC/xKJE8blgJSMleplTxkU49rsV2vc+qjwNfvLBjw1kkB19dfX
         1oYNVjzqT90FIblKol39tvkgWeckgcyU5zyXZ2kXbsdKD3Q2RtF38Ic/4VvMQWKqHapi
         1ASmsNZlD0NGVkCpUp4hLBDhCdThpvV0iqsldpzFBRl1ndoJ2mo6zlV3dmwDs5/QMC0H
         A+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244414; x=1797849214;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JwlE9I1Xglh95Krqysv2lkEHpH+vbrzUw2kAtnQdgJk=;
        b=DLAsM8xeZCv8BF9wXOfkhqqUSLYMx+ulAeEHHB99nGsj9JqcNeb7uIx+xsXEzJQV2D
         RGao+M2irvO7VgLG18LEEkOKFwaSiu62xng41wAK6loj5UnYf+6XUX0bmSU7ZvHdiP8T
         7GFt3b6qktfgs/SReS5zLbdIGH/9awlL4OhqU3qZT9mMl0UjLW9V5nC92scqj9gYH62Q
         zKedeagQIu6zCI/ypiAgY46FLNHUCLBGjVozSAPtlPrX3leTrCzSMsSrg8KIKKJlk+T9
         JpvlwLR9We4PxfvmrIm/wOQiyx+DImTTV86ae4M9Af7VTpeukSCGWVR3Xs3MXjLdmYve
         /IXA==
X-Gm-Message-State: AB4q+uHdt1u8d1nl6OQkFacSkdTwevXQoypIfcz/ibTC/MFn91aZ5JSb
	NY+Qml+Lok2ArXoqQfZOiFeWSzszFTUFNP39CD3Ip/W0QrXbcGbM8RD21sNJjQ==
X-Gm-Gg: AZFdTZd0Vll0yISPriyYejdeOEUi0vJXRKuCs5TGYbGek/DU10p4nmZthL5e47Q52m1
	1ZQnCFrVWy+nokhpW7DgQV0fR47K49jtNygYpPOOQ/5GuSmdcggQ1TAhe+r9/xbJV7lbVx8yQrB
	fpTHo9sEReILgSzIo4evllQBzsaC61qdgBIqi4GP2gSd+b73IbYGzGk8cWksZHxthYGx5pAUXag
	Bb2sdEjaCD/BmFUmKVoTg6v1su7g2xzg37wTmtXWeiRMMtiGNEqAOmDmb4uLMZfOFRA7YadxxB0
	yo3NOuROnM1z8grN7t8G57eXzNA6Ljrsf3I02To8ld0D+fmK3C2PU2AJsesWQcyV7MkpoMLTOtJ
	a80aa33OyEYEvQXTI967csvWSfOtiqv/arBk/DQ10Fhmc7M5H4OTLSbZ5qIKKy9JKPR52LOhQ6/
	lpDusdxQuH5xu/46nkFJLkWd658+tWFAiY9DzOwl3ZCpjba78gJOTf7GpAvTrytDJ7h1/udu7JT
	qf90G28f71jOKrEBvGQml/yD7X9vMabZrEPkIn8rEJ6UjYvd+yXvc+fLzWeiwN48zM7WMf3R1V9
	fzaepGgoxjxgZ5BD/dPSC9NSCpFAyRo+
X-Received: by 2002:a17:90b:5547:b0:3b5:c654:bd84 with SMTP id 98e67ed59e1d1-3b8ea02603bmr4111886a91.60.1797244414261;
        Mon, 14 Dec 2026 02:33:34 -0800 (PST)
Received: from [127.0.0.1] ([52.157.33.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm17659495a91.8.2026.12.14.02.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:33:33 -0800 (PST)
Message-Id: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:33:29 +0000
Subject: [PATCH 0/3] tree-walk-pathlen: follow-up cleanups from v4 review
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
Cc: Kristofer Karlsson <krka@spotify.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

Follow-up patches addressing the remaining minor review suggestions on
aa/tree-walk-pathlen (currently in next):

 * Widen name_base_len to size_t in grep_tree() and grep_cache() in
   builtin/grep.c.
 * Add a test in t/t1450-fsck.sh verifying that negative fsck.largePathname
   limits (e.g. warn:-1) are rejected.
 * Clarify the NAME_MAX phrasing in Documentation/gitdatamodel.adoc.

Based on aa/tree-walk-pathlen (40adc362c9, integrated in next).

Alessio Attilio (3):
  grep: keep name_base_len as size_t
  t1450: test rejection of negative largePathname limit
  gitdatamodel: clarify Linux NAME_MAX limit phrasing

 Documentation/gitdatamodel.adoc |  5 +++--
 builtin/grep.c                  |  4 ++--
 t/t1450-fsck.sh                 | 10 ++++++++++
 3 files changed, 15 insertions(+), 4 deletions(-)


base-commit: 40adc362c9c91857e272561ba117e48d9f926c33
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2523%2Faattilio%2Ftopic%2Ftree-walk-pathlen-followup-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2523/aattilio/topic/tree-walk-pathlen-followup-v1
Pull-Request: https://github.com/git/git/pull/2523
-- 
gitgitgadget
