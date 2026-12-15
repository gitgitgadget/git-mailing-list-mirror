Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797307846;
	b=RpmgKzjXY1kSaeTQOr0PfItBe0/vVygn2vnmywLbWqqEGOW+102aRRT6CpPvYZvNLcqM
	 2mXW5rcflQujhXoM0zmlxQu4u0Hdait88U7rY+IgqwZR7KjJM9gTa4fO5ug+N5pO9+UAJ
	 QaTnxaK68orNZICqgCNp/kfHBQVDFCdsS2diHMtKQoX5vVqLZpXIciL/J0NqdnvoVHnn/
	 hukdVV4hgnUABwNB0XOrtxMzwBEFL9EXU1nCuZthuWvh+bIBNemhGT86NtmiJKQ1nhtFs
	 EZD0KM5CSYnb6l0/+5iFqi50zc/OBESd9p2vB5+Zn31i4pGX03B5uOdpi9QUnotmP/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P9IEqsCCpz1ihDgQc//a/i+vcLHYo1gzvtCPqDAgTHA=;
	b=qJmCAZQTWxeIMYkrjut/H0VRKhTu8n8Pbdy6k65QgGtqkp/6afY8AOCiR2X7RAcAXD+1
	 f3oQjJslBYSbGg3HkSHTUByBR/+bS58WgEB7ooOSZN6BKO0CabspHnJhDLZr/OsrpG8FQ
	 hA8lfnrlGKbKiMNtf5Y0vP/52A6j/cipbqXGb1JCwmDaemvrQIGDMYxDtIL/csMjkQits
	 /TYEHqp6PtAO8qQQfyCv0QRjns6bXsf6znuoVwfUWl66oStXPZ4ZhGXIqniA7gWZiHhcP
	 DalsUEORz1LR6DImjJ5fD3XCBB+x0UH1hvVH3Pm4uB9dOltL7e7OFKMDppCYyT/VvDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYLHUi8g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6783606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6783606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYLHUi8g
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4d198f1a591so327095b6e.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 20:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797307845; cv=none;
        d=google.com; s=arc-20260327;
        b=YtbG0zvAWWKNXiQ+IEoE0HsNtNnjRhnz8V/u5fuljqCnKjEeq4MbKIWtbnh5Ld1qkZ
         exKy0w47y/7mmbaMJUgcLO198/W/8icU1FM1Aw8BXT3wm2aRmnk6pXrsf+QbQWQM+0KN
         aS9/yl5Ttgmgji6YgZOmbL2QD2XhL+Ztf4r9tzlAcfsSmF0KOQmjd2rl++cB3z9cF8Ih
         ax5bOBGwdiZfcRvtddrSQAi2zH7HoFnMHb7jP7Y4EkupK5052z0nEBGIrQ5uQr80Tuvo
         4/2ZqHrwVtCInIN7E5cDQCIpZ+eiIdPuE6Ftle6qmJxaZ4Yw5p/0IjnXNV03fAa3Yv8u
         u2aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9IEqsCCpz1ihDgQc//a/i+vcLHYo1gzvtCPqDAgTHA=;
        fh=3qARGCQ1ZrCzgBTkroDwySVJ7p3RfFCdnOisLoyTSDA=;
        b=o+0p2/5FLtaDlug3bC6Ju0qGn4iJbGkwNJeY27f6SloV4qvK+tuJYBMJ+sjM4aG5HN
         17UccJf3VTOvq2ttehN7DPhluqN+RYxhwEcy+DVVqjL8HCx5pl8JNBhPywxmTahZzb09
         ysjZb06UikW9OwL65QnQC4QkW5HGMGIypgzzHbTJfcv81EKJCvcvH2mX8oDp1NLNcImx
         jq43tv/BXzDLHyAF3bBYyIKM53+qV+BLd9K4KlViEdvBrQQErPPElpHbJg9SdSQqJ6aS
         JnQQIU8XewzuRWBcsgxXe/vSxB3dTtzMSDFvamKyaJifLfu8RdFx8nH1bhjnKuilhx4J
         J26g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307845; x=1797912645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9IEqsCCpz1ihDgQc//a/i+vcLHYo1gzvtCPqDAgTHA=;
        b=pYLHUi8gntbfNYzhfnQk7NWN11mKrcaMk7IQB0MihBz8G9/0i8yeyq+BpaaMj+n7yS
         ahc+0QK0xxjSdcDHMu8DwbVR9KaysM95P5GiK7ZJMXRMZkJ/7amZ6YwnPSj1JdKIqnAc
         vk7rKrCSQD0vojCwZqUKpAuWgX8zKHiOzCxCmckYzYXdrwF7ytJY/f80i4zF4X5QkQvk
         NZNWVMzTORL/VaoT12hYJNhDLnRRehN8saD/pr73oTqOivy1BfcgudziTnRZKbIXu0HW
         DIpk3S0C4KWBZxNwaK0yKhn8QG5Yv4xmvB3uHdJomLV6SMQ2G7FWrTWQWuWbub2YpNw9
         HVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307845; x=1797912645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9IEqsCCpz1ihDgQc//a/i+vcLHYo1gzvtCPqDAgTHA=;
        b=pLoqpYX22SQpByZIz2imn1qQ66gl5lt4DSV/trCxiNv5LzjC/nGZhV4L5fQtoT2X1d
         4CGsnBk2xjdeK8I2Lgb385mTwmJQstQx6hrta1hSNkX/90e8SVl9fEZCrnjJlkc4e7Pk
         epWGbYUJjYGpk/X4Ka6rdQmPCzK4RBucI1CGfgyTGEbhnOErTmyLGwpxLpuyJ0LYgNWo
         hoMCCttDuDNbe1aU28MrPbF3xwNoP8Z0lLAfdAL4PEnMGDb4MRkgknLhkuurwi/jOl8W
         J8rhZBzyo3X/YDmtTD9ZThJoWSqpNnOVZ/fT1Dq3qWmNJfEsljYvul/1BgOueHVRFGqa
         HdDw==
X-Forwarded-Encrypted: i=1; AL+hErHqtE0tjR2bz32fJhIdCxkeOgAUrCNwbCNBp30cEtw266bCHWeJMkO2Cg/7wmdwn0fRUlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IO/cLSv0X1p1mOsPNTpLPJCS/Lioi7In4LDT/hwPaXgbx9fbL
	d8/BhHjWu0+LYJk2Pxs0GKC4Hhv5bqLlhZKSaKabBt/ebdkzRbbbFo6BFNXUjUDNID1/TcR8vqC
	FOlhjPh4yZZpWGQKCdHS/tlXdNUOKr4c=
X-Gm-Gg: AZFdTZeRHD603mIDjH+SgTPuZvgrAzeZFfDHIMXK2IODjzjynN3kas7b9wa0fjo46aa
	/bK7/QdumWaNPMdZyC+awpSp0jHU0zOMaXAVoEzRtnzQLqiJjt3KMYYVxr+4YH4pGprSoWnw1aa
	uS/KG7egtUuk45GOjb+VzY+6hP1liYbvUUb/IMv8GZEWeu8O286bYKjRfGdz14pC5EYsKGVr1l0
	q10ldSUH/FHez/82lhLx0v/94Z/+3nOkRT8nIU71r19vtl4/uiav0n+uEABuYkTkTgS9CPb9XXO
	5+Eh7mlcWX7fkug0tIrmGdY7kRed8bqUEdzhLZZugI2dx3vKMkAkr1qt1NR8lM7RJLvH1FWL2/g
	SD7OQqA+xFL5LWfsBHd8ixGktQ/76TxFalrYkHJn20xc1OTysYyNzssuI8RSzAfkJuUB4IigTuy
	HHWRddA12ZoR0aaF0cE0ikTI16BWgeDA0OFJ/4gYR4BtXHJWng1rJHM2d/E58QnrbrWMlB0LIIR
	zPJcE4GIg==
X-Received: by 2002:a05:6820:c2c9:10b0:71a:fa06:4dc8 with SMTP id
 006d021491bc7-71dfa1b3a92mr554246eaf.56.1797307844717; Mon, 14 Dec 2026
 20:10:44 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com> <dacc1f49-23f8-4742-bc8e-08a93e89da1f@gmail.com>
In-Reply-To: <dacc1f49-23f8-4742-bc8e-08a93e89da1f@gmail.com>
From: Elijah Newren <newren@gmail.com>
Date: Mon, 14 Dec 2026 20:10:31 -0800
X-Gm-Features: Aa3M54qg9u4DOGSYH8MpAAYSRFdPN_geGAiCy8sr9PwnA2zqA2nyb4GxayCgIF0
Message-ID: <CABPp-BG=+JYFO8iBc5aRFzY8BFH4C03=YHOnXn80x44M_Gc4sA@mail.gmail.com>
Subject: Re: [PATCH 0/3] commit-graph: fail instead of writing wrong parents
 when merging layers
To: Derrick Stolee <stolee@gmail.com>
Cc: =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org, Patrick Steinhardt <ps@pks.im>, Taylor Blau <me@ttaylorr.com>, 
	=?UTF-8?Q?Patrick_L=C3=BChne?= <patrick@luehne.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:06=E2=80=AFPM Derrick Stolee <stolee@gmail.com> =
wrote:
>
> On 12/14/2026 11:14 AM, Patrick L=C3=BChne via GitGitGadget wrote:
> > When git commit-graph write --split merges layers and one of the commit=
s in
> > them can=E2=80=99t be looked up, Git currently either aborts with a BUG=
() or, if
> > base layers are retained, silently records a wrong parent edge.
> >
> > At GitHub, we=E2=80=99ve run into both. The wrong parent edges are part=
icularly
> > problematic because later commit graph writes retain them. In some case=
s
> > that we observed, such wrong edges formed cycles, which later made git
> > multi-pack-index write --bitmap crash. Wrong edges that don=E2=80=99t f=
orm cycles
> > can silently cause queries such as git branch --contains to produce wro=
ng
> > answers.
> >
> > This series makes git commit-graph write fail cleanly in both cases.
> >
> >  * Patch 1 replaces the BUG() with die() to prevent a problematic write=
 from
> >    dumping core and leaving commit-graph-chain.lock behind.
> >
> >  * Patch 2 adds tests that demonstrate the wrong parent edges, one for =
each
> >    code path that writes parent edges, and marks them as known breakage=
s.
> >
> >  * Patch 3 then fixes these tests by rejecting cached parent positions =
that
> >    point into the layers being rewritten.
> >
> > The series is based on maint. We=E2=80=99re running these patches in pr=
oduction at
> > GitHub.
> I pre-reviewed these patches to help Patrick be ready for this contributi=
on,
> and I reread them in my inbox now. I'm happy with these versions, but I l=
ook
> forward to learning what others see that I didn't catch.

Junio: these are _not_ regressions in the 2.98 cycle; they are issues
that are at least several months old, and thus can wait until after
next week's 2.98 release.  (Which I probably should have told Patrick
to point out, but forgot.)

I likewise read over these beforehand.  I also showed Patrick the
deploy processes for git at GitHub using these patches, which means
these patches are receiving lots of testing.  :-)
