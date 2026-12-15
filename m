Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316492;
	b=olI/6UxB7DwukLXNqYA8PAksHRxrQGlQHDm+RCnxmOpYCYI0MnehI/qVpPb4rS4ItMtQ
	 GhJxjOFK0Du1AJI/utHhRNgCDLAFGiKnKXXcfDNogZut3tTOxv4B6ZH7P/tATh17+FET2
	 LqdxDVPqs9fikKor5Ht+KRQGW/FgOvgEVu7A/EAV0UIRn0ON1FNsHHVAqne+CCfNYW58L
	 Qp0csTPGor2d4MWjuATX/2Agg7nGDh9LP9OxZiMK/uYtjvLhoOgEvn5P0jqyTqsohJsVK
	 oQDiKkL5lrn45BOPXTabsdB3jpfx6++eDeIKLDj2rfH0+WYPNQywPAqYpfCSiizzqUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RrcrsdICKJdq83XM7kigTfT/Lo3GqjHVICeBHmcXII8=;
	b=J3yRRvFMdd4EE12haFN6Qkc9HVbortpVBxcsjwh8rVu9DWtDvTJzRPAGZv1Lsd7HAOMc
	 8KZfv7aoM4I3qpDzN4Q4P5r/yQ1E79EATaeheyDi+Yy5WKuyA9m0UOLO+hMQKpOpb7hcS
	 AFWF+PnbyB3yy0HTyAzbTykOKnqcoeaNmA0BSbjBNjEiDlps3v/1M/SeNEWdGs9N0gx8l
	 nBF9qU7uXghxQb6Goqdvh9+j15cmQAkV55OM3DR5dAf2ChSibad3oQUPmKIykU4K7DacN
	 /tmP2cHdwYay1wnoIbZd/xfdR6wjZ8+3LHkIE9TkcAiYLaiUZP03fNECdQLpMFTCjyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Chkbs6t8;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B112606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B112606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Chkbs6t8
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so669054eec.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 22:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316491; x=1797921291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RrcrsdICKJdq83XM7kigTfT/Lo3GqjHVICeBHmcXII8=;
        b=Chkbs6t8rvBIsi3iB5p7uQP+H1y74AL8j8uZCnTgUHOR0OhPr3PX0xrrJfDCaIDt4e
         3xLTrhzgabsRub5gIjEGZfWnttuoANJz6s0t7ZL/zbT2dhNmPak7o8B6s/JT2DwLoPn1
         a2moAvHmnfNYaBr4yShS9Wm3mcM7Nxy4WOe6Ym6LZqQ8S2FtCsLDnxtDT6auT1EWTQN5
         SCIe9NB2Po9rVO7gr8yTI40iVNubZwUv8Sa2M3tHNxAl9/XRcVYSPYD894XU1ph6/n9i
         K5cS9rrs3rK8KCbLCzcTomhcMg/QHkWanyt2ARQtKRktyHMDLOIDiFx9SOpB/6lzTGT0
         Q0Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316491; x=1797921291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RrcrsdICKJdq83XM7kigTfT/Lo3GqjHVICeBHmcXII8=;
        b=MPhSV5IZDPqr1FaDLj8JpQiqHE/R/YTrcv12eu9B0jcxljUSKKfYBrnljRKs0YS3LT
         qXgXCiQLXnLvxejJHlTH41ohOLHPA/5QRmuorBTawJJiGVIgtM3a+YGjLW5FqXJZXNQx
         MdVpfWaDKbqNLZW1lhXDBjXnrTFosHZ+onZeKD94tclTCrYihQJ242XZGuPnNR3sPzk2
         SA1VVGITo3vGV45apob537lkDri7teSJOX7xo+Q+y0BzGxVY8mAKzngvJuheLskH20Nf
         qD7FKGsOIXmaJVtvuhqsyDhNsWPi+TzozVEFX9l/ZvKn8TG3n5z4cSx4ozYrrbzyjK9r
         9C/A==
X-Forwarded-Encrypted: i=1; AL+hErFaYF/g7HykDWOflo+dhEHX/6g/imeIs+2cJ4qSV0Edb79B66PWcyeRQoHlwmnMytNv4R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEIKUiIIEhNbh6rtnMLrwV/nCS5PY9GEY1uWSjo5xkeveg3n4A
	bKU4pWontqL9c9OzPRjZ1uz4C/d1zKyGUjarmQYOwglBcwvg8dPUee7fMioODw==
X-Gm-Gg: AZFdTZcGuSAEQwxX0zOacIuExB8moFpwgvg/pZ4bRuj2iR3nK9yjDrfIwZd4Z6GcURd
	2ZhSc1KYCKBqJliXxEUrkIzRulvIDP16/hUKfEdVMN4K7DLAB/V4gjVpmdFGOr2HxzhbsnI5S33
	QQEPhXJeci8WrZKYRB3T4KlD7esdoJiTi4ga3YbxPBjpfy5Y9n46zus7MEqrP3SixOkuahcqqzh
	9h1GY1lEnaMbx9jfQealGXz/9Epz5La6lCC4178sqbyvA1Sr+GPFV3mQ5GfX5F72uTRibnBZQCr
	65kELiTpblXcVCsMgqqA3SBDq83R07AqcLUsleZ1ScYEad1vQFkfXvFwrMAU/UAjIZGv3rHZ2MY
	h1zQR42EolTgfdYbT20Mg9C1NvdIHhRlSy1vcgUMmUTvT76Jx1q+encXH0tGboHfJ3rwiEwzaEO
	KHRDeqOoAlmb7+mqg7woTZOWccgCMWicBeU6LhVQWpDR+Rb5gjAEyt8/v5AstCqAY+At0Yw3VQW
	BW/hRRp5d6wbBgZjwfsb8cgdlfTStBoPNx/rUfUw8T/M60tbynlkYyv+axsQVPRv7RbHA9I3eT1
	GmAK3y1s62158X+e4YtCHAjVOprrXG7DpBb3f/MCfQkDQC8GmTtUJCuORpX/Kayqg0DSKod7UXa
	90RN7Srf9fD8mE+h2H+zLNp2W3BxBeqE6QzJrVWAEWi3dHalcXsfiION0Uk/o/MBZatuWR210O+
	NgRK3Jtyacdci0r+MzEmgVoWc3Jm/N8yLDQw==
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr1604004eec.29.1797316491184;
        Mon, 14 Dec 2026 22:34:51 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm2434361eec.19.2026.12.14.22.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:34:50 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 1/2] ci: install git-po-helper from release assets
Date: Tue, 15 Dec 2026 14:34:44 +0800
Message-ID: <45c486160f860e4a186727ac3c197bf807bb3ba7.1797316198.git.worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
In-Reply-To: <cover.1797316198.git.worldhello.net@gmail.com>
References: <cover.1796908142.git.worldhello.net@gmail.com> <cover.1797316198.git.worldhello.net@gmail.com>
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

Building git-po-helper from the main branch requires setting up Go
and compiling the helper for every localization check.  Install the
prebuilt Linux binary for the runner's architecture and verify its
SHA-256 checksum before running it.

For two runs checking the same commit (47191454b1), installing
git-po-helper, including Go setup, took 24 seconds before this
change [1] and just 1 second afterwards [2].  The localization
check job took 21 seconds instead of 48, and the entire workflow
completed in 30 seconds instead of 61.

Follow the latest stable release redirect to avoid consuming the
unauthenticated GitHub REST API quota.  Allow GIT_PO_HELPER_VERSION
to select a specific release for reproducible checks and rollbacks.

Install gettext before probing the downloaded binary, as the helper
checks for gettext at startup even when asked for its version.

[1] https://github.com/git-l10n/git-po/actions/runs/48730730670
[2] https://github.com/git-l10n/git-po/actions/runs/49294167749

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 41 +++++++++++++++++++++++++++++++-------
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index cce118bdd1..4fa382a501 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -95,16 +95,43 @@ jobs:
             --no-write-fetch-head \
             --filter=blob:none \
             -- origin "$GITHUB_REF" "$@"
-      - uses: actions/setup-go@v6
-        with:
-          go-version: '>=1.16'
-          cache: false
-      - name: Install git-po-helper
-        run: go install github.com/git-l10n/git-po-helper@main
-      - name: Install other dependencies
+      - name: Install gettext
         run: |
           sudo apt-get update -q &&
           sudo apt-get install -q -y gettext
+      - name: Install git-po-helper
+        env:
+          # Leave unset to follow the latest stable release.
+          GIT_PO_HELPER_VERSION: ${{ vars.GIT_PO_HELPER_VERSION }}
+        run: |
+          releases=https://github.com/git-l10n/git-po-helper/releases
+          tag="$GIT_PO_HELPER_VERSION"
+          if test -z "$tag"
+          then
+            release_url=$(curl --fail --silent --show-error --head --location \
+              --retry 3 --output /dev/null --write-out '%{url_effective}' \
+              "$releases/latest")
+            tag=${release_url#"$releases/tag/"}
+          fi
+          if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
+          then
+            echo 'Expected a git-po-helper release tag (vMAJOR.MINOR.PATCH)' >&2
+            exit 1
+          fi
+
+          url="$releases/download/$tag"
+          asset="git-po-helper-linux-$(dpkg --print-architecture)"
+          echo "Installing $asset from release $tag"
+          install_dir="$RUNNER_TEMP/git-po-helper-bin"
+          mkdir -p "$install_dir"
+          cd "$install_dir"
+          curl --fail --fail-early --silent --show-error --location --retry 3 --remote-name \
+            "$url/$asset" --remote-name "$url/$asset.sha256"
+          sha256sum --check --strict "$asset.sha256"
+          chmod +x "$asset"
+          mv "$asset" git-po-helper
+          ./git-po-helper version
+          printf '%s\n' "$install_dir" >>"$GITHUB_PATH"
       - name: Run git-po-helper
         id: check-commits
         env:
-- 
2.98.0.rc1.341.g74b56ebf34

