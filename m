Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110060;
	b=nTGwb42IfVvVzS1jkIGbJIZXAXAoeXpCnbiY70t51B0YW/F3YS/kfw+ofAljgZhMbWAP
	 +bUDq5TMsj8qom+yWFGVfWk4N1ksbG4gZbNt/sAbW00j4SiNCNmaD8LP0IVedCLOlS5nr
	 43XvQYwQd0jnn4KeywWaGqT2r27n+iUpViHBzilyAXT9Uden4xatoYzYlj5DOUpxOdgUb
	 GFKZSF1I7HfwfPxHIWnGBQl7XPFh59cqPAu5jUOWeve4VK11e7G9PL+ZYa/C82bxMM+i1
	 4pPeOXUjc2lLppyNkW3weAWNAk3wESyG4gehnD3QCIacnDByKlU7VvhBjj7KIR30MIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110060;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wJHr302BSHIUREYvbc36ouNUDTUndHf1HdonouHfvJY=;
	b=sBopBfRlbZsaVfTDlCS/eTJb9muuyacjufktlI7vqOKPnQ7ojIft//BFpSY+1HVRXWoo
	 utnsH5AURV0kwXiGGMZoiYTsrinMqnBIw32ULRo1fIExjQr6UzJeEbT9NPSomYX3U3HKQ
	 aKs8Lab5OBZAXV3jbqNbFVOVoKtDN4SSNWi82rR06OYRHrSxhc+ebpoez4szaUXw8LMCA
	 bHFL88Y1KV8+KpFa7MITJWXsO4GbnvXZT8ZSdPqYYYuIQ4IWqHHKjyXPNaTJdS49RgaOm
	 PFLL5wuZuewkueg/Q5U6i3zDrVhcA2jfBh3bSKGoOm32twcjwQPcXxUSRCsQmEYG8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=oYJt+dqJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hF0iPbVc;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E909606A680
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 07:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E909606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=oYJt+dqJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hF0iPbVc
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A0F4B7A05AA
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 02:27:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 02:27:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796110058; x=1796196458; bh=wJHr302BSH
	IUREYvbc36ouNUDTUndHf1HdonouHfvJY=; b=oYJt+dqJs4WYqV0QceM25r2wzx
	bT+D4w27fHqEf1tcr31w2JyAbXqASblbhcPoRIHXwBse30/YppIzPdHsYr5eyrJG
	qKGbxjiSJji1pAS1LqNRuXSWFcJQ5VMBbogR4FXqAygcQ2h5/zr7n4e3sBXd9LLV
	WmYZcXh2TpeDfTQYLe8Cr2GOjmdXNLtS2ytRmhA8g8O0oLFXn6gL8XLHdrBDRBrC
	nW0aO/iWw1OTe1zAi+KBdYVPYy4yfyrEnBUXdQlU6t7oOOHFbdVWXUp8S1H21lZ9
	4GWBx2EMIz7/Ibc4YJ0zLc0pdpMih/ZdTJQnWfBGHQXjA2OGnlRoSPp64n+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796110058; x=1796196458; bh=wJHr302BSHIUREYvbc36ouNUDTUndHf1Hdo
	nouHfvJY=; b=hF0iPbVcpPk4tmhc0WzB3JID3ds3UvpzLmYgawuQglrAFnViVmB
	THfQkbRWBwVwyD1hPAClE/CIpI1AYBpnyODkxdIjSWpCm8xktrLqDXUwLLWgCvmd
	YXanue/DJ7+Fx/oC/G8Uq1fWubKblzbOS+XYpgpVPwMWP0j4hAxpN945oZJcD32P
	maJgDba6J95zpiA3FxLcj3aekSioajHNFHBgdpWao3lPKj6vUdteyvET+a4iAQta
	u2JfXkODZCV6kmCjOl3hLolAJKd9um8JGKAZgzP4weG4Hak+zIhfXwZeDNyOC/Go
	80+kjpuK3UhRKPSCbX+nIT4YOitYpSwcr8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796110058; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:P0B+K7SBbHZ2HBDJIWLxMDI8DoDxHUbuF4PgjMe4euIOY2b
	3Neoi8m0ial3KZUtIjPAUxFv3sIKxg0fS1FJ7jUUW3rAQk0dUGKb9tTsLnEW7An1
	bIsvqVf1bk7Y8bRshxCZTEM1hzsMhJ0S08DuapXiCyC17TjNBygppCYUJpi0QNDN
	Tb8umHtoG4+PMA2G8IeajNEdzfVVdatgJnxeSRzuh/jDcJF+B5SbZtroRCSxRu5Q
	wHtpQgW3Q7gkYj8BVsWIk2ujOpYHkTV/ZxALypJa7lsbvd7KQttKzS69d1/2TjVP
	vMJBM9mXekMw7BX2hxMJc543hJ9S0dGwza3IHIg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bK7Y9FkynSOvl239rv2cckcuIt4jPUVbWsPAxNfaOV4=:uFd0h8S4Hes4R9lyGnLKd37mn1QNTRBOH+HPZkUuifs=;
X-ME-Sender: <xms:6XYOa3Fpn-zhFOzinUN1ozDzOXoQB99A0NFDnoRM8sPiwsFw2WW69Q>
    <xme:6XYOa4CsOCIC_YPEJGWjatmQ4y-wjTWP6VDChREB0WkuEZIFUcIjKqzwvqBLeaE9H
    TF6S3-i0ePoXS51YIpcmcRxybJ9CAwFskvMINbxAilhZpXyOT-XeY4>
X-ME-Received: <xmr:6XYOay_N38t9DI3l_2BNhBce2E2vQgx0fllL5-dqjPZUT3Cr22ktFhb_qL9PGSb6w1S8QQ>
X-ME-Proxy-Cause: dmFkZTEfRemmw5+xryaz52z+34e/cf3I4GqSoP/niTFXG2B7lr0NZlJruqVt+elj3s1vRg
    +EUINpUzwGCsnpLwHCxXvityEOoVWSt/p33nyaPB55XcRKWuYX/ll4Q4eW+uOEZs8orTCN
    s1NAIP+Gf6Fqr2XMS20w0o3roiALPesV7ybzgRq7HTQhzvEXGaoZvrKPK7A2JM2IhotLYm
    PkQgQjbl8mxD/2JlQQcDm/MZbHGoEi2vnOmDfLwlGXrnhwNpOrLrxMru4PMg/IhDiy/qW8
    Z+TQ7LsFToqJI0AIIoy3UIFBZlM6iZngUnbdFtLpW3q1I1xZpU5DATEFxXMYexDhhKOkBZ
    Yrsa8NiCbWtvzOu5Vti/XfM0rKKyuzxEXDIvnv4j9dyKJzU3U8HjV4YN50LDemdR+EjGz0
    x8/CLFXaLbwC8r9pP2sL5Tt0ZgbFmppGBAa2oKpiZjOa+PdUI/xVeSTZU5M1QEURGveD3p
    ll30Hc2kFaejcm8Nws5nioXiU5eYMLkBswqNfo1TWqMOh5IvoP/ilY92CULMsRsgSvrox3
    uttG0G6VJ/Mn/GSNhtHj7Ml6hYIE/rrQn8rb2pP4nhGYF23zMvxiXg6e5uKoTyUIav+LSe
    5peMkuL4I2e8Kl/OUv1kcAyUQkbf4+gVPcWyBsz499Imx7JsLDE7gRPi3LdQ
X-ME-Proxy: <xmx:6XYOa8AG5K0kVKV8pciurwKfgHSVll9lh1fV-f6leL9JvUsYWJGoxw>
    <xmx:6XYOa_QunQcf1dG2QvNWbk1aJ9G19kbOf6Q0Q4UdSQrfVMR2Gbr-CA>
    <xmx:6XYOa7tUPOa865Sfut7WFDIBaLLzDmP3zRpLwZOi3WxlZ8VgTnBhuw>
    <xmx:6XYOaz2MPJCvQ9CeO4s3jPIIFEvyUHLBdMxU6r5T83ixc1lzm1Sn3w>
    <xmx:6nYOa7XzB_GWLObWdR5ByXl3EipnXXL6xvFwuCZs_Depapn2meCY-gbG>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 02:27:36 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7ec37d0e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 07:27:35 +0000 (UTC)
Date: Tue, 1 Dec 2026 08:27:30 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Dominik Maier <dmnk@google.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Grant Moyer <dev@grantmoyer.com>,
	Michele Locati <michele@locati.it>, dmnk+artist@google.com
Subject: Re: [PATCH v2] filter-branch: check hex oids in state-branch map
Message-ID: <aw524rac0_Wez8m0@pks.im>
References: <xmqqmrqyqbq3.fsf@gitster.g>
 <20261130162211.3369007-1-dmnk@google.com>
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
In-Reply-To: <20261130162211.3369007-1-dmnk@google.com>

On Mon, Nov 30, 2026 at 05:22:11PM +0100, Dominik Maier wrote:
> diff --git a/git-filter-branch.sh b/git-filter-branch.sh
> index 9aa07be6e..fbf7882a7 100755
> --- a/git-filter-branch.sh
> +++ b/git-filter-branch.sh
> @@ -298,13 +298,23 @@ then
>  
>  		git show "$state_commit:filter.map" >"$tempdir"/filter-map ||
>  			die "Unable to load state from $state_branch:filter.map"
> -		while read line
> +		while IFS= read -r line
>  		do
>  			case "$line" in
>  			*:*)
>  				from_commit=${line%:*}
>  				to_commit=${line#*:}
> -				echo "$to_commit" >../map/"$from_commit";;
> +				case "$from_commit" in
> +				"" | *[!0-9a-f]*)

Nit, not blocking: it's rather uncustomary to have spaces around "|" in
our codebase.

> +					die "Unable to load state from $state_branch:filter.map"
> +					;;
> +				esac
> +				case "$to_commit" in
> +				*[!0-9a-f\ ]*)
> +					die "Unable to load state from $state_branch:filter.map"
> +					;;
> +				esac

Tiny nit, not blocking: this would be easier to read if there were some
blank lines around the case statements.

> +				printf '%s\n' "$to_commit" >../map/"$from_commit";;

Why do you convert this from an echo to a printf?

Thanks!

Patrick
