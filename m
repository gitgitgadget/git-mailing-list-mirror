Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339067;
	b=K6A0FfDi8V47nThACfkJ2iFeuZeYLyKx5b6Bzmy0p0M5RYACNWpUT1RH4LfWWJa7bo5f
	 m9IR8zp9utvVwIZXaD1rWuq92hwoaTAUSLXOilSnbmwigzn0clfCId/6lJyCC1gOCHS13
	 zGPI0ylynY58PidP0UQhwekh7KH0yAnL2QxMjIUfboPcD7Q5i1xmUF/pyAR0LPPWmBmdK
	 tZ5aid2DdH5XqgAsg6SweLOeNW+KY9NvYQFksYrrIat7aOurLlBGW4LppCTEz/ifmOZa8
	 +aA405M3KKbsVl1SXwKypLITWIp8cTwWDz9nR1xa3DRDJJHBRy6F8RWTX6kkmljOWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339067;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qx1ugSck2jdccT5HLl/0ugK+eEeIQHYBgQ/vPy1sELQ=;
	b=Ieqnk+xhMN0YnXP9yHoc4zD4INs721IdmOcN9O0ghnvcXXCcs83sYz2QWP0JWposf7bc
	 AAiP/ErU7bkHE+152MHmp8/1wavyrq7W2/47FmaGOXctSJhGHTL6PDEmpqvpVboNTAgMT
	 LyO2zBDULO83dh9FtoGgZr0uaXWZZhy+rPiBpWKDOM9flcQ+mHEIxvlkKDXxr2S7xGRAw
	 CwsCgE0vLuKFhwGaUSXBuP2hEb/MhQH06VkZ0sy/jMV+xLCz2hAcRTT4TuyTez2NIALSj
	 d6dC12AdqKA+/lHI7YClqCNk2kOf2dxXEIF2ZFrw7/6hUeWnDzv9Mb2dnulAaz1cyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=nLxNRMrH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YlsPtwfe;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A632606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A632606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=nLxNRMrH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YlsPtwfe
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6BF8F7A00D3
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:51:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 07:51:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797339065;
	 x=1797425465; bh=qx1ugSck2jdccT5HLl/0ugK+eEeIQHYBgQ/vPy1sELQ=; b=
	nLxNRMrH08HfxUf0dcpHxAs72aqdptlymM1ZPVjdyzEbN6RLhvhp8BOf0Zb+vfcp
	iqNA7oWF2xXkzV35QJiczfd39CufUeMCWkOAbB2UyLJ/bCM7HItrJer+C6eBjRrB
	KuIWYoTEAahq13QjDukbxE2ancTm0vGwly3pg9WF5uTSo0m876cS5eDJifa+m6zp
	IkjBolzRmULkZcly7xySaNTGBro5RUQlIUTmo1xsPEwMo/Wdc3fzeEoW1onjL15Y
	3N5p8ieQTYpF3AKYorhQgYpoAYPh0t55pjvr1ODmMNvv8EoAE5DrJjKYvHLZH01t
	8cVepsyhXOX1BMxQM+rmFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797339065; x=
	1797425465; bh=qx1ugSck2jdccT5HLl/0ugK+eEeIQHYBgQ/vPy1sELQ=; b=Y
	lsPtwfe+DRFXziyEqRR7WExCnwRYgu/Tkutua4FxlnhKORPnoorF/D7CgVR0hRZq
	O54UkN8nroChWjE8cgKm1ngkSbb6ouJVib0zyvW4146DFk58Wb0vNHIyMu7fYiys
	l+CPZKNCAo7zBVRA//h9x0mZUTMl7gDfxiFXKB2akJN7homHYJ3dzkx3gmu7E0qd
	ldQ7wvOLenaUJlS5mpa36Djl/jWgVUUPkMDcDiMlZQ4X6p0XF9YDWFOqdrfJgaaT
	+Zpsp3w47+omKsphYaL/n6z2Bk1uZRq+Nne1ydNaFtthUt2kPkTCKuVqEPfZwn0b
	wgmDIEjY+MERUh0AkOyog==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797339065; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WpmCAsafT3aa1Gi9qpJmwbjTZniSsbOO0vZT3+Fmo5AxXN9
	lI2pyO4j537gQ1mOr/Gr62TxVc7bh9I0zrcJ6ct+yIHoUfNH35VuLdFioREyAnau
	m6RZLG9f4AGxLRxEaa6/WKqB71/MjiEhKGwWbkZEc7QgQ/BU34Q4B2sLF1IzBhRW
	/EfOanlFM4rdCysxT0OkKHpf+w0xA0qbn6o4dy5ZrXB7TXAQLZNb5M/RexcOfKhN
	iboKFVdv2ap2gVjZFJc+nC3rOOMUeRfO5bSWv7wfwdJXKgR0/rAEavd8ukN6Mff4
	1dFNFSATSRRZIji9yxt5g1jdJl15uuBbQQqQYyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7mJYn8MKeOdRcDxBqsYzPBcu4BCUWCrpciBNFQWwKWA=:sbSliLU2ntebXtY4pNj7OOuAnI0ylOOeFOB7RXBL0xM=;
X-ME-Sender: <xms:uTcha2zRxw7QfaoDhzBJ3k6cjSQFwpveY6tqB7n3aMWcdfY1g-c7bg>
    <xme:uTcha0g3mYdT_pKj4UaWCQiP-EVg_YVRHy002mvPmM4UoiNiyaclVVzxY5bQEP7G5
    x4_tzxBfp3RTjEwoLpILc-qYYWgeKQZ9lHrlJwJhKHQW-4CehA9Dg>
X-ME-Received: <xmr:uTcha6kVi7Xfwxxc27looddeme66MRlYgYGwpqYBM6vSRCExlsaWm7vF2GTWcc_qsclOlw>
X-ME-Proxy-Cause: dmFkZTEQNhIZwi8d8Mn/Y5DJiscF6ctsSlqUc4hrhZaPocbOtkrLWBgz5PVkvRqatxSAYN
    J/MJ8WotZtxj5zxCfFu1Cw24hqNgX7DoLtHulR363hqrwq3iE0ysz+iSjysn8ldaAroiyW
    ZDMXIdSNuGSi+kGKUanEi6RNmbXmNXfWW80DM2tOZV1uJ1JGxvB3pwEcOsGcojyeQ7HY3g
    VSCK2AaC5UXoRjUZbeSQFkXng3poj1hyiIQQ4AjWxqt0fiHrtSmIM7omYomM8NWFLVeY9q
    U/ldZN7CuKX5YxWsmGcKGws+l5PRQBgh3eiLpG5tVWjFAvU71KPexhB/KpP+eY7GOjKCrR
    FuvVdHDqtQ8Au7yNtjniZgi5lrFEnyxUIcaS+yZnL7b3g8omacCCKQh2nk0quiXlfxV42r
    8f+UaoPyKjRCpbKuL6p3HI5FweqUFlLDTRpDA5hOLKA6u0J78YCapXhbPE84Ez9eDl85Mb
    HGEmR/M1eCMSnl4Qc7VM61FSJ6jD8vOomkSOolkzx96sZLIu/KSqKZrOxdRwtzgynSWGxj
    rfHsmiTiOk0C9UxmnyrZicGQtRw9cRHp6rcufWtCb/ZEXL0okgzwvQhJpgxgFdX5QLUx7d
    I6JYMGf0Mmx4TXQqdPjxyTZchsazAo58i4ormFCw3pFbo/F8KwMlas14nRRw
X-ME-Proxy: <xmx:uTchayh9KVZi_FjueMtoyTFEj7m0E-rVZ1lOrj2RuboN9AC2ynY8Bw>
    <xmx:uTcha20OsU5v7UABC2wOpqJ5O_v8tlcJez_2fVP6cLdrZrs0UULUhA>
    <xmx:uTchazJyIrlqJ1DEN5F_x4G_Pak3YLsb-VrUzNOQ2aQp9oQrlokJqQ>
    <xmx:uTcha-zmNdzfb0jzfyQ-avoWy_M_qIyQQa5XAVI_pPAeuR7hQEJEcw>
    <xmx:uTcha8ZOMJqSL5bBkrDPtvp8ty1TpnBhxxSB9fOMkmLO6oSg8KjXNOGh>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:51:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3b91119b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 12:51:02 +0000 (UTC)
Date: Tue, 15 Dec 2026 13:50:57 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Subject: Re: [PATCH 2/3] t5324: demonstrate wrong parent edges after merging
 layers
Message-ID: <ayE3sYtJUYmd3KV3@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>
 <ayEFwNmbhxNDbbS0@pks.im>
 <xmqqy09q3eab.fsf@gitster.g>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <xmqqy09q3eab.fsf@gitster.g>

On Tue, Dec 15, 2026 at 09:43:24PM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > On Mon, Dec 14, 2026 at 04:14:26PM +0000, Patrick Lühne via GitGitGadget wrote:
> >> From: =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>
> >> 
> >> When git commit-graph write --split merges a layer that lists a commit
> >
> > Nit: using backticks to quote the whole command would make this a tiny
> > bit easier to read.
> 
> A pair of some kind of quote surrounding the command line is very much
> appreciated, but we humans do not read Markdown in bare form, so I do
> not see the point of using `backticks`.  
> 
>     When 'git commit-graph write --split' merges a layer that ...
> 
> is sufficiently clear, and I suspect a single quote is slightly easier
> to type than a backquote on various layout of keyboards.

I don't particularly care whether it's backticks, single quotes or
double quotes. But having some form of quoting would help :)

Patrick
