Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304000;
	b=38ODhlBzCRjlN9K5PhxmNB4VuJPjE9nWAENJk7rNQdoIqBTn8hD94VLKgnXvUhfynQTw
	 ICPzOVhUh3WPqjU59kEOGslYR2eD1fRNkh8ndc6h12Sra5QRiD968eWy/NpylWAPC2WS+
	 Ft1YoRGNVfIEHq8PqVnrFDPGBYVTaNzx3Kdh1P8WCg4pqGqKm44UYOySB4wMksMcCMn8W
	 4XfXt69XPQzglGHdxz+3266kxs2lPie3DHmhh+XAt4hRln/CXW4ezjW1dZ5yl1ACoI08G
	 tvnlzbEYsjnkt16y397acG5P2RWNzk9Pkd6WV0AUAOw3hrYGY1IWOVxAhMNp3V9Ra6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304000;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3e1dxQ72KMDBpqwzhpDe1rK339MniXlm+NrG7LJGnUg=;
	b=Zt/02ik5zrrpIzbho4dkISLQFRv6tiaBWvkLBU2RawkzLI3ZDgXO0G71C0mGt05KGWIN
	 r5+6zi1VmO8m27/NVZbjUcjXeQ16zYOxW2NEVtpnWiOVRtJj+EDzWLQWLnGHXELRwF4FR
	 hC1AWJNYgHTTcLBLKkOkgTEcFrQrYyEe5gYBSLXgMGJ4Qom6DqzGTsNsWEUaC4DyqkT6A
	 8y4wXbSrSVROZI9plRSvoNUG9yZyhWDt1w7J0eDI3JOG+TsJRWa1A2fAt7qvNCM6Bs0xL
	 CihKiBOhFUU3TIln/+V4/K/JBIYfnxs2tayfVN8WwL40eHC1vxLPUAy+Od3Zu+Jjsaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=EMso4qsj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bagGudAh;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA409606A32D
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 13:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA409606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=EMso4qsj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bagGudAh
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id C6BFBEC1DAF
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 08:19:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Thu, 03 Dec 2026 08:19:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796303998; x=1796390398; bh=3e1dxQ72KM
	DBpqwzhpDe1rK339MniXlm+NrG7LJGnUg=; b=EMso4qsjDNMfVD5NkG88J1Geze
	DM2pCmBVGjP2VlafARoM8u4rCpgyNRMSUADIMzvzwYaUKVHVTtmYntVst8o4ZvT+
	s1CU5YdXmErj51B08Uknkl3kTR+hohQ6z2L/teE/Alr3QBfcnp8uLQkwsXaXl5vD
	48RVPI0da3dOIjgn1Te4xpvy4mv9/hnWLSnfjyVzmRHuna9Q/JQjIb2qHziaN8TP
	2f8p55Haql3qNZKAp4gmIqR2TcwBFXLbuIiPYuQj0GwKnH+0NBjPQObmxyDG78VQ
	dJbWgQ43DDyZCvfOqkDJeCQ0V0CuowHepuUSvbubhqY3b5Uf7k1rot5T6RaQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796303998; x=1796390398; bh=3e1dxQ72KMDBpqwzhpDe1rK339MniXlm+Nr
	G7LJGnUg=; b=bagGudAhUO+8eibXrpMu0+4ydYS6KAJhmLSBgDdgWf3F9IoNLlS
	e7PCZ83ul0HlO2ZazIHq7OrLUnvBMaip3hucsx9z3QqiWREpRy0bWZjlQ5LiZY+s
	tXkzPMbdAYbbV4WgLEYn2ytg1gZ2GU0YyVidM4GVMJ0NDuslwa2m5bCYZ9Dcxwe1
	hA61cvtjvysa+wgwmt9fiqWq25nyzzG4PcUSaF0RFKPFsOOCHjxS/RH9KcnXW3ot
	tzVkyKp8diX06YoXKtxDHRKL+3w6FRa5Gsd3axyysoReeO9REXjyyGDuM1Y4Mtt/
	3K3T3CwCJtbOBS4pfTuAjWqrSlDZi1Sm0Ug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796303998; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Cypw0mQc925y84j+pSLCiyPJ8mpcB5F0F7ZsQ9M+VVnShea
	l9PbvGpAfRtPFQOAGAv0XVJPkuL8SkHTGJ5G39LIn3BbixNq0SSdvo6BlyApVaT4
	tQ4mOXwBEDD/wElMADs66aPWFrCOEkTiyWhTqxj3F179bDFtHYAbmQ9Dntq84Tv8
	EQ5qLWqiGXghty4fSeXX7HlSF1ArhMhXMlTE7XVFWGLT2imzEJ5/GWHqnCCCUj5H
	JKaDImFeqe4b5oWcp5kJnw0BMJIZoCaqeA4SEFKzOtFXjE+SvQuOvqF2AE6Ya9ck
	xeFzWdsjn0gGtETHhK4lL4q9QFhgBGZFBryUOsQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Y3Pqbf8uzlYrKLBIiZ+U1IdThmGMcX+XoOvUrWWuTl0=:Nqb26FfvLWd6oSARLZ7CmpRNawgWUQy3GfWWgCKxxxA=;
X-ME-Sender: <xms:fmwRa0Ptl5gce0yA-pOVYQEt8gKtmpafnUdNLASiAsHfwPIjKZpb_A>
    <xme:fmwRayYvcP2rrjj_LF3BPtUs0ypYT0sufijZj-LUhzbjScUHQ7NaQvsBXwQ5NDAel
    SQpb2-CpposVCl2vZkKw_cpYITnPE5VzBkGpQvA8adKD_-VzbFV-5U>
X-ME-Received: <xmr:fmwRa4o_plLqRVo8IO8ucGyo1H7yZ3Pec4uzn6us_B0LK4XYyVMF4w>
X-ME-Proxy-Cause: dmFkZTFXWjLeNrWlNbJTH829hpT8UbEr8WcuH2hWUhqqF7oB0llxr+uld+UALLgJto9g60
    Ro5Ia7Gi39bgM6Pu9GFeHDqUnlVV+nzYWiCBUVPHEU7vvOvU+BpoD6R+NwaIMF6MjX93Fr
    gILe4yON+D/C9ANIj9NlakZoaX8/F9nAA2qDi0TXM17ZXY8JhbIEvB1VQ2xtTVvZCzD4Sz
    NWBuKDn3V8YxABGMokZL/0xb0STvrK7wcr5uN4b9SgPKOu5Ku5TJ6SqYALg/5dMGN+2srE
    HfExiKzi69MIAfMF1/xc8R2tMhJ33iivQwmwr0a/7VIUyDQbauWR55kCb+Bu4BAdcADWC2
    N+Pk33LsNVh79RHlJRXSOvAS5Yq1CWw802eqPKa49abYp9RwVXpdcfRTU6THAezVZ/+weQ
    fTWMCqv0yecqcHCtWHuqFZsqsUrMipXnQsqEeK3j/Lb/GoYZowbHRbmWxZUC1Hax9uWSr2
    Xwa8Y20B4b3PN3FCSwZMQuR0CCy5yGyGU6xOq3eLPnurifT7j+rmKwi4rXYF/hcPxJGTkb
    yPFJE9TTwtddXHVkilFH65xkMvLGErCZrZE68l2bf1K73fNndvvh1bApj6K+a34y4b3koQ
    LdGC+BPojjsQvqkyzMFh2koi4LJPKHOqfTyPmAjWOlY103ng216U3tiQ0SQg
X-ME-Proxy: <xmx:fmwRa2aN4bXGhunSllECPDRGbQL1JUOQavKG2nCFfO7Z7JpSnQKIWw>
    <xmx:fmwRawRUfE5sk-3K4agcjGvXu96Atq1SZOjAt7IszOyOpD0lpACAog>
    <xmx:fmwRa97erBSQ-vpfpkS6ZVs9GeElguEG-xU-DWXxdt1LPhrdj8pmMA>
    <xmx:fmwRa1xiUYSMW23VG97QF2hmLUu-xlDBg6FuO0aZBPmIyYkp8kg5rg>
    <xmx:fmwRa-YEHLk-kqgdmJr7J4qyE8-JZ3Hc8_bZPwkC9Mop_LdZOHds8dXu>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 08:19:57 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c4c87d66 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 3 Dec 2026 13:19:08 +0000 (UTC)
Date: Thu, 3 Dec 2026 14:19:04 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: [PATCH v2 3/7] commit-graph: simplify reading a single commit
 graph
Message-ID: <axFsSLb5MBzrt7EQ@pks.im>
References: <20261120-pks-odb-pluggable-commit-graphs-v2-0-31f2341a9932@pks.im>
 <20261120-pks-odb-pluggable-commit-graphs-v2-3-31f2341a9932@pks.im>
 <b2fbb878-0bd9-4bfe-b337-8fb9bc4edb0d@gmail.com>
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
In-Reply-To: <b2fbb878-0bd9-4bfe-b337-8fb9bc4edb0d@gmail.com>

On Thu, Dec 03, 2026 at 04:07:22PM +0530, Kaartic Sivaraam wrote:
> On 11/20/26 17:52, Patrick Steinhardt wrote:
> > diff --git a/builtin/commit-graph.c b/builtin/commit-graph.c
> > index 8194a528406..2a5a75dc22f 100644
> > --- a/builtin/commit-graph.c
> > +++ b/builtin/commit-graph.c
> > diff --git a/commit-graph.h b/commit-graph.h
> > index f0e7cc93461..8660c7fe698 100644
> > --- a/commit-graph.h
> > +++ b/commit-graph.h
> > @@ -117,14 +117,12 @@ struct commit_graph {
> >   };
> >   /*
> > - * Load commit graphs from the given object directory `dir`. The directory may
> > - * be given as a relative path; it is canonicalized internally so that graphs
> > - * loaded from the same directory compare equal regardless of how the caller
> > - * spelled the path.
> 
> Do we need to capture the canonicalization note somewhere else now so that
> we don't lose it?

I wouldn't really know where to put it, and the way that the directory
is derived will also become an implementation detail of the backend. So
I wouldn't want to document semantics in the commit-graph layer yet.

> > + * Read a single commit graph layer from the given file descriptor. The file
> > + * descriptor will be closed regardless of whether loading succeeds. Returns
> > + * NULL on error.
> >    */
> 
> Also, is it worth mentioning that this would leave dir and filename unset?

Same here. And also, it's kind of obvious that it doesn't because the
function only accepts a file descriptor. So I'm inclined to leave this
as-is.

Patrick
