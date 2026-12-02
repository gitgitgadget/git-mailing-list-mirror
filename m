Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228654;
	b=R9aNF95nDZifgotLh5d0wKlDWEUzYn55QGfu8ZVkm39uliGc8dipDf1Xi2jt7Dnl+WKy
	 v+JVm7+Krr05OHkJEIlzM4JbnlDkOrgV6JeYR53zCcMqMpNvRBQZ5uq/A59e8RzddGiRw
	 2O/U7yflS+1BCBoQnNqWDPkOkp4dCgpqZ5s+A9/F6ACmMAjAnGcS7TcyOlVVv7bv4PRQ8
	 L3FZQKNHXpdrmr/YxmhnYs4onm80tv3oFPqI0daZT6rpY1N7pcDXPT3861VtJEopeFF+y
	 C68tHYlGCqxuJ663U1qvBRvdiJgyTkZ+gFDaVwJSqpe62eDY/hF6+OI/vzmH5C4fcTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228654;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=VaJ0rGHsOb/25tTx+m16VaD7+M07DcSCqMgfsq9E4ng=;
	b=kStjPclS/FKRiDehLLbKoCvviLvOcgo5PS95TH/nEpmhpFCZ753QtBDGX9uq/OEl+HeP
	 MooGrVcozaK+QiLcitNe62QW2Of3iLvPZRlgqn9BNAD9soX9NxTpkv1++nZ41BWqQh7fT
	 5PyNjbPL4hse/pWZEPKndNTr1OjZshNTLyqdhODW1cTqBC9TZWpDStg8AN1qMxZBREboc
	 mCfa4wxXjO2M42rHsjZiTMxL0F1TfLazz1GdlBKRN09JjXPjTfj1DY4V5hDUuARLQT/b8
	 TZIj3fjFQJIwmi573eNn9SwLgOHPhbQmCOh7Z3xkEzCJ8UUskQPHW4yR/d7J/rcKkWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=czAdbt9K;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E74E606A684
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E74E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=czAdbt9K
Received: from smtp-03.utu.fi (smtp-03.utu.fi [130.232.207.30])
	by fortymile.utu.fi  with ESMTPS id 6B2GNrJ7025251-6B2GNrJ9025251
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 18:23:54 +0200
Received: from ex19-06.utu.fi ([130.232.247.46])
	by smtp-03.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <taahol@utu.fi>)
	id 1xYn7Z-003u9O-Su;
	Wed, 02 Dec 2026 18:23:53 +0200
Received: from localhost (86.50.95.90) by ex19-06.utu.fi (130.232.247.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 18:23:53 +0200
Received: from localhost (localhost [local])
	by localhost (OpenSMTPD) with ESMTPA id 9813d23b;
	Wed, 2 Dec 2026 16:23:53 +0000 (UTC)
From: Tuomas Ahola <taahol@utu.fi>
To: <git@vger.kernel.org>
CC: Junio C Hamano <gitster@pobox.com>, Julia Evans <julia@jvns.ca>,
	Kristoffer Haugsbakk <code@khaugsbakk.name>, Tuomas Ahola <taahol@utu.fi>
Subject: [PATCH v6 1/2] command-list.txt: add gitformat-loose(5) and gitpacking(7)
Date: Wed, 2 Dec 2026 18:23:50 +0200
Message-ID: <20261202162351.21591-2-taahol@utu.fi>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261202162351.21591-1-taahol@utu.fi>
References: <20260909052501.8448-1-taahol@utu.fi>
 <20261202162351.21591-1-taahol@utu.fi>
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
X-ClientProxiedBy: ex19-12.utu.fi (130.232.247.52) To ex19-06.utu.fi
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
 bh=VaJ0rGHsOb/25tTx+m16VaD7+M07DcSCqMgfsq9E4ng=;
 b=czAdbt9KM3BAWlCA6jTZttpPAl0/7rkObSA17RApMB+5sGmlk3QrDnPqBPNRs/Zzbt+Z6OFu5/5p
	g71GOqVTD5xUZjaOmghlbofC+crBIbsNtv1w1OTiglpktFGh3TOOb6qz6sBwl+xfNRaCCJtg6ECn
	88/FJ+srJAjSkhe/CzcPZrV0mBmeT2O7mW8xZdB1CpAtvRdC7ezLESJEzqzQsx+AgyJn1ZKXqOPJ
	AX80PRXJteZT9jlU4hAbFOtQyWCz4p6HEyuYDqWW8LTCndfkcnQzKNwTPHHSLynbw4+4RqEEENm0
	ANUnHM8Tev2/VI9PSiIoufA9MxUL+eejPOug0w==

Four manpages from sections 5 and 7 are not featured in
command-list.txt as concept guides or interface manuals.

Two of those omissions are intentional: gittutorial-2(7) is a mere stub
since bfae357a46 (doc: remove gittutorial-2, 2026-10-26), and listing
gitweb.conf(5) was explicitly decided against in [1].

The other two cases, however, are genuine documentation bugs.  Fix the
gaps by adding gitformat-loose(5) to 'developerinterfaces', and by
marking gitpacking(7) as a 'guide'.

Links:
  1. <pull.691.v3.git.1596590347.gitgitgadget@gmail.com>

Signed-off-by: Tuomas Ahola <taahol@utu.fi>
---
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

