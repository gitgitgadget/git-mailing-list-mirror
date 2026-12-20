Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807998;
	b=VoT3GYSfNXzH56PA1rPnuAMD7ytYBMJafVfOF+MUZ3tuW+VPPZXWXHM9BRVuhFBtwblk
	 uCQX5vp5hchHFw6CebEUOyPoWq3vdLpusOR+FhZr8vJDv9Ci97f3b1RoogXt8/Riwwup7
	 X0bTZe4OP0LgJTn+qmp+TA5YaKJeu5WGvGO3puLxIYw3nN0D16LD4FaPEUFfoPFGvRWrC
	 IB+nSMxtXAnvMv2lk+r58OQ18f6it3uBZCBEXbe9C9mV2HqxwhRETdTcbRuyzCGQ50x/J
	 CNbt+dPHVNXd+q38lmtnEDinYz/olFJkYajMJOdBQ5XNwq+L87iPSLybdQ1Bv6xVjvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807998;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=S8/Aag5xmSYzi4ma0U9wU10GXiqMD6dwMFGIPNbfVtU=;
	b=n59PGdtx6+wh6bV6E1g9E2mf5dFgeo7bBQ5f3+7c/HZk0sYNFz6BmE1ox6eyxRC9lt01
	 kXAQNeU4PruhpY9viRSThwFrUb/LBtggPNd91vR8ILEh1ux+RcAbL0e6tRd10rx41ophZ
	 rmxeVvYQTzFQRr9Q3NXVYwL9cu25R5vOhVUPLKyuwe7he3v7VH7pCasBBu84mQkrW+B2z
	 C/S7tze5ibsfUGxKhz3kmi3uFCNGSypp1RNMcawoGYG7Tte4S7VhVyTG2YxUrbSFyCHu+
	 h93HgrHzcNB46xae4YnI+BOMU1yPSssW0kOuUxu4Mzijhz68XR0wYWUAK71Q+Wb2t0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HINf8ANu;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="LWwNN/fx";
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DDB606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 23:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HINf8ANu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LWwNN/fx
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 073221D00145
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 18:06:36 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Sun, 20 Dec 2026 18:06:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797807996; x=1797894396; bh=S8/Aag5xmS
	Yzi4ma0U9wU10GXiqMD6dwMFGIPNbfVtU=; b=HINf8ANuMeYVDnnyt0idC/2/RD
	7NNx2Ma7u3yvgQTDhYEDA4SZ6WkDq7D+01jXaZTx8UfkOpHJaPNF9LqlIKa+aGOe
	i2WhznMGHLWthFwCNNKAcl0j/OVUlgFC5iHnjyNuGMSI+As0hpoZOLu30Jz2CfIT
	m7M47VsV3PW55MyJW6xsFqL0kfQbvtI59Itu6iCA9oWnDiyfYU38nN4xYi+Qi6bo
	O64+0yLzNdeVr5ZXrXXjEu/45N8wfBU2HE12KNmD3hekEaRAC2vRlsaRoZ20hNwv
	gjNp0aRCwUKIVxLqfzPCDkJK06LaNe95d0THzRroZmMjignHP8lJQTdSD+CA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797807996; x=1797894396; bh=S8/Aag5xmSYzi4ma0U9wU10GXiqMD6dwMFG
	IPNbfVtU=; b=LWwNN/fxIRJ7q5mdjH73GnBP9tInMQGvB4K6LamiVDfy747D6Mt
	nxAeuk8Q6mm+v1n5VCeCe9bzNLSOH2HdZ3R5LllxV/DWupWWV8zGeEVg0GXwkKP7
	Q/qOsh+sHHZS8ek8kw8QgC8uTa8ChoA7pfynljA67UK+h5xHtKWfbeuhjtndgMUS
	5X5ddswm1Ntu4RQtWSfKK/tMWKQKsOzZy8Ow4e3fBLdv4EyXLHyQQRIwWvFFnH4+
	stYPZvZv9gW9LGqhou+XfeyZ2JBfUvzbsQtxHvCpVZwIE0LHK0RFFURv6FbXr4g7
	QQofcpSxuKF0NC1suGFKU0Yv2KlPz6vP/UQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797807996; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:lM/7XLh97qCnwMCv6QNmrvdwNag/rbpjJVNPLtEXnJHRV5n
	kH0DfcohBvft0DZ7cS/uRhNS6ca75zjC9f0vWqSCqDWXzafjzu+RjfirlZWcwo06
	woMIIczMG2rKCTbym/hf0orMmOLdGPyroAQF+ehivS+acs0DoLf6Aboiv508Vjqv
	geBsUqSdmHEwJdizKUbRiyNncEOlxJEMzUxLPQBJI/cYjZVzIxB7lNOC8l2B0CtE
	xqeh4lePrGwEpsU4IqcEi42G2kfJkCPVVfwwF+5UCCedjxAbndqoQFL2cRxGsGpJ
	33ZaNm5gK1zSU1ReFjwt45kd9FOvuh4IEtCJjiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:PhzIJccf3ZbCR6yNH1KzS7RKahpD1/GLHkI+o3pLWrA=:BzEARyigCPW1T49AUN+7DNc+TJ0cNKknPzdy7Ys9UHQ=;
X-ME-Sender: <xms:fF8oaxCO-LjAaQTK1M5z6RkExF_fjs_jL_EKYmqxbFsSNs5_10RT2g>
    <xme:fF8oa-nXn3aJZ4TLXdi5sUuFJ14FdDyHndI0sNnIhhooQetJE4wamdOq44F5W1xNv
    Fx0gYR8VHST_amt5uuptG_jJk-LaE2E7NqV34VpOlM5HH0vl3C9jAE8>
X-ME-Received: <xmr:fF8oaywCY8rqDL0pOOg7F6lzNcEtYgAXEHO7rzEOdUTPV4Pg14VkJP9ugt9WMNgIQgLMlvXk_eg6VrexiDOfbkwVY1GuP7HNCw>
X-ME-Proxy-Cause: dmFkZTFKGHq6JsspRYV66FwyzHgkP48im5KbfVcC1moZS3Y8jMzhSdpSsSkfc+Ss3SF/Hv
    c4zE8Rk98X4GQ6bGWCG5gzI7fB0dURhAw8+NV6kcFueXcVDDtOED8fn9nH326CsKKzkviv
    x1yhCKqr92DSgakS2fy1r4cORemxBxDgz4R6kaa1Dd6WZ3s/sdgQEz3fRqD3QrfKmTaBqS
    Bi9vEuxOuwC4vqRQ0bGhaKtzCBC1RvbBMnNGrDu27Ss1KFseRV9b7px7AY14setociY4Ek
    fBCRZCxTVqtY+czhdOGbuSmKQ9xmHJGX+KLwQIclmQfRheI/CpKwMTodADEoHtYco739mJ
    ofVBSZ/1xm0VMkfU9I2w/n2ONbKumjyzGARFcPcT3j9ndM4XL/0fc34jDTbVld5d7UuO7w
    YKHRyOJglWeBrAhwE8J23KXBHRemnShyGtRvO/52oYAJTpJEG5HtC2C1rip5Vf3vVYGWZ8
    9smGaW+FlB5XVHkn2oeelRKpmCpbcYu/YeyzzU2S/bvX7L6oiUpOUgHc7OZLOjU4Zd9AzK
    DYmL5YiCDKHz3VvsJrtQq8yJKYUzK0rQSCP5QwOuYHUuWuAAIa+daj4pCKw6HUjzUCBqMh
    vOSWAGi4Ru46UyABJGHhCHEx3FnwMJ97t+dtZSGhwebRppiMbq4ngsx5OTCQ
X-ME-Proxy: <xmx:fF8oa4SSlL34LPcjHTX1X1h8bchWFnbI2ysr26CltScu012SM_sLcw>
    <xmx:fF8oa6-I0-VVXmvmD9su99Vf5XsVg9zpTW0rBc7nWt8JxphisoeP9Q>
    <xmx:fF8oa2tq6ovxqzjSlPchc5LU4TqQYYhJc8M0QZDekOS_5qPYcGO3Bg>
    <xmx:fF8oayPC0pUf9eITr8SiSbpJdpfTdQLSNrHNIpfjezchvei-YqLl9g>
    <xmx:fF8oa-v2EYgrImZ3Fui7LRlJaOBuNhrTLWiZpBpdB5m_qwzpZGr8fMe7>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 18:06:35 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Phillip Wood <phillip.wood123@gmail.com>,  "D. Ben
 Knoble" <ben.knoble@gmail.com>,  Matt Hunter <m@lfurio.us>,  Kristoffer
 Haugsbakk <kristofferhaugsbakk@fastmail.com>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH v17 5/7] fetch: add remote.<name>.fetchUpstreams
In-Reply-To: <a2369c2c56e95d62602bd7d2a17f35c85491f8c9.1796046376.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Mon, 30 Nov 2026
	13:46:14 +0000")
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com>
	<a2369c2c56e95d62602bd7d2a17f35c85491f8c9.1796046376.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 08:06:34 +0900
Message-ID: <xmqq1p7bwo05.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Let @{push} use the refmap too, so a branch pushed to such a remote
> resolves to the remote-tracking branch the push updated, instead of
> failing with "has no local tracking branch".

The remote.<name>.fetchUpstreams implementation in builtin/fetch.c and
the @{push} intent both look good, though extending @{push} uncovered a
couple of related refmap lookups in remote.c and builtin/branch.c that
still ignore remote->refmap.

> +static void add_branch_upstreams(struct ref **head,
> +				 const struct ref *remote_refs,
> +				 struct remote *remote,
> +				 struct ref ***tail)
> +{
> +	struct strvec upstreams = STRVEC_INIT;
> +
> +	branches_tracking_remote(the_repository, remote, &upstreams);
> +	for (size_t i = 0; i < upstreams.nr; i++) {
> +		struct refspec_item refspec = { .src = (char *)upstreams.v[i] };
> +		struct ref *rm;
> +
> +		for (rm = *head; rm; rm = rm->next)
> +			if (refname_match(upstreams.v[i], rm->name))
> +				break;
> +		if (!rm)
> +			get_fetch_map(remote_refs, &refspec, tail, 1);
> +	}

Deduping against '*head' prevents fetching a branch twice when
multiple local branches track the same upstream or when remote->fetch
already includes it, passing missing_ok = 1 avoids failing if a tracked
upstream branch disappeared on the remote, and running
add_branch_upstreams() before add_merge_config() makes sure only the
current branch's upstream is marked for merge during "git pull".  Good.

> @@ -2065,6 +2092,8 @@ static char *tracking_for_push_dest(struct repository *repo,
>  
>  	remote = repo_remote_for_push_tracking(repo, remote);
>  	ret = apply_refspecs(&remote->fetch, refname);
> +	if (!ret)
> +		ret = apply_refspecs(&remote->refmap, refname);
>  	if (!ret)
>  		return error_buf(err,
>  				 _("push destination '%s' on remote '%s' has no local tracking branch"),

Unlike remote_find_tracking() in [PATCH 3/7], tracking_for_push_dest()
does not check refname_matches_negative_refspec_item(refname,
&remote->fetch) after falling back to '&remote->refmap'.  Doesn't it
cause remote branches that are unwanted may be fetched?

There is also a more serious gap nearby in remote.c.  remote_tracking(),
used by apply_cas_tracking(), reads only remote->fetch and not refmap.
When remote.<name>.fetch is empty (as in the fetchRefmap-only setup in
t/t5586-fetch-refmap.sh, or with "--limited-fetch" in [PATCH 6/7] and
[PATCH 7/7]), apply_refspecs(&remote->fetch, refname) returns NULL and
remote_tracking() returns -1.  apply_cas_tracking() then clears
'.old_oid_expect' to the null OID, and set_ref_status_for_push() rejects
any "git push --force-with-lease" to an existing remote branch as "stale
info".

Likewise, builtin/branch.c:branch_pushes_to_upstream() maps the push
destination only through remote->fetch and not remote->refmap.
