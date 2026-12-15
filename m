Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.44.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378181;
	b=tQRA2beSVzpTehRgMYbdX2/eH7yBcRa+Xs9Cqc2wbBWHaIY+bAcsuR/rQq9BEKNGv39j
	 QlrunkGJwot8JCtgnkRo4947q5230dGdgVMm86tZLKd0xwbCdGmxQtGbZ6Jf4GLSMZxBF
	 J04JK68VPKSuG/ybvezBSVQzjTfS5mBsI8MUKIoGE586bxpGAXCbw1znUyH6iCo2sX7qc
	 o487Awrz1oXF7U2U/wGc8/wKqYt5vi7QyvvXtAzzNtwB/OR4zH1cnlf9CYzCP5KbGGfJR
	 pYUi5Ypj4ehBLKCEj6I5Kv++oJNEzpg8YCgcFxhTm4uQcYkbi1RakIOTa1HHCCAlRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378181;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ClD7qTxvMlYb6VqUTMZ3wDKygcpcjL7GbRuj35r9DzM=;
	b=2PkHj8fiir+KrvpP5YB6rdxanjNeTvbMUusWkjdJyvyQGK2PKbuWUnGdPJ+EHCD52WIq
	 df8Qlr8d8lxzVoN5ZM19YwwDtIGthzhzjphHQ5PUGlO4+Ay/Qwv3uc+I7cYNtuYkUgZlt
	 H/amnvOclYydcJG2CgCrstXPFgsjofISnQDHtr6C7PimGKnfzP6n/b1asC0axf5qL7K5y
	 iihWZqiVRI1AsUAvvJLAguGmVRrbyStfO+D/UWPAzhHxSDhahDSnSGGsai6B9m4/9R9CN
	 GU7lgXfKGfEJnAW/M4LHKzqx7VJyqFLwKZoWLpC38FWK3dITsLdJjr2dQO+7Z5VeH7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luehne.de;
	spf=pass smtp.mailfrom=luehne.de;
	dkim=pass header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=ACmtaxl8;
	arc=none smtp.remote-ip=188.68.44.187
Received: from mail.luehne.de (luehne.de [188.68.44.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1716D606A324
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 23:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1716D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=luehne.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luehne.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=ACmtaxl8
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=luehne.de;
	s=luehne.de; t=1797378179;
	bh=ClD7qTxvMlYb6VqUTMZ3wDKygcpcjL7GbRuj35r9DzM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ACmtaxl813cCL5h7Cso0bPsY9uRk9f+nk9DueDVZxI235MjAnWYzKXkHMIDFamaaw
	 AJdJ26yUSyV8cMrabHJd/6t3dVtcR+JEbLBmy7J9LxR7lRaufghsrtUKFYY5FnsFeZ
	 G08DAfBbLDjBvKFslF2Cg2wF5KqEhgGClGZRCbs0BSj38FUX71ClcJTcc03KsO6H8y
	 ox9q8A1mibyJsQ2p3QJMUHVQ0pEHNiybhEZUZzw39mmfcCwRfTM7OTbPnUHiLj4HDl
	 Y6D3tVnsJZh1Ctv8FVsxSiU9fb97iH6snZlBhlUqXC4P47VbFuZY5INfu5kVvxv31L
	 2Yy0eGX13Enyze0p9+NChzZhxG1Wyc76l3ziWhW4Qi/7SNZHXkjLJ6la5nI/HnjfdV
	 We+iqoBmr56V1AiArjFKGyHUz2kAoIzAlamgLi37pxcEjtrsq1GH3sS9TpPQiYqPSc
	 cZab4mjJ6Mn9Lhgli9XOeSdHwEJWZUCgRi2KLs1xX3DVGmt5XZ9geI5B/qd8lpHQOQ
	 1HtRnW7z+iH4wn//znecdYQKLORGbfdvET20CUTNLKsQuOcixRUTO+fn+eQeLwbuY9
	 DXikc+rrFzhJ+K4Wi+IKps9Q3s0WlJDdR/zjhpyyyJHnQCBB+U8/4NHo4E0YJwooGU
	 8sP9wZ2PpOm5Q8EESRZsQAjc=
Received: from [IPV6:2001:4090:a241:82d6:f79d:dbc3:778d:1e24] (unknown [IPv6:2001:4090:a241:82d6:f79d:dbc3:778d:1e24])
	by mail.luehne.de (Postfix) with ESMTPSA id 708DF1E02E2;
	Wed, 16 Dec 2026 00:42:59 +0100 (CET)
Message-ID: <ffcd02a4-35be-4161-be18-c578560988f5@luehne.de>
Date: Wed, 16 Dec 2026 00:42:58 +0100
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
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_3/3=5D_commit-graph=3A_don=E2=80=99t_write?=
 =?UTF-8?Q?_stale_parent_positions_when_merging_layers?=
Content-Language: en-US-large
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
 Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
 =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <e835db8482c7dd9527274a1fa9978ce3e98ae3e3.1797264867.git.gitgitgadget@gmail.com>
 <ayEFx6dMADYsmY0f@pks.im>
From: =?UTF-8?Q?Patrick_L=C3=BChne?= <patrick@luehne.de>
Autocrypt: addr=patrick@luehne.de; keydata=
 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 pw==
In-Reply-To: <ayEFx6dMADYsmY0f@pks.im>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-15, Patrick Steinhardt wrote:
> As far as I understand this is only an issue with commits that cannot be
> looked up via the ODB, right? If so, dying seems like the best action
> indeed.

Yes. merge_commit_graph() only drops commits it can’t look up, which
I’ve seen happen when the commit’s object is temporarily missing.

> What I find curious though is that `find_commit_pos_in_graph()` itself
> is not even able to verify whether the commit is actually contained in
> the commit graph. If the function itself were to verify that condition
> then we could avoid repeating it at every callsite, and it would make
> the code more robust.
>
> The root cause here is that the commit graph data slab itself is a
> global variable, so it doesn't belong to any specific commit graph
> layer. Ideally though, the slab itself would be part of `struct
> commit_graph`, and if so we'd always look up the position for the
> correct graph and never have issues with mismatching cache and commit
> graph.
>
> I'd very much prefer fixing this design issue at its root instead of
> adding those conditions. But I know that de-globalizing this state is
> not exactly trivial, so you may want to punt on it.

I agree with your line of thought. Making the data slab specific to each
commit graph would prevent positions from getting mixed up across chains
in the first place.

Until someone tackles that larger refactoring, I think this targeted fix
still has its place.

> That being said, shouldn't it be possible to move the condition into
> `find_commit_pos_in_graph()` itself?

Absolutely, and I’m not sure why I didn’t think of that! I’ll address
this in the next version.

Best wishes,
Patrick
