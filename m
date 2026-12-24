Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085691;
	b=DKJgR88/Z2PWacHiBxwngwIIgUK24s14T/F1nntcUub0Rcv+E8cEZIlwWNvR6womM3Zz
	 cFqzcmFsy+JqFybtdf8Fm2DAuFUkWX5ga0H/PPOEL6K806WBC5Tb2mnGctt/+lXjIEqtz
	 oWacFDolgJnqW9WncpTuFAinHsvt4P8Z+kgq3Pbh5zCL6G4DzblbzGXeDDvSbu893jwhq
	 HTQVgGh8QB7M5WOCSSeHOhEpWKhbxI54yplMtUQRn9i/ZURxmRtV3URRrSZ7+iTeqn4uM
	 GMTFLaXRDyVk1P6vQv6omqmW59DSTQf6nShq72Ur7/NU+2apY4JA9L1mVWbJUcLA0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085691;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Date:Message-Id:
	 Subject:Cc:To:From:Content-Transfer-Encoding:Mime-Version:X-Mailer:
	 References:In-Reply-To;
	bh=iCTpeOmEA2FJ7dYghOrjpX3elEP5QLUqBeAb2b66uac=;
	b=QHfUuAa++VMuqs+eUV0iwyspwM+itOunLTYUMHFe/A1hO4rq/hF1RLYkSb6pAbUiPvx6
	 MBl8nuI15DyzzI+kVi1ECSjxoMzCjXIjlg9AlSlR/XzgsTYU2QMded4VYBN2HMfp0RGg3
	 0u21WRTjJVEH5HzHoiuuuSlP+83ggr1V3IgX9hQtKhA8gxvLzRpt8nUe6oLzP4Ky9yz1M
	 2k4lRrLZQ8pqEPavKQdOjCRPP6v2BAXI+ytttKjx8rpt52wSj9Mqp6CYNwZ1Izxoz0tVz
	 ZHuLQOQ/GQGfMLLbwBAsnEaApKSWVeuGI8KleSc8g/y6ENsFsIvKjjey+1+IDyIp+ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=UrYA+6Rv;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13086606A31F
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 04:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13086606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=UrYA+6Rv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1798085689; bh=Ol5LtXZQ/8Jo+Trr1AXAO07dHPRglBgB/GgLuTzcr0g=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=UrYA+6RvxhropHRRE8vvatpocNlJ+TaR6fQkec5F1P9NWU7lFvX2au00x2d5ASkKs
	 cWuBCvwgx178ZxyqBwAHJj1tet93vfnnpkepfHq5fPMW+SyZGX6oc04Gc1I82f/fBu
	 1CBoBHJJQyUX+2SPb53e76UAYfpft0DwxKTNJIrg=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id BC7E46464E;
	Thu, 24 Dec 2026 04:14:49 +0000 (UTC)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 23:14:31 -0500
Message-Id: <DNSO6A40NSWM.2R5GZ9GPISISZ@lfurio.us>
Subject: Re: [PATCH v3 1/3] fetch: refactor get_follow_remote_head() setup
 code
Cc: <git@vger.kernel.org>, "Colin Hinton" <colinlewishinton@gmail.com>
To: "Junio C Hamano" <gitster@pobox.com>
From: "Matt Hunter" <m@lfurio.us>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261018235508.848-1-colinlewishinton@gmail.com>
 <20261208022943.3357950-1-m@lfurio.us>
 <20261208022943.3357950-2-m@lfurio.us> <xmqqh5g4ojh8.fsf@gitster.g>
In-Reply-To: <xmqqh5g4ojh8.fsf@gitster.g>

On Tue Dec 22, 2026 at 8:48 PM EST, Junio C Hamano wrote:
> Matt Hunter <m@lfurio.us> writes:
>
>> In the next patch, we will extend followRemoteHEAD lazy evaluation to
>> cover values configured by individual remotes.  We already have function
>> get_follow_remote_head() which performs the parsing for this setting,
>> but will need to setup a specific invocation to it, based on the
>
> "to set up".
>
>> +static enum follow_remote_head_settings get_follow_remote_head(
>> +		const struct transport *transport, const struct fetch_config *config)
>>  {
>> +	int ret =3D BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
>
> Shouldn't this be declared as enum follow_remote_head_settings to match
> the return type?

Yes, I'll incorporate both of these notes.

But see my response to patch 2/3, we may not need 'ret' at all.
