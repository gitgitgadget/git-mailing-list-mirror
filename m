Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683965;
	b=Umw87G+UmRBuo/GJZW+VNuQ2QHnsyqO+ldbLywCkvTShZcGnmbe+4/5FRKPMs+fJZGx6
	 lrjOB09hAZhO5AOdU3VTLdmiIkQDgKU6f0zR5YXngGS/AuI43++cYpkg3c9rLPwAIf9sZ
	 wGav/+K3zSShL/f8Hy0yaoSOFZfcfLOArudxJofltdISpW4QPPY/YOnRbL4l57eDViJrJ
	 QrR5dS7Az/Vt8hV4128qS0Y+sCblqgIILKi76W/FsSxya3IedQfVj+Qs2hvze0yAc2HNk
	 BBJusg46ir0tSr4/5nxuMM3nw7xTGNjLmuq+q4f4BjuFORWmp+lfuh9vFwFbtrlAyag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1HxXelLhb/F7DI5cIIKcq15D2MxAGM85kR6npYhJokI=;
	b=TE9A2Iz/CdyNMkI9ZC4do7yMqoFaDwdIz6f9Yt8veqgqH0u4vlTsZMsI0lqMu8ExkW73
	 UHHR2eMz9iQMzJ2FDvs+3g5JJO87QTGTgoei+xHiHECgR+YFuTcSmlA6xgBa6hnyxnHyH
	 XLPgdeTlSJ2yBPnmj8qI86ouM/6Zw3DIMW0ls9vDZrcTDdyV177A1L7QTzDzLCXh1B3oO
	 pYOkksDu34A+MpZ/BW2lFo3HM7wpP1PgUUCWu7xl00XyhgOT6CO0t+QQBwXq/ha66BMZe
	 336hURvFJ2oY66m7EmtSxJgTNoPmhDZv2/Os0mH2YmEdFL5s2MiBeIqhyRO9mrokwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfdwLoAS;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4CC606A686
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 22:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4CC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfdwLoAS
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ad047710aso2277938eaf.3
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 14:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683964; x=1797288764; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1HxXelLhb/F7DI5cIIKcq15D2MxAGM85kR6npYhJokI=;
        b=nfdwLoASu0OBRtRpJGUVf1ciRSZj61iw93fNIuPCyUVgoYS6wIcgT5MUwnfbpNhfQA
         NFz71nH2dhx4i7/n9ciYWX+trnqRM7iXzS90TpsOnwx2CNIqvoVZXT/Z3hdTJgnbZgpV
         RYCJxh9dQ1vZOkitRAN2is2oZSBbo/z6Sp6scF0taXxc7vwn8fsdpBDveAFbfGeKU6Ch
         PZU4K+jfjwBQo1YXd8mCQwb30wox7Dv4r0Vxd4uaZPDBr2mcDR2CK8R+xzzy8miuGoAx
         af3g4fckDb9eAqPUroUwRnbd9J/YsHHDxAE9nH2OdfYZo5hJRu2T9qpr96wKExjiec93
         Pxuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683964; x=1797288764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1HxXelLhb/F7DI5cIIKcq15D2MxAGM85kR6npYhJokI=;
        b=p+h+Jh1n5u1gGKh3QJZgoKh8EnQAlJks9f7inPaNfZFa/cF1Wjgdh1NRmKoWZnjObM
         RocVJuiA8EQgo9jPeG3cfDdvy3z7KFedEiKX9x9tVg0eyOTDh3RVJ6jga0WPa6f4H5m2
         KsQXOvEqw0dZRZ+7lFNNJEycARyzKs5n844Evx+shoo4gXKok6XZ+MLL4N0TkRKPF/Xn
         b6GoZIXlyGATMTJ+f6QR+DuP74iqU80BlYsJ5tXq6DP/nholvwbvtQn8YdKQAwO3EG+c
         k0ueEwYvg6v1yj9r+E9mROn33W3a33A9yKg+AXgy2lkDZt0+M7x4cEQZp/rpB8ZBPGJJ
         PN7g==
X-Gm-Message-State: APuU4Z+4/njaePippkbKgF+Wni6iL66tIo/UC5UiqSDYDwozvE0+r+NL
	rnEyvIBP8buZ+xLgFqmzdg0rQUQWyn8zwVUamOHYJDZugx2HTPxyPCIN
X-Gm-Gg: AZFdTZeLxcx5p9OB/DDLB3wzAkmSDpIJ7rMDlgUc83MMV0u62FYxEgtdTru3oVgvIqb
	2pjgKZ2rMr8vhQHQ2Ppmcsjd5k+Dh2Hz2cufdXrgX8qFbxklba5sxIH/m0jTnGFjW07RARpvKVi
	0N826WBTGVzMmTx18rEqPjMmbVO8cL4OprULH3Pl3DAo9iL6nPsFEMb9yTc0H0xxzmk46k7fkVL
	i3Lo9fFS1Z2L2PyzfSKar+UQEwRROePA6nFsnoqh261H89UuETikoAcqeAhxqcTY1B+A5dy4Oxn
	5o//toavKx9a2cVUUOFNe/sxoTPLNR/dV7g/fz7aUatV41yXMOjozcZugAczoKAIyYr7jI9yIpz
	yflO7wXPx7x/96eUuQ8Z1dsDLaMGcFLlxYAMW+mHyX6Q6nOXg3858v8azlToWNjpEqyzJDZF3Ch
	6wDji3DqCkwAqnF0lKbhcOA45U5vqjxjiUu9XT23ykPq1rtO4rk5JzOrCqkAWN0Y2sJVYHD+zmF
	mFO5kQQGY/2QWCfFrw6ZAWjKljCiLm3KZm0gSdI0SdO3rS50gtP79US6eGIqPLoO12T5hyR3BRd
	u9zF0L/4B6/jR2fes9ZuAAryKdBLg22AbHLiYSdLKPyo2nxitgi+
X-Received: by 2002:a05:6820:809:b0:71a:f211:9547 with SMTP id 006d021491bc7-71bf1ad57dbmr10784032eaf.4.1796683964067;
        Mon, 07 Dec 2026 14:52:44 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef137524sm11213543eaf.11.2026.12.07.14.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:52:43 -0800 (PST)
Date: Mon, 7 Dec 2026 16:52:40 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 2/9] t/helper: report number of layers in "read-graph"
Message-ID: <axc2TOW7Jq2bhUKy@denethor>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
 <20261204-pks-odb-pluggable-commit-graphs-v3-2-85dafc8ce396@pks.im>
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
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-2-85dafc8ce396@pks.im>

On 26/12/04 07:53AM, Patrick Steinhardt wrote:
> We don't have an easy way to tell how many layers the loaded commit
> graph has. While it would typically match exactly the number of layers
> in the commit-graph-chain file, that's not always the case. For example,
> when some of the layers are corrupt then we'd only load valid layers.

Ok.

> Extend `test-tool read-graph` to report on the number of loaded layers
> so that we can test for this and expose this via `graph_read_expect ()`.
> Note that this also requires us to report on the "base_graphs" chunk, as
> otherwise the number of expected chunks would be off.

Sounds reasonable to extend to the tool to keep track of the loaded
layer count. That way we can more explitily validate the layers that got
loaded in a scenario where one of the layers is corrupt.

> Adapt tests to use the helper.
> 
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  t/helper/test-read-graph.c    |  9 +++++++++
>  t/lib-commit-graph.sh         | 17 ++++++++++++++---
>  t/t5324-split-commit-graph.sh | 37 +++++--------------------------------
>  3 files changed, 28 insertions(+), 35 deletions(-)
> 
> diff --git a/t/helper/test-read-graph.c b/t/helper/test-read-graph.c
> index 9642e55b8c0..5c1fa9f5596 100644
> --- a/t/helper/test-read-graph.c
> +++ b/t/helper/test-read-graph.c
> @@ -13,6 +13,12 @@
>  
>  static void dump_graph_info(struct commit_graph *graph)
>  {
> +	struct commit_graph *base;
> +	size_t layers = 1;
> +
> +	for (base = graph->base_graph; base; base = base->base_graph)
> +		layers++;
> +
>  	printf("header: %08x %d %d %d %d\n",
>  		ntohl(*(uint32_t*)graph->data),
>  		*(unsigned char*)(graph->data + 4),
> @@ -20,6 +26,7 @@ static void dump_graph_info(struct commit_graph *graph)
>  		*(unsigned char*)(graph->data + 6),
>  		*(unsigned char*)(graph->data + 7));
>  	printf("num_commits: %u\n", graph->num_commits);
> +	printf("layers: %"PRIuMAX"\n", (uintmax_t)layers);
>  	printf("chunks:");
>  
>  	if (graph->chunk_oid_fanout)
> @@ -28,6 +35,8 @@ static void dump_graph_info(struct commit_graph *graph)
>  		printf(" oid_lookup");
>  	if (graph->chunk_commit_data)
>  		printf(" commit_metadata");
> +	if (graph->chunk_base_graphs)
> +		printf(" base_graphs");
>  	if (graph->chunk_generation_data)
>  		printf(" generation_data");
>  	if (graph->chunk_generation_data_overflow)
> diff --git a/t/lib-commit-graph.sh b/t/lib-commit-graph.sh
> index d3963dc89ca..dade9d3ce59 100755
> --- a/t/lib-commit-graph.sh
> +++ b/t/lib-commit-graph.sh
> @@ -41,6 +41,7 @@ graph_read_expect() {
>  	DIR="."
>  	GENERATION_VERSION=2
>  	OPTIONS=
> +	LAYERS=1
>  	COMMITS=$1
>  	shift
>  
> @@ -52,8 +53,8 @@ graph_read_expect() {
>  			shift
>  			;;
>  		-c)
> -			OPTIONAL=" $2"
> -			NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
> +			OPTIONAL="$OPTIONAL $2"
> +			NUM_CHUNKS=$(($NUM_CHUNKS + $(echo "$2" | wc -w)))

Ok, now we append the optional chunks. I assume this is so the order of
the positional arguments doesn't cause issues. Looks good.

>  			shift
>  			;;
>  		-v)
> @@ -64,6 +65,15 @@ graph_read_expect() {
>  			OPTIONS=" $2"
>  			shift
>  			;;
> +		-l)
> +			LAYERS="$2"
> +			if test "$2" -gt 1
> +			then
> +				OPTIONAL=" base_graphs$OPTIONAL"
> +				NUM_CHUNKS=$(($NUM_CHUNKS + 1))
> +			fi
> +			shift
> +			;;

Here is the new option to specify the number of expected layers. IIUC,
the "base_graphs" chunk is only expected when there is more than one
layer which would make sense.

I suppose if a caller also specified a "base_graphs" chunk via the -c
option, that could cause some issues, but that is probably just a minor
quirk.

The rest of this patch looks good.

-Justin
