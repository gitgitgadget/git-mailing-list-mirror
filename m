Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826146;
	b=T3+r5wNCITnV0mXudz25ntGd8KMjoh48Ta+eKPNs4GhtEzO+YJkOaVh12nNvkkq+3oEX
	 KYzJoaGYD0xViFvILGo2nn7+Amrg8x1B4s8DOlAs0gxeVX5qJL3qYboDTLhadd7f6gWYx
	 tET+2HXX15ZCx4lXODQOoZ++twBWb/gSDLgwr8RhUmVWuZYNTIIYBB6DNP/heRSymReKI
	 oTYGoTUEPGFymZigrrfB7cwtvv5l/C0+XTIDD8SHR7yC1s3L1WyA8MpBrtQuRxDQZ0fzI
	 +XG9sUFR/KgjmZv/RS2HoH0v8633WloYzL8P+nlR/2wdqpgrO6IgeLuIi9uxP/u/kUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=43UuKrqP+GZwpqUjoea6m0TY/BP05VW+lNjX6Avjne8=;
	b=LpQuFiN8KMNoq/2bb8IuOZQhhOsTaxuVPrMEJfZHfBwgdaVcamRh8TgPl7QtU0xOPWzK
	 hV2bRteSS0kmqtma5BYQdRhrikLv8plJA5vcydMIStZYX2e0g6gRxo1DYtxvnRXJPK2S6
	 yxZreMfCXx4YSPkeeyi0cfyiK91YHen2u/Q/Nf40XR6l8UeWoPOl4VbbM1G5HHYm3mDD9
	 Oph8ngjcy1+HkUE6eIEqjB62Tv5TOYu1PRYtv9/Bxbq0IEx29vtTEq86AuS6T0T8tqHM8
	 rN7OjUCo6OaPBxd4SIIJT9EYdeWsd7HT9mINZJWhN1jxKgrdu2M8TKvLXssRYfjRvYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=M6gRsJhF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=StQWBXrJ;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560E7606A68B
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 560E7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=M6gRsJhF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=StQWBXrJ
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9012E1400100
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:22:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 09 Dec 2026 09:22:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796826144;
	 x=1796912544; bh=43UuKrqP+GZwpqUjoea6m0TY/BP05VW+lNjX6Avjne8=; b=
	M6gRsJhFn8PYDlkv8FCNnNrO9mhf2hzO31orjBFWvUaqXv+nHpfp7mI51pv0Os7+
	CyDuWGykIZU6UERmb1C3Yns+N8dclfK4tkRGLf3VtHGK1wIO/8+ilC4iaizsOeqE
	RQdePFVjI05K/dAR57VPHeGgy5fb8iM90ouePYEJEE55BR7l2AQDRt2LZ+TMr4G8
	gj6waJ+nQvBKCoU6II+5o7MRif8upz7l4hT6YkEL9hJRvo8XeoqLWE0eRJ69l1SX
	4+SI/y+t2edFnUEj5QogpN7usq5soZGhnBUUSWEu/93BrPdWJ83dAB/6f6DIaXwi
	RV0kTHYyKI0txTE67Gbckw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796826144; x=
	1796912544; bh=43UuKrqP+GZwpqUjoea6m0TY/BP05VW+lNjX6Avjne8=; b=S
	tQWBXrJm5/b6I1JmOGyL1PnCtU5RyE1xXp/guiml0vbHCt4yCvzWKx69RmOATdEY
	wOJujAhobnr3zWuCHbnNCwWgjzoJz74QCq5Br/6OQ6CtAwV6KeSnXVqAFrwvPogN
	anwvrYQSyfRRDVuoOKpSRZhsMmGUvX06C+OSP44fv8zq6okVssfxtYJTZBkCDUsw
	OgSEctmYzrS/LFOZ80pc1SuwqjtqNcZ64MvI6NttbXa8HKLPNb1yKGEWorwqkkWX
	aEPe5TWJdge5YQpS6GNnbeyIRqtgxkpdHM5XGjw9M4sGPl4BTVucMFfKBTV5+FiM
	+LFdUvYMUD6o+sPSAfFkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796826144; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XQnSBKl2QfypzMfm7j9q18oBjQt/fGdBZmNkAQAuuXI95Rt
	ejrqpcqr1xAEFTwk5J+TVeOhtXTipRBqbRuXpPHOld+slkWtr7UjQ3nbuT3Rj7cP
	udknVQZK4pIWeUsveECKHozuXHmWIBqJ5e8/nKH0W1GCz/P97nxDC/NIJUFWT2Lf
	J5udsebG6kGuExK7Ez2kuQ3ejuzyOeRzh3xqkTho8l8WI+aXWzBSNbETMjWlPSgb
	QFNoCcE92TyW5rmOTNF5UdW4/ZawUZz9C0x21mw9v02Pv4ufULGD7pNQsKs0SzYg
	jokVZrZ4dWGoRqNuA9FAy8BR57vRBjdNdxHbuMA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dk3j98T4rr38iyYn+FF4VtSfk1ULugj80A7hAPJx9fw=:yhT1WrZLXgEEDDdRhmU4XX0qkpYZpIN20Lv0eaz2eyU=;
X-ME-Sender: <xms:IGQZaxmEMCN-_KJ8xZRfV1o6TN3t7B9knL9zZ_nf4_BqzNSHIs94hg>
    <xme:IGQZazubjyJQBbRATDwCY5mv946o3wvINEvqy3Awtbwyji16TiaADtCjxQz9j-dWZ
    eoAHfiihQcFBLx2c33IbYzmhOFXjaHi1NbsWWlLs1bHjkqGIPexHGQ>
X-ME-Received: <xmr:IGQZa_-sEqTf_E3yjYNNbyjenrYDcydMn1w6cJoYiJCpajnjP6Af5GfxBogZbvDt_BCo2HFAYmFvs9x1Ab5dpMLF>
X-ME-Proxy-Cause: dmFkZTGGxW4GlGdJ6RuGJ2pL6XIu9NiFmFx1TjOCCV4lDcHr8BATO+J7mtP6ODW++tkZxe
    /B9CwuNpSmhGyy9xIpqwUYoqYw7CitlSAaha/5/O/GHyQAec26/eUvFwF4jtaKsk7lAOUF
    E11u7YppW+j8pXE3RZHxyWI6+JUM58621v+XzUDws8CCPuWA0+RCnYiTpqbhbS02qHmRHR
    H1beMrj/+/OXuQIjDM0Qf4bK4R6uWIT/ebZuoJVDJRAMvnORBX7ZozmHjItbmxp+eoLnLx
    bm1FA4SnNJjqQ70XqXPbecojNarBFojJ94p/1uou5Hf/P1xl4FGvNrixHXh1WUsWm3HvYi
    bjORNaXgKm9/WVWDvMfLXN/kMw0TKjHLbclsbinh7GgfH5j3902SMuOmZN0dnVC9ugh3bs
    7euMUxzaLmKZD8VpnJ2rZBXQTd2SB1Uc+KlHyLuZKNGYXfl7qMeiHnWT6x+6efVgvQjkG0
    qCIv/uq2QqenrGASflMoqZiW9DQdhON23L24sHBLpjAwpvGIHNNQ3HWSovtM8vHS/F+DQ1
    VaD8OaY6NHoqF8+hprtXaWW10V5fodIPGdfPE0TxIB0csMgaGoxlvmWIAcAgBXFknGsTu+
    rirVKiYcEjTz08voGrfbmUg1J6GzLJx5RGo3dKDVeFLpDP7ijUx2pQC0CEhw
X-ME-Proxy: <xmx:IGQZa9PsFcaJDfgMmSXhmcr1GweNNv3txXgd8pBXE9rHNY6bi2t0fQ>
    <xmx:IGQZa9EktYtpAumcR8eT6ywe1UNULGFHANEVZ_fTjr95d7PvO4Kjpg>
    <xmx:IGQZa7TM3G3aXHJ1Kp6UmvctWWlX8-nYpDzM_o9dDPH-muBoYsw2dA>
    <xmx:IGQZa6soFksTZ0i1HlO4ctXaQXL9hkG6p6vUOpnbYxg-ubsRZkKepw>
    <xmx:IGQZa8d0WgjfAlwju9yXNR14UWr9MUjA5nxFeW4ghQpBWBPQ5JvUlxVT>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 09:22:23 -0500 (EST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 09:22:23 -0500
Message-Id: <DNG9PIXT1PHJ.P2KGGKIMW711@fastmail.com>
Cc: <gitster@pobox.com>, <git@vger.kernel.org>, <jltobler@gmail.com>
Subject: Re: [PATCH v9 1/1] repo: add filtering options to "repo structure"
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: "Patrick Steinhardt" <ps@pks.im>, "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>
X-Mailer: aerc 0.21.0
References: <20261118203519.2379494-1-markchucarroll@fastmail.com>
 <20261130204912.3538746-1-markchucarroll@fastmail.com>
 <axep9Nd90aj4sUzy@pks.im>
In-Reply-To: <axep9Nd90aj4sUzy@pks.im>


On Tue, 8 Dec 2026 07:55:48 +0100, Patrick Steinhardt <ps@pks.im> wrote:
> On Mon, Nov 30, 2026 at 03:49:12PM -0500, Mark C. Chu-Carroll wrote:
> > diff --git a/builtin/repo.c b/builtin/repo.c
> > index 84e012f83f..ed032a3054 100644
> > --- a/builtin/repo.c
> > +++ b/builtin/repo.c
> > @@ -947,16 +953,23 @@ static int cmd_repo_structure(int argc, const cha=
r **argv, const char *prefix,
> >  		OPT_END()
> >  	};
> > =20
> > -	argc =3D parse_options(argc, argv, prefix, options, repo_structure_us=
age, 0);
> > -	if (argc)
> > -		usage(_("too many arguments"));
> > -
> > -	repo_init_revisions(repo, &revs, prefix);
> > -
> > +	argc =3D parse_options(argc, argv, prefix, options, repo_structure_us=
age,
> > +			     PARSE_OPT_KEEP_ARGV0 | PARSE_OPT_KEEP_UNKNOWN_OPT |
> > +			     PARSE_OPT_KEEP_DASHDASH);
> >  	if (show_progress < 0)
> >  		show_progress =3D isatty(2);
> > =20
> > -	structure_count_references(&stats.refs, &revs, repo, show_progress);
> > +	repo_init_revisions(repo, &revs, prefix);
> > +	if (argc > 1) {
> > +		argc =3D setup_revisions(argc, argv, &revs, NULL);
> > +		included_revision_args =3D revs.rev_input_given;
> > +		if (argc > 1) {
> > +			release_revisions(&revs);
> > +			return error(_("unrecognized argument: %s"), argv[1]);
> > +		}
> > +	}
>=20
> Okay, here we now release `revs`. An alternative would have been to do
>=20
>         if (argc > 1) {
>                 ret =3D error(_("unrecognized argument: %s"), argv[1]);
>                 goto out;
>         }
>=20
> So that we don't grow multiple return paths and have a location where we
> free all memory.

Yeah, I saw both approaches in various places; I've still got that
academic's aversion to goto :-). But I'm happy to switch.

=20
> > +	test_when_finished "rm -rf repo" &&
> > +	git init repo &&
> > +	(
> > +		cd repo &&
> > +		test_commit_bulk 1005 &&
> > +		git tag -a foo -m bar &&
> > +
> > +		oid=3D"$(git rev-parse HEAD)" &&
> > +		git update-ref refs/remotes/origin/foo "$oid" &&
> > +		git checkout -b grobble &&
> > +		test_commit_bulk --ref=3Drefs/heads/grobble 20 &&
> > +		git checkout master &&
> > +		test_commit_bulk 20 &&
> > +		# Also creates a commit, tree, and blob.
> > +		git notes add -m foo &&
> > +		git repo structure --format=3Dlines >actual 2>err &&
> > +		test_grep "^objects" actual >actual.objects &&
> > +		cat >expect <<-\EOF &&
> > +		objects.commits.count=3D1046
> > +		objects.trees.count=3D1006
> > +		objects.blobs.count=3D1006
> > +		objects.tags.count=3D2
> > +		objects.commits.inflated_size=3D231976
> > +		objects.trees.inflated_size=3D16578431
> > +		objects.blobs.inflated_size=3D11962
> > +		objects.tags.inflated_size=3D132
> > +		objects.commits.disk_size=3D163722
> > +		objects.trees.disk_size=3D284547
> > +		objects.blobs.disk_size=3D21022
> > +		objects.tags.disk_size=3D126
>=20
> I think we should use `$(object_type_disk_usage ...)` here to be less
> brittle. As Junio pointed out we otherwise depend on zlib producing the
> exact same results across different implementations and versions, which
> may not be a given.

The problem with that is that we're filtering objects.=20
`object_type_disk_usage` returns the total space used by all objects of=20
a particular type - whereas we want the total space used just by the=20
objects that we selected in the query. So the number that it returns=20
isn't going to be correct for the filtered tests.=20

I've tried adding the ability to do optional "commits" parameters to=20
"object_type_disk_usage", but it doesn't quite work properly for negative=
=20
filters. It works fine for the positive filter test; but for the negative=
=20
filter, it doesn't. I'm not sure what to do - I can remove the=20
"size" figures from that test, and just have it look at the inflated=20
sizes - those should be the same, regardless of zlib versions, and they=20
reflect the filters?

  -Mark

--=20
Mark Craig Chu-Carroll (@MarkChuCarroll at gitlab)
*** Software Tools/Math Geek - Software Engineer at Gitlab
*** Work Email: mcarroll@gitlab.com / markchucarroll@fastmail.com
*** Personal Blog: http://goodmath.org/blog / Personal email: markcc@gmail.=
com

