Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803287;
	b=K5BXeXx+DkdRkZMwhktZBSNu1y7U9qpoL7l/yyBClCmiKyuggecEtM0XvKd+l/Hn4RuC
	 Ipv87uD8CsXL0Gc0O7KIramr8L1VZKdj4mozCP6eB6yh0WkoNWcAGV5FG/LLQnPHe69Vv
	 rqwhuxYAMXnxzHUjjqECX8wQnXlfupow6woMEehHBzL8VrSKWV1C3qUrFOz45g0iULp/H
	 zJEOX2TypDW+fhj7FyAXO8n0Ol6Z9Pcr+DOjTj7Chf0pGe23j/RdmzhqHYf+oLU1aZwka
	 rfO1315UPaxiavoLZFqEPavLQtYYNq0sUcl2dKZUYjK+GEV18OH1h1cd9w2wnlTUcpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803287;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=TlM/yTf1uc3t5gvqo1ZMuVIukprluhIbDnLcHU0LLKk=;
	b=pbMwfswnbxiyLkuqCMBxudZequJHY9hp0M4oma3od8SnGb0ikHD4xcs3UvK/WRUsiFVT
	 Q23927u2DUVYX2MOdmuOnx+iySq/ULkYF3Tv3VhxNCaxfiyqSR+meGopC3lSsIb2trBmO
	 oJgzfKGRJUKEPfEGC2STinLhjTyOFQ903nbQeZ8XjpLG/Gf7jxAhdQbsuCQYaYLS3Y8Oc
	 PQwauRqMgBkZJS7JkySf+mNApi3davGNYu5YEjbPHcx6CpqU654DjUrChHWEvXb3V3WBk
	 9TS2huMzryps+GWdm2v52GHxo8sJLWwsyNwS2D82NPSXsJaUGijGu+B1jy4EOKnX6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ohsNc0GQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dbDaHliC;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE5D606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ohsNc0GQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dbDaHliC
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id C15D01D001B1
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 16:48:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 16:48:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797803285; x=1797889685; bh=TlM/yTf1uc
	3t5gvqo1ZMuVIukprluhIbDnLcHU0LLKk=; b=ohsNc0GQXxpv2YyU3tPa3QjF0y
	MkQ+UMDdVqTx3+h+N30n+8I7UVBUuBIr+dQnA7jt8+EGlxBIQaA8IAm+1JGvkzfC
	HKwq7YUYT58jN4sjnZX9Qbh5P47NX/23sBJ6IOGSiXnVxZEQVlrZqp/x11jxqXO9
	Um/8bCRzi3nasuLiXq6ySQwKVNZpg0XCA76dSvvd0PMypTlmxBNnWY6aKwGpAPnf
	3psRguQb08i6uxAwyUmJh9B302ZFaT8BAspD6zY/9UEZGCbUZJm5IFhdbBjckJ/g
	7WUNP+VQwVK0b8LoZ5eK623C9YW91GuzRr4y7ERujB24zAMjeL9BLTeMQi0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797803285; x=1797889685; bh=TlM/yTf1uc3t5gvqo1ZMuVIukprluhIbDnL
	cHU0LLKk=; b=dbDaHliCzItqBqmDKeYMzmrmbpSjYlrXUWgfvoY0IMu8aAItqMH
	7rbUuHgP/5EYqjP9V/WvULO8hAIUnqWemYviViU0Z/fZM2/er6jKgCDCofoJcweb
	SAg/N6kJ1xJL6NNazOaZu6dh4gFomUVSAr8/5W87FABCdSswWCJszP2aAeMRY5WI
	5WqM46kgsaP2+XhnhUWGV7sbTOQumVMbXRcesLzSB4LB9n4YfNVcYq9iOsVClEHG
	4/Aixwt18T1uYgFbik7p0IG3WX4cbpSdap2avxW5ksl/Msx+reocbxuKc3EjIVAy
	t1p998YRIYzpcmXsBvlQU3YP21aZucx7m6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797803285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:C/XkX7EZ4y9UMVeNipqhPCbX5SOPkrW7pOLMowRGuO7AXgL
	lAWcwHJPWQicIkoMks4zYznkYnACsgAUcTqwltQmqkmRH8EV/L3SJVuMvxRFq2Nr
	8HGAYHK90Aio5XM/nEdraDVM9De1yU7iE+Jw0v34Earek8XkGSR1kF3b24QgP9bx
	2r/2bCSG/y2EqgomDkoLBLoZTFgv+6937k4Q4Et9rKfsPgU0vGUwYI+B4g9iNxeQ
	NaKOyayMDaHRwTuGlqqBkaS2EXZbz2TewkUAf5YH7rqcNekfKAl4razYMFaxf4HQ
	7pv/BVdGh9oa4N/HLXz+dk/ji489DJ/Ii1s9lIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:9A43/5wAl0TEfyH34WaqxTD6e+W6+FaxQNQIquz0DWM=:Z0QMuP2I7KLqk3Hrs+ueWep84ZfFApzBLO1RSmYVjZI=;
X-ME-Sender: <xms:FU0oa60TgU2kaSljjGLLdenG2UdrC7jbivYkLVxBoM9KoQbeaLlATg>
    <xme:FU0oawwQkBiURhmwiO5yEgqXYpd2koe5_ByrFtmYn50vZwbVLMPASw_dY4Nrj5Ccp
    oUElE-mH57s7sRG99dV9MNqVxWteNerCALChzqCdl7aLY6Ru11rFLU>
X-ME-Received: <xmr:FU0oa8v3lF8asxDkzE-6TYMPfMlP4I30RDZZ0RLU7Nzmh8Q_iJXHOZsUMKfJKiuPmiTnNkRAgxwYJiDMWy5qUeSJd7DqBiwcpA>
X-ME-Proxy-Cause: dmFkZTEUI9mvWpVjID7yercstwdi6zB5aQl5oyWf6qQam9VQUmLoCe/19zcS5yVI8QY45S
    /+/OEAvc6FdwMFt5JIQJnkQJl7XgRHjKVriGJFvIXR3/GCL2fiwjyp5biRmgiM2NrxUDQ4
    xaodvpUzjGclG7VOT3ocoGkCgxX+XF4OVnwf242SohxqC1Tox9Hf2ItcgDkTOce7bKhSKg
    bh4vC6qg8wWuGhx+rx/lKwTwVAsldR/WXtLzKCXL6uZ8SKKMCOtzsnWpmqOv9Z2OywYWcY
    wqNFaD9jZHq+Sefr+j+oz0bE6hzGc5yHXo+xT3QCSR+I2BQ8BgibDjqpTPmNlKHznwWnOe
    OeYnfCekg1at4rhXAe8tZL2EeSjnBF+CAG0CmjMOJ4RL9FSk+U/wrA4GVmvB5OLO9VC7B7
    jvozbpXu5e+CCLEaFqqKRHnzgDKqN0KYfP+E0yUXkd9FWlevIVHCqHW3jdZqP22IDSXdmy
    2NBDneZdyxQF9mLUiPMe0MdR/wq60vYjLBWOMEw9kZ/DxqiPcGVT/4cHB65rfnNBRzp6xh
    gV4JI4pwuEIpd3bkuAHzCZKIO3HNcLhEDNVXZRIRWrBmyU1ylaTdYgmo4f3RWy12zX0NKa
    Vymne5Qhb3QWkdwN7U4KoDEs/d8I5Z6znN/inX8S9wWjxlsDvLI+OJMDOZqw
X-ME-Proxy: <xmx:FU0oayxTH-ZtpgIUlZ9XlLw-7SMbRkvE_VUp-xqyIOII9tlHYnQ4cw>
    <xmx:FU0oa_DAFVs5Sr0Ezqo9JNhagJlPf8g9JPn38bJJ9IkjSteuXrGejg>
    <xmx:FU0oawflCuBNA2Xbm_jEVNfOeN5horFCXFGZLfSkwN_I3P2WC5_bpw>
    <xmx:FU0oa5lE5HBr4FzmaCzqmnpXLiPIEmO5aDRUCla5BuHnTc_Q0xFEpw>
    <xmx:FU0oazm5JkULqNxtI4ZQP4maK0leYjnUE5Y86fhn2PqZ5R_TvL-Hvo3Z>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 16:48:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "brian m. carlson" <sandals@crustytoothpaste.net>
Cc: <git@vger.kernel.org>,  Elijah Newren <newren@gmail.com>,  Jeff King
 <peff@peff.net>,  Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [PATCH v2 5/7] object-name: use hexval
In-Reply-To: <20260907195941.1024289-6-sandals@crustytoothpaste.net> (brian
	m. carlson's message of "Mon, 7 Sep 2026 19:59:38 +0000")
References: <20260729233215.398654-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-6-sandals@crustytoothpaste.net>
Date: Mon, 21 Dec 2026 06:48:03 +0900
Message-ID: <xmqqecbbwrn0.fsf@gitster.g>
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

"brian m. carlson" <sandals@crustytoothpaste.net> writes:

> diff --git a/object-name.c b/object-name.c
> index 4eda8c8eac..8f2da51547 100644
> --- a/object-name.c
> +++ b/object-name.c
> @@ -236,20 +236,13 @@ static int parse_oid_prefix(const char *name, int len,
>  {
>  	for (int i = 0; i < len; i++) {
>  		unsigned char c = name[i];
> -		unsigned char val;
> -		if (c >= '0' && c <= '9') {
> -			val = c - '0';
> -		} else if (c >= 'a' && c <= 'f') {
> -			val = c - 'a' + 10;
> -		} else if (c >= 'A' && c <='F') {
> -			val = c - 'A' + 10;
> -			c -= 'A' - 'a';
> -		} else {
> +		int val = hexval(c, HEX_KIND_OID);
> +
> +		if (val & ~0xff)
>  			return -1;
> -		}
>  
>  		if (hex_out)
> -			hex_out[i] = c;
> +			hex_out[i] = tolower(c);

As the proposed log message says, hexval() returns an unsigned int, but
'val' here is still declared as 'int'.  On invalid digits hexval()
returns (unsigned int)-1 (UINT_MAX), so storing it into signed 'int' and
then computing (val & ~0xff) and (val <<= 4) mixes signed and unsigned
types unnecessarily.

Declaring 'unsigned int val = hexval(c, HEX_KIND_OID);' keeps the code
aligned with the commit message and avoids signed bitwise operations.
You already do the same in hex-ll.c:hex_to_bytes(), I think.

