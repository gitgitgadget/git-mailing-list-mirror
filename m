Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248341;
	b=TTZJAOIzDXDe8FDsY3CUb0hwMnwjRGZ+sBhINGyIYFP27uCyOmVPC0KtDT1h9M/JU7ue
	 Ye7fqBb8Bs9FyJ7H5SU9A0HQk9lRZimAETkf5QC6yezCK2o07DAYBxAM8NFx33dE6uPgg
	 fBHxwR4osa4kAZSrRJc8cbVNAHjxN+7K2PsFOJ5nEa5Bwx2qBv4hNYqcRwNcBFKff4gQx
	 hq/dAXATvDPQKYx/GzVqcGnFuX77OJZaoBTa4y/a8omSs73R4eD6CmyHCtocjelXvAva9
	 qRw5eXW9k2DKdDw1mNzq7rEgWPSentJvBC4niUpiPgvdUMVTGdHlYs1f0Or9vKiTZqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qUlMCfVQoxj0Bru6Az5R6H8FXuEfGY8eHeN0v/oylUY=;
	b=1/wt58Qj+9TYCOpxKS3JUJ6WZLLm9arRZKzGgfl9fN3ECJBNWTcY14Z9b9kVd2Ve8qtE
	 KeQZeRpxh17m/16OfCXVzFvE7bP3q2I002FwNhDs8zcIgQesr/Nmh01PYidnuVpbKMNXh
	 ecAwxWwKEwvChTk33pdgp8X5iJVNrCvEIjGCwg+kOnPMUF0nr63Ja3Xsb78iFNSxKmxdd
	 pnufGW7XZcEUc4DrxUEMDFvHkfIXtAx8K9EvdIBtTXnIQjlfjdTcrjZBQv8r4cwJmisRu
	 x0SxHPXnTTEKVRedjfc5md4T3CXGPdrkCDVTGMHAiZrVG08m6JDWRcuVvxvxSWwBFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZCeJwbXI;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BB0606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 11:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZCeJwbXI
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1476480b3a.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 03:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248340; x=1797853140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUlMCfVQoxj0Bru6Az5R6H8FXuEfGY8eHeN0v/oylUY=;
        b=ZCeJwbXIbPeVmG5A6Pd1efYrTvybuDP54vtnKnVLJQyFow0Y5LSmQuXTwW15mofuMR
         c+Wm9jyqcJn6JaU7gkfN4BjCBfd0A36mtBk7NfInvlzJeHrkLRBkVbKr/b3Q/sezDncE
         Tds7wTZRDMlh4duF//QXHEk7ZGwDbjHA3JXqIXxxUKr1YyXdXViEJetvqqRCaRA/lbxX
         KGuJJqoZVm8Ox/X42d+FZnVP1Ds1ww8xDbZYfjpFOn1OcZdujBOY8k0ufaA5Ww6/w2ID
         7PUC2JvQDZrJPt19hhwTvwoJLBLXvQyZxajuAi2jyWzqToFqgO4TBvj6jgQW8gfNLQuI
         SZfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248340; x=1797853140;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUlMCfVQoxj0Bru6Az5R6H8FXuEfGY8eHeN0v/oylUY=;
        b=pHKPSnTg4B9na9KZG7JDYxVaXGsFNOIaZE+sf6ZiM3Iu1DB/txSCN2+zQxJYgHfmC1
         sVUmh4V1wVguCLIxm7xLTE/+lULZLb/LT1zmqms88FF3BoqI3d7ffJ6FgJNBBj8bZN84
         7wqGnYS47WUpM85quMs+75UDVBIZ7evdbK05rOVz9iEa397jQS+geJ/iTV2nZKuzik7k
         Q4cgfLn+RTwaVWJmBuAP1L/7YpkhoBZSIXVJrSkmUp67PY24ciCKP8c4rM6PbRb9B6JN
         hV9/FomxZ3uyY/opAJPFeo1mI3i0ldgQ6hUlFOWZbHQggCpEVNhr0ZVJKJFS/8LFE8DE
         5aMg==
X-Gm-Message-State: AB4q+uEXkbUB4X0TUVcdkPjNd5HB4hxf/J8ULden5cVi+n8j9czcLMST
	TCJhMB+4qqG4EkKBDAVz7Kl0OVg+xWIaiC1YFN/DZWGlpD+jGXR3UkML
X-Gm-Gg: AZFdTZflgVeuKQCVGN9tAa995MvyAt5FUrNmo3wQecY4Uzg54h9zaNRgzpsaRTF3dkC
	Ea0M0JY+JUpwbhlYKnqE7p5nsZQquAYF/pct8w/W3FQLKSHXDfPTdr5JBeXd0lsKBK2Aze8EEuI
	4oF5mwzeHCpMKLOvj9RTgORQCpAOEDMHSQA3kuNf22ul1CEQZjPqAAuDMx/XI02+S6xH7EgMMiU
	JiBGNRXE64c/FQTYeg4nUVOxN3hvphW/8jnjrio4LWv19kM7qFq+MezfloADSd7nDjnUeqEThHT
	8+zLeSwiaWds0D5XUIk1F9A+NbEg0ShcGReDewAxm12IYECTk5zGlXMWwLGml4EXaGdFsmtzdCL
	Z5oSZ8M2z+FC8+tKlwKTqWM59GICK49pp0DrfNumnwK6yLRgZvPDBENcJW5iNFEawhFN+JRhC80
	dSnMc1p6dQKQER/PYo5LZ9Y6tOAa0C/0ga738ANXJlhd7fD1+Lw0fuklPeRZq8xV0d/QFxpKSVX
	3PPi5ANaYwdWRHoUu+gaA63DDQY9g7QM8a8cL6FUpTdjWvk3+64kmQM354phgin2TtXQQ5FUq8l
	BQGz32vQXEzdXjeVYTsXGdoszhcU130ahprxfRuu7nKaq3DCCsnTSiAlh7cx0Ba78whfIHxdW3q
	PQBMYiBWG
X-Received: by 2002:a05:6a00:4b06:b0:893:32df:ebe6 with SMTP id d2e1a72fcca58-8e9850bbb57mr4321833b3a.23.1797248340013;
        Mon, 14 Dec 2026 03:39:00 -0800 (PST)
Received: from ?IPV6:2406:7400:12b:6815:b25d:aac7:94d7:ebee? ([2406:7400:12b:6815:b25d:aac7:94d7:ebee])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8eb6338a59csm2343536b3a.51.2026.12.14.03.38.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:38:59 -0800 (PST)
Message-ID: <33a20e1f-4abd-4f04-96e8-ea5a583b9b5a@gmail.com>
Date: Mon, 14 Dec 2026 17:08:55 +0530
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
Subject: Re: [PATCH v6] test-lib: run EXPENSIVE tests one at a time
To: Junio C Hamano <gitster@pobox.com>
Cc: Git mailing list <git@vger.kernel.org>,
 Christian Couder <christian.couder@gmail.com>,
 Harald Nordgren <haraldnordgren@gmail.com>, Patrick Steinhardt <ps@pks.im>
References: <20261119-ks-ci-long-test-hang-fix-v1-1-45c2fff6d9f0@gmail.com>
 <20261204-ks-ci-long-test-hang-fix-v6-1-7f771dd6c9b0@gmail.com>
 <xmqqo6ayare9.fsf@gitster.g>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <xmqqo6ayare9.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 05:33, Junio C Hamano wrote:
> Kaartic Sivaraam <kaartic.sivaraam@gmail.com> writes:
>> diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
>> ...
>> +test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
>> +	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
>> +	mkdir -p "$TEST_RESULTS_DIR" &&
>> +	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
>> +	echo $$ >"$TEST_RESULTS_DIR/pid"
>> +	test_expect_success EXPENSIVE "takes the lock" "true"
>> +	test_done
>> +	EOF
>> +	run_sub_test_lib_test expensive-lock-own-pid --long &&
>> +	pid=$(cat expensive-lock-own-pid/test-results/pid) &&
>> +	check_sub_test_lib_test_err expensive-lock-own-pid \
>> +		<<-\EOF_OUT 3<<-EOF_ERR &&
>> +	> ok 1 - takes the lock
>> +	> # passed all 1 test(s)
>> +	> 1..1
>> +	EOF_OUT
>> +	> # removed stale EXPENSIVE lock left by PID $pid
>> +	EOF_ERR
>> +	test_path_is_missing expensive-lock-own-pid/test-results/expensive.lock
>> +'
> 
> Because the subtest helper overrides TEST_OUTPUT_DIRECTORY_OVERRIDE to
> the subtest's own working directory, these new subtests isolate their
> expensive.lock from parallel test scripts.  Tricky, but correct.
> 
> Is the &&-chain broken at tne end of the second "echo $$", or is this
> how subtests are to be written?
>

The && chain isn't broken. Those lines exist at the top-level of the 
written sub-test just before the test_expect_success line. I could 
understand why it looks broken, though. I'll try to correct it by making 
that setup into a separate sub-test.

>> diff --git a/t/test-lib.sh b/t/test-lib.sh
>> index c56654b7c5..96b0498272 100644
>> --- a/t/test-lib.sh
>> +++ b/t/test-lib.sh
>> @@ -778,12 +778,28 @@ test_missing_prereq=
>>   
>>   test_external_has_tap=0
>>   
>> +remove_expensive_lock_owned_by_ () {
>> +	test "$(cat "$expensive_lock_" 2>/dev/null)" = "$1" &&
>> +	rm -f "$expensive_lock_"
>> +}
>> +
>> +# This function takes care of cleaning up the lock we
>> +# acquire in acquire_expensive_lock_. It is defined
>> +# up here as we refer to it in die().
>> +release_expensive_lock_ () {
>> +	test -n "$have_expensive_lock_" || return 0
>> +	remove_expensive_lock_owned_by_ $$
>> +	have_expensive_lock_=
>> +}
>> +
>>   die () {
>>   	code=$?
>>   	# This is responsible for running the atexit commands even when a
>>   	# test script run with '--immediate' fails, or when the user hits
>>   	# ctrl-C, i.e. when 'test_done' is not invoked at all.
>>   	test_atexit_handler || code=$?
>> +	release_expensive_lock_
>> +	test -z "$expensive_lock_" || rm -f "$expensive_lock_.$$"
>>   	if test -n "$GIT_EXIT_OK"
>>   	then
>>   		exit $code
> 
> Defining release_expensive_lock_() above die() and guarding both the
> have_expensive_lock_ check and the "$expensive_lock_.$$" cleanup with
> test -z "$expensive_lock_" makes sure early exits before the lock
> variables are initialized remain safe.
> 
> There is a minor defensive nit on release_expensive_lock_().  Because
> test-lib.sh enables "set -e" on Bash 5 and newer (and never disables
> it), an unguarded non-zero exit from remove_expensive_lock_owned_by_()
> inside die() from the EXIT trap would abort die() before cleaning up
> "$expensive_lock_.$$" or reporting the unexpected exit (unlike inside
> test_run_(), where "set -e" is suppressed by the caller's "if").  In
> normal runs nothing removes another live script's lock, so this is just
> a minor safety margin, though adding "|| :" after
> remove_expensive_lock_owned_by_() would close it.
> 

I'm a bit iffy about adding this since I'm not sure if we can 
practically reach this as you mention. So, I prefer to get to this if we 
notice this in practice.
>>   test_run_ () {
>>   	test_cleanup=:
>>   	expecting_failure=$2
>> @@ -1103,6 +1195,12 @@ test_run_ () {
>>   		fi
>>   	fi
>>   
> 
> 
>> +	case ",$test_prereq," in
>> +	*,EXPENSIVE,*)
>> +		acquire_expensive_lock_
>> +		;;
>> +	esac
>> +
> 
> As this is a part of the low-level test framework, it probably is OK to
> open code the above, bit I may have written it using an existing helper,
> e.g.,
> 
> 	if test_declared_prereq EXPENSIVE
> 	then
> 		acquire_expensive_lock_
> 	fi
> 


Sure. I'll adapt the code to use the helper.

Will send both changes as a new patch on top as this one got merged to 
master.

-- 
Sivaraam

