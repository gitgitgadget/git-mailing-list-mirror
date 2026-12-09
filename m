Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836898;
	b=nJXIgrjHz8vLTf/F5kiB552eGjhT1++ou8cNowdFwKJBC9XihDmaaoC/4SifE59aWA+J
	 NvE4lKxBL8rxbos+h4IueOh+bAhgMt0MLm9xMSPxPnQORPEVmhWnlA3yoMWFB8/hZQJzh
	 Fi6TKYjM+Bv2I7Y0gygiLo+mQayQsTfEFFErvQ7wKrxnOzhhw2sLwWwDANrv8rAh8uUc4
	 uFLtCI+cSbFP3uIfA6LZNw+TfFE8n90+SqYGhEp2kG3YT1iM9KLetbh1YL45O5kFd9Y+3
	 ZQllTxzixU2wQ/DilIzLRuvPzcHCC4kR+h3jS+nhiCrCKdh8P0uCJmavKDjP5A8QkOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836898;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-JNJ;
	bh=C14frXI/UrPA7ozCpqnyW9RxUDV4zbmpibSA9qXbgVU=;
	b=q7Nqo8nLQaTcYor+0MvJbcR3py1oF+k/8kGt4CuFj+1RY41OGwiSQF801oq0oIk0vsI6
	 XIcBPLIZdmXeQwECTyPNZ2T7tmnLuwiH8n3QCct/35HlCvxI0F6QnHef1QFrRz9wS2djj
	 f8ULL92RxJxQr9ZT9GwqUliNoOBFH5vniN9huFdjifhDmsdWyAr7yXUAhlWAUD1j5kPwq
	 /wYmw1WGT7hZ5GBitmx+T+a2UtFCM+J+wM2jm18c8DO2yd/hKf8DCiKJ1cYi9yp1D8ZZy
	 Q7BlQEaWs4k0l8+cKIe2HQ/6/GoS1oQofQm75W8CMxdVPa8PAzdiOK7b3nEqdch4sfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=me.com;
	spf=pass smtp.mailfrom=me.com;
	dkim=pass header.d=me.com header.i=@me.com header.a=rsa-sha256 header.s=1a1hai header.b=kawg2dPO;
	arc=none smtp.remote-ip=57.103.86.93
Received: from outbound.qs.icloud.com (qs-2003i-snip4-11.eps.apple.com [57.103.86.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BD4606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=me.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=me.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=me.com header.i=@me.com header.a=rsa-sha256 header.s=1a1hai header.b=kawg2dPO
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-10-percent-1 (Postfix) with ESMTPS id 8EFF630024AD
	for <git@vger.kernel.org>; Wed, 09 Dec 2026 17:21:35 +0000 (UTC)
X-ICL-RepId: 01a25bd3-2b15-7b80-9b29-60010a60c279
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai; t=1796836897; x=1828372897; bh=C14frXI/UrPA7ozCpqnyW9RxUDV4zbmpibSA9qXbgVU=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=kawg2dPO43xRR2m0zabLoTUbtjs0H20aM975sPqZHEAzv993E/yIELIBmatgk3AetXDH3J+jFeWsuBvLnD5Oh4YGyn6Xf9t8l5GVRhvMnXSQ4PzL2cfnot+hWh6SOJytGC3YAgcCnmWsQCicPZCwOoe+jTOBn466YJI8M5GaCkPC+d/RQCFxmZ0PX/JrH02LYs5Xfi4IDs84NU6il/N1osUeE7BVvgQ0xMSJPJcW3ACKsTW4D+CBKu/6UO7j5C6kyXDS/yrAsW2JtNwSaD1Em0US+kBZT7I4+/nNQ5J+gltV3uhz+7GYO/qjOTRodwOI2J1GzRJU60zWk7pVpsqGWQ==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-10-percent-1 (Postfix) with ESMTPSA id 68DA73000DD8
	for <git@vger.kernel.org>; Wed, 09 Dec 2026 17:21:34 +0000 (UTC)
From: Ivan Tung <ivantung@me.com>
To: git@vger.kernel.org
Subject: [BUG] update-ref --batch-updates segfaults when HEAD's branch is locked
Date: Thu, 10 Dec 2026 01:21:30 +0800
Message-ID: <1796836890.29104.gitbug@me.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 38A9dTCIjBCOIbxxx_r1NFtAMTpIMuBD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfXyKOpwAzTA8Pl
 m/l8AHS2VKOVsmLoXSTEDCTGFUCgGbXCrwJ65xj9xMfVTOtUamvU55839UJVlaJPmtxWb9RlrA6
 fUY8jG/ZP8BBl9AvHHl8du07ZLmcLMVgstlmW/yuhQaJKjwexXQehcu+qriZswkRC+ug165qMsC
 c5yXn88ToicNyjeVOJj8XsTe3ETnUN9yhHPWPwZR+LAwamc0vrBVW2zT8REPbfPH7gQiv5/XBhP
 fO/eDEjVY2wFYtemPDZG6M9n0BPvq1uhFeD3vv8P8jYWl+Jucfi/tsuWrgEotbAk2WioF0LiO3/
 NR3vAF6RVEir9wcnNp/1ke0DMt3IHcp0ES64zkCOvfPaL9rhtahpLKYBkNYcz4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX8pARJ+eFLFXD
 /GH87r0Wuftpnmgy1r1FY63XQFHpoZFDddUBr9IyjAJDMLaGtYsYTC6uhsc5HLR3z2FS4gb8Eee
 koBMI6BNXosxIz6pgZVoAiz34G3KdD4=
X-Proofpoint-GUID: 38A9dTCIjBCOIbxxx_r1NFtAMTpIMuBD
X-Authority-Info-Out: v=2.4 cv=Bs4IUoX5 c=1 sm=1 tr=0 ts=6b198e1f
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=HYxA5uPiPjsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=n4j2meYs4cM6Nswp5Wgl:22 a=pTDOwgR6uCMPxTHG3SAA:9
 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAABcdjZkr9+OnyNob37w1DCXPi0Y7UJeh9L9dH4zNV8+zYtDNCSlunNW/X5NfO+kF
 HqmKw73AXhTR3sN7LwmLTCVlZrCFW4uNulUbIcaQUDWXy+Bva05k0yjHCB1KQlRx1u5stP
 t6+JiTo6dJ/SxKvVZpfIUWjzDM7tqiIUwD61xEMe9BxWOTqyJymUIeK/gsJ8th3tWFXx9U
 ITTF1zs/1yRT8M3XiUDoDLxOcYy7Xjk+/Gl9v3KNmelCboa3S+WPdJlfh6uc30TGKfDGyW
 AXL7aPO9rwCZUqcqMcnqdkQtjzkfLDQPMZouHuJwQpxSqkyAU75e/RE9QJzsRHGNPrPpSi
 O3M/nwtWTa8XoVYhmNc0NBB4V7Ga9YfugnEJEMmH52jcDsivJUVCcIpZW80ZFOGE6fcK3/
 8MKqjtoAAux1oOHWiMfqhgRHzlwxgiWSyYrJKLuBONfPJAsZSW1RX40tn+1wNk86HmFigu
 MLqdz2yx607rWLt3BN8Pg8aRHST3zH31Lzitr+rRyxzgimCkzhHazqLiHYdh8SeryYscmC
 sFjymxxszrb181lA/qVNtnwBhdAyWB5G8VhZIrBNVM4E013MidLvVCD5j93spAeIAMYfWq
 uTPbJKv+5MLqWMRefOwoFty1Q6h1ybYKpOQPhMZ7U/ELt6fICdZNFxP9pfeyV8/+S8PiPs
 zR2n6udgitdklHzumsYFL+QB92+NY2MnV8Lxv3DUbz7M6wHcGNWzX2y44dPK5vGWDyS0XZ
 3FZK8H0OOWwEeaTTAJRcVc50GkZQlETknUxofI5YHk5Ffx/KRyG1OR1MhlnsnEhH+qQdWP
 E1HN716CJtwEq+N8vImWqMXWOklPtd6Vf7+nHgf3P45BX/VDnX6oIhMPd+ORiBczIuKJjo
 C/Sq6iOxgmoInatEM3Dj07rjvYqEV09ulB+XubCfJGbPZeRbJqfLIC5NAFSQ4D2K3lad9w
 +h+DQeIZ7btPNNA72/GQNP5D0bLQ6M0kOjqf75bFlvL70wkZtUUKTp5TD2PKS/S9yNe6fA
 1nTXiJra6di8rU2xeqDEVzNX21BJzTbF9weHWP7II+w36ogTUSfMyIKvQlgHvHTN2KDJZi
 lU0jNoMJ6aopkdOO+ir03lMzIwr03XHPPex9HgTzuSiVeLnHjKbcPT4+nrz30a0rqmxxiF
 qKeRwWdnh59MQi20bXhJI=

What did you do before the bug happened? (Steps to reproduce your issue)

  git init -q --bare --initial-branch=main repo.git
  cd repo.git
  C=$(git commit-tree $(git mktree </dev/null) -m init)
  git update-ref refs/heads/main "$C"
  git update-ref refs/heads/other "$C"
  : > refs/heads/main.lock          # main locked, HEAD.lock absent
  printf 'update refs/heads/main %s\nupdate refs/heads/other %s\n' "$C" "$C" \
    | git update-ref --stdin --batch-updates
  echo "exit=$?"
  find . -name '*.lock' | sort

What did you expect to happen? (Expected behavior)

  "rejected refs/heads/main ..." on stdout, refs/heads/other updated,
  exit 0, and no lock files other than the one created by hand.

What happened instead? (Actual behavior)

  Exit 139 (SIGSEGV). HEAD.lock and refs/heads/other.lock are left
  behind, in addition to refs/heads/main.lock.

What's different between what you expected and what actually happened?

  Without --batch-updates the same input fails cleanly with "cannot
  lock ref" (exit 128). With HEAD.lock also present, or with a locked
  ref that HEAD does not point to, both cases are rejected cleanly
  (exit 0). Only a locked branch that HEAD points to crashes.

Anything else you want to add:

  From reading the source (not debugged): in lock_ref_for_update(),
  the update for refs/heads/main fails to lock and is marked rejected
  by ref_transaction_maybe_set_rejected(), so its backend_data stays
  NULL. The log-only HEAD update split off from it (REF_LOG_VIA_SPLIT)
  is then processed, and with no old value it does

    oidcpy(&lock->old_oid, &parent_lock->old_oid);

  where parent_lock = update->parent_update->backend_data is NULL.
  Rejecting the split update whenever its parent was rejected (or
  checking parent_lock for NULL) looks like the fix.

  Reproduced on 2.56.0. The same code is unchanged in v2.56.1,
  v2.98.0-rc1 and master as of 2026-12-09 (refs/files-backend.c),
  so those are likely affected too, but only 2.56.0 was run.

[System Info]
git version:
git version 2.56.0
uname: Linux 7.3.4 x86_64

Thanks,
Ivan
