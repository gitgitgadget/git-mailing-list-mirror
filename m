Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228656;
	b=enZE9OA8qkhKlus9S+4cQ2IjY4bPKTKSnL1v7V/PHktL3FOpkDWoGKtZQEr/JcxHN92s
	 yCX+7W8ScCYRMuUJMaYbS0T1AoBhGUf+PUrEckkqEIYkqqAUeMzROn2hT5wbn/dg8giV0
	 yzoy699xQi336I+wo4MITSV7Q+PDz2DhzanK2a1NygEAAcxoQta2+HGGXd1K+cRJPgM0L
	 IP5WKS3xcyKts5LKERkbGCL+jJo112LPii/IptBBxY+lbntNxxqeovWhUhI178T/MDblY
	 kxQzaXN329R1MSwx62yJT2ZTCg+cDqEf8ZAPNiCM6I3Pb3c1AymajVcZ0MQOwlO8Ugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228656;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=kpwZRWh6xE6NwKiAge0jePWD8DGFEl9i0+LmktikgNU=;
	b=xYzmI9OmvH7tU9HKBK2GoC63r7Me+q2juCmWj1Og/NMhrHx/eOGeEuNWQgw2ohkTG8Iu
	 60miLJI1jVVCI0uP3Zma8jiGBBqez2mYfxKHVi/uN5AYqSjREe5BJLJdiqDB2bow1k5ym
	 BYx1WPAR6OYtQ/rrw6GmvaLB64u5CjeIxcj732a88ndFLek7RHcvB4OJd/HWKITNv+zBZ
	 G0BLuCbNRQ7ZMwUXPlS7frNCbAz7SONIp0batuvW0w/MD8EanAhSxrI0hJN5/6QnYeC1Z
	 EBSO6KDV/F5PFI7ziliPbvvVwEGPjOpUTFV1wfQyCzI0LFykyeJE3NjHpHzxozrQ3VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=ZlA8D2ZH;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E771606A697
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E771606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=ZlA8D2ZH
Received: from smtp-04.utu.fi (smtp-04.utu.fi [130.232.207.47])
	by fortymile.utu.fi  with ESMTPS id 6B2GNrZj025247-6B2GNrZl025247
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 18:23:53 +0200
Received: from ex19-06.utu.fi ([130.232.247.46])
	by smtp-04.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <taahol@utu.fi>)
	id 1xYn7Z-003rsj-Oi;
	Wed, 02 Dec 2026 18:23:53 +0200
Received: from localhost (86.50.95.90) by ex19-06.utu.fi (130.232.247.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 18:23:53 +0200
Received: from localhost (localhost [local])
	by localhost (OpenSMTPD) with ESMTPA id 1be2e0e9;
	Wed, 2 Dec 2026 16:23:53 +0000 (UTC)
From: Tuomas Ahola <taahol@utu.fi>
To: <git@vger.kernel.org>
CC: Junio C Hamano <gitster@pobox.com>, Julia Evans <julia@jvns.ca>,
	Kristoffer Haugsbakk <code@khaugsbakk.name>, Tuomas Ahola <taahol@utu.fi>
Subject: [PATCH v6 0/2] guides: keep Documentation/Makefile and command-list.txt in sync
Date: Wed, 2 Dec 2026 18:23:49 +0200
Message-ID: <20261202162351.21591-1-taahol@utu.fi>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20260909052501.8448-1-taahol@utu.fi>
References: <20260909052501.8448-1-taahol@utu.fi>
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
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFlbSBwJCQAHBCgdHB1GDgFIWUhZX0gPARwbHA0aKBgHCgcQRgsH
 BUhYSFpIWVxIWVtYRlpbWkZaWF9GXF9IUEhYSFhIXEhYSFhIWEhaWEgLBwwNKAMACR0PGwoJAwNGBgkFDUhYSFlRSA8BHCgeDw0aRgMNGgYNBEYHGg9IWEhZX0gPARwb
 HA0aKBgHCgcQRgsHBUhYSFlbSAIdBAEJKAIeBhtGCwlIWA==
X-FEAS-Client-IP: 130.232.207.47
X-FE-Last-Public-Client-IP: 130.232.207.47
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=from:to:cc:subject:date:message-id:references:mime-version:content-type;
 bh=kpwZRWh6xE6NwKiAge0jePWD8DGFEl9i0+LmktikgNU=;
 b=ZlA8D2ZH5SCcjhuPmBdIVIJIWXzTrtdrftpKc4KfRf+HHjA8+lkS6arXuiFHXcF4gUhcWLhoAiws
	F8WI7wD7+rzE7cgiSH7rqfDnQUHVpRcUiyaPp2GX2oetZgawbqlvoNDgiZDRIcc9KbgFXBJ7mOzk
	K3nucYBHccOsRUmL5yVB4GNU2UAa2pP5i/BB4WW7s1BGBYfj4MR9DZKZUIhivRnPXD7tmjXu1/rr
	bX6ZC9FEJJeU0POoeEUt4ZHACWUrluH4XOGEuSBJiB879ORuA+5bHVEaIJjrLVHyRA+J/upV9adx
	7Nl3LrwEwco5ptdssBkkFouB1bTaGoa+8ZCfBw==

A new linter test has been added to Documentation/lint-manpages.sh
to ensure that all non-command manual pages (concept guides and
interface manuals) listed in Documentation/Makefile are present in
command-list.txt.

Changes in v6:

* [1/2]: typofix

Changes in v5:

* [1/2]: Changed commit log message.
* [2/2]: Refactored not to use extract_variable()

Changes in v4:

* [1/2]: Rebased to 0ffa3e35c7 (The 15th batch, 2026-11-04)
* [2/2]: Changed the signature of extract_variable()
  	 to extract_variable <Makefile> <variable>...

Changes in v3:

* [2/2]:
   - Exempt obsoleted gittutorial-2(7).
   - Even more defensive quotation.

Changes in v2:

* [1/2]: Use command-list.txt as the area identifier.
* [2/2]: Protect variables against whitespace breakage per review comment.

Tuomas Ahola (2):
  command-list.txt: add gitformat-loose(5) and gitpacking(7)
  lint-docs: ensure command-list.txt lists all guides

 Documentation/Makefile         | 3 ++-
 Documentation/lint-manpages.sh | 5 ++++-
 command-list.txt               | 2 ++
 3 files changed, 8 insertions(+), 2 deletions(-)

Intervall-diff mot v5:
1:  6ebae33b99 ! 1:  7f098eee90 command-list.txt: add gitformat-loose(5) and gitpacking(7)
    @@ Commit message
         Four manpages from sections 5 and 7 are not featured in
         command-list.txt as concept guides or interface manuals.
     
    -    Two of those omissions are intentional: gittutorial(7) is a mere stub
    +    Two of those omissions are intentional: gittutorial-2(7) is a mere stub
         since bfae357a46 (doc: remove gittutorial-2, 2026-10-26), and listing
         gitweb.conf(5) was explicitly decided against in [1].
     
2:  fcc9260153 = 2:  f430b8f970 lint-docs: ensure command-list.txt lists all guides

base-commit: 0ffa3e35c7c82ab8d0de226149fb03b3f7674d05
-- 
ta/command-list-guides-sync-lint

