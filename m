Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921396;
	b=dHaDNcjPwJv4it86qBG0w4oHrjVQBck+HvjMnu1ZelLv7mBebyYBqGq0Z1rFwvrGS+T4
	 QrTCdZLkeoxuQJTZXzVFJNdm7CnLIgFZoKIMpFnfx2Ed9zIkX2dgQm63yzkvH1/G3fUKn
	 FFkkPDi26ufaAQjUYIcTUCil6103Qm0kdCm+8FP5VLxLAu34W6BzwKl51QfjDofGy/uRm
	 NuGgWzGaqmkXGTsgkauYEGPoiUT9GS74vegboH65s0mf+QmMJJ/XUtwRXNrfhiiz86C2H
	 ht38ZsPGQbHDezQRg70tnOT1NaJxXgi+oYzrym997F7er3NXe458e7cPLhniHigyH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Su6jBpP1FICZNqM6j+VJq/R9xmCv79E2PrJCSz8TbJ0=;
	b=JB2agrvMcZR9hBcVG72dygYhq/dXjZihgDi3BVP7BkQAZzPSNOz4wSCzQePvWX8GffUi
	 WWU9/IsvpGe86+NjIKIR2Db+XeoaRz0DsU1M8oF1fWo4SIcOxwRmbd/ZkZTrsz9tloQle
	 DJDbebUTEuxE4oZ7HSFmNJO30qWiTyRMTuzwNuBd7JnM4hywiNuyX8b8VXcfh7cG2meDn
	 /I80JAjfzhfM8y3RJfZNTi+b5nfIXrq4DI53Js3D8k5Ktjm9JwJofLFF2841c7U2Ql/6p
	 egm37BnkOPlaAGv9RZ7teOc+DoZKPO+eR0AxG6lMy7izrxrdWCq/0GJAju8IuP+DKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qgm4/mZL";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553D3606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553D3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgm4/mZL
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b324c772so223387a12.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921396; x=1798526196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Su6jBpP1FICZNqM6j+VJq/R9xmCv79E2PrJCSz8TbJ0=;
        b=qgm4/mZLe/OMy4hLupHdJbhuEd5LJrxelci62bLzjwKV1p2ahmyAMXPKscjYiU5DcP
         7qZ/i/TzYaIZjyhz0hz8TdOR8k+2oUQ8Jk30PWVhn/LfG25p/znSys3lV+EndBSfEeaa
         QNzYaJJB7lCmVNKiKf1Dr2Y2nvUxjL4UTpMFPMa81Y8fM9IlNuyCyZcm8abBNO3TTwY+
         Nqoh7nS7EGVW9fgjjMoqYK08Q5Z7rDo75jQNlyS8q5SiELHq7IdBZAG9jUWp8BbSVFft
         s7s6yS+eDPcuK/ChZsUbtfvgMIr/IY2KRYnjrS2NsiYLRwtAzyweWDMewNsx/AVYR1xj
         3oyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921396; x=1798526196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Su6jBpP1FICZNqM6j+VJq/R9xmCv79E2PrJCSz8TbJ0=;
        b=t6tLq4otoSWL/Cq4m1Mqsc6ItysdJhDI7h4AB1olal0FMNT9CeKLVhgzZRDPj5y4+r
         6CG+VRMXULg1bLT1BSfRwDe+nyzb7yewM4U+Wrv9KCEmTlHMcN8NP/iXpWfik0RwZUl8
         kfPOluz+Lt0Q1i7SqS+M+f6XKB87GgHGN4DIC4JOHzXHh84whECEe0Y3HqksBY+bjvQd
         1rf73YJPZdueLJbg+DFm3eI3X+584bqZkMdYYoV2MMYCTCZrwn5eSOjTB9kEsGLRXk0g
         lqMbGQwnRzGp7bReopVqHkcv2DrT5E1Hqhiiy9oSPIqn+fbZMamLvZcL2wbDFwteZ6c9
         mR/Q==
X-Gm-Message-State: AB4q+uG1CbIOh0W5ERgpXDqOYfWKb7VIz/f1u4gp9TyEHBFtMGGxZy+W
	t7GD0cTiAAvxYB8CqqtbJJX6XNm4jS/l5HYR7nYHVOoJTcF1YIFnfChDueoMKg5I
X-Gm-Gg: AZFdTZdfviVcVDcPvQSndEwgA4/R4OLOkn34wZXaISbV0EhVvqi2haSVIEAG/YdmIFB
	pXi36KToB7ILsgeoj5LDPES6vyMQH1zT5eqQQz6ogyO8qacGE0tOATSvoqROwvTUfSbjqh8Dm1I
	+OSBcOuCfm43c61iWyqRNh/CZ+suTSgUi4xfNnWcwoPEoOveCOi/GBOyeDZzvaII/hRBzzZ+DZd
	5AbL9DjXlRUp4TOOtqaCktJ6em2ju2AU3v99dNQi6c7FiB2ANamj3wSeddyehAFmAqaRg18L6Zw
	IjaUMjxP8PL718b9W5w3rEdWdtKA8LRPOJ548Auk4+R8sxIT76Ap9DhtY+WcluGwaBocPa8fhnm
	dmaNIVACPoXDXUjDpi1/svtuW4TdPJwy1+C8Xncrf6hFBEXVrA7h0p0JmwaTisg9Jm5Kg8sCJsq
	B+URqz1QeCCNPkLEw3iSzRsMa9Tm86OM+id4OBJL5lFD5wl3DI+9oQOO47f/4Ha4P9ZfCk890bj
	4UVWDrtErmAokgcW5dh1MeQvXu6gDYDwCQleP3QZFoBNW070sHnMp6WP6BL1ZJzhBnZ1/vlYR7n
	yMk/m5wprkAbx8lL5xwWu57hDxKB1vk6WLFGUAha6a4vHUud/UmSW059LQPZy5qNSmVng4XaLec
	iBxpNMuWxkB7mS3ttVA==
X-Received: by 2002:a05:6a20:e212:b0:42e:1cc0:4533 with SMTP id adf61e73a8af0-430dd12bf28mr1123197637.24.1797921395665;
        Mon, 21 Dec 2026 22:36:35 -0800 (PST)
Received: from buddy ([2409:40d2:10b8:4e75:6781:54cf:bdc9:c0d5])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm7815781a12.21.2026.12.21.22.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:36:35 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	avarab@gmail.com,
	claus.schneider@eficode.com,
	Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Subject: [PATCH v2 2/2] t/lib-submodule-update.sh: use test_path_is_missing instead of ! test -e
Date: Tue, 22 Dec 2026 12:04:29 +0530
Message-ID: <20261222063429.74690-3-divyanshuchandra9027@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
References: <xmqqwlp25fj3.fsf@gitster.g>
 <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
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

The two standalone "! test -e sub1" assertions fail silently when the
removed submodule path still exists. Replace them with
"test_path_is_missing sub1" so that failures report the unexpected path
via "ls -ld".

Suggested-by: Junio C Hamano <gitster@pobox.com>

Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
---
 t/lib-submodule-update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/t/lib-submodule-update.sh b/t/lib-submodule-update.sh
index 81ed8790c1..4046fc605b 100644
--- a/t/lib-submodule-update.sh
+++ b/t/lib-submodule-update.sh
@@ -741,7 +741,7 @@ test_submodule_recursing_with_args_common () {
 			git branch -t remove_sub1 origin/remove_sub1 &&
 			$command remove_sub1 &&
 			test_superproject_content origin/remove_sub1 &&
-			! test -e sub1 &&
+			test_path_is_missing sub1 &&
 			test_must_fail git config -f .git/modules/sub1/config core.worktree
 		)
 	'
@@ -756,7 +756,7 @@ test_submodule_recursing_with_args_common () {
 			rm -rf .git/modules &&
 			$command remove_sub1 &&
 			test_superproject_content origin/remove_sub1 &&
-			! test -e sub1 &&
+			test_path_is_missing sub1 &&
 			test_git_directory_exists sub1
 		)
 	'
-- 
2.53.0

