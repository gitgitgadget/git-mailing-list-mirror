Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387879;
	b=jEsdAWQEE8mrswCjLg96UNyO+v3dKCl7gYwmK/XzFOt1Am9N9bBhJ4J1NXikWyMleh5N
	 jeKWlgn+IGRR7EOefWagkRZc30UnkARPkAphLMkzgCJTvJvGR+RQt5VtLO5xqwRMUkirK
	 j42O/0yIitV6G7Aabk1RtEmji4HGkAfO169HSWf7Bkk8gGlIaeYbjUtMOVnBFu9FqGopV
	 WI96CTcXcDF/Tgk93OjbXTg71Emw3otQEUCU6Twf1wInnbQbbptzN8xDGaQN8OtZdrQOd
	 k62hcDesWytdqfTrkcKwxFiCVc9BYT9hU1qYvQrr/NSwhH9RgRT0RuErfuq4eE4KSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IKIEan7Ng2v9ZfMIC9C/0zMmmXSKy+JVBHczSwYauNM=;
	b=pHGI1VSweR0It05WFIop8ZwKF1rQ2fJt98+90j6Ta3TnJkRMYHoLGlKPeNPaBTxILYWI
	 fHnqeolPoz/ZuQWSzc0syuuKuoWhE0lz4YT3jTodBtThJPfk+44wPAiUo/5qhUUtxwxP4
	 d8Hz5I5YPerWZ74rpyy2Dd+GmiCyhhrXOuQpym3pLBPLa+F2UGjYTzU9hMl82j5fzu6Ky
	 ZqE3vMamRpGMlb42neMBCQLau4vtPCRaVOzi7QwQfPGFwWvbNtpCznH3ajOVdCU6XD627
	 2s2URPEI25em1c2B+cAks2zGYhScZz6nGmCO4yj6q3bt7uLqvETZzBOFmHKoK28HYsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg9mwEBK;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E3D606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg9mwEBK
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c59a1620ef2so763989566b.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 08:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798387877; x=1798992677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKIEan7Ng2v9ZfMIC9C/0zMmmXSKy+JVBHczSwYauNM=;
        b=bg9mwEBK4xR4oKANkn/LyAJocfvxtn2tRKphOXx3GuLOfnuCRogW5laOiCXVPQK0Ws
         x+Q7BkLepkW1Kmaho1cvL82lSFaRzbvtLsBs1kHTmJ/qIACMd/+Eb6MTFolIGmIuHtIP
         o8Kv0wsdKBeQeX6qF+jSqPDvd/MBfUh4M78aelGLzp6iFt6DVAg+/l6/s8+HRxG2u7L2
         DJVIOi2TIbtoNrvEfZ2WKtdJprmrn9KaQkvQXYU1lSSKC5gNbJJMesswif7vVsEzXGpA
         Rd+cYTL7Dt0tciOuBnDyAwl7/E0/MnfZBgXMuZ5xCITuiekISDZev4ako9KvvPzmXne5
         Dy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387877; x=1798992677;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKIEan7Ng2v9ZfMIC9C/0zMmmXSKy+JVBHczSwYauNM=;
        b=jmGhebvPXWlC1NjgZl7lNccDAcV8EOBqCoYkVe4CJwRln6b5UV3TuJo75vqJ4Cj/mg
         yJglhsulg89cvVkaLKMe7bAvKxEUKh+3crPUx4J1WkVxMy2B0Neuu+DI1R1eSg57Y5xJ
         1fiQB6o2DgJslaPN0qxjeoNFXJSHOCmNYoYOod+mQpwdfzhDBaw596kGbSgyrr+J1d5B
         tRlc7docO1ukDj7VA4WHTcPMkFohCsCFUitlWw2koap/jlSyewfSqDy+jjN2OIKSUllq
         hOwPWzlbJAnsvHV9lkk65fL1ol8JHOj62G8mXg5nuzZFqt+OJbddNSKvrCshWCq0iQHJ
         OCVg==
X-Forwarded-Encrypted: i=1; AL+hErHENFK99Y/4nqmRQnTIPaHt7dwnfW1A9vp15WkZ5xa61mD8cs7vwApodx5UUcQ5eq2GVUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGZcRjNoMwZ+tkKuUaUJzw0v6gdWl0yQEhuPhs6TXoMYFnjKkL
	Cm1DLbxWbOVqyJ8P0Itz6bhezbK8TcO2pbYMFKeZh4CBxTBFP7s4nDnNdHcTzQ==
X-Gm-Gg: AZFdTZfhXas3ieDuD6smBuOvYOGPRBGI5Hf+FpZT3UpA0U/Va2PhPuLAa3TNZrrRqKp
	Am6lZrewdrb2xr6pTYAJ3AjjJ+u7bKLLvyn0EcshFloFv7yX2xIjU3/h6AO1v1uAKtvjn6e9S+1
	teS4QLH3pNLxBbAKwTiDEkgPPK32jNeI+420W6WpBUP84PgxGrWrfUpsmeLFuBmXVihaXeoHkVt
	WEAB5/6Pat2iDKQ9htt+EghWPtsyZDAgNh4tNAgQ7UEsR7UjDKvLf3Mq402nZl+ZrKrCagQ148/
	c17BVeaI3jxwe5kdUr/45XVMHzHzxNMRAm1WYPK7gbRpUpW6IVl4R0kXRG+B9hcdOkyFyNo/ncn
	/SHFzIUjjmroLucpm8tfxnd6X4DmnLr1pZSAs+5mp2TxnemwEG2m3ruV21csW7KGr6oyCLgXs7Q
	seupPLlNZ1wD2gmJ2wXHuinKz+lG14qIezi5i6mT0dWIiBU3c3/Jx8giCUqdVFR79PpNZvufpvQ
	OpGIcmH1sd2yrs4zy6ekx2y3M/r2ZefDxdcmJPl8YwJTaV5gSysxK/vJ3XBR0/R0HkkS8Mn8tQ0
	aZ05l3YPVRpecbG77IbZHvtKpo5RURztXhH78SGcjiyw0uE8PeZZB7Agl1hbmM1090DWSvIYK88
	HXO+pXhyW+aMb4oL9YjQaGh4=
X-Received: by 2002:a17:907:a0c9:b0:c56:c2ac:cd22 with SMTP id a640c23a62f3a-c59ea7f915cmr1083415166b.26.1798387877440;
        Sun, 27 Dec 2026 08:11:17 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de26sm709954266b.77.2026.12.27.08.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:11:17 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Aniket Gupta <aniketgupta3001@gmail.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v2 2/7] status: say when the push branch was rebased cleanly
Date: Sun, 27 Dec 2026 17:11:15 +0100
Message-ID: <20261227161115.24235-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <fbb0ee4b-04a3-42b5-b9f0-1206c0b6f8be@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <71fe3b4b4c56fb1ccffd18a9380a40a7f846b339.1797980313.git.gitgitgadget@gmail.com> <fbb0ee4b-04a3-42b5-b9f0-1206c0b6f8be@gmail.com>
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

> This seems to be based on cherry-pick detection which means that we'll
> report that a branch has been cleanly rebased even if the commits have
> been reworded or re-ordered. I'm not sure what the practical benefit of
> this change is. When I run "git status", what I want to know is whether
> there are remote changes that I could incorporate into the local branch,
> or local changes that I could push. If there are changes that could be
> pushed then I want to know whether I should use "--force-with-lease" and
> if so, what parameters to use with that option. Knowing whether a branch
> was cleanly rebased or not does not change any of that.

The clean rebase is how status tells that the push branch has nothing
to incorporate, so that it can suggest the force push. But good point
about reworded commits. When somebody else rewords the pushed commits
and I rebase my old copies, status reports a clean rebase as well, and
the suggested force push throws the new messages away.

> We can see if there have been local and/or remote changes since the last
> push/pull by looking at the reflogs for the local branch and its push
> ref. We walk the reflogs until we find when they last pointed to the
> same commit at the same time. Lets call that commit "C".
>
> If C matches the push ref then there have been no remote changes and we
> can recommend "git push". If C is not an ancestor of the local branch
> then we should recommend pushing with
> "--force-with-lease=<remote-ref>:C" where <remote-ref> is the name of
> the ref that gets updated on the remote when we push (i.e. @{push}
> mapped by the inverse of the fetch refspec).

Yes, we can use the reflog for this. The hint for a rejected push later
in this series already looks for the remote tip in the reflog of the
branch, and status can do the same. With the remote-tracking branch
still at C, a plain --force-with-lease expects C already.

> If C matches the local branch then we can recommend pulling from the
> push remote.
>
> If C does matches neither the local, nor the push ref, then there are
> local and remote changes. If C is an ancestor of the local branch then
> we can recommend
> [...]
> <remote-ref>"?). If C is not an ancestor of the local branch then we can
> recommend the user runs something like
>
> 	git range-diff @{upstream}..@{push} @{upstream}..HEAD

Status suggests "git pull <remote> <branch>" in both of these cases
today, and that can stay. I would keep the rebase and range-diff
suggestions out of this series.


Harald
