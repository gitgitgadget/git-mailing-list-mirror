Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122787;
	b=AwMc4+fBKdfyFAu1fWLjHCw2yLi8bPwzhXk6xnK+wcbPiDT/yb++95Ab/RPfu/Wlc0pp
	 XILAxasdQQh0qRf07R0wj7Ob9KkFE84tlE6FIaktPW5wTOX8KkU+IHtuOpifTpMI68oXf
	 BEjl1bhZSnQy4kjRJCT4tPQ7t0B1JUvlxySv0YqomrHtVCoKkDYbjgKm0od+ZkwCcw5p+
	 sK9dMZJ2Cz3RYDP7bVxWUWPO+aCV5ezA3HqFHAraDhXtntBOI3ihoPVhTlKM9ldCGxfbL
	 otHcbmTwufPfe/rjluHc4HutntlBQ1YSw6B29ktVBiu3hUJKymFwxdMj129+a7zbVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122787;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LR6K8ZJkCo9Q5/vzUPj/WJzXaNq7FCn58IsYvX2UMJU=;
	b=tK7r6LzmMY0X5go9g9TPl10by4euhG+5VJeJQfsnFhrB+9zNyaQP2xePAEqAwfEVY3UM
	 Q1MAoMqLy5K0WtTMegRSP5eesQ9JlrDy69tO6OSwvYpeQU4kyAbK3xqsaGPvXyV3EV+ty
	 /8OkqPC4XeNqiwyUKNyI74tAVHjgZ/BBaVywNH0K0Frb9loNOZ8jdVc8xwwsC2XDkP/kv
	 RRm1/nNutDaYfOjN9jz/RsyXCy5BZM24Ln7Wn/nrh6VeFxbNkkkhyOaebaLWdN7cFm7Iw
	 1NaF1dMTL5Xz+iJT5GUAYDl4FJk6Sf+0rLX0NIWVXERh0cJdCS8kc1EKQ6dbLaB9Tug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=P0VJQk27;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cFbZhCwM;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5A9606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 10:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5A9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=P0VJQk27;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cFbZhCwM
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 0D0E71D0053B
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 05:59:46 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 05:59:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796122785; x=1796209185; bh=LR6K8ZJkCo
	9Q5/vzUPj/WJzXaNq7FCn58IsYvX2UMJU=; b=P0VJQk276JWrD/4WVioPdwbxrp
	geDx8yjJLkogecOqmxmmJJBNmowDN1i+WyoOU5IfrB2HnFxNC9nnkP8FNhBhYUv8
	Prr35AlxMeWGg6qdhcjSvl8knX/WAhfY365wNaXtJNSgGqrtPmtgMZe/i2p4MMrX
	IzmcTwQIdE+Nx7jO/kMscN5D+IwQ+9vfZb6BJG3/v0PttAzE7bgvltohNTxIvCga
	RmQq6b2KkdT9J9FutyJPm/phu1p1ILiBzJigFLZR9AQtCtr/yWrz8SPP6Jq+EcDU
	hKAx0xuc1N4V4c2/tLvOv8WIYcYR7yrF7J0TBZ4NGHO4yBLKRmoV7cvbpkQQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796122785; x=1796209185; bh=LR6K8ZJkCo9Q5/vzUPj/WJzXaNq7FCn58Is
	YvX2UMJU=; b=cFbZhCwMHI960F2JHcu3AwooGyU1fV+nlMAjBipsBTluNc2Few+
	aeVSRXE7Hov3lD3cvxOSNddLtywf3IDXXz3gLJT11692QmtINRxlNThMEATG9Rt0
	f/7YAoELCt5KfibYiU7p8ak0VWYoFajmHlMxdEGOi1YjrEDl1squVUIAVSQfgTNT
	8h2aljfzEv0CuAubA92WXnrRBu4/QInh9HQUfrQPBxLA+3p2MMZnlikK+LUCtG6X
	Y+U0bO6KGjtUweHtTrSYgWKPCZYhwpZ+aaHzI+3HV683NSi4teAbObeJHCsVJOFA
	IY4/S0c7fILciWI5nHbZg86l1QiapV55u7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796122785; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YxHa4yOGX7om6XwPsiuT8T5aE1vxt9q625eXDhwwrEzuTo2
	GcezvrcZrWvaHSNVI64sxXVSGHnbNgunP20ON/BvO26LPHqSteqKr9k/TF3fmX/a
	atjk/IM7iOwUTVFNzCMp4X3XbJocTjZVnXGqSz6X5IjwQGJpY28mOd8yIIvEYvA1
	4YV6gNT7ACwV96WZWvUOtv9RO+lUO4/iEaa1wz1t+NApFFd+xiyiw1lmyRD6SxJo
	/m5xZS4u449AN/2YcFGy9FJ1xEkkwK/OyhO1mXR7Hr1VMqlzU2HZzjeoGqYN0XE3
	0Ihe+1D5gzdWD37BrGoARXalhFeqI3enrZCZxrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PEvkJkI4hGAzLKXfNuaXzSEulY7YVWCqGCA+q+bviME=:o/T0Qc7+O7Nk/TDUfOwnOpPlOhjWXnXTpWp1gow6+Ns=;
X-ME-Sender: <xms:oagOa0k2dJJ8Xme0arvSNf4CM7PxbRlfig7--xdjzMYbhb-4EFVZDQ>
    <xme:oagOa51SIPYCzlc8KP1DT69ubYkAud6dbU7HboB231CH7fyTGL8kaEovX7fKKiIVx
    Gipu_9ZVO7Qg-FOjwHDkNqSaNI3J0jJ5ge-eej8Ha0SAtA0XpqxsQ>
X-ME-Received: <xmr:oagOawQxAVnOXmCQC6DfowjlfH3Y4mhVEOH3gqRBoBkr7-rHFOQjUolbjRBv9ZZZnHHJlA>
X-ME-Proxy-Cause: dmFkZTF8wXwk/aQHFQ87xsh5rmBr9aIk73So6J9gVS9/DEkmBYUVzCunOLWPgjyQfpRVDL
    dwrBNKZ9cQTF4XCQivnTHQWD9g6VxwqgEJBC36vCYGqPhYHAq153AFleVHjfbMXEbFOJuK
    jMqhQmKogezsyghnGGHiPTKgiT3Qh+Crqp8XIEJGTv1Q2kzRphRQnpktP1OjTHAcJCVDVW
    1V/gk4wXBWaC+xU9gmVlFrSgQrRvUSRXL8mMV1xaf+Y4E8c8++7XowyU0+8shZIT/M7XeY
    LiHK+kat14ncoyojapNYKo1D+0FtWYM9W/Tzswu+RO7GJA6WPEZOzfyuP0QhKox5n285ss
    /I3RP7XbpQErgMPn6x0gsObT8Fl/d7RQHx8p0Cyt0UFMRmDlWNU7Y2fFC6+oo7BtBz7Ghg
    K0lC5q0U01pXdkwH0U5rS2Q+PmZcMyhaCwuU4tWDZiDiSsw3WXHEXQHahDxgnDml+500lk
    TqtYHBcgHbT2aEeaNaJTL+CGhV/eI5+SHKVd2eK6dSqe+ibYJFJJXl87EmlFdLYza42xXk
    GMXJ7irJLiYoK1pTIaze1tLBbJHCu905GncnQIQvbL6/F50QhPI2ZTgBOghWLdem4VL3R5
    1xuDe73RXWtg3Wyic24C1F8sqMR+ToUjvruAZnCgU6gGz1Axtwkk/s1Vas4Q
X-ME-Proxy: <xmx:oagOa7u_FccjBXxYA8P3JCEfWtcPF-VYJd6twYm05WZG6TCjlHzUkQ>
    <xmx:oagOa1YiryI-sR6TXNMKUwEbFxdwV7USa5_eyTiYxknP7CxPWquwOA>
    <xmx:oagOawvOSvYt2E8OnPkXWUzXsq6BkMpwNDdq73sJowMuO437J_TodQ>
    <xmx:oagOa3FPsGorUNxS7OLgd4PScjsmIacV42NKh4vnM4RHNsT9JFUBGA>
    <xmx:oagOa9WtP06QlZoYNr2k-PzujAriSK91QxTuDj1UIoq0Ij-xLlUmdun5>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 05:59:45 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f6c76fc2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 10:59:44 +0000 (UTC)
Date: Tue, 1 Dec 2026 11:59:41 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 5/5] builtin/multi-pack-index: de-globalize options
 handling
Message-ID: <aw6onR6DqUkKJmzY@pks.im>
References: <cover.1796075503.git.jltobler@gmail.com>
 <d8ac438101939336c17481b18ab8f3636aaabbd5.1796075503.git.jltobler@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d8ac438101939336c17481b18ab8f3636aaabbd5.1796075503.git.jltobler@gmail.com>

On Mon, Nov 30, 2026 at 03:55:01PM -0600, Justin Tobler wrote:
> diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
> index d3881aee6a11..eb5c77456b33 100644
> --- a/builtin/multi-pack-index.c
> +++ b/builtin/multi-pack-index.c
> @@ -214,6 +216,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
>  
>  		string_list_clear(&packs, 0);
>  		free(opts.refs_snapshot);
> +		free(opts.object_dir);
>  
>  		return ret;
>  
> @@ -223,6 +226,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
>  			      opts.refs_snapshot, opts.flags);
>  
>  	free(opts.refs_snapshot);
> +	free(opts.object_dir);
>  	return ret;
>  }

Okay. Now that the options aren't global anymore we of course have to
free everything they reference. It would have been nice though to unify
the logic a bit, either by introducing a common return path or by
introducing a function that releases the memory held on to by `opts`. Or
both.

> @@ -404,8 +424,5 @@ int cmd_multi_pack_index(int argc,
>  	argc = parse_options(argc, argv, prefix, options,
>  			     builtin_multi_pack_index_usage, 0);
>  
> -	res = fn(argc, argv, prefix, repo);
> -
> -	free(opts.object_dir);
> -	return res;
> +	return fn(argc, argv, prefix, repo);

Ah, no, not quite. We did free it, but in the global function. Quite
ugly, so good that we're getting rid of this now.

Thanks!

Patrick
