Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973084;
	b=Yv2NZaHEC972xy29u/45Wva4i7zgnZvhpvexRO36uVIPBpdTiu3HliGL9P4HOs3pWsfE
	 k4NZ8vhUKBqEuSWok1NlVaV0sVFt5w1GbW6TxXIfbLXDWJ6CO/Xmnzn+DAOttXOLKeoC+
	 +hKzDc1ZFqW2UQ5N1oHMIXne+WbZJz7/B+4NG4b9twka/6Oxex8gWex+AdGeYCrAnF1Bu
	 XrZzVa70ddfqpl2/eh2rvJ0ljcT6I5wXcSrz1Lii4a3qKSdBR7wVJ5l/YKby955lo6jLX
	 JvoBDsBLWuEdmqlAs/RpbXB2Q9kdCWHDHHnXypA2fuwjETv6OrP1aH7OKXzMPxkZH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y8OVosjRXbJh0UFnKB4NKK6CgSQYFkhfHiJQody0urU=;
	b=fX7XIMVQvEhu4Ip1fliP0GlxclRyKrpMtq2ZEioQfz4I+kIZ0biFfqDNGStN3hdjZbSH
	 Fo06FJyTS9zGarSS0ZxR0/yYxCnaBPeJDPe0V0Sf0nPfwa9DEjmqOm5xV+MW16DYtHi4w
	 WPpHFTET9x7CIH0rajwGATZKDFay39e913KOB85Ce5835SDaT/wCoJNhHOlgcDPB2bF1Z
	 gQVOV+6wyZamjkOhN5LAKVhQM6MGJFqij3aH6x980YpMAryQgf38Gs7B9db/He7Aw3bok
	 tTyC4YEpy8TKHCZh9Z//UiylhmH62DORrRkt6H184GoJNJTP+Iarx/8hn3C5WSBQG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKRLMZj6;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64958606A336
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64958606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKRLMZj6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfe4f1128fso21769b3a.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 23:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973084; x=1797577884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y8OVosjRXbJh0UFnKB4NKK6CgSQYFkhfHiJQody0urU=;
        b=YKRLMZj6rV/tZKTEq7TPuHlVgzqaWmzxF2OZtgjY6sZMu5o2jExYIniDBEWjuPw4ae
         mLw24vNziUiawbx0CFwvPoOK+464zUmjx812IiiKqWxkRFVQ1De6WkQZiqc6RJiwWlEW
         4AQeXTRGeJyF9JTyq/uOjSSNhMPWB4V2m56P0uLvqAMIfUEAmsp7jLUKwsoS+YQ2lCF8
         ntBjxz8gP92jlLuTX/W+2GMExQ5b75+NCDfJbPD6FEPcHQ/kphZT8FlywvZinAXTx19X
         h+Ivyf7rawZEyhnpu+40Frb98RGy051rdBX9x58Q+dqjgcOqI5YRDYTR2g2bnVbmOgdW
         eT+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973084; x=1797577884;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y8OVosjRXbJh0UFnKB4NKK6CgSQYFkhfHiJQody0urU=;
        b=JbtcKX/OMDjopOmA12n/PKQ3At3AMgX/nZmsMticzUGDvqOtChj431PdEA+veyW5Xs
         4MwjYPfUCg+uL0H4oub1yVND/9JfmgKNSHTkXtD1XVPCNkSQInhlApXH0jPJNjkdxGM3
         PAPQqxTkf8/vBrkL+xwzcRmrL1DIPR4zKkZeQRm55dBnOt5M5cRnYgvhrKpbMWIot/50
         7HgwpY4XZrBUr3/2UcHnI08EXDCIYgh5bbCywefyfuurUcaG07GgHI5LLjL1yus5aSqI
         pLmOV+LksHeOYCLz9VBEvTCf7mRyHOA5Pe6lbJMCVtpKXcETRkyKrMw3jQCyxngx9BRd
         BfAA==
X-Forwarded-Encrypted: i=1; AL+hErGqu4Lp+Vujc5+mEHQPVpPKKXLRTpQumwabtwFfCxhbTNRsrDu6q4oTXeWwtX1+9Ha9cLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLlnHVS7d5TtfnQYBu0agS0uZbykUTfW602W9OJ2UA/deyutmV
	uUrXta6EAVTEkYkyE8nFfpX8y9CaYXLkrl/Q4jZTHSyxweDMvT3YQPHdgBZ9C5bedIE=
X-Gm-Gg: AZFdTZe+LtIiXbZxJJ2Jk2Rif4CNeylm6uFPaEZkvyIXVT+DquZ8AVxaHnj6fkGRw7a
	MKSGcCPhc3GnjhuV1cJhJku0diPi8f+IKGady0L1FwDazqu99Mjzp6tJiRQCUKbk612tIl+fXEN
	yxur9KCR2l1nyULok+ytcpKDs872SeK/JItSSd+GmeUOODiGCjUDTT1kbxfh0tCrGATupHEE6uE
	d7fmUE9H25cxvFZIio3mhGLgOt20FzPMy68S3Fql8iDIWKltWcY2vBlbHCspvJYvYVVguXMOnYu
	nV5tK0zrUEPPPABQNSrwNw4A6k0S8qaOuZAPvqPZHcXdW/F2HP9nCl8rC/7jpxvtKEQrPKt2lLX
	adPbOBdsuCkqrZgwe5qTcXZPoY6fbaol8uBO17W1Owl5kqKm7Qorhi38sk+A0Rpa67hX7eiqFug
	yNKPsFCWEuISgylC5UZZfWq2XzlMb+Ror0d6szQNd/dkLNCKmytaCwV7REBTzdJwmVgsHGf6WKa
	bJXGEyRjRZJyGgMQGKNlzTB1JxDFVzpsYLV+mekzMd26mAJTZ8EdxaL2PUEQBe8wZJH52bPE3rY
	Ux6ow0XIu4nNStTPBBVVuNBDxLf9bGs5o+bAYlGlK3c0LYPVhohTVgR29Ty3P1Qo4IIuCYMD7co
	VgVuM9xIpILaklDasvPMvOw==
X-Received: by 2002:a05:6a00:4b03:b0:8e0:75d3:12b5 with SMTP id d2e1a72fcca58-8e7c3fb03b4mr3384944b3a.1.1796973083447;
        Thu, 10 Dec 2026 23:11:23 -0800 (PST)
Received: from pamplemousse ([2604:3d08:9d7b:1d10::e3f])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2841de2sm1010156b3a.50.2026.12.10.23.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:11:22 -0800 (PST)
From: =?utf-8?Q?Andrei_=C8=98ova?= <andreisva2023@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: gitster@pobox.com,  git@vger.kernel.org
Subject: Re: [PATCH v2] builtin/clone: fix --revision when remote / local
 hash algos differ
In-Reply-To: <axfMjt95yQ6TIblO@pks.im>
References: <87mrr486sg.fsf@gmail.com> <87a4n3ufqw.fsf@gmail.com>
	<axfMjt95yQ6TIblO@pks.im>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Fri, 11 Dec 2026 00:11:21 -0700
Message-ID: <87mrqcguli.fsf@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Patrick! Sorry for the somewhat tardy reply, it is currently exam
season so I might be slow to answer as I prepare for my finals.

>> Under protocol v2, "git clone --revision" fails with "fatal: Remote
>> revision ... not found in upstream origin" when it is passed a valid
>> commit hash with an algorithm that does not match the default
>> algorithm (under protocol v1, this error message is: "fatal: couldn't
>> find remote ref ..."). However, the hash points to a valid commit object
>> on the remote.
>
> What do you mean with "default algorithm" in this case? Do you our
> legacy default of SHA1 or the default configured by the user via e.g.
> "init.defaultObjectFormat", or something else?
It is the user's configured default, yes. If the user has SHA256 as
their defaultObjectformat then --revision with a SHA1 hash will also
fail just like it does with SHA256 if the user's default is SHA1.

>> Delay the initialization of the refspec item until after we have
>> gathered the remote repository's hash algorithm, so that it parses
>> correctly under the expected algorithm. Consequently, leave the prefix
>> list empty when --revision is used to get all the advertised refs.
>
> Hmm, that's of course rather unfortunate as it can cause the remote side
> to enumerate a ton of references that are irrelevant to us. That's not
> really much of a deal when there's only a handful of refs, but it is
> expensive when there's millions of those.
Yea it is quite unfortunate. As I originally did in the v1 patch, we can
avoid this if we parse the refspec item twice (once in the beginning
before we know the algo, and once again after we know the algo), though
that is quite ugly as Junio pointed out, and means that there is a
period of time where there is a refspec that might not be what we
expect, and that we might mistake the commit hash for a refname and then
request some bogus ref prefixes.

>
>> diff --git a/builtin/clone.c b/builtin/clone.c
>> index 4b9929b980..07a4c2db98 100644
>> --- a/builtin/clone.c
>> +++ b/builtin/clone.c
>> @@ -485,7 +485,8 @@ static struct ref *find_remote_branch(const struct r=
ef *refs, const char *branch
>>=20=20
>>  static struct ref *wanted_peer_refs(struct clone_opts *opts,
>>  				    const struct ref *refs,
>> -				    struct refspec *refspec)
>> +				    struct refspec *refspec,
>> +				    int rev_refspec_idx)
>>  {
>>  	struct ref *local_refs =3D NULL;
>>  	struct ref **tail =3D &local_refs;
>> @@ -506,7 +507,7 @@ static struct ref *wanted_peer_refs(struct clone_opt=
s *opts,
>>  	}
>>=20=20
>>  	for (size_t i =3D 0; i < refspec->nr; i++)
>> -		get_fetch_map(refs, &refspec->items[i], &tail, 0);
>> +		get_fetch_map(refs, &refspec->items[i], &tail, i =3D=3D rev_refspec_i=
dx);
>>=20=20
>>  	free_one_ref(to_free);
>
> It's quite ugly that we're comparing the signed index with the unsigned
> loop counter. I'd also claim that an unsuspecting reader will have no
> clue what the new parameter is supposed to do.
rev_refspec_idx needs some sentinel value so that's why I made it
signed, though I think it is possible to check for option_rev and make
the index unsigned, or we can change size_t to a ssize_t.

>> @@ -1478,24 +1480,24 @@ int cmd_clone(int argc,
>>  	if (transport->smart_options && !deepen && !filter_options.choice)
>>  		transport->smart_options->check_self_contained_and_connected =3D 1;
>>=20=20
>> +	if ((option_tags || option_branch) && !option_rev)
>> +		/*
>> +		 * Add tags refspec when user asked for tags (implicitly) or
>> +		 * specified --branch, whose argument might be a tag.
>> +		 */
>> +		refspec_append(&remote->fetch, TAG_REFSPEC);
>
> That comment needs an update to mention why we skip this in the case
> of `!option_rev`.
right.

> Anyway, what I think I don't quite grasp is why this code here needed to
> be reordered. Wouldn't it have been fine to keep the order and just move
> the modification fo the refspec to a later point?
>>  		option_single_branch =3D 0;
>>  		opts.wants_head =3D 0;
>>  		opts.detach =3D 1;
>> -
>> -		refspec_append(&remote->fetch, option_rev);
>>  	}
>>=20=20
>> -	if (option_tags || option_branch)
>> -		/*
>> -		 * Add tags refspec when user asked for tags (implicitly) or
>> -		 * specified --branch, whose argument might be a tag.
>> -		 */
>> -		refspec_append(&remote->fetch, TAG_REFSPEC);
>> -
>> -	refspec_ref_prefixes(&remote->fetch,
>> -			     &transport_ls_refs_options.ref_prefixes);
>
> In other words, I thought that this here coud stay as-is, only that we
> add the `if (!option_rev)` to the call to `refspec_ref_prefixes()`.
Ah yea, I don't remember exactly but I believe I moved ti there to rule
out some causes for the bug but I don't believe it is necessary, I'll
move it back in v3.

>> @@ -1589,7 +1597,7 @@ int cmd_clone(int argc,
>>  	}
>>=20=20
>>  	if (refs)
>> -		mapped_refs =3D wanted_peer_refs(&opts, refs, &remote->fetch);
>> +		mapped_refs =3D wanted_peer_refs(&opts, refs, &remote->fetch, rev_ref=
spec_idx);
>>=20=20
>>  	if (mapped_refs) {
>>  		/*
>
> But that part here still puzzles me -- why do we have to now record the
> index of the revision refspec item explicitly?
So that the error message when someone tries to pass in a short commit
hash is consistent. If we don't set missing_ok to true then
wanted_peer_refs will error but the actual error should come from
clone.c so we need to not error in wanted_peer_refs when we pass the
refspec from the revision. This is a consequence of the fact that now
the short hash is no longer used to filter through the refs and so
instead we rely on wanted_peer_refs returning no mapped refs which we
can then test for.

--=20
Andrei =C8=98ova
