Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865857;
	b=UGcX/za3JJQFnrSgFSvNiJR83c8heBlzPT2yQT6kU90VfN6YJCgv8aBAkX7Nf4ZLkmAr
	 zVNeYf85KKLq9wZ0sBhKuYIgG7TcJmGFiFkcbg4GjyCO/hyufeCp3vREC7On1cvoez4He
	 XqxiZ5Rbd+SUeWqsQMIQXJvewrZowB3IpjPSbXBUaOtlhlyFE4lnT/1eHEj5BHeBL0FTn
	 NWjFBXwlhzHabm/PIxlMrvTiTv8yJPZPqk9vNIrkXCA1INBhOL75fLUmLzUPaWSTCEL4T
	 6G9uFY3Obp3FhFBdwRPH899fri3rc0TkpCL8ztjD7vPKxtR22ldoQn10h/+KqfSvJig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865857;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1uz3jbZz9ORuAyGYQwn8D6tTIZ8VQATzd0qxGJeIh7U=;
	b=2vp4QFlT2sUmYo+rE+ZLjyH/+Z2bs+cG1xM6+oKqwzn51Vh4Kqt32RadgElDHiD61Yzz
	 FZxhWFe3xPTrgKPAYeNVRvvTDHDlNP7XdT9jm8jyqHZAclnhF7VUTlp1Sgme8Mw4FHz+J
	 UEblSUl3/n13YDpEkzzXZ1T+iuu6faIZI44jfzLcJgmZ3ElTwziB0Z3ZHTClufEztMgeo
	 FBuLotuYK+wffTJ+BY42IEa2bxTCbLQcW+JlO9H/lAus2Vh8DNNw0QzzCp2N8lAk6J+eN
	 ACNtB5YAbsHZHppXNjY73v3SzM0aBvNRJ+GGwbjPT7a76ygl2zGGJbcYT98dSF0Q/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=QxVHTVky;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="firO/+M1";
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19931606A334
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19931606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=QxVHTVky;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=firO/+M1
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id 43673EC0254
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:10:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Mon, 21 Dec 2026 10:10:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797865856; x=
	1797952256; bh=1uz3jbZz9ORuAyGYQwn8D6tTIZ8VQATzd0qxGJeIh7U=; b=Q
	xVHTVkylA82M9hHCi2f5Sqv815oNEuyOGl5ReMH6SAzBiUOV3miQ4Lk2aWG4jsBq
	s6qJ1P6NKgbO4z2rq9OX+S4Okthpcy5Sr3yyQbhPDxFw95i1wPGgGD/gHU7EBzTX
	Kmu36bX0T/8S6O4QZ3z0u4FDCt0c7wsmlvy64m2AfnuaTMLY2puUtO2WMVwhC8qM
	MX1z9W6NLb0nbNZGHMhMm6MiNv9f5jHqbBTG+NWWnwSwqNzfXsTVkPUdf4kWN4Dl
	QBNJpdYndbty7it3vZRTaRSReDF63A54SPqPWf5nz2mD6pr7hOH/+KP3bzHt7cfo
	H2KEFXuYp74zW6cuUQhew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797865856; x=1797952256; bh=1
	uz3jbZz9ORuAyGYQwn8D6tTIZ8VQATzd0qxGJeIh7U=; b=firO/+M1BoOjUNI56
	XpW8NwugzimeqtDXz2lIcQx7ms6qgL2C7/bova6rZfy658A8S9RGlkbvdCCE94vx
	aHx5Q5j1/YSTDlH6Dnjs0HGnOs763UVduMkNSlpYLQpJ81Y3oJFcklk/E0Unn2MB
	/gCIO0UgM9qB3ZbVdb4c2lFUHoNTrkgBkxgem/XR8vBcrfoezJAhJh+F02qNFJH7
	QfnDKRwZgYUn0Qd6XVgKrRj8zwuYAag5Zj+6KE5etyEusNteuATVo49Ls5bt5OQD
	huI6i/uz8Bzpp39HiL/JQ4tCniB0EDS99HKdF4e9HVKWm24ccSgRyYoIzaj7WOg1
	YOvEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797865856; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:cME0RnkiRDyZP0kL31jqy/Qb9WmZpd2tFRJDvYL+sCs5ziV
	sVIz+3n2s3S5BSltOlpsJnA+B3fCcF/Nug60Z0fORFWC97rw/cHqjIh4K6WxGnXg
	cQLMjnD3dcwtK8svBSyFZ5Ix9fZiKLY5mj2LJXalj9lATocY+nnPFIRSosgpP8w0
	NYklnUz2lEKopRG/sVUwCPsGV6N1mHBFD4EqLkWMgTVAE4KZYyf0Du+mtZaZOFpm
	/9ht84iA5/1EBM0sCHc6wiQrSEh0hN3cHw1OpQD1NxYFIm6FjWJmFooNUv71qnVH
	KsHmh/XRL34r0Uu6zsZh2jYr54tefh4OMXrwD7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Mss/BFGETBVoT4V2aDQTOVMA8tklAJzF2O0/D0oWzzQ=:G9HTWJfTBKZpCdbhhabTv2A866RNEfRM5SO6HE9k+yU=;
X-ME-Sender: <xms:gEEpa-4lLBGetyDAWNmEecZdi7GuS-1BnmCUY9aIYnG0CNhg3e_Pag>
    <xme:gEEpa-zgdHAaP2wPVxKh_sjAWRSuOEqtYH615AFRtIXQgMjzdq-gO9yLOS9FxkwI7
    2V6J0Aa6ldc0FFpe7Sh0NYa1uWpbfb2L1rOtK_S_SgYE3mdACySkeL7>
X-ME-Received: <xmr:gEEpa1xfeoh10tmF2SnZhbxht0_GDJn95vLIBgmU_PfygZJ3PA_ROpG1HYEjcwF11pURb5_iy3ubF4jxX3D5Bb1aJZYiDUXpiCR83SXox8rv>
X-ME-Proxy-Cause: dmFkZTFk1ff29O3vk9k4MAopzrPU7ThhOa86LKzWBhWqGK+uS76kZ6MVKUFxUs4sY6MxtJ
    vKn7yYv59yzk1s3Q/FDnl3X47DQ/U8TD5uxSzIcd5sQ3f1z5E6mMDsFsWjAdaFvj6KzPKf
    lBh8RQSc7LmWjuSFvpIdAqbcHiTS/WeitWNiCCmyXKtf24/HGtP2CNeQMS8ZvbKcHb16xE
    0xeBaihO5XsWeCXIdj/nPpiKC3c2YvrTVXZaFjt6LJt6G2w4wlyjkaHGLhS/t8DtPIJ048
    Smn82frvdqtqmD15ea03EGK6L1QdbNnrn6ys1SHgTjEp4zEQJNYc+xgp/JSaXHAt4NWZi5
    PI61v4dhRh9sod9r3L6Pv2BxvoiATkZxGVAG/TQSfoBq3Z0qThvqmhLWcSGzHnVEgvM53K
    ABZ7npsl+kLlJ2Ca3fF9Sa8ua7eoB0/hxzICT8S/fhqg0izOLh3HzPArmKcBVJsnkay5M0
    vyKFQzgIJDo56zBjP0L7rndNzGDHp0Wgo2T8URqG0QW8Dngnmv8iNxddAZss/RyhTJBxJ/
    9LmKGYJQrHj7Q7QJa4uGpoe5nN7jUXu53EkRoLvcNcBBvF+qVEh21BrtbGDUNlyoBiE5ns
    7nqF8/a81LZg9zCH7edwdg5larZzKVfO16wQ6kTL869MKcWY6LPrnKIRPffg
X-ME-Proxy: <xmx:gEEpa2xsOERNxBm0SaG76Yf3bh5jiyvd3ZYmYWCc1FKZaYPUzxSp5A>
    <xmx:gEEpa_buFI69-fc8bEoUda56bIDSXQjNFk6HGXN-rF9b-TKK8wBPZg>
    <xmx:gEEpa3UcX_AqVTFxY5qls6hRIwynJ1Qc4N2eSFBHRUMk61nJHZwzPw>
    <xmx:gEEpa9iDJdSkAKwJmgM0S51StCnQFmKxjMX5AFnej8XE8i9Q2kfQwg>
    <xmx:gEEpa6ANhsmc7awwnwUjDD70jWCL2NyNgqGMSEFnyqZgpI5r0Awj-K8k>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:10:55 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: gitster@pobox.com,
	git@vger.kernel.org
Cc: jltobler@gmail.com,
	ps@pks.im,
	"Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: [PATCH v12 0/1] repo: add filtering options to "repo structure"
Date: Mon, 21 Dec 2026 10:10:52 -0500
Message-ID: <20261221151053.157320-1-markchucarroll@fastmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218191446.181355-1-markchucarroll@fastmail.com>
References: <20261218191446.181355-1-markchucarroll@fastmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The current implementation of "git repo stucture" provides summary
information about everything in the repository - all of the
branches, remotes, tags, stashes, and notes. But sometimes
to properly diagnose a problem, it's useful to be able to
filter this information to get focused data about the specific
part of the repo that's exhibiting a problem.

Update "git repo structure" to use rev expressions
to filter the set of objects to be processed.

This implementation makes an awkward trade-off involving
"setup_revisions" which results in doing the ref-walk twice when
revisions are specified on the command line. In order to accept
the standard revs parameters, it uses `setup_revisions`, which does a
ref walk and populates the pending objects list that will be used by
"repo structure". But this ref walk doesn't count refs in the way that
"repo structure" requires, and because "setup_revisions" doesn't support
a custom callback for its ref-walk, that's not changeable.

So in the cases where a user specifies revs, "repo structure" does
an initial ref-walk as part of "setup_revisions", and then a second
ref-walk in "count_references" in repo.c to count by reference type.
Further, if the user doesn't specify a revs parameter, "setup_revisions"
is not called, so the "count_references" walk needs to add objects
to the pending list. A parameter is added to "count_references"
to allow it to distinguish the cases where the pending
list is already populated from the case where it needs to
populate it.

Differences from v11:
- Fix stupid errors in v10.

Signed-off-by: Mark C. Chu-Carroll <markchucarroll@fastmail.com>

Mark C. Chu-Carroll (1):
  repo: add filtering options to "repo structure"

 Documentation/git-repo.adoc |  31 ++++-
 builtin/repo.c              |  52 +++++--
 t/t1901-repo-structure.sh   | 268 ++++++++++++++++++++++++++++++++++++
 3 files changed, 334 insertions(+), 17 deletions(-)

-- 
2.53.0

