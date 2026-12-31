Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738826;
	b=KGtJoWoDPAKfxQ7GfuHz4nkWg03FndN2UZw0sGGT8KoR4xHTWApRWoKkFsWyVQUI0BiA
	 J+LvgZQacUUC87pNek89vo4agSWvy9eJpg/yDI88dIaZbVAFfJ9oKBUBJHPsIBc5KeZ4D
	 lA99IKuWoHFFAdYOpOCjIhNHxrxcwlvbiT2NvhBHUCa/DsETg909UQUsXgJWk4LkriFU6
	 MPtHteWM7Yohaeh1GDnbFEuqDNlNPv4Xiqi1HB3xxKxoRnkWNxtlau5OTjgixAqFGR7bt
	 plQasXuEcBZB6jWfHGiy/KHIPFGArhc43Afm+jH02QsBQQI30lsOziuVDRMEONE8juQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TfzSVgsm5oVF4W8ytyuXMJJm1+obDa/YG64Gxd2ZQWM=;
	b=GwztIYF0Tw+OjWrgBvhFaMuSW8sX92xWRwpoCyYCMpHYGrZVA5+XWsAEr54p22gv0dTQ
	 Kq2aK/6qB87c4fxD6DpK2NJduF8qRQDPkLGsze9i2O5DUIll6BTj38QAGsuN6diRcpVc/
	 tLvVp7tph5cbhrkS9hDBlQzrddPbfQisHJzfDwDjBV0TvIyLSmLGSnb5qRjejpkngM1hs
	 +VO5jKZ49EcIJ6sRxJbsqJAskzq0xbyA3mOIhe1MPUe9Tb++kxfP1VgERDMsJs565757u
	 4lkrHiHYJqZmUE2XwxeVRuqpmCakaJ4R8mzg6Am72Wa0G8GRf9TmyfrCgJ6RGVCGYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qezLwfld;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9941606A687
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 17:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9941606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qezLwfld
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so5381835e9.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 09:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738824; x=1799343624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TfzSVgsm5oVF4W8ytyuXMJJm1+obDa/YG64Gxd2ZQWM=;
        b=qezLwfld2W6UMZXgQeQUYT2Ae0ImErgb0Ant2cmTMN9jo0YvxVSXWp45pf+pSOG8dQ
         LABmWrL8JHCDeYGNCtsIgvt2Zp71kOI4YMutgXbPkX/q/VvmMS2+GpEN4De1kZlHgRsK
         18VxUMhBkZPXCE1a+tL9ih0sTcN9M5W9w/GKbz7Pcj1ytQJz2XZR1mhHWP16OplnLUAC
         ceC9PrDemW44YO/1VyZIBerh6PKXPgjfHLegzuY3/jzrpgXkLuiqCtCJoNSVzH3eFaRE
         hL3MOuKKnLS9gRFPFb4O66HYDCe2YCh8y+ZkbPo5Yo8ukRr6MWBN/d4gQR0eeEKNe49J
         i9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738824; x=1799343624;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfzSVgsm5oVF4W8ytyuXMJJm1+obDa/YG64Gxd2ZQWM=;
        b=f4OVvN3g3DlbozYWCdImsGHJsqgPGmBfM5/+XErekKUlXnb1IEUsexG4LNVcwebN2D
         +v5jEP8Zi7mdiqGuLglPRc0SvZNq7ntx4KxyfI1bmPC69gpEFl1PV3Z7vPE6Gvk6Hd3g
         x1Is65TKfN0sgWxmkC7ulB9pehU1IJViRb2bUSMNMknfNT9z5jXh1BTzOl0IeK45F97F
         yYxWpMEUXMFsZXwJhNZRSu3OCWboxRpPD1KoyinZiNXI1GzXM4qEob1A/z7pd1AqvZbv
         22dW9itZIbXVhtXEf8wqWpQCdAmL1F1wCVtU/vJ58FOss46EtNVUoNIWYNJdEzdyfcgz
         +mXg==
X-Gm-Message-State: AB4q+uHdj/pvlhyD5TC1wsYyQwsIC9PV+pZbnR+ZItLGI9zrYNdl96hx
	umJfmKroDCPt2Bsx5N11jTotaPxq0nvyHdHGyJVSbNEKZZDO9b/mAKsRg3ok2XkY6Bk=
X-Gm-Gg: AZFdTZfLn4zDoiDMFCTu8BrqSW/vs5cJJbze1kvNuBLiYTh/0a6owdMXenKMowJ1T1Y
	prMLQ5UvgNPFcodx47JTa55b4TCCkvSzSeS3PkW3jqLLbbTEV7gjnWoqmDftlKYgdiMCKrBjlAL
	ukXlA3yhFE/vqKnZTwxSDnAR3T7jPZCJjMtoXNTVWN8F0Erqe/TYbhvC87QJ69XiajBYdHQvytY
	T+oA+7dJKvzYVhA+YgSpQVFYQWe/+/DY/hQdwz1IvrzylYhryFHrMGh8tNa22oG6VANr0L6xaiI
	hkVF9nch+J8hum22yE0Mk3RoMU7o/WNIFe1SjDVjWQwyGq3iBku0iZA/pY35Kr39HCmb5WhvcsI
	r1CKHzzOhtEq/pieDVQ5tktFukjFf8HE58e3iKimpsW7+AdtW7+2y5DecYUEKilDvhoKD0FrsXv
	xMnF/0wk4FUsxHI7l1CCgYz7Q+xc1RU0xQ/ign4PqBLkDyz5J8rVywpzMyca+Q7GHhNY4D55qGS
	WQxmpk34Qd1L1HPh3M1l5iK5+EXKzAVcuz1VXIEiR7QEDrNcEIhpwC42PCTGRijSWQ5G+AwCMtt
	3ln8MqJbGTR+ewRG5aKlR7hC5uwObnfw8yfxwkDxhbQIhxEuSrnkHvXluF9FZRQK2Fyl5xJ3t7D
	7/8YzOpdWz5886qaRJbUO3KYdGehts4nKWzRiOroQdQE=
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr478437925e9.22.1798738824063;
        Thu, 31 Dec 2026 09:40:24 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm1031269865e9.13.2026.12.31.09.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:40:23 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Tyler Cipriani <tyler@tylercipriani.com>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"D. Ben Knoble" <ben.knoble@gmail.com>
Subject: Re: [PATCH v7 2/3] push: fix --force-if-includes non-branch advice
Date: Thu, 31 Dec 2026 17:40:03 +0000
Message-ID: <20261231174003.1423122-2-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <20261018203255.2343005-3-tyler@tylercipriani.com>
References: <20261018203255.2343005-1-tyler@tylercipriani.com> <20261018203255.2343005-3-tyler@tylercipriani.com>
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

> When a --force-if-includes push is rejected due to lacking a reflog to
> consult, the advice is misleading:
>
>      ! [rejected] HEAD -> main (remote ref updated since checkout)
>     error: failed to push some refs to '<remote>'
>     hint: Updates were rejected because the tip of the remote-tracking
>     hint: branch has been updated since the last checkout. If you want
>     hint: to integrate the remote changes, use 'git pull' before
>     hint: pushing again. See the 'Note about fast-forwards' in 'git
>     hint: push --help' for details.
>
> But a `git pull` will not fix this rejection.

This can still happen for a branch that has no reflog, for example with
core.logAllRefUpdates=false. The push is then rejected with that same
message and advice, and pulling and trying again doesn't help.

Checking refs_reflog_exists() for the resolved branch and setting
"unverifiable" if there isn't one fixes that for me. The advice would
need to be a bit more general then:

> +	N_("Updates were rejected because what you are pushing is not a branch,\n"
> +	   "so there is no reflog to check against the tip of the remote-tracking\n"
> +	   "branch. If you want to push anyway, specify the expected value with\n"
> +	   "'--force-with-lease=<ref>:<expect>' or use '--no-force-if-includes'\n"
> +	   "to skip this check.");

Maybe start with "Updates were rejected because there is no local branch
reflog to check against the tip of the remote-tracking branch."?

> +		 * "unreachable" implies the local reflog does not reach the remote
> +		 * tip. "unverifiable" implies no local branch reflog to check; i.e.,
> +		 * detached HEAD.

Nit: This should be "e.g." rather than "i.e.", because a detached HEAD
is just one example. Tags and object IDs are "unverifiable" as well.

The description of --force-if-includes in git-push.adoc could do with an
update as well. It should say that the reflog of the branch being pushed
is checked, and that forced pushes of non-branches and of branches
without a reflog are rejected.

Regards,
Andy
