Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473114;
	b=rlKzwoX8UvbSJMrALxoqDGIYhVY501c39ew+i+3y0/3X2OEhKvZR+EPInaC2RnlY2oNI
	 zCH4YcdhMsWlMp1O4v3cKM+UiNDhdGUhldL9Eqh3Lm+qU4saOsTv3NjfxFoNkpbr0DkDM
	 XCZIgjja2/DTU/2+k2f8ikDATaEMleNFjqQugPcOcXFYMrBGRA1RvOxFeLvvPVd9ZoyId
	 Xi8CGNwe0m5n677y+ujED3lyLe7tBHKm+zbcFhaZxZdXXyI59NQsgOIfOJBp0UJkYmwIU
	 vl84/nQ3w9NrUDA30aicw7BSNwv6PftjN/ODhw+C+dku/5700n7/uYV8X8i8Zr//TgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rblTuCyKgETy1J3aZFXnk010PeUxkX17Xov3gEAwapA=;
	b=jYzZEARPErElRvjhG0q3vTvcPDt1obC4wRAxjq05egnqWfp2Zd5Cjn417aNg76l25Uwz
	 0ecyItcP39xRyaSFBkLo8WlUF0WuH4tDgAZLmmMmZ5atUpm7a0YJVnd0DbcUt0Xax3/rR
	 Iyqa8y1r32vVuo+kC1rIfAr+DqIAYxZ0QjaoySWm36KnM7sIkUbrB+5WQUelwhIMfjMBT
	 oQfqw8IdTEtJ9SydNFk9oTOwcBlsTSbOU2XyJzXg8OREF8anl3Z5wSUDxjFp23VyMx5lp
	 V/n96wtszElnNPAKzVCcqBvbex2rS7XdOyLM4J09ad89Db3gbv2teN9u8bPlC/yQwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qYjC6Rqt;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0FA606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 15:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qYjC6Rqt
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-924bb787515so49125656d6.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 07:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473113; x=1799077913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rblTuCyKgETy1J3aZFXnk010PeUxkX17Xov3gEAwapA=;
        b=qYjC6Rqtu47bys5jGmv2PWHB9bWXo5qRZd9dZ9GuGO70S7lf9ychn8M41EpXJZV3me
         bLfuSMggQQJjvza3lww+CERP3FW4jhrcyaVjqCx2oVipC1xULvmzbMjA0aDbCUzq3mfj
         4g+GP6tQvZVXcoJWosi8EHrGS1BqvnZyhIoh1IyMeXF4q+S0QguxCMsk5VcVy+gktp0X
         BmnNUX2Tk+zSafqaUnkaM8bdKRkPNc7fk2FU6MRIzMgMPqEaEyiPEBbikHCDKHajkQOc
         5U91hGj/jvnPy6vkqFGyYQ0vkHDgWYcI7gdSyuf13PY3U2zCP1xmsK/257tp7b0sXVIi
         5P9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473113; x=1799077913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rblTuCyKgETy1J3aZFXnk010PeUxkX17Xov3gEAwapA=;
        b=jtQMfftC25/erpU3uah1h7px+aQ0XTst3zxjFwQJwLXjw7iIfSU7eHdiPSBgzmeHTV
         h2kpHDcfFsSQlCAePMH0TTvCP8pne/NmY7bJWkXPjPqgHQ5q3zztmIu2S6zhhjkeFjYc
         vv2YZGbIBvIb1vcEiTxZwyI/sruAY8DvjHrSbV+CWJ9vmh766doPOHGDnwTiJskTdO7P
         el7ikEw2xdIyF+nClP26kG9aqnZDUS9sl+DDBTVAJJRJPsw0wN3Dpn0OaHD2SSJG1GVt
         RQp/Clz/2xCFTFwL8a6LGOrAX5lV9GLv5b/n9uL32RN3q2FpkAxOw3hB3RMvgyXQYdRA
         O8yQ==
X-Gm-Message-State: AB4q+uGZ/E72jAxxrcpAfmksqWPU9WXe7a0enbR5Z68Q67lVQSm4oU7X
	ctxf9JfFeBn9c2Lad+n1HigmAe3RsKc7ZkoOc5aIfsXYg578OXy8xNhw668KRg==
X-Gm-Gg: AZFdTZdjsokrTh6BviGgIJ0AFGqjCa4O5J5BePbx9W7kHFKF9FK6fdEQEQ0Dz4XglZj
	r6H8hXkmLO3nIe1rOrj16+gBpV54W+W/OS6pJ2RjGI8r2Rog2JacqpOJhwM8T/sw6/JRyCYieHD
	2971MC0o/KXHWCtGY9Blf6XocGYJ4SkKAfPd7Y93lghY1Ikjhh4upkohfN3SmeMtUYdWziwPwgX
	m1Fa/7Ei16FnMTBQLtdiplmt9g8z5tRyfyUR9BJfRNJWMM24nOWIW7etye4VB6w2Vf9QyxFC2Y4
	6fSoiznpwIdykmID1UtVZVB/ql9taAGfeeKRyINQAGMpe0JvGGBIHbQ/WCvtnHVLIjXX1FbPD5Q
	CDSCVVEpYS6AnutURHyHUB4lgiwRbZm5qiXkbVwLADnyVArYuTyB1idNOP+ZlWrubwJjY7gEKAo
	pRhsjzDUw5RSu7AEMFXvySOfxGxmGGijU61jjpsycntqmXvavAEK6BCLROMgm8K3evzah/HRYo+
	zePGOQjiHpy8lHx6iKeI/KjhfRwxwJwTnHXiAlFsbI3EUKojlYTnmaNbr/TDpzY0lu2bleaSuaY
	/Iya173hz3zd0Sq/1wscjStxwkyUm4gNrL/Ua7XNogpMic+mvkOt6MsXkVKFIo2IOQ10mhgABUY
	HSCfTJuJT3KMgr3ZeIXVHjURmKEB2n4WOlb0YghcZBoVyQqn/ZE7l0Vded011CRMGWmfimxKnHh
	E+yVNFziQRanztQ8+5r9MIjbe77V6AZ7gfyhENfqlfCOo/TaVUXNHqbASUWbO/CnDhbQDpS7QEd
	+nM
X-Received: by 2002:a05:6214:5544:b0:924:90bd:9d with SMTP id 6a1803df08f44-9249fccef6cmr332545656d6.32.1798473112919;
        Mon, 28 Dec 2026 07:51:52 -0800 (PST)
Received: from [192.168.1.109] ([136.61.86.144])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm235116926d6.41.2026.12.28.07.51.52
        for <git@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 07:51:52 -0800 (PST)
Message-ID: <8c4c3bf4-e05a-4f52-af00-6130e3d0880d@gmail.com>
Date: Mon, 28 Dec 2026 10:51:51 -0500
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] diff-delta: skip candidates that cannot improve best
 match
To: git@vger.kernel.org
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <06a46fcb03c6210bd8346638c64dc6588ecb1881.1797326987.git.gitgitgadget@gmail.com>
 <ayJDJ5b88rbuTmni@pks.im> <b9333dbc-4501-4c16-a31d-9758fe926bf3@slotai13m14>
 <ayPlUCYGjLzdT9Lj@pks.im>
Content-Language: en-US
From: Derrick Stolee <stolee@gmail.com>
In-Reply-To: <ayPlUCYGjLzdT9Lj@pks.im>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/2026 8:36 AM, Patrick Steinhardt wrote:
> On Thu, Dec 17, 2026 at 11:56:54AM +0100, Daniel Lockyer wrote:
>> On Wed, 16 Dec 2026 at 08:52, Patrick Steinhardt <ps@pks.im> wrote:
>>> Hmm, I can't reproduce this result. The proposed change _is_ faster, but only marginably so:
>>
>> Great catch!
>>
>> I checked again and I could reproduce it, but I did some digging and
>> discovered it's because of my local version of GCC (13.3, default in
>> Ubuntu 24.04). If I update to v15.2 (latest major), I don't see the
>> original performance issue and therefore we don't need this patch
>>
>> I don't know if there are specific requirements around GCC here, but
>> I'll drop this first patch in the upcoming revision
>>
>> I'll also improve my local testing setup to test on an array of OS and
>> compiler versions
> 
> Benchmarking is hard :) There's just too many variables: repo state, the
> exact version of all tools involved, the CPU scheduler, the time of day,
> the temperature in the room, whether you look funny at your computer or
> not...
 
I agree that benchmarking is hard. I confirmed that GCC 13 has similar
benefits for git.git that disappear with GCC 15. It might be worth
exploring why a compiler change could have such an impact for this case.

There are interesting tradeoffs here, including the cost of "jumping ahead"
relative to the cost of finding a mismatch early. I've come across a lot
of examples with many "false" matches that could be improved with this
patch.

So, I was motivated to try in a few other repos, using p5313-pack-objects.sh
to get a full view of data shapes within 'git pack-objects'. I expect the
most important case being a full repack, but other packfile shapes could be
interesting.

This performance test also showed the ~5% improvement on full repacks of
git.git with GCC 13 that disappeared with GCC 15. And comparing the two
runs, this is because the compiler improved something to have the test
with and without this patch (in GCC 15) match the previous results with
this patch (in GCC 13). It's worth confirming that the compiler didn't
cause a regression in both sides, and I'm happy with that.

So I continued running the test on other repos that I've used for
compression tests.

git/git: No impact.
nodejs/node: No impact.
torvalds/linux: No impact.

microsoft/fluentui: Interesting results

This uses the "beachball" tool for creating changelog files that grow and
grow, and can cause a lot of very long common subsequences, so is ripe for
this kind of optimization. It also has a data shape such that --path-walk
makes a big difference. In fact, we see a bigger impact on the default
repacking strategy:

                                           HEAD~1 HEAD
--------------------------------------------------------------
5313.8: repack with --hame-hash-version=1  75.86  69.16  -8.8%
5313.16: repack with --name-hash-version=2 17.06  16.77  -1.7%
5313.24: repack with --path-walk           22.41  21.99  -1.9%

> In any case, I'm also in favor of dropping this patch, thanks!
I think we should revisit this idea, perhaps independently of patch 2
that is moving forward in v2 and v3. It seems like it will help a lot
in some "bad" data shapes and doesn't hurt for "normal" data shapes.

Thanks,
-Stolee

