Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712797;
	b=Xmr+aNPf0va9MprwsyBmdqcQonwEdtX5Fcc5kxIgfP5gVx0jDGg3nknwMk0jyBQGA+WD
	 IwG6uhLRn0NcfLk2b7Ua4dudIFAcJa5wRdJGI/Fvrl/9XkIeYlgpVWh6QZn3Ocn2MIkHd
	 c7HJOagAExBpwcJxRcdF3HoaKWUHT0VYxjUeEyDMQ4fK0UkrJR4FZMiedotri/JqKpiSX
	 aGszZNGznWpcNUiQzwfIIwjSpmFU0CAk/wsgIw5/v6cgAxX+tttJvUJJhQlH7PFNQv0OO
	 d1obI1o9HwuybhT35WJ8ttvpdNBs6r+Bu4VSOZk8ssTgWwChNlpnbLp01xJUVyinnCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712797;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vo65vsC7p62/BGQEFk/9RzJG7tVasYQJ1ZAGLoaqANo=;
	b=bPHd0r6Iy79E9/dfqAWajy6tlG0D+Jbq6HbMmZ96ibRtkyEu7/E+czvcOYx4BEoFbew/
	 JrOrZhgOqJbX1yFU5HMpA8z0cNRUGjxmMI4Z4tF/RzFeGubbDjSM6LoxW/aAq/hWoASaG
	 wwk/A7xNdJIVbBGm2nrf9eeBn24Y+/DjWt/YgMylBmgYHwyWZ4r0+2i9I/o7LlvjHt1pu
	 w4OjmP5deMiMx+JDQOkEyr9pWVyQgBF7MIuEaHqvOuBVWDgPHbsFPjmDbI5i0IQlNnEXM
	 4LHGJCGCYjL9hb1KLAue058fQ4hAXrLQ9P+AQeqi1c2ww0EPN+3/L/qyJF0X5H7ogag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ex0hK+Y5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YYfSCVfl;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F483606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F483606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ex0hK+Y5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YYfSCVfl
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 22B8B1400236
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 15:39:56 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Sat, 19 Dec 2026 15:39:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797712796; x=1797799196; bh=vo65vsC7p6
	2/BGQEFk/9RzJG7tVasYQJ1ZAGLoaqANo=; b=ex0hK+Y5itrwPhGhq6+Rul0yVY
	VK9lOLJz0k0nBivAl4vnVQjfbJC3Ag1FOrT0NJ/2TbkLBx8EDpXOzHIuMhdZALFD
	5gxglq5ZgxasidepqwfdsthvauYvFQARajrTacENmr/5Ro/cSp/MMI3RqqZGfUWj
	4n2S2KvfJ9fZwmF721dOoLVfx+zncCfmJgIDa+6jaedlA7T9QNJnEC3rGkUDd8q5
	m7hqB9LNdFIKabE0YPUJ960PCGsPzyk3eVJb9oM1C609mWup1vTUNHOHYk/1zkk5
	fds6uPbRSG2GtT17zsMpqNQwNK/qn7eN4Poc3FYUMHQQ+JyDqaOvBE4R8ClQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797712796; x=1797799196; bh=vo65vsC7p62/BGQEFk/9RzJG7tVasYQJ1ZA
	GLoaqANo=; b=YYfSCVflL5GLKsBWwfgV9VKW+nZvA4yX6udYpqne3gloruP3cU7
	pWUSNYBJZjrHM/IHu4PM/5sEsrtvOYqSwdKBaRmlG6+VuR5SU5YF8GbwReBAeqmh
	OohlxQ103s8RZ8Z4CvnaWiZoVJj999ne/XOORPzLb7UFHeOS9lSI/2LRdQkhkkAT
	Bqay0qrosv+v/BtKjHef9LFpLTt7VNDOGfbiAKvv7J+CLOiwCWgaqnpV0OpuaVmD
	XJF16cGZIt7WeS6ss1vz+IXvXb687oF0vznrrfO4fTmCtBLLqlM9kVKYvOTf8GdJ
	ffm1/qhdrs3cU3kVl+E0zkGeQi9kwXpS4fQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797712796; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HiAaJdX5jhPZ6Cw7QYA0zQQDXUrnPMXcpacOvKOqJ9hAvCr
	VLKOezBeGoV+phD+RS1OFdJYdUDGeyslLT3SgxeyhiLglmfs3sc7WHfrnYGUXFK+
	pyF3PwKVv/RV5ZtkXbaxjnzVY9IieGIcfuiTEFarQQ+PK4kiiRZGEdZ9Qimpn5b2
	K4QRkPyG3wdZ3jeu8zEXQ/wHLew/La3at4OsrbZsyX3/ZA4xx6MnTLySnUDhsr/Z
	JagVsdqO0Y52lUCZJ4jxjxyrjv5nab2njN/rOQOWSD0UycaqqqvnvUtZB0pRpWCt
	NbxuBcd8qOicdiOjnF9cnL55kOyMGKDgDlOKaIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:63SsHyDYTWFPuINXp9s67jtKo8mzDbF6jEtEXOE3Rpo=:yBx9OAoOTjlvkNOyzNuXq1uBfqTajuyRYwg1D3I1FEM=;
X-ME-Sender: <xms:m-sma3Zyr2WjhyNeRJAyiyf6SYTaLOqV-Jla-VQsXWTBciZ9VEVGqg>
    <xme:m-sma9aAgCiyPtDa58wA60d2gkIFYvA0rhLetUWbcVI_VKBWpkatn8btpZSqAdi89
    8PVuODfkdm0UOPVbFDFLFlEl_7hnfuBnwFARONyM2EUFeKnAtlMtRg>
X-ME-Received: <xmr:m-sma-8sqXkeeNIRQN2G_01uMJwzTgoHV8zzxhYqrxy_V073thOWtV7k9486AdrAmeb-72lrhZKSPuuJdPPfCs0mDfXUh7q08Q>
X-ME-Proxy-Cause: dmFkZTFUn9a5qTI0UksG9O63wnZOxIFmDy3Mwi/lJX/zJiEtMZ5tBJ4e1GNphkBha6c030
    /TIfN7DxpdKwOajk39cNvbrEipxnKqOEn9H9fOAPMPNN1iEAm8BSEFdLVyB1AQUspSCbD8
    FCgGAAmHXjlmsClo0Sehw6NXcqrdUuEryme9DGPE+v9Wi5yfcERXfE7zeApMWhWZlx/7kJ
    2j6SEbk0aKhHiy9b8zL4fjEyRnvzWFmpp+JvtF62Pxfa9BiAcCDnAVR24wj17dXkHXsA7Q
    1nH4Fdn8CvTWID9KWoaZdPGhLr/AuVau4A3KVxKUv7BtlG605zLN260QOehR3YToieAFeo
    +BKo9kvbG4edMQMl1WXzHwLgjhnN2pf4EUkg67jtvw9h3X2CbcdLsk6UIOmNshcVC28YkT
    2TIwzH97qEQcOspPo7LvImvk6oIASBpeyd7JIf28yeeLb9hn/aInADFCdyYrDHndLDUzO5
    gaVJ1gU5GzXQrmY19DwOcn+qC0MfpUgOUtp9vAnB6NlA6aa9e1HqH92k+tnTDmlzFojpc1
    kPJOT/XStooWpUUSeki/EN/b5sC+RsVM4MBZ6z5ShjVufjMJOJzFsnYtYlUF8vL9luXE+L
    HwH/mhpzKKW+OR1SfmiAXSf0NSBbQPAS2qeLk49VKa43R4o+eUldrBVIDvqQ
X-ME-Proxy: <xmx:m-sma8jp2lIfcYmnqGBbmcK-lG4On86nr1wpHfvSVh_6q5bSaZ7HTQ>
    <xmx:m-sma-dv4JbIIlScMVVVI60gtivLWiXZJ_ljWUXmb5x1eXDTqUNAwA>
    <xmx:m-smazp9o6v1TawWjXDp8WMgnKvypTUQQ3U7CTUdZyomeib8Gkg7ow>
    <xmx:m-smazCBgTwDV0oZ2BgGLysJyCb-IrjWTSNscL-zNICRy6gM2q5WEw>
    <xmx:nOsma46_AmTOpfiv8roi9NbzLcAE9EAr_LJFX8s_7FiUd7Duj1zomPqO>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 15:39:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 9/9] builtin/objects: introduce command to verify
 objects
In-Reply-To: <20261215-pks-objects-builtin-v2-9-c5b31a759bc2@pks.im> (Patrick
	Steinhardt's message of "Tue, 15 Dec 2026 12:04:45 +0100")
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
	<20261215-pks-objects-builtin-v2-9-c5b31a759bc2@pks.im>
Date: Sun, 20 Dec 2026 05:39:53 +0900
Message-ID: <xmqqwlp5gg2u.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> git-fsck(1) can be used to verify whether a repository is well-formed.
> And while it supports several flags that allow the user to specify which
> parts should or should not be checked, it does not have a way to very
> specifically only verify one data structure. Doing so can be helpful in
> several contexts though, which is why we have introduced commands that
> allow us to verify specific parts of a repository, only, This comes in

You meant "verify only specific parts of a repository." probably?  At
least end the sentence with a full-stop, not a comma.

> the form of "verify" subcommands for git-refs(1), git-commit-graph(1)
> and other commands.

> +static int cmd_objects_verify(int argc,
> +			      const char **argv,
> +			      const char *prefix,
> +			      struct repository *repo)
> +{
> +	const char * const objects_verify_usage[] = {
> +		OBJECTS_VERIFY_USAGE,
> +		NULL,
> +	};
> +	struct fsck_options object_opts;
> +	struct odb_fsck_options fsck_opts = {
> +		.flags = ODB_FSCK_FULL | ODB_FSCK_PROGRESS,
> +		.object_cb = verify_object_cb,
> +		.object_payload = &object_opts,
> +	};
> +	struct option opts[] = {
> +		OPT_BOOL(0, "strict", &object_opts.strict, N_("enable stricter checking")),
> +		OPT_BIT(0, "progress", &fsck_opts.flags,
> +			N_("show a progress meter"), ODB_FSCK_PROGRESS),
> +		OPT_END(),
> +	};
> +	int ret;
> +
> +	fsck_options_init(&object_opts, repo, FSCK_OPTIONS_DEFAULT);
> +
> +	argc = parse_options(argc, argv, prefix, opts, objects_verify_usage, 0);
> +	if (argc)
> +		usage(_("command does not accept positional parameters"));
> +
> +	repo_config(repo, git_fsck_config, &object_opts);
> +
> +	ret = odb_fsck(repo->objects, &fsck_opts);
> +	if (fsck_finish(&object_opts))
> +		ret = -1;

Shouldn't cmd_objects_verify() call disable_replace_refs() and set
repo->fetch_if_missing = 0, just like cmd_fsck() in builtin/fsck.c does,
or do we specifically want this to work differently from fsck?

During odb_fsck(), a .gitmodules or .gitattributes blob can be visited
before any tree that references it.  As fsck_blob() does not see the
blob in '.gitmodules_found' or '.gitattributes_found' yet, fsck_tree()
queues it for fsck_finish().  When fsck_finish() runs fsck_blobs(), it
calls odb_read_object(), which passes OBJECT_INFO_LOOKUP_REPLACE to
do_oid_object_info_extended().  We end up checking the replacement,
never checking the true object, and miss breakage in the replaced
object, no?

Wouldn't it cause another problem to leave repo->fetch_if_missing
enabled in a partial clone, too?  The call to odb_read_object() in
fsck_blobs() does not use OBJECT_INFO_SKIP_FETCH_OBJECT, either, so
it would trigger a lazy-fetch which may fail.  cmd_fsck() disables
the lazy fetching and cleanly skips instead, right?

