Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798199871;
	b=vdw4aGPOHTAcVDtUBsNQCf8xNRh4xp1NoAza2N5xJv81ezIhQKfgeXQfgegB/dFNWyA5
	 LskT38Q5kmrypOuT2U09BLGKh6vYTvpKRmvwmIGKpOdkkFlpp6koPmfy5IR99x9wtl8aV
	 eJ4XvjqVbALhRVDzXuvfKIoY8u8kHsr2fXhiCtWfnOknWzxo5rOz22e1n4pwRsSflcFzM
	 NLldxtHq0mWODB5eLzLDW8YPBLS7EfFv2ROKFxNPV+ZqYABwBvoctrCgef4Y3pR/pcBYw
	 yjc9SVhKcIM6FxSiZTni7Nr5VKuxrbHeFsrrw6SJ91bIBQ0LFnr6piaFkGFApeUfIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5ZenQvmURY670CxUOrRYXEZMrpyzIcMfM/T9/4l/rxg=;
	b=L06Wnq/Ajfd7/KrcEecmlDBM/q94+9u/mpwv9fj1jBNNoj4lTnTjKfXabNInfO+UwauJ
	 yrT+gEQdo95EoQuPVwd8et6kA1S07PK9fuhzt8F+lWSSxggF+FziHtEb3LpCUk9eWEmnF
	 JvdTPmx8A1vYe4aodAmZJfwyZqdsYRo+PniQKirZR01xinG2BYhTfC128o6vmQYgW59+z
	 SniZe3fjuGm74sPbXrU6kV0KA4K0Or5Al3VBJtwvKumvFEpQXxzppNFmC4SEgr0K2VZeT
	 Te02ITRa7d9I/74nmVRAbWG5aaZEgpIsQ4zNDKMWJYtZjJLO/mIgEl/nRM9PG3pH4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qr4feLDC;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEF9606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 11:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qr4feLDC
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566cf8359cso556454666b.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 03:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798199869; x=1798804669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZenQvmURY670CxUOrRYXEZMrpyzIcMfM/T9/4l/rxg=;
        b=qr4feLDCNSefuW2/JVHl1nhYlVNewcKBsmTlwu+1rBh2exQLSpXQTqtzyASl+rBTHa
         GB8T5eIjytyDf5GhW/Y5DHCEXkvVYDy5zNWqczzwDp2xwk698LYhsDEdpCu9JY1YbJFz
         yFKWRlcJ6Gis2pC50wBV16xkg6VBFwRCPyDYTCxONhvRwnUCNbxog/KQINQ3kQObFBWZ
         Ht/K0JfPiggk7THqKe1kHcQrcfDh/xv9rDaRvWtIjrrxxSLJVZ3JOK1lMO87JlNx38G8
         YVZHM2FYLwe+BXcuC8F+UadvJtrr4v/yNmdv4igswd2HkEHnEc8YQ/Tujl4tS7b7k6na
         7Xvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798199869; x=1798804669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZenQvmURY670CxUOrRYXEZMrpyzIcMfM/T9/4l/rxg=;
        b=S9IUl5IssJ17B7jo9F26IKAAdFjy3ILoOKKKhgKEybWX8/j0J46SXI9Yld3nnsaGyj
         /ZZk7VSym2pymt79tCl14PKCV3d3rDMdF+TjX7zqsdjrr/h1/i01lwf9ogVR+z1GPRXj
         TwCOqyZqsjJicuSfqjAyFnaZ1hujRwkKfD7jzMhbHpoXYfe39f9siCBBPQvBjI4Xp3Un
         3Mpuq/plWSSDdyOW4kVhDongRbSuklsM8PoEEPK/ThOva1zztQJcbsr8lgyR5qlVuJkO
         1SxM12T3+iiNGJAwdNo4pERHRyeG3SBCKEHLyBgT8Z2LeffJYT2wUZrQL1ow3X7Gb42u
         jsxA==
X-Gm-Message-State: AB4q+uFdUBpfL5SEyUKNFwTZWasjeTFvOokI/+rE+m7UDzARHkRJvCLz
	+bNvHSwS8t54Txqt8vhVq8nVsrmK1ITzmj49kJmm+2Eru1ucknMK84X8
X-Gm-Gg: AZFdTZc6t+zQ67tB1cHytAE9ApPgbTRWRYuMzXEmEbG2fJLcdBlQsVsMgp1Q1AD9iVB
	VNqEmwh1IknujeZxQryNsvE37NYqLXoavDkaK2cZiS53OslC55AroJuPcm7gdtSDG0frx0HQEIs
	mzEdPcQS+OnrYHuX4jj0e31FmNkz+NhEN2n/PNmgLzzQcmKuftZ+jtoMJBQrpTw45pVPrZ1vNFL
	KvG1D8N/rxDiRSX7XbweYe5zg+lHczqsHHrdMU2IB/x/xvDDxACGXAo1JP/SDVNpoupMAfvckaV
	cq64RX2KEErLRluo8C5XnMXgfge2fdJ7ZoI71akxX+ygWlIgPlcL8bG934Ly1V0JLn/5cZYZo8f
	CeYjoNrPnafiaZDdMEFXCX2DdlsLawtAoTzJlZW/xhFcUT1+0Mh52YAl1u4w2H/mRF43WIf6kf0
	7bl3Vgdw6/3xarYwfMnwOMYNmuNlxBXAvXNWmcZAyyVGoiJMqHpYS0DNIJeEIoJCRH6XVyKm/GB
	PaAH2dcesDWBoAZkNILiixeQBXtbmBV6Gtxfl6LrSY1znX48BShvkxnkRRie/3oHrKUrGmsf3v7
	nrBzaDqOYemO3ngh4TXOXqVN6Ti7WOHIghHi38JYYm9bX8BmsAMm2kDeWAR+l7ZVetB4WBqv/T6
	OXNcguDVtoFW+c5cvoy1mzSs=
X-Received: by 2002:a17:907:c28:b0:c56:b3da:c0d1 with SMTP id a640c23a62f3a-c59ea7f8808mr758984966b.19.1798199868923;
        Fri, 25 Dec 2026 03:57:48 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm3544065a12.12.2026.12.25.03.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 03:57:48 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Jasper Mayone <me@jaspermayone.com>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the worktrees of merged branches
Date: Fri, 25 Dec 2026 12:57:46 +0100
Message-ID: <20261225115746.38516-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <20261223160241.87169-1-me@jaspermayone.com>
References: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com> <xmqqa4lzdn8k.fsf@gitster.g> <20261221142443.73517-1-haraldnordgren@gmail.com> <20261223160241.87169-1-me@jaspermayone.com>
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

Jasper Mayone <me@jaspermayone.com> writes:

> One thing from my own repos that might matter here. In my biggest one,
> 64 of 66 branches have no upstream configured, and --delete-merged
> skips a branch without one, so neither option finds anything there.
> Would <upstream> only match branches whose configured upstream fits
> the pattern, like it does for "git branch" now? If so, it might be
> worth saying in the docs, since worktree branches are often made
> without tracking.

Yes, it is the same rule as for "git branch": only a branch whose
configured upstream matches the pattern is picked, and one without an
upstream is left alone. I can say that in the "git worktree" docs too.

For a branch without an upstream,
"git worktree remove --delete-branch <path>" still works. It falls back
to HEAD, as "git branch -d" does. And once the branch has an upstream,
for example from "git branch --set-upstream-to", the pattern options
pick it up.
