Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015702;
	b=JhUvneEmCbgzmXBwWjg4TZCRe6060LUlBgSJy5Gn72d5Apud7V5JxGQWA4CBr98tGMsy
	 1gp6MlRaryaA+E2ftTPQTkyLvqvdNkavEiwo5ZU5hSLcqbLAEQNlbQ7ldORbXTnCJhZmq
	 dG6/7ZyehhkHvX1qDSmDsDM+cQKfsVF8HAuNsoS/FxaYVy86lkpxERCupUgOufHWY5/cG
	 tDqq9/k+8n92CTVL8O4TJfPy8nJT2N8p/8mgvsR/JiyB3equmxzDBiFKMq6fkQnG4lCWt
	 xNWem01EUL+yrDEZlqs8VKDShJs7q7zJhUE+o04H2cv42tPn7RGWdMBHnZhc6A/9Kuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015702;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=JEYIJskILrJ5n7JGd43DVSJwSQuhpFbeD1yukTpkW0w=;
	b=OBY59CekP/4MSSrfSBXPloRIfJp1GTY8sEQqZuNfVMNF46N9RF3l2Ewucx0YvRHamxCM
	 UGW1ckV4BIeroXLT8PzLligRf0RxMuGzr+XJ3iuiiFwHfrJ8MOD2xKUwrqN8b4ZzJrbh8
	 DByxmYeM6iUeODwMccMzsDdhDjF6CdmFglgKszobpzDAHL6DuMAkE0c/W3JY8NxoUAjS0
	 V+yz2/DAr0TvrpyY9GhgGDJmDvwiq/ltS4LSG3UVEZyantAwbMcknV1giSGJXk67D6lsi
	 cMPLFo/ZsaMk7MUTC0Y3XSPBWyZaf90HJxb6v4NvyBpwm6TOqugSGNe0aZbc+enI+oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QcgeaVqZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="HtvEh/o/";
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D610C606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 08:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D610C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QcgeaVqZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HtvEh/o/
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 0F95DEC02F9
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 03:48:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Wed, 23 Dec 2026 03:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798015701; x=1798102101; bh=JEYIJskILr
	J5n7JGd43DVSJwSQuhpFbeD1yukTpkW0w=; b=QcgeaVqZMjUN2uk4nGZ/y45VEY
	/rPKQzrIjZPR+EbWBx4SWJjrR5d0g2fMyLrqjuqZ04+QpEw/ZDmLosXdSBgb9hnK
	/wvXQVKbpqZdwC57PHwsxf0Ynbk1tcc9uku4oR7bnjDAsAs5zvE9JcTc7h5Ow1PY
	hzDIWejBmUrz8ANuNIyBfMvSQc0udgGhAIWQO5m5U7sYlbd7dGSeFI5TgKXnaX2b
	jIxcNBrLCVdyMJ13Su7j2OMEmyEO6HAf0Vf1Z4hkfuo4O7PqXUvRoPn/fH7hRGQu
	yvYvH2ieHQC/hZQ0VRjRiV+tyj9+pYS5bvNal8pFAuSBeKQNPBLM9ut7xspA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798015701; x=1798102101; bh=JEYIJskILrJ5n7JGd43DVSJwSQuhpFbeD1y
	ukTpkW0w=; b=HtvEh/o/tcnddmnHtXojJjneEF1TDLXp0MAlhr8IdBg0iG1Z0Gh
	vRghhJThURjKUqX7qilHqhvZRU/zbvUqA3G6Xou0ULnwsA+O/hRd6xv05z7b3j0B
	vhCyGLlt1Ll/tjTrLZZWUO26/c/SwskIDPSLCJMBzGBVd5wfV3uJbCoQtF2YIINv
	iI2nmFCjZc3CRVfCpV6IqUNHPeZsoePxFZaCKOaqZiDr2I0M2rE0ksSVZMYswf+a
	a6JYdP6tOFAGyeVWordzmWHQITTUC1SQ5zf0hNvjknVfiu4KNkNOrLLAo0w/niVB
	V1pPyIi3Z49p0smvnlwgtebIGjC28nOFHTw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798015701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bGH4bjc5AqwTC2I+XaQp2+RyJh9lfwVmsghkojgFD+FH5c6
	1/2N0dFpkOa/IRYTpxUuxYxGkAoylQ77vFSI7rVpEmfP0EVzxN8lCQl3k1WY4NII
	ahXMJyL5+LQi7TyfS597RfNttpZ7lP9xmKjFkug4gCg5XgffSntTlvedDZHv7+xS
	/wyYxcjPSktBn1X++ZnsqfYYdAT03VE54PloTbpC8IfmN/oxipIht/+UAIGUQXis
	TIK5QOgqchA14XmzJ36ou87Y1NWIyw0Is9OMvmO0ha7pR7N0WR3LNVDiRcsPTs5p
	hGzjLFFqXnA5XW90sko5WO4Zcyk9N51501hLGPA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Br2QhZvyGCwMq0OTV9R7LwxWXjyUSzTqmpOfZAf1Xpg=:OeYfGQujswtnL9prCIqecWZh5e2q4z1O9fVBxXD+tOY=;
X-ME-Sender: <xms:1Iora6TeO2GX0FsrzSkJgQaNieDcAqGOuCoRMF3dOgzuCEk1pLoiKA>
    <xme:1Iora2oK4sLXVLlCObzX5JewzOzZnIzaat0BjIXTMhbg4YyLRAGvbpo2MuQGQarhU
    b--6j-06W3-sv9zC7FvyE2AE5kB3vxs5rxmlZq88E-8s8gM1Ul_J70>
X-ME-Received: <xmr:1IorawI-ZDgm6PDGluUsZQhSrEr8_GonHF-RPhnDtOk_-EwnurV2Npi6RbwRvzKKBKOVxQmLsdxdnn2iYPQymp8aU4g6MwDm4w>
X-ME-Proxy-Cause: dmFkZTGJ75SDjDbMQN7x8P/M78nDIle+UfYyXVq6nvXvSowdkUGtz5aluztqf5hnoWFDFB
    EupkTNPwi61+3Sp1RsfChrbrqNbdxLL4r7FmHWKA9G7GeRB8fbv4YbMJSnRrqkn/qnApWm
    nRLpZ2iPMwRF89jBHyiK6GrNVal2peqsa0duyvUe8D9s4axuxfP7pF/ajpLutqy8FKi0Ww
    s1c2k9SnhEQOHU6aE3mo561qLT4g3O90GO/EuW86b+u9c2iZqAcSvfyQpXantyv3C6s8Ye
    pidFScdtF30IAGTWicqWOykhc3dhMBkxWs5qW8XilXvXYbPYQ98zG4GP67pgtv7Wv1kZfI
    /prn3r0qDJFyeL61dBvdKI16NWdQP1Y7GpO5BFuli4EmhKgSy5MXjJOahe/MR1qMG9CF64
    pmBaHLTFgzG5nVE9+O0Qls+b8wRCpGzeSelEGZVNciCFTdXXnYRSF92IeaNj9QlAHHmr77
    pYBRhaUbnBXVnRQShZ7kMnJv/4FzzrnNvdmbg0xqnYuDOAnT6bSKInsYByzBypH9Epuf6U
    IfCRMv6mEY5PRtN6/MYmFjYlO80DaaTrbM4uwlhoku2JvLjvHdXScMG6hdshn8fAd7wCap
    sCPO6k7ZmRb8GXzQr3hrzF5VCx3FhymQhuv87YljhtPUMPDyfOA6CHtK4wWg
X-ME-Proxy: <xmx:1Ioraxpd3X0AmR0oxaY3SRT9KbWCCxGHYAM-kPAZ-X0rgUCUEXHQ_w>
    <xmx:1Yorawy98w3Don95w-Kjid16aK_jlPyRZVfPELt0ONs6pUWRHRF3HA>
    <xmx:1Yora9OfrJ_NYXQ6Tkr3EOUqCplOZuJEz8wafzRJVoHKUfW-7wcDOw>
    <xmx:1Yora97m1LqqLmlC3_nA3uVAynMpqnx7mCvhp8AOdZ4mHPBVAUPMSA>
    <xmx:1Yora85jD69anNafqGJ-wuY9gyZFsqf8gzWqsyUV_EOh0EJvLpKRVY5N>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 03:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aniket Gupta <aniketgupta3001@gmail.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v2 4/7] push: do not take a push of another branch for
 the current one
In-Reply-To: <8ebc1b2cbae1e61c59706ba08cffb7340353401e.1797980313.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026
	22:58:30 +0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
	<8ebc1b2cbae1e61c59706ba08cffb7340353401e.1797980313.git.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 17:48:19 +0900
Message-ID: <xmqqy09gfkmk.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> When "git push origin other:topic" is rejected as a non-fast-forward
> while "topic" is checked out, the hint says that the tip of the current
> branch is behind its remote counterpart. The current branch was not
> pushed, and pulling into it does not help the push of "other".
>
> Give the hint about the current branch only when the current branch is
> what was pushed. A push of another branch to its name gets the hint
> for other branches:
>
>   hint: Updates were rejected because a pushed branch tip is behind its remote
>   hint: counterpart. If you want to integrate the remote changes, use 'git pull'
>   hint: before pushing again.
>   hint: See the 'Note about fast-forwards' in 'git push --help' for details.

Separating this fix out makes both the existing advice and the follow-up
patches much cleaner.

> diff --git a/transport.c b/transport.c
> index 4491443b28..61dd52cf17 100644
> --- a/transport.c
> +++ b/transport.c
> @@ -891,6 +891,12 @@ int transport_summary_width(const struct ref *refs)
>  	return (2 * maxw + 3);
>  }
>  
> +static bool is_push_of_head(const struct ref *ref, const char *head)
> +{
> +	return ref->peer_ref && (!strcmp(ref->peer_ref->name, "HEAD") ||
> +				 !strcmp(ref->peer_ref->name, head));
> +}
> +

In remote.c:match_push_refs(), pushing the current branch by name sets
peer_ref->name to "refs/heads/<branch>" (matching head), while pushing
"HEAD" or "HEAD:<branch>" sets peer_ref->name to "HEAD".  When another
branch is pushed onto the name of the current branch (such as
"other:topic" when local "topic" is checked out), peer_ref->name is
"refs/heads/other", so is_push_of_head() returns false and we choose
REJECT_NON_FF_OTHER in transport_print_push_status().

Pushing "@:topic" leaves peer_ref->name as "@", so it is treated like
another ref rather than HEAD, which seems to be one of many fallouts
of giving unnecessary synonym "@" to "HEAD".  Not a new issue introduced
by this patch, though.

Looking good.
