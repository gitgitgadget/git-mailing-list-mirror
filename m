Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817687;
	b=T1QALXzqwUrteYITPy4D03a0+jsbE8IN3pKPfkxwVQBxC6AnyzotUKO5htU4bYvssEze
	 cNeYlehXxlXNipfbtsBcr/zhdpvyDJ8dELk50CFssBr0Ca31OG0nk0oN5Ja536y0CJgMO
	 VGTOim45r7y3VE8pJI/UmDrJ7TtypguedIhK13kFw3j8bg48gp9iqmeJLOd95cYlpB681
	 jyKZ2zaEtyY2P4Bu8YrG/e4C0aqv/g3uAPfYPWMhbGgXsz4se0Cbr3ISbNabsQ76O9hhB
	 TEX3j6I1rtc950vP6/hKaW4k6ACBEmf/VYxbCbptYIv4TsPfjQ9nztIuiH0OP+ryCoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=TtU5uawImbs7KpJObQfVPuasqFKQGVHluOai3zMLVTM=;
	b=naPR0pL4XZ9Drh6Do3VZsK6a3a+jDKl3dPCggF6m+z1yT74RwehZg5mNaYZ+FxSSws3d
	 +WaXJ44lNcNkQsUuscpylo679qghg6MSAQdwmMWCSdBBrhhBwPFcKXmtleLJtPwlOek30
	 kHViAsftFfpov8jGP7pQeoy9VtCwvtRuya5kkJzNvZCnn7iVw5tDqPBXUfL+Gr9SGQi6f
	 VRfvxxB7rAE6D+a1r+HtY5ypNwonWToUXSlFAXf0bG1uZJGScQ8Jtvfl5HqwHfY8MKbnY
	 UqHHIh1GBFqLW487bdNEThc4HenON8yTTShY0KECfPwzIzu9dDzsuhSfPIQ2jMquJUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="gB/Vkp8Q";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eMVujm1H;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783F8606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 01:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=gB/Vkp8Q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eMVujm1H
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id BA3421D000EE
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:48:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Sun, 20 Dec 2026 20:48:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797817685; x=1797904085; bh=TtU5uawImb
	s7KpJObQfVPuasqFKQGVHluOai3zMLVTM=; b=gB/Vkp8QF0Mhtffk3p6gwXdYDX
	w7W2HdF7JHTKmgU/9UJFtS7czmpojvzzRmpM/d9X4gGTFFx1h+aXRLURPprwQDCk
	W79QlJVc7vKRXeX1338/vaxacZeN8NYTsjJ6HkXco7vYMKW4LvRQ5KoB1roSy8pf
	ERo7zqsdoNLxKNOdjdSUBVdTRgoe+fqNUhQH6lemfunk5K5leZFg+n3e8jC0JHRt
	yZ2h3CuFRzHFuGs3BhiShuN+z96lbycjvkvPcHVYHytGWisd3DJnJpIuQZlfBQrI
	ETnIboN1wKrgJQ9r/ZKJS7vVXsEI7RRbBYMo8kFaGPqrAJqjYMCcI2x4jS+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797817685; x=1797904085; bh=TtU5uawImbs7KpJObQfVPuasqFKQGVHluOa
	i3zMLVTM=; b=eMVujm1H+AmjC+iOZRVKR9vtejBgb4w4gxt5IhZDQNnOqrP17Ka
	BxJvcoZMGPr8RBFZR77t0gH+s627DJDtRGI3QN0VuNBwc/PFy74dZq4reO21H3Ai
	ko29pIU3iJxxW6w1Ep1tOgwkVX3upZ42PiPfKaxz6uR1RUwN/SuTwNJKWUqrFYVe
	k5c7BHzEYCmHli9ri2XT8Ru5PC8xr4TtCB9o2S2tlnbALs66X1jB/g6fCEsBpssq
	e2gl0a8SUcUBWBDrU1SJyj6QRlBjrveHC5hsvrvQ2U32CDrFzNlhqe87qNsQ/NEG
	YialU6/YbIZBzKTorTVOulNCpn1h3JjHTgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797817685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:egYZE0EAUw0Whc1dxorUIA0XitBdJhUTXo1Ot7oTm4J3n9l
	Iak8xFkKNMTw/B25VEI4GJWSbhVhQO4z1q7avixJ9W5GE8APcP4dD0YHdJDRPeSs
	kUwtd5US3/qWuWR1Qay7/9jsXwfMeGsoGyHS+E5+kz80J6DiH161fK8uEtFmzyjF
	KciHI/J+LqajQa2KacpoxVCjqnpxt9H12YJ1ZM9cV6ZN03zHHnWfGtMqNw2g0Nr1
	bQyTaxb8e6LP97J9+vz86QCR72YYHjFOacoLmaC3dpQIceQM/SSi81/emKZMnCXn
	RoRlNhKhZNwfD9sCH4hH7T4cvet4x3gAx1f6xXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:vVnWpxtbf03m9zVa9p4CSnEZtNekGjAjIjkLDpi6DCQ=:oVlGJdiea+c3k15C9/9beeSj/S5YRAj7kcRnUOZpDe0=;
X-ME-Sender: <xms:VYUoa_s0rZd6QU4cxB9XXiiPgAyqSzg6k05ISgjoqowoISxkSSL1Tw>
    <xme:VYUoa3fR6xZuJA76n6p4h_9sCFna9ul5nzKAlfwSdDsGWBUI1NrnYPnY2o9_2YJ4b
    pGIyubfLsmhs2uZsS5OKpakLAOrlgywOO1g61chef_0SxmKpRKzEQ>
X-ME-Received: <xmr:VYUoa3wnN1q3UBRwJWajvY6qqEI-2qMXhP8GitLDRcLnBlZqW4onlfKFDJOfe9E7VIYF8D92TP6xmnczGdxQmMIRVyAc6Txttg>
X-ME-Proxy-Cause: dmFkZTF/q51unWBbkUuEcaxXo8hr7VYGTAYF3KN7zR4OlF9/cXFkchJlEDtL6sAJiVWAmE
    nMTMGy4yiv8mbkWr2eWivsG96DBRJ1aR7GUZjDvRpX3431xkMhpAXdsVMyExCpzwxqvB0o
    XdBtV8OIxb+duFCDg9If30bLJ44H9VqVEKCFnYe1+4b9XbuWLvwx6Zy6QYiWmosjL80NBM
    0kpLIWDfRy7NPUlRztTfat/9vDIhxAszhZEgXtEL2qYkwq3uc1pG/eAwsJox6KwyK4o+7K
    gYpow5c2sOVGj7MDSDPulkK43HpwnuP+Zbm7GSoEJGW+4uy9FxbEdddcAls5iM8/VEnbHp
    8LpqYS+PFqJ0pFXTg+BEWpsKkLS2GSXVjXtKDlCd4+UKPX0Cg9YrcQQwZCqj+sr/UQBFRd
    G1C8iijg1PYgPyKB75/P3XQ+/AacRDBA5NySmvvKu393B8iTOBlnDkJLWdjaLxMnGC34uf
    w7+cQQRXcOkRF2haPN3CLfSpcTg6hSC9FZTdQMR0D1mq2apPB8R1kjZIwmZABy4Tn3AIeb
    7X71EYUyT/ijPajLHuYxK+osBQ5G8F4d+dT612EMIlxB71u5n9Tn4P3CuF4t5kiiFpvmlT
    oB3GvWfqAKo/ZJTP+KWY9+/7CtZgmMVLIJuwNSsYd9YLefi3V4Ei6POzpRgA
X-ME-Proxy: <xmx:VYUoa9FFZb6EQtFuvV2bzWhJC4fvw2vNfTAEXnmZXP9i31xxUeYTcg>
    <xmx:VYUoa7y1xVVAv_INr485405Gn4mCwQc_0yGbCCpn4V5ThrUZcQAWQg>
    <xmx:VYUoa-uWWwafr4zN5qnP-C-RTWOoUDGCphfuTvigZHIMFTwchZxWig>
    <xmx:VYUoa413JXEfxyKOo98n7MJwhqZBLuuucmMJuo-qb6V0IWDaswQY4w>
    <xmx:VYUoa7QAjKVNfph1rCEeKnkAMKaL6gzGp6qZ8sOwbAF0jKOg2GcW9kzd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 20:48:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Harald Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH 6/6] push: suggest a force push after a clean rebase
In-Reply-To: <78571ebf5fb578852f8bae35fbf7cb3eb3a0bd46.1791270504.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 06 Oct 2026
	07:08:24 +0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<78571ebf5fb578852f8bae35fbf7cb3eb3a0bd46.1791270504.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 10:48:03 +0900
Message-ID: <xmqqqzfbs8to.fsf@gitster.g>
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

> When the commits outside the upstream carry the same changes on both
> sides, say what "git status" says and suggest only the force push:
>
>   hint: Updates were rejected because 'origin/topic' has diverged
>   hint: from your current branch, which was rebased cleanly on 'upstream/main'.
>   hint: Use 'git push --force-with-lease origin topic' to replace it.

Reusing the clean-rebase check from "git status" so a rejected push does
not suggest pulling back old copies of the same commits is a great idea.
However, checking only the local tracking ref without verifying it
against the server's rejected tip introduces a stale-ref hazard.

> @@ -356,15 +361,24 @@ static void advise_pull_before_push(struct remote *push_remote,
>  		tracking_name = refs_shorten_unambiguous_ref(
>  			get_main_ref_store(the_repository), tracking, 0);
>  
> -	if (tracking && (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
> +	if (tracking && branch_rebased_cleanly(branch, tracking)) {
> +		char *upstream_name = refs_shorten_unambiguous_ref(
> +			get_main_ref_store(the_repository), upstream, 0);
> +
> +		advise(_(message_advice_force_after_clean_rebase),
> +		       tracking_name, upstream_name,
> +		       remote->name, branch->name);
> +		free(upstream_name);
> +	} else if (tracking && (reject_reasons & REJECT_NON_FF_HEAD_REWRITE)) {

In [PATCH 5/6], transport_print_push_status() checked the branch reflog
against &ref->old_oid, which is the actual remote tip reported by the
server.  Here, branch_rebased_cleanly(branch, tracking) reads the local
remote-tracking ref (e.g., refs/remotes/origin/topic) via
refs_read_ref() instead of checking &ref->old_oid.

Consider what happens when local 'refs/remotes/origin/topic' is stale at
commit W1 while the remote 'topic' branch moved to another commit C1
that is already in the local object database (for instance, fetched via
another ref or tag).  Because odb_has_object() sees C1 locally,
set_ref_status_for_push() reports REF_STATUS_REJECT_NONFASTFORWARD
rather than REF_STATUS_REJECT_FETCH_FIRST.

In [PATCH 5/6], local_ref_used_to_be_at() sees C1 is not in the branch
reflog and leaves REJECT_NON_FF_HEAD_REWRITE unset.  Yet because
branch_rebased_cleanly(branch, tracking) runs first and inspects the
stale W1 in refs/remotes/origin/topic, it returns true, drops the "git
pull" option entirely, and tells the user only to run "git push
--force-with-lease origin topic".  That command will then fail with
"stale info", hiding that the remote actually moved to C1.
