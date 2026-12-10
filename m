Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908403;
	b=rgcBbw6oqXe+mr4TAmB1OwWZkaRSAyZe1sUrWszfCbhmXdR7bFnXjpHCNjPbfp/F17hR
	 P7Uy64PIB7fJT6mDBFqzPT4E5M8I0szcV8MbkDaF4D3ZH7HJlx1iZtJn0ajL9CtMkFoTh
	 uU45Oi9oX6uiSxM4EnAQkzB5i3tLYwnGJl9W3kS6cHwxwSZNa+fGFvCqGamjmNaHSmNKk
	 lVUumQDGIBO1O34Qa7pjOOvzzxFflHyl8+XeM/pWzS0322QentBOgUDLhQ5IsMgbH3WJm
	 ErpvnLQVKimzdZp1EvM7cyMCorjf/nTFwv8jTnhiXmY9bxGSUKXhepQSAw+UGs/LexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4nmzOsrKcQuCpowI4wURQVyO7iCdr6uZKOZJocNYXMs=;
	b=LS5adUImlBze5mZ7i94/eCR1w3UePO6NUJzH18NFDWHCzAlxVFmRhaxxQwk4MQERaFLw
	 Oj12cLQOGMEVZS3Zrpry1E6y/8YEpfABkNTnnylMrkOE3UuWd23N3qz0sOwCDxWgKQ3tX
	 z94FHaM/UL5Y0NkXm53fc2FvmWXntij/5swFrkAgr0Z3cmI5xt70Z0Kug4a6xCerGUQY7
	 wQmmvFDp+OvDyGRshNZB4kwzCv6Byscixcdw1NWVDv4ZSDeVX+DVw70iq8FfvLK3l5lZ3
	 m8xZn+FsfBsD9sCwQem/yvBEHnz5FclRFiGmz6s/1RtUTi+3/lWiZYw5/ZAySiHa2cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYMIJEmN;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A21606A6B4
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A21606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYMIJEmN
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3866a784546so3043846eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908402; x=1797513202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4nmzOsrKcQuCpowI4wURQVyO7iCdr6uZKOZJocNYXMs=;
        b=NYMIJEmNheqiU1qy4mN1uxXrIjjuu3JwBr7C1I40KxDro8HDhP8LT3MlFMRb+BNgcl
         V9wSIQuknkfqbe2eBBtK8eclsLCSZI1TexIJKysZAFyZwPpkFJLr+itlVxXx2R4dWQw6
         aQobTwx+46LO1dgLR6AYrx5YXvs60c2ae5VvFXh5ub3Kq5UOszguiwOAGj2nC9J/NyE7
         shmw3pGU34kgP8BZYcRB0yzY2bNCWIF4LygpfTqamsOMarHFURd1jRWh8YBHLkixheNe
         UIMpAWBLiWZhsYox4Wz245c5vvI2NtM0+D034mcQvgUl8N9TbzIpb25tbOyVMgTwhokH
         JRqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908402; x=1797513202;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4nmzOsrKcQuCpowI4wURQVyO7iCdr6uZKOZJocNYXMs=;
        b=kPnCkr9HwmC+pAGSIh1Gi3P/Mpwheh+0mbE+6fof9BIVUyGdiNJ+02Rd9lQPvYHoDA
         SNf+BK/WfIb1Qs10cmcBN4xnF5wW3LD7ycINXGCUnQ5MsronrZk0njmMasRyuaV/jSMP
         5Ejqshk4btOwof2WnhIjs3Oxpd/1A6q+EsK6fnMSQR9BrdEfMFaHghszbVeVZEH+Qv0D
         7P3vJ2TnHLwKnF9uXwRVsBXvG+nvGkubd7REFDHyvBwilG4lqdquhfAWbNVLY6jrAcT5
         kFH1ZBtW4haYmVJZ27nmhXTHr5JKu/FzecPXHRq4WHQWx6jOOHDwEH4FTx2hX7muGeJJ
         9nlw==
X-Forwarded-Encrypted: i=1; AL+hErGsfh5Wo/qBT3OM/Dyf9xRonHuHqauKOBYUUeX2qQFNUc+LcAfTTnyZWLLecXZoFMR1brY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8JEMuhyvjtBsUgwgDrIL+kIpwdwUXnPOSBRxT2T4Njhs+JFwQ
	q4rppxuV3ZNlFiHdo4OIDyKcJWJy5f5nM23gzlFfuQ2vi/TSzeegdLDX
X-Gm-Gg: AZFdTZeFSR8CGQ8nQiOdKXe2Arp+s2nFm0n4mKQSFR0U6bEmL2SJHtrT63E6PyVkoc/
	Tl4M+G4qcctHcEoBZOnT3BckOTR+ZVpInfNVJGR57wvdy89srTbmm01OPMcXfoBseURijxAAdww
	VnMWGJkOfKTum6usJ9Mbt8vmVvrUV//QE6gFH8cQ8vOZ77fHgWg5XhAI6E1ZRLePIHUM5yGiu3b
	jyZPPkCIStdwUn21VS8YVZnmX1TmslRMN6xw6YyYlaub66z3iLUusNxblND9q0jZxqHM6r0cCR2
	jQTM4zhKbeCA+LsbScplIC+ePsaWqn6qwgB/GS8Ji7QN8xnA8SP0ymZXMhnUx5fO5iByFVgetwW
	1EK1jlavRrPR0jChguM7FKHFvfAHJSbBIm9SHXqQqn5uFJ2Lq3UO4SQ8kb1xGLqGl024xP7Wrc8
	p6phb5D5xe8VXWc9nYZ4jtP1WgXfMMJ9Vkmq5ELwtr5sXoNiK/BYucA7FgjZCdVB7nQ/DTj3W6X
	5HUbJbKowgg4p6Zsr50Jfe9l5aqOWQbRgz34MLDP2+OpKYZt6Fs7VsnPD5lq7z3vy442wkn0L8d
	hH+E5LyoiCWhjrmBDunHpJe6zvX4oQhsZ1Ba67SPmKcYCqavJ4hF6WE2pAmXphXer6lPnme8/Oe
	0pw2ZZJRIUtsFBa1r7VtUw98G2HtNQZ/F90KGJbvxmcjU9nSCqnUW028C67ARGlsyc8m27OdPdv
	0TmKhrfvAKlaeYq6HyUndQ5ogg67KBO2/wWA==
X-Received: by 2002:a05:693c:6395:20b0:386:959c:11ac with SMTP id 5a478bee46e88-389bc32f396mr5108273eec.6.1796908401720;
        Thu, 10 Dec 2026 05:13:21 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:21 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 3/8] ci: report each l10n check attempt
Date: Thu, 10 Dec 2026 21:13:05 +0800
Message-ID: <b1662ed31cdb590711d6d755ad3a0ee112e2dfa8.1796908142.git.worldhello.net@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The l10n workflow used one sticky comment for warnings and errors, so
later reports replaced earlier ones and successful checks left no
entry in the PR timeline.

Key each comment by workflow run and attempt, and post a result for
every completed PR check. Show the status and checked commit up front,
link to the exact attempt, and fold diagnostics to keep the timeline
easy to scan.

Maintainers can rerun a check with the latest git-po-helper and get a
separate comment alongside the original result.

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 69 ++++++++++++++++++++------------------
 1 file changed, 37 insertions(+), 32 deletions(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index 0a346abc32..d3cffc903c 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -80,42 +80,47 @@ jobs:
             --github-action-event="${{ github.event_name }}" -- \
             ${{ steps.setup-tips.outputs.base }}..${{ steps.setup-tips.outputs.head }} \
             >git-po-helper.out 2>&1 || exit_code=$?
-          if test $exit_code -ne 0 || grep -q WARNING git-po-helper.out
-          then
-            # Remove ANSI colors which are proper for console logs but not
-            # proper for PR comment.
-            echo "COMMENT_BODY<<EOF" >>$GITHUB_ENV
-            perl -pe 's/\e\[[0-9;]*m//g; s/\bEOF$//g' git-po-helper.out >>$GITHUB_ENV
-            echo "EOF" >>$GITHUB_ENV
-          fi
           cat git-po-helper.out
-          exit $exit_code
-      - name: Create comment in pull request for report
-        uses: mshick/add-pr-comment@v3
-        if: >-
-          always() &&
-          github.event_name == 'pull_request_target' &&
-          env.COMMENT_BODY != ''
-        with:
-          repo-token: ${{ secrets.GITHUB_TOKEN }}
-          message: >
-            ${{ steps.check-commits.outcome == 'failure' && 'Errors and warnings' || 'Warnings' }}
-            found by [git-po-helper](https://github.com/git-l10n/git-po-helper#readme) in workflow
-            [#${{ github.run_number }}](${{ env.GITHUB_SERVER_URL }}/${{ github.repository }}/actions/runs/${{ github.run_id }}):
-
-            ```
-
-            ${{ env.COMMENT_BODY }}
+          if test "$GITHUB_EVENT_NAME" = pull_request_target
+          then
+            if test "$exit_code" -ne 0
+            then
+              result='❌ L10n check failed'
+              details='View errors and warnings'
+            elif grep -q WARNING git-po-helper.out
+            then
+              result='⚠️ L10n check passed with warnings'
+              details='View warnings'
+            else
+              result='✅ L10n check passed'
+              details=
+            fi
 
-            ```
-      - name: Mark existing PR report as passed
+            head='${{ steps.setup-tips.outputs.head }}'
+            {
+              printf '**%s**\n\n' "$result"
+              printf 'Commit \140%.12s\140 · ' "$head"
+              printf '[Workflow #%s · Attempt %s](%s/%s/actions/runs/%s/attempts/%s)\n' \
+                "$GITHUB_RUN_NUMBER" "$GITHUB_RUN_ATTEMPT" "$GITHUB_SERVER_URL" \
+                "$GITHUB_REPOSITORY" "$GITHUB_RUN_ID" "$GITHUB_RUN_ATTEMPT"
+              if test -n "$details"
+              then
+                printf '\n<details>\n<summary>%s</summary>\n\n' "$details"
+                # Strip ANSI colors and render diagnostics as a Markdown code block.
+                perl -pe 's/\e\[[0-9;]*m//g; s/\r//g; s/^/    /' git-po-helper.out
+                printf '\n\n</details>\n'
+              fi
+            } >"$RUNNER_TEMP/l10n-comment.md"
+            echo 'report=true' >>"$GITHUB_OUTPUT"
+          fi
+          exit "$exit_code"
+      - name: Create PR comment for this check attempt
         uses: mshick/add-pr-comment@v3
         if: >-
+          !cancelled() &&
           github.event_name == 'pull_request_target' &&
-          steps.check-commits.outcome == 'success' &&
-          env.COMMENT_BODY == ''
+          steps.check-commits.outputs.report == 'true'
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
-          message: >-
-            ✅ git-po-helper checks passed for `${{ steps.setup-tips.outputs.head }}`.
-            [View run](${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}).
+          message-id: l10n-${{ github.run_id }}-${{ github.run_attempt }}
+          message-path: ${{ runner.temp }}/l10n-comment.md
-- 
2.98.0.rc1.341.g74b56ebf34

