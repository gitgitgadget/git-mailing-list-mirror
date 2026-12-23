Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798008146;
	b=V/OLGQ+9e8SoCffVFzaP2TEw8C+ZlKUhXsj338H6QMnB9tigIYkTf+RcLK2Bl1ixqE0q
	 CHStuGyB+G41GJ2FTVSyy2YRQqmGq4XGwONH/NUDKnbHgR/uZQbDIGU+SLVjWlU2MbacB
	 ADsiA/LtBsdaE8UUnfd7v+CQKImD/0W5NAtZ5/+uByO8hmjaiwxZ/wFz+F7Gsngk0Q5oM
	 44fLGOwssRpXnF7IIzN2gyGydlk1CnuwSJflNh8ZGtySTc8NI4YSI1e8bqrrMBSDqCzs6
	 9b/OU+YxABSPNTC83QBcCO1+Wd5wUgRHhANvtdxSFzIgD9DjQoXIHwUWCHrwjDtEq9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ngedKs8e8Y8mx6fU14ZSFq8sARV0qcALO5jMrj5OomI=;
	b=NX3lLLtXwJS0aicGjfFf5OrcStJTAG4JlrLkVai02MIGJr9J08rBQGjGx74gDrEfMoe+
	 BKAlgMrU6QAzBlWPskIQzUtW13U0wymTOLmgTv1n9vRcGMmHWxW1rUsVb4b0UvEm1lQh6
	 zgBYxH1fe+T5BiGa1y20LLRzeHojzXqCpi8VGNdKTRjpRWQX1HLUec0+OMEbICxYbrAam
	 uuix1ufl+b/k08JNk2ZhpkXA+TS50wVbKicUK2Dz6LJNOOqfKsG3hzN3aTpo/QZSbDDe4
	 ML8pZRR5bpeX3VhS8umDk3gHsHCPppwUyS8HIwCnHtjQ5oXhfCahsO2bQsYE3Ea2PZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBXPK4M8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EAD606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 06:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBXPK4M8
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-926505c05cbso4380406d6.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:42:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798008144; cv=none;
        d=google.com; s=arc-20260327;
        b=JuN3dhbT47vW5g20tlKLwdQgG+sABxYTOWjR6OC4S9dlO8aRqQtw+id5HiIA6GLzvL
         d7cfN5Nqtgs2z7BxvlDRb0Bvp0FDwh0x/1S3oOufp5qbhH8VtEdf2jUU2EgFrVcZdu2m
         wmg4j0tSHOLNf92X9zLBiImGlpR3R9rTyKJu4lNjJ7D1/hPNZy5UIgwjcUxhr0KLPA39
         lFaX3u9eepSRa3YHDaC0fXG+Qo9WTL2Yzh/IrsjDlCojO+u1yx0LzVYDsn3P3DFYot6l
         KjanHcHNQFooxYvAEs+M73Av/w8GwajaGHwl8FL/h60hkzdU6KXR0b41JYnSQZMIpg1O
         Usow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ngedKs8e8Y8mx6fU14ZSFq8sARV0qcALO5jMrj5OomI=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=Nf6EOSxahPAVkS5jNf3DPpj3QFrc5lfkIj4UEQSPDez761KUuRpBiFQEMt8OvvXtkT
         eelx9GQtSeleHXKOZVKm+syWIBB7/NyWpCDlrxH1g6LYRy/NZ25hOO+LVuO8kHPiMqTM
         YDOYc5JonSDRDuGHfKBNNjPCNjFu80rcZGylPdKNPf6QTF2655SIaSPjbNOhT9cGPFUH
         4KPDn/eKgLaFedDnp4VgkALRE5hjjKeVd12qCgGKUPbQ5WdWCirLchiDWLfU55zuuJmZ
         mol9A6HftOfsp8WeAVkU6R/9JDuVyDmfLFTWV56Zro4lAlkJbETIGplErSbNCpgRLfEJ
         fppA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008144; x=1798612944; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ngedKs8e8Y8mx6fU14ZSFq8sARV0qcALO5jMrj5OomI=;
        b=HBXPK4M86sXGab9Y1R865lVGArkQNvP2lP50UK9l+zNnir8jwLH+9xualbIm+YJMUt
         rCTkp1QCPNGjAsHR405Gg5fyLO0n0TDhRcFlLDh1VkEKxaW284AjLpd3xI63EgIvDewX
         K36aKdu0u5NBhb019R84M34jWS7Rc4FqlCrpwCSJPJtQd0a6ISbpxu1BmiSgtGpaFu20
         aQAnZDQC3rIcL3O9rPxpsK1577rvIKpxKClPYR//a3FjRiZYbR1dNeQhc6VRF//bq57Y
         4Y2vAKObwXsEIg61Cn3mvVAmV8kpi6cDhpW3ExYHXo6rUdTVenHR/nDCe5g4RF6uEA+E
         TcRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008144; x=1798612944;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngedKs8e8Y8mx6fU14ZSFq8sARV0qcALO5jMrj5OomI=;
        b=olwSvtExi3cLW4zZNdXbZuoh/CoG4Dx1Xbts1GU0gJFxiBEyN26L+Tg1hbacpOL+ev
         s9NcVIvMOyjTi99qK7qEwdSNhmv9aq7tHSj8IxhmVn0DEFBFWGAR+gsIozpvbwpuqlu3
         RN5pIlwNZMBcbgjWTihD71gCYjIj+yzv8tLZfOzVKmngB7xfu2l5ETdmhHIgk7kqXlE9
         E3PJREdyh7YLPj0qhrqWkft+WEsbfZVgkZKyssc5++WGP71fgCEH6Z/8s8SU0KqK2pR7
         XVZ4KZoQmxquLEnQSDC2pbyeqtJAnfVB87vK7cQYZjaekegD90jaQ0B8vxM8lNH97+dq
         nFZQ==
X-Gm-Message-State: AB4q+uHTrbAxzMHFHXtKRflCXtcvIl+dGS9Q3gY7EUQ0FT9bf6oDbE/0
	mvhPlmPQYtNpfxPJN20uGdjQ3D7QssQkT7tKKhlGMI5jqGxXkU5hRLFwbmbEedHxv5+qbGGqGKz
	4xDjC97sCbJFzv/K430Y6doaDlafSHB57qQ==
X-Gm-Gg: AZFdTZcUziXUgu9emd2zwmnvJ1tkNr6fSq1cbFtYhZNvsQi97iUxusKsDGJr+08PjxP
	zELDY/IDBSRYz/i3Egh/kVWlth2UXDZYgw3jRItMQw0Nke7wdI3/3m+CdsnUo46RILj24mC22Md
	qymz15tKA2LXAdTZEkxX2lSM+Y6wivDYPVyK1rqsK1NBesOijYxEdV2e5xSJWgklAxhlI/jI/Qv
	5GZHB6B/Q1RNrnGQUYYRxFa/3bv2eMvGkyKcvHndO9IBEWfkgidX5m8UXqXVS0B7Delb1L2YNqV
	pbhNSZAKBiY+/JhHlxWDO2CqKwjVV2YPpgnBObSjBGlWXLOSiMw117j40z78VLXoJQZq3m/EfT6
	sk5jvqoQclQzFG1BZqogXQroK3R+JQQmSU9JVjHUwxL8xYtUIPYYiACUwJ6v26NcnbFpg9Vdb0T
	MM
X-Received: by 2002:a05:6214:4992:b0:924:880c:7ebc with SMTP id
 6a1803df08f44-9249fdd827bmr81988176d6.45.1798008143786; Tue, 22 Dec 2026
 22:42:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 22 Dec 2026 22:42:23 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "peng li (miaobyte)" <miaobyte.ai@gmail.com>
Date: Tue, 22 Dec 2026 22:42:23 -0800
X-Gm-Features: Aa3M54rFQdxyi7dhMrDDzTF2tGqurTzMWTGb5r1fmPoKv0NGvZoS4LSDfjgdwXs
Message-ID: <CABBU8buS=VUayc5snk7Ug-d3tnL7kWbHh7dmrxyNXAgBgWAmBA@mail.gmail.com>
Subject: [RFC] basechangefs: Maintaining downstream changes without long-lived forks
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Git folks,

I maintain a few local changes to a much larger upstream tree. I want
to open the downstream repository and see just the files I maintain,
while still being able to build and edit the whole tree.

I wrote basechangefs [1] to try this with two Git working trees and a
FUSE mount on Linux and macOS. The only command is

    basechangefs mount base change merge

I pull upstream in base and commit my edits in change. The merge
directory is a live view with no storage of its own. By default it
reads change first, then base. Editing math.rs through merge puts a
full copy in change at the same path. If upstream updates io.rs, I see
it in merge as soon as I update base.

The part I'd like feedback on is what happens when upstream also
edits math.rs. My copy still wins, so I can miss a change that a
patch series or a branch rebase would have brought to my attention.

I record the initial upstream commit in change/.basechangefs. I'm
considering recording the upstream blob ID for each file when it's
first copied, so I can flag files that need review after a pull.
Different files may have been copied at different upstream revisions.

Has anyone used an existing Git workflow that keeps only the edited
files in a separate repository and handles this well? In particular,
how would you track an upstream rename when the old path still exists
in the downstream tree?

[1] https://github.com/array2d/basechangefs
    The README shows both workflows side by side.

Thanks,
miaobyte
