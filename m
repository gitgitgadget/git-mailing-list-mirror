Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055797;
	b=1mmexYGu/yZd3vm4mx8A4mjQv0zR4K27j1tWXoxPeMh8JIExK2AMNjFtvhetUup0sCAD
	 HoO0V3FbqErYVosqkChL7Ucfnqp4KYWOjVygu8oxs0g2HtF+hWfEdNALlrfKSOP4huSZb
	 6UbAy+Mj/YcNKnOoBFb4TcU2Ciqvgd3PlTpFg0nQCQPleiKzr1Fey+qKVOmKE5aVZ6e85
	 ceCaTyP9q17E1h9dnwttF56x+1aqmtGWEqxQ5kp5ymw3gPKxBM5qhr9Xz8tVLxfgR7ymO
	 Jr1G5ykBIRcTMhY40XOhOfZ2oD/DNr0PBZ0Y3Nwuw1pCy0Ohif9DeOzCaH5y5Ri6Wsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055797;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=2FjQtQXGkBgwGQTVxXBL3+pSWNVHGASgU0uE0Wzs+eE=;
	b=gZMCv/mPYF8zoC59qEO0u+95pD/cxnGLonKy2kYA4S/C5ziuESqdteuFtMblr249wmJO
	 nsLc7LzfM7EBDhumV9yezYqmE2DxR3fdNvvU1H2D68gEAJcatfhbCGlF6HUqcF4Y9wZoy
	 DJHM5tHmh828kfUhkjl3T/dYjM2fYKeKYiyZnIRKCl7zt7Yuz1XUpfZ4fpBaIMWF+9bGJ
	 wS41/c+HZfauJtJlwjIGdSqXPNhEImYtb39HXMIBSw+WFC654KqtYw5i+GJ6xaI+3aG1N
	 o7EdZcpdzf9tOwWRAT6HusPQDjJkxWoyJDuTf5p2lrByQYM8PPh/KlI+0qzwMjklTdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=MSu7Zswg;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1533B606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 16:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1533B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=MSu7Zswg
Received: from smtp-03.utu.fi (smtp-03.utu.fi [130.232.207.30])
	by fortymile.utu.fi  with ESMTPS id 6AUGMxZv020023-6AUGMxZx020023
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 30 Nov 2026 18:22:59 +0200
Received: from ex19-06.utu.fi ([130.232.247.46])
	by smtp-03.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <taahol@utu.fi>)
	id 1xY49b-0003Gq-J6;
	Mon, 30 Nov 2026 18:22:59 +0200
Received: from localhost (86.50.95.90) by ex19-06.utu.fi (130.232.247.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 18:22:59 +0200
Received: from localhost (localhost [local])
	by localhost (OpenSMTPD) with ESMTPA id 2e92c4e2;
	Mon, 30 Nov 2026 16:22:58 +0000 (UTC)
From: Tuomas Ahola <taahol@utu.fi>
To: <git@vger.kernel.org>
CC: Junio C Hamano <gitster@pobox.com>, Julia Evans <julia@jvns.ca>,
	Kristoffer Haugsbakk <code@khaugsbakk.name>, Tuomas Ahola <taahol@utu.fi>
Subject: [PATCH v5 1/2] command-list.txt: add gitformat-loose(5) and gitpacking(7)
Date: Mon, 30 Nov 2026 18:22:56 +0200
Message-ID: <20261130162257.24770-2-taahol@utu.fi>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261130162257.24770-1-taahol@utu.fi>
References: <20260909052501.8448-1-taahol@utu.fi>
 <20261130162257.24770-1-taahol@utu.fi>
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
Content-Type: text/plain
X-ClientProxiedBy: ex19-06.utu.fi (130.232.247.46) To ex19-06.utu.fi
 (130.232.247.46)
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFlbSBwJCQAHBCgdHB1GDgFIWUhaWEgLBwwNKAMACR0PGwoJAwNG
 BgkFDUhYSFpIWVxIWVtYRlpbWkZaWF9GW1hIUEhYSFhIXEhYSFhIWEhaWEgLBwwNKAMACR0PGwoJAwNGBgkFDUhYSFlRSA8BHCgeDw0aRgMNGgYNBEYHGg9IWEhZX0gP
 ARwbHA0aKBgHCgcQRgsHBUhYSFlbSAIdBAEJKAIeBhtGCwlIWA==
X-FEAS-Client-IP: 130.232.207.30
X-FE-Last-Public-Client-IP: 130.232.207.30
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=from:to:cc:subject:date:message-id:references:mime-version:content-type;
 bh=2FjQtQXGkBgwGQTVxXBL3+pSWNVHGASgU0uE0Wzs+eE=;
 b=MSu7ZswgHPGmKk+8H37HYGRIPr+aZlO+eeFjhx64itwj4Z18nKcEfP+GnJj/a8BBQDgooe9AmBpa
	MbMeEnixyydgC7l0opDTYjSob62hUA4v4s7moBUx/mS00BrmB1dy+xsIfBrcxhQWwu83JBqfK4Uo
	WjIoVH7+pF/FpdRF2aCwx5zJ+bTke/eTtpL1IFzH7vuaU4UpBOq//DzxH2rxETPgYwBl2CgnXYxd
	LV8vRHDxmem56sh9iFye1PuSF7YTbyM4nV1gmzuZYcSl+5PcocDTrITBjlEB7ewq6MIpA9BATMEc
	R+4b3kWlAA1UqkOPYWegqsLA0e/pV2+jviGt4Q==

Four manpages from sections 5 and 7 are not featured in
command-list.txt as concept guides or interface manuals.

Two of those omissions are intentional: gittutorial(7) is a mere stub
since bfae357a46 (doc: remove gittutorial-2, 2026-10-26), and listing
gitweb.conf(5) was explicitly decided against in [1].

The other two cases, however, are genuine documentation bugs.  Fix the
gaps by adding gitformat-loose(5) to 'developerinterfaces', and by
marking gitpacking(7) as a 'guide'.

Links:
  1. <pull.691.v3.git.1596590347.gitgitgadget@gmail.com>

Signed-off-by: Tuomas Ahola <taahol@utu.fi>
---

Notes:
    Command:
    
      for i in Documentation/git[^-]*.adoc
      do
      	grep -q ^$(basename --suffix=.adoc $i)[\ ] command-list.txt || head -n 1 $i
      done
    
    Output:
    
      gitformat-loose(5)
      gitpacking(7)
      gittutorial-2(7)
      gitweb.conf(5)

 command-list.txt | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/command-list.txt b/command-list.txt
index 56d0d7ed9b..6936ae8409 100644
--- a/command-list.txt
+++ b/command-list.txt
@@ -225,6 +225,7 @@ gitformat-bundle                        developerinterfaces
 gitformat-chunk                         developerinterfaces
 gitformat-commit-graph                  developerinterfaces
 gitformat-index                         developerinterfaces
+gitformat-loose                         developerinterfaces
 gitformat-pack                          developerinterfaces
 gitformat-signature                     developerinterfaces
 gitglossary                             guide
@@ -235,6 +236,7 @@ gitmailmap                              userinterfaces
 gitmergeconflicts                       guide
 gitmodules                              userinterfaces
 gitnamespaces                           guide
+gitpacking                              guide
 gitprotocol-capabilities                developerinterfaces
 gitprotocol-common                      developerinterfaces
 gitprotocol-http                        developerinterfaces
-- 
ta/command-list-guides-sync-lint

