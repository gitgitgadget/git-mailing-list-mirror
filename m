Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482486;
	b=l3NBwtE1KAFNjjBhLUUrOhZv0lhUPXcj1vkea8d6DjCw7hlyh+w7p9RYZlrOyKvNRdyB
	 Hd28x/wDPoBEb3lCPiz6QtzSWrTwTMIWBXjbUeuCqneJr2KxersKCJzzhAJZHOe6U2aIp
	 OlCc39m1V0H9ZfFDLrCuDSX/o1rb6bNHy+aUgJsm363ASU33P5iYUa7yhcTGiAeHln8L/
	 ogahy0+xzJdiytUGAiaOoXh8gf2wosvO9Hpl2w0p1/A/RSh975CmdxlAmj3dx1Ox8ngtb
	 e8zY1bNAVsrhdmTkJWZoLiL4wLM1o2EU9asTqQNl7P65BgkqiDeEmBcXzzLAZBV4MUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=nKQRUqb7uBuO/cqcUr58DNFgIvPEj9Dhr3Wy3TJYX9U=;
	b=XOx9q1g/umsW1k2IV3oFRZ+vHenwTqoaWSQ7+YamQG06AJV78UQSnfngfRHEhCmfAERt
	 ZmGsEqM/4f3MyK+sQwyDuDokOT+p/o1HuaA8EP/4zgpzlg4dkXqLO+grXQHWp/7A5lp39
	 sBy6DDa6pglmVpv0FWEMLiOd0G8OvkyM3nrNO/W3ifsrH8HRRr2Q45yPY6MJeWvhQcugO
	 B/L90Ui30U8YPRm8Re/SPlUdf8faYqmsPOzkH0MLor6biDah/JZbk+6jXuBPRK9nCazTk
	 L4ZlcarqBtMeyE1OLy1JkLaBvqgFswC+acFuoMkJsJ80U9IWxoFb6Ta3bvwEYZ9sglg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UgQiAaNa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zP6r+zDg;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DEF606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 04:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58DEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UgQiAaNa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zP6r+zDg
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 9E6801D000DA
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 23:41:25 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 23:41:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797482485; x=1797568885; bh=nKQRUqb7uB
	uO/cqcUr58DNFgIvPEj9Dhr3Wy3TJYX9U=; b=UgQiAaNarbek4GqyQyD5FDYL5C
	QD9NZ1lg5go4G7XdmTIOXuCGwyZN3CCBApmaexR8IDYaVUcY7XN/Vkr0kNp67rtl
	Y2CR09hT5a6E9L5vadeK1Gf/2ojZiD1+js0hBDZiIBciU+qKT9z924LPYTqA68bq
	yk6ZwVjWSqCyIY1UXoftJ2Y1LgKT1MLN2uNLY8Nc/J33DS3NIJPTqLMtB8ZCZWtb
	CSEVZv7JHTLBZmZfcQ44p0k9c8guqK2rS/QkroaoVO5AmL7dSrJO+0ywV7Z++Fn+
	CkZKLBXDrG/EgeRvi9wbTsgmGtLgHtdhIUSRoJS/8tFsgj7GMZlwqDR4g/Lw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797482485; x=1797568885; bh=nKQRUqb7uBuO/cqcUr58DNFgIvPEj9Dhr3W
	y3TJYX9U=; b=zP6r+zDgL8zxuQr+xZEULfgEgsYxW+cg2u0l3YI/UMw4B2x/ROp
	iQ7X2m/5XqHBHamIgVxCb+PuJcAf3Q6z38+B8CYZQ0gvruUbfzTW/e7CETeGiEld
	4sYNc0rMKU23aV+TDVjmTbaf8NZ3eotoSw87MIP5YAzPqNjSAu45TP9LUgVVUxcz
	Ol/jVCFMTn8RBGWKuyItVc2A0j+CGh+XsmhbzgFdhFPPXfjbCkQ+Gekt/OmxfIH5
	RDyIYhu7rOTkV2fev9EiE1ZB1IbrvDK6kiNOlDMGrLrj9wCMovkSaOXJbYzUtjKs
	2trpVrHs77t5IVF2KvWr8GTykRrOI9rpjoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797482485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ASkZukS35itpwxzHUaCTcEnzpqfPBEKejRJ+FSdBUdlCMxW
	x8bqnyrs/LxCvzXi9tcKodCiHu8wXYceQaTSv62FcgJigH3FzcZyG79gZ/FJ8QI5
	23ugTnHE7v2P7lvYo+G6wi56MEdrHlwf4aGoC9x4LtfOVHtXsc0HN2qU5Bns9Vw2
	7G8+EQYUkZcPfOjSyH2ukqMYUXcodVY7xD3883IEo44zT/LGmqUIgOsCuI8WNdzW
	Q7U0SJiTimGQz5MM90q8a9mgVfuvmWcllMRrkOCdpFNOj6Awuto4pnJlV9QHaosB
	82G57ConkAk1/zkz2wE/xEn5fHLJ8g3+SRwrrLw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ZLyZrobT9RqcHJeOZoNQXu+NJZEMB6o65K3ZTMMRyvc=:k17kdbSyK9SKpPKLwDOBYDrMr1r+/2HI/V2xwFms+hM=;
X-ME-Sender: <xms:9Wcja5DHLXDq0vFo9Nq-h04ohjSWEiq6Y1x8hrlR1qimA_UCVX4JIQ>
    <xme:9Wcja5xcV7zJ-8K9cn7Bd2Dr5QtuMTLPPB0vC9D2MTPU2TlhqkUwUTirkWtDKKSRV
    ENeDouU0-DynNKUNuKi2djdUntyuUWmflM9HZsVQBiJiUAEXWXfFWk>
X-ME-Received: <xmr:9Wcja21yekGAQV9wA7jDIWUBGIIfqecS8C-JdbWYyXGdz8780Evxr-kFEEDi-pCKLkSSBLb3wRNn4ysq_VXVbExlPIjjVHAh_A>
X-ME-Proxy-Cause: dmFkZTEGmLP3WIxF/YnptqCBtibAmXfDPittAkOX/nLHE8jzW6bLFPjOUTcqfnF9kjCW97
    Skzu400u6qeV1F7VLVSc6TBgUMyaK49nRfLde3QdHo+FXmF7ulcHPpgnPkeMP1n4ImxOwo
    S5zR3WEeCXpe3gxfXqUCpUFuypCWai8sW6xDwbB1xxhkpMc5xM7NwdFYJ3nQk0VaR2FX+b
    4Gx5f7w01elbDZme9W99S8qFI1k/XOpc54YWCqVzF2BvbkM6Xro1YNcS+m0tZwRppYxymk
    BXvebxWE9Klv4INZMogM+1UT7R2aexVlA7Y9y4/qCOuAsYZkRDOgyXRptAqQyp9fbQWtYt
    CY8GM7j0jWIe416gxixFjim//7099ILK+r88T2FYugn+Nz218J0yI0JY/NClCJHkm4OAjr
    CnoUgLhKbMYfRuyLcNn8Q4RW2rPi8IFRJRWqa7yxIz7mJ1Y7MvI1YC4riRPEAggKyP04zM
    /8mcFUhvgWXizZDnGi1skeL0NdgFL14h69QCeS2DcD5rqSFhijRxZ0Ov1S1MAEsHy7avmr
    +ku2kM+uPtSaV/vPZjteHTghikfIFQS014GwshI6Ac4NyUzSNP1G+OE51CYxVQrcBLPcRk
    zlPdqUFDlyzfQjAE9eCrGalU2w+R6ouFyyoxgNpVKrNrkkycDY/aE7I6zFSA
X-ME-Proxy: <xmx:9Wcja5wUHHXUwumZK22i8wIOVltDsG_Rh6Js97KYljQdaxXMlB1AUQ>
    <xmx:9Wcja9HC_aYAtMBvQZwYl_9w2QtLmcIncUZPZ9QUN_8HCfkVmhTYAA>
    <xmx:9Wcja8YYDUAM4iiWfRLCLW2nj0Yxz36zRSarUya1G9FQifHNEKVKxQ>
    <xmx:9Wcja_DLNwhm781JXfC-fXS41dsQQEeJqlp8wqTplWObK8xFZPCAug>
    <xmx:9Wcja8aNIpoOMBimQNNOIxr4Up15K-1CW7AIEYpGt7Hw_eUTXAUyBF3u>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 23:41:24 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Elia Pinto
 <gitter.spiros@gmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 3/3] gitdatamodel: clarify Linux NAME_MAX limit phrasing
In-Reply-To: <b7a22e3ac0bd6de2eff7934b330761e007bdb46f.1797244413.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 14 Dec 2026
	10:33:32 +0000")
References: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
	<b7a22e3ac0bd6de2eff7934b330761e007bdb46f.1797244413.git.gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 13:41:23 +0900
Message-ID: <xmqqcxr0tt70.fsf@gitster.g>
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

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> POSIX defines NAME_MAX (with a smaller minimum in _POSIX_NAME_MAX),
> while 255 bytes is Linux's limit. Clarify the wording accordingly.
>
> Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
> ---
>  Documentation/gitdatamodel.adoc | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/gitdatamodel.adoc b/Documentation/gitdatamodel.adoc
> index 713a284d98..1a60f0e69b 100644
> --- a/Documentation/gitdatamodel.adoc
> +++ b/Documentation/gitdatamodel.adoc
> @@ -89,8 +89,9 @@ tree::
>     no fixed limit on the filename length, but such names are not portable
>     across all systems: the `largePathname` check of linkgit:git-fsck[1]
>     warns about names longer than 4096 bytes by default, and operating
> -   systems impose lower limits (POSIX `NAME_MAX` is 255 bytes on Linux,
> -   and Windows limits full paths to 260 characters by default).
> +   systems impose lower limits (Linux limits a filename to 255 bytes
> +   via `NAME_MAX`, and Windows limits full paths to 260 characters by
> +   default).
>  2. The *file type*, which must be one of these five types:
>    - *regular file*
>    - *executable file*

Separating POSIX's definition of NAME_MAX from Linux's 255-byte value
is a helpful clarification, as the old phrasing could suggest that POSIX
itself mandates 255 bytes, which is outright wrong.

Saying "Linux limits a filename to 255 bytes via `NAME_MAX`" reads
slightly as if NAME_MAX were the enforcement mechanism rather than the
constant reporting the limit; "(on Linux, `NAME_MAX` is 255 bytes, and
Windows limits full paths to 260 characters by default)" might read a
bit more naturally.

Either way, the new text removes the ambiguity and keeps the list
indentation and line wrapping intact.

