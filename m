Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989803;
	b=TjTqlAAqQXrCsL6KHAyaCoZNJvTqa13FFy0Fg5vJypW5jNxjXk2x9Inrw64twceRXB3e
	 HHHOFMpUClgC/0ipq+AJhFtxVqTILtiZ9bPE/YmQ9LLtR4/UXYYXdB52JN5lXcjTJKh22
	 pC/CNH/r3L0XVv0xdKIQnPh8Vezgc+7ezho5POnfcnlT6LWTA/nVyIE+yqFkw8JbeNL5x
	 0YS83tpwO2mgEp5nu9Q/tPInk33qVv8CvGGySFMmSSLe9LIkxxChVb5JzAiG/pHPohz4D
	 Xbq0R8XIRLI6QPxIrGSzcJCMep7hVWbZNDwErnF0Am7f3JTUQ6VyzUAmbKAjJ4oiVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989803;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Cwy+EbcOZ4+7MdCBa7fGJ/406UZ1Ek363jRWAz3wQj0=;
	b=zR4GbN5OwzIPEb9tJK8vdXlVbKkuLl+NEp906riw60tjtpsCUEdFaQkBgabOY297nyIH
	 Bn5vUV+5YuiCExKm5wjlXhRyni10SofR37u8MDJymznLpMfuIuhJe5miA6t0eRt86FRn7
	 9cnv+86vSSb9kag/D35EfxM2sZM4SaaEclaOWZq6yGmqYOq7rGtDoaPKZ5/mlWRtYEUKP
	 mXM6tCPpKBXd5VesZ7ysUGxwI3i6x04daFTlTlHCb/md2Yp49fd+CrHE9UNF/MyaGpL1I
	 nspkPZZghtQcj21l6wP4iWGQvM1yS+LMMmYsDPhppQgk9EB1km8MsMzTkdf7nGcLyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=eOrF8e91;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wT71qgh2;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69759606A338
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 11:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69759606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=eOrF8e91;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wT71qgh2
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9C6AE140025A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:50:01 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 11 Dec 2026 06:50:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796989801; x=1797076201; bh=Cwy+EbcOZ4
	+7MdCBa7fGJ/406UZ1Ek363jRWAz3wQj0=; b=eOrF8e91b98CmwSAOekTbl02U8
	XVGA/ISWuAnHHg0Ywf922oy4T4lCxNU0NoKDNmbSDP/6b8wgKOl6P/z8h63+xPCj
	v6uj9Zh9mwR8ry1td4krdEhx1dUHG/JEEtGY1Ojbpq0jPIWlosu3mZcYcVXHVm0P
	YS6CTJhRMu6LALyL5THSoQ91+YdRRuARbx8w3GCtSfR6gvJCj8FhH65VZ+/Y/MPh
	DPmgNy/3KEvJZvMNgEspFkOxZHvOabH4AOraF3/hN5B6TDrE+Lui1lA994QcO6D2
	fmh37kbcgkuuXP7g/vBtYs2rVyV5GR/tBdwbrGyKyG/ieNN4Qge/Gn+s+IKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796989801; x=1797076201; bh=Cwy+EbcOZ4+7MdCBa7fGJ/406UZ1Ek363jR
	WAz3wQj0=; b=wT71qgh2zK6vdAD29YEj/NEY83TCWpIXCGGahndy0ioKDuBBRcL
	2gv6uMa8bc4K2WP0Q3Afql7pYcfYctblb1zgekUr1MGL/U1RtbVgP7HTyXq1LTMC
	KuOwCTpKT8u7tPHRog7x7qR0qvwTd3xfzlTQxfwc2KRqtgy0zAJa9XQod3WTNDL6
	3nAIfxOmB8MEdnVzQPWo0R6WHkhxXtWYWXMpCxwZrV+PHR7Et6QutDEjjaFYf+CL
	47obGRcQL/UoUSMHTPHU0HzclVquI+CocOkmTlpWZFzURgPHY/xKnUM3Y9fuFtFo
	IpAel1eMnwmdbkHtzmtBqsjEEdDNVUTnRsA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796989801; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jpOce1l817sZPRb1YwHgbpUg4kZqakxIqtgczFyPEbKJ3DQ
	uMMDbn4/+SeMsb61E5UlRKqj8uUYnq2regXYFo6QfA8UWD+xAxk+E4Xfou98YlWr
	0hQvjBQ3M+dThw0DL90nYeOOgZBKswS6ZQKgeBM3YHKdz5FKqzqDZyAGRXBmra/P
	y0G5j2LBDaer+MKdikj/1gNkuYPEcU7jKFaEfTisGujNR+ZD6vu/Pm+rzVglqrCQ
	O17Q1EJTF+8HRDoC8eVS2HZvqEHH0gUJPfbAewIjmtIVhCyi+P+9eEtqWIUEcYgQ
	4G6NxZfKzVSeb5zpDB+oMbBKZKz+jMFVW8wNWbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:EyFuXeCn/8q7jPRK/hM0xrD4mhUPcW8fkZeeozBZcQE=:bOziCLDtYzWo2XydOFGEoaGiTI32mI1V3ZMgrEs7Oao=;
X-ME-Sender: <xms:aeMba_wqH1ZP8kHbWpLDhFy0Hl-e8yKtmNy3NuAm_Saet_Hbccap4g>
    <xme:aeMba-R1YjeCTx-jLfmd4RMw2gAur0hEFDj6dWiqfMzMCeSQjbgxvHPFSEJ81YJn3
    pK3Jl7BhCD8JR-tNZtqrcW1TAa991EXOHKNQJjRFPBCKdqNMIqVjK8>
X-ME-Received: <xmr:aeMba-UX8d4boNvz2iUW5hE_fLlKjT8V_X6fN3j9LikgGa1zQ3jZpQ>
X-ME-Proxy-Cause: dmFkZTEZtqGopvYPyd/qAeh1Nx4mlJ23Iw85RE+2ny71O9WNj/41Kiryhvogy0rP1ff7fH
    aPeijIC7saZ4KNt6NRmnlTqE67YZEH3dBo5saRzHN4Z6bB5hXVtPdWyjm0qMGgHNEt9jzJ
    8DCu+5FzPmcqtmXbVz6qw7/dbKswayRkkolBxzak5poCRNaLnbDdVGsY1bhsIusv6GPT82
    /H15vOv3G5EVfh8PQNscpg4BOk3HbhUD5pjbKoI25/urxxEbZ6fuDHvD/BtMMzp5zvgaUQ
    lytre3AtUW4zQBFEbZPsq4SB7EIrnHwowaYFsETSVmJe2/v0ZHHfiSOCLAYEeIs9T6w4U1
    XNFsV8Qi6PjEu4VJxWDUKHwirkICaVH+TXBHMdrojdozGJ1/bu+DKP2zLrT0zBq5gIyets
    Qqhs+6jXYK1gWEQAQsnEtX9Q+tNhWecdbJIdEY6m/fMrJn4x4hBON32xm6Yt3YXhnNXRl2
    9pauyHwenEfyhEMqGF8uG9Jnr9ujU4NUtrgqUl5XXmS6zdQITNhCvie8PkTMzF/rs7Cd9x
    aI9HQPtJS4ki5pMuY5HfUmdlKb5dUehSEMWyERZbh5juxrVf0JWUpxTr1C4b0/RWIq3hA3
    CoQdtFPSith7NOUuzvXZr26WFVUgv3Ec6i5GJxPwnSlKM8iMQ9eQdQn8acRg
X-ME-Proxy: <xmx:aeMba4b4Wv5jBCjhh3Zdsw6K5mbqolXnBYLQ6mfMJOy953aM-NL3KA>
    <xmx:aeMba81qzQQkmRpdo8a-amRcgWnJrUmRFP2OAYH7OmfrZPET1a3vxg>
    <xmx:aeMbayj1_CKMt3e0tIOHUJ5Oj0ezWc21Aetu3roNsuW2rzDXsl2dbw>
    <xmx:aeMba4ZlwWJTQXP0AMcpVFmVKkPyKh2qqsuwBEcZSHlPMfXxpc--Dw>
    <xmx:aeMba10u5jdz1nj0daTXNgZIQ_N8BfzqSuQkPwDGoihZkYmNWK471mdf>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 06:50:00 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id de40f48f (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 11:49:58 +0000 (UTC)
Date: Fri, 11 Dec 2026 12:49:52 +0100
From: Patrick Steinhardt <ps@pks.im>
To: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Cc: gitster@pobox.com, git@vger.kernel.org, jltobler@gmail.com
Subject: Re: [PATCH v10 1/1] repo: add filtering options to "repo structure"
Message-ID: <axvjYJdLKELGfLV8@pks.im>
References: <20261130204858.3538546-1-markchucarroll@fastmail.com>
 <20261210161454.1330440-1-markchucarroll@fastmail.com>
 <20261210161454.1330440-2-markchucarroll@fastmail.com>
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
In-Reply-To: <20261210161454.1330440-2-markchucarroll@fastmail.com>

On Thu, Dec 10, 2026 at 11:14:54AM -0500, Mark C. Chu-Carroll wrote:
> diff --git a/t/t1901-repo-structure.sh b/t/t1901-repo-structure.sh
> index 02cc2b594a..08178e2500 100755
> --- a/t/t1901-repo-structure.sh
> +++ b/t/t1901-repo-structure.sh
> @@ -21,6 +21,20 @@ object_type_disk_usage() {
>  	fi
>  }
>  
> +filtered_object_type_disk_usage() {
> +	objtype=$1
> +	shift
> +	if test "$objtype" = "all"
> +	then
> +		git rev-list --objects --disk-usage $*

This should probably be "$@" instead (with the quotes, in fact).

> +	else
> +
> +		git rev-list --objects --disk-usage $* \

Likewise. I'd alos move this 

> +			--filter=object:type=$objtype --filter-provided-objects
> +	fi
> +}
> +
> +

Nit: there's two empty lines here instead of one.

>  test_expect_success 'empty repository' '
>  	test_when_finished "rm -rf repo" &&
>  	git init repo &&
> @@ -144,6 +158,199 @@ test_expect_success SHA1 'repository with references and objects' '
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
> +		objects.commits.max_size=223
> +		objects.commits.max_size_oid=0dc91eb18580102a3a216c8bfecedeba2b9f9b9a
> +		objects.trees.max_size=33063
> +		objects.trees.max_size_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
> +		objects.blobs.max_size=13
> +		objects.blobs.max_size_oid=97d808e45116bf02103490294d3d46dad7a2ac62
> +		objects.tags.max_size=132
> +		objects.tags.max_size_oid=4dae4f5954f5e6feb3577cfb1b181daa3fd3afd2
> +		objects.commits.max_parents=1
> +		objects.commits.max_parents_oid=df6400c01440c329f1011669c4c26cc0c7852887
> +		objects.trees.max_entries=1005
> +		objects.trees.max_entries_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
> +		EOF
> +		test_cmp expect actual.objects &&
> +		test_must_be_empty err
> +	)
> +'

This test here still breaks when using zlib-ng. It needs the following
diff to make it pass:

diff --git a/t/t1901-repo-structure.sh b/t/t1901-repo-structure.sh
index 08178e2500a..782faebf3d2 100755
--- a/t/t1901-repo-structure.sh
+++ b/t/t1901-repo-structure.sh
@@ -176,7 +176,7 @@ test_expect_success SHA1 'repository with branches' '
 		git notes add -m foo &&
 		git repo structure --format=lines >actual 2>err &&
 		test_grep "^objects" actual >actual.objects &&
-		cat >expect <<-\EOF &&
+		cat >expect <<-EOF &&
 		objects.commits.count=1046
 		objects.trees.count=1006
 		objects.blobs.count=1006
@@ -185,10 +185,10 @@ test_expect_success SHA1 'repository with branches' '
 		objects.trees.inflated_size=16578431
 		objects.blobs.inflated_size=11962
 		objects.tags.inflated_size=132
-		objects.commits.disk_size=163722
-		objects.trees.disk_size=284547
-		objects.blobs.disk_size=21022
-		objects.tags.disk_size=126
+		objects.commits.disk_size=$(object_type_disk_usage commit)
+		objects.trees.disk_size=$(object_type_disk_usage tree)
+		objects.blobs.disk_size=$(object_type_disk_usage blob)
+		objects.tags.disk_size=$(object_type_disk_usage tag)
 		objects.commits.max_size=223
 		objects.commits.max_size_oid=0dc91eb18580102a3a216c8bfecedeba2b9f9b9a
 		objects.trees.max_size=33063

> +test_expect_success SHA1 'filter by a positive rev' '
> +	test_when_finished "rm -rf repo" &&
> +	git init repo &&
> +	(
> +		cd repo &&
> +		test_commit_bulk 1005 &&
> +		git tag -a foo -m bar &&
> +		oid="$(git rev-parse HEAD)" &&
> +		git update-ref refs/remotes/origin/foo "$oid" &&
> +		git checkout -b grobble &&
> +		test_commit_bulk --ref=refs/heads/grobble 20 &&
> +		git checkout master &&
> +		test_commit_bulk 20 &&
> +		git notes add -m foo &&
> +
> +		cat >expect <<-EOF &&
> +		objects.commits.count=1025
> +		objects.trees.count=1005
> +		objects.blobs.count=1005
> +		objects.tags.count=0
> +		objects.commits.inflated_size=227371
> +		objects.trees.inflated_size=16578363
> +		objects.blobs.inflated_size=11958
> +		objects.tags.inflated_size=0
> +		objects.commits.disk_size=$(filtered_object_type_disk_usage commit grobble)
> +		objects.trees.disk_size=$(filtered_object_type_disk_usage tree grobble)
> +		objects.blobs.disk_size=$(filtered_object_type_disk_usage blob grobble)
> +		objects.tags.disk_size=$(filtered_object_type_disk_usage tag grobble)

Good.

> +test_expect_success SHA1 'filter by both positive and negative revs' '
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
> +
> +		cat >expect <<-EOF &&
> +		objects.commits.count=20
> +		objects.trees.count=1
> +		objects.blobs.count=1005
> +		objects.tags.count=0
> +		objects.commits.inflated_size=4411
> +		objects.trees.inflated_size=33063
> +		objects.blobs.inflated_size=11958
> +		objects.tags.inflated_size=0
> +		objects.commits.max_size=221
> +		objects.commits.max_size_oid=c1d3cb6c863e93a546c657ccecdf0f643d2e18af
> +		objects.trees.max_size=33063
> +		objects.trees.max_size_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
> +		objects.blobs.max_size=13
> +		objects.blobs.max_size_oid=97d808e45116bf02103490294d3d46dad7a2ac62
> +		objects.tags.max_size=0
> +		objects.tags.max_size_oid=0000000000000000000000000000000000000000
> +		objects.commits.max_parents=1
> +		objects.commits.max_parents_oid=c1d3cb6c863e93a546c657ccecdf0f643d2e18af
> +		objects.trees.max_entries=1005
> +		objects.trees.max_entries_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
> +		EOF
> +		git repo structure --format=lines grobble ^master >actual 2>err &&
> +		test_grep "^objects" actual | grep -v "disk_size" >actual.objects &&
> +		test_cmp expect actual.objects &&
> +		test_must_be_empty err
> +	)
> +'

This part here still puzzles me. I would have expected the revision
walks to result in the same on-disk sizes, and consequently I would have
thought that it just works.

But as it turns out, it's actually a bug in the new logic. The thing is
that `test_commit_bulk ()` doesn't even create any new blobs and trees.
So consequently, the blobs and trees in the negative and positive
revisions that you pass here should be the same, and hence we should
have no blobs and trees reported at all.

The funny thing is that even though you pass the negatve revisions, the
rev-walk surfaces those objects anyway even though they are uninteresting.
So you have to manually filter them:

diff --git a/builtin/repo.c b/builtin/repo.c
index e52295dd37f..07ea9d1aff7 100644
--- a/builtin/repo.c
+++ b/builtin/repo.c
@@ -930,8 +930,18 @@ static int count_objects(const char *path UNUSED, struct oid_array *oids,
 		size_t inflated_st = 0;
 		struct commit *commit;
 		void *content = NULL;
+		struct object *obj;
 		off_t disk;
 
+		/*
+		 * The path walk also reports objects that have been excluded
+		 * via negative revisions. Those are not part of the requested
+		 * set of objects and thus must not be counted.
+		 */
+		obj = lookup_object(data->odb->repo, &oids->oid[i]);
+		if (obj && (obj->flags & UNINTERESTING))
+			continue;
+
 		oi.sizep = &inflated_st;
 		oi.disk_sizep = &disk;
 		if (type == OBJ_TREE)
@@ -1012,6 +1022,7 @@ static void structure_count_objects(struct object_stats *stats,
 	info.revs = revs;
 	info.path_fn = count_objects;
 	info.path_fn_data = &data;
+	info.prune_all_uninteresting = 1;
 
 	if (show_progress)
 		data.progress = start_delayed_progress(repo, _("Counting objects"), 0);

Now that also indicates that the test itself doesn't exercise what we
want to exercise. Which I think is good in this case because it covers
an edge case that we probably want covered. But we should also add
another test case that does what we think it does by creating actual new
trees and blobs. And now with the bug fixed I think we should be able to
use your new `filtered_object_type_disk_usage ()` helper to calculate
the correct sizes.

Thanks!

Patrick
