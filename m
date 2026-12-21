Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843947;
	b=reLNbOdNV2pgEJxnoDIAmZC/Yk7vV1wmYBVns3oYrS/bSGJ8efTNPUJQq87Q0BMynzD/
	 HejyEY9gDFmEmcK4sxQYOsND5mK4X7cPpvQZaurjdWx86GIG/+p7O2IEap4bLn1U7ZNtP
	 +/7MPjb9l3UjYW1fEk0bP+GEhEeuXDFoEPems0MWXsomjmALDy9SekrtssgaBghgl10BK
	 gEl7MLvVhGINK0IiUn0NSzdveLlBBxC+pzMgj0gBJvRAWXjMlPt4EDH0Nat7klfZQKYa3
	 lmnv35uq4YS4Jiy457j5sbnXw4UgPA1wYuvHrxdRcYC38jznLptJg5kl4qtBf9fEz7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843947;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MO5IJxP+5gmQCqRAJSTRXfwGOIxb1LOcqYB+vCzCBK4=;
	b=Mro5FLvWGLI/D05Jc60g/pN6hncSy+7nWXrRhkxWLgpsfzBPzj7Cr5TdDp0cfBuRfQ/Q
	 /rzUoQe5FTtgMyp4C5k+ejtAI8D3tWdU3Qc2QL0GZbu+mP2TGmAymwW1Ie7wwc5f/v7/E
	 Nl//VQJjckQQ1CEcCoxnb7sb/liNA8ez5zWviA2aWXHgNW7ubDjMrB/p9iC32baOJKBOq
	 yH/5RaRxliIGi/Qzo6L7vioNca8G6O3lsWKHCNcVjSSfEUTRNYx6Z0DqRAueb3D4nhB4S
	 swFIpUaRNE6vhNo2T1yZEChsBAhjPPuuivIe1gLj6UUTyphsjwkfhYa/t93lQQwXENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OvlXE1Cv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uCG+kpLd;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CD5606A332
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 09:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CD5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OvlXE1Cv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uCG+kpLd
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 60E901D000B2
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:05:46 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 04:05:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797843946; x=1797930346; bh=MO5IJxP+5g
	mQCqRAJSTRXfwGOIxb1LOcqYB+vCzCBK4=; b=OvlXE1Cvm317JNW9dkpYbFFuGk
	wNjLa8mD12cEF9uBvp7yQuteVvWA2hZg/DWwu2gY/ydeUERbXSphnoQNHlJ2Tqtn
	bF3EmpLs0kpYi6+cu6ELuKxTwMfTBXLkcoFfW0T9BZSKSihS54feBVx8uC4f718h
	s2QcHbdXWZih3nNTK0qC9dyX6JkHuF8pN6wUDg8LJoaRkuIjZABQfhsL6tN0k4VZ
	4aP+MAX2XjIgcbQU0hy1Fr/LqkZtVhLkifCSJVr8/hxYwnFIio+O4+b9QNgduCr6
	IhMWFj/5Xa6EJgP5mxrHr7TpOPmEDZsju1q8PYuSWBye7kHtU9Vaap02AR4A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797843946; x=1797930346; bh=MO5IJxP+5gmQCqRAJSTRXfwGOIxb1LOcqYB
	+vCzCBK4=; b=uCG+kpLdw3+dcYnlP8KMSLLQw5AfcUmUufZCtQiSkfeDh7PLAz0
	xZJXzNlH26TzQxrTRg5881EQzGF3J1yZ0MdzXkdpk2LhFzz/SODd1WvGLMlMrbtA
	XAPdBLvH/mPyCNxEwECHftUWPZzHj6yrG+x6OD7w7eXC+1HVnp7PUsnDzDBGQEPL
	C4mZhHvN3fgTPalQD0p1F863k76btMHw2baKQ9i5Xi9EHExAqLUxGeWhiQxr8VPP
	2M/BE8wyx6D2ZB47c7C9JgI+uyNUNrPKo4MjyHHwd1H1LCoWwWoVE8v2nyL/p+YS
	D0XmhrtJRqRDQF6eCk2QgcZazMbs1nsikzw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797843946; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UNOy+1ZmaKcCE/k5LLZxR/iKFloUHHx5bhjovOn83T6/jFn
	fX24kkzqEYPXcNjYbrh7MUnxoe72nBybheU6Av9rzaM27HbMCBbZmZd3a83f/4uQ
	Jja3MOiGdCTOyEYZNwJOvx1GzCnW9J1JH7p/f0jfs14igMpMwBpUeISR865wb6EX
	FLANjeh2Ucpc7+3u/lvtqS3s83BKE1H7uMZF2AaIo+Gce2+fcomt1s4ps8KTY0lT
	SbxK4wwg9eUDepa2ZBf075SHI3n8/FyoAyoKiEVEl9s/xMUus1HvaGmdaNgq2FxL
	EbdGU2gt/aeU2pEPoOLGuyXjqYUhjSWLNlE/RdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NkdnIs9NrzqL3F3h3vmoYxfDOlqH0nClUmjIYN+ecIE=:hvvVt3svNUSrK5pNH8ns8hYtdeM9CJLc/EcPxf4UiyA=;
X-ME-Sender: <xms:6usoazBDX4hGy6_RRKxIC8-4ZtOwGTwQ8i_vBkfc-NqU8l01K4kWTw>
    <xme:6usoa_hawA_pEc8PFIfJ2P0pUL70a-XEMQPJJzGqMlmaHsmGXGl_IAFbVm7Wk4WYF
    sWajAJ_5fykWpe76L3I_SW0iDXf5wXZLLjaqpJJxPIBXSETs4uhbw>
X-ME-Received: <xmr:6usoa8OBiqe4IM19tQO4o1brm6FOi8hTo2Qyvn_GI_kF6MHUub5eBw>
X-ME-Proxy-Cause: dmFkZTGS/TGkksLsAtsoQm7n22WXlmCwB50/5gdJPfJjrHCZq0a2yfj4CF8cAPrur2kpv6
    5t5HNihdZlUOdiZ7jDHLEIB5NCPz0so4BJXjVVV23avUyB2uMg7wmEt7TRcy21nSBdccGN
    TGapejxRNdzc1vWjKmyVKI+6E4iz8bD2jxWofLcTUSfYICLj6xMnAOJcMCzHWJnY68BzpX
    +ErY7J6xu3Wl2TskQJvkatw/3Z2w74b2UIXmrA75R1h6jsjute3t5AclbtClFJWPrIClkK
    IxAi9d++53ZUESk9jAZQuefe63Y+BJYStYqKzh7ob6hhej1g6uQwhOapfh5aU6FK+v8ld8
    kpMxmbv/ee7KQ3KF4kUSkfHeAPV5jRoBTSKpTVf1kiLq4vun2JDbh+T3M/KWsxsuU+bl/O
    FI51wO4xAb7/YdJuWy3sQJPhywvoSax1QZx4szxM3fwqYjDgsddSXIu5zN626+LZuuBE9s
    3jj3jXyTFJ/+WsrXXXBAzlnFOOJGmLsVRN2H1vf4eYmcSwTGUd2p7tXDnRNgJJc5UxWi6w
    0+66aAn/ZiAf68+mTvi7/R3JPMl/Ugi9M5/EjU/I4FNEEv3jO/ocyAUKFDWfKZ4a88lKGl
    +6dLeh9UMLp4GBUGbcTg+riFlLQIKwYd44zQ2v2hL9gY2Ljyv/+dCbTwcQRg
X-ME-Proxy: <xmx:6usoaw67LKjuBfFDBvKASvdiUOW88uUragIplFTs48CxcA5aqfwsaw>
    <xmx:6usoa622yEnJBGyVPG_sOLwWka1tlEFKX6_SNeKXmjUAqAVSMFCzDQ>
    <xmx:6usoaxYhqcnYPemyNiWmyVe0eqwmpelZrhlhOks3dna_r9vW1wJepw>
    <xmx:6usoayCNmUDEt3dZTemtSGTMf1hWNUSuQL653a9nB8PJs2Ik0-Ue1Q>
    <xmx:6usoa2apBeO1ZMFM7tWt7javPK954vkBnJWnEHim3LUDOAkyO5D07mtQ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 04:05:45 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id bcbfede7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 09:05:44 +0000 (UTC)
Date: Mon, 21 Dec 2026 10:05:41 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/2] builtin/index-pack: fix deferred object checks with
 "--verify"
Message-ID: <ayjr2q9VBS9V9Ncj@pks.im>
References: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
 <20261217-pks-index-pack-fix-deferred-checks-v1-1-ccdca1b1d3a6@pks.im>
 <xmqq1p7dhwym.fsf@gitster.g>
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
In-Reply-To: <xmqq1p7dhwym.fsf@gitster.g>

On Sun, Dec 20, 2026 at 04:49:53AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > @@ -2108,14 +2128,16 @@ int cmd_index_pack(int argc,
> >  						pack_hash, opts.flags);
> >  	free(idx_objects);
> >  
> > -	if (!verify)
> > +	if (!verify) {
> >  		final(pack_name, curr_pack,
> >  		      index_name, curr_index,
> >  		      rev_index_name, curr_rev_index,
> >  		      keep_msg, promisor_msg,
> >  		      pack_hash);
> > -	else
> > +	} else {
> >  		close(input_fd);
> > +		setup_packfile_for_queued_checks(index_name);
> > +	}
> 
> In the --verify branch, packfile_store_load_pack() calls
> add_packed_git() on index_name, which strips ".idx" and stats the
> matching ".pack" file.  If someone passes "-o other.idx" with a
> different stem than the input packfile, add_packed_git() returns NULL
> and queued checks fall back to the repository object database, which is
> the same limitation final() already had.

Hmm, true. That raises the question whether we want to detect that case
and maybe provide a proper error message if so, or at least a warning.
Maybe something like this?

diff --git a/builtin/index-pack.c b/builtin/index-pack.c
index 81253b3b7d4..a0fc1e39205 100644
--- a/builtin/index-pack.c
+++ b/builtin/index-pack.c
@@ -1620,7 +1620,8 @@ static void setup_packfile_for_queued_checks(const char *idx_path)
 
 	packed = odb_source_packed_new(the_repository->objects, "", false);
 	packed->initialized = true;
-	packfile_store_load_pack(packed, idx_path, 0);
+	if (!packfile_store_load_pack(packed, idx_path, 0))
+		warning(_("could not load packfile for consistency checks"))
 	fsck_options.queued_checks_source = &packed->base;
 }

> > @@ -181,6 +182,12 @@ struct fsck_options {
> >  	struct oidset gitattributes_found;
> >  	struct oidset gitattributes_done;
> >  	kh_oid_map_t *object_names;
> > +
> > +	/*
> > +	 * An additional source to consider when reading objects. This can be
> > +	 * used to verify objects that are not part of the object database.
> > +	 */
> > +	struct odb_source *queued_checks_source;
> 
> Because fsck_options_init() copies from static defaults via memcpy(),
> '.queued_checks_source' starts out NULL for every fsck_options_type
> value.  Unlike '.skip_oids' or '.object_names', fsck_options_clear()
> does not free '.queued_checks_source'.  Mentioning in this comment that
> the caller retains ownership of the source (just like '.repo') would
> make the lifetime contract explicit for future callers.

Fair, will do.

Patrick
