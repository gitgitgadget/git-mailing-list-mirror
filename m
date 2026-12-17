Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477096;
	b=4MArewNi/RjxR5fwaO1U2U8h9vl0hkJ9XKVfyGfz3zvAN0OKjOK1g1DZ6OdBzMILWGJn
	 h9Kqehab8XrF82G7B9gvn2zt7sfK1ztjENBQ7lIYSxs3gh3fGfaEW5E7U2gO5vemkBXP7
	 w9LZVgKyh2cjUt/k4vbkU/Tb2xwfMx2tQpUp4VHtNYe6tNz7G0pqL5x/EuHfbijdeIBKH
	 EDK0rllz8xli9ok50ao5b1k8i3NFY99ngVr3G2Yz8enMfiFY16BKLxXjHuxC7XidV+lOD
	 rZpGitDDUYE9yB9uNsf4s6r0GwhMDbxIXLu2Cs4U6H5yOsyKlnQWWLJqol9YlaXcbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477096;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=+2ItzgzJxOWOJ0p28g6RwUgjaubU2pr1CRR4O0JVtG4=;
	b=wspc+F1Uevw7IbwPmsubKrmLNF/O+fCBc76FdjhZcu1VCGm9xJ83M38vxLIuQgSUZr7N
	 wtMl8TZnXw9wS5gQ0Z/IdT1Z9iq3ezhOEHkhoTmVKafz/+yA/+LSomzLVsZituLBnm5+8
	 YEzjiTrChbSjI7hKfPCnYssz2ozYYSdRytAVrw8fVxJQ/JxTnezGlYpUo5h1tTcsL/8Xf
	 E2b41i8HEbO0Rm6IzYOFBFTgw4yqgUQO2ClxisYOArKr78KcBw9JGPx3v5zkZEnJzlvVY
	 CSjbg8V/+eU63DF6MVY4jHMPYtH+ymjG4WxSwgzMWHKnuODqyndjuc3XMy0P9Adye8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="pTvpdK/b";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sdKQgxI0;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A4D606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 03:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pTvpdK/b;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sdKQgxI0
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3B0D67A00F4
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:11:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Wed, 16 Dec 2026 22:11:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797477094; x=1797563494; bh=+2ItzgzJxO
	WOJ0p28g6RwUgjaubU2pr1CRR4O0JVtG4=; b=pTvpdK/bY+OK8SM58DDNoLkfg1
	TkRoL2a6fj7p0iLLWbzamRTN8vZEPCvl1nQ/yAqamcvTEk9qjUTBqY8zMyzIps2D
	h0p/HoXfkGPPY/r0ww/28Ua5fJ8lf0ePaARhH5aNt2xWRrcdwnxlqhzA2FOCN6p1
	1Mko4XuVHWVlEx9RWCKoOAKEb8Vuyz+p95zyVUHijpJQ+jTziC9wp5mhd3+OUCEP
	vc/zd80IYY9NnTXHh2Zs4/ToR8uYXnrKQmfS/9n38Aquzw7Q1LZaCTnd5b8syndB
	hEy35k9vTvOGJeyHjhXMXoCDfKqDNZjAXBnULdiW6mggCpoR6wO2QshqTzhg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797477094; x=1797563494; bh=+2ItzgzJxOWOJ0p28g6RwUgjaubU2pr1CRR
	4O0JVtG4=; b=sdKQgxI0+luTRXTGF24dSiYi3evWFVCVWwexD1H9WMthFRu1P7h
	DC2gbMZmH/u63OUCZkR3D5XxUFWQcsLTcCu+B5Pp30AiOLS6Gxh6H4Uo0mxPYnyJ
	l2fhVVOlcxJETt5D24dPUYIXNW9fKle+nQDfshcL21j8NkwkXIFFy3s7aM3KA1hl
	VZOXCor5kR0X7aBY+bOAda+vnc/5cgt9bARaAHtpiFtSXaYIxlMA3XMdkkFQLM+Z
	htzyCLTJTXQadSYRf3QLIShkcsSr17ToKjEfEWW92KftJEDa8qxzXz520/yvcHzd
	bgHubm7pdCXBcGBT2Kzmlh/jLCBj/YV7zEA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797477094; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:J0GEiFQogtMeq41rn/r64ET8lhqqPwPw6vmZzucfYFtzVEb
	HX/qClg+/c/nOnmCkBpAjTwVbdhjQxcO3nHfXi1p+r4NCOrTV2b7REnm/LCJxeTa
	+0uB24YzqYf4/B9ixhC6Ae3DBgf0MCFUOgmF7k6tb8sJdKdt8Z/e/dNSZ8S2wup7
	xPChhzcwB8Oi/+Zv3Z2HpzkD06g4nX6QzOq9smp6tWb/r3Pf+fEi/ic2K0wYxj5E
	SmJxRFAKEutdw4+JOpRzT1G8isQtkXfJDIqWT6wZwY4yPmS+yNWo/OjoumtCPILy
	ggG5beK6C0Q1uatGnOezZnwFcp+rOFKMJuoa7Fg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:YfJDiS0Eh8kCk+TgUNl6B4QVN/gPMMSSTp3pLmrOGME=:oYHVgYxm1fVDQOPCf8K5f2FMvWAaG7/mDyHVJWbtSoM=;
X-ME-Sender: <xms:5lIjayF3uXSS30A9nuwrLFhLpl39ElTVg8GytS0gslayOKlfN4r4lw>
    <xme:5lIja1ljOcOjSGrOHhe3wh3R2HIBpF8NtY-xzvKo35cElqMSNooyYVab0kJ1ON4vA
    CXuLaxfVc9R-TlXYVlCDQsIB4pHa8GSNvuZ9AOzdnihUUXWqyvlitY>
X-ME-Received: <xmr:5lIja-YeAV6RbubpkG-3fYLVZxu7M8HszZhIQ7LQvRgvDM3JBoZC5DuKYoxTmbkq56A_IJnIp_89EXvr7ASp13KPS3i86EeX1w>
X-ME-Proxy-Cause: dmFkZTGote4Jl8XTZou2BTsy/CRTfJjAp1Zn+iwFitV1nUFn+UQVAHPVF/q7keeY/mfl1t
    9BXlMdZc5HbuHg6AKoe3TPn+F3wiyKifrqdSNq5wBmKdGQW0LLEeWBDQijWTUO5AjWJ7ZJ
    3oLtjrQnOzO1fRB3UHetxYR4mpfynsSB3pvjFfkGt8085usDFghUK0salgJJ+zFewmlitv
    wfkmfWSEtb4Cq4WAL09mzINH6Ha5xB6DzxnYV4leX6DIpV017Rs0isSxZk/+KEBaLhUyUP
    M/Nj40dOlNHXSVyRt5ddoYEBzImeJQP8CNjyGoNWQmVDok1u0nvNfQ36jOe4iwGZLmuZdz
    9KzjiMlVJH7zw1pj2vcVS6sPjoaL8Z83v1AWhKBLiJ9rS1iH+AgNtCV43clzIjOle26Bgc
    Nh9H+falEY3Lg1WkKNV5APyktnNdggpOlKEdAz7m4eRqBU/C3CPg0Uq9XGRCRv3o6b2hDH
    k6itVbnAe3EntQemLah9YdAKhVr/3kI1gHIC9VJr55gDMBXRgThRTZDGNybJ7Js4qc7HCe
    Z+Wd0+fbFNlzdtHKT3LcVVIfQgPMw5iVjxFsg3iZyKxONUzQe6dEuPXoo2rd8kpc7em08L
    XjGotw5LW7I5u6kM0MNksgIgGER7p0AY8XZIKsZ/ryKYZRtAPjozqvOjcwGQ
X-ME-Proxy: <xmx:5lIjayE69IbuCG8aqYUrRfagVH4jIZzArctdrlp9hZGdpJszmqBHlg>
    <xmx:5lIja3I6V176a5df-E2N6qqTt-KmLnWCIdkcuzkeLil8doK2rRy-7A>
    <xmx:5lIja1OuC5mBv1CR7smBFrXCZMTmTXTIBX5o6Bmiddwn5vlfoOiC6A>
    <xmx:5lIja_km9spim0hI2SvXaFJxpGliELVgBGGHhehevAGIBWp4kDGONw>
    <xmx:5lIja-oF9Qa-0_cy_ESl9_IeQV5F_c-bTc5wcd3RjhbRbRL7Rr5g5ogG>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 22:11:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Orgad Shaneh <orgads@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Jeff King
 <peff@peff.net>,  Karthik Nayak <karthik.188@gmail.com>,  =?utf-8?B?w4Z2?=
 =?utf-8?B?YXIgQXJuZmrDtnLDsA==?=
 Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v3 1/2] fetch: test that --force clobbers a changed tag
In-Reply-To: <6ee374acd4ddf66ceadf3bf34ddbf45d4cc3feb5.1797430656.git.orgads@gmail.com>
	(Orgad Shaneh's message of "Wed, 16 Dec 2026 14:17:47 +0000")
References: <20261121214633.1523706-1-orgads@gmail.com>
	<cover.1797430656.git.orgads@gmail.com>
	<6ee374acd4ddf66ceadf3bf34ddbf45d4cc3feb5.1797430656.git.orgads@gmail.com>
Date: Thu, 17 Dec 2026 12:11:33 +0900
Message-ID: <xmqqld5ovbx6.fsf@gitster.g>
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

Orgad Shaneh <orgads@gmail.com> writes:

> Changed tags can be force-fetched with a "+" refspec or with --force,
> but only the refspec was tested. The test also didn't check that the
> tag was actually updated, only that fetch succeeded.
>
> Add the --force case, and check the tag after each forced fetch.
>
> Signed-off-by: Orgad Shaneh <orgads@gmail.com>
> ---
>  t/t5516-fetch-push.sh | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)

Checking the actual tag target after fetching closes a real gap in the
existing test, which previously only checked that git fetch exited 0.

> diff --git a/t/t5516-fetch-push.sh b/t/t5516-fetch-push.sh
> index 2f46ddc9ba..68e0e2de27 100755
> --- a/t/t5516-fetch-push.sh
> +++ b/t/t5516-fetch-push.sh
> @@ -1160,6 +1160,12 @@ test_force_push_tag () {
>  test_force_push_tag "lightweight tag" "-f"
>  test_force_push_tag "annotated tag" "-f -a -m'tag message'"
>  
> +check_child1_tag () {
> +	git rev-parse testTag >expect &&
> +	git -C ../child1 rev-parse testTag >actual &&
> +	test_cmp expect actual
> +}

Using git rev-parse on testTag works for both lightweight and annotated
tags.  For lightweight tags, moving testTag to HEAD^ changes the commit
object name directly.  For annotated tags, running git tag with -f -a
creates a new tag object pointing at HEAD^, so the tag object name
changes as well.

check_child1_tag() is not a very illuminating name for it, though.  The
test is expecting that testTag here and testTag over there in the child1
repository next door are identical, but the helper name does not imply
any part of it, other than that it somehow involves 'child1' and it is
about 'tag'.  A test that makes sure the child1 repository has testTag,
a test that makes sure the child1 repository no longer has it, a test
that makes sure our testTag and their testTag are different, and many
other tests can be constructed that involve 'child1' and are about
'tag', and all of them can be called check_child1_tag().

Can we concisely state what the helper is expecting and how it "checks"
the reality against the expectation in its name?

> @@ -1177,7 +1183,12 @@ test_force_fetch_tag () {
>  			git commit -m 'file1' &&
>  			git tag $tag_args testTag &&
>  			test_must_fail git -C ../child1 fetch origin tag testTag &&
> -			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*'
> +			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*' &&
> +			check_child1_tag &&
> +			git tag $tag_args testTag HEAD^ &&
> +			test_must_fail git -C ../child1 fetch origin tag testTag &&
> +			git -C ../child1 fetch --force origin tag testTag &&
> +			check_child1_tag

In builtin/fetch.c, update_local_ref() allows updating an existing tag
when either the global force flag (--force) or the per-ref flag
(from '+' in the refspec) is set.  This exercises both paths for
lightweight and annotated tags and verifies the resulting tag each
time.  Fairly thorough.  Nice.

>  		)
>  	"
>  }
