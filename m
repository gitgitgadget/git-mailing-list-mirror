Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713331;
	b=NwtrYWKPK8/vPjfsgl07+3CKRsC0DInmMBsN/rMLuOKtl06lo8Znkq1U5tvNcbgBq6wN
	 LGvqBwVSQ3PVDvWKMF/HkauIKZwXrooVNZhIQuPEzcKBLJLBLE1iRudqAB2C+rEU8xJvC
	 OimsDmNGdAhThGyokttyu4XNj/CdR97QjM5uUJNO9qNoCVrMHOk2G3igk9NYzY0YHfgGY
	 sn33d4M8gTLakqzRPwu/ZEi0PApl9EQiqdUzJDzgMoiPHMKDN6NzJ0P//0K/K37mcrgmE
	 /yMAgcP05yr+sIXGe2i35jceVhJbhZpkPurDgtYfbFkxLpc/dY5ZsRgg9Ztx/6CNLoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713331;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z3D2aXnwaBKWv21lKgz7NU+AmM2uEKNL//xRqn9cgX0=;
	b=UA1jD5kXCdmM+TQZZgOqlSxGwa1Bp7Tb2pfMirO6X7wIpHHrY/VEoqyD3i65EWaKE9PT
	 G8UHM9LY4NzXejBysoTOd8oA1MYt8b69ZnMm6snOppvTeULGVURhiE2XcUvkneb+dGnvq
	 Y9xA7iISFyTYLpF9gJGI+V2lrJfoGwKPJtsCsPqmS9FAdnGO9q3LYnG/MDTAwr8g0hnSp
	 v92EbbZJfJyVMmL04T2eoswc2gRhAW+crpZOCj4kr3olWJFoZWDmWk/d8Fy6gkowgVYcO
	 OBl5nfiqeqscuov5km6+n+vilXoBXMZ3EWQeR8ATPVAM4HQl6WUX1Y+I8z+c8zraMLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=PpuhVQ0W;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WRCFfNHL;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE54606A336
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 07:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE54606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=PpuhVQ0W;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WRCFfNHL
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id CBD221D0029E
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:02:10 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 02:02:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796713330; x=1796799730; bh=z3D2aXnwaB
	KWv21lKgz7NU+AmM2uEKNL//xRqn9cgX0=; b=PpuhVQ0WLPey+QP9gz3qNPJQg8
	F7qTl5Fr4GGOOlulQSA6AkqYOAA8jWRmahAhcFDvKJlbTSQl5wMk0bJEppfuVjJ9
	6STlerJ0+6IM+/8Ix4JbLrW480HPdUBf8+RROck9oF6joN5y6S3qLKj+7/pXoeZd
	ms8ZIo1pvosdzK11COsEA8M1WbqJZE2BF4fiNuxdc/R3quNLCskVYDLRyNWdtYiP
	EZlQRmUFAvbIMtE8XPiPZbVyfa2xn+NrSPj8eYzFIOeKK/Bhv9n4LVIocNjNgJYT
	CSctB1odP+ohWQN7H4k63mHIgnfZuJcZjiGfLmbIAODojddcqEaexiDrLQlw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796713330; x=1796799730; bh=z3D2aXnwaBKWv21lKgz7NU+AmM2uEKNL//x
	Rqn9cgX0=; b=WRCFfNHLG0LxUzhSIjXk5xMCw39Sl3DtpAuD0NCvXdspkpWI9Ze
	4BXz9vkmFsKf0/HamnTm+tclNAa3VBkABV01uIR4VLLqZZIr8GHLZp65FJrxe0J+
	PmkN8UY1zOAGqoqFBDhZDBzO0z+Dz9y3pROaUUO3Ab6QLb89DwvQIKLgHYWGd/id
	h0Jg0f4Z4b/Cbv+PnH83L/P4HT/v0JVIEHb+6HkBGvy95/vbpHx5cBhe9tXL/j4Q
	0NGFF0Fd7FFRKdi4rSS6J99n5866FGv1ojIK5YIOpnVZ7MQj5PdJ6w3dhfE/5cgg
	Sy+8H0mxVh2H05XDZ3BTBLDjKhLx/jIiCwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796713330; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JLQy4fvXoApnREGhI4TuuNxfA61vIDo9ZYX4K+Igjik//3r
	oXJq5uo2ySxKJ3OjW16PDj5EcDrZ7U1SYiZpA5nTKH9atrB+LJ1JK4w61UB5R4QC
	Y0hZnizSfptGMSBfxEJ0gDE/FVfAwRwxbaCN9n9i3JpaWZIWJxXoTqN6aDA3HUcE
	UAe3HPZTe5gCGByrFGQzgXtIMikKAE5llr7gvWS15tOIwW0r3895Fmi83Gvk1elO
	x7PkbyqQSuVrOWaBhGHzeFqADBbSw2WaRUW9PyAGaUdzAUNSQ2iATax8MLnsx6Wf
	jWxoyvimLyI8Uu+FKh6sFfQ4gq485zMEl2R9P+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FNeDez11qwC38Ozwns5JFs1pL9meOJTmHnoQW0wBG9k=:0TV8Phv12i9sEo2FHFKxC6npux+OjwdkNw5M6Rmrm3c=;
X-ME-Sender: <xms:cqsXa7pFRD-OtFIzubLGT6fAdINsfB2TGf44jizoemTkrMfcfVumCw>
    <xme:cqsXa8qMXT2gyltgowmBdcPqHJCGKvqF6ELEPuAW8e0Ap85i_uYxWBeegSalsGR_e
    UX32Acr6a59AmeJF8X9uqC-eFI_t-jNmRnLTnbidiQP5EvW8jdUBeEM>
X-ME-Received: <xmr:cqsXa9N7dJFoRFLOHw0eTdFwO6fCJYbsVXqCk9QNeIW0XAen6VqN9g>
X-ME-Proxy-Cause: dmFkZTFGrqzeAorcoXA3Oh+1i+ave/+tM7hnCDxHYlEl31dl7PwTyccneHfmVbHvvIn517
    qD3c6EoeGS6GqKm/Hg7ctA+eDcf16OOW3kDDRFRq5HQUd/maQ/XWC47KO7CVxFr6FHtajL
    +uvnENeqoDpVxRnSrWQKjN5Zgfs/L+5tc1bSfpMOpK2WID98UaPiTDXm2hl1aahZ+qstvh
    WPAGnMxxAIZ2dBps+8NCH6HNzdy7uFZ7yAVgbu+s07ZiLsgBv0pitU4q7k02mFDdfz0XY+
    a4ei3qeN9QpfszxN9+OCO/v3FI2+40uLg4Odrq0twFx6xqODsGg+UlYAPeSxstg5gY0YNZ
    w/yDdXMTJ57TE/ibRmgYB5uYrHatWGEAHg/MUtz+zzzNaqYug6DxHt/5mX5L3rxFLEN9NU
    nS7zsAc3uXfHbpE/vSF0D0LfxMTYorSF72eyIK+G6RZdBeCa5b3WcjJmUVxouKzni10AdJ
    F/OxQd7AO23xBTuMTOr/DHL/VoEnZKnEUHUHnm9ogYh0Mt1hnbVE4XXv+lUySCtqE7adX+
    JvUg9XIiVRb1ckdibElOIRHczfWQBGDA6ATppqqQdjlNmbRTnNJuNDMSEedTyJVEwHHw39
    e+udAcf/N91nYedB+28R3IbLzt0foAblTzSpDEQadUmy5asSfAtwHpD8ZPYg
X-ME-Proxy: <xmx:cqsXa9xYfI98Gx-9WX1wNQxEDC-F2RPpbz3w1p3RdT-nIJgzrBJxcg>
    <xmx:cqsXa2uz2C-SS6-kMar4QNCrZR6BN3OWpiHI_fgZcYXiQ0AvVvEFfw>
    <xmx:cqsXa27UsI9HGgVy_6t3NDXQ4_ZZZsXlLt7oPIPHie1T9rWC4htfeQ>
    <xmx:cqsXa1RaeM4TqtL5odRswYv-9tgyrT8is1YujyXJ8hr3qIkxitIY-A>
    <xmx:cqsXa8uHZvaiQLt4gOgFZT2O9rDWa6FCXRUfj69DAIZmOWjq921YmcUH>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 02:02:09 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c1b17e76 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 07:02:07 +0000 (UTC)
Date: Tue, 8 Dec 2026 08:02:03 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 1/9] t: deduplicate `graph_read_expect()`
 implementations
Message-ID: <axerazhCq0tOl-p7@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
 <20261204-pks-odb-pluggable-commit-graphs-v3-1-85dafc8ce396@pks.im>
 <axcwpaE_keLRy39v@denethor>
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
In-Reply-To: <axcwpaE_keLRy39v@denethor>

On Mon, Dec 07, 2026 at 04:33:12PM -0600, Justin Tobler wrote:
> > diff --git a/t/lib-commit-graph.sh b/t/lib-commit-graph.sh
> > index 89b26676fbb..d3963dc89ca 100755
> > --- a/t/lib-commit-graph.sh
> > +++ b/t/lib-commit-graph.sh
> > @@ -39,30 +39,46 @@ graph_read_expect() {
> >  	OPTIONAL=""
> >  	NUM_CHUNKS=3
> >  	DIR="."
> > -	if test "$1" = -C
> > -	then
> > -		shift
> > -		DIR="$1"
> > -		shift
> > -	fi
> > -	if test -n "$2"
> > -	then
> > -		OPTIONAL=" $2"
> > -		NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
> > -	fi
> >  	GENERATION_VERSION=2
> > -	if test -n "$3"
> > -	then
> > -		GENERATION_VERSION=$3
> > -	fi
> >  	OPTIONS=
> > -	if test $GENERATION_VERSION -gt 1
> > +	COMMITS=$1
> > +	shift
> > +
> > +	while test "$#" != 0
> > +	do
> > +		case "$1" in
> > +		-C)
> > +			DIR="$2"
> > +			shift
> > +			;;
> > +		-c)
> > +			OPTIONAL=" $2"
> > +			NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
> > +			shift
> > +			;;
> > +		-v)
> > +			GENERATION_VERSION="$2"
> > +			shift
> > +			;;
> > +		-o)
> > +			OPTIONS=" $2"
> > +			shift
> > +			;;
> > +		*)
> > +			BUG "unknown argument for graph_read_expect: $1"
> > +			;;
> > +		esac
> > +		shift
> > +	done
> 
> Here we update the the existing tooling to handle the additional cases.
> 
> Do we document anywhere the expected calling convention? If not, it
> might be nice to add a comment of something for future readers/users.

No, we don't yet. How about this?

# graph_read_expect <commits> [<options>...]
#
# Ensure that the commit graph exists in the given repository and that it
# contains the specified number of commits. Supported options:
#
#   -C <path>: Read the commit graph from the given repository.
#
#   -c <chunks>: Require the space-separated list of chunks to exist.
#
#   -v <version>: Require the specified generation version.
#
#   -o <options>: Require the space-separated list of options to exist.
#
#   -l <layers>: Require the chained commit graph to have the number of
#                specified layers.

Thanks!

Patrick
