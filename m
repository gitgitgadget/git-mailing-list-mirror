Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018798;
	b=cRqxgZj4e96Nj5O6KwqEFBjQmwmyVNZaVy6u8ZkFWIJ30ly6XcjMmTG0kt6gn6Ah7fs2
	 +qtA/r187CgkXFKto3ynUqIwci0ECD7V6lZkZ9anW97r4aJFIzkAwa9pKD95SDoe9wkCx
	 lb81cs8vNzg6pqpmz/2XvjKMJr0CpQoSnC3F5HU6eq15TN508NTModLFN54AamPIVk1Tk
	 tmPl+1hcKb8CMF4MEv9lmkOIYVNlaqg6t5OWdWsts2rYlxuUMq76fLZBrE8OqjU0q1nDU
	 mtHUTKJsJzNLul8VN7HF1NRPPrRRpJz3h/4JjM6FcejwBJaRWi8FMqAB2vDcj6NE4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018798;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=u2WUFUPk5PzWuIO9mYJbKPHMIAebNC9yRojj3G7v+g4=;
	b=mfkO2A7BWTDpCFbbspW+Nv3ChPfi3yt97zOK69GQK4hTRioFUC2ueMWvQlIiEhkpCT9h
	 SYdjXR62rrIiw9BnlDITI3f3vqIG5nduofCHpE2gKNqg+kP8dbwmxq/H9h9lOSIcTZpi4
	 GcqQyO3aGr8w1ILNSPOLMRh9kd7rKu1+pfkmBAzg+4ZKeAglCbKbOuAAFabH3G6FPsa/x
	 lFAI0H2zw18VMGX33fl8WoK83LCG0vIxSwDxA/Ryd6QZgxd0JLQ38+h4K7edMNqhK66Bw
	 N+yXEOqURBpKKSwBYLvqctlsWRhqylmBNRlaNCs4o/2736bUUc/fEtho5lbH+SAXNag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=J9FBHPm7;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD0D606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD0D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=J9FBHPm7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796018796; bh=WqCvUi4TXQnFbgey6ZkTXTIUIcAbNRz8ZHWNVxbx6uA=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=J9FBHPm7I1cLcO6GrWmSp4boWUzkV2IW8JiX1yvnuCLnGrrLnPzu++h2q8XaE0+Rw
	 m6gfn9Z6QoGrUQxBNyWs9sy4iOd8irkKfNBmHRklQOpaPpkmVkVuWt2oY0ndhRy8Us
	 oEX8NKVISxQQ8TkfFlDzx1l2OVfz0s/pgmpgHlxo=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id F400563C81;
	Mon, 30 Nov 2026 06:06:35 +0000 (UTC)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 01:06:10 -0500
Message-Id: <DN8BIOM8AOTQ.1GA0RVPYOPYVZ@lfurio.us>
Subject: Re: What's cooking in git.git (Nov 2026, #11)
Cc: "Colin Hinton" <colinlewishinton@gmail.com>
To: "Junio C Hamano" <gitster@pobox.com>, <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <xmqqfqwjcly1.fsf@gitster.g>
In-Reply-To: <xmqqfqwjcly1.fsf@gitster.g>

On Sun Nov 29, 2026 at 5:27 PM EST, Junio C Hamano wrote:
>
> * ch/remote-defer-follow-remote-head-validation (2026-10-24) 2 commits
>  . SQUASH??? factor out parsing of follow-remote-head-raw into a helper
>  . remote.c: defer remote.<name>.followRemoteHEAD validation
>
>  The configuration validation for 'remote.<name>.followRemoteHEAD' has
>  been deferred from parse time to execution time, preventing commands
>  that do not use the setting (like 'git push' or 'git remote -v') from
>  emitting spurious warnings about unrecognized values.
>
>  Expecting a reroll for too long, stalled.
>  cf. <CAHeTm9NOqLA=3DBfTU9ABDFt8+jOzaRDPRrMNP8thzAQN2NVZAew@mail.gmail.co=
m>
>  cf. <DMCYNNPMFVMA.S74D9Y3OQ9QE@lfurio.us>
>  cf. <DMHZCS9LOW3N.ZJ3947HUCXZ8@lfurio.us>
>  cf. <DMJFKJCI5DLL.12R7AMFO4DK2Y@lfurio.us>
>  cf. <DMO0XC1PL4MP.1J5830XZ4GCS5@lfurio.us>
>  cf. <DN6PMVT20638.3D2CG0PJ6RIXX@lfurio.us>
>  cf. <xmqq1p8ylywh.fsf@gitster.g>
>  cf. <xmqq33tnz0hb.fsf@gitster.g>
>  cf. <xmqq33tw3wol.fsf@gitster.g>
>  cf. <xmqqecdezfr1.fsf@gitster.g>
>  cf. <xmqqjymqobc3.fsf@gitster.g>
>  cf. <xmqqmrrxdhox.fsf@gitster.g>
>  source: <20261023185007.21642-1-colinlewishinton@gmail.com>

Junio,

I could take this over and submit a v3 to the thread if you would like?
