Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854759;
	b=WpgLyQf75wUPBfTaT3osiSi2KHPEQwQtCFfFlXpOLA1xOk+QNwiiwIPmG/JknVmWxuSN
	 G/59IanqeWQaiQ+jMAto2XfKf/GaZfjnSD2mV2Ez0l612HTTvQvP+il938kMbbF06eOBH
	 ZYdHeJcv9GJMhwaRX+FSJ5WQyfvvbElDqSHfP0vloSZUsfFgMtegxinUC3hvMIXFDMJQb
	 Jq2pAAZ38RPauBA6mzNH3YlQiO/tg1YePzf1l+d5nBmxfiFxnqf+ggbT8PO0XJX5Xd8dB
	 mn4BAmZqcp41Z9eVp3MhmJrHciwNho15zLiXYzmHCZHaWA+Y/9DDkMi3TsyeVU/Qqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cqdZGSjpE/vpnyLbNvT667U0JO2Ea29xBTzEbEsVdOk=;
	b=iiXAVkRu6AEdlEF26P3MYVE+SOTcQtkMNvvOw4zUAEa6/HwCVft/ecs2H2wBJ7hLYHQI
	 AcHe0vASh1MGRf9/FbTO6V+dpCL7ivf/obI3Nup2bcMiOLSAZOQMnDrsMI4ODyMWgvvLo
	 0t8OrEL8ioKKcY4FzTFb5mkEM4n7z6QztzdpZYQVDxi3cusHFY9qwvVtxbSx5rOkL8txA
	 TOqnsPF2O6CGjSVW+OKR30vGbPusCBzwp1pKSnTYvEnEyNLDgJwHxCDO7LzR71vTMNPJK
	 JVs55GUfXKXucAfy2yJDbqrBWYBgWzM8ZWi+32C7btfFc69q85OUbLf53qUFlPbGibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nckbnpEc;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A973606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A973606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nckbnpEc
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4742495a12.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854757; x=1798459557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cqdZGSjpE/vpnyLbNvT667U0JO2Ea29xBTzEbEsVdOk=;
        b=nckbnpEckKG6ywRFYJSPfs2hqw1/1mp3S14tg6mIidOicNOQGe8HX3vhNs7rHNV72r
         FBXvXhsxrTUyiGYBdXWe0juXBbESB6rozPt0ltiezBgfHzSxepF29RUyD0vC32X0PDHS
         NcWNrgZNlp8PT88sj7KwBO6Aac2jo+Ox8ufyiFWtKYgIKxgTsVDtrvRqStSkwEyEMbH0
         EWViAFnHgHsoXxPGAs1ARGthujDtjpjcpgw0gu+mPRvDuMB7ZHx5u7/mlvf4Ftf3/TUc
         q+K6fM2ucUIH0VCrF5+DwVGpEQBT1AWdiA9LyZh/4eeHm+KpgyCIKbuwu/O2OY0/3Bm5
         5eug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854757; x=1798459557;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cqdZGSjpE/vpnyLbNvT667U0JO2Ea29xBTzEbEsVdOk=;
        b=hW30gvIRd79QKsmkBYOHmnRuyMjfRnNI2eQdE8yl25GXIRtjg6m8XbbYtXjox6G5zY
         XqfCe16Bkj48O9VphAKclu7PSCvy2adOZ1/o46tsufo1ubCBeqjH/dag5jo/fZhiohmg
         ff7pIc9w6cnT/0cVUgc9z7fNWI1Bk/m+6jONeYuMrE4m4k9mDnRdsQsaXPs9clp6pHeN
         KzkejjAmrYcSqHVrcnQda3UvojMRE8AAG6KsC4xYbqnRjYphsLz6Hae6m635YlR3IAiJ
         LYLTqhrv1g+9S+kWK/zrU2Gl9CL8B4zo4LRppl2Wo14y4qUqM4DXCxwgqguqgli3vhGJ
         G1sg==
X-Forwarded-Encrypted: i=1; AL+hErGlTeOlzeNJxu9MJXVJ1jB/IfuLEuab6xhqf0bP8g0E/LFLX1vga9ctxBJg/n6zksPWKZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZrvwpw+xJILBz7m7xTGah5IT5idwJqDCWsn9H2wj1z9budpsa
	8ESTom2SGvNAaQrEuUg/dQtSY3bvSk+nxYubeRGwK/7B//fySsonTyWE
X-Gm-Gg: AZFdTZfmg7PoQ7DKIfTyXJ6p4ip52YTlYZaQkwk/xYDZ6m+FGduw2rvGudiQXhzvper
	0h9+o1qmHswQwEUq722cOJwv0H7Zzkzt0Vu97WTeliSNty0SUCZEabSw5xyOU7fTMguEKMn3SMZ
	MLAUt0GcReEgll6qd7LXdqULTnmbst7ATrXU4FXy4j5V+/sVsGwtnv7fEJm6Weo/mCywuT/x6Ne
	81xv0nx4tOKaPzhGKe8eoh5COE6Ib+cpF/cAOkKOGABpQfFln9dj5gNOftRO04xw9HuuMI55w7V
	pn1mbXnc3vI3WKN1klTm5D02BXH7bLWN2cNVxomqpzPS5+M66CrMFzWizllZbMWbhK0522idiAG
	M3wcQEE5RzC2rLM0s2UAJqUTmdE51LWjpFujDhMivqycVv3rB4R2RvVMH7uzDvlVkYEjBE9P6SS
	HvQ2yKHf5hhv7BGY5awLmTGULZUSYWg4XnVU/9GIlPXmBwYXPEKter9ottwjMn/jf8scGKlapDS
	qYnvhqcPIoT0dRzAPdbHm005yrECxQM1345d9I327DnG2Bm3Vg5ZFd3d7LiF7YyrfRJydxmbpFH
	K9yT36Nz3p7k2H50EIQ+inKrUJvCQwSvtFtKfGmYEJBahOkoRGvOcBs+AlpDOYDFmo3vvtqDRFv
	lu2XFW0DGRmzT/2LB6Wqxsva+e9oRww==
X-Received: by 2002:a05:6402:c9e2:b0:6ce:6a8c:ff68 with SMTP id 4fb4d7f45d1cf-6ce6a8cfff7mr3316748a12.30.1797854756791;
        Mon, 21 Dec 2026 04:05:56 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cef93c5de6sm1438868a12.29.2026.12.21.04.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:05:56 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 4/6] push: name the branch to pull from when it is not the upstream
Date: Mon, 21 Dec 2026 13:05:54 +0100
Message-ID: <20261221120554.24020-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqfqvrtobg.fsf@gitster.g>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <b44f4cdeaff64a5099adfc9dd325033e8c38f7b4.1791270504.git.gitgitgadget@gmail.com> <xmqqfqvrtobg.fsf@gitster.g>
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

> This omits the "See the 'Note about fast-forwards' in 'git push --help'
> for details." sentence from message_advice_pull_before_push.  Intended?

No, I can add it to the new hints.

> In struct ref, ref->name is the remote destination ref name, while
> ref->peer_ref->name is the local source ref being pushed.  Because
> transport_print_push_status() only compares head against ref->name, a
> rejected push of a different local branch onto the same-named remote
> branch (e.g., while checked out on branch 'that', running "git push
> origin this:that") still sets REJECT_NON_FF_HEAD here.

Good point. Today that push is told that the tip of the current branch
is behind, which is wrong as well. We can set REJECT_NON_FF_HEAD only
when the current branch is what was pushed. "git push origin this:that"
then gets the hint for other branches, "a pushed branch tip is behind
its remote counterpart", and none of the new ones.


Harald
