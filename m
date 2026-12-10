Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908404;
	b=3IptmoSxriKyyHFAKrYuDR6m8irb/xXzon50+cggyuYkRfzYKBtzjWpZ/0g7j4HH3XsT
	 f5hb5PeY2REA60kq24VNJddfc1jL9uKKUPhk3oCcCdsIFQChKSP0x7zlM6CqeCVa06Z+f
	 1SG84VdAIevX7Y/qn031/PdJCrHWXM5bGGoKuJpDKWbdE5qtnQ3TaMRTYnBrZRc+0tbw2
	 4Rc5L30B5JQG2dtj0xL9Vt0QOBLwdWJWn+6cu/89bogRbPhDdzUUk06HVVK0xDbkJtyWs
	 7y/6PuTVHoHkBwto9flmvT3LeeIupDEaKcAxALV9mflp9NBjzBfvsPH0GXhAmxG9s+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jzjRSdhT5SZ7z31fU8Q+zz87+w8IyGgDsyo3Ht58/ww=;
	b=puKPDV7gJN4jKUwtldR4xKOhJBRS6yXr+gMd1CQReF3U57dUazTyyTnlvD7mKMVXJyZz
	 Ssw+CUTFgVYf+Stdl7OCl0AUm/DqvHx3K+QRNZLxrzvScmN51zamGmZi+jz9FEmYR2ZtN
	 aCNkiS/7Mw99TxaL1Igh87CaPdXtBG8WdOqzEVv2FN6W3Q8HBLlN2DFlv0zn8ZChTE7tr
	 lUVT6yvjtm/XrFnGGOMhrf4E0+n3YGBKjUSrNU0twFfxFlG4sttFUNIESoxZ1UugAQYyD
	 meIdTC1vgJNdJz9b5306wxKhu6H0AInvBuJZFUu9YBPGS61Lw3LOGf6XH/SamG7eWIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZB06Xq45;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B845F606A696
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B845F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZB06Xq45
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so3043989eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908403; x=1797513203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzjRSdhT5SZ7z31fU8Q+zz87+w8IyGgDsyo3Ht58/ww=;
        b=ZB06Xq45sNFQYchE2Jf3ZHfmQ/WtAVWTX3MURASQINOIamqvr33VXFlJXMUnWJIo9L
         Q1KEox7Ov4yFZStPJTfVaoSziRzeZse5qG5w7CZ0P0IEMvPuZc9/nXO6TS2ko44LxGmK
         Ob0OGAwaLwslnOaLPX2T6xLRs5Ky3h6EKrut4qTaWreIdr3dqhMnYNj8CoTZSTv7F4x7
         PWIu9K2/s5LRYAk3RF+AuGHXwQQF9LRZqSVXwzI5cNRA7gBM5LaZxgvUa1O1Jv1HpKtu
         jSyWd1hIrMFSxDpQwaynCCN0EjpkFIzti7RkIq2W7fJxybewu9WXgNawA7DZOVcyUPKt
         xz5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908403; x=1797513203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzjRSdhT5SZ7z31fU8Q+zz87+w8IyGgDsyo3Ht58/ww=;
        b=O1yeKcTRIZBBha+x9JCVxIHROgs1Mj53p8iZhsoRfXVPByRgQ6ugGuhsWkB64+cgJV
         NDdamfT6xqznCC2Qu3rjGUkDuYQ/+m6GkNyzxf1p+FCnEXMohlXFTnvyxyiYuehFtvKn
         xzRoACX2sA/H3V+vA4oHuVT5sBbJ9RP3b7Czgv80zxFPhM2IOWQeMsFgJ7az9Z4adX3Y
         QMaDJ83KntM6nB7bkH2+oHIUwUInuBUtR3nMPph1MmVIVdHPlIBOhvFRtOf2qWjcZdQu
         eVyUQCepenH1tI9XNcU7gvgDkP4ql3KhU5GMCbXSZw0w/0xuy5iVqvsAJF/fSHOdjQ52
         qmVg==
X-Forwarded-Encrypted: i=1; AL+hErGiEdzq1XrexjwDFdCAUzqgdMa3Cim7EAfR+2DIaK1ZMt85vpxgWY9+/oCdcAQbOKldF44=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtr8ECVki1cztnrxZ/g2qqJ50YMvSsjSD6R2dZrl3bChw/9xug
	5LNMI9VbNFZ+ARvqenBJZWs7gwwDAd//lQ/BPWr4/J4c3yMb8UIQlRRa
X-Gm-Gg: AZFdTZefMuQTTWnsLSI6+aFHVVZgElPMiEfF42fLVrTIvKaxgd9MrCu3Zz5HLrBhyrC
	0RCj7QxQHS0kvbinpVTzs/GKYr9BEbATeMj/BZDtz7uFCUQZu7szhBGIPP0c6BWdqbkFaDP2taH
	UvUh3fMADhz4mnY4NyOkIfo/o7lOgmZrQ39/EpNrFaZKF/DkYwfCQnaswKa9tHlB7O5WcH9/Me9
	CjcbGgVZGRgNIwfAL+uqfBLG7W0Op4aL2+mNQikkSA6DO7Yr8dJoi8RlyM5N+chSMzz487tmmtz
	IhtcA478+wrzPlgLZEfH9X9/PipAhOqgTUI4kOnPaCteUnQd59ajA6BTrCPTGPRE+taRdu7s1jN
	hqL19y01nCWqHlJYoqyBCpiysxcnkT5s09StiNedDf3EOJtx/rUd/FC5oKh725ne1EEt0tlZoFy
	DCRpxAXqlmDxDEU6ol7G7ti8Vgcg+c7yFCbGEMV3vrOCI9vAS83WodeMd6wFyVM67+rexmZPFqc
	JP1xLTyIm8i1vLLnpZLdhxSESNrsQhrLf3GU8f099GPfZ7NtMuZ/GY+UDXMINTAiXQjobd9AHFK
	xjNXVdKkADtOvy9iomuSiuN8212igzzaPVSMVa7/zj+sLVyW7tgU6Zxl5Dbc1LW2E9NvO9/eun8
	pcrOaDliHpopJsX6SLwsDBx5sAsTP4cgDgfgTWvLUvgKMT+4IpBTYTCl4aVof0hEkbI5zcpYNvF
	a+boP4W6bqt2Uv
X-Received: by 2002:a05:7300:8cac:b0:383:600a:4577 with SMTP id 5a478bee46e88-389bc3749b3mr7756452eec.23.1796908402855;
        Thu, 10 Dec 2026 05:13:22 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:22 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 5/8] ci: isolate l10n PR comment permissions
Date: Thu, 10 Dec 2026 21:13:07 +0800
Message-ID: <9e9060631263dabb6cef9b14b2ab88856ba16c78.1796908142.git.worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
In-Reply-To: <cover.1796908142.git.worldhello.net@gmail.com>
References: <cover.1796908142.git.worldhello.net@gmail.com>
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

The localization checker handles data from fork PRs and does not
need the write token used to post comments. Upload its report as
an artifact from the current run and grant PR write permission
only to the job that downloads and publishes that report.

Keep publishing reports produced by failed checks while preserving
the check's exit status.

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 49 ++++++++++++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index 19c45658ce..e4e3d6477b 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -1,7 +1,18 @@
 name: git-l10n
 
+# Use pull_request_target to post localization check reports on PRs from
+# forks. The check job only reads the PR's Git objects in a bare repository,
+# without checking out a working tree or executing code from the PR.
+# Only the comment job has pull-requests: write permission.
+#
+# GitHub's default Actions event policy can block pull_request_target for
+# public repositories. If blocked, allow the event in the policy that
+# applies to this repository to enable PR checks and report comments.
+# https://docs.github.com/en/actions/reference/security/securely-using-pull_request_target
 on: [push, pull_request_target]
 
+permissions: {}
+
 defaults:
   run:
     shell: bash
@@ -13,13 +24,15 @@ concurrency:
 
 jobs:
   git-po-helper:
+    name: Check localization commits
     if: >-
       endsWith(github.repository, '/git-po') ||
       contains(github.head_ref, 'l10n') ||
       contains(github.ref, 'l10n')
     runs-on: ubuntu-latest
-    permissions:
-      pull-requests: write
+    outputs:
+      report-artifact-id: ${{ steps.upload-report.outputs.artifact-id }}
+      report-artifact-name: ${{ steps.check-commits.outputs.report-artifact-name }}
     steps:
       - name: Setup base and head objects
         id: setup-tips
@@ -132,15 +145,41 @@ jobs:
               fi
             } >"$RUNNER_TEMP/l10n-comment.md"
             echo 'report=true' >>"$GITHUB_OUTPUT"
+            printf 'report-artifact-name=l10n-report-%s-%s\n' \
+              "$GITHUB_RUN_ID" "$GITHUB_RUN_ATTEMPT" >>"$GITHUB_OUTPUT"
           fi
           exit "$exit_code"
-      - name: Create PR comment for this check attempt
-        uses: mshick/add-pr-comment@v3
+      - name: Upload PR check report
+        id: upload-report
+        uses: actions/upload-artifact@v7
         if: >-
           !cancelled() &&
           github.event_name == 'pull_request_target' &&
           steps.check-commits.outputs.report == 'true'
+        with:
+          name: ${{ steps.check-commits.outputs.report-artifact-name }}
+          path: ${{ runner.temp }}/l10n-comment.md
+          if-no-files-found: error
+
+  comment:
+    name: Post localization report
+    needs: git-po-helper
+    if: >-
+      !cancelled() &&
+      github.event_name == 'pull_request_target' &&
+      needs.git-po-helper.outputs.report-artifact-id != ''
+    runs-on: ubuntu-latest
+    permissions:
+      pull-requests: write # Publish the report on the pull request.
+    steps:
+      - name: Download PR check report
+        uses: actions/download-artifact@v8
+        with:
+          artifact-ids: ${{ needs.git-po-helper.outputs.report-artifact-id }}
+          path: ${{ runner.temp }}/l10n-report
+      - name: Create PR comment for this check attempt
+        uses: mshick/add-pr-comment@v3
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
           message-id: l10n-${{ github.run_id }}-${{ github.run_attempt }}
-          message-path: ${{ runner.temp }}/l10n-comment.md
+          message-path: ${{ runner.temp }}/l10n-report/l10n-comment.md
-- 
2.98.0.rc1.341.g74b56ebf34

