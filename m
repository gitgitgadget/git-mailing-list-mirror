Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255579;
	b=re3WujV+UMCTYvqGovC6O2LbF6TXbVClH1/e4DeIXEGfQSy6/N5qf9XoPVCHQ77+3ZOc
	 6KRNouxEy3hL63JzF8piUuzytpuiY+WwJf/9dInuRTOEP04LBKg0ukChgQqXmj8864/KM
	 cAjvYGlD5+F+GbrFxCcMFIDiivfioXsdV0G9fIwC7npoqKhi1tFcJR6sBBCz23jWycF0q
	 FrzLymxaa5Ks8ApFrW7Tz2fNJwwo3ZxGa3zsTOwGTiWEi7HDkZdwZ6xrckSGS1twE6G9x
	 mxSGOcPs4tT/qRmxkJYqpTakVxIYUrOIEvRjeoqJZ7VBlK3+waFyX6q3yyhujkGu9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255579;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=whlSs6RGvxbVb9tdcOKw7zThZDkIQp0S6J/S6uQSLPs=;
	b=m8WmJ0cFLxJiYogpNvL6EhEP+Xwt4dHauPdiWzbabWzfkruV4O+i8cueVa9NdAirS9B0
	 VNQzC55cRLDBAtZHup3fz4BdflHCpbO8zGtMepPELf9uv86ccGDUPHIznVi9tS3LcLhj7
	 aNbaDg+tW8EqvU0bENgHMDTd7mkpiLSRlC+XtfOBzGousn9/01sIgBhtCBDDTFHWR4vd+
	 RBitavTQeBNMtzmMB3oz3ASSdRVsUv4OL1axKd+ug4NW/mHGphVocRSjojBNu+5/jCN+0
	 qj+TlMyWcODW2LdsRPVmgo/2L/qDDdu+LEq/MiBzBZgDltK0Sv8GQluVHcVq0a7hAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.17
Received: from bsmtp3.bon.at (bsmtp3.bon.at [213.33.87.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCEB606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp3.bon.at (Postfix) with ESMTPSA id 4jp1WC3vXjzRnDb;
	Mon, 14 Dec 2026 14:39:35 +0100 (CET)
Message-ID: <07a16edc-eff1-4f6c-a966-08a17173140c@kdbg.org>
Date: Mon, 14 Dec 2026 14:39:35 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] run auto maintenance in git-gui
Content-Language: en-US
To: Wolfgang Faust <contrib-git@wolfgangfaust.com>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
 Birger Skogeng Pedersen <birger.sp@gmail.com>,
 Pratyush Yadav <me@yadavpratyush.com>, Marc Branchaud
 <marcnarc@xiplink.com>, Patrick Steinhardt <ps@pks.im>,
 Derrick Stolee <stolee@gmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
 <d56c2778-8bc1-4951-8a9f-4c42ed5bb0af@slotsi03m44>
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <d56c2778-8bc1-4951-8a9f-4c42ed5bb0af@slotsi03m44>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 11.12.26 um 22:50 schrieb Wolfgang Faust:
> Replace git-gui's "loose objects" prompt with automatic maintenance after
> each commit, as `git commit` does.
> 
> Patches 1-2 touch only git-gui/. Patch 3 updates Documentation/ and is
> only accurate once the git-gui changes are in git.git.

I've tentatively picked up patchs 1-2. We can reconsider patch 3 once
they are merged to git.git repository.

> 
> Changes since v1:
> 
>  - gui.GCWarning=false disables running maintenance after a commit.
>  - The maintenance.auto / gc.auto handling mirrors
>    prepare_auto_maintenance() in run-command.c, including the gc.auto
>    fallback added since the first revision of this patch (in 29364f1624
>    'run-command: honor "gc.auto" for auto-maintenance', 2026-05-13).
>    (Unlike run_auto_maintenance(), this always detaches instead of
>    honoring maintenance.autoDetach, since I can't think of a
>    circumstance where the GUI should block.)
>  - Patches to git-gui avoid touching the rest of the tree.
>  - Dropped translation file cleanup.
>  - Dropped "remove Compress Database feature", since it's kind of
>    irrelevant to the actual fix.
>  - Dropped the scalar patch. Scalar still sets gui.GCWarning=false,
>    which is redundant with gc.auto=0 after this series, but harmless.
> 
> Wolfgang Faust (3):
>   git-gui: run auto maintenance on commit
>   git-gui: remove hint_gc dialog
>   doc: document gui.GCWarning behavior change
> 
>  Documentation/config/gui.adoc | 11 ++++++++---
>  git-gui/git-gui.sh            |  3 ---
>  git-gui/lib/commit.tcl        | 31 +++++++++++++++++++++++++++++++
>  git-gui/lib/database.tcl      | 26 --------------------------
>  4 files changed, 39 insertions(+), 32 deletions(-)
> 

