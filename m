Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908406;
	b=G0VwMKq5WYL+Ycxf9+JOXj3QpP0DeLtJ2Pv73DpeDma08zhMm/0BfZSiSJUjZXNnTfHM
	 wxhtcweEHdgsYdvKqkYB+aPvoJgjnFDhijrWe3qSky6upP13UTBj6GM8I9joJB4JjHF9/
	 BIiG3RLrvmntS4kbBa0WBW0sVuGE+OuL4P6lFFR+/ihEgmxjll/jw72zZIxPg8gKjorgI
	 +IjDjivNuWqWWwt/yhvsReon7jXTGdxjuaAWjxTQ1JiaVEdxd+aWx8ryyp0U8JBQkT3tC
	 Mo6AdFim6mvowsc0m+TmDpc+gODwWbgRtep7hob5JHywySvCDoz78qCInGL2Lsw+/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RdhOp58FArlUU4YIfrnMPht5mFwPOSVdT89PQ2fD7og=;
	b=pEWZL+3T1r/CE782+69Slw2tmrMpPlmO3L6m83CK9RkB6BfPiWRCtvq48eaZpgaTB2pc
	 UeDFhGkulb7z9Ck/32cLfE59+7usxBGUQ0dGMSV3AgAmPYUmPL4UxaHnAT7QZSlnph9Hv
	 r/uKTLFImsOeFJmnqqaeOmKdKeUdNesAp/84p4eykK13hXFd06eX+5nJKldR2jztEigUZ
	 t+tjHyN38900GhRlmOjvgzgVvcyk+wtooBSSRqUkTEU7JYeUBwb+DVJWWUXeEXjrPHKGP
	 rYRWYiwO0HXrEeEJ2FnmzifW+4nmaBffYjmbAa51M0VXBt7vCFpgo4g6coFlZdkK0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dc+zc6ia;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F53760A260F
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F53760A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dc+zc6ia
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so1017025eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908405; x=1797513205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdhOp58FArlUU4YIfrnMPht5mFwPOSVdT89PQ2fD7og=;
        b=Dc+zc6iat7rpQLOxMNRkH6/N19R3Ubs1Jw81fkbs3eHxUqETaSZkj7LhQZ27wysExn
         BME6c/guoaPjeoAXzji9q2RxfJf5MmJgLT267esi2CbgVLAz87p63HJXnnFwznlAaSrd
         L0wO89l+4HLm3n7k80ZwuLwvoftJXTArUvyq4lZhSCKTlMx6VpbtAG1IHDJhD3M0Le9N
         OYghzZirZFutMdDVDiYx1D389FUL72uwwDWjKTX5ddMj+gZDsWjdJagbS6oG371dSb7i
         EDgymGZt3nRzU5dzoO91SXbaXHjAsb7qI4Xh/u89sTRXO9pHG/GpG3YHN+NE/m8Kows7
         6TYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908405; x=1797513205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RdhOp58FArlUU4YIfrnMPht5mFwPOSVdT89PQ2fD7og=;
        b=Gqay9o+giNy9KM8XT1clbgO7D2N8fAsIpWx16swjh/UKy43qDK0dfjRaKzI10x4f37
         lcFuSSkM6YOo0Kpzc0I9Dn0BjqKZNsuvzZxTXtFmcWekNPxA/IGvShMpvGiBBOYJ0m+O
         n7al7NWkg+RBVJ26Z0EPGO/7iEy2qAK4DHG10fVEChN0UIGhk2QfpdQho/zYE+/YGjZE
         eWd3KnEs9pP4alWLkg1GG+uTuqAQrOz+9X27PbanBAdyToJeqUhWOTmHHeKSPCPnydfT
         i+h2GL8Be5zp30TtCdQdHKoFd2udmuz3Vx4LzNTNNvh6BWSaKPtwYdt39irut5+PnnP1
         DkDw==
X-Forwarded-Encrypted: i=1; AL+hErHXhkmHyYg6SrHmrxurYz+Up0jpaQ/psX5LwANsCEPzffQVPSxJecR+ye/hzsrdpKP70FQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFew8xGEpPpPUwH4IjeGHrnltv+J9rFgCZeCkMksDrIme2gIT2j
	qGxbZl/9WyNMr4sFT7DnOp0L6hb9sNFwFJWijVkVFspoFHCyJHF9eWm8
X-Gm-Gg: AZFdTZcI4X+Kn9IIRTXKiH9NriSwY2ZqxnEmnqJTKr4NS1UYXiUabnARlceWAjS48FI
	WlrBcALbBYMBCN69qi7xbrY3p2uw7+f+9Ic8XwJO4DK/JrLqK5c/FzmEEALqTZrnpP4A4AnoLkS
	p+L8GZoprtmEBNzGDubKv/ILnOKLTXJq7EjXTE/ShZ4cWzp6KNXFW79qXfc1VsNRch4bpsBw0Y3
	OMwLAYZTOc9hstGcvtKQiVrLBL7U5I9X55k+gvJJM4EXEXRgDwrghOm3UDv7BJgoMX59GQKitu4
	ohbMDyAr3lhHVW/Y7xZPUQOHohcu3s/FW2F0BzoJjBHN0Avnb+LE7eoFQZBRnxS3bpxpLXPal0W
	iM4tRB0fXBLlzG+oi+ZkWmgOOdBFf65Y/VXENtEkwl6MnHQnSKScAFo3XAUxSd/Pfik48ncmrNL
	DttdnsYxtbsP+yxW5LfgN+dL1cL/M0LlEaJivN9J9t5DigNg6ADDH0i6oFLPmsybLIjn4yT4LrH
	u5x1dYxRnxuxTo+6j21aY/S0xfBs/pA8HF+ghbNMXO3rlZCz/sp3OLkl8lCQ5KO7lms53T9+07w
	KGIg64h+wRlKRFifHSvnOUu62vFS2ISa79jQGKqM3drAvY2EO4rGcFBIqgT1+Yse4bm/9EvA8Kb
	wzXS6kDi8N5wZKy1Otl50dK+FIgYC8aMer55oP6SRfaH2fD05Li/MINDd/Q1nlJ2ahK6v0kylqn
	iNdeoj4lcDV7e6
X-Received: by 2002:a05:693c:4154:10b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389ccb89f9emr2767534eec.6.1796908404996;
        Thu, 10 Dec 2026 05:13:24 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:24 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 8/8] ci: post l10n reports with GitHub CLI
Date: Thu, 10 Dec 2026 21:13:10 +0800
Message-ID: <358744a8b59997c052b52364666bb18efeb6f7bf.1796908142.git.worldhello.net@gmail.com>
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

Remove the third-party comment action from the job that holds PR write
access. Use GitHub CLI to publish the report for each check attempt.

Keep long diagnostics readable by posting a UTF-8 preview when the
report exceeds GitHub's comment limit. The workflow artifact retains
the complete report.

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index 6ae7879d4e..1ee49da14c 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -181,8 +181,29 @@ jobs:
           artifact-ids: ${{ needs.git-po-helper.outputs.report-artifact-id }}
           path: ${{ runner.temp }}/l10n-report
       - name: Create PR comment for this check attempt
-        uses: mshick/add-pr-comment@v3
-        with:
-          repo-token: ${{ secrets.GITHUB_TOKEN }}
-          message-id: l10n-${{ github.run_id }}-${{ github.run_attempt }}
-          message-path: ${{ runner.temp }}/l10n-report/l10n-comment.md
+        env:
+          GH_TOKEN: ${{ github.token }}
+          GH_REPO: ${{ github.repository }}
+          PR_NUMBER: ${{ github.event.pull_request.number }}
+          REPORT_ARTIFACT_NAME: ${{ needs.git-po-helper.outputs.report-artifact-name }}
+        run: |
+          report="$RUNNER_TEMP/l10n-report/l10n-comment.md"
+          # GitHub limits PR comments to 65,536 characters.
+          if test "$(LC_ALL=C.UTF-8 wc -m <"$report")" -gt 65536
+          then
+            preview="$RUNNER_TEMP/l10n-comment-preview.md"
+            {
+              # Read characters rather than bytes to keep UTF-8 intact.
+              perl -e '
+                open my $report, "<:encoding(UTF-8)", $ARGV[0] or die "$ARGV[0]: $!";
+                binmode STDOUT, ":encoding(UTF-8)" or die "stdout: $!";
+                defined read($report, my $preview, 60_000) or die "$ARGV[0]: $!";
+                print $preview;
+              ' "$report"
+              printf '\n\n</details>\n\n'
+              printf 'Diagnostics truncated. The full report is in the \140%s\140 artifact on the workflow run.\n' \
+                "$REPORT_ARTIFACT_NAME"
+            } >"$preview"
+            report="$preview"
+          fi
+          gh pr comment "$PR_NUMBER" --body-file "$report"
-- 
2.98.0.rc1.341.g74b56ebf34

