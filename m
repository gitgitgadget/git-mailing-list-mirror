Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682797;
	b=2flHH9QVg4GFLLKDjY/3a7bfjeY1en6Ju72lqrsxdcDlskVzSQAx1/pvvSFcO7KLicTy
	 OLMV0DoiBBjzRkQWYFHR1aeHJZtAovmarU814NVAW8xRiKBcUpIB4+zaS7k4dfuFrViCQ
	 rO1KKcwvveI3K8GpskzVDUFIoyMOWomams9Gp6Ya5iUqQB+D8lV7OdNJB5LqFXWWXopZH
	 lkM+VZagJ2SShnfBep9VkPrxEt+NQDvRUeFRqf04VK8hVIIznwLh731hxYCIPmTuG6vKu
	 PXnBFCvuV/j7L7vn+rliknjYC/hT8MBJad052wWoV45/NsYhfFXyi6kJBudtnYvMNtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qHqxGRsErq6CXieCUz3pZl7HvsGPu2m0jbc1F8zHO5U=;
	b=m5L+6esSw/SNHbtffpFE0TpqhIEHuhsCwJIoNu2g0NMyqycx+KMhaCVtuGOXaB7MfQJ8
	 SeaXSm4gFG+w45hWfXms66mHJ+Ip1Xw9HjENXloY4kiia8r77j4sLMQIsahw7ffJ6bkvh
	 +zlvAt4HqW0jKtMRyoduTojiObChTcfsKdI1IbpT++j4mED1uvpq+Evy1ACNwjP36eKVe
	 qiMpY1RjlU4tDOoExOqR2cqNpe3KwMaOryhUw1S83yoM3bMCcLBPSJvW1lOkbZN42cFdr
	 zOwNWh4O4h2YmfyZi4wroPdwR9SbdkVqRWvJtJLReB5IxkjBAskW7ZkseIb+cbo3ksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rB4R2Mzj;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF54606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 22:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rB4R2Mzj
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8629ef8613aso105743a34.3
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 14:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682796; x=1797287596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qHqxGRsErq6CXieCUz3pZl7HvsGPu2m0jbc1F8zHO5U=;
        b=rB4R2Mzj6jTmHsu2KtCdCRtoBgc61XisW7T1fa6YMtcfeLiIgT1xJ5QcQEtLNn1lV8
         CU4WZPJfJeVLcl6wXUOOI3j+K5gftQCvOZhHcaQHQr5Su9+3mCrnSqIx5pvR4eSxXtpB
         BGQQ62NSG1WGzkQdVeb9nT51C1GzuAFQ3Ky4OoKUYmoqNLaSLHSzirvSpKsaf78RxS6N
         zedjTjMwBqg819sgrOxhoV6Ufj+x+EEZcoiaXYNfbmAw6fJQJM5lwkYQhebVCe6CoChW
         Xte4wOd9Vhv5AwTKwv/9H6QjqftVI6h4+Mh6oqhXfCbyjT8CiTnryR+wDJVd92lDTk+d
         aDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682796; x=1797287596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qHqxGRsErq6CXieCUz3pZl7HvsGPu2m0jbc1F8zHO5U=;
        b=rXU2usVdcpH/1JV+/eMokxba0TFMN2Cyeeymw4gaNMGOXKTT2xjf0J5Pp/xK9XjCCf
         tKtlXNCnL4lbbK5DIja8IEZjwn7CllqVrxvhwmxL9vgUUTT9yMt4UNU7sY14FHdlruQI
         80llFRr9BtDNKkqK7fMHiFULTrH8vZuR06vIBXhfnzfB0JSDUD2CMunFeQUB1TlwQiJA
         lxKl/+taJqGTPFuo/KG4oAqQfpdUw27vsxzIyP9QaD4kaZdIzKbbwuyt6tCSvwijXSrI
         xNik4PPc5a/dt0jvxqLz49G+x72eA/2nj8tGx4X5GRpUyxqRre5VD6UeDC0c+5K3M0oH
         7rkw==
X-Gm-Message-State: APuU4Z+lCWl2fXYtDv1MLtwZX9UG/6mTF5qyxoOQosfA8WRN1SEHrxd4
	EDUQyWqUuGva38SQ00IdM8Si/OLvoNf7NucJj9x/YOmGoMinjJXACXPz
X-Gm-Gg: AZFdTZe22jeyjU0mbHZh1A4dJ8oRmYYaPY+WYyCj5PtN3W8f2XSyAlv8G7LWXYrQgeV
	ehb+GnPCy084j6oZr5uKkQ7EwwH8d0WKA6RS6KPamgULEtAnnh+OBXXou3flqoxcZjZmYW7aoI5
	8JK9TZd7GdvlLmGdF4JxEAnsOFr6zQmXX00n0YubQdN0c8rTI07nVe4ck8cruuzJkURnc1VbLWX
	lGqslp8dhQ7dc95Kw072Fycio1m33UXoatLIVw9Zp69LHQWy6h2ZWRnM69Zfs8R3xuggg5yMNVi
	oVCqOmxv14ixsYbca+V+jXCXET9SE4pcCku8bxrhuzmZOWqWn7jbjsNZyvMEuX7xTXFBEkUPqcg
	UrY7h+slGS0SRMAvv/xHiSMCFA6X9x8uO5XffGgCGCcOezg29Dlp/FIIfqayTkIvg+K0Pr7lxj2
	1zns3g0qRfXyDriSacbJhv+nVv2ri/U81RFghFPKkQ9g5yPL57ZxFlI+Gim+QCjKbljlnmACAnX
	KvrGx5a2kD1Qgm2Qe0id9tPZYmkoBNjQ4OAaITgQZg68kfwcrhFDHInorx6hv8AJHrrG6XCws6P
	jeK5/aJ8aChg09oeX5+duC+5qSuspHrqy3eRCHfa6GfFfG38/7Ca
X-Received: by 2002:a05:6830:924:b0:862:c3f1:6353 with SMTP id 46e09a7af769-863f89b2783mr15181699a34.11.1796682795592;
        Mon, 07 Dec 2026 14:33:15 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312cdbsm12308303a34.15.2026.12.07.14.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:33:15 -0800 (PST)
Date: Mon, 7 Dec 2026 16:33:12 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 1/9] t: deduplicate `graph_read_expect()`
 implementations
Message-ID: <axcwpaE_keLRy39v@denethor>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
 <20261204-pks-odb-pluggable-commit-graphs-v3-1-85dafc8ce396@pks.im>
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
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-1-85dafc8ce396@pks.im>

On 26/12/04 07:53AM, Patrick Steinhardt wrote:
> The function `graph_read_expect()` is a wrapper around `test-tool
> read-graph` that makes it easier to check whether the commit graph has
> the expected format. Besides the number of commits covered by the graph,
> it also allows us to check for optional chunks and other options.
> 
> The canonical implementation of it lives in "lib-commit-graph.sh", but
> it isn't generic enough to also support use cases in t4216 and t5324.
> Consequently, we have three different implementations of it that are all
> very similar.
> 
> Refactor the canonical implementation so that it properly parses
> arguments, which makes it more flexible, and replace the two specialized
> implementations with it.

Extending the existing tooling to support the other usecases sounds like
a good idea.

> 
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  t/lib-commit-graph.sh              | 52 +++++++++++++++++++++++++-------------
>  t/t4216-log-bloom.sh               | 15 ++---------
>  t/t5318-commit-graph.sh            | 34 ++++++++++++-------------
>  t/t5324-split-commit-graph.sh      | 32 +++++------------------
>  t/t5328-commit-graph-64bit-time.sh | 10 ++++----
>  5 files changed, 64 insertions(+), 79 deletions(-)
> 
> diff --git a/t/lib-commit-graph.sh b/t/lib-commit-graph.sh
> index 89b26676fbb..d3963dc89ca 100755
> --- a/t/lib-commit-graph.sh
> +++ b/t/lib-commit-graph.sh
> @@ -39,30 +39,46 @@ graph_read_expect() {
>  	OPTIONAL=""
>  	NUM_CHUNKS=3
>  	DIR="."
> -	if test "$1" = -C
> -	then
> -		shift
> -		DIR="$1"
> -		shift
> -	fi
> -	if test -n "$2"
> -	then
> -		OPTIONAL=" $2"
> -		NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
> -	fi
>  	GENERATION_VERSION=2
> -	if test -n "$3"
> -	then
> -		GENERATION_VERSION=$3
> -	fi
>  	OPTIONS=
> -	if test $GENERATION_VERSION -gt 1
> +	COMMITS=$1
> +	shift
> +
> +	while test "$#" != 0
> +	do
> +		case "$1" in
> +		-C)
> +			DIR="$2"
> +			shift
> +			;;
> +		-c)
> +			OPTIONAL=" $2"
> +			NUM_CHUNKS=$((3 + $(echo "$2" | wc -w)))
> +			shift
> +			;;
> +		-v)
> +			GENERATION_VERSION="$2"
> +			shift
> +			;;
> +		-o)
> +			OPTIONS=" $2"
> +			shift
> +			;;
> +		*)
> +			BUG "unknown argument for graph_read_expect: $1"
> +			;;
> +		esac
> +		shift
> +	done

Here we update the the existing tooling to handle the additional cases.

Do we document anywhere the expected calling convention? If not, it
might be nice to add a comment of something for future readers/users.

[snip]
>  
> -graph_read_expect () {
> -	NUM_CHUNKS=6
> -	cat >expect <<- EOF
> -	header: 43475048 1 $(test_oid oid_version) $NUM_CHUNKS 0
> -	num_commits: $1
> -	chunks: oid_fanout oid_lookup commit_metadata generation_data bloom_indexes bloom_data
> -	options: bloom(1,10,7) read_generation_data
> -	EOF
> -	test-tool read-graph >actual &&
> -	test_cmp expect actual
> -}

Here is one of the previous hardcoded uses that expects 6 chunks
including bloom and is now handled by the generic tool. Callsites are
updated accordingly. Looks good.

[snip]
> -graph_read_expect() {
> -	NUM_BASE=0
> -	if test ! -z $2
> -	then
> -		NUM_BASE=$2
> -	fi
> -	OPTIONS=
> -	if test -z "$3"
> -	then
> -		OPTIONS=" read_generation_data"
> -	fi
> -	cat >expect <<- EOF
> -	header: 43475048 1 $(test_oid oid_version) 4 $NUM_BASE
> -	num_commits: $1
> -	chunks: oid_fanout oid_lookup commit_metadata generation_data
> -	options:$OPTIONS
> -	EOF
> -	test-tool read-graph >output &&
> -	test_cmp expect output
> -}

IIUC, here we expected a generation_data chunk along with some optional
additional chunks specified. This is also how handled in the generic
implementation.

-Justin
