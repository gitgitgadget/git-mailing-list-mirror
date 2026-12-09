Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852674;
	b=LdR1oqa/Vd2FyB+V7yTNnuEl0ZolDr0XcbtspPHPOMuPxcco06tZuavKWoPl4IPjNR/P
	 S/vQAEuTddx7nivupeWSl1HwoszYwc6PxZEeT8wctjGaVz5tEvJq7lbZKs13v6cp8r4K5
	 AgpbEFX+Ech1IxDBYWSUWKOT0WsRIjiWeEMhSxCeg0y6815cdk41fMyww2/BvJI3wcBtb
	 0+jl4AXu/OskBm9TCehlzf3yMJqhugn1PDmiW+rUiG0Z8oPIipJ6ZQpxfoBOtPk5lInlO
	 byL2d4ojMo31kxBPdIztCerMkPlv5H20LbWyyxD0kpDLQ1ua4xWW6CTmdGpr+ibmgUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I/Y8tPQNRZRF+kz54YWdiEpIxkunL1B+TMl2xk3f7pI=;
	b=OEXA22Co5llCX45Sk1R735ZwZHK/gkCOWv/513SP9R2+VuhtU1Pf13H9hE7lvOOt31bz
	 xpBxKQOcAsQijewh1duF62trHhJgDh1FAfKoe9zz3diVdG3U7fclxeimQMEk7XrepAOYv
	 rtEuRUlZY472EJRdeDmQuR77yzIW/8oidThBPV5Oc8G/cDJ1toFy6xqiqlwPts7N9r9v4
	 ypH+igBKNqVuQMKivvXTZBInlTCzclsbCdVfs7uWuyiDKXxAJ4seXagMsz91XQ76dKWt9
	 O6DceH3aOkAXseeN/GTpD3JZY26GcoNDYaSOzc/zhdeLymjyhWp5d+RoX8dmgz4zZSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4LyLK4X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E22606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 21:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4LyLK4X
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92123f02faeso12831176d6.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 13:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796852673; cv=none;
        d=google.com; s=arc-20260327;
        b=KGYFvL4/8qvkln8l2ldehRZPru5VTBmBJaLAasFS8w+T1JCiARj/QIfm42knzKSv7h
         S5N8tG9KdjcjFhSnpVVflqUUXtPX2C83K8k2eZwBpdYK/1UL3oYZd4ozeAr46XNRaG9N
         pJvpsZlya3hULL/jhoQKQx59doTrkTzr7G/3R57pndWzQ0nH4gMDkEABTbIWzFqhOrSX
         9SdNQ6WXBOVjwciPU3Rfsl4Z9YlQtmqblpX/7JheT7j83CiZejVEeggSRL3xAOnwfCWP
         qmh4Ng2sgJ8FgoZmHWYSlR/aRXhPn0U8r6+pdRuXGj+1CnCQWTwNoM/xMxcfE62epdoJ
         nQeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I/Y8tPQNRZRF+kz54YWdiEpIxkunL1B+TMl2xk3f7pI=;
        fh=u9yfyCdmCDJbmAG+N4r35wjk+9ndIpmjJZUWoyS41jM=;
        b=NI5HTk1BQsmzgRM7VV+1EQq50PAMQXimIzee166MVRpC4T8hzxH0t1JpbQ3R1KG1IS
         hZ+48FjX6tgJIWD6/YKgSktN8ahdZK1+p5Fya2iJjOjml0RELQw1EH/zZ4Xki4SiVb6k
         rvgtkXhY5fw8/hxXy4mY5mJPTP7ClWOZeWYILfMHKvZB/f52v2QaKNA1xT02An9DX8T/
         We9Fx1aq3WaPF0SsgSZQ+tVv0tS0uPJw4HXvwk+6Ahf/zLkk+vZlbr+d9T/gtZ66jzmF
         7ysXOT/8jVaORm38Q/TFudxVpdcC/QbJ7ba/XiPleFOiqf5KC/Xbu1wPVk5o3hDhzO00
         fTSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852673; x=1797457473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I/Y8tPQNRZRF+kz54YWdiEpIxkunL1B+TMl2xk3f7pI=;
        b=t4LyLK4X3kYrgrN/PIwovQ37N2KvVWKTuQJpu2HtjmF8DNK/s6WPgQrGm29ug8frpj
         vh7tn5483De12SrutGkfj9EVa+JlUtOLv6TyuTrPM2MrAd5W82EkgxnPeDuMBkL5ai/4
         e8XYM6vDvkrwOjEd50j2NBPW/f+mx+BRrgZsIX1rydUIWjBtA5LGRcvOrFTbcpWpl1mc
         /xs1g1vCTtfeexy7RQk43yha4rU291UD50SgMuemIKx7UtVc2ZJ/ec1q1ud4XOThwmy7
         ZunmqX45n5pO3HDOYo4jE0Uc4oyMCqkZECEf80+DxJpehWJZ6GUxP0l45ldAoqazG0kV
         o+ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852673; x=1797457473;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/Y8tPQNRZRF+kz54YWdiEpIxkunL1B+TMl2xk3f7pI=;
        b=HRc2Zpq8oVufVlQTxIUZgaE6KX7vIVuUMP+B2JppbWGQQFkH+FyZbl4iqDifbUhtnL
         jMbXiOD4Q3MueZGmIe0q+nWsvx3b0YohOxWj1uNiZT4PxspkTq9ctf6llBidcW8NPcIM
         42iOFLs1aPnxslNP0mePxhq132lwdu7YUQfqI7AYhc3ACBXAptHnPDwjbdTJjWpyAd+p
         iN+Xp/ICwuINKdpauKYixe6Z8sc1qIAmiiLWnhUjJMnkKdjL5H5vnevVz9fi9vR5Awb3
         kEIxOiqIzXz95sNvg3C0F9zwmwzBm+D/SeVz3jzMOdfyFpDTDYz/cYly6jgJXxICeZop
         XIsQ==
X-Forwarded-Encrypted: i=1; AL+hErHw+99ARY2PLos5jQzKQNw39MOD1Pc7ihWRPPwD5AV9I1IbfFwpEX1MdFCrMZa+S2xioqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzGy//kf/48MnQ4ZKn0ZsWkllKcb2zCmP3nMY7ft95Ddc+vSx6
	dlw8C7Jl15gDdvn+a2AzdWJMe1251dIl4ji9N4QvfqXXrpUTaP/hnCsXQAvVx2QvcGErWHeJ04W
	V7Cv29zlLPnhGEsWAe0006kFMW4RrTnah/+UcjwE=
X-Gm-Gg: AZFdTZcLOH59bhac3rZ2CH5GLndscEMjiEIImEmrRSWC3xyyGQV9+N3UhfcFMgspaMh
	C9y98moLhRyAVvh6YDCDIdAMbDNe1dse8v0olZ8MRlcILoNZRaR3BUvjhzKxZqei91DImXacCyQ
	wPCzFrjBOBXuUMUXS5JBTKzuq8qkeBUBi1/AZ86itt6dygVmUtIfND6jNnjSqeql6PtW9/mxU9s
	eoH+ztDyvkvOIjOfrOQl3ykHKkIgU1m+wQARturUZq/q/MeVypIn9vBs8OeIWRAW0H66Imvep0o
	BM2X5WUv0OiR7f158tlGAhN+uManXpAbxmcaKQFFlukaegEXo2013Q+kHkjTOTP4dljJtnVmZqW
	uaIWII/2Rwy9+yXqojLHA/s47QUWyuK79C9vG4c17dI9BWU9w2I9VHk35UnOXqeLqrhKP4c0wyK
	0trIhOg4tdLZPabAq8R5T/+uI3Pg==
X-Received: by 2002:ad4:5747:0:b0:91e:a840:6931 with SMTP id
 6a1803df08f44-923c372e40cmr65228006d6.58.1796852672898; Wed, 09 Dec 2026
 13:44:32 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
 <005c3d4428442e930935341e246d971f0f7883a3.1795989773.git.gitgitgadget@gmail.com>
 <xmqqjyllaj29.fsf@gitster.g>
In-Reply-To: <xmqqjyllaj29.fsf@gitster.g>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Thu, 10 Dec 2026 06:44:20 +0900
X-Gm-Features: Aa3M54p4NQeEdk3RYj50P3ILLc5g8dy9ZocS8a1Kxm97F88QiDP0bDfeBos8Pes
Message-ID: <CAF5D8-t9JQ7Ym45BVjGFQsXkATAog=25S36dEoobc9FVZQ=zNQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] submodule deinit: handle regexp metacharacters in names
To: Junio C Hamano <gitster@pobox.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:03=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
> > diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
> > ...
> > @@ -1649,11 +1651,29 @@ static void deinit_submodule(const char *path, =
const char *prefix,
> >                     displaypath);
> >
> >       cp_config.git_cmd =3D 1;
> > -     strvec_pushl(&cp_config.args, "config", "--get-regexp", NULL);
> > -     strvec_pushf(&cp_config.args, "submodule.%s\\.", sub->name);
> > +     strvec_pushl(&cp_config.args, "config", "get", "--all", "--show-n=
ames",
> > +                  "--name-only", "-z", "--regexp", "submodule\\.", NUL=
L);
>
> Unanchored "submodule\\." also matches keys that merely contain that
> substring later in the name (for instance "xsubmodule.bar"), which
> parse_config_key() then skips.  Anchoring it as "^submodule\\."
> would avoid collecting unrelated keys.

I've confirmed the problem. I'll fix it as "^submodule\\.".

> For a two-part variable without a subsection (such as
> "submodule.fetchJobs"), parse_config_key() returns 0 with subsection
> set to NULL and subsection_len set to 0.  The above is not wrong
> per se, but it probably is more common to check that a subsection
> exists immediately after parse_config_key() returns success, i.e.,
>
>         if (!parse_config_key((*ptr)->buf, "submodule",
>                               &subsection, &subsection_len, &key) &&
>                 subsection &&
>                 subsection_len =3D=3D strlen(sub->name) &&
>                 ...

Checking the subsection before checking `subsection_len`
is natural and easy to understand. I will proceed that way.

> > diff --git a/t/t7400-submodule-basic.sh b/t/t7400-submodule-basic.sh
> > index 345c257829..2b3aff4cb1 100755
> > --- a/t/t7400-submodule-basic.sh
> > +++ b/t/t7400-submodule-basic.sh
> > @@ -1283,6 +1283,22 @@ test_expect_success 'submodule deinit absorbs .g=
it directory if .git is a direct
> >       test -z "$(git config --get-regexp "submodule\.example\.")"
> >  '
> >
> > +test_expect_success 'deinit with regexp metacharacters in submodule na=
me' '
> > +     test_when_finished "rm -rf submodule-name-with-metachar" &&
> > +     git init submodule-name-with-metachar &&
> > +     (
> > +             cd submodule-name-with-metachar &&
> > +             git submodule add --name "(" "$submodurl" paren &&
> > +             git submodule add --name "[" "$submodurl" bra &&
> > +             git submodule add --name "^" "$submodurl" hat &&
> > +             git submodule add --name "$" "$submodurl" dollar &&
> > +             git commit -m "add submodules" &&
> > +             git submodule deinit --all &&
> > +             (git config --get-regexp "submodule\." || true) >config &=
&
>
> Isn't the exit status of 'git config' a bit more tightly and
> usefully defined?  I am wondering if
>
>                 test_expect_code 1 git config --get-regexp ...
>
> would be more precise.  We want to make sure it dies a specific kind
> of death, not that just any non-zero exit is welcome, right?

It is better to check the expected exit code. I'll handle it that way.
I will also update the regular expression here to "^submodule\."
so that it checks relevant items.

Thanks,
--=20
Yoichi NAKAYAMA
