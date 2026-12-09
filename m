Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838455;
	b=rsPRE7KpKWBA1+Hm+bUAWHo9K+PkTUFAwGlMonHC5fHV7dfIC+8RzK+DYDD5kimfFI2x
	 Iyrns5MQqibWVKVAIqLAyyxWlK5/3I3CgK4DTkxaH9U6TKCOWcVDdtNOfeM/XjD6/vBKD
	 3Fb4f6i0GDwogNk4GXGAgeTKw4C0PwfLR6+v4Ucv0rnIXWSl5vnD2hSZwU9oOO5s6iTNG
	 SSao7uQGhtu2BdXSNHbuiCC5P44y5kSJ1SBH+v1pqdneuVkJp3dLqxdDiG9+qecrx6eny
	 ndw4lk33cKyIgy42kZkIsRgHJyBt+YQWq4ZF1TsBUI2qO4RyYKzJgo/vYLJ31eFU0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zuJG7jLf+m9RiIeaoBmnk4tPBTx0VAy2IvEZJRgt0H4=;
	b=vY3lHU+bHlsWSIgQzFclyGcSBd9bN+xj0ttAWzXhpMgyAhJU2ftKufVM3l2U1c30JxtI
	 jC64l4mvzG2A5KGaeSA7dyNf4sznJu7UKPug8Ny8wAQ0EeSo9/PjYOR236ClbcElAsczK
	 ktPxt12QghFrjAxpTk5zXxgpYRhYs5536XUvznVJM56r8x84xlJQSCvO7WSaiZBqOe7Eu
	 T4pz9LE0AFchyC2+5z9gtHT4eq39sae28/xaxXJ5hA0J84QUBFj+z8QzR5fW2p53EWTCL
	 diJm3aDcwHs3GbydTgvofFLZoDB6lTzjKvhY3jXCVBgs5uv9xbGLbbvjhAYtDI0EgAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaspermayone.com;
	spf=pass smtp.mailfrom=singlefeather.com;
	dkim=pass header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=ckIC09ib;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA44606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaspermayone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=singlefeather.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=ckIC09ib
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9496317b730so111333685a.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jaspermayone.com; s=google; t=1796838454; x=1797443254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zuJG7jLf+m9RiIeaoBmnk4tPBTx0VAy2IvEZJRgt0H4=;
        b=ckIC09ibgU7JoQfpdnHZLjXYqQQYaYcyf8aqg4v5NqWAOYPZMZTaTvsGLqU+LNwmKO
         JfigspTJVrYanAvU21jA1Q7nTns4dvb19ePGbt8W1piNJjnoj3ZnDp9qyMGlNk1xNHeq
         4rDKQgmrYSRf0DPdjRJAHnTj03G3dcJoPQCahZarVBv+1FW8Uzpkru9cNXqDXJ9yczBt
         OWWm3wvuysr0y7LOVBfPXuPI/oAiGiBOZvzlZn3bpWOCmebFDjv9QnlivbQYB95FGd01
         k+Ga1Vnwo1N2I5MC2+S8Rgfo2hGEpmtPE0p8KZEbbqO4JtD2QxGnjHw+FF2DnFIt8bQC
         iKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838454; x=1797443254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zuJG7jLf+m9RiIeaoBmnk4tPBTx0VAy2IvEZJRgt0H4=;
        b=o32S9dj75B4M/PYsn38QdNig+Z3OoPFWw+Hw8g6xuFf/NvJNdbYnu/LPlZIK9KH856
         pq6C0iMcTvmp0n+g+klHQO2inbQoYeuPISkJfdqTBl2qQ489cOx8LHRuQ1BV56To1cTZ
         0XQ4drwUWfEKR3CWIzju445lVMXTpNFyioZmBLBugtsgIHucpcj7GnEl85QnE7SFusc7
         4FXbGUdzb4ZGD88HLKpl6pkMi1zlH+CkwjaFp11zrCzmyOQ4m3yCyv+9Jmn1mByXOlG5
         aupoHz4m35kPzW+C4WTYQueC4h5ww0GLPUE87sxUoDsrORlhaCXY7bbswDjFF2bUL1HH
         Nkcg==
X-Gm-Message-State: APuU4Z9X/zjbZO+uEnn9hoVG9iYe3ImHAGNcNwnivVooQEibQXYJ/UVu
	P1hQPiPt1fsd/UiaYQFrRC27O2Fd/Ld0Xcr2KnU4V1qV220FT8u/nr7sH3RnU6yQjsIyKTURfmI
	U0h7fWIgO3yBLqZXds5aWPUQXRm+YITU95SzCO2I44DeN9iSA2B7gIjC81rPadvfAYii3mwc1AN
	8qPrJW8GC3APhOM1ZZ/70lqAPejk95XPg=
X-Gm-Gg: AZFdTZf1WSelLO8QdK/7+Iazt8QgSAH4YvDiOUbq23MGR7tpisE5TdG/kIgW+ZpYy83
	vfVSGRr6k0Smc2t4DZ9h9ueTzwmf2A1M8NhP136qbxDN9Sl++CziJOcHtCrEsEPHtUZAZkERkes
	DAmXQ1DsoXjDef/PNb106HzoT215EClPuxJ+dGc7E+vy5oGwQtZFQdBbGLz7mlWPbSCBfUxTOwq
	QTaAQ5TVB8wnhE6A+S+ED7quTyoYEs5oxLM2IKNozsLXy3AgXn2lQAx5/Adb6tG0767DeWgvbCd
	e6SSjKc1Y6cVaCgBlFljTx9hh3doXoEpOzI/13XzVlFiqQuH9rhGFvsSVYSz7xG63CsRLKvDdUe
	QWLyTz6Bn51EwB7qI+DX37RJWuDPpTRlfvpWuiXMDa58i8QxVoo8NTYgK5Es0xZYeoljqHVMrdJ
	BsUUc4wHEaWe+IloOzvqGfo1HQZZ/ge3+15UQyT/LPp+3I4m8c9JdachygP7+nfC4LA0SpjTeLT
	DPtD68GonABEo5prxKsOopVTTZbGtjvxsIn9i8VGfhOVo8cvtlL7glOQTlZPA4oAZpOpnJZxYO/
	0LcqyTZos+rlaORDwAmxLIPtWF7gCzXQoQOL9cHZ3ylufNN8H70GIUvNIg/SNQ0VvholP3kjWl0
	olFued9AOcCRjB19NwII1qooc6MgJGR4xQU9l7/UeaR7KvBIZ25s+Kpq6DSXAEpOVELmUyplBC0
	49UOZNRQknxM4QK3tYyTqtwBNSiE+E1jGqxvQaXT4Chlj1+qcNs0vC5LXntTcLjFWmwYu84kKLg
	T1+4NlALTpbX0CxhqyYJDyE8g+jbMJOU+Tub/G+bdt89OKw1cRNbUVVOpduhhO8cgtP
X-Received: by 2002:a05:620a:7003:b0:949:7759:7fb4 with SMTP id af79cd13be357-94ac2d4cc88mr632360485a.39.1796838454141;
        Wed, 09 Dec 2026 09:47:34 -0800 (PST)
Received: from remus.wildebeest-stargazer.ts.net ([69.43.65.112])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4426df4sm231464485a.18.2026.12.09.09.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:47:33 -0800 (PST)
From: Jasper Mayone <me@jaspermayone.com>
To: gitgitgadget@gmail.com
Cc: git@vger.kernel.org,
	kristofferhaugsbakk@fastmail.com,
	ben.knoble@gmail.com,
	phillip.wood123@gmail.com,
	taahol@utu.fi,
	haraldnordgren@gmail.com,
	Jasper Mayone <me@jaspermayone.com>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the worktrees of merged branches
Date: Wed,  9 Dec 2026 12:47:29 -0500
Message-ID: <20261209174729.56732-1-me@jaspermayone.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837335.git.gitgitgadget@gmail.com>
References: <pull.2425.v12.git.git.1796837335.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837335.git.gitgitgadget@gmail.com>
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

On Wed, Dec 09, 2026 at 05:29:03PM +0000, Harald Nordgren via GitGitGadget wrote:
> Someone who keeps one worktree per topic ends up with a directory for
> every topic that has landed, each with its own checkout and build
> output taking up disk space.

That is me, so thanks for this one. I built v12 and tried it on my own
repos. The build has no warnings, and t3200, t2403 and t3203 pass.

> With --dry-run the worktrees are listed without asking whether
> "git worktree remove" would refuse them.

In my biggest repo (19 worktrees), --dry-run --remove-worktrees
--delete-integrated origin lists 6 worktrees and 7 branches, and the
list is right. Two of the 6 worktrees have untracked files, though, so
a real run would keep them and their branches. You say so in the
commit message, so it is not a bug, but it did surprise me when I
compared the two. If the dry run could ask the same question that
"git worktree remove" asks, the list would match the real run. I'm
fine with it as it is if that is hard.

Thanks for 7/8 too. The "Skipping" line is exactly what I was missing.

Tested-by: Jasper Mayone <me@jaspermayone.com>
