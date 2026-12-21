Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855144;
	b=xuHdQB+XL/8iW2mpzqa/yWCESvwL+RV5D1tLj9FAKX+KKwTjRquKhvTwH5tYnfWGDOYy
	 bFETu79oFf6RhgNj654ixyBk5UyjwUAVPA/AJco88C6pnCicyEIVjmFeEseqqZxoADUed
	 aVPKWkNy/GqfYAZUTfC/kTHuJoW0RU6Qb7PUgoCP8EEesW3DZOdV52cTKkO8GAhmnk6AA
	 ybjUEMbvlZYYvaCnPxUzBnMlhxfMoQrgOvvWwiLGDrejC7R+ZeYPbSjQPrrXQeeP2H/m5
	 P8arIMPgY/vAvJ7S1DCMNPxYloTszqJ7xChZX+fBBoGlM+HCIOxbLwE86kjco/0IU3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5bfjA2hMng1z7WPJq6bV2IJhCA7KCaejWudWiL4/Fug=;
	b=YRyZSum/sIrOG4Ly0kzf6g9GX2dhu9tchS8gRvcZsT86rTLbExuHTsLt+HLBdLlfzVeC
	 3TdUDuShYoASfcQSRBoO61YF1uCM0Ucu2Y/UGNoqivdTIKeBcPklvEWfVAC+0OXyjLwx6
	 mSPTtZFxGqdcZCDonP5nXr4DTKDpFtBfvTPPqGD4KSrGmk6LS3l8HLjcHo9zoT/yI9mBg
	 BSA0XuUycR/1UOTuOoUzGReXOIbUvZ7UofkIuCBD3BggiaXRtxyZp7hWO2TItfnW7vo0h
	 PFLSjj/xipY+BpRwtameVIRZlhKNYkPv+yFoyZ0WX7wsG/Xq1unHyaQQfHYMxcAdL0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/VjYbQJ";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E34F606A332
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E34F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/VjYbQJ
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso100043a12.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855142; x=1798459942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bfjA2hMng1z7WPJq6bV2IJhCA7KCaejWudWiL4/Fug=;
        b=q/VjYbQJVkqqAY62nyKwNB7MEVlIubdBPNroDs77mJK3m2ydJi3s3xmkkpDMxnJQtk
         JgpU1/zvTFymGoTdNSWfbcBRVR6BHOReHTM7UmdlRiIDCYsY0TRiJu7kY7HELdmNZSBl
         IWtgQujDq0ydc50SHFpO8ncPTFRLcGmOE5mqiDi7kB4VwtHEeu6DM3q/AX7+2sMItyu3
         lPCO5JMqFLDDR3ZCn/tzH7uVgaiiXD8rO7/Ga9Dlknxr4OAfbX8cHF/qFRMyIXgbEECl
         6yTmUyZKJ9ZftD3DkhcOkWAXEVSk03J6VuRNczkBUZBJXu6CvpRu43KgmmLOwP3potbM
         ubWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855142; x=1798459942;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bfjA2hMng1z7WPJq6bV2IJhCA7KCaejWudWiL4/Fug=;
        b=uxDeX3rZlRX22BN99Cja+tvgoojJkbRPobQX8l+y+Pv9ES38GgbO78jVn1K7st+tEF
         YwlGVEuRt6IPrGy2/p4HKhCZd5mwB08p0UDF3V4Ar6FjdpgA7e5z3y7/XCYdW7He/fLY
         Zu4DfiDvP9mBtReA/YWe+KwHFl6/LwXu6Ay1O3pxhF8PTg4NhpqDQsAfT77C6CSxF0fv
         BMsX2AbE4lLO+Fyt5VJ9Kq5WLsVQqoO9pJL3+vzkiGZ9cl3SILSptTNn8w0Q6xnHHoQL
         5fRjiRuu0Zd84eCaBIR7M1Lfs7OLhSN921EoJ05e52B/DT8wE8QPOB7rQuiU/HMIfwVg
         Fduw==
X-Forwarded-Encrypted: i=1; AL+hErFlemiCf6QwS0r2/ByYx483OqHdBnDl7/LZSVBBRxNPhvn0Y+ddHQPZwrFmu5/OgaxlWXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhZEmd+MgCy3zrGfSU2nPhBETG7Kgo297VnOaqkBGMcyjQ8vMI
	bfhCur6O5+stznTMfWmcYVCWfd2SNg89kGant7gT+4jmTfCriopAHkKc
X-Gm-Gg: AZFdTZdjG9H29OLFpYq7f5/jATPyliyhQavYaF1Vs1jz///NN1LE/xlNktPSLO3LGuH
	1UHi8v+/to8WaXifKz/651wdoFRsfbRYNuTPoHV53tzMZhI/LhIiNE++NMmuc03dctkbyYhn6Tp
	Hr/L0A+x4k5H2N1bmnXANCUaBm3VbOH8sHf1c1zgxbifv9b4QgI+y7b4kUnprTuafRpahrphOhh
	Nr3I+NKxjhg9+zE/VthCbcVXdqyXMhynp9r0pdc9cEgfHdGLb+raYdQlkbOg2diA3aaWGCtwFhe
	WrP6fYo62AF7mT3TSSoAq0DZSZKh8ypyDerEpc23lBxxKVlOqai6MSldZNNdcA81jhL3ScNbDKe
	D/rBXeuRWFwDEClmYYuscioyX48Wjh+pCgUhf5SzFeUucSDFcB2jI4B+8PPgDJBnAxQ8nYA6odm
	X9umq9RR1SW7izKxBlDpUgVmr2tFntidVOAL3BACyoY8wTaUQEgpO8wFXIsHjhrukQpiiLM8J8m
	QsezFddKOBtj2M7M/MRyhr2tjrgXzyw8eKSVn2Ov033AKSE4J/N9DSDu28HIGMf6ft2QJx6p6ro
	0J4yz6S8u4ShXqBUzgpMj68ijGaF0t8DgcvkNxpMkPRI6+7oKtD31ck/sbmgWMTi+8aGKFZcZLi
	OaYmq8MRntX1cN8BFCkc2ONsFJT0Abt4I1uuk0o5cDwRt4dSFfw==
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr558629766b.26.1797855142128;
        Mon, 21 Dec 2026 04:12:22 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm441164a12.32.2026.12.21.04.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:12:21 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 5/6] push: offer a force push after rewriting pushed commits
Date: Mon, 21 Dec 2026 13:12:20 +0100
Message-ID: <20261221121220.24160-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqy09js9ac.fsf@gitster.g>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <740bf17e1360f698402203654643e4ca585754a9.1791270504.git.gitgitgadget@gmail.com> <xmqqy09js9ac.fsf@gitster.g>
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

> Imagine that a user pushed branch 'feature21' earlier, then deleted its
> local remote-tracking ref with "git branch -dr origin/feature21", or
> never fetched it into refs/remotes/.  Then the user amends a commit on
> 'feature21', and runs "git push".  It will not fast-forward so it gets
> rejected and we will come to this function.  REJECT_NON_FF_HEAD_REWRITE
> means that "git push --force-with-lease origin feature21" will be
> advised.
> [...]
> Checking refs_read_ref() (or refs_ref_exists()) on 'tracking' before
> suggesting --force-with-lease would avoid pointing users to a command
> that will immediately fail.

Right, and it fails the same way when the ref exists but is stale. We
can offer the force push only when the remote-tracking ref is at the
tip the server reported, and keep the hint to pull otherwise.

> Doesn't the same gotcha around "git push 'this:that'" as [PATCH 4/7]
> exist around here?  ref->name has the name of the target branch of this
> push at the remote, and it may or may not match the name of our current
> branch.  When "git push 'this:that'" is failing, and we are on our local
> 'that' branch (which may have no relevance to their 'that'), the call to
> local_ref_used_to_be_at() asks about the reflog of our 'that', but that
> is not what we are pushing to begin with.  Wouldn't that base the
> decision to reject on a wrong ref?

Yes. Same as on 4/6, once REJECT_NON_FF_HEAD is only set for a push of
the current branch, the reflog read here is the one of the branch being
pushed.


Harald
