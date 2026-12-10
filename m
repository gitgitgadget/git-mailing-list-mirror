Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908401;
	b=T0N0dnCfbGb+N7EFM+NYIH4oXtS36ua8uPjGY5Pii0GfjtBeKEn672mYwaIufgKEau1b
	 6CX+y2MO0UAGPDW3+wRlkh18uaeAF4nEVsmvUpL406hX8Bt46de9Agx/dhu9LrJneTIkb
	 eB0AC5GVfnhss0qR/YeIbBHOICU3Wp/q5iUs2pxbp8wRU7dzDtPhZ1VIkcpeNwOrKOrUe
	 VDyutIp6/b8zrVyrHNp5DoCbNF5L9EB9JlDYdViOzTLbVQ4E1aZTT3yQEY6VxVEDAhKTE
	 uaKHFX3AxU8q2ypwstGuAEtbRtpl0LFzr1jOJoWsT/2ztIRaySoL1+9nutlo7elSSeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j4jvZhp9pTjKqNK2PyHN3lno2iCxprxxr2A4Xgg1gdc=;
	b=ylbLEN5oxcDS6o9GX1kFZNVCmwiCMgpIlvCHcw0Yue7q/cuiUNFW/s3S8NPiXmmc1gLH
	 WD2z0eL25MH3kmUL9mD1un/RZnsWN2eXwXuoKHsUvQVUAe5Hc+595s9xVNC+2q3AccZoG
	 ONmIE0goiiHKP/vWX3TUr+UawEus0fTuHJBY0MX3ZgH33F2TVDCZ1GIKZtKGRaZYEnoJm
	 wX222wCzWE6budI44Ja1aJbr+zoWgtn5i92EonYrsZpumCB6lzxyT6kvyYAdu3HYEQjFL
	 ulm7LBPCKHBwegc+hkME/hBZW5/UiQ2yXDgn7o27MOZH9p9ZLSG/eEUNZdqrTKPPLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7xSo+Yf;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CD5606A32E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CD5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7xSo+Yf
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so3529518eec.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908400; x=1797513200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4jvZhp9pTjKqNK2PyHN3lno2iCxprxxr2A4Xgg1gdc=;
        b=S7xSo+Yf+ioZnln0K1W1Hgh/5wV0pGlXnD0dGaM3dsLnKZ/YBzYttkJmRK607RBOGs
         Ati/eg30oUpvmZg5B410bFdfRxxn5JrrYzTmhpKAoRIpQFs9ev/8fhgdQnyeYzOEkJYl
         btfXE2Fo1n/MKrzaP86gClOpv5I605fZTPl5LPjPSbWRgeCkA+7fJtjBbIRVMdU4jWgo
         Lg5xn5rDT9kRA6y5WiTSxMY0Npt8nGJFrwkN2AZ99jlvpwxgBA9gYPdzG6Ctt1Z4Apmq
         4DQwZZdfC8CwiGgNWyCrdVhmEUD1G6LKnMHUn5y+bdoaFpMWT7+v8yQmweDaTDuN7/qm
         LCeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908400; x=1797513200;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j4jvZhp9pTjKqNK2PyHN3lno2iCxprxxr2A4Xgg1gdc=;
        b=IdowDWM18bvWCcUoaJos65lONgaV45SVR3HgfjQJMtsVS2xx0cyGBSOPPNUWt7jYEg
         TMH6nJIxygxBFM95tvv+i++OeixtzZHrY2iAYQxgjs/A4UjH/ywX2VCNOEjiaUzXlbXf
         BxCLpUoK+dwKzY8yDOlcdb8VgV+grRTgZ4/q+1uMw66udyQGxo4UWEdif5/+mudxyWE1
         bq5v+/Ac0oxUYDBAM3gSdNSysPP/0BD6uUCMLg9cqYzLupQ8P754Mg7SmUqTMVkALEfG
         j5o3/6xtAsT+1Ol/qCKcht+KT9XqwlrXWZWchS5DGzJmVXVhW+zi5jt+GF1WK9Iohu2K
         9AMw==
X-Forwarded-Encrypted: i=1; AL+hErFVjEIoe64vwsyn2zEHrYRRTJ+1iF8wEY2a6gIrT1c7876p7cQ5ZwPnmpHJGXVydb7ACcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EOBE/Vj2Nh7LdorVzzaxfZu6HljwUk38pf4ZYqLDfyvd71J5f
	FvOEtXsorMvt9CAmfGCnIhnJRZTSUNxypyfEAUuICAFaJ7+V9WsS29Z9
X-Gm-Gg: AZFdTZe5UbY1GkrMtgm/5+hSJD2JdyAmNiPy2rGMbJYCHoFr9MmtYkjUWwQW8CJX/9+
	cj5Qi7t2wvrqGsre6d7As8hwwdh7jGqW+7lY1ltZ4B3q88g6l6QGQv2eF0/k3C7QBBoPTE2Zxjy
	rMuaW7YN+mIK87W+WVtqzcxjxb1cbowY3elgRVlTyDuAHUYx0b0sorXPiIFeAdoNgwlhDUkCk8x
	cz2c6GBXgWVrUl9iZM1EJM6Bk1cpPIuSyUDi/Qbjj+VITXaYsqoXY4mWOQ8YXXFsNqvbSGjCkwg
	iOIl0rffTFrvY4pHk5nePUxS48mZvtMnwWViJJ/wIx3zxp3PcAhUltcNO+R0E4Q3ao58DMgQ7ji
	lvFWzyA6f8LRtWtteVAXUkl4OruqngkvT/otGc7diyqvMOTGNiJNPacPqh6GPwBxtgPNKgc9iDy
	iELdapPh67eoXYgTD75HZkyGkXE94nQs3Ml8mrz3aGpZwYs2OBumqlO73V2erdeDKzDBpOjZEpc
	DrMOsi/uUZBZZ4OVyUay9AK0a8rl97ocC6wUDR59Et8kNm268dU8fw6Bj8QxnfX5ES+HUA/MBMp
	KpOdfuSAxRNHJeYS/0owCHNFoIm+0LtvYsL2IbJ7Sz18SglRHn7ct4tt8Uhp8J+hRsEsa4tVmXc
	hS3Rd9C4mA9yFsdE02QS7B+rrKBtfKaAUvg8RLK0l7Yw67hxlqXoSbgvj8commUsX3F61KRy9Js
	agXBU0BcAZxBzm
X-Received: by 2002:a05:7301:1525:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-389bc3c45d3mr5935001eec.38.1796908400250;
        Thu, 10 Dec 2026 05:13:20 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:19 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Subject: [PATCH 1/8] ci: report passing l10n checks in PR comments
Date: Thu, 10 Dec 2026 21:13:03 +0800
Message-ID: <b2dda0c15af52bda5b55c1e35601210893afa7fe.1796908142.git.worldhello.net@gmail.com>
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

From: Yi-Jyun Pan <pan93412@gmail.com>

When `git-po-helper` passes without warnings, the workflow currently
skips posting a PR comment. This leaves any previous errors or warnings
visible even after the latest commit passes, as seen in #970.

With this change, the first run creates a status comment and subsequent
runs update that same comment. A clean pass shows the checked commit SHA
and a link to the workflow run. Runs with errors or warnings continue to
show their report in the same comment.

Signed-off-by: Yi-Jyun Pan <pan93412@gmail.com>
---
 .github/workflows/l10n.yml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index 114a12a9e5..afba1b66b3 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -109,3 +109,14 @@ jobs:
             ${{ env.COMMENT_BODY }}
 
             ```
+      - name: Mark existing PR report as passed
+        uses: mshick/add-pr-comment@v3
+        if: >-
+          github.event_name == 'pull_request_target' &&
+          steps.check-commits.outcome == 'success' &&
+          env.COMMENT_BODY == ''
+        with:
+          repo-token: ${{ secrets.GITHUB_TOKEN }}
+          message: >-
+            ✅ git-po-helper checks passed for `${{ steps.setup-tips.outputs.head }}`.
+            [View run](${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}).
-- 
2.98.0.rc1.341.g74b56ebf34

