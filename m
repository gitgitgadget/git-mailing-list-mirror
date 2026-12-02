Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228654;
	b=ba6yK/X/l645vXDFsuDy9A3KyEndtL+jrIb98SyIiERdKq63/hjNLTgGII2zwlzd2F3n
	 wEXr4RL6I0j0Wbtpfg89V3orIwl0JO1f/i/Ie/cv9R8gvgTX4Sjzz7/GsVbbX6IDXolUp
	 kpbl+JuTIkwKHGvhDB54Bsm9k5fHkMBj0OzguEMjN0BvktlYjjS2u1rz6rMn2OGjCWZce
	 0hxKLe9CMkfiMjBoUSADM0/kKlkWOZlSN/6EjD956FOVomGk5gXw7eH2uN4XbNQf/wd6K
	 rn4FsAQ/H9UgXACm4GdJ6uRqL6CdFqS63c36rGnq9FG6n4x6UEEwvciJxz7Utc2c37A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228654;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=IkXh4wxkAunLAloc6XRBRWkX0W88hv6se0JUujBw948=;
	b=Essh1LyygWsUxIERGpzbUsMiOnYFmVXaODhOBGVdrxy7Yg16WIiiz3mCKw1CDYy/5RL7
	 uYzUkLs2SwScjBuHBm4/tfLsQisDxMFAHwIeNYnjpeaIIDq/D9flV5MwRm/3h0jHVN50t
	 BfN+65Gr+iOZu8O96EUwGu8atd9/QaZKbLPN+I+USVZkzExiT7mc12FoEkR6Ru3QBKnWN
	 64NMZOU3k267NWOWj5hiKfu9IDuYw6U3TkCQDACGbjjeHgCl5A1foR/gV34Nl9sSac+D+
	 EOtDu3IOhqO3S65ycLvUhHqhebIVpPm2ym4wKVYPC32Pn9aECIQXQEsNEZ9ZqxHueAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=gurcImVa;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E79E606A698
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E79E606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=gurcImVa
Received: from smtp-03.utu.fi (smtp-03.utu.fi [130.232.207.30])
	by fortymile.utu.fi  with ESMTPS id 6B2GNsl8025254-6B2GNslA025254
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 18:23:54 +0200
Received: from ex19-06.utu.fi ([130.232.247.46])
	by smtp-03.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <taahol@utu.fi>)
	id 1xYn7a-003u9R-3g;
	Wed, 02 Dec 2026 18:23:54 +0200
Received: from localhost (86.50.95.90) by ex19-06.utu.fi (130.232.247.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 18:23:53 +0200
Received: from localhost (localhost [local])
	by localhost (OpenSMTPD) with ESMTPA id 081d4b3e;
	Wed, 2 Dec 2026 16:23:53 +0000 (UTC)
From: Tuomas Ahola <taahol@utu.fi>
To: <git@vger.kernel.org>
CC: Junio C Hamano <gitster@pobox.com>, Julia Evans <julia@jvns.ca>,
	Kristoffer Haugsbakk <code@khaugsbakk.name>, Tuomas Ahola <taahol@utu.fi>
Subject: [PATCH v6 2/2] lint-docs: ensure command-list.txt lists all guides
Date: Wed, 2 Dec 2026 18:23:51 +0200
Message-ID: <20261202162351.21591-3-taahol@utu.fi>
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
 bh=IkXh4wxkAunLAloc6XRBRWkX0W88hv6se0JUujBw948=;
 b=gurcImVahZxIonafidf4ASiVJzojlVG8dnVTj7q+2qSqs3i4kkfpHj2RjHm4ug0RnwrgZ5Tege+M
	rQBnt+aRclyOy5qq3A/TrWe8QWzHsoxAdgysWaBB7MtD+ObulYEbdzvugOc/eVCJTPJ2f+xZpeV8
	BhdMJN4bctW8juMUowCurlJOcjy221uebF5hLAO6iB6/2Qq1Zbhpc4QHXiK29nOtSE5BQaVWz8iT
	Z5mIXuzDc1s1FWVLf7HebXHAM68A1TkzffTfxR3jDGrCYvJou6RewUPfseRxE3cx+iBzP/Uv3H8b
	jNgYtPmZ2tk+tupN9yJQ+dSHvA5sBdTMIcCzog==

Since 2135e1ad70 (command-list.txt: add missing 'gitcredentials' and
'gitremote-helpers', 2020-08-05) there has been a comment in
Documentation/Makefile reminding developers to add new guides also to
command-list.txt.  However, there is no linter script to enforce that.

Adapt Documentation/lint-manpages.sh to fill that role, and let it
scrutinize command-list.txt against MAN5_TXT and MAN7_TXT.  Exempt
gitweb.conf(5) and gittutorial-2(7) from the new linter routine as
deliberate omissions.

While at it, mark lint-docs-manpages as a .PHONY target.

Signed-off-by: Tuomas Ahola <taahol@utu.fi>
---
 Documentation/Makefile         | 3 ++-
 Documentation/lint-manpages.sh | 5 ++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/Makefile b/Documentation/Makefile
index b574ca2044..9a05456a89 100644
--- a/Documentation/Makefile
+++ b/Documentation/Makefile
@@ -532,8 +532,9 @@ $(LINT_DOCS_DOC_STYLE): .build/lint-docs/doc-style/%.ok: %.adoc
 .PHONY: lint-docs-doc-style
 lint-docs-doc-style: $(LINT_DOCS_DOC_STYLE)
 
+.PHONY: lint-docs-manpages
 lint-docs-manpages:
-	$(QUIET_GEN)./lint-manpages.sh
+	$(QUIET_GEN)./lint-manpages.sh $(patsubst %.adoc,%,$(MAN5_TXT) $(MAN7_TXT))
 
 .PHONY: lint-docs-meson
 lint-docs-meson:
diff --git a/Documentation/lint-manpages.sh b/Documentation/lint-manpages.sh
index a0ea572382..640616e062 100755
--- a/Documentation/lint-manpages.sh
+++ b/Documentation/lint-manpages.sh
@@ -15,7 +15,7 @@ EOF
 check_missing_docs () (
 	ret=0
 
-	for v in $ALL_COMMANDS
+	for v in $ALL_COMMANDS $MAN_GUIDES
 	do
 		case "$v" in
 		git-merge-octopus) continue;;
@@ -29,6 +29,8 @@ check_missing_docs () (
 		git-stage) continue;;
 		git-legacy-*) continue;;
 		git-?*--?* ) continue ;;
+		gittutorial-2) continue ;;
+		gitweb.conf) continue ;;
 		esac
 
 		if ! test -f "$v.adoc"
@@ -87,6 +89,7 @@ check_extraneous_docs () {
 BUILT_INS="$(extract_variable BUILT_INS)"
 ALL_COMMANDS="$(extract_variable ALL_COMMANDS)"
 EXCLUDED_PROGRAMS="$(extract_variable EXCLUDED_PROGRAMS)"
+MAN_GUIDES="$@"
 
 findings=$(
 	if ! check_missing_docs
-- 
ta/command-list-guides-sync-lint

