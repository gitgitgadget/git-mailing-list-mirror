Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908403;
	b=DteOz3Ar/Uo0rmQqv4d4bSd2Url8AVS2tKHYaCJ87hT6qDZzZGEx1DsIYbIaMw3RkqEh
	 9zQA75LfWmJ/02ZCECR1XbFzq0xix5nQyCgxhwFthM6E462LbJh6/Lhw90LSdEKZCz0FG
	 9HziLHYcAVP+8bXcRirkSUdeGimxJNm8aDjeGEciBL4eL0tee4y8aS1l3fby0LCSsTaGV
	 6LS3R5MmajAObTk5xUwfKYK6nRTcnAiT1n0fI7JGKNTLjT1ocm34EitEHsqydowy35q3e
	 OR0wqKR53i7gjJCn8m85GuPZeo2I4EiC2QnS1uYKJIt3alcgYjKUBRkFqeT84J8Enaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8Hf9TfEUgOvf7OB2r01TbBXNRnXi8tCLUxLtkc5luS4=;
	b=cJG9D123Sph3hQHLxc4S/2pCvrTgU8YjKsUdOoY9b8smB8t6dCamZ8+jHxF+k4AT3fcR
	 aNbNIS85IjGiOfqkgtDiWk2SBbybDAoK/1YzrNEpIIPpGS5xUJZ4yIhd9cBMDGsmgDLb/
	 XmM4wHm38VxYhkoyv5E+b1OqkV2H3+1kbKWqM0OlYxmRgcHUJca2sKdNpnnuRzydzjfEj
	 RJiTiKqnviVPcSr2b3IhLmc3c21uKKGS2adkFhkmq+OPatRUhVnZi3og1FFV1rh3P2A+t
	 ND5jimmEqeQVxTgA0NG6LNZoHrBsUoMbhLe6dza5U+JtpdJjoz+s0ksVKxQF8W4P8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B757ScXz;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBE4606A6AD
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EBE4606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B757ScXz
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389b2887035so736446eec.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908402; x=1797513202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Hf9TfEUgOvf7OB2r01TbBXNRnXi8tCLUxLtkc5luS4=;
        b=B757ScXzaiiicLAJQGYrgF0DdCNzQlQ7PpvQZO96mKCyd9rNwHcXK+FWiTnnLWAypb
         r11WqCJJ9vTyGlVPdvg5bDr0SS1BsVg5q8W6VMHF7g3iCEk6epe+cmk1S9xHmNF8RBMb
         qOIxfxgWsZZ9A90M69+UA0HiVEe47EWaTikmnVMeqp8HMkni5bc4mwfGP0FTyBTyN+xc
         f14V/5IhUsWaoi0ZjqXqbYLM/aQEqbdKeh6grtzq6zO8TZ0eq0t5BmMThVeR/3r9c+w4
         ms9G9XuDwrJPK44my/OYD3V1Fer6WErH27vsBJviYjaVyDjn2b7/7Nn/IsvkoZ5PNfX4
         9Aqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908402; x=1797513202;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Hf9TfEUgOvf7OB2r01TbBXNRnXi8tCLUxLtkc5luS4=;
        b=w08ufqVHorHQtoqRZI1LRcJiYilnDUrUj8WMCNwODDXm84+ta1Fkxk3RUA2wNqjQOL
         SA/hvoUv21RyWGuMiMcCpRXbGXPpMfZKU3+YOhoQF8uUU660pYCzPFza4PoE1XVsuVAw
         YSUPUWnP35XDgu21fJNmIlrcOhcdCprP+ychLtkEfTxg3syOJZ3uIiemmHyw90zqsrH3
         Af5hQNH/EZVgCBXGbM7mqBK9H0bml1TDCUoPu9C6Dz5wEe8qmHOlwvwvis0h/9dbLV4K
         hV0ByazpmabdG5YOTICE0kZQcpu3keX1bkOiGCUugyd0q7Ss1QQYwzGFdctuAEwa6PXi
         mpEg==
X-Forwarded-Encrypted: i=1; AL+hErEnUBYg6Ms2X83EnaBoodMR3Wf7H387Ma4KSzHNFJgWu7Maka8BdJHOVK3IUs5XC9YfxJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E/ir6cvcCi9/9+MdxR6TXI2xKYdL/vk/CueuIs/+PqQ64cGGU
	rHj18yec/o1KLRWSDk71zlXiOgbi4FgKyUejnbVkYLTK893E5RKJCUFE
X-Gm-Gg: AZFdTZcWSCZyvABkAwvWI8XITn9LCJD+t9669IWDZSGSsrB+fb1MggjWcrWs1y2NUZ0
	oEZIOMSf7MeawyhiWrjS0ytN1ne61nUwis/4B2MoFyX2luP0NfW1GSitaKo+q0qfgjbtCEnrx7N
	kKc5mT9wI7ZkOakf8r5ogvWV2Bo5Sc0vVIV33OKzEbvnWqRVUQnMNpwzjzMsbYisGWN8XaiFhfk
	ATDfy7Ht/AzbMMBKWCr0ucz7IN7X8k7P+2g/pMzOA+8jWh1gCRSmae3kxuINX2T3H10eOkUDgHL
	aX5y0Eeua5lR2rmIj+/Go99OuW70bujcWygplhVb+u7SZjOGvj/UeNaWLpbDJiMsKEBsxWtfztv
	nrOj+TuDMGdBH5FUCWrDmQKDm4/g995JjCI8iOYdSVLNfDeTeulPht91XT9Tv+u58lorygHxwKz
	pDIYku18AFzcWgmYckKrIXVGHnbpnB/AT06dcwy1FmpdxJN45Zzqfgw7hi+JjZPkPoMbSvfYwiq
	NNemiMToAcW5lV00okQGMicZ+Xa8VkzJf7cMY6q5WiUueMbfzyCUXQ5Wxd3EFw8pNsSfrwu9sPo
	DCG1R8AEhKCraudV9Im5KmQaRxdb+1PrRR9cKH8+6oIHuJC+7YWSGbaPOzGysFmoBG/fKtK5Be4
	yXzjUJEX6JTsVUk4tCBPCCpdNZ2qLNRZBTh127nEhF5FaEq4cTYjMfZHyoABbfY24JqgxgNn6UV
	RpIRpZnDyVnIDy
X-Received: by 2002:a05:7301:905:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389bc59de69mr5302899eec.23.1796908402284;
        Thu, 10 Dec 2026 05:13:22 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:21 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 4/8] ci: pass l10n inputs to the shell safely
Date: Thu, 10 Dec 2026 21:13:06 +0800
Message-ID: <45178af37d505148c110b076c298befbe850dcc1.1796908142.git.worldhello.net@gmail.com>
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

Direct expression expansion let ref names enter the generated Bash
script. Pass event data through the environment and validate object
IDs before making them available to later steps.

Quote refs and pass object IDs as individual fetch arguments so the
checker receives the intended range for push and PR events.

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 70 ++++++++++++++++++++++++--------------
 1 file changed, 45 insertions(+), 25 deletions(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index d3cffc903c..19c45658ce 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -2,6 +2,10 @@ name: git-l10n
 
 on: [push, pull_request_target]
 
+defaults:
+  run:
+    shell: bash
+
 # Cancel superseded runs for the same PR or push ref.
 concurrency:
   group: ${{ github.workflow }}-${{ github.event_name }}-${{ github.event.pull_request.number || github.ref }}
@@ -19,38 +23,54 @@ jobs:
     steps:
       - name: Setup base and head objects
         id: setup-tips
+        env:
+          PR_BASE: ${{ github.event.pull_request.base.sha }}
+          PR_HEAD: ${{ github.event.pull_request.head.sha }}
+          PUSH_BASE: ${{ github.event.before }}
+          PUSH_HEAD: ${{ github.event.after }}
         run: |
-          if test "${{ github.event_name }}" = "pull_request_target"
+          if test "$GITHUB_EVENT_NAME" = "pull_request_target"
           then
-            base=${{ github.event.pull_request.base.sha }}
-            head=${{ github.event.pull_request.head.sha }}
+            base="$PR_BASE"
+            head="$PR_HEAD"
           else
-            base=${{ github.event.before }}
-            head=${{ github.event.after }}
+            base="$PUSH_BASE"
+            head="$PUSH_HEAD"
           fi
-          echo base=$base >>$GITHUB_OUTPUT
-          echo head=$head >>$GITHUB_OUTPUT
+          for oid in "$base" "$head"
+          do
+            case "$oid" in
+            ''|*[!0123456789abcdefABCDEF]*)
+              printf '%s\n' 'Expected full Git object IDs for base and head' >&2
+              exit 1
+              ;;
+            esac
+            if test "${#oid}" -ne 40 && test "${#oid}" -ne 64
+            then
+              printf '%s\n' 'Expected full Git object IDs for base and head' >&2
+              exit 1
+            fi
+          done
+          printf 'base=%s\nhead=%s\n' "$base" "$head" >>"$GITHUB_OUTPUT"
       - name: Run partial clone
+        env:
+          BASE: ${{ steps.setup-tips.outputs.base }}
+          HEAD_OID: ${{ steps.setup-tips.outputs.head }}
         run: |
           git -c init.defaultBranch=master init --bare .
           git remote add \
             --mirror=fetch \
             origin \
-            https://github.com/${{ github.repository }}
+            "$GITHUB_SERVER_URL/$GITHUB_REPOSITORY"
           # Fetch tips that may be unreachable from github.ref:
           # - For a forced push, "$base" may be unreachable.
           # - For a "pull_request_target" event, "$head" may be unreachable.
-          args=
-          for commit in \
-            ${{ steps.setup-tips.outputs.base }} \
-            ${{ steps.setup-tips.outputs.head }}
+          set --
+          for commit in "$BASE" "$HEAD_OID"
           do
-            case $commit in
-            *[^0]*)
-              args="$args $commit"
-              ;;
-            *)
-              # Should not fetch ZERO-OID.
+            case "$commit" in
+            *[!0]*)
+              set -- "$@" "$commit"
               ;;
             esac
           done
@@ -59,9 +79,7 @@ jobs:
             --no-tags \
             --no-write-fetch-head \
             --filter=blob:none \
-            origin \
-            ${{ github.ref }} \
-            $args
+            -- origin "$GITHUB_REF" "$@"
       - uses: actions/setup-go@v6
         with:
           go-version: '>=1.16'
@@ -74,11 +92,14 @@ jobs:
           sudo apt-get install -q -y gettext
       - name: Run git-po-helper
         id: check-commits
+        env:
+          BASE: ${{ steps.setup-tips.outputs.base }}
+          HEAD_OID: ${{ steps.setup-tips.outputs.head }}
         run: |
           exit_code=0
           git-po-helper check-commits \
-            --github-action-event="${{ github.event_name }}" -- \
-            ${{ steps.setup-tips.outputs.base }}..${{ steps.setup-tips.outputs.head }} \
+            --github-action-event="$GITHUB_EVENT_NAME" -- \
+            "$BASE..$HEAD_OID" \
             >git-po-helper.out 2>&1 || exit_code=$?
           cat git-po-helper.out
           if test "$GITHUB_EVENT_NAME" = pull_request_target
@@ -96,10 +117,9 @@ jobs:
               details=
             fi
 
-            head='${{ steps.setup-tips.outputs.head }}'
             {
               printf '**%s**\n\n' "$result"
-              printf 'Commit \140%.12s\140 · ' "$head"
+              printf 'Commit \140%.12s\140 · ' "$HEAD_OID"
               printf '[Workflow #%s · Attempt %s](%s/%s/actions/runs/%s/attempts/%s)\n' \
                 "$GITHUB_RUN_NUMBER" "$GITHUB_RUN_ATTEMPT" "$GITHUB_SERVER_URL" \
                 "$GITHUB_REPOSITORY" "$GITHUB_RUN_ID" "$GITHUB_RUN_ATTEMPT"
-- 
2.98.0.rc1.341.g74b56ebf34

