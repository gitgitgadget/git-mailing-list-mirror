Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821886;
	b=GiC34djDs4zDHbjlyn+PAlv1U8XzYVtn34umM3nFW4UeQ9hnRDxKzUjnJGsYmQAJzrdR
	 nkZ0o6p0DUpQ9XCvwzGO7Dhp1H35hEZj+qSlKdQMsWe4mpMuw6hFSLcm9673SSmoyvfus
	 xuEwtXKsRAGiGQho/koo7FAEDkjEw3j8joM/ZPLwcAqbn0RKbG75/l5zs2w5VnKXHFFNR
	 zu0trxo/PdrqCTyL6QQNxIQfIG1SaQDkz7szSMgK29mHcIzVOPBOUwCXk5GuQNJWM7ciu
	 UEzMumFQGlrpKUlVDooKDJJj2bguHFvLRWJqHewvqRYq+MOnEIENBXMQ9rS/vHUA5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821886;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Rgv+/ID4Z8ncEMFq1oTiaQYD5jd1sPGpJzCGLNP9Bfo=;
	b=EkDmdZoX5uL9uLtpcp3hNewGyUPpqL/dcO7qqz6KHKLuUvizRB4F/u3180NW1FDnhiX2
	 pgO9laJWsY1EG6AZqy5ye/Ee5Awuf60lPRMjDcKiq50fVyR1jXJ2Nb/8ge3CMqPFSH1kt
	 34cFxtTGXQKfSUjpMZ9xzyTfr4qKlqpfo+MxqWx/o0eAA0czSGG1OGP47K5Vq6mAJqLQ6
	 kfq6NRE+FStEz8QSR6tvsDb45SslKF/Phkc4LnoLr+XTGcONVAWBWH0Dqrt25+v3x/1ww
	 m/pRNBnkUWDtMX+gn+KAOjY9ioe2s6R6sZTZLrfvUZ3sonxig5r3KLZt1quWIDWT2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sDVJwF9s;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="2pOj/czo";
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ED3606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56ED3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sDVJwF9s;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2pOj/czo
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AABBC7A0100
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:58:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Sun, 20 Dec 2026 21:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797821885;
	 x=1797908285; bh=Rgv+/ID4Z8ncEMFq1oTiaQYD5jd1sPGpJzCGLNP9Bfo=; b=
	sDVJwF9svdyJu/glOsAN6h5X8Dmq1XhE2h+XewNZ9IjxOpLsgEo79yS8iDZSHsg0
	GFBhyvl0xeiaI5+d/nc9tYzLByjsvQf1dGCKJdC1AjIM368B3FWMqbAOkGSJQXW9
	7wljRX4ct64+VwvYsW/NB65kB8LnT/3+sOICnVbYqu5zv5Zw5CguOVr+Kb32/ofx
	DACb6vsF6+5AUyzdqv4Q9UW3DktXM0Fxjgn7o6/MW7LPilXeKCmgua0odZhzkCcw
	k+Ctp4lFSlLZd4k2PunHTAPNfxTL6rYFaU4fi/pl8WxaSmQ6hnYOcBh+J7hLD15l
	sz1R/ARjpPCB6FmEDV4AkA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797821885; x=
	1797908285; bh=Rgv+/ID4Z8ncEMFq1oTiaQYD5jd1sPGpJzCGLNP9Bfo=; b=2
	pOj/czoAcrhOhrtLFVctET8BD27A5qzd64Wboy9iaHuCALBZcSwPoWs8tS2Ru2Le
	sO2gKKG6rBCJrOcm3TJ9zkJKdcYskUeLXUDoijy25qNNw8k2FkHvb4BwGi2nm5qH
	sVr+G7vYInc8xltweW/LEPolld5pT6UaWqCIYVXG4/z69qr2Vu084SKCz52ZBhaf
	40v8MMBP8PWOkmwyrEoYg5e+DsfWidqQRcozG4U8hRm8T2KpwRt0B5Jf8YCznXp9
	9JUQkz+dG++PTgOsYWwAbBlMfDynHcN45kVcLn3wIgKkToxaWGO0EqmmFsbLLy16
	Fkn6iTwH0zc13vRk/T6aQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797821885; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Js8QaQQ9LsWnSny0OXKS3BkKMFj3/HTJNV4OnpjYslEhY+K
	SnXXmkk5JXcuIoYPNrxrTx4Cmr/bjnoNlI2Df9x52I9BVSTMf2E35NLBrJydPAnn
	KDCKqCcTXSjWe6bja9umBfmj+c7o3Stov+/xyGod+07ZkUqrOXav+ay+0hOQZMzy
	AV4dVugS8ZLOHbHAa8ZSayZsHKdL47yu/N4eVBf992oOWRK7sOsyU2zV52iLad4g
	/cs1ZOuxR3I177u9+GbdUBZhxsMgF3cvGW98+QBZzn3rGG+u1NWxYr6ZCX9HhG4p
	NX69QQk42BtT0OjLmZM48vfrQ8UzbK4YVRa8ZMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:4+yFyD+8frG9Q3tPA3HHR1FFbYBQ53mxVAz0ZW0H0Zw=:Dj5R6RnO3G5fJSKcaxctoDLzG/NrQRiBfxrWpMMmWEU=;
X-ME-Sender: <xms:vZUoa9XI_N5_0gRFx5haoXRlpboRZaUuTSzxaHk8MDDjduu94l61CA>
    <xme:vZUoa0mhm0vR2oq25C11ZUPDMkbvh9fzTODfq19-Q2UsJWUvy1l63JaqpEDlYSbZt
    MtIdkmlQWl2OV3JoWkSl57_2_E1wZQFBTu5Lw9WROfay4fgPbfj-w>
X-ME-Received: <xmr:vZUoa-ZPYW_L5p6vilnve9wH6ZRa8p6CEtZZUoOaWlwpS5Xt8UhpEvbxJF5pcYWmyJBz_UBMwdNHsqM9dPr2mZ14DlyaZfW2Lg>
X-ME-Proxy-Cause: dmFkZTEhJ4OELBzF/2BPuzqUbGz3fLbRUiyLW8HmKCrbWc8OFLDNM9AAL41xO8YrdPXmFM
    cVmoTjDeQAJ+qHG2l2V0dij7qwMt8SVvPhQy77Xd6sRqPLLyc8NkPt67FsAtfrr1mC0lTY
    nL0nQXQ8/zwuqCdOlIqHl9rHPRyml9WQPReWlAKPH5ODHdza1b3N/0Zxf+Qwu+llkG97Ca
    adU1T7nFyWO72/3hCuppfBl1ntcvR4rJmrxUz6aGdc2gQ3hg2jYfPXkLG9GwYTKjOrWwOF
    lzZxAuHhXkqCPYuJN7Rm30JJPmdGOxwn3UYdT9c4fjQY8htuhKc5Shl/7HW+d6HmLbh0S3
    Bu+aVDeNZPeNa0HTSbFswqOQAszpK0vx3XOvV5A46iv8frip466/dTx4Hi2KYQIxQOyIuv
    m0Ct5r1+HNRT+KxcvX870Tn46KWSmI0r684JceBjYvQ+8Mtbw/m14hIfXug7uDWZak87VQ
    +7n0t3OCm5Srmyy7SkdSy+moPu4ENHdwYQ58xPoYj1IahvL4J442hyKKGfDThENWTQJWGj
    PBgTFDheWpPJ75i8JVr9IdjqgxttTdcwTp74LkrO6ugDgChsA/P+SBYrrmkC6D9iSYJsTR
    gvfCnoEgtFsNf9XS+rxmxXedLkub9Jx6AmnmCZB/x9tlKJv8abw/2XOFaKGg
X-ME-Proxy: <xmx:vZUoa_O2X8-CO6F8rOXSyuGz7wlOYHZzpu1nrzkCm3nA-Du7fqcYvA>
    <xmx:vZUoazZtZFlxVLgLcFeXSUBTUDxAGPdNpG6JDZ8AqbF9JKyNpEWIcw>
    <xmx:vZUoa91RPxrTND1BIQcR_uVV4ef_JNBheNDzOcZ8k7bh2rDYgDenAQ>
    <xmx:vZUoa5d8KbZqh2xri_9yuNy2btjyt2RgJYAQDH1ItMtacKkXXF9sMg>
    <xmx:vZUoa0aVbhDepjgcKdqrE5iKbPQSXFMVzOuu0plxsWlxuRxABLJinegX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 21:58:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v3 3/4] doc: convert git-fast-import.adoc to synopsis style
In-Reply-To: <dfd63893c2d41ec807e4030897e4aea9995814fa.1797801887.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 20 Dec 2026
	21:24:46 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
	<dfd63893c2d41ec807e4030897e4aea9995814fa.1797801887.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 11:58:03 +0900
Message-ID: <xmqqwlp3pcg4.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Jean-Noël Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:

>  `--signed-commits=<mode>`::
> -	Specify how to handle signed commits. The following <mode>s
> +	Specify how to handle signed commits. The following _<mode>_s
>  	are supported:

A few fixes we discussed during the review on the previous round did not
make it here, it seems, and this is one of them.  Don't we want to use
the unconstrained "__<mode>__s" here?

>  	Specify the type of dates the frontend will supply to
>  	fast-import within `author`, `committer` and `tagger` commands.
> -	See ``Date Formats'' below for details about which formats
> +	See the 'Date Formats' section below for details about which formats

Here "``Date Formats''" was changed to single quotes, and the same was
done for "Memory Utilization" and "SPECIFYING REVISIONS", yet some
unconverted section references remain later in the file, such as under
get-mark (and similarly cat-blob, ls, and "per active tree"):

    See ``Responses To Commands'' below for details about how to read
    this output safely.

Converting those remaining "``...''" references too would keep section
cross-references uniform.

>  	are supported, and their syntax.



> -Here `<name>` is the person's display name (for example
> -``Com M Itter'') and `<email>` is the person's email address
> -(``\cm@example.com'').  `LT` and `GT` are the literal less-than (\x3c)
> +Here _<name>_ is the person's display name (for example
> +`Com M Itter`) and _<email>_ is the person's email address
> +(`\cm@example.com`).  `LT` and `GT` are the literal less-than (\x3c)

"\cm@example.com" -> "cm@example.com", as it is now inside a pair of
back quotes.

> -The <feature> part of the command may be any one of the following:
> +The _<feature>_ part of the command may be any one of the following:
>  
> -date-format::
> -export-marks::
> -relative-marks::
> -no-relative-marks::
> -force::
> +
> +`date-format`::

The new blank line added beffore `date-format`:: becomes the second of a
two consecutive blank lines, which probably you did not intend?



With a bit more post-context added...

> -done::
> -	Error out if the stream ends without a 'done' command.
> +
> +`done`::
> +	Error out if the stream ends without a `done` command.
>  	Without this feature, errors causing the frontend to end
>  	abruptly at a convenient point in the stream can go
>  	undetected.  This may occur, for example, if an import
	front end dies in mid-operation without emitting SIGTERM
	or SIGKILL at its subordinate git fast-import instance.

... here, don't we want to put SIGTERM, SIGKILL and 'git fast-import' in
a pair of backquotes?

Just below in the "option" section (not touched by this patch), the same
omission appears:

    Processes the specified option so that git fast-import behaves in a
    way that suits the frontend's needs.
    Note that options specified by the frontend are overridden by any
    options the user may specify to git fast-import itself.

Both "git fast-import" occurrences there, and the bulleted option names
("date-format", "import-marks", "export-marks", "cat-blob-fd", "force")
at the end of that section, are also unbackticked.
