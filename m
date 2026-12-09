Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827040;
	b=wqugDlwPOkmnlIox841Ond2n8v8BhBHAXsO8MGQ8oSbkSMbv8Lnb4d7XpLW1hzNtABKa
	 DYXSIFVK4wgZKdtTNMEJq5As3+tR/4u88SGk9hASA+LvUWpXARAk3FiWEbj6QDLDT/uJL
	 emXsz0Z70/TviY4eGKX/A4OiFa/RRf1xib1l+gn2ip2c+h0fCLvpPzUDbtChKC3CTiPAT
	 Gt7xfnYGd/CEKzRmDdg9H24N6DHd5qLqqmdufuH0bU+XFOeilCUdwFggEymq+7m3MsXB+
	 DzGmcbcz0V0kiLtsDvl89fveI1jLgSgOtdK+RegWVYKXEGNdNDXDVeSve6PK1PTpAgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827040;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fXzM1zgjIzzoJTlmlocmIjDrM/LIyPpLzIDH7sh3oM4=;
	b=kUqFfHUaoXjs3gi3MHDk5DPxKPaRDIxEBDZ7ZBXxmNd3wnfMV94vUWy1z3fvFqIXy4F5
	 XztNtP9j7Pw3nJUEXy+hgFLU+Sldzepaq/DI5OgPDkOxbSdKzZLbj1F5aA9y3mJmn7fwA
	 FkXTjYde3a3G0jLe7DOq4kcv1GF3rguSLarrWyrL/ddINCx6oWrqDLKzC9sf/hBJr4dNn
	 +g8VucQsB1iT5vvMCRgKv+xDLr7blKqNp6lnUKdNH3wirI4d1HiUhdtN/Nj6H4rVq/ddf
	 Xs/jA7Qvcb0PlBTN9hu8M/DLmKElKPqRW/Sq3GmdOMMJPZb9TgneFokVfgSF0MovvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GUxoMTpr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VT+FBKtZ;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58DF606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GUxoMTpr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VT+FBKtZ
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1D5427A0014
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:37:19 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 09:37:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796827038; x=1796913438; bh=fXzM1zgjIz
	zoJTlmlocmIjDrM/LIyPpLzIDH7sh3oM4=; b=GUxoMTprf5HTXvy3B1zihcmNrb
	Xv0JlVLWovczKEImX/wfFap8oT0E13nW5XGvMUXELotx+upvtTvLZHVjCvGQnU62
	lz2pQ0f3x3omte4x5EuqhXMT2pg4/zBjpJbUQgwO1aX91sq2AvbL9i4thfGm6M4j
	X+yVaZUGezgkc8q9znYOZhLbouGaBHwQIevZW5SBl4Zrxf+fdPIFSGSAVPKknv7c
	JqPKQROQK71+DlJP4TnV8MUS2zFpEHiqnAstLK0uwNMfcEpOXT48DJyuPXTo0Wk5
	Oh235j6EWfeq5lVhPWQcyGFG8wMJH2qaIWnzRGjDyJutuM3bEjlVeP2ijXUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796827038; x=1796913438; bh=fXzM1zgjIzzoJTlmlocmIjDrM/LIyPpLzID
	H7sh3oM4=; b=VT+FBKtZiVNworThQ0fx2geJ6pAWI7tBYX8pyBFzvfvcylFKgE5
	MV2hsMW9Ek2C9UUWaq9o97gJIliz4+NSmY9mZNsSr3ZC+yPUIUgA0TuZYQMU3EhN
	x8tb2zDksk6gHmNKffqiIErWDqiUKOaiY56hwS1bCG1FbVHytikaZBDJD2l41NK0
	0hRsSRSRz2wJmZSjeUgPnhAYoNaESbAOmH2ojqRZxw2AoROeJxO4EKJBTGa5fZHw
	vU0WKn/9Lwho9kiebBfSiHfxeop+TceVuRWmGso9p0rPOZFDip49DmmPe96WYScF
	dDBooy36Jv0GbWIGGmxy9DLqxR8qp0wQjUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796827038; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Zti2fokp0xMUhgEuXlautxezXl1MN3+LlgBdnq7bunCeRvk
	DQftQr6O626XhWd5bhRCR9zH/oHOxZKHzg+9xyp4+JFYF7KXmFaIyvq9zGx/q+cs
	oLzvIAIJ0Y+Jp78Lyr/LrNbJwcK1VQolfUDdmn+eipUO/NmNZU2dSub5m5zCqdT4
	n3AxMbhn6zu48UcDblwvnfTEzdK2a+cnVjrI084DvdNzleBA/zLCXZX61iQZj4Ym
	78nm9ujxtjb9q2xFMd2GBWc19OmKB5a4srRP5UKzvQoBifdfIqWKm7cqKb+GmLZH
	rlRz8plHY8MBsSv18OobtFmhbjJVL3md/ZPXSCQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:n7EUmR8OJggbDOVoRVwiIbycHn9hmU7JwM9tEVzlAMU=:r0X/u0tlgEJ/5nw6vHGfPVlQBcb9fXCgBn2nw+zJJxw=;
X-ME-Sender: <xms:nmcZa0A9kT9Q3xe7RISk70Pgn7JzauCZbQ632HkWuTj0yWvu7VsWfw>
    <xme:nmcZa9hUDejIZ3_rPiWVkQ3C7NERVqo8wEwvCRfP3W8n_juV0jOc-h7viT3zYOIqD
    6MYv8u8OmzbzSGU2scR288CbNxAUUPvjMlhkq89OeHE0eDf_p-bV4k>
X-ME-Received: <xmr:nmcZa8k98byxJfUX21tXc3D3iLXkC-2FN8DPAA9mk7jrY6WgwTQ5oODzKCHhugpeIeK2hQ>
X-ME-Proxy-Cause: dmFkZTElyCg4nQ3EAy2S3bWSHh9EkP0ab7wFDhovETI107C/LOMaEWwhdFJZHJCZQ0XxLL
    3J1gAjFxRXM0hNcJPzLF3ZQwPS7C+vIZKPft3UKh3nfg4HIzk9szT5ChTZHOimNnkbBnCh
    2QwapHAlTW2IHKfsevn3yIgNYnPSpkZHWOeobCRum6qYXJ8rSi60DRZyo9h+IL6ngeP21y
    pT6IBBj3UeWlC4F8O/8l1nRkLfYBhuXeTn/wKq4XzCdlAO/Qx85IuzpQH/frielK4syJUW
    mXXqBXYD3Yom++Qa+bb7FSaHcScRMRInF9VYsKf2JCfUav0l5sDYTyvpxrc0Y2hWB9PMYG
    EJjW/0A13grFFstilmqPTQSxhu16p4zHQjPLKgAa4QNGJn5Lt11FC2LkMrvy/QLtqYQrE/
    5YlFMnoWyH4UlQj5FV2IsOUeNmwy1j+KKEPdBRJPjZvmEpi9K8aKIRpWsVkd1+zO6ERpcm
    kwAyZOxR0PmFLVcbobclD4g3OsiU/gLBjABOjmdKWeUE8juGrRmf8iJPDThv2QBpQBmvnK
    qwrOA5iLnrCkqrv3rZf0DhHRnY3ZTnEAK396xH/XhLc3MfZAags9/NvDme5GpTprteDOdo
    /8UavkhJpwToGBValig+1eB8sz6J4MldutA4+OHX/CFsXEwP5wWeoBGlVUAg
X-ME-Proxy: <xmx:nmcZa5rypUyr2_AFmajoTHmzEn5u2JMqaZFfACWUL46wdsqb6qSZLA>
    <xmx:nmcZa1Hd15mTj7oqGVHq9XixLym7TyFukHIhtogHlAvsSL0dAjqPRg>
    <xmx:nmcZa1xPAgWJ4mWONv3IG8KSt3YA9HGa3EjIdA1C_lQucGgsgcdCRg>
    <xmx:nmcZa6qFA65JNrLmvz0Coh7cJSe3Go8Dj_PUudKuUx0BPqkLwfe3ew>
    <xmx:nmcZa0EZ92zX-a7k7miINTnXxlSXn0YMfW7V8ZzSv7c01aLEjdjBorC5>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 09:37:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 49da98e4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 14:37:15 +0000 (UTC)
Date: Wed, 9 Dec 2026 15:37:08 +0100
From: Patrick Steinhardt <ps@pks.im>
To: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Cc: gitster@pobox.com, git@vger.kernel.org, jltobler@gmail.com
Subject: Re: [PATCH v9 1/1] repo: add filtering options to "repo structure"
Message-ID: <axlnlGhC4DksNn_N@pks.im>
References: <20261118203519.2379494-1-markchucarroll@fastmail.com>
 <20261130204912.3538746-1-markchucarroll@fastmail.com>
 <axep9Nd90aj4sUzy@pks.im>
 <DNG9PIXT1PHJ.P2KGGKIMW711@fastmail.com>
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
In-Reply-To: <DNG9PIXT1PHJ.P2KGGKIMW711@fastmail.com>

On Wed, Dec 09, 2026 at 09:22:23AM -0500, Mark C. Chu-Carroll wrote:
> On Tue, 8 Dec 2026 07:55:48 +0100, Patrick Steinhardt <ps@pks.im> wrote:
> > On Mon, Nov 30, 2026 at 03:49:12PM -0500, Mark C. Chu-Carroll wrote:
> > > +	test_when_finished "rm -rf repo" &&
> > > +	git init repo &&
> > > +	(
> > > +		cd repo &&
> > > +		test_commit_bulk 1005 &&
> > > +		git tag -a foo -m bar &&
> > > +
> > > +		oid="$(git rev-parse HEAD)" &&
> > > +		git update-ref refs/remotes/origin/foo "$oid" &&
> > > +		git checkout -b grobble &&
> > > +		test_commit_bulk --ref=refs/heads/grobble 20 &&
> > > +		git checkout master &&
> > > +		test_commit_bulk 20 &&
> > > +		# Also creates a commit, tree, and blob.
> > > +		git notes add -m foo &&
> > > +		git repo structure --format=lines >actual 2>err &&
> > > +		test_grep "^objects" actual >actual.objects &&
> > > +		cat >expect <<-\EOF &&
> > > +		objects.commits.count=1046
> > > +		objects.trees.count=1006
> > > +		objects.blobs.count=1006
> > > +		objects.tags.count=2
> > > +		objects.commits.inflated_size=231976
> > > +		objects.trees.inflated_size=16578431
> > > +		objects.blobs.inflated_size=11962
> > > +		objects.tags.inflated_size=132
> > > +		objects.commits.disk_size=163722
> > > +		objects.trees.disk_size=284547
> > > +		objects.blobs.disk_size=21022
> > > +		objects.tags.disk_size=126
> > 
> > I think we should use `$(object_type_disk_usage ...)` here to be less
> > brittle. As Junio pointed out we otherwise depend on zlib producing the
> > exact same results across different implementations and versions, which
> > may not be a given.
> 
> The problem with that is that we're filtering objects. 
> `object_type_disk_usage` returns the total space used by all objects of 
> a particular type - whereas we want the total space used just by the 
> objects that we selected in the query. So the number that it returns 
> isn't going to be correct for the filtered tests. 
> 
> I've tried adding the ability to do optional "commits" parameters to 
> "object_type_disk_usage", but it doesn't quite work properly for negative 
> filters. It works fine for the positive filter test; but for the negative 
> filter, it doesn't. I'm not sure what to do - I can remove the 
> "size" figures from that test, and just have it look at the inflated 
> sizes - those should be the same, regardless of zlib versions, and they 
> reflect the filters?

You should be able to emulate the same query with git-rev-list(1).
So you can essentially say something like:

        git rev-list --disk-usage --objects --filter=object:type=<type>
                --filter-provided-objects "$revs"

I think that should work when "$revs" is the same as the revisions you
have passed to `git repo structure`.

Patrick
