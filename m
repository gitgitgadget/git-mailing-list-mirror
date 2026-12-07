Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627306;
	b=yapmUQkfahS88pU7CmofUorg4QnL/XK+HFOKrvd6taypD3oSr+OI06tqKtfn2f/3fLcZ
	 tL+gTCKD4ufmkFo/e2qyM7JZwGPMI8BFuBeY2eEYi4cooql6lJkz8nOEsw0lS7Jop5eYV
	 7Y1vs6VdeEcOfmXruweBb4Hnq7wpLSv9mqoHk3ZtMQQhkxUlDyfJ6KCFg4tO9DeUykQXM
	 1wk7MrAehSWqVdDoqYvJKs1exs0qnwyqEWUUr+4KivU7bvtORP0/07+PcqFZv6lUlXEF/
	 d1Me1cTfXx1lM6ZmCtf1aLxC8nGAIEA0y3ax2dbr3DvLB3xmtZ8zOtd3tolLlX2Y+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627306;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2iPRg8qduBX1SbCcoudqz1F5i72wOnLQDG5h3jFdNC8=;
	b=V1bEhuwHXUIAKnWN3AEsYK7IzenWoVMGRz3FIrlTdwdpqzAVvRd74P0BOSRQph7QnxrP
	 Tjcg1IoVcaLCUvT6HsJspUmG2+foXKUUNF6ClQkrtBpMli2NDXfmPqNQcXRKjtZBOS6Re
	 wTx/aH1onaS0kTDhsSwz3H6DCWH413X5jx/YB1802JVuP3L73q3kCEfbyU+GnEhLGV+57
	 40OFRQckllxj+sr+lJVRoi7jn5ndtODoOhOJMnynqHgmf8Py9eRfwlRy/16H4PEpRWCll
	 YH5VTknLbU448oJ0TMTl8Mpk6jpN5Z/ofPXO9ACy6yfe1BwbDj+gUGGiJXofUiVdk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SnEHDBhC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="ONzaAE/T";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D76F606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D76F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SnEHDBhC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ONzaAE/T
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C519A7A00DC
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:08:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:08:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796627304; x=1796713704; bh=2iPRg8qduB
	X1SbCcoudqz1F5i72wOnLQDG5h3jFdNC8=; b=SnEHDBhC4jyFslJvX2xdJsknj9
	cLGrfYfNhTS7r8L7y63UvB2ghJU9J6g3Gmz7zDAM19Q8UCsDe9AXYKdWJ7aVkPfs
	q5HQ/aTZ5bYqb5nW6spid7sX4MO4+Kbfpq+9KwsV92HnAnSWRUcyhnv1gcaFdiaD
	BsYvNHMmXqUXLspG/DvZbR8xKic3BKwfF5C44Ge5vvh5SkNr9KBwwB68TyDVLYOK
	9sZDhps6NbQbsNmzWiXjVBZV3N3OIa3n1GY2vKE9Ts+mClyztNGJahAC5xKxGoS0
	3tgLpW+/meT9XVZVuT0jNwqTO9yEF8ac0hgIXn180q9hm9cB6K2hKGSBUcNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796627304; x=1796713704; bh=2iPRg8qduBX1SbCcoudqz1F5i72wOnLQDG5
	h3jFdNC8=; b=ONzaAE/T+49c8ulxsSzlSTfZ4w8PbY4QcB+aLdRwMfu36gkTzqJ
	kSjJpEP6Z9PIgvp+RnR5rGcKxRLZV6Ssu/pNGCx9DMLwRbxpNK7CgyXea4xiGtfO
	X1ngHTnIBE4vxeEJPRDRTwgrU19fhw4Y7i/oxvb4O9ZqlUwm9NzDCDhqI6SlvNv0
	9TNN6js3/DTo20EaW+5CKf0vnRukUZ2XxH7u6XQWAC3SvlaG7KPeSB7sGTCG/tqg
	yGOJkdwjTEApjfTItM25F7uJQeyN5T6khjO1ZrUHpkl0Z8wRGvObtQ4oO0E0YvqN
	LRjiURLMVaRghYSxGpa7GZsYWa01+Es2E8Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796627304; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ev1VCP4RWSsGgVuOKw8DsRBW6ifV7E1fqOons0dIz1nBQMl
	FtOHOaZWURvVuYLcyW4OPrIe5w/nEV/ixWt6QVaW6rynzdhBsEuKLZvYSdpcyLY2
	qYoUzjCf4uxyGuNEpDAt0vl+x3xeI+g3WOP7BkILwCBHDjc/ms5949o7mqqDULv3
	KgH5xZ0eJnjRCZnS7+v8F4dMnaHmW6Mi/ruKQEirDgS4VnbHpeTjAopMzzY7L/ni
	gM6Azj8ytcuMAg9jX1LHMdtCNj9ASxEZ2NLHyFluI6hXcXdF5ras/N3qlC4sbFGe
	sl2PJa6ozxiRR4gPiHbZk6qX5CUoGOp+HORekJA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FrZKNpj4NFCTlUxXnSpDosMaz0nav0D8xhy+8Wz00z4=:G/XUIZM1Dn+dos/aOpSJogXPO58f9syTPxtjet9+CG0=;
X-ME-Sender: <xms:aFsWa5wZgbCoLpUvhbEjSYpPFjyDE_P_KJHBTNOVMuWTxlyGs32QZg>
    <xme:aFsWawsHnLlrXT5Xee4k9aLDq38FVvs5wuL4C3RutMLg23dbR4S2d7RfBuAHl7ZCB
    gmr7LRMd0rqGnrSLPikz4Q8ll3_phTwQbomiW6AwdPVFnS_1ewfV70>
X-ME-Received: <xmr:aFsWawvqZHKwnP61p4bU9rxeyXbAwzF4h_3zE-ZftGbF8YnVcXC3YtTE5pjoCzmBXo3gTxg>
X-ME-Proxy-Cause: dmFkZTGRz8amJOX/+J+XaW4n9hzy5Shf6kM2cNzJkvUlMlQmEsOMdrKCUt5Xl8/ITc6pAc
    YNva7tZc6MRI3d91O97/bwVNXUO8diZFYTTePCQQQLAzNUdfGQZs6o9+0D958g9SZBldu1
    xohxsWKAu6zfHcPAjZiamNROw8xaLJmLvJHdbl3Af/6EfYCgY20c14q6CuP5maE72aDY10
    SFzSosN/Pddrk8KO9Lmoyfm+Pawrnla1U5WKeFOhvipl+Mpx0EY+JoLxZKliwA5e7FE4Sj
    1MKUz2KagbdpHKULR35E4NeWd6owupHUPg2fbDE7r2B+dYj9Pf/rnDVfDRzS59QbAntpSN
    NPIvNRWNlJv8iSAlQUKPeILAtaBUWaBpf/+DBqgPYTKpGC8BE3KZNiW6RAaQFIctUEdyHX
    gsnsubpH4f6PCRZfA30RERBQ8xlvTnYF+9IKQH/N6p7M0Ew9uOrMz+MnWJQIL/oTacBnR/
    Ta/VZ0Z+lUTxzI+NbZHRB/XfOQg+BgVEf1iPRire9aj6GVicSoBswcL0rDI7cW/kqMKNvP
    hb4OT5/qvS7D+19iDqd3NmVCxCOYkhgOefgPIHKB1Kc2mgBH9t8kp2KlWucftDaWSK+Drs
    owakErNgRhyblTqdJe4+RiHglCWmqDbNRMllcyf+MTu/v80nJ4X0gIC2SPeA
X-ME-Proxy: <xmx:aFsWa1MMLJTlTBwNWT7i28Bpy-7fw6WMmfyo_KsboW71kYK71Kz5qQ>
    <xmx:aFsWa-1MuWo_CjQBDmkweBOE5G8-F9kjKfbOuF4SQM807tqbyiCdwQ>
    <xmx:aFsWaxMwEGczV_W2B8Y6KYXbliPVsUEiCGVWAIIO6hzpg67q15TG3w>
    <xmx:aFsWa-2TbKY4gu4ygmLcdFNozjeNnOyPWADW3RhaF1G9i3OGDDg_sA>
    <xmx:aFsWa8N6Yn_bLhpcORh5ttndKjpI8f4ySI8aVEvsXEp_q4dtB69Qq5qV>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:08:23 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id fb500d50 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:08:22 +0000 (UTC)
Date: Mon, 7 Dec 2026 08:08:18 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, Karthik Nayak <karthik.188@gmail.com>
Subject: Re: [PATCH] refs/files: sync symbolic refs to disk
Message-ID: <axZbYrwAgX807aSy@pks.im>
References: <20261204183132.82882-1-amanganapathy@gmail.com>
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
In-Reply-To: <20261204183132.82882-1-amanganapathy@gmail.com>

On Fri, Dec 04, 2026 at 10:31:32AM -0800, Aman Ganapathy wrote:
> With core.fsync=reference, write_ref_to_lockfile() syncs a loose ref to
> disk before it is renamed into place. Symbolic refs like HEAD are
> written by create_symref_lock() instead, which never syncs them.
> gitglossary(7) describes a symbolic ref as a kind of ref, so a user who
> sets core.fsync=reference would expect them to be synced as well.
> 
> On XFS, a crash shortly after "git checkout" or "git clone" with
> core.fsync=all can leave ".git/HEAD" empty. Git then no longer
> recognizes the repository and every command fails with "fatal: not a
> git repository", which is misleading since only HEAD is broken.

Well, I've been lamenting about the fact that our repository discovery
is somewhat broken for a while by now :) So I agree, this is ugly, but
certainly outside the scope of this fix.

> diff --git a/refs/files-backend.c b/refs/files-backend.c
> index 1bdb16c0e7..394c85d9ad 100644
> --- a/refs/files-backend.c
> +++ b/refs/files-backend.c
> @@ -2204,7 +2204,9 @@ static int create_symref_lock(struct ref_lock *lock, const char *target,
>  		return -1;
>  	}
>  
> -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
> +	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0 ||
> +	    fflush(get_lock_file_fp(&lock->lk)) ||
> +	    fsync_component(FSYNC_COMPONENT_REFERENCE, get_lock_file_fd(&lock->lk)) < 0) {
>  		strbuf_addf(err, "unable to write to %s: %s",
>  			     get_lock_file_path(&lock->lk), strerror(errno));
>  		return -1;

Yeah, makes sense. We call `close_ref_gently()`, but that function only
closes the lockfile without syncing it to disk.

> diff --git a/t/t0600-reffiles-backend.sh b/t/t0600-reffiles-backend.sh
> index 26385aab7d..1aceb19bfb 100755
> --- a/t/t0600-reffiles-backend.sh
> +++ b/t/t0600-reffiles-backend.sh
> @@ -580,4 +580,33 @@ test_expect_success 'deleting root and packed refs in one transaction requires p
>  	)
>  '
>  
> +check_fsync_events () {
> +	local trace="$1" &&
> +	shift &&
> +
> +	cat >expect &&
> +	sed -n \
> +		-e '/^{"event":"counter",.*"category":"fsync",/ {
> +			s/.*"category":"fsync",//;
> +			s/}$//;
> +			p;
> +		}' \
> +		<"$trace" >actual &&
> +	test_cmp expect actual
> +}

This function is quite ugly, even though it's directly copied from
t0610. I wonder whether we can use `test_trace2_data ()` instead?

Patrick
