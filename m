Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165185;
	b=F7AseupnyOL2mm9ZdqsuAqhUrjdrIGeTuOJaXpfuUbeQd2miVn5fS7IWVSkKIcH9qDM4
	 u/cyFblf58pPm837ZbIHlQi74+YDNpbgeikaLnfPx/I46wRG99Kz5B0moMnMWxQzb39vg
	 gl9gV58WYs/hc4dLCZD3ImGDe4UpywgexvGS5qS+ctEQEksjxYq9wNR+XMVK7Ls40wREN
	 CJKkNHbfrzCznoiZQwjhMV+K0RXYjQpC8+FZ8bytDJZiEbo5xaNzsbhIc6gNtzP5fwGnc
	 p9tY0dwjxkPdbXSAr9HY8UY/qiNHF7tax60Ava9B7Ki+0y5MikPJ1zHrkcd8OM4C5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165185;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=E1A7197Y6KNmcY+EOjq/zkZP/VCnWgGcVRcvEI6TGyM=;
	b=e3JKRLDW6pp6QxbUc5BcU4zZQ3WziYaBNndm+qSHGpquIKiR8q9bGyCdyQuYUULI+9zW
	 B5gbQ4hJMJCOrzTZJ5XTjEyVslGmNVw5tdtJYIEDW6Y3TdP2KeQXepOn9K9ciclcieSUt
	 fjlm6Mf2JfkEPiIch+DiJ9QfYaJ/E9kEptCzw9Qwu3T+sbw/YCDiHq/0+14IrUZ0KmM8y
	 CcT2/r7X3PK+vTzMK70GxQ2xxhL/KxD0Zk+V5WyJG5UKgljVtDCHP/3+rntZNDLmcKti4
	 NzgaVxMzojpF+tq5eHb9LLpeweb5T6WNApokbXLbjHvU5ZXrGtvsKRmBewJOZP/1Baw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FT23Nwmt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Z4c4Lq/b";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79B3606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FT23Nwmt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z4c4Lq/b
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id F34691D0015B
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 21:19:43 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Thu, 24 Dec 2026 21:19:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798165183; x=1798251583; bh=E1A7197Y6K
	NmcY+EOjq/zkZP/VCnWgGcVRcvEI6TGyM=; b=FT23Nwmtocvu8s9U8jYctZZ6hx
	7GXFjvZuyeH+/hnarWN6PcuYNJiI6sR9oMwrjIFGEyBQ4SiShf015Ah7+3z0WF+h
	EVHvOXbOvokkjEIDncHKLbyk1n9EBrwYDIFbYQkFpDSv/CewboMNctK/lcwch9Od
	bHoEq6H30XuQrwFftyax3TODM6Ac5GJA0n0TGXzwESfboi0uEicEZ8V/ZFLTzinV
	qHPp9IWiR760us3qnUtHQ3lVHMxOArwhmSr+JbJxF/rAvjQ+url8fcLs3NwjFyfg
	IVewIHD0CCMb6PHaw3XHQ+ASjfKfjX+Gtv+/c8fycDjmhvCYpEbfQpPTKZUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798165183; x=1798251583; bh=E1A7197Y6KNmcY+EOjq/zkZP/VCnWgGcVRc
	vEI6TGyM=; b=Z4c4Lq/bHKB1FddM88LW8nn5hUSBOg5cktIuS9agmru7w78Bsqt
	oopG/pQ7CRJZ2RDbL4ujlUn1dwOyMMbu7QrkwlskTjv7q+YMTCD9AiVpG21CFphG
	Wfq6BH/QCCtb4KYXKo+yGS55fwl29Ml15NF/n3Yx95brf+oKca5aIUVEMaqQpGfc
	xgoo3xnCss2P7iWT+CzVcsprkDYbc56t6Q9dGJO/9eAUxm3w7HAthLd/PcI3RzQy
	nnoOGkmNdt5m2vFgeqcFnI2Z0Iw0lsec8zbjq4GVhm68JUeqg5MPa2dAL9YAGNJk
	9ynMTaqIkYNU+0MWiFuFTOVtEgQ2gcYDklQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798165183; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:RWhTWUu+k96+TzFqBt0v8dlPIVLRP4L43y4HsCBen1OFKkh
	H+/LngCnQen2LVynha8VYkKS+fJdWroCD2iOACtu+WQaalOd3fg+RpzOyTJwaak9
	h6TlkriaaNvngkGZcCIAU4Bqifrw9+P0kI1voroCNmIEVPNPUfXQ84cAugAw4yDo
	QV5EWgpHFOZtQWpUgR1pF9Eu2wR2ubFAzmfTtkawu5QzVxYHIX1082MVgG0VcDGd
	nFNgPjMNwP8uWUfmbaDiR7hC0Ya6pQi+JhsfEhhWT4FOKEYGhnhS5bdAUz/sE5Vk
	t/XtzXhhzPOfmWbhAv4ArYxieSVjM+BtMqSwz5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2Mgs2yM7djePniTTCAWOcJHNny9hNRaxyODN7d6at4E=:eDLR8kz4W2Z35M9LB55agtuqYeAzg7/NbRVqhBXKuyw=;
X-ME-Sender: <xms:v9Ita3B8CYqje17aDQ6eCKNu-RPUt-cy_fSh7mrTzAtih_K9Kv-Khg>
    <xme:v9Ita0-T6NQD1-YvslWLGvZsD1RxYO6iz1seVZeUd38ewSj-CwWT5ry06P1TtOdU8
    NhbvZaUdsGPFzfDvBYT6-fTS2FI5IB7PLO4FJ8wzZ4CLY0pEDVReew>
X-ME-Received: <xmr:v9Ita_-6sR6vLEfaYpysAZ3QwwCUffNVx5AjFKhNUeLhofGgAUEI9bz18ryEp9ka6luderoiqvZHszpSiAqnmYurE1Yd7ldKFQ>
X-ME-Proxy-Cause: dmFkZTG1bxYw2g3MTKFKZrSd3tczuy1aD79uT+82bQWESWko+GrcPtEDXyEtLRxHDwsV9n
    P6traI8oKQwZRhbducQHEAy259et+inKe4at4nZCdaRRANjtYB9vAjUdS6+7/avqfyY+ii
    8Q+X1WAVEX+ku5Ia83mP/dlAYt/RVgEnSynODtRujHycd3BWi0g/aD26Gf9/A1ILPHGX0R
    XtMTo0imuCDvM4jx/95ikwh0rP+r//O4PnOhV+NrK/frpv6NB+WzphWd4f8xoZDhY+LiPm
    TsoSoudclDm8DggsPSSRiJ2NZm2+fkqDPe/+HLaosp9LIqR4CDKWDWNRQJAODV1slSj+sJ
    nm3+0P9DMUhU+77dLp294VfwAqWIdBFSl/ZMPBdIxjx+ibcFFjmSEuyXBEXOFJ7zMQR0gJ
    6lskLzvctF5l0ra9Sglz8HWrAiCPyEyDjqG+rOEdq3iMbBOrIhNjHKr62q2YyPrMDky5/q
    /mDvX7PXlxFawbbpr6J3umzphHcY23hyMCR81ocyrG7zsrWaDq47WlN5aKlJoSfqDx1nUf
    9TAaUBXoQHybU6B06aHkMVhC6LZMwWmKqIJo88lZE+NwpZHtn58oInM4m5dNWNKm4RxfOz
    M9PpRCIApoVcPt0df+xiko4aDGG+Auy5ATH+kH0bmY5d16UajJqv1w8siC2Q
X-ME-Proxy: <xmx:v9Itazc8jC0s5LfGITAwiQSjXgXHInNFO8aoUy_80We8xpVxDdJoFg>
    <xmx:v9ItawGJ5AFqZb8YrlLfK2gXIt29-egFCyvZ4ifFdZJ3fWuwMBf2sw>
    <xmx:v9Ita5e84lYVSgi8752M03LxvBAQc4xEl0IWVDc0-IXwnLIbV_Bh4w>
    <xmx:v9ItayEAAe8UrZYpo5D6dlsd3S1Bycggfqdx7K0Y6xXZPPvP3RorEQ>
    <xmx:v9Ita0_WosVQxBrtIOO_if8XykNAKlM5gxrD9u3fdTcdpXHUdIwK3wk0>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 21:19:43 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Ashwani Kumar Kamal <ashwanikamal.im421@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [GSoC PATCH] t1006: use resolved OID in %(rest) tests
In-Reply-To: <20261224201710.40758-1-ashwanikamal.im421@gmail.com> (Ashwani
	Kumar Kamal's message of "Fri, 25 Dec 2026 01:47:10 +0530")
References: <20261224201710.40758-1-ashwanikamal.im421@gmail.com>
Date: Fri, 25 Dec 2026 11:19:41 +0900
Message-ID: <xmqqld5e3xvm.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Ashwani Kumar Kamal <ashwanikamal.im421@gmail.com> writes:

> The '--batch-check with %(rest)' test in run_tests() feeds the raw
> object name to cat-file. Object names containing whitespace cannot be
> used with %(rest), because the input line is split at the first
> whitespace boundary. This forced the test to be marked as
> test_expect_failure for such object names.
>
> Use the resolved OID instead, which contains no whitespace, so the test
> exercises %(rest) for all objects. This removes the FIXME and avoids an
> expected-failure test.

It was misleading to use test_expect_failure here, because splitting
input lines at the first whitespace boundary when %(rest) is used is
documented, intended behavior, not a bug waiting to be fixed.  Noting
that in the log message would make it clearer why test_expect_failure
was out of place.

Also, "so the test exercises %(rest) for all objects" claims a bit too
much, since all four object types (blob, tree, commit, and tag) were
already tested with $oid and the <tree>:<path> calls resolve to
$hello_oid (or $hello_compat_oid), which run_blob_tests() already
checks.  Worse, switching unconditionally from "$object_name" to "$oid"
drops the only %(rest) test that exercised a space-free non-OID
specifier ("$tree_oid:hello") and runs the $hello_oid %(rest) check
three times.  It is dubious whether this is an improvement.

I wonder if a patch that replaces the "FIXME: " prefix with "NOTE: "
and removes the second sentence "Use the resolved ..." would be a more
appropriate fix for this part of the test script.

Thanks.


> Signed-off-by: Ashwani Kumar Kamal <ashwanikamal.im421@gmail.com>
> ---
>  t/t1006-cat-file.sh | 13 ++-----------
>  1 file changed, 2 insertions(+), 11 deletions(-)
>
> diff --git a/t/t1006-cat-file.sh b/t/t1006-cat-file.sh
> index f2b24dd278..461bd79ce8 100755
> --- a/t/t1006-cat-file.sh
> +++ b/t/t1006-cat-file.sh
> @@ -183,18 +183,9 @@ $content"
>  	test_cmp expect actual
>      '
>  
> -    # FIXME: %(rest) is incompatible with object names that include whitespace,
> -    # e.g. HEAD:path/to/a/file with spaces. Use the resolved OID as input to
> -    # test this instead of the raw object name.
> -    if echo "$object_name" | grep -q " "; then
> -	test_rest=test_expect_failure
> -    else
> -	test_rest=test_expect_success
> -    fi
> -
> -    $test_rest '--batch-check with %(rest)' '
> +    test_expect_success '--batch-check with %(rest)' '
>  	echo "$type this is some extra content" >expect &&
> -	echo "$object_name    this is some extra content" |
> +	echo "$oid    this is some extra content" |
>  		git cat-file --batch-check="%(objecttype) %(rest)" >actual &&
>  	test_cmp expect actual
>      '
