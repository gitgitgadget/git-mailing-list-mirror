Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848070;
	b=viyq3PYrggEZgNINZ+7sHw1St7FNcDXpPsy12SxTVXMpq3RALih0lBhHgsc0nn/5CRnN
	 SNvHMijY67jFKotOZdC/BfA3+qgHcTH2MCgjHzCGm20w7EMwvtdGsz/8Znhxdja/XGG05
	 Uqp8wEl8pT9Jn8sLoWJOTPF9eCotM5bp2ycmsQN6CuU+SC49TpkG/qrY/VCZEXePgblTn
	 /bN+4C33A7Yzu4gctxEXmOEBruaN0m5tQU1u8z2QpOKyenzEUqbX8y0+peTK9YWa6yVX7
	 Y1z8CPFSl52IiqNzLrg3d51ITWY+85AMhGYtGbJOy0izEkj0GiGFA/zOvgOpZoTY9Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fFmnush0N+LvpqVZe0mE3xo+NOjRKSUNAtZdWiNmMfE=;
	b=ZkajBfMpvuzoU8lfwxlFYLpacIrS81EghWnDAHy/TQgcDozeeqf/yV5blonDqxBWn6x9
	 iB8LiL+rK0Mpvy4uJq4J87xaRHe3cuT/zWS9eVUv4ZzMXhRYqtaMDMezqBM80aVOgeA/e
	 8ZlCSL0CX8NYZ/H2wTaiKfk7MvTttq9+KoDSfGhW6021nsdKTg7eS8gEgWUx0d0hsJjNq
	 Eu2rnz44rX08AVG37BKpXzZZlScLbVrSxFpu74ijDzm7D/HYZi51PWwGAhb4fcWq/RilY
	 9mYsvph5YlZXSWv/LIuztq9pflBjTt9XKMRp2+Ab3BIo4/Z85Ts9FtWzrRxkeH0qZ8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xltrV8Mu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C8E606A33E
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C8E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xltrV8Mu
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1783719a12.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:27:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848069; cv=none;
        d=google.com; s=arc-20260327;
        b=g2PC1fkQcUjHibZQeyQpkbWK8Vf+1aRMFwvSqIX0ug7OfkB1drYZFdVSweE7DWk8rk
         0wDrn+lSnxKdySggY4zsllruu6KeaBz7aNmO4I0d2Q7ehQVs4H6IVN+LAwOvNBCGEMsw
         Jf2vNTyDDdVDsRkoedYdxA4+kAQ/WpPRC5/X1JaSq0PdI6Q2kgUk/rAJO5ItEVqdAJiB
         +HLXlXXsesY208YIUclzj35WuJ6efhIFlEwHbH8NZgnZGb+dArF3CyUWnIQr3mHi5Qc3
         UKnXnci/RZsjOf8jLuy383/8zzVLrxy1PJrr0Dn4BmXKfwXHSphe1qDCe3KawAUBLYjP
         6nfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fFmnush0N+LvpqVZe0mE3xo+NOjRKSUNAtZdWiNmMfE=;
        fh=6WZBz/NCCTbpEBQTfe6S8ECSLq2H5cWLpKCtxpeotQk=;
        b=soRzQidVrNV/Ftmnvxc9BgmcoyngM/N10kyas6oJBZJI5jYz5Ka/kN7OBa9nYqK1ie
         vuoRdYOrQGaLTtB2Hlfqhj6d/CLv8n/YBdhpAKsQo8T72Q2aXZ9iz+AMasyCDJMqpMzJ
         YB2zXetS7PCmW6PmKtmN5fH/G7GBPhXxbPTCjLz93xy4OsKnlf7RSauqWwzOtRN/hGMX
         58vlai0eEJXxmSRMdWXYKKyYSw+gL3aYPPBKkU9a6WDf6SKsTjp8O6VJxugFJ6W15IGi
         m09NgLd15jyk5STuExP6YLAFsmrFdcY+T8CD1WMzf2xEzYf7qm5+l9MCatGUI71obWD8
         NbJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848069; x=1797452869; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFmnush0N+LvpqVZe0mE3xo+NOjRKSUNAtZdWiNmMfE=;
        b=xltrV8Muvaw8TGVSS8f+1ibV9iXDVrbE+J4K38jDTQWwYd8jFCgjDqSpcdJlvSBns6
         GM6w+y1FYbugRbn+pLSpnbNiMIxosWU/LAgerEhWkTKMYCPjYg6KreQuQh0IsSrdVEII
         NN3RSBGWFI+nMcmi148O9fvsTLHx/o6rQQec+J7pasG2CHcHccH631FgmiHe5H6qIhtt
         vJrRXzLX3fpMBgRFsknO1zFfiv5Qb3K36w2niHgDA6W0RIbD6xdUN8LfRSG8nS/csRN7
         xjY79TGto1YjgSGcU84C1cvuetGd9y8iuc2xNaQuRRGh9VVUzgDxbqPVtundMG16ZO5y
         yI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848069; x=1797452869;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fFmnush0N+LvpqVZe0mE3xo+NOjRKSUNAtZdWiNmMfE=;
        b=wtXfoua7Asr3u8oxMZOYgEKtXza2xTFOrGj2SMt0Fwm4gAYuAM/HdFJVpWbdcpT40c
         y400SkXeDNK9oPWdvKZtTAnge3Km7Ty8qC003OCFRZmCPyNkjSRgqo4Be8NEww+hmDYb
         447QX6kyeYkq+zBcEet3Q7xlhcL9feScCh1eTI8Ay1fLJU7OvwoPnAXnqQjzYllUYQas
         CojFC8nM3+eL3kUBJ2oaD74GDlD5PeQcfNXKXnTpdN3Bbflw9yBrlQvL82r9RARXZBV4
         9JLlmlXp/cCRkmqFvYv3tpSC67O4jkTIo30/BrkbYsCdzevcVWNRTKKi+tgCoYo5VSTJ
         50iA==
X-Forwarded-Encrypted: i=1; AL+hErFekFKY+eovgiqRof/xzlf3bOXgfBhNDPmxJo5CsMF3MqHoHOBU8J4pNsL5D+MtPuTrhLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8/leeDuXVPBam+bVMiYa5Rm+J9IdsSq2j1LsVGWRRl7e0s3+u
	Ikpuda0f+ShwrmPpWfpYcMS862k1WvyGkKxP1CPOl+EE2na2k3Hidi+ZoqQVTF9VeURR2c0xj0o
	6V5PA1a+0vSWTgra/LRt4Gx9RtW629Do=
X-Gm-Gg: AZFdTZcF65hSHu3CZEfSC0skPTwOzf2Yddoe5qvWL8MnXOSIB8eEu7L/wzQDhcYMi/E
	KuH8zuDTwn4qL5xO68GVl3aFpaoLmLLzytyU9Bd+PDCB20mMXet9D4aEclX884ZPk6saI4vogY/
	l7wHuw+HRrvWCr3FDPBj6f4dhsGjVHE38dsae+O+NYxMOdcO7fdBa96Ums8Z7qH9bfbBrqQW0JG
	smZ/T+ntX+ibax1oV8FhegUAHzhtFsHmV2xLz/66geOkZG0TvQhjXiuR/uEBm/1HrPuZypukIKh
	zoy+heNaw707Obs5J9oXVVvo002W8TumyVndimgt1ze7xArw/hKfZhkIrUocE3Ea8Ai0sJxBq0i
	FhPQAJiQ+dJ9GjpL2CLKRsYLHVJa6X/SQAPJ9
X-Received: by 2002:a05:6402:5018:b0:6bb:6c8:c4c6 with SMTP id
 4fb4d7f45d1cf-6be66619c53mr2567681a12.45.1796848068927; Wed, 09 Dec 2026
 12:27:48 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
 <pull.2412.v15.git.git.1795348644.gitgitgadget@gmail.com> <f848c9b0a889f32f2bbe54fca4b45d2cad5d7ccd.1795348644.git.gitgitgadget@gmail.com>
 <xmqqcxruw9st.fsf@gitster.g>
In-Reply-To: <xmqqcxruw9st.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 9 Dec 2026 21:27:12 +0100
X-Gm-Features: Aa3M54rrIZ_Uy7etigUQftdNhJxeX4zhJU0S7GN6kMoI459PjvQib_9-ADysSmQ
Message-ID: <CAHwyqnUOr1Ji-MsVk6qNp0DOX8xNdbNVvkYZPV__yLjJ-szFSg@mail.gmail.com>
Subject: Re: [PATCH v15 2/7] fetch: let --refmap apply to configured refspecs
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood123@gmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Matt Hunter <m@lfurio.us>, Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Content-Type: text/plain; charset="UTF-8"

> > @@ -585,8 +593,6 @@ static struct ref *get_ref_map(struct remote *remote,
> >                       for (i = 0; i < remote->fetch.nr; i++)
> >                               get_fetch_map(ref_map, &remote->fetch.items[i],
> >                                             &oref_tail, 1);
> > -     } else if (refmap.nr) {
> > -             die("--refmap option is only meaningful with command-line refspec(s)");
> >       } else {
> >               /* Use the defaults */
> >               struct branch *branch = branch_get(NULL);
>
> With no configured remote.<name>.fetch,
>
>   $ git fetch --refmap=... <URL>
>
> would no longer error out due to this removal.  Instead, it would fetch
> HEAD into FETCH_HEAD while silently ignoring the given refmap.
>
> I am not sure if we still want to reject --refmap when neither rs->nr
> nor remote->fetch.nr (nor fetchUpstreams later) gives it anything to
> map, or if allowing it is harmless.

v16 and v17 reject it. The fetch dies with "--refmap option is only
meaningful with refspec(s) to fetch" when there is nothing for the
refmap to map, and a test covers the <URL> case. We can change that if
you would rather allow it.

> > @@ -621,6 +627,11 @@ static struct ref *get_ref_map(struct remote *remote,
> >                       ref_map->fetch_head_status = FETCH_HEAD_MERGE;
> >                       tail = &ref_map->next;
> >               }
> > +
> > +             if (refmap.nr) {
> > +                     drop_destinations(ref_map);
> > +                     map_refs_without_dst(ref_map, &refmap, &oref_tail);
> > +             }
> >       }
>
> This is a bit hard to read without context, but doesn't this break
> automatic tag following?  Earlier in the loop over remote->fetch,
> *autotags is set to 1 whenever remote->fetch.items[i].dst is non-empty.
>
> If a user passes --refmap="" from the command line to decline storage of
> remote-tracking branches, drop_destinations() clears all '.peer_ref'
> pointers here, yet *autotags has already been computed and stays 1, so
> tag auto-following still runs.
>
> Conversely, if '.fetch' has destinationless "just store in FETCH_HEAD"
> entries and --refmap supplies destinations, *autotags stays 0.

Yes, both were wrong. With --refmap, the destinations in
remote.<name>.fetch no longer decide it. In v17 tags are followed when
the refmap ends up storing a ref, so --refmap="" follows none, and
destinationless entries in remote.<name>.fetch follow tags once the
refmap gives them a destination. Tests cover both directions.

> In addition, in do_fetch(), when rs->nr is 0, prune_refs() is given
> &transport->remote->fetch and not &refmap.  So
>
>   $ git fetch --prune --refmap="refs/heads/*:refs/remotes/none/*" origin
>
> would still prune based on remote.origin.fetch, which would most likely
> be set to store in refs/remotes/origin/, and the refs/remotes/none/
> hierarchy would not be pruned.  I am not sure if this is actually a good
> thing.

Since v16, --prune with --refmap and no refspecs on the command line
leaves the configured destinations alone, and it does not prune
refs/remotes/none/ either. That matches what --prune does today when
refspecs are on the command line, where the refmap destinations are
never pruned. We can change that if you would rather have it prune
under the refmap destinations.


Harald
