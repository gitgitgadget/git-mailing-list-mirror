Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018905;
	b=lxyXZmP0JHKBivtGS1GDCNv1+uMuIPJJQFyx+hbxzovpobUV8BgohVgxyGsOuMin2xyp
	 31jqp1gjYAfugNb9D2E02SyVo30tTRnCoiqM0CEj2BPvJDj7NKRIy4aS+AHHxesYccjs+
	 Z1t76hb/oKZ1BHYSvVPIsISOT7cDUq0JBBWMyzi+fBzKVNKo1PrEcyB5c2jDwwf+/v3WC
	 suBkauRi9NEbW3s6PmPzGWnKSkdhka3qHQRn/L1/dHAyIsm6159XIeL+NybWlMffCUu5T
	 lZI+VsUlDWg7mdDQMXjRmNr8OL1FAsRDnraGpO9ReF1oQwaDy7UIA8G6QwA7eaS6Rrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=O+YojO46H5HOhnSKHdpsbCI9po2SRGcnxbW1qhmgoIc=;
	b=e5tPZzh8nxkfZxKJMZhEhth8UDMK6kJTEm8BPSkhZky/jhof65wzGa3aSMVFAIeL0iWz
	 XsWuYfnO52BYAxCgTR9MSxKiZbeCA8xfDu8LRNqo00TuGpF2IlOzn8sOdGvHvZRjA/Rxw
	 ZB0uLuuq1GV0vKtlDnppLp+BBRn0mPvl3Qe6Cl2lsMI6JdCzXkl6qu1ELoHsgBcknnH69
	 BSnumR8fzS3LsH8mhvYvIfCjv7bH6FcGb6/zbqZZvX3s9EUrN3VHgTGtb3a88LRf4Bwql
	 tA8QBCgayojxktYm9L5g+Pbnv9kjwQRGSfo94RSSoFyoiBOvpEgzEC6x54eh8dpud/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=spotify.com;
	spf=pass smtp.mailfrom=spotify.com;
	dkim=pass header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=CWFPJoD4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CB5606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=spotify.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=spotify.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=CWFPJoD4
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681fe3918beso1485788d50.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018904; cv=none;
        d=google.com; s=arc-20260327;
        b=ClcF8Z88AnzNRP7sPzszAxV7qeKUtU8x1r9/IR3pNpwXFSnKy/Csv1nNY1P+LOYJg4
         eLnOAqTsxrbNURshvrSJ0YGCNViYULBEmfsMcBHBz3BpeDRZVZ9u++9BunN1VmGecMgB
         JRBhuHCz+XLmFMcRH3EtQoAW81YVLxiG8Rhx10bHtOM7clL47p+JZHz3vsxo8b9tC5YW
         43zeOB1mpErVeHbvkBV2ZGW1uG+dP4NhHK4GbtfvWcQihTBcf3WWWOIJ6jTbh1/bS5bA
         Hw1OZPCxXgn+U+C2U5+k5vLWH1lhatutu/J/h4Nu73AkPbopAzw7buWuAZuZioU4Rah8
         Mi/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O+YojO46H5HOhnSKHdpsbCI9po2SRGcnxbW1qhmgoIc=;
        fh=BrstIafJdyycL0p9oQuSYDuGbQoBt6tLAH3iBuMbwW0=;
        b=rlzYIdmWp3xMpJWZK7BhfdCKz/f4LPM142b0T+PcHd3QZruB2blIA5eIYIbm3R+VEt
         t0FdbJWGCFrVdjJvV4ZX7rOhfFvkLu+G9hTutgLtZqjoWv3n8vn6SH90O8kWpHcW8ayC
         Qr+U6KIo0lEcs0e/giTEclugPVly6/jBWGpmoefp1hg++Z2fo4Y4alUIUo0UlhYYKdGe
         sTTpiJkz8fRrD+kgw1x4VYIKprLVFCYyhuxheqsDQPKz8nhTZQ7Fa3y7VVhmADVbhm6h
         +HXw+ypOD+r4Ke5/oDslzP7Z4xa5qJWi8ZYdN+pLv7UaIZmkM5SK+MVvDYiD6B7ML2+v
         AzRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=spotify.com; s=google; t=1798018904; x=1798623704; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+YojO46H5HOhnSKHdpsbCI9po2SRGcnxbW1qhmgoIc=;
        b=CWFPJoD4HDt48COjr6mKSbVyajP74Ebw7qx8ltn2mof43CRyNqq7EsJO/EIrYExCTm
         XEL6XL6vcofz1sE7byLarH2H5LqmiMhcRu4o0JfFRouUzKTmU+hEk23baobvaQ+kSfCN
         IHpHkQtcGrGsfaDMWPnHbQ2kQ2BGCAuclJu8I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018904; x=1798623704;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+YojO46H5HOhnSKHdpsbCI9po2SRGcnxbW1qhmgoIc=;
        b=HLRQjOp0GX9CT4qk0/aZhVdDNybqHDChoSV0XLdMoppxCpcIsq2Yzbv54sWibZw0b/
         uQObFNji7PVXYt5T01+f1tL0jvlOiuGFi/ZMW00wVOz8cqx3ieVYcUEQBEenXAp2G1ZO
         zlFDPvTFRWRL9sx2KCcp/wBK+iLjH/0KP9quJTH/0MO9P7lznU/Te1Uqxr6R7fsKuCo3
         325b3VtJqU5Bl+3KHAXz/n9d9bIY6taJ/guemUZ4NNFYEl9yFSfr56QsQ+gJOqti9ldd
         5z/Pgwcze0U8hLdjpHvBD8+E22J3Q9c2VWr+BMXcYBnLmcaGmsVHOMf/1FTrkdSvAp1T
         cFPQ==
X-Gm-Message-State: AB4q+uEFj2xFxP4xycq+7ytgYw/0IQmXtiuE6wIa7kKaRv0ZeCeFwg3K
	VxmfjwexKhsUEeTBQUqDHvvQTgsM2dME+RWN/5cCMjKbpBnOtl2U2Ou9quwlzXda5Hdi2sAvPCT
	3O9562doTZhPOOG3a18tI4QlbiAMTyRDVLpf+8UZClI9mJlYwrzXdd4TxTBy7
X-Gm-Gg: AZFdTZcDOh9IsEoZ2yv2v/e6XpeKTh8QJvEbxmZbprWmGl3JbQX/PgbaUCQx/vJZ5eb
	6b2lohvgtpw2WnWoeEf0k6kQPXUrbutV5Dihpd+0MBoPaln//4SQvEkvr947b7AAqbAdTz301uY
	RdekZcPDV96eeo0tWlfE0T9qafrgxFER2TeFd62c4//2k/OiI++t2ERlVeSbldmNLTS7FadLW8o
	B3ZE4NrRga1KMCx5N6nuP+WjpE41wOfy5q2WEk+LOxhCJI8semGf3VoZnYrrgutVLEV1YwYgq5F
	Lry7zdff0ONY+dnTyQeqNXRkVpXRyfoY7nl2/Q4TUxyuQhIfyIL8TTyuPsvCjNVOHdFcMQwDDi6
	GfS0cCcXp2gHwTZgUJKfTtsmDqbqaK9k8AtNmSlbdwnib2XdBNKJU0B3iqg==
X-Received: by 2002:a05:690e:138d:b0:682:22ad:d779 with SMTP id
 956f58d0204a3-68222addbfamr377067d50.106.1798018903776; Wed, 23 Dec 2026
 01:41:43 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261031065525.19883-2-torvalds@kernel.org> <auiGP4XhObUzC9vD@pks.im>
 <CAHk-=wijLfduoJyOM+AW6FS6c02cuEFRAuQWLE+uf7SGhj8jXA@mail.gmail.com>
 <aumKXUS7_x0i7ZU1@pks.im> <xmqq5wyd4epv.fsf@gitster.g> <xmqqo6awzgk2.fsf@gitster.g>
 <CAL71e4MwD+OgY156_3NvO8rSeR-_PyXTfKRSj2KR-3BteBXCOg@mail.gmail.com> <xmqqtsk4k6mr.fsf@gitster.g>
In-Reply-To: <xmqqtsk4k6mr.fsf@gitster.g>
From: Kristofer Karlsson <krka@spotify.com>
Date: Wed, 23 Dec 2026 10:41:31 +0100
X-Gm-Features: Aa3M54q4fZ-_n5YLpHkQsgcydRO7leBB4zh2VAo66ejiCspyLK5kb5Eh-z3N_MQ
Message-ID: <CAL71e4OLSfTzYceTmtOp5hf6vor8ZRSFquOYm__c4U=n_SC3=w@mail.gmail.com>
Subject: Re: [PATCH] describe: count the distance correctly when commit dates
 are skewed
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
	Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 04:39, Junio C Hamano <gitster@pobox.com> wrote:
>
> Kristofer Karlsson <krka@spotify.com> writes:
>
> > I think this is a bug -- we can't have a git option here...
> >
> >>   test_expect_${outcome} "describe $describe_opts" '
> >> + $env_override \
> >>   git ${indir:+ -C "$indir"} describe $describe_opts >raw &&
> >
> > ... because then this expands to "-c core.commitGraph=false git",
> > which fails with "-c: not found", so describe is never actually
> > run.
> > ...
> > the same as one that gives the wrong answer.  I am experimenting
> > with some type of way to improve that, will send as a separate
> > topic if I get anywhere.
>
> Did anything happen since this exchange?
>
> Thanks.

Ah, I did not intend to be a blocker here, sorry if that
happened anyway.  I only meant to highlight that the known
breakage did not break the way we wanted it to, but I did not
have a fix for it then.

That said, I do have one locally now, that you are free to
squash in if you want (or tweak it in some way, I don't feel
very attached to it).

I have tested it locally and it works for me.  It turns off
the commit-graph through both the environment and the config,
and puts the -c after "git":

--- a/t/t6120-describe.sh
+++ b/t/t6120-describe.sh
@@ -18,7 +18,7 @@ export GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME

 check_describe () {
  indir= &&
- outcome=success env_override= &&
+ outcome=success env_override= git_opts_override= &&
  while test $# != 0
  do
  case "$1" in
@@ -31,7 +31,8 @@ check_describe () {
  ;;
  --expect-failure-wo-commit-graph)
  outcome=failure
- env_override="-c core.commitGraph=false"
+ env_override="env GIT_TEST_COMMIT_GRAPH=0"
+ git_opts_override="-c core.commitGraph=false"
  ;;
  *)
  break
@@ -45,7 +46,8 @@ check_describe () {
  describe_opts="$@"
  test_expect_${outcome} "describe $describe_opts" '
  $env_override \
- git ${indir:+ -C "$indir"} describe $describe_opts >raw &&
+ git $git_opts_override ${indir:+ -C "$indir"} \
+ describe $describe_opts >raw &&
  sed -e "s/-g[0-9a-f]*\$/-gHASH/" <raw >actual &&
  echo "$expect" >expect &&
  test_cmp expect actual


Separately, I have an experimental topic locally, which adds
a more fine-grained test helper, test_known_broken.  It marks the
one command that is expected to fail, so that a failure anywhere
else fails the test instead of counting as the known breakage.

I am still trying to convince myself that it would be valuable to
have before submitting and trying to convince anyone else. :)

Thanks,
Kristofer
