Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244894;
	b=SkU263qUTVqbhuqGf2Ezq/epMhdVlXxPvmTmrfgK+N+2GbqNoMXZFxJX/kj3LYIuFn5S
	 GmgDviuHIwWDx9PjK4JY8QFSEKfAzktTtcNd6Esn7JM4BHS1fZNFrRyfY1tuxE3sWKKDO
	 sNCaushF6TNbTAXfJQx2d7JxOZdz4kUQtfesATeBr9H+S0FTpq1DNuWOAbLSIWVVdkUIU
	 URXMGo1puteb2umc8ht+N+21WR0MU2edFU1Y20GR6qkXQy7wdK5iUiaFoXi8oYwY6V3ku
	 YUwaLtG0ozHsY8xZyoHyUNKC2u8FTy1nXwKIhRoHZPizQItfWuNxlyGBESd1IM2Vlkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244894;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0WudnWcSQHiI746O5wnf9pkhZ7Fu4YRe8P510u9+YDs=;
	b=v5je+ipkw26PhTX+dRR9lC8ZDCou6Eiis41YuMldR0Qh9fgc3C0CXZOwUyOhJDseYPdu
	 YNfSZy+WT9rqhP6x7nR+Hpa7gioUk8/zzZrzJU8VGQX5TpZ5sFHOuT9Gy5mgkF6o5JhNz
	 JNKgVDPdtdHKbj6FxGxKfDw3j0P/XookTUyz13+sgMzzqT5ZIOTHhYNCacaRlMOJpiybe
	 hOmH8tPge/QKDjwkvfGcwYzKfDQoYtMbYN1+wqWcx5e5E1YXVszhhQXF89g9LnQSdmFJb
	 Fucuf1ZSrb7NCAWsUph0e8zkIAtT5RXnvUGqsx2wYN3UgmDcZB9z+3NqaWi7/KzGjNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FnD3l7kd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=X8vrN33j;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238DF606A33F
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238DF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FnD3l7kd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=X8vrN33j
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 4599FEC008A
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:41:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 05:41:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797244893; x=1797331293; bh=0WudnWcSQH
	iI746O5wnf9pkhZ7Fu4YRe8P510u9+YDs=; b=FnD3l7kdYjtnZ3sX0T79uCrjq8
	FWf4wcJvuXIHr4S/LcygNjROvoqNUQyoqBVPMYAM5H0+mYdUGkFqT3waSbJ4xfrY
	QDYRwgzpDj8bnujpmEiSbkNCsAOzD93h6Ujl47NgFqhEVwXQ/3S+XaPnYCqCQvtD
	HnGkZYJguKv95weovWcNapOmYfhgHXViHlnxuxPlrifTfkvKlVqNyUrfFsm7Fyfj
	hnWradsIW3MyL7y7J4G3rI6dD0UcjTgrIhARkiO15O9Nfz/KEmcYRc60ibl1qhef
	AVwP+rSCnrAVCBvTnutyXtA8P4IcBYAFYKnYxg3SdZeY7LJ03ZFlUaWcg3nQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797244893; x=1797331293; bh=0WudnWcSQHiI746O5wnf9pkhZ7Fu4YRe8P5
	10u9+YDs=; b=X8vrN33jHpSfZx23bsPNExQ6TcVOHshah84lqF4j6SS8LoRTCX/
	6LKhv0fjDIOem6SCyyLB86HMzejFizyNdlkcjmCvGSBjvq1uTYceWt5vH9IvaT7g
	YmSiriA1zMy0xx/XOIIYCihdzf76/qaSgTExzI5Vhahi4cwX6wAPsf71SOxkSR8p
	EumZ58i1EIKY+P6oeynY33lF8bafXvWbj9+yc+B9VUdS4DWwoe8R/TvW6dcAEvK+
	N38CiZRsgt516FAQhSj+RSuQG0Z3bKXZI8/lIxMdojp5DfqlQUUvfhhfCM0wH66T
	5JQk1P6Q4dH9znPloAanAzG+bL5BOnMzLxQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797244893; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ega1aA5HbsSkOCJoKCTpWhdzeiAHrBjr/UEaxssjCtZF4j9
	pc5nibZyQMVb2XNYuhlrJQ9RjFOqBUVvWOcz8L2fHl9Sz1nCHOtX44cLINBfXWvb
	D/A0IsXwLFkYknimaFX+nyDENQ4YmUrDMigm/ONscvVe6BAiyB2uxdwFeI/mv/qO
	Z3AON9oqq5JEOjcODHKYElSH4LdmK3CqHpBSXT/zMcZZgvtgejDq1Uqv22t6S1ze
	O2ww9E/whBiofrHD2DM69p/ZaIhVMTA5QlomXKJEoJcwITmw+RM6f9jNNGKdSPSh
	gz3/qhcy2+1Vgf0A27r12T6FfopeRFyYfSB9QwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:C9d+VYExwLdUDSu+sHAyt+kKFkRTTs/yLnCAsYJg8fI=:cTnEi3IxTcFnxMpcBZm4Zf0UKfX2/53m1fPUnw5z2jw=;
X-ME-Sender: <xms:3ccfawaH6sFF5JeWVs_FZGJHRUPcJX20X51TZhgXMTaEBnR_C0u4yQ>
    <xme:3ccfaxaBRsyPpDpar0Bby0TfLMCtQArS2bwAKqs-AXDGD62_dw32DNV5Y8VU9uVHx
    RWCF3_S-LLZITjziK9UpflBucLS0B85X0WdFZnZMvFL2zmhiQ5nGaA>
X-ME-Received: <xmr:3ccfa4mwj5rYP4zcUI9YGS7CJtVG4fhUD06Rf7JANMZMK8B3sa37NA>
X-ME-Proxy-Cause: dmFkZTE2jASQxSyLt9YQad6uvWcCTNxrP55do63I8OuKf668nEElce6fUZtBYD3YNrmHs/
    H75qQjWJIkUsQpgyHI5rByRkEAKIkiqAqYt+pxVrPt6G9CcRgfO97uwsM1XVzWlZFCCid0
    zH1ANn9/dCzGIwbWiyhH1/Onma5EXl11oMsppctqmCKUC6nB8r3AW76nQbRNwxYkpakL6C
    JZVBtwIY3YS/jx5qpD4S1ur39dTbCMN6nTqfNKprLvWHO58vMx45qeJG2RPqqUGAcIUyjR
    oM/9ND9J+HZimBhQ2T/ljXb4hp3pOLWguH+HKOhp4TGwTJLao3e0aOZtFlQI0+qqL22NSf
    9fJwDyyjT4va9SQDDq5N6QwdTAZgRQAmvLJBS63Y4T2Ojz45/HDaJw1R9FesUDc66Mpt/Q
    ZPKBZE0FADs7QrBo7vBLlEFUr/eBdurYK4S4JW/vr207lwW3PlqNddSIkBB6DV78IhxUnX
    s9Pvqcm9Gg8nlPR8mdGKTBGUiro8ZI9rlIjDmwLQqKdkdyZ8Im7Gl6s4eVAuX3G1vwZcu4
    Jnoecc++G4wraf3TmaaRKZn6Y2k0fTzRMYiXedD7/gzXFOa4TjNkHCY+wDFQmL4IvFRc+W
    yQeZ1hx+aplKVnQNylRZNBdSPUrjYGiF4268/vXjQd8GXHlWP09biKALNx9w
X-ME-Proxy: <xmx:3ccfa1yJ75sN6kxCtp981naAF1uQQDvbzD6_DjlpUV7t5WSP_ecXgw>
    <xmx:3ccfa-Oh_OytkBGYeFfpiY_hoQqfjQKLO1mmhhpcDFdQ7s88gCRRtg>
    <xmx:3ccfaxTL3pW3Khtf72ASOhPxCmiphTTsBEM5fTdMNS52NVuVcRrxLA>
    <xmx:3ccfa0YiVWRAP9NmBgMcliflKul0R4WauP926gqupD8aD1Ej2a6c1w>
    <xmx:3ccfazyQnWx_npSGNdRlPBz3--MamkdFG1hApFB_C1oIBEh6hYLG4-2h>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:41:32 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f49ac09e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 10:41:31 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:41:27 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 4/8] builtin/objects: introduce command to pack objects
Message-ID: <ax_H12K6aAmwekAM@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-4-155ec19bdbae@pks.im>
 <87qzfnrg29.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87qzfnrg29.fsf@dev.null.iotcl.com.invalid>

On Fri, Dec 11, 2026 at 04:29:50PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
> > index 23422b5bd24..32569627055 100644
> > --- a/Documentation/git-objects.adoc
> > +++ b/Documentation/git-objects.adoc
> > @@ -19,12 +20,82 @@ This command provides low-level access to objects.
> >  COMMANDS
> >  --------
> >  
> > -No commands are supported yet.
> > +`pack`::
> > +	Generate a packfile from the object database and write it to the
> > +	standard output stream. The boundary of the object graph that shall be
> > +	packed is read from the standard input stream, terminated by
> > +	end-of-file. Each line must be one of the following:
> > ++
> > +--
> > +`<rev>`;;
> > +	A revision that denotes a tip of the object graph. Objects reachable
> > +	from any of the tips will be part of the generated packfile.
> > +`^<rev>`;;
> > +	A revision that denotes an edge of the object graph. Objects reachable
> > +	from any of these revisions are expected to already be available to
> > +	whoever consumes the pack and will thus not be packed.
> > +--
> > ++
> > +With `--no-walk`, each line instead names a single object that shall be packed.
> > +It is not valid to specify any edges in this case.
> >  
> >  OPTIONS
> >  -------
> >  
> > -No options are supported yet.
> > +The following options are understood by the `pack` subcommand:
> > +
> > +`--progress[=(none|standard|verbose)]`::
> > +	Specify how progress is reported on the standard error stream. With
> > +	`none`, no progress is reported at all. With `standard`, progress is
> > +	reported while computing the packfile, but not while writing it. With
> > +	`verbose`, progress is also reported while writing the packfile. If
> > +	the option is given without a value, `standard` is implied. Defaults
> > +	to `standard`.
> > +
> > +`--include-tag`::
> > +	Include unasked-for annotated tags if the object they reference was
> > +	included in the resulting packfile. This can be useful to send new tags
> > +	to native Git clients.
> > +
> > +`--shallow`::
> > +	Optimize a pack that will be provided to a client with a shallow
> > +	repository. This option, combined with --thin, can result in a smaller
> > +	pack at the cost of speed.
> 
> I realize this is taken over from git-pack-object(1), so probably
> doesn't need to be addressed here, but it sounds a bit confusing to me.
> 
> If I'm not mistaken, with --thin only deltas might be sent, while the
> base is omitted from the pack. But what does --shallow do?
> 
> > +`--shallow-boundary=<rev>`::
> > +	Denotes the shallow boundary that shall be used when computing object
> > +	reachability. When given, any shallow information of the repository
> > +	itself is ignored in favor of these objects. Can be given multiple
> > +	times. Pass `--no-shallow-boundary` to reset the list of boundaries.
> 
> Oh wait, so when the current repo is shallow, you can make it look more
> shallow with this option?

Yes. This is required so that you can generate a packfile for a shallow
client from a non-shallow repository.

> Should this option imply --shallow? Or does it even make sense to have a
> --shallow option?

Not necessarily -- "--shallow" is only an optimization to generate
packfiles that are more efficient for a shallow clone by excluding
objects that we know the remote side won't want. You may decide to not
use "--shallow" even when you have a shallow boundary, which would then
trade off packfile size against compute time on the server side.

> > diff --git a/builtin/objects.c b/builtin/objects.c
> > index 2af0f65dacc..fc2a9759da6 100644
> > --- a/builtin/objects.c
> > +++ b/builtin/objects.c
[snip]
> > +static int cmd_objects_pack(int argc,
> > +			    const char **argv,
> > +			    const char *prefix,
> > +			    struct repository *repo)
> > +{
> > +	const char * const objects_pack_usage[] = {
> > +		OBJECTS_PACK_USAGE,
> > +		NULL,
> > +	};
> > +	struct odb_generate_pack_options pack_opts = {
> > +		.wants = OID_ARRAY_INIT,
> > +		.haves = OID_ARRAY_INIT,
> > +		.shallows = OID_ARRAY_INIT,
> > +		.progress = ODB_GENERATE_PACK_PROGRESS_STANDARD,
> > +	};
> > +	struct list_objects_filter_options filter_options = LIST_OBJECTS_FILTER_INIT;
> > +	struct cmd_objects_pack_data data = {
> > +		.repo = repo,
> > +		.opts = &pack_opts,
> > +	};
> > +	struct option opts[] = {
> > +		OPT_CALLBACK_F(0, "progress", &data, N_("verbosity"),
> > +			       N_("whether progress should be reported"),
> > +			       PARSE_OPT_OPTARG, parse_progress_option),
> > +		OPT_BIT(0, "include-tag", &pack_opts.flags,
> > +			N_("include tag objects that refer to objects to be packed"),
> > +			ODB_GENERATE_PACK_INCLUDE_TAG),
> > +		OPT_BIT(0, "shallow", &pack_opts.flags,
> > +			N_("create packs suitable for shallow fetches"), ODB_GENERATE_PACK_SHALLOW),
> > +		OPT_CALLBACK(0, "shallow-boundary", &data, N_("rev"),
> > +			     N_("cut off history of the pack at the given shallow boundaries"),
> > +			     parse_shallow_boundary),
> 
> This only accepts OIDs, while the argument `<rev>` makes it look like
> also other revs like `HEAD~2` are accepted. Better change to
> `<object-id>`. 

Fair, will fix.

> > +		OPT_BIT(0, "thin", &pack_opts.flags,
> > +			N_("create thin packs"), ODB_GENERATE_PACK_THIN),
> > +		OPT_BIT(0, "delta-base-offset", &pack_opts.flags,
> > +			N_("use OFS_DELTA objects"), ODB_GENERATE_PACK_OFS_DELTA),
> > +		OPT_PARSE_LIST_OBJECTS_FILTER(&filter_options),
> > +		OPT_BIT(0, "no-walk", &pack_opts.flags,
> > +			N_("do not include objects reachable from specified objects"),
> > +			ODB_GENERATE_PACK_NO_WALK),
> > +		OPT_END(),
> > +	};
> > +	struct odb_pack_generator *generator = NULL;
> > +	int ret;
> > +
> > +	argc = parse_options(argc, argv, prefix, opts, objects_pack_usage, 0);
> > +	if (argc)
> > +		usage(_("command does not accept positional parameters"));
> > +
> > +	if (pack_opts.flags & ODB_GENERATE_PACK_NO_WALK) {
> > +		die_for_incompatible_opt2(1, "--no-walk",
> > +					  pack_opts.flags & ODB_GENERATE_PACK_THIN,
> > +					  "--thin");
> > +		die_for_incompatible_opt2(1, "--no-walk",
> > +					  pack_opts.flags & ODB_GENERATE_PACK_SHALLOW,
> > +					  "--shallow");
> > +		die_for_incompatible_opt2(1, "--no-walk",
> > +					  pack_opts.shallows.nr,
> > +					  "--shallow-boundary");
> > +		die_for_incompatible_opt2(1, "--no-walk",
> > +					  filter_options.choice,
> > +					  "--filter");
> 
> Shall we add tests for these permutations?

I had them initially, but eventually dropped them because I felt like
they didn't add much while adding a bunch of noise. I still lean into
the direction of not having them, but let me know in case you feel
strongly.

Patrick
