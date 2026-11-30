Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065866;
	b=yVQSFoBRaK/l56R+SLJV1Q1YpxUVZ/BqduXzpOjm6IKI2Rmp8Z5Zfrlo3FfQCLOVkydS
	 iScQDSjcHio4quh9L7oxxhn4+EA0n0zQmnWdjeSYZFq2Bwy4ZgVhA9FbcCbvyemYyNt99
	 Og/8uu0Q0NzLoIR1DinTgG+BCnSK3LxgS/GOnqn+FmvJ6yd5NJLt+iuZhZJngRO57Bf6B
	 F9G6zkz+zlZ+7aMakFn+aaQC5HoKlvukduUaEccfJaIgSQiJLmN3MjOEAwOvpdHGenAXv
	 Bix+OKds3WErUSg8kHhRGU9jCv2PDNE+u2KMe+JAdSXzKK5zx0hj2VPz36sfiLr3czA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qgVWeg0KRqBTUS9WiIVJUXerv9v4MFAnNYYAV7BLmgs=;
	b=ZuZtPrkRUmCzvrRckxEOw3zrAAKR+ut6mavb7JiqTzBEnzmFrXqICI9fqcJ28Ck3+1zY
	 1JQUzD5cJ6O6PKetCzadJc5xa7cZOI5OBFzLOIOdyQQvlrzwEophVeAMDIdifhX6EcX95
	 8bSNCg3MTE+SnQ3wJ/zNwBq1GbeaQ4SltOk8R2z5zvxsWEji97piIW/sBgVFSU25p5w+W
	 Vom7qkZaea3wL9FcltE0Bj9hu4sNogEkgDYvpHxaGahb3laX1VF3YQaYMkYNK/xDNTOJs
	 p+l9fq59AajXRnTBCEIo82H3m1O0E02h5ARvRJhGZ6C3199zxVXLQn1Uv+WThBCtzOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orPg1Osp;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DDF606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 19:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DDF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orPg1Osp
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c4e670fc6so79632531cf.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 11:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796065865; x=1796670665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgVWeg0KRqBTUS9WiIVJUXerv9v4MFAnNYYAV7BLmgs=;
        b=orPg1OsprokfssirLkj9nIHQXlxu9lAb2zTaXceO1lxb244OagIZ1Xt6Sm3DiN0GYA
         kqE/Z50xRCKW7RQ1TYi76GY3iePE2JGgzgoxTVhSGOQUo707gBqYC6krW5E9m93fYzBs
         B5fzy/EdG7oHEPTIDbXbcS8SB7Grcsw/9Cpa/R7gZT8NTnW4NT3mcukLBIWUG93dzndF
         M4z1HovtWmXq5qDuRaizUq48fwbfOaCfuNq0gGgR1C/MpE4zkNbuqdiPjPFSCbQfW5n1
         chZ17Bxa+7jseTz8V+ZykNO3On7tRaxAbgRgEP/56pBHiX1HCr1lgbNu50KIMXIFWpZO
         oU5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065865; x=1796670665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgVWeg0KRqBTUS9WiIVJUXerv9v4MFAnNYYAV7BLmgs=;
        b=eyTNqYW9N6EQnqniM+9pZPZBoLnbHXG3SQ+u1wqwcAQ0OdAp6yzxC3Mtt0MTX0wAhU
         uJkE07be5TJ75mmSL+sKWXclIKCvTdK+celhIHEPHVljOVxIUMekp5MbmuVX8mAJtTRL
         HCxQa7b9mZIMNMo17vQCdvMrAyrwo7Wm+IVfDmZH6/enPYzF+UBisFRcui1XmVma8N3z
         lFNyFolTM4W1O2Rd9DvliNWFPFOppobvOpgmv3976+4HfMMYIzeZLotQa+3TCCt8EbJE
         JFkTm0bg4khrQj1jJfMrfHjPF0w78yAOUDYYidX4g0XPRd8hEHX4xQXM4RNuOxpXzMza
         Nh0g==
X-Forwarded-Encrypted: i=1; AL+hErHmi4z1zY1ZgnUIYI1jR08TnmXGd8J81hPWOInTiQJXGMJmwVw2QU37HGEWAXcaR+XFL84=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rhjnrX43+cxHz4LApAj4nHhgfDy7LG0SUp8XklXGeJ2c4YsFt
	1mBcQFEZUTzJDbuAMgOk2Y3vg2zo1INFldnuay/A1YPeY/uFbxG9+bdB
X-Gm-Gg: AZFdTZeBdabXfmrFyjIZeKcbpox5KwfSSBWaommZWvLgflQXryt0AHiDCHC2QRN1Y24
	i/XlDj3VNVxdqNREAVhmQyBdRhg6Y33s3W9x53585AfY+Jq/uRzkEMW2lMOrg07o5yLbEq6FdmL
	OeEjbiTy1HcCceKn6VG1Q6V9cXCHQlgp7bNUFBDUaQ+cObG71/E9xnlV/RgWiIu/21LdKx+GEvV
	HVqeRhM4+d356QE0g3i0HkAanFjU31VIcOpsGBx24zcicDwLs4M55f0XQ2LqGUkg70l5viqXTFQ
	80VYpbLp3NEuRLeZ3JgcW+iSXSAV7UmxgpmEJBkByqFWxUBx8/Ddt0cXgWcCxD7KvkL+h/iyuqK
	kGOmazPmkjdtmIDXIRRVxBeD7HARa+6BhsdDzETYwOrpZOXSqI4pvu8JcmOXeR08Y7uKJQF1Z+E
	qON5XDAHt4cHvR4BDhfgzyZd8Y4Mg1RnJbgWwVNLHlhH+KID92czbAYhew0Sa/iR0sY73vtKHt1
	q7rqYmJN+OzYbTeMvINTGWeRyD4swIPmx89PnFH2YK26p4+VrLfqSSuB33R399TFlJHG1mAlVHW
	BYqHhezJ268HxgJT1wa4iTq4NAfPr3d2GRGGcl+8BQE086rOt+P3GgXnpJApuLRHiNPAQ93DXAm
	7uK64wBmyPkd+68myKagwPmYImIXwUB0VhQoJNT+jMN5s2DH/u/5ykPA6msH+fRviOFuQhLb+pX
	9h57zV2agHr1Os0cYzaruzBt5bAOAlAxZ6dvcPptAG/1CLo5MP6/6eoPK2lV9Iftu+Z7l2/LL99
	o5tkQ==
X-Received: by 2002:a05:620a:4008:b0:947:832b:5527 with SMTP id af79cd13be357-949ba9a967emr6303102185a.42.1796065864786;
        Mon, 30 Nov 2026 11:11:04 -0800 (PST)
Received: from [192.168.1.109] ([136.61.86.144])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2628693785a.16.2026.11.30.11.11.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 11:11:04 -0800 (PST)
Message-ID: <9fe3cdee-03a6-411f-9bdc-6885bc0ef7eb@gmail.com>
Date: Mon, 30 Nov 2026 14:11:03 -0500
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
Subject: Re: [PATCH v5 3/3] bundle-uri: do not die on unresolvable relative
 URIs
To: Aniket Gupta <aniketgupta3001@gmail.com>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com>
 <20261126115803.30015-1-aniketgupta3001@gmail.com>
 <20261126115803.30015-4-aniketgupta3001@gmail.com>
Content-Language: en-US
From: Derrick Stolee <stolee@gmail.com>
In-Reply-To: <20261126115803.30015-4-aniketgupta3001@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/26/2026 6:58 AM, Aniket Gupta wrote:

> diff --git a/t/t5558-clone-bundle-uri.sh b/t/t5558-clone-bundle-uri.sh
> index e86ed7d30c..e7a3e17775 100755
> --- a/t/t5558-clone-bundle-uri.sh
> +++ b/t/t5558-clone-bundle-uri.sh
> @@ -1351,6 +1351,22 @@ test_expect_success 'bundles advertised with empty URI' '
>  	test_grep ! "expected packfile" err
>  '
>  
> +test_expect_success 'bundles advertised with unresolvable relative URI' '
> +	git clone --no-local --mirror clone-from \
> +		"$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" &&
> +	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config uploadpack.advertiseBundleURIs true &&
> +	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.version 1 &&
> +	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.mode all &&
> +	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.bundle-1.uri ../../../../../../../../bundle.bdl &&
> +	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.bundle-1.creationToken 1 &&
> +
> +	git -c transfer.bundleURI=true clone \
> +		"$HTTPD_URL/smart/bad-relative-uri.git" target-bad-relative-uri 2>err &&
> +	test_grep "cannot strip one component off url" err &&
> +	test_grep ! "has no uri" err &&
> +	git -C target-bad-relative-uri fsck
> +'
> +
This is the new test in v5. LGTM.

Thanks,
-Stolee

