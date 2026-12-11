Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977575;
	b=La1uZW6PJHqHuc5ivdeREEX9Ok/hcYh6QFIqPCxJ6fKTOWskBnK4Z8pkC2b3Onw5Dtmw
	 UR9ujG66m41eY5jPoE9u24dfQ1twEzmEkKg0yxLTYOoIj2Y247wXQThXkbfT0w+Rlj7zI
	 z3PFSVOG0lv6b2kQdBKwQvX/7kn9orqwf61GsDNZbE/YupoZD0pYeNCWLwaTy/4CXL5jB
	 jxHE/Ep4OKMWwMKzUCt3FzVAjKEZ9QzumjAXULrtjfUY+e6jpXug+qdIcI3bq6MR7s1Eh
	 vOnomOusE0/42QLcWm0GJhk5JvGORdNUKdoRrcdBYU+KP6Mw+KqBmsWckuxsvVOXY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977575;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QUgpz81SDZo+tQRTo/YgmJo+Tj6BsyXpKCesoA0v8zg=;
	b=Oz0BsqCkmdrZtF5JcQd/e9YMGR5uZLZeZqzEbCxMc0iyh4F1XRBx2MFToiEhuDjfZ7jD
	 XQq4QwYrs/dOGd3DlrePT4G7H1BjQr/FlkG011pws5ZfaOAIz2vtrE2xfIBOSgv5r3Lgf
	 4yx1e0kn6xq5j3ELbcqZF64ovprIYwRpbG+XG6CIhmgIV5RaOTMZn3b0ZzeeWbuY5HOEj
	 f03MEr9/QKGHItg/6Nnf6cx5yWDR5zIuk1P28MCuZ/OA0QMQd6b+CTJLtwuZm+ze4tkHQ
	 B8FbDkMMm04ZJalXlLhV+wGA8c8x5L9Ymy8Xy/PKlANg3xflOduXcY8lIpfnUDMrsew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VMcdvXLc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EMbjoiat;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE8A606A32D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 08:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VMcdvXLc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EMbjoiat
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 62CCDEC033F
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:26:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Fri, 11 Dec 2026 03:26:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796977574; x=1797063974; bh=QUgpz81SDZ
	o+tQRTo/YgmJo+Tj6BsyXpKCesoA0v8zg=; b=VMcdvXLc7CIl4qHiWiBOnlQoUX
	TbZ7bIaYf9B/7VETVDgoUPzMIeKJV0SxE9r13bkd8EC4BtYnvjeka1LEVNRvJ62F
	Dz+HWdTiDHHjP1deb5Sj5EPSNmPqfWAudCgKhtXGLIedr0c82rkCA46gKj1lcLUP
	HkI/VXpAHAlIXu66AewwUwR55PI/SKInBsBrcKX+Thcz3FxmpSRQHIs/FZ7pbtMF
	QLPbQSN8PFqDlLc0xqTVl07rPYoic7/jH9aRxLnXS/3yCcLegIkBsWn+8dnj8M1i
	kiYVCU0BTc7wPeeSptOO7RTs1uInAVvM+o1urgBXzMl5zGUtsaIIlM4LudDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796977574; x=1797063974; bh=QUgpz81SDZo+tQRTo/YgmJo+Tj6BsyXpKCe
	soA0v8zg=; b=EMbjoiat3O+/DhWNAznGQV9Ftv+ZdVr1ii9b2FTXmD1CEskOn0v
	Zl5PfW7jPlbX+PXj89AgWl5UsV6+MQybde+Glq5eVdBV1ANOjCHVOub6OEuD/wzO
	UUz4dOPQlgdZI38akMQcfbgARwUS9Y/Yup/vR0wU1Mpq3e4fDcZcOTlTE1r55FFc
	UBElCgLsK5k8KynJVKB4RYxLigkzrq0EMnqHcGX2Zh/nwwjL0g1P0wCjN8Z1MaCP
	KrIQausGJSDqNlZ7dSWj5dN6sjAmQeOUaemHBxUoO8FoEoGTufE6d5B+av+Fo1kH
	0I7hFodS5S1GaEwJMM8IuAb2sxOg3PEWlAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796977574; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:qch+pAYNcSub/Ig25B/dlRGqY1h22buMfcecznQMyyr2rnq
	aPFq/oALkW1m7bZQRYsbhIYt+r29MUC6ZQCd4QMWMdfwrAbY1ezy36llniG/p/JX
	CZYBnyNbjeBtwpp4Y0B4ToOw4Iuy2cIGwWae7Axdxpd9J1Mvywo8KTfuG7B0c1bt
	FbMrSERs3sqs9XnL4nPy9k75s5wBMTw3vSK3Ne8g1JJyC4ACfz2b0mqGsNPDngqQ
	Oz4tNxVkR8goSDt7Secr6Bq0Y2Mtj4BYWhkeCcCRXR5nmOwz7mJH0zUcgYgsnmjn
	71nh3PjFrOTthY3uCdVsniUecxd4mPMszYUyQsA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:99/j0F58N+uAzCR9MFnJO7HBEY58bZPrPxKLzXI+TXc=:QgRDjqUgQOwyDIecoaEc+IfK90pMZMjHm4D/+MOQiQs=;
X-ME-Sender: <xms:prMba_PqMZQxKF98fWiOdbDqJRKoBOE8pLtyac_AcLUQiM5xeKVQxw>
    <xme:prMbaw1CiF9Osd0Ee5mSXvLUzPfwPUf-Hzzr67K5SMjge92VyrlxTf2IyvynTSxzH
    bCZzJVaOgdzLKyGgA-ITrazokQkIZ_zkZ6knQoU8T-zGHP8wfySx4A>
X-ME-Received: <xmr:prMba2lgauWQYXrL0vOpoOE0CCOcL6hv47Y5qH6Bj-BtTFjLKG3SvA>
X-ME-Proxy-Cause: dmFkZTFCuSbn2ge6v9cG+lO/y0nLfyMyJomeE50i+oWKEi7znVSJ3Lx+NU9T7dXhSj4jm3
    vzuWAEX1IYhSJqK2Ay/STR2p/pSS2Mgy66Fn+PwuadX/D+acTN7IVhf4C8q7ERLEYAWszA
    wbxvP8ogyIVWnK8pvdP/DuZT7UILNcT4P06DkkI32dhrH0JtFi+oAtFJqXfmeh/dajc5g6
    AjY0pvyikNAjbpKU7NQK1mY6v2QoJhLajhKiH2eXI7N3xxPxOsMnl11lFHI5rdVhS0YUuX
    QpINhKdxySgwSO+8REpwvqz/bahxQOqdFiBir0vwlJ8UEkyTP4HFtG5XwyJ69b+20AwlUw
    VXsKZkEMNON7a3jU/FwGjL5vi1RoivACBoJOMDi9cNtBbZ+HgHw+yUbD46DM7h4urhG9s2
    FRZ43nJHvt8YR6Zoy90Ww3w2cNRRznH3eGReWzBEXpBYhJnLIiRIETGwzXgxLpDmPR3KMG
    1eBFnYEPSgYBVjxgxqGuIjvb53o6KZS5FVDX/f4KkIg4DxwbyQgneUt+s4fzdbvpj8+a8t
    xASZSHPClml8X8jrOx1XkAtSGgLpID+DW0HQ1x8EQ3QckFuIXSFo1Wikk0Rx03yhP/hlBg
    civDSRDyuhAP9IQBLVu6Kr9zYLWrjqXPiWmneN/gKJQA8bzTByuxrLXf+cYg
X-ME-Proxy: <xmx:prMba_WMVrUqw6H83hKwA3nxrJD9lbvljy4i7BwtZ0UEIxg3iu0GUg>
    <xmx:prMba0vfb5X4AHJVTpwa3haW-7Qycsgq33E-0vZN9tjN7Nztn4aNJw>
    <xmx:prMba6bOXwqilrBRnA32C4dhWiqfSXZQwGqzvx8hjstJDV3yyJeiRA>
    <xmx:prMba7VotUlWpYasuoDKN63evzSxFc3N4X3P1MGI3Uc1qWQxD2UfOg>
    <xmx:prMba7NYhBxbbhYXADHy37KGaoPX9E2deDN3aNq2Ruqe_vdN2kxZ-_2z>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 03:26:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 491a3dd6 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 08:26:11 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:26:07 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 1/4] parse-options: add OPT_JOBS()
Message-ID: <axuzn2wyOznasIuC@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261210143938.1453845-1-agab0323@gmail.com>
 <20261210143938.1453845-2-agab0323@gmail.com>
 <axrDhIrBgtqSUD1k@pks.im>
 <20261210172001.9910-1-agab0323@gmail.com>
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
In-Reply-To: <20261210172001.9910-1-agab0323@gmail.com>

On Thu, Dec 10, 2026 at 10:50:01PM +0530, Abhishek Agarwal wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> >> +`OPT_JOBS(short, long, &int_var, description)`::
> >
> > Options like `OPT_VERBOSE()` use hardcoded short and long names. Should
> > we do the same for `OPT_JOBS()`? At least it seems like all current
> > users pass the same short and long names.
> 
> Good point, all three callers use -j and --jobs. I will turn it into
> OPT__JOBS(var, h), like OPT__VERBOSE(), in v3.
> 
> >> +	Introduce an option for a number of parallel jobs. The argument must
> >> +	be a non-negative integer that fits into an `int`, and may include a
> >> +	suffix of 'k', 'm' or 'g' like for `OPT_INTEGER`.
> >
> > Does it really make sense to support those suffixes here? As a user I
> > wouldn't ever expect that "--jobs=1g" works.
> 
> No, I do not think it does. I only kept them because these options use
> OPT_INTEGER() today, so "--jobs=1k" works now and gives 1024 jobs. I
> doubt anyone relies on that, so I will drop the suffixes in v3 and
> mention it in the commit message.

Yeah, makes sense.

> >> +	The value is put
> >> +	into `int_var`, and `--no-<long>` sets it to 0. As negative values
> >> +	are rejected, a negative initial value of `int_var` can be used to
> >> +	tell that the option was not given.
> >
> > It's a bit curious that "--no-jobs" sets it to 0. I would have expected
> > it to set it to 1, which essentially means "don't use threads".
> 
> I agree that 1 would be less surprising. I kept 0 because that is what
> "--no-jobs" does today: OPT_INTEGER() sets 0 for it, and fetch has
> turned 0 into the number of CPUs since c39952b925 (fetch: choose a
> sensible default with --jobs=0 again, 2023-02-20). With Git 2.56.0,
> "git fetch --multiple --no-jobs" already runs up to 8 tasks at once on
> my laptop, which has 8 CPUs. Junio's suggestion in [1] also had
> "--no-jobs" set 0.
> 
> Making it 1 would change what "--no-jobs" does today for clone, fetch
> and "submodule update". I am happy to do that in v3 and say so in the
> commit messages, if Junio is OK with it. Junio, what do you think?

I'm not Junio, but I would bet that the answer is simply that nobody
really thought this through. It's just way too surprising that
"--no-jobs" means "all the jobs" for anybody to have designed it this
way.

So I would claim it's a plain bug that we should fix while at it, and
ideally also document properly.

Patrick
