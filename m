Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791598;
	b=EjSID6eQtZSQcVlGM3AR1yJincuwGq5XWd+JGbWjZfBWFe9tmW3AljrZETGDxC18pS0L
	 kwq2QYxLb38iugbHoIpluU8nWF6naPxTnGdiMJi8XhKtvUW1lHVzzazudhELJilrBS2l3
	 ZEwbF97Y5uB1t0SO7JUetfsmm6GAKGWQs7MiODMIYofOrEaS1ZuXJIY7fhrHutdPhY1M7
	 IOOGpPh3U+d3gdA7ChCT042mO0e9EQwyJ0sMNAEWcehbic0YbNRkxfb6VdJCit9gIx6P7
	 iODUdt7NQfl7+L4TDUm7iPlS8dV6iS0I4nCUlSf1o9PA3L12o6acJ1vEN+pG0anvLsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791598;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UdBlcNWMjc9n3zA+MtqYIrAZ02yRXS/wEa3USMZLsF0=;
	b=k/CgutFQl00Vv+SjJ9g6Yx3lzzOgiC/RHuesIZXk/J/L4lQo4k19IVtY0ANT7dVoDcpr
	 Cb7XKrT5zoJpZnrHi8+NhKwD7babyHsX+hGsEBKANRg+xIl6BQPzjadppcM/LrrTuITfQ
	 GGjfa4NE2bCDtrerXtqRJ/2G5B7qQXuQ4g4iDQFpv6vcT7DYuxuldI15Ukn/PfZKI3K1h
	 qVKQoHg8Il8vkIJw3cqDAMwYlE9sTBkz7txaCCzeVtjrCgsQ011plARMFvlpfdDXhNQ04
	 da4extshd48hA4RDEtwqljekiY+m3n/5qGUErAmVF7cCH0KjxuQIzXFVGykuMRrrzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=j0HuPFcA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pCHPe5Bf;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687B3606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 687B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=j0HuPFcA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pCHPe5Bf
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 397C1EC01AF
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 23:46:37 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 23:46:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796791597;
	 x=1796877997; bh=UdBlcNWMjc9n3zA+MtqYIrAZ02yRXS/wEa3USMZLsF0=; b=
	j0HuPFcAWwaSxxVcpQRdIdEZId9+MQWP3Hjpov0jUFXwNW1cAvLnfzqtB+o/lFbM
	vgDyiIwIbmlA2NH1XZ7iB9vCD9k1qQk80UoSf+wNnW109t8xrMUPSeXT664ra/ZX
	4r2igkAcOPTzsLLIljDh1wcx/aa+l4nQAacl9bRF3COnIQLVaihVW0CPlF9nK08C
	xIazn+CMIXOmFASIvT0+c64FotNW7W7wtTJc/Mz4i/q4W/ufyV5h1H+h99ri2ghC
	LR0XN/UK99EplsL5YzGsnbES+HzxCqM0F1/oSvSGqFu0oo0oktL/3SE8DNMOIrMn
	f0U1VAzlHctThtfk/FoOnw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796791597; x=
	1796877997; bh=UdBlcNWMjc9n3zA+MtqYIrAZ02yRXS/wEa3USMZLsF0=; b=p
	CHPe5BfzfahjAZX/E5R4o2aBSYIQ4h1AWUtNkoAnV/vV9pZ8NPOpN/ZiSCGGlqQn
	FoSC3KXnl6Mx65kFGBVteIu3/lXd1+Dm78A1UCf634XWAYsMCFak7ARWGwYslpLa
	ZSxfJKC895G+mg7RL7FTvfqLkmVRTGv83iBvk4L/q+/QTfriKPZVFkc7bXeuSp2g
	NyKVpSw32go8Xv9/VHlRiOLV67puizn8urqmlbzpr6kf8kGHAx0PaOGBUtX29yho
	j8pAE2pbzhDcWUZau41Clm0pofcMYTXM0V0/tvtIvW3IKD7Kl1pi53JdmgRMSUXl
	zhU6gVSzrwcZlSHMZOMdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796791597; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:f9RPdCq/d4qPhf4K2ahmwh8Pexz79nQjIjdLdvcRWEBcVwJ
	lqD2GVxmY/IROmkx4ccK/erdesSg/zIark/2X0GQzxjnrvx51QJU720/AH6kF9Vq
	BQajtV+R54RTEY3/MakNYTYThHi8NMpxxeLzeBLkooOecFN5ttY3ZUNT1aD6OVPY
	toFz03k8VOS5HZcMz+P/Gs+rOTsHku70G0R6dmscozgKgdmHhYftznwonbmfXSLL
	IszVXutey/dXjwUwPRIJGSqhOM/AiPDsny7LpI9WiNuGtWxkZAwrTHgof1pcD31x
	cxrCLQIOPNyMA2NMUA2vSwyFq7AIw/bSJNk/CiA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:owEOwuWfJ0hQS2Zph13WXbj62QU29Lg85/MfZXuUWA0=:4EBDzMPs5BpaCdzJ/CVqo6bqq652HAsjkhgZWioZiZA=;
X-ME-Sender: <xms:Ld0Ya7BsY2iagZH6Qlo_Ot-aaCrHo4LOGBqvYlaLBbZmtzwPEx1HEg>
    <xme:Ld0Ya4gnavsXWkaSv1sDud14XEELJbep0o-T5ooWtXAq9W5vZs9i_r6heIfcco8Lg
    dx_wEqJ3E9kSqy-vZR8CfNocizo-XBp2j-2VnQj1EIyi2mTtU6bmA>
X-ME-Received: <xmr:Ld0Ya7kSATtWaeXoHeF9j90cL4PVgtiC2ibeTPTZNsldJAGHigpwar7rH8gybDtVlO397IQHPXNYBJvWOuBn-45kvGi-y7F0osig>
X-ME-Proxy-Cause: dmFkZTGDw4emG7P0jSP3NY7BX0D9/fByhDuZnLi0q4rrOm7Vyg5WCSKgA1LWXkTilyf5MT
    YOT7xxUxxQsGRNv20JIzcoqldPTadmxc/Lzd6bxTeV6ezKbtwBQBsGmEbkaEkerCuWcHoF
    JCBzNnOcaQqVl3gHECBJYorAqf+PR23jStymijhTfHP6Znc39T0kkPvRjsxE2T1lMeuhkr
    2XydwZ0drW/kk2eXJZMlgIJToEnqUtEUnkv1pEnU+sR0A8Lrf6Pok0fXmYL/lWRXzckUDL
    xCvy7NEvhXFUQ0jJb7FUqcBNTaV9FPNROb9Wf9OxG9NyoQrupoxEiNSdN5yvuhySiNqNQ1
    1DHIwX+sskeK0PbCJ4TzOjD/BIKKLtWrd74z/Vb9A3lQLNLYow2GVaNSZ2M14cCRxUDlqc
    TRRULVGlc7TjLyK82EmwoYz3a7Cllmbx9gF8REVs+ZGqZl5kgjIJ3eE6oPo7gZb7bb1Kjc
    Y6ckAOwM3D3Br1FiO/7JhRS5wYNQzA4kFqGe5c0OoKPENe9OENczd6qQUKhiQnVLTmiLMs
    beBMO0CUkyorsc+ciKVBOuIXTFcvAWKKm8E2y60A2NDX9e+BlmC2OrhlTSnYBnuNh7+Ll8
    3gklqX88wiGMCJrAt5CGaJbqiY1ucAyHTvqI9QUYwo87+We4WV1PN6Bykudw
X-ME-Proxy: <xmx:Ld0Ya8o8859xI_TgBf_XhA2g9fMNfccl3A9BZu_eAUdEWtNjIu12Pw>
    <xmx:Ld0Ya8GTp4bOhs2noPuR2o_3gryW6MUuyXSfQ9iR0BprEAqtlyxOUg>
    <xmx:Ld0Yawydm8Zvw5ueZIrM8oBhzS9sk5sYldyVY8W24gLBlt_ZAtpPXw>
    <xmx:Ld0Ya5q5VRbwBdfr7XoctrVHKug2KcU4o3XOzrefU3UUmyGzh5LD5g>
    <xmx:Ld0Ya2kJP3FuZDoclEPjlOfiloq39YUoeSIvZvWtgYib6GU_AVEJR61q>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 23:46:36 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v2 1/4] doc: apply synopsis style conversion with git-svn
In-Reply-To: <55175c4b155c4f865ad9feaa044c9e836eaac044.1796588791.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 06 Dec 2026
	20:26:28 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
	<55175c4b155c4f865ad9feaa044c9e836eaac044.1796588791.git.gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 13:46:35 +0900
Message-ID: <xmqqjyljuklw.fsf@gitster.g>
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

> -'fetch'::
> +`fetch`::
>  	Fetch unfetched revisions from the Subversion remote we are
>  	tracking.  The name of the [svn-remote "..."] section in the
> -	$GIT_DIR/config file may be specified as an optional
> +	`$GIT_DIR/config` file may be specified as an optional
>  	command-line argument.
>  +
>  This automatically updates the rev_map if needed (see
> -'$GIT_DIR/svn/\**/.rev_map.*' in the <<FILES,FILES>> section below for details).
> +`$GIT_DIR/svn/\**/.rev_map.*` in the <<FILES,FILES>> section below for details).

Don't we need to lose the backslash before "**", as this path string is
now inside a pair of backquotes?  [PATCH 2/4] has this change:

+`svn-remote.<name>.noMetadata`::
+	Remove the `git-svn-id:` lines at the end of every commit.
++
+This option can only be used for one-shot imports as `git svn`
+will not be able to fetch again without metadata. Additionally,
+if you lose your `$GIT_DIR/svn/**/.rev_map.*` files, `git svn` will not
+be able to rebuild them.
...
-`svn-remote.<name>.noMetadata`::
-	Remove the `git-svn-id:` lines at the end of every commit.
-+
-This option can only be used for one-shot imports as `git svn`
-will not be able to fetch again without metadata. Additionally,
-if you lose your `$GIT_DIR/svn/\**/.rev_map.*` files, `git svn` will not
-be able to rebuild them.

which moved the block around, the literals were already using backquotes
around them and the quoting style did not change, yet "**/.rev_map.*"
lost a backslash before it.

>  +
> -[verse]
> -config key: svn-remote.<name>.ignore-refs
> +config key: `svn-remote.<name>.ignore-refs`
>  +
>  If the ignore-refs configuration key is set, and the command-line
>  option is also given, both regular expressions will be used.

This entry lost [verse] in front, but is it intended?

This query

    $ git grep -B2 '^config key:' Documentation/git-svn.adoc

produces 13 blocks of hits on master and all of them look like

    [verse]
    config key: svn.fooBar

After applying this series, we have the same 13 blocks of hits, and most
of them look like

    [verse]
    config key: `svn.fooBar`

but svn-remote.<name>.ignore-refs, svn-remote.<name>.ignore-paths, and
svn-remote.<name>.include-paths lost [verse] while they are also
consistently inside a pair of backquotes now.
