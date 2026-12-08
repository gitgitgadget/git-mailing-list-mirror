Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712958;
	b=MxIyBO97Rc2sqDcQis0QR2827Fb/HVw31EtgrekXGXM8Tmnfmv8V8BcPq7Msu8fmDz8C
	 gu8la0rEPDJ1gA4qvuad+3O+6UvM3qmMNDzOCRAx4cLbhyLyO88ru6+pyM+nJF079A3SO
	 AwKRnDFr2E53exXzYWFy3GAnloOGbNowlpoC8dzHsEURs3wYdN7UeFVWyKN8O5Fh/jkaY
	 S8mZc6ALllFtc9I1gQa+G6ceNORhbXYJUPvUNoKcZ5rU6vY8E2aZTtP8IBsUwkllj0PiY
	 m1C3HxraS1Us0aJoPvKj0krZ12m9QC2cpjTYJcCcBJjRYJN/Jt5V2hKeRjEORMkqdOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712958;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0j0B7skCprA+b5pDaFM2tCDbPuLAH7WI2C61l4eQjRg=;
	b=o2SWTnNQdf9bsYh9vngNGJhda6FuV8WxAvWJDzbAscfhkcCtw8E33VazxzO5BlwuRi7l
	 T1u3VJ3dY1UXdSl5QahEeSVtOdmWdnS3cjeEIcNneeM7590dxxNpOvIuVeRbux/vi4sd/
	 J1IUjgbgHAOAeAUD00EHVe7baTw3oIqK1CBwEZeVQwIfP+g+R6bgwMWw1hQcqdDuqR5qO
	 g7LEQuPWcm6P4hfL5jCMsRDQ767lTYr4DvYvqaKMyn/zJIByiK1aUvNBqwIa4RaPhREk5
	 IeGfBGOoM/8W14Kh4DaRB7FS6Ad3wTKhfDFvCIs8Wnq+GMTgBko5bHqDd3Cf3S51oIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XJPxFyiR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oiCi4fKf;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDAD606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 06:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEDAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XJPxFyiR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oiCi4fKf
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 13ADE7A0308
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 01:55:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 01:55:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796712956; x=1796799356; bh=0j0B7skCpr
	A+b5pDaFM2tCDbPuLAH7WI2C61l4eQjRg=; b=XJPxFyiRuZ+Xlp6C2RHjpUe2/q
	ArFwmEl5/+WZenm9polZSdleo+MqEwi7rJ09rvc3H1DBqwwcNkQ/R5pbFKnQA/Wd
	JWNx1gvC2B13rzkL2oDo82Nrie9gpMH3sdhtMd8DrrlhChDW1BYNIcCHtFvWUYqi
	P+uI1Fw3WmvBbAp93wawyZkJMeEoa55kko5snq4ArYGkRWn+JK2CDP8DgYn8wY9D
	I+9NnsD7H6Ldiqdqpfdld6Fcpsyl75byyMN7I+rAaFYyW0HOzAfQV1kBJ5dNca0G
	Qhb9J9JE5WVw/SfVsb6f1hh3BSXzLnvGhzNLpMzdOd6/D+5uVecpBwjNfCMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796712956; x=1796799356; bh=0j0B7skCprA+b5pDaFM2tCDbPuLAH7WI2C6
	1l4eQjRg=; b=oiCi4fKfWkMTpoqK6k02MO8iNOCLAgVwS+njJgDhtjq7SEgUoeO
	O5CUVsfxfAA3QIZyO4ocfV3QxwSld7P+FCG5DhruGEHonvkrOElTTt9jHP+Z9FZK
	sW7gsKbePQpFR0XmObhOBnZrTTlWqA9v0KqRCo+FJSHlr4QFdBdaZhQsOShYW5dH
	ouZs97RkNYIpngQs/BZz9DwSMrrmW+Q9Ka6sUWmHyN90LePI+xrSB7jS6ifoYVku
	2xsfXdGNJhjk8TE6gfkvzcYSlVrQayfqd2FgQ1dJFVDBfgih8nucx+3NkYlR4422
	4h1gSCmW+WfRSIIkr1FgR6CdHzcAi+sZUwA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796712956; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Z2X7Kjy4IGWIHczs9SyPmlGVMkPYsYxd960CFbLnCNOHz6T
	BkyUPC6VY7+uSelN6qIAX4DjK4aq0G+LmmFu1ssOdJwwYplSewEoPMOhXHa3wG74
	AvBdUuvyo2Ai3kdbOIGlj5l4LwLfr5McCBF+tEOuhfRsCkPm6n8DK2CSSyS+y9Pc
	2Xw69K3QwGPSqi4CN1A/hPSaXxg3O4PBX/+RFquec4VXHlpM2szJT+qLvV0cW/0i
	nQ1SBM2SNLUzFa3VzxtSHu0XL3l9Rwg1PndQzGwC3atzbjrLQ30dU7Te858mIqeZ
	Pxm9dGTwQusRcWxcOmk2IaNoTMBTy9f4zrMXVDA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7GZzNYUrUgDM9pmrsKbPjRq7HLkte7Kug7TE05c2GO4=:hdp+UsAjJMT+9QiSaTdBwBVeS8xPZDngCelWIGG6DwE=;
X-ME-Sender: <xms:_KkXa9S0JhfkJinD6_uHht3H9835-RiVRMNpZjmwMwdtsyVzDvbxTA>
    <xme:_KkXa9w2kJAGfMbuPRNz-G83vTfyyo87-stv2iFHAZexfTC5vrlU_pZ3L3aJH7PQl
    ySUcnJ5WyoSuB3Y54mFO8gzBz1xJg_ij-XdtJloTSOH7OuXuCfVh3o>
X-ME-Received: <xmr:_KkXa30Ra-dF94eNHzmngXKSHiJ4v63nQngaBqh8skqQQ0tOun7YFg>
X-ME-Proxy-Cause: dmFkZTGbsDwXYxcOCLFEhxUX56PNx7Z7ZihHsCgg5YGswpleBQqLI5mFoR8fQz4HXmNkh5
    GsCrcSczdF0dCdZwhZucYqQTj1CcC1lrjoNlHdxxg6peo0OvYs9FCrE7K5omDivkiC2c/B
    vvsBZYcX9TjqUDOdz0vIZzmlARt9gMzHbdEZcxSLVkSpj2O98k+DsXXMTheLecpsTVUm2Z
    b7VsiRdbMwzqOjpZvREDKkYXooE/z++6FwadjejTHLMp5ys1s6SVBbNLWZHeTnOhBHLYBU
    q9EEupVQTi6o1lKAVPisw7C55aDbWQGyKoSO6lMEWBGwgCM6Y4fqa6CaBqOAPY70HGXXNf
    H7WbPKcfvEeA0I5UdRnbbvUbFETERSxu2k7LQhB46mnh86YFlRvyKx/8q/DcPF4Bctaq6J
    Z07jn8AEZpglsEpMCvcQZBq/bENWmo1o0Yce7hwft0IYyQrptgBfRIGQZPAt+6jVlsVrix
    R4lYc6SZ5cxg4xsBrbK74bYDEIjeNB6r7uuOStEFkpYlkKugDEFIAb8olOqcK8mPJ96DQL
    fRjipWk2SAjohCS9g8blVdGtLHi0+mNOMGNhjXPtShlQIutYUkcjKLywK0GNQ0ujxjTyPE
    NUAOAZw0KhsSSIVTuDGxyArEJkJLiJY1Y5Y03mEMmTiwqAypjHbJGeGtFvxw
X-ME-Proxy: <xmx:_KkXaz7OqBib8cXY9forjTfQEGSvtzAZNsfgKudZHb4Q8Kp7B-v0Wg>
    <xmx:_KkXayW6lLuYTANbzCDX3HIS3Kf6rUJC2ktD9cN892FIrqPXC2qOqA>
    <xmx:_KkXa6DNQnybEd8DyT685B7FzvN1IBLyeiVLLT-R2bDawuaizO3jmA>
    <xmx:_KkXa55gmsSPt7day2UeFaawLa9-CtTq13UPPs8XR6Gfki8RgEz2og>
    <xmx:_KkXa4j1sjdpQ5rGOd8bx4kJa2BKD-Y2wgCEja9uI-G_tQRAGXGXqvmP>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 01:55:55 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3cb643f8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 06:55:54 +0000 (UTC)
Date: Tue, 8 Dec 2026 07:55:48 +0100
From: Patrick Steinhardt <ps@pks.im>
To: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Cc: gitster@pobox.com, git@vger.kernel.org, jltobler@gmail.com
Subject: Re: [PATCH v9 1/1] repo: add filtering options to "repo structure"
Message-ID: <axep9Nd90aj4sUzy@pks.im>
References: <20261118203519.2379494-1-markchucarroll@fastmail.com>
 <20261130204912.3538746-1-markchucarroll@fastmail.com>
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
In-Reply-To: <20261130204912.3538746-1-markchucarroll@fastmail.com>

On Mon, Nov 30, 2026 at 03:49:12PM -0500, Mark C. Chu-Carroll wrote:
> diff --git a/builtin/repo.c b/builtin/repo.c
> index 84e012f83f..ed032a3054 100644
> --- a/builtin/repo.c
> +++ b/builtin/repo.c
> @@ -947,16 +953,23 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
>  		OPT_END()
>  	};
>  
> -	argc = parse_options(argc, argv, prefix, options, repo_structure_usage, 0);
> -	if (argc)
> -		usage(_("too many arguments"));
> -
> -	repo_init_revisions(repo, &revs, prefix);
> -
> +	argc = parse_options(argc, argv, prefix, options, repo_structure_usage,
> +			     PARSE_OPT_KEEP_ARGV0 | PARSE_OPT_KEEP_UNKNOWN_OPT |
> +			     PARSE_OPT_KEEP_DASHDASH);
>  	if (show_progress < 0)
>  		show_progress = isatty(2);
>  
> -	structure_count_references(&stats.refs, &revs, repo, show_progress);
> +	repo_init_revisions(repo, &revs, prefix);
> +	if (argc > 1) {
> +		argc = setup_revisions(argc, argv, &revs, NULL);
> +		included_revision_args = revs.rev_input_given;
> +		if (argc > 1) {
> +			release_revisions(&revs);
> +			return error(_("unrecognized argument: %s"), argv[1]);
> +		}
> +	}

Okay, here we now release `revs`. An alternative would have been to do

        if (argc > 1) {
                ret = error(_("unrecognized argument: %s"), argv[1]);
                goto out;
        }

So that we don't grow multiple return paths and have a location where we
free all memory.

> diff --git a/t/t1901-repo-structure.sh b/t/t1901-repo-structure.sh
> index 02cc2b594a..e901023cb9 100755
> --- a/t/t1901-repo-structure.sh
> +++ b/t/t1901-repo-structure.sh
> @@ -144,6 +144,203 @@ test_expect_success SHA1 'repository with references and objects' '
>  	)
>  '
>  
> +test_expect_success SHA1 'repository with branches' '

Okay, all of the tests now uset he SHA1 prerequisite. That follows
precedence we have with all the other tests, as we exercise hashes as
well as on-disk sizes.

> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	(
> +		cd repo &&
> +		test_commit_bulk 1005 &&
> +		git tag -a foo -m bar &&
> +
> +		oid="$(git rev-parse HEAD)" &&
> +		git update-ref refs/remotes/origin/foo "$oid" &&
> +		git checkout -b grobble &&
> +		test_commit_bulk --ref=refs/heads/grobble 20 &&
> +		git checkout master &&
> +		test_commit_bulk 20 &&
> +		# Also creates a commit, tree, and blob.
> +		git notes add -m foo &&
> +		git repo structure --format=lines >actual 2>err &&
> +		test_grep "^objects" actual >actual.objects &&
> +		cat >expect <<-\EOF &&
> +		objects.commits.count=1046
> +		objects.trees.count=1006
> +		objects.blobs.count=1006
> +		objects.tags.count=1
> +		objects.commits.inflated_size=231976
> +		objects.trees.inflated_size=16578431
> +		objects.blobs.inflated_size=11962
> +		objects.tags.inflated_size=132
> +		objects.commits.disk_size=163722
> +		objects.trees.disk_size=284547
> +		objects.blobs.disk_size=21022
> +		objects.tags.disk_size=126

I think we should use `$(object_type_disk_usage ...)` here to be less
brittle. As Junio pointed out we otherwise depend on zlib producing the
exact same results across different implementations and versions, which
may not be a given.

Same for the subsequent tests.

The patch looks good to me other than those two remarks, thanks.

Patrick
