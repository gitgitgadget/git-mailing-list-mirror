Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839887;
	b=231xGuA0QAbQpTGXpwoqfItJGqCARhBOF5xTSeQlHTYEINGovoeZgpM2jZqgi3Z+PJCa
	 7yOhFGbYT7xyRvTAMFM4zj2rIqEL4KVIOkOEvQK0FVqHWBtdREGzQ24+087mUqG9X86vA
	 3Fuk6tNMKBZlPyVG/qgOBjkQQ7gayVINy8Plg03/6I55hAm6qfgrfTNNNpzL+nbOaLNlr
	 6c//HJTGeJb+/0VdRlH0Y4AMSLnPLtugaz+kkhCBUAT/nidoM1VyD/fLyc2aPexYlBwht
	 niBbmdPMZX86ukGTLoGWBU6sMQQbx+Oyt2Ih9pyhAyT28OopCJMKy8TwPZBWsElLOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=hBM6MU+4I+l/7aXRiAYWDjrdejTsMz0HrQyRVEDy+Aw=;
	b=IJteIye3BYQTtLgYz49/UCH4K9BLFBAMwgNDyx/HTP6mnoQKDe2h5lk67QQVnKabjxp5
	 Z9IbgmImw2kAS9qh5T3D/JYnAfJoN3u2uVQSgETAgriLFtqNHiq764bc3djbRmWKoGo5T
	 TGgLCSBSs6S+b/xhPzG0Bc7mxvLhqj9AohTsGpUswxsBGufETyV6vEOzksoObd+lyZP+e
	 IDosat2ivTB5JveEh2YaNyuBCrlX6NphD7V6bed7YptK1GeZNi2ypWLzQv3FDShz5UrFJ
	 FXgdwc6meLqug5u8OJNszVDWpj0bsW5WH2buOWcPFoW2v6abVZiek3SxPepfZyet4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PdPmyZ5E;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qs4spyd5;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122CD606A336
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PdPmyZ5E;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qs4spyd5
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 4AF05EC0592
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:58:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 02:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797839885; x=1797926285; bh=hBM6MU+4I+
	l/7aXRiAYWDjrdejTsMz0HrQyRVEDy+Aw=; b=PdPmyZ5EEmzpR2LUZSQmd3+Zua
	GhhojOAGz9+0kHQ9ViyQUnXRJsBPFDfb5hajJD0DG5m0z61l42MhGf0K37U5leUE
	BgS4YKiU7AgVTnqBTzVvEq1SC/I6n5IYT4Y/MBJ1bskqSHOZteccicNOb+l2iJjv
	U9L8Z3YQzrNVcWytGr1ecJYoqlnnaUTXYtj8255nW25YW5VkupYJDVYoSBhhsqFv
	6lEDDIe1K52f5w8GMdb1BDWdRLUcqCfbYsCEnciGe0fLpUBKrukYxIF3djxwdW5s
	ae16Vf+HBOZWajsPw6Hnx2E1k7c7cIPbPZB8eBRlaRpnp3dX3OhqRMp1/wpg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797839885; x=1797926285; bh=hBM6MU+4I+l/7aXRiAYWDjrdejTsMz0HrQy
	RVEDy+Aw=; b=qs4spyd5CFkdgl19ylWlcyXKizzsUc8NPzhzDm73fTKIA4pbyJ+
	Sc7IFji/e/lep4Vwboz1nRQgW6QRK2lL0YP2ssqXuRbEt+kZREksQ0LAKUTv5lmk
	IATYGlL1GnId8WXyXGGgzyuTBrNnXb3OFRyrtoxX7oe3WQD1SQVgQTCiS4hpCZk6
	sAQHdC/MHSmaiS8R9340nyCxB+AQKDf7LdPu/8X8wObzID0FDR3IjbxLXtSwO3FN
	yT359CDRkcKoQAUx6wwUmiIWGssGu7jjSe3e0mZBvMOSECrU1Lh4+FXPRekFS7u5
	8TcRSrRP/mPI9mN1vy8nDgzNOPRxJ8A6QgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797839885; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LA3Y9g2SSzqMijhF7v6LgEyf7uyCNcUOW7z8NBtuj6WKkMR
	9Q1oCJFW8DXTRLPw/b4pkU5GyOL2p4kNu6TZBgZNlERiBgrklWhNH+MmXehdogqz
	zKOdq3ZHT07PqnjBkTbKp6C+sBgJ8ODH22MZyUBVglCdPNEDWB6kAc9PHuI5FjrD
	G4LjDeFFbmPgY4MVXuFSguNGn+WaCKdBEb+3+BpHJXE+oaeZ1QNBLN6wampGJCZ1
	R4Nlkzxen1w/oqENNoUWF1owY3GNgQJenXsgyLMoAQZHBA/IE0OLKkeTwpXNtF2w
	xN69QUxta6XKmkO8xd+/Bp6spckcLtdiJCqCkbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:tXPe8LgMP0u/Wr4i8X4Kx8sC5ojdOIiUsChtj5XYOBU=:PXfQazkxY1xTr9bAMMC7GtOWoyhJoXnPAH3NDsQmUT8=;
X-ME-Sender: <xms:Ddwoa1FNICwaSpJm-v5fL7vQOMkcDN5RQlKhxqO6aCyaMnSbfNAwqA>
    <xme:DdwoaxOYEG-QybU5jpYWwP8TYTnytL59oZCJr7DbzDsoM8gg0ax94soUSjRLJL9T0
    h4rS4H4sH0CijcmqYt4n0uMdP2lSLXO6MgE-flOI68tPXJnxny3m5o>
X-ME-Received: <xmr:Ddwoa_dkSIEKTkyza8Yg2ygHZd9GawDAqN3MxucjB6Y5SCt6xLFM80Sj3JExDwPt6EhNZqEEeyF08cN9QH7oh2TI-wL3u3I3kA>
X-ME-Proxy-Cause: dmFkZTFUF2J2JyRytJBFLL88LxhWxoh/Uv7DOq2NcMhJqARbKeby6c5Z65n95kaTXhyyz8
    dQaiUhPxe/Y6Pi6T7uFRmStZQFiM30V3/BNNfTJaHhq+9kw9eXZ0fQhY8fuWKPmlAwVD6L
    X/4ZKrBT4o/2v+tmpRtOrjhIHIB+RuTNOJu3mf6GIsV9HBhKRIv+E0dalqG2V/x7IzHJ3Q
    IxauUF9tOfmrvxDRazbkC5R0P+Bz7G08wmAiUR6oAMo6BJP88ua0o5e90rg1nPL9H4LyS4
    W8KZTnbkGehGs/osTkjOIpe1aBcB2pFGGSc9vbysRInPqsA6aP/PKEitLPgkJy0POEV1lM
    yV/VSrVa1m2IKMZwqxpyfecyl3D2XRfgDBGG2QVFkITp0Tz7xzWcO691oSeX1Bkz9R/4x0
    kQ47nC+h5hCQh6XM/RlXxA1Unx//BubLntMqdneVFKbgNGqDm5o++L3QFcrmeT1G1WcyBn
    LztBIr2qrEar+wxlQ2PGny1cnvJnyvWprytWFQfC9hfpl+cEeudw56y4yFKGxX2zOkH24L
    db4fXj3ZoeK/eek2SZGVadoswAXWQypooUsx583sNgmVlHk+VZk9bAx1HvKdOWK68KPfJ+
    Zts18yv8GFG4qYbsZabXW3r/9OvvDK61hXb61b65gceK3wuPKvFE4bAMokHw
X-ME-Proxy: <xmx:Ddwoa2sR3uE0lisXg_kE8YP1drJDKnZA_yCNLoLV5A-2ZbpLn_7CWg>
    <xmx:Ddwoa4lJ7bzzHb6TnwQ5Nb_IlCLmJCt52MvunxUVGnIXxSU_1JKRhA>
    <xmx:Ddwoawy_YT0L-BoAy8rz4YSqzL93PRtOKKtza3HzsVglXar2y_QMDw>
    <xmx:DdwoayNojNFKxyXrx-qTzpmyWa__4FRIou5ZIP9Hx3-gY8nfK61MoQ>
    <xmx:DdwoazKp2EPhrc_K--vc_mwciGasb0JU1TNiE61hXvhpGGp9CSnmWviD>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 02:58:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  "D. Ben Knoble" <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v6 1/4] submodule: share repository-aware URL resolution
In-Reply-To: <35d9d09ebea6fa065b8266dcd87bf71f44594458.1796389090.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Fri, 04 Dec 2026
	12:58:07 +0000")
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
	<35d9d09ebea6fa065b8266dcd87bf71f44594458.1796389090.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 16:58:03 +0900
Message-ID: <xmqq4ic7f4l0.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> diff --git a/submodule.c b/submodule.c
> index a74d1925aa..c8d95538d0 100644
> --- a/submodule.c
> +++ b/submodule.c
> @@ -292,6 +292,51 @@ int is_submodule_active(struct repository *repo, const char *path)
>  	return is_tree_submodule_active(repo, null_oid(the_hash_algo), path);
>  }
>  
> +char *resolve_submodule_url(struct repository *repo, const char *url,
> +			    const char *up_path, int quiet)
> +{
> +	char *remoteurl, *resolved_url;
> +	const char *remote;
> +	struct strbuf remotesb = STRBUF_INIT;
> +
> +	if (!starts_with_dot_dot_slash(url) && !starts_with_dot_slash(url))
> +		return xstrdup(url);
> +
> +	remote = repo_default_remote(repo);
> +	strbuf_addf(&remotesb, "remote.%s.url", remote);
> +	if (repo_config_get_string(repo, remotesb.buf, &remoteurl)) {
> +		if (!quiet)
> +			warning(_("could not look up configuration '%s'. "
> +				  "Assuming this repository is its own "
> +				  "authoritative upstream."),
> +				remotesb.buf);
> +		remoteurl = repo->worktree ? xstrdup(repo->worktree) : xgetcwd();
> +	}
> +	resolved_url = relative_url(remoteurl, url, up_path);

It avoids unnecessary config and HEAD lookups to return early for
non-relative URLs before calling repo_default_remote().  And falling
back to the '.worktree' member of 'repo' when present makes resolution
independent of the current working directory.

All existing callers in builtin/submodule--helper.c are updated to pass
the_repository, and submodule.h documents the non-NULL/non-empty
preconditions and caller ownership.  Looking good.

