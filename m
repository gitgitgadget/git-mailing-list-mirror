Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338525;
	b=RVy4RzqTy+uo9b9H2q/t0xsNutb7rhDwtOniT3enBCSDS3Inl+/KKiTjtPe4arqjtGt2
	 51ZHMgSmPGstpPVSERiFh8okJpT4C5bGMpgi1pytci+Yq7/EmFcH+q6/7Ic1xIG2LtR9A
	 E0rFVDcxTJYybkZityDJEJ2972rd48UzLi8nY/UkkqTCwfjwQdR1H4X47Th9Hm93eQ3RN
	 hTGKcGk8KJvWmhWisUxSarjw4Y7+2PELpBfTfFgvyf5tv/FbgIVTTfELVGoikGBNK8s22
	 MZIch4+vf+R327AJzg7B82NRprQ9W6wPVQ2y4AdrFSjyFfNRv9IeqsTR8F81wxhBIWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338525;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6fEh/G8Uo/lqil6qDjJ5SeUI9QZurMsb+20l65csvHg=;
	b=YQeqFn9VOVSzuIOaKfJT+JZrMLltRg26Bjr8bD7iyxvDcHLwMJnTGiV5P+yJxFflg7Qa
	 36yhhHLqlEl5cbXEWuXfeaFhUnUW7dv2XfoFhwdOJvyQNnoK423WrZt1iwFcRV+lN2U5/
	 y1GdF+mNAdcloLtJLtWOKokRM9z+cZ1yn1UiwoyODR7sYCDcYUBQrSEVZEKbrxZnDe9+v
	 yo1gMoHqlml+A79p0z+52AOZnOcu9LxlF98Bf2wKE4zrBV0pyVyX0/Mm6hWvu3gcUYQTk
	 0tSd7t+dVxEZ/Bz2YemRp0GEx9uVT89gODNJvi9Bx7HOJjXsDBMSTO6cvbKf3876CoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=driO3FGa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kfZGq8Sm;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E01E606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E01E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=driO3FGa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kfZGq8Sm
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 9EE7D7A00CA
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:42:03 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 07:42:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797338523; x=1797424923; bh=6fEh/G8Uo/
	lqil6qDjJ5SeUI9QZurMsb+20l65csvHg=; b=driO3FGa9nIIJMZYej19pS5+dF
	cwaOo6FwMSuPX7LbX5yP7Ubz5Ckb3gWyQmG0B6D+JUaifnWKNCS1DUyUbXEp9Ual
	+XZXCL330kCMtUgym2YsGMYcvYYLQkjAe30BBITdFB0ge3NdyzOgSQNoud8JgFiN
	eGRWgF6vOWVeMQNA3WSFWUG+TzYwa9Cg0UZdVhq/lnvB0GAEQwvQbnObqNa8w+Rl
	JDo3wc4MtvXLSDWbWlKvc09/4zMRW5yksk3OcK0yvbXwBpAUNqbZZnhURe5LL9Dv
	Ay+tB0Z0SNzMMvt6a1cZHiWr7LfouSnU1wgPUKtsZrvgKX12o2kEyhLQ7W1g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797338523; x=1797424923; bh=6fEh/G8Uo/lqil6qDjJ5SeUI9QZurMsb+20
	l65csvHg=; b=kfZGq8Sm7RunsrN8AipyikUYhM+BhYk143uOdOBGBk0BQbnFzzI
	layt80Tilsf2fg3m/gZio0sHbu6QiwsFYnLXOLHSlDB/YOCeAX+gBo8kXcLF3CFS
	Mr5M3cjHpaAotd+NZ14fsDu9PsgfdrZOlEcpm1s7//HRRWfQnkn0MFy5qzBVS9V8
	NlXafnUmI67vt+g0henlmLrX6lViu8dR8LwGfvHAigzIy0vO14bBZ/xIjl/E9uke
	1ooghvxWS8P2xZrfy+9GYpakF6NK4Ix81IGVEE0fN8Al2fzz+eK/VD2yI9oCGkYU
	Dm0pEgrq5cLAEJ/ZatehD29sw9WbT4pOFKA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797338523; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:a8oxOOVJAsJaryhCz7RCvea1U4ZGbjUSDpNLo3qB4Uhcyj5
	/W/CKMhEwe3XuUNB0/XlXXPJLkQSpRRLr0hfYU4FWbkfuJc6bnM290sX3W2HeyzN
	GeaDWTIqhfBleE0aGmjCBl48GJ31T4NJGgOVFkiea+k4bnQ2hs+m7SMx8rTeIsVt
	cjQago2Hhg/dPkeXC15cxOjygyMepzJ3Eddt+majXu8J17Z3nBIOv4at8yug0poR
	u8UDC/dbxs614Z/WJ+sK7l5EHDFsb49YFz4qAaDLDo3U0MkVbITmZ9AkqN52HWze
	lRvXpsbGlRYEQAhTD9NXIDf0TQN8WSph6vmtd2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oyZRQJvx8CpDZnP9DlYxT9sRiEUOLhymCRPOxJnlY5k=:kdYmUR6KJrs9ZQjBZqYCEztnHpRGAN6DuEKEPn+A+n4=;
X-ME-Sender: <xms:mzUha0-3rXikGtI6OpdErVz409RKmB8ZIqHpiuzcG5yjomZkI_gmOg>
    <xme:mzUha0L-TaU7CQ7jJWnjYmVfb0QTBjt-grYrns43t97Ng3-whzp0puQxEHtLWqq3Y
    iG8FzKpat38VpoTUHsHKcO_huA05dzIQJhOXaPeJT4niE2UOdimwKM>
X-ME-Received: <xmr:mzUha3aW-kkOV9rRmEVcAiljhQo716OAafqMjfiKA6cCeWI0jR9XYwHBLkdDSlWEbH7fNw>
X-ME-Proxy-Cause: dmFkZTFpQyhKYEszAiYGphv/IQIQl0v7UHum2tptHS2qw2U5W3GMZE1Jar4rTbpi+HoY7H
    Voa6vwVJ+pDVcMREYMD8SL+mtJ4PK9/nJhW7YjZvHpeChCOonTKxEn04mPPpY+0sfH9zwX
    nnvq1PfYzXReLXjI10W/IHrR/W9/tkT76k2l3SPAl2gatTOpQi+ev2ZkXYjLqzJee/uSQk
    AW8HfrTuzI7U19aeC/1At3Pw98/px+Zs4LZYHNM/+7zCBnhANV4E4zGVxssTQl2qtIuKx3
    MHm4hodicFDTobt6+r74p5jwmauezfeLYfpBWbDeL8BADT9btIJA3LWNXgv3fVVqQBjIG6
    xfiXXd1ThYfKjpI8AtaSzuS6DyuwgN7nciVS/TYE1Di6v3HKr8XN61nNzcVZmSIq9x2qqF
    wdhLG8pkpgZd0AAsF9gpGqVTnBy8OwgKVu6sJRZgRtkqZ1VaITudsmjtnMNY7wUkDzc1Mp
    EjkBv9r4XjY2c68xqcVRARNx5djkJR27V7wLVLWw2BVigqOGlR7jCBCg71Pex4MRFhXNTg
    hwZ/aYmUQfK5ena1opJR88TcSS8Z6l5WrpFsWUMYWY/0ZYD3UpLGpqf2Bcj8ycycB6SKsD
    qPqDmSKw2/3e3IP7V70GTnQYW18zAlXlS7AnD25JYdRqLrmcblDhJXm+hXkg
X-ME-Proxy: <xmx:mzUha-KXcpTYfNFPAaXvRm3JuQDOPd5mIeCTmZXu_638pmWYdr2nnQ>
    <xmx:mzUha9Ay-ZO29kxz0WR6pHMCS_Ynj4xON2q92o_-YYgJHuPiR-BcQA>
    <xmx:mzUha7oDEydsixncltvYN1NiuFM3OWhFBO9_Vq9QG8VaZWsQhUGc6w>
    <xmx:mzUhawi8vOEyzLGfE5LFloe9GiF-nzpMotBnktWKqo_S757VJd3-MA>
    <xmx:mzUhawJPDbqJ56FGdxVCGsQqol6mg4xZi-ycikHdqsZnexsrvxV198Kd>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:42:02 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8fd30748 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 12:41:58 +0000 (UTC)
Date: Tue, 15 Dec 2026 13:41:53 +0100
From: Patrick Steinhardt <ps@pks.im>
To: nams1570 <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com
Subject: Re: [PATCH 1/5] revision: stop on errors from
 handle_revision_pseudo_opt()
Message-ID: <ayE1kUQFbYU61oyS@pks.im>
References: <20261209182341.50308-1-amanganapathy@gmail.com>
 <20261209182341.50308-2-amanganapathy@gmail.com>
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
In-Reply-To: <20261209182341.50308-2-amanganapathy@gmail.com>

On Wed, Dec 09, 2026 at 10:23:37AM -0800, nams1570 wrote:
> diff --git a/revision.c b/revision.c
> index 7b64197155..4c35a8d4c9 100644
> --- a/revision.c
> +++ b/revision.c
> @@ -3000,14 +3000,18 @@ static void read_revisions_from_stdin(struct rev_info *revs,
>  
>  		if (!seen_end_of_options && sb.buf[0] == '-') {
>  			const char *argv[] = { sb.buf, NULL };
> +			int opts;

Calling this `opts` is somewhat of an odd choice, but we already use
that name elsewhere.

>  			if (!strcmp(sb.buf, "--end-of-options")) {
>  				seen_end_of_options = 1;
>  				continue;
>  			}
>  
> -			if (handle_revision_pseudo_opt(revs, argv, &flags) > 0)
> +			opts = handle_revision_pseudo_opt(revs, argv, &flags);
> +			if (opts > 0)
>  				continue;
> +			if (opts < 0)
> +				exit(128);
>  
>  			die(_("invalid option '%s' in --stdin mode"), sb.buf);
>  		}

So here we already used to die anyway, but the error message doesn't
make all that much sense given that we would have already printed an
error in `handle_revision_pseudo_opt()` anyway. Makes sense.

Instead of using `exit(128)` though, let's use `die(NULL)` so that we
don't have to hard code the exit code.

> @@ -3087,6 +3091,8 @@ int setup_revisions(int argc, const char **argv, struct rev_info *revs, struct s
>  				i += opts - 1;
>  				continue;
>  			}
> +			if (opts < 0)
> +				exit(128);
>  
>  			if (!strcmp(arg, "--stdin")) {
>  				if (revs->disable_stdin) {

Okay. I guess here we would have failed in `handle_revision_opt()`
called further down and thus we'd also have written two error messages?

> diff --git a/t/t6021-rev-list-exclude-hidden.sh b/t/t6021-rev-list-exclude-hidden.sh
> index 5fe942a293..52c700ec2c 100755
> --- a/t/t6021-rev-list-exclude-hidden.sh
> +++ b/t/t6021-rev-list-exclude-hidden.sh
> @@ -149,12 +149,12 @@ do
>  	for pseudoopt in remotes branches tags
>  	do
>  		test_expect_success "$section: fails with --$pseudoopt" '
> -			test_must_fail git rev-list --exclude-hidden=$section --$pseudoopt 2>err &&
> +			test_expect_code 128 git rev-list --exclude-hidden=$section --$pseudoopt 2>err &&
>  			test_grep "error: options .--exclude-hidden. and .--$pseudoopt. cannot be used together" err
>  		'
>  
>  		test_expect_success "$section: fails with --$pseudoopt=pattern" '
> -			test_must_fail git rev-list --exclude-hidden=$section --$pseudoopt=pattern 2>err &&
> +			test_expect_code 128 git rev-list --exclude-hidden=$section --$pseudoopt=pattern 2>err &&
>  			test_grep "error: options .--exclude-hidden. and .--$pseudoopt. cannot be used together" err
>  		'
>  	done

So yeah, in both cases we did already fail. But if I understand
correctly, we also used to write multiple error messages before, whereas
we now only write one. Is that maybe the more interesting change we
should be testing for?

Patrick
