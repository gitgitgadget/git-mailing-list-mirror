Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859057;
	b=FES61y91vczhRApTT8FR16k+pwyo2MEojJgzpnVMzJ7QiuKOPFT+IHXvK9AX0AzywU0+
	 L4yRBBFFh3RBtRTMqD9feDWEDFbmAMUX5xrvlQGNBr1cvk+jeFjWq8N3/LcoOih7Q7S/R
	 DvQyR5rn0vJWjswhuu0EPJSTBjjbACZ/V97YTH1XijwsZUBm9cLxeb2/KKjAvZm2NOS85
	 RFs62FIQQWslH+duHTMDXg3gbxpUrCn3gcSsVn/SdEJFdEERqTJYIxC30OAB2JCFHOsEH
	 LqHEpaFKFthlexOqFl5HPrS7c1RGuJlx0LBMSRzoolVg0gYVZ8w6EuaCUfoeZ+SOQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859057;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r3Zo7LERdpHhF83aOwn374ycqxYmYY/dXyzgf8fXgC4=;
	b=tGNExBU1S3lwdzP03uJA4fF/vPaoggQtN9OP31JWSMiVHpYhTkJV+jZCNFjGLwusbLwD
	 3Omw2KrmxNfOIAfCZDgAIy9jXPjqCiL/hBMM7dhaD1YdFhWO55TaWHchluLpNSCB1Vbl/
	 xj5WkUXfVihUDGBFiLMKt9FQscvek26PuE4p4JeP1S9k7mIR6dqkqcGbcUMzTIKotuvvj
	 Fb+9qYSOo+iDHn3/W1mCr0flFnkHAdlEFgM7MEE5FBR+HxC9kPFqvfGzj7lSakPrRRDTF
	 mH71NfIxTGyzhA35IWQ8vRT06cmOD7UyNNTh6qeqXSzszhuJxSRr4NqnfskW7x2/s2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VmBeAoLn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="katv8d/T";
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585F2606A334
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 13:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585F2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VmBeAoLn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=katv8d/T
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.stl.internal (Postfix) with ESMTP id AD9F91D00115
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:17:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Mon, 21 Dec 2026 08:17:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797859056; x=1797945456; bh=r3Zo7LERdp
	HhF83aOwn374ycqxYmYY/dXyzgf8fXgC4=; b=VmBeAoLn4RJSYwMhTF/7eDYPws
	/Fn6rzPgHTJyoQ1bmCLa4iezVfRTpJ49Hq0CC5sU8W1eN0FsPiBj/sCCpHkQu3ac
	cI+vM4wZ7jLPzaJntZlq2GoghENcjTOxaBAj1VHjleGALFQGr08pq6AD0UdhDSTR
	t3m/lTUJ7npPANTxm1zbbzsAsYgoSoikMXxvSmv4WOnckGn63iiqZELqEH7bym+q
	Sj/dF/tmxUgPmkuerV9zxIi2bjlL1ToAXCKorN5x/rXIZuV+IovPg1ezrcAPg2eR
	cLCsmtPoAxY2nF7NM3VCvVqV9seox7Ohkq9rWA2kWFpJEwTgg6e+c1+Jqt4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797859056; x=1797945456; bh=r3Zo7LERdpHhF83aOwn374ycqxYmYY/dXyz
	gf8fXgC4=; b=katv8d/T0YNuJlFHmm6euZkhOBatvkalkOdEV0tpK29Y1KzZw7Y
	6159dMJT8IKwY8n6eEQR/TB2X2xlS8Y2cKaFiRn1FKWrqS+pYP4ZxDzAC/R2RaeD
	uLOaz5WvaLzBjw0D5r3eIOVQjkl0zjVm66nW7kZeQ7PDXp9v5NMHw01oxM2W1Rbs
	aVLIykox6sPHptA2z1c09CFHubfbibOZykNuatMsVp7oFMtFBBxIHpl/mm73jACE
	NvkWkH1KxR1z5fMlqyRjTl3uPhBO1LDj9TrKFEgXpZ81pdlV5I/36teOhxt/WLvk
	Mo00WdjlfJtCt+LSJ4MMrdiDpQM2xppRYrQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797859056; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UoD5EMaDW1Y2WEk9cctPXI64NnwQb6Ve2appnJJLKiVE5Ns
	VO4iwXfRkh6W9vgPz1AC0g+SRySfRDKmy8gNNQVouzB0U/e6UyOrNoJN17E/PvYM
	WndDNfvopdU7u8VoJm+NcRMf11kIKcf2wpmVG+imyUaveEZ4u6qOloBa3UWPdn5+
	kFddrlfRhoeAaEjYXDjDD8H0Ihd3JNWdtJOS7EIY8gRL05J6ABjIO+C9LKOQ5JP5
	G0is/rnXI6WmTrnG+jqycSRpmzbmCwCOG+bhZngVhp1EPYcSEwqLPmjrpMtVDzse
	jEX/47phXYuFg29m2XFIaISKl0XWmDB9Nqv1QKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6JzBlJtdbmYhCkv548UuX5CL0rLeXogsfNUxt8h7UMM=:P0TahB31VfEpTRp8T0qwjHkOb1TzF8e9wL9tCInWcEE=;
X-ME-Sender: <xms:7yYpay3jsnENH7XakVmN_aGxMGW34Ww7--A99jiG14pVPi7f7ckInQ>
    <xme:7yYpa8Ho7_eR7jVAeysV1-8OJvJqOOFLKhzLSJ9sZmhXcDxvhY7XmKvC1B6RuXaPY
    jQ8kR6_qo9Us71cmXMuDcpmSNHI-wq4RkEuJypCrhC6qTBSo53PRQ>
X-ME-Received: <xmr:7yYpa_6NGXol4WFRcX4Ey94Timrl6MPR2AiuLqInMVDVdDmbO5GTNw>
X-ME-Proxy-Cause: dmFkZTFlt9kWm1GSjuM+S7oTA2WTdNsRZwryAS2DlpO1IwqH9zfnjygY7kEoqTl01H7800
    +de2WkMF3bZ9RHnOBSQ0o5T+ohcdb/ngBrAZrRjvyw4jl8/7qwvZeSji+5yJZ/HClXEjVa
    HfoAHqfBaSzsNB3kyuaImBB9jNf04nbQLU5jlNLRv1XGSeUuTFOsyugk0bA3HZ1+L90boi
    qNIwSjN3FuS9AnU2ysRSJu2u3OaW0fQ+zkyI6WcLgPqTIvs4jgNPNc1D0B40X76zVoV3x+
    SI3OKZNFmaxImM9tS+vowdJLTBGETqUOgL+/J3JXsxCJ7DI87pX/Wddrpgo/lGuZsLaosz
    MIoR/cFCE5FAnFa1MrMKYzMXcqXU82ErRxUS4034p0bGF/DcDM2k/SfQ45Px+uKjlHtbtB
    VyQXDDS5oBdMyovwPge3uy8MYFIL2zUl7NmgJu1PlhfFNARrfv7ApCqgPAqvl8p4eR+Zr+
    kGcp3VG8S1MdxpfRehrHIe/pNVv787MpkuYFtLwAhKvryXbym1NYSeW9FIspaVHRUXBiQo
    2tFDM5Bg6bSMMC3bLUlU8UW15oHcreSYdALrAaH8w/b3mIHFEYhH0p8mC+vA0laon4Zivc
    tIf0Gcs1ukpUd5t6nVcAUIlusKPFEgnQnpZo1Mnvq03bzNvC5on8gjYcovbA
X-ME-Proxy: <xmx:7yYpayu3u_W0FQVn1G6LTaUKjsFMxpVhum3SRudGiP2VN4pqwNV7Mg>
    <xmx:8CYpaw7VYhqtZm1KB4AtpTxm7IYPs2iWOeJ4wO-_kU7tcXjYVP6EJA>
    <xmx:8CYpa9WY_eIa5xPyBlyeT5NbBEXalBDuj09B5erA_Fs_z22_QJVrvA>
    <xmx:8CYpay-EkJ8LCA8BdzD5Nv0Q0qSv-Hg5oXv8Q3r8GUbAq_xYI0IOXA>
    <xmx:8CYpa7bdPFbMN96_OOgCRiCYLY8ay0x9qskxtJLUUsE80vnsdb9VyJNM>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 08:17:35 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 506b35eb (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 13:17:33 +0000 (UTC)
Date: Mon, 21 Dec 2026 14:17:30 +0100
From: Patrick Steinhardt <ps@pks.im>
To: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Cc: gitster@pobox.com, git@vger.kernel.org, jltobler@gmail.com
Subject: Re: [PATCH v11 1/1] repo: add filtering options to "repo structure"
Message-ID: <aykm6gPP_1-w2lPg@pks.im>
References: <20261130204858.3538546-1-markchucarroll@fastmail.com>
 <20261218191446.181355-1-markchucarroll@fastmail.com>
 <20261218191446.181355-2-markchucarroll@fastmail.com>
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
In-Reply-To: <20261218191446.181355-2-markchucarroll@fastmail.com>

On Fri, Dec 18, 2026 at 02:14:46PM -0500, Mark C. Chu-Carroll wrote:
> diff --git a/builtin/repo.c b/builtin/repo.c
> index 84e012f83f..1a5b9ea9b5 100644
> --- a/builtin/repo.c
> +++ b/builtin/repo.c
> @@ -823,9 +828,7 @@ static size_t count_tree_entries(struct object *obj)
>  
>  	return count;
>  }
> -
>  static int count_objects(const char *path UNUSED, struct oid_array *oids,
> -			 enum object_type type, void *cb_data)
>  {
>  	struct count_objects_data *data = cb_data;
>  	struct object_stats *stats = data->stats;

This change is certainly not intended.

> @@ -841,6 +844,14 @@ static int count_objects(const char *path UNUSED, struct oid_array *oids,
>  		off_t disk;
>  		int eaten;
>  
> +		/*
> +		 * The path walk also reports objects that have been excluded
> +		 * via negative revisions. Those are not part of the requested set
> +		 * of objects, and thus must not be counted.
> +		 */
> +		 obj = lookup_object(data->odb->repo, &oids->oid[i]);
> +		 if (obj && (obj->flags & UNINTERESTING)) 
> +		 	continue;

Nit: there's a space between the tabs and the lines here, as well as a
trailing space in the `if ()` line. I think the "check-whitespace" CI
job should report breakage like this.

> @@ -915,6 +926,7 @@ static void structure_count_objects(struct object_stats *stats,
>  	info.revs = revs;
>  	info.path_fn = count_objects;
>  	info.path_fn_data = &data;
> +	info.prune_all_uninteresting = 1;

And this is the second part of the fix, where we now exclude objects that we 

> diff --git a/t/t1901-repo-structure.sh b/t/t1901-repo-structure.sh
> index 02cc2b594a..40256cc0a6 100755
> --- a/t/t1901-repo-structure.sh
> +++ b/t/t1901-repo-structure.sh
> @@ -21,6 +21,19 @@ object_type_disk_usage() {
>  	fi
>  }
>  
> +filtered_object_type_disk_usage() {
> +	objtype=$1
> +	shift
> +	if test "$objtype" = "all"
> +	then
> +		git rev-list --objects --disk-usage "$@" \
> +			--filter-provided-objects
> +	else
> +		git rev-list --objects --disk-usage "$@" \
> +			--filter=object:type=$objtype  --filter-provided-objects
> +	fi
> +}
> +
>  test_expect_success 'empty repository' '
>  	test_when_finished "rm -rf repo" &&
>  	git init repo &&
> @@ -144,6 +157,261 @@ test_expect_success SHA1 'repository with references and objects' '
>  	)
>  '
>  
> +test_expect_success SHA1 'repository with branches' '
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
> +		cat >expect <<-EOF &&
> +		objects.commits.count=1046
> +		objects.trees.count=1006
> +		objects.blobs.count=1006
> +		objects.tags.count=1
> +		objects.commits.inflated_size=231976
> +		objects.trees.inflated_size=16578431
> +		objects.blobs.inflated_size=11962
> +		objects.tags.inflated_size=132
> +		objects.commits.disk_size=$(object_type_disk_usage commit)
> +		objects.trees.disk_size=$(object_type_disk_usage tree)
> +		objects.blobs.disk_size=$(object_type_disk_usage blob)
> +		objects.tags.disk_size=$(object_type_disk_usage tag)

All the disk sizes now match what git-rev-list(1) reports. That also
confirms that the revision walk at the very least behaves the same,
which is good.

Patrick
