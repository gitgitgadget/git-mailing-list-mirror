Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292896;
	b=oKK0DVP8Nz0gppP7HrE50XptuThmNH6Y84HyglTwCLyP8FEoEdfvdFh6FBOw7gG/kyds
	 2x0qLxCQA8O/gJes7ELzoHKHauq9SVhqW3L8r2rGxSQHofMObrPqctuUIgow0fmpCXoP9
	 KLJYoQJuHge7PWvNctf3/Fn3g/WY/Edbvtxus+Vnk8dBXQBc8i7kO5Vk7tu28K5T1EYh+
	 JEtLyrjNlk//oICpdJVggxfWLzCnzqPawus28c6BpVs135gA/utL/MdIDse6YZ/dElnDq
	 BDFIZwKqSLiq/MuZXdZEsVFrY4QYocNHEsHscYzVKb7bF2fHlFtH/ohdzNPhbqfw3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292896;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=DZ044EvRv5iftk4wgUwWwvbjMdb7RuB77Gwrkjj0s6Q=;
	b=P6+OlaV1m0/cKITqGTD3ncSbMtFBZiOXljkkRwPOOnpOa4bcewSMyXpfQ7BUs0TdEgrj
	 99zTk6BeLfFSEKs40rqcupIl/Cc/+XskWrrkJeqodicCDZcA7mP5+hWa+cB7SH3Bc9xo0
	 Q4vLgO+g8CVkjGZo+PKKz0qefv9gLyqbkticsi4GI/bCWpXz5hPEN7OpkktHer8xlTFEP
	 VNjaUHbHYnMOF9ZnX0g5hDWeVfSEnTtEriDcpt9Ny/kSbB1hsFgkxH3boxza1jyckcjTr
	 a6iU6IwfB9us4owb3NLBdsmn+5l2lSWaKmNKJMOidRSKLThSbRuHB1QhBuUlEzUNdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UfvuUpk8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YFXJPmgN;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B54606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UfvuUpk8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YFXJPmgN
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id B3BE0EC02F9
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 19:01:34 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 19:01:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797292894; x=1797379294; bh=DZ044EvRv5
	iftk4wgUwWwvbjMdb7RuB77Gwrkjj0s6Q=; b=UfvuUpk8G+FNn8XCikmtvAVVsA
	jWcGJD0Hg79gKj5b4j9fJFNWXB1g1hrqhkFO2F8dBDPC24dV+dd91IHjwVk/KfTQ
	zTGMqlDBfZypz4m0njAA9Jocp5MG8n3RSRLvOBzUHK/BWCvDx2DyNGSqqBJoEWTh
	QZ9NRPL/ZNGvg/pn3GNqrJgD/rXc04fYBUZhkc6etMW94zklJmJiK3dqOALQ0w7R
	Xpv2cEZ52/WlDzyUG7cERetIB3+izwiIoLruUeKEUGymwH9SqwJhCrmYxCNIG2wr
	V8FORbr5c+k/GL7ws1KIrYHSkj6j8s5vXWE6F9R00ka1yyjA4we0TU+lHLNA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797292894; x=1797379294; bh=DZ044EvRv5iftk4wgUwWwvbjMdb7RuB77Gw
	rkjj0s6Q=; b=YFXJPmgNnZNiuXvVymUizxfHDrIjtn/vTimuzcqhj/eI3NeGirL
	IoMwlDR2Wp/zZuP++7wO+QWjiQAXTRE/SS4d+hC8jviN3AJTSGmBwL1qbVpth7Ak
	YvfvCOxrccMB+vxQyAWUaLlPZycuXd19bHKq6bTKismJcv4RVbdiB5X91f8YFUm2
	MeecD8YXqKgK/K5UR1yREaWOTknso+l3A7oRGdxg7UxKKG7TKS3zDJzlkMGBfauj
	IoPuhE00vK+kI9p4yJ2AY8xhBndwqlQ4N8kvuQNfe5l2AIZZn7o6U7/Yfi7dhFOR
	ZDKEFwIpBM1hntT5u4PUwZ3bk5t9cusbEEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797292894; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:JcvE5RAQlW4JFrG5gOcEdsUdssZqNeeHAQuzng6qjGCZkjj
	enZBeY1/Wx9SIjVonoVeBIxZ4dM0Mn/48fX6Vtyp8yDpH91lJ4biKEV9rzGvW132
	mWcd003FQSZsvZyFX1JLo82NB7VRZkVjEmfux7FEvP4N2WSmDFbws2uYyF83su36
	FQzKK9qWiZYCZt4uU0H7Y4/qJ8JIeP/eKYq/OdfxJ1mRr75mltTLJsiU6QTrgvF5
	zi4kPgHkFm8yNfbBX4rajVsr+6sx4rbsiO+8M1+bBHri4b9q/rdOkxUnPeL3GOud
	URRXvkTxQf8Ka9HbBanFzP5bYXnGk4ytMNC/fJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:I1iXwiiKYmAUp8v3U1NOgeJtGHyiGTovCJMUljXWRVw=:JpSpsTOgg/nmrcp5EAY94UyUGAZ3uRgDi1jdXkXllRk=;
X-ME-Sender: <xms:XoMgaxkz53TECJ4i2C4OBtKpoI6459Iz3ey58Hw1iGvnVJzaYcYFpg>
    <xme:XoMgaz34k6rl5f2bYU4Hubhlt4N8pHcGbCsW80f7-qeyOQAgDhr_AdeNPplXSfDQu
    cOMACMrgd2Ifrmqk61aC-CsVJ-ACdkwDiTNoiugHTbzYw6SeU8xXg>
X-ME-Received: <xmr:XoMga8qNLb7sBzIus2u2vjsghpAu4xdZi3AhHRPeyIMKI1LzJ0K9ftxyGeK-2BPDPxYRfpWnsyawvWbOmaaF5vXAuFkqg0AHuQ>
X-ME-Proxy-Cause: dmFkZTE1iZWaqIkaEz6sls/3/9RUltRz8vVpjUwgrrCJblxGulDNhcipMirE/zxLelnCq/
    tZWZoVb5RV2S5+2jSQbPzy7xg5fRk643gc2LTEvBOjKii+FxB3Lt+Kq9wrKObBBUC8Mxx9
    kTyms6Ef9poOEiLXM72hfn/0v39JD7GsrgI/obIk5Y1qmO1Eqo327CqmT5IbZx3GKj86G8
    WtZdnY/DRwlP8xzYXpQL0KUp3gNAn8pXVwt6qQqgVI7HLjwUdx1Em2CgbW65VITU+OH4Ey
    cqJnT2fDldwVnmn0vJdNyDQvg5tXzfPu+b3+aTle0rPOHUIIB87y1x2EjvPCP77sBxsPtv
    TZnP2vkDw/ZNVJJyJeU2Twu3a6t8PH+kVUomXwrVEqTaJFozvJ3lvjGPysjBRHbmyQyAVM
    GYrYdX3WqTRrQoxdSAdDUn3un2a3lSHOJrfJblCGCUGYCGXYbUs5F/UtuLxxYe1kg8dcwa
    kOFcocHrIxvSUc5BGzOXgPzxYI6VG6pGzeP1w0e4wvVie4kkG7TrR05wqawds8GlGVxwBv
    6QuPxhlqnwsToLTc0LVfSAT6j2sdT9UhLPnoeEbaRCPSd16T2QWtKNc7fSM40yoLIjFC5N
    R9u9VOZeDlPiZsDG6dOOkiQFHtkHojDomxOmg0nSrUcP/L8xZ8/lrgMDDCKA
X-ME-Proxy: <xmx:XoMgawfpIKKwr6oKPg82PA4TRKccp3qd_I8sJ9QB9jmEjslIuWXAgA>
    <xmx:XoMga7q3FCsC5Ca8N8BjYTcQ1mlx1C-WGcqlmZWbJ6XYi9AqULdXeA>
    <xmx:XoMgaxGk8e42wgQQKweuYkkF8oH52f0gxFPd5tCme5NrJgFPf0O6og>
    <xmx:XoMga7s04VsmnbTz23LURxcZfSnGLxKGC8N9Y6Ui0oks8APJsQgPIA>
    <xmx:XoMga-pio-2ILE7NRml1WlVpKJruzZdSSdZsnbx1pQeyG4CAqtYJb4A2>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 19:01:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 1/4] t7610: use update-index instead of rm --cached for
 submodules
In-Reply-To: <2a3f839fd1db44637092c2979a4621308a5948d7.1797243932.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 14 Dec 2026
	10:25:29 +0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<2a3f839fd1db44637092c2979a4621308a5948d7.1797243932.git.gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 09:01:33 +0900
Message-ID: <xmqqh5gf5s4i.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> The submodule conflict tests in t7610-mergetool.sh use
> 'git rm --cached submod' solely to drop the gitlink from the index
> while keeping the submodule entry in .gitmodules intact for later
> 'git submodule update' calls.

So, these 'git rm --cached submod' tests expect that (1) 'submod' will
be removed from the index, (2) the entry for '.gitmodules' will not be
modified in the index, and (3) the entries for the submodule 'submod' in
the '.gitmodules' file in the working tree will be removed.  If you
changed 'git rm --cached submod' to remove the entry for submodule
'submod' from the cached '.gitmodules' file, then the updated 'git rm'
would still do (1), but would violate (2) by mucking with '.gitmodules'
in the index, and also would violate (3) by keeping the '.gitmodules'
file in the working tree intact.

> Switch these setups to 'git update-index --force-remove submod' so they
> express that intent directly and do not depend on 'git rm --cached'
> leaving .gitmodules untouched.

Using 'update-index --force-remove', we still do (1) and (2), but
violate (3) by not touching the '.gitmodules' file in the working tree
at all.  Are the subsequent tests not affected by the change of this
behavior?  If so, it should be explained in such a manner as "we would
stop updating '.gitmodules' in the working tree, but the later tests are
not affected because ..."

Three of the four changed sites are branch setups, while the third one
(in 'file vs modified submodule') runs during merge resolution after
moving the conflicted submodule aside to submod.orig.  Saying "these
calls" instead of "these setups" would cover all four cleanly.

> Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
> ---
>  t/t7610-mergetool.sh | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/t/t7610-mergetool.sh b/t/t7610-mergetool.sh
> index 0128b14452..0d01ddb26a 100755
> --- a/t/t7610-mergetool.sh
> +++ b/t/t7610-mergetool.sh
> @@ -434,7 +434,7 @@ test_expect_success 'deleted vs modified submodule' '
>  	git checkout -b test$test_count branch1 &&
>  	git submodule update -N &&
>  	mv submod submod-movedaside &&
> -	git rm --cached submod &&
> +	git update-index --force-remove submod &&
>  	git commit -m "Submodule deleted from branch" &&
>  	git checkout -b test$test_count.a test$test_count &&
>  	test_must_fail git merge main &&

This will break when "git rm --cached submod" is updated because ...?

> @@ -507,7 +507,7 @@ test_expect_success 'file vs modified submodule' '
>  	git checkout -b test$test_count branch1 &&
>  	git submodule update -N &&
>  	mv submod submod-movedaside &&
> -	git rm --cached submod &&
> +	git update-index --force-remove submod &&
>  	echo not a submodule >submod &&
>  	git add submod &&
>  	git commit -m "Submodule path becomes file" &&
> @@ -555,7 +555,7 @@ test_expect_success 'file vs modified submodule' '
>  	yes "" | git mergetool both &&
>  	yes "d" | git mergetool file11 file12 &&
>  	mv submod submod.orig &&
> -	git rm --cached submod &&
> +	git update-index --force-remove submod &&
>  	yes "c" | git mergetool submod~test19 &&
>  	git mv submod~test19 submod &&
>  	test -d submod.orig &&

'update-index --force-remove' calls remove_file_from_index() directly,
just like 'git rm --cached' does, so this drops all unmerged stages of
'submod' without touching .gitmodules.  All four changed tests later
invoke "git submodule update -N" and rely on retaining the entries for
the submodule 'submod' in the '.gitmodules' file in the working tree.
Is that why the proposed new behavior of 'git rm --cached' is
problematic and expectations of these existing users of the command are
violated?  The switch from the current 'git rm --cached submod' to
'git update-index --force-remove submod' would also start modifying the
'.gitmodules' file in the index without changing the copy in the working
tree.  How would the later steps of the tests keep working the same way
as before, without an observable change in the behavior to break them?

In short, you need to explain and justify these changes so that they do
not look like papering over regressions caused by your planned changes
that would violate the contracts with the existing scripts.

> @@ -656,7 +656,7 @@ test_expect_success 'directory vs modified submodule' '
>  	test_when_finished "git reset --hard" &&
>  	git checkout -b test$test_count branch1 &&
>  	mv submod submod-movedaside &&
> -	git rm --cached submod &&
> +	git update-index --force-remove submod &&
>  	mkdir submod &&
>  	echo not a submodule >submod/file16 &&
>  	git add submod/file16 &&
