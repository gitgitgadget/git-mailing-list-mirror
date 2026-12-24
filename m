Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085700;
	b=s6bJeCsqU8HW0WPs0u6/uHvT0/iFV2CfGq+XaU6sBfjbPjYWXaiqw/H2L4JbVCjr3M44
	 F6KF0UujIPMWri25G7s9B6LPMIMDA/spfWU2jYy9d+UDQeVxB55UHSIUKJVFlotF5oEaG
	 KQgcr8ojh1GUka+DOr/AXqcAth1dYogi5LSrtoSDz0c/iivcYxTy9tr/c59721qRdqKHh
	 jaKjhoqgkGIzXMxSiRrvSkDnyYPY5McNoMReIgn9mvnmaAvfajkRB6/XDPpMJ8xcDyfZO
	 XktddoWHPZsrp6Sd3qXu1Ft0JM69x9Fa2YEAdsPCcTxph/ueaVVrhRVhCsvDjSJegCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085700;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Date:Message-Id:
	 Subject:Cc:To:From:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To;
	bh=l8HqyEYmRchIDncs/4zZnYwaGiFQeWiFUIchAqChMeU=;
	b=1WTdLEoUlylk3Ig79RIddTq32TDg+mZVfMIvaMKgTX0A+szQgpELAXPUVLD2ztURiN8z
	 0evOSG8XPDOOhNhzcJSoK5oN++e9lGavJSL4InPv+FwRkqEx1+8zB5uSu0GlJt7+GPXua
	 ca/3Avbmi+gS24wYr4FFxwVlCINv2MMMugwV928qlFi3651jHIO//AYkHVJLgHrnjk4fB
	 r7JqPWEG0B2Eei0igt6+7jy36nRiWZa2V+anvsDg4NfhrU/PmdjQuqxy1fILrR2mmcqse
	 ShVQks791O+Cqkm+59D95UoVFCNXNj3Wku0kGlXVRVQUqQXZkZZS5Xa5/tlbRlD4RSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=aeJPRkcr;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3586606A31F
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 04:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=aeJPRkcr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1798085699; bh=rN1kXuCdDkI4ezo9n3U7B9J7iKfC7sWVexLokfJ04Dk=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=aeJPRkcrIxqpzBQ0mbzALoYV/8ukH+LhBilTkDWO6M95kHm0q0xwjWvNBDFSy+Gm0
	 ED9opfJrIRqYNKYnXUROu9lH66m5Y0dUagzfGvqCzxIdFNvO7wG4lQmVU5iH+sZSAq
	 w7HXpMWsTuOUdaWSnOs52AXkFiZZ3rp/m9vzjFlM=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id F33C06464E;
	Thu, 24 Dec 2026 04:14:58 +0000 (UTC)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 23:14:41 -0500
Message-Id: <DNSO6EHX94JF.2MAFDIN53MPJ4@lfurio.us>
Subject: Re: [PATCH v3 3/3] doc: remote: fix style for warn-if-not-<branch>
 value
Cc: <git@vger.kernel.org>, "Colin Hinton" <colinlewishinton@gmail.com>
To: "Junio C Hamano" <gitster@pobox.com>
From: "Matt Hunter" <m@lfurio.us>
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
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261018235508.848-1-colinlewishinton@gmail.com>
 <20261208022943.3357950-1-m@lfurio.us>
 <20261208022943.3357950-4-m@lfurio.us> <xmqqwlp0n4g2.fsf@gitster.g>
In-Reply-To: <xmqqwlp0n4g2.fsf@gitster.g>

On Tue Dec 22, 2026 at 8:58 PM EST, Junio C Hamano wrote:
> Matt Hunter <m@lfurio.us> writes:
>
>> Throughout the git-config documentation, parameterized portions of
>> strings are consistently shown within angle brackets.  Eg, the 'name'
>> portion of 'remotes/<name>/HEAD'.  A quick search for '$' shows it only
>> being used in shell examples to denote a shell variable name or the
>> beginning of a prompt.
>
> Not quite true for Documentation/config/ as a whole, where '$' also
> appears in environment variables like $GIT_DIR, regex examples, and
> command templates like $ARG.  That said, this is the only config value
> placeholder using "$branch" instead of "<branch>", so the cleanup makes
> sense.

I think I was conflating 'shell variable' and 'environment variable'
here.  Regardless, I'll touch up this explanation a little.

Thanks for the review!
