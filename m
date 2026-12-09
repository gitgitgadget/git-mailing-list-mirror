Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852773;
	b=WK0CasUoJh2jXaFOTOw0EEL8hiHxlTCexa7a7Tn4Fe5Soq0JTEzP1rD5V0u882pA4sRB
	 2I42MiUmbzLHPih16KfIuWTtmZ6Kuglw7uX8QTwZ++5nHf2m8lj8B/XT1DSVIN2saCzfT
	 oAfr1DSfZcaotzlFLmMVx+F1OZ8hx48+VlfJaiRKu3wPjgdn6G0eQmukwnMQEC6nb3ced
	 2vB1ZG30rePqkpAqK5HTBhyu6Qt9o27O+QeFyoBBDWNlM0lKrCo+ymgKHPfCKhH5s7GVA
	 SbffQt8XSUXivRYlbxUrEmtZf2c0SHsX8L0yuERps8RMNkhU8Je80E/rwmh6Y6wNNaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6h62A/eyku+6ltAXmQoys2qSSBggYmKUwjnzcs4G2XI=;
	b=fkJY/6a7qt+Wgx3lkjcZMzj/oRwmoIw3cUCmG7sATsJkZx44h3F4IQ3xTgDrhP+pR76D
	 Jtsc6xxchlsH0WIkmIji1D/JZM+P4snDtIRpHWwO4Mt8eobE27ohDb7WGXFAf9bmr2tP/
	 01Mr0uJb8Gj+nk24wxdcA+D2KLe8JM3IsP/rdaBIsdbXW0CSXInz+bIIpNZcL36dYMcPy
	 52wDY7cDnNFR6I6Ev9QItFspTBJMf+bTE6yzKHWIftdZL0Ddk81++f2jidrl1ARC+uPx8
	 8VLe7hgt+8mI+HRzOkkzsBlmlTJsBSJhwAp6gJ4+A7cZtPnBOVHAIpc7DuZQyWQTcGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQDQLpQi;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F69606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 21:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQDQLpQi
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8643e92736eso720872a34.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 13:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852772; x=1797457572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6h62A/eyku+6ltAXmQoys2qSSBggYmKUwjnzcs4G2XI=;
        b=wQDQLpQiM84Cdg/r0OpGBEFpdnqscdC+TkITW0sSdHfMcqWPVJYbCXy0sx4ZvWBUee
         fp1iwchAOMGirRtY1/+sKLneGo3L30JxPwxRRjAypsSyrAqy93vNzxJIblM5dh+OmtO/
         dOvIdr4r4XIyDTahNAelgP82w80XAJPG/88nwF9kGTmwz5yJuCI3fZuasqCNDknWPbbH
         aPUhJztv2OcFa/nqiHgJtq2W10NwT1Zall/V5v+PJTUuVxyvOe+JOPgtqe09mrdILXor
         F2D7j+86Opz41VD6DrMYwEOgEDNHcHg+dQJvwjWhaC2azAgGD53hTmhplscQFyrRFaO1
         52/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852772; x=1797457572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6h62A/eyku+6ltAXmQoys2qSSBggYmKUwjnzcs4G2XI=;
        b=p9mNowCOpKCJo+8o8EiqNLxyX3RPM9yVuCxfZHsPWUH1D0TtIz2n6NQijgiwbrx/rs
         HP9LHoHi2ZnH9H3OOjJds5ApIaXEP7bYJoTIC9egnrzbLUH71qDTS/tH5POcP0NeFFhc
         Mh16KwjS0D+B1FlGDncFXA39eeIRDk7cV+DDl0aFXbH0srChryqTW5m5gZlYnul2BfAC
         DhdW2Nkf5Qct9nKnFH00OiWQkB1BjXRhxb5wlvXDSRNZvU0dmuCisE9LkSzQziOQ7x5x
         vkkIMsGqU9rcQvxrZdeugEPZMz7z8uIfrtBNI7tfNq050mIvvPahke51Fj8fLQZAKmmf
         PnOQ==
X-Gm-Message-State: APuU4Z9zExMO5lWcPCNe+vnJwvePPl55Cyva3KZ+kKeSY49G9VJBle1f
	eYd+bv1ARE77PynJQbHHJaQf837Rq3qZAf/2nrcvyNkFjldttjWspakTAtM74g==
X-Gm-Gg: AZFdTZefetuHl0EIhJfOESIjhzUDt4aMG0jeVncLy5kXYEkqnP5r5oGBuzjCqAcy3xU
	1xYke3MrRcMv/x6R3kP5VnZSawhCdw2ONcEpELqvISfk7dJugtnWlgZTAw9j+YN/BGlfBBQ1fqD
	agLCqbFf/e90xEuRJ2c+pr4T4UrWYAXlnJv5GuHQHa6BKFO5rRzazyl1UulNJx5FKjX2bskuUk0
	EUUE0hsQIBjSH14DiU4evYvI9PlS2hjnaobbEEpJWqU2xVdbNvw61SF+5j614Zg3H5t6TYPvXcO
	pE8NfZWpT1dn9ygbJ7s0u1b/yaw4M2i4Mi4TvscLMYLzKZE2Rtqga+sznWiAWjz4l+g0mm0k1/l
	uucjZOyCnDt3J4sPLYsWde207HDMe6iVlKQcQ7aPEm1AZHqQ6GcqgH/+fT1jaVL52ahaJ5FMaLy
	RWVZ/T56fwRCT6ZLoS7MenmAoMqRhnK1gLypWWueIWFIEpnncA2DTGjctjHiQgZGotRq2CFPPpW
	NlIRGMyEJrPEgiVjgucvIiNd2VcJaVURcIx45ah+kHH4tNJc+7to/1Nj+RfhOn3inLJBzkbiXSX
	u5CExo7to9qniE/z90O/VpWWjC+mLzpa88r2aRZoLze1nT9NWs4G
X-Received: by 2002:a05:6830:44a0:b0:80c:6371:21fb with SMTP id 46e09a7af769-8643c343083mr3481442a34.16.1796852770272;
        Wed, 09 Dec 2026 13:46:10 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm3394409a34.22.2026.12.09.13.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:46:09 -0800 (PST)
Date: Wed, 9 Dec 2026 15:46:06 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/2] fetch-pack: respect fsck config when checking only
 objects
Message-ID: <axnJnhpv5N0e3Wba@denethor>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
 <20261209-pks-fetch-pack-honor-fsck-v1-1-9d88085ccf7a@pks.im>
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
In-Reply-To: <20261209-pks-fetch-pack-honor-fsck-v1-1-9d88085ccf7a@pks.im>

On 26/12/09 10:59AM, Patrick Steinhardt wrote:
> When fetching a packfile we know to also optionally check received
> objects for consistency depending on whether or not "fetch.fsckObjects"
> is set. But there are two different cases here for how we perform those
> checks:
> 
>   - When processing a "normal" fetch of a packfile we pass "--strict" to
>     git-index-pack(1). This has the effect that we check objects, but we
>     also check whether all objects are fully connected.
> 
>   - When processing a partial fetch or a fetch that includes packfile
>     URIs we pass "--fsck-objects" instead. In contrast to the first
>     case, this only checks objects for consistency without verifying
>     connectivity.
> 
> This restriction exists because we don't necessarily have all objects
> available to us in a partial clone or when processing packfile URIs, and
> hence we simply skip those checks altogether.
> 
> This distinction was introduced via 98a2ea46c2d (fetch-pack: do not
> check links for partial fetch, 2018-03-14). At that point we did not yet
> have the ability to turn off individual consistency checks, which was
> only introduced later with 1362df0d413 (fetch: implement fetch.fsck.*,
> 2018-07-27). But we only started to honor this config for the first code
> path, and consequently we ignore "fetch.fsck.*" for both partial fetches
> and fetches with packfile URIs.
> 
> It's unclear whether this restriction was already known at the time the
> logic was introduced. In any case though, "--fsck-objects" did not yet
> have the ability to configure checks as it did not accept any arguments
> back then. This was later implemented via 0f8edf7317c (index-pack:
> --fsck-objects to take an optional argument for fsck msgs, 2024-02-01)
> though, so it's easy to fix this now.

I find it somewhat funny that the "strict" option is the one that is
flexible, but the other is not. Anyways this sounds like a reasonable
and straight-forward change.

> Do so by forwarding the fsck configuration to "--fsck-objects".
> 
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  fetch-pack.c                    |  3 ++-
>  t/t5504-fetch-receive-strict.sh | 21 +++++++++++++++++++++
>  2 files changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/fetch-pack.c b/fetch-pack.c
> index 55d311c0c32..a91fafb85c7 100644
> --- a/fetch-pack.c
> +++ b/fetch-pack.c
> @@ -1058,7 +1058,8 @@ static int get_pack(struct fetch_pack_args *args,
>  			 * checks both broken objects and links, but we only
>  			 * want to check for broken objects.
>  			 */
> -			strvec_push(&cmd.args, "--fsck-objects");
> +			strvec_pushf(&cmd.args, "--fsck-objects%s",
> +				     fsck_msg_types.buf);

The fsck configuration is the same as what is used by the "--strict"
option. So we can just reuse it here. Looks good.

>  		else
>  			strvec_pushf(&cmd.args, "--strict%s",
>  				     fsck_msg_types.buf);
> diff --git a/t/t5504-fetch-receive-strict.sh b/t/t5504-fetch-receive-strict.sh
> index 75b2b87999a..ec236e43c71 100755
> --- a/t/t5504-fetch-receive-strict.sh
> +++ b/t/t5504-fetch-receive-strict.sh
> @@ -337,6 +337,27 @@ test_expect_success 'fetch with fetch.fsck.missingEmail=warn' '
>  	test_grep ! "missingEmail" act
>  '
>  
> +test_expect_success 'partial clone with fetch.fsck.missingEmail' '
> +	test_when_finished "rm -rf dst" &&
> +	git push . $commit:refs/heads/bogus &&
> +	test_config uploadpack.allowFilter true &&
> +
> +	rm -rf dst &&
> +	test_must_fail git -c fetch.fsckObjects=true \
> +		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
> +	test_grep "missingEmail" err &&

By default, we expect the missing email to be reported during the clone
and cause it to fail.

> +	rm -rf dst &&
> +	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=warn \
> +		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
> +	test_grep "missingEmail" err &&

Here we set the fsck config to only warn about the missing email and
assert accordingly.

> +	rm -rf dst &&
> +	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=ignore \
> +		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
> +	test_grep ! "missingEmail" err
> +'

...and here we set it to ignore the issue entirely.

This patch looks good to me.

-Justin
