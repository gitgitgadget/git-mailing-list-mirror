Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983852;
	b=XBgA23lILZOQeG2xz8zlGR+AUN3aszYAxGyMKckiJYsjrwgXbaCRpTQEcHDDg/UEYQBA
	 8QJLh6rT2QZ2hHeQQ72lBBlkY7DrsRyOfa/4m2dQfL05nmrkU7THjqKKqfKUf8+Lsu6JS
	 kr2/iNFneGX459UkUVjrm2smA6fsSy6yZitzc0VGH4vMzA3yYkzP+adMHj0Ld0YKa70/j
	 /pXw0EZkfai+EYOqgq8wMu5P2gaiggVqfGtepD3JxqXpLTMWtUQyyAZuKcnzZi3cVwlmj
	 9+kU2mZGFbW/ualTN6/A2Ry6HNstUEcq7JrEipBMaWsB6hS5YS7QXvG8jyz84cFZILg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:Cc:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OUyD7I8A3Y7tIcVZICoun2oEbFVMilZCH8iLLwZIplY=;
	b=1VPk7dslW8VjbCn5sQnVu9ByqfyxlXtptGt2SuwgMOo3RVKPSCfKTcWtHEOQ+NbndCC9
	 22H/hLx7Jm/xT7QPIiYIMRg+GaXXZlOfAOn+DIvpc+JPbRaVk1vZT5iTpFHWgCY0jpOho
	 RodS2NpbCUApl/IGA6URGgF35fVNxlyoZiydO8A2448GzcbPE4/Gz/IhLchEF5crQAdTg
	 5wDwfDHXWfWJ9U/K7XwDAUh78InopFKEc2Y+7SIXVLaOrZ7rTs2NYCndtOibk2aSpXIBn
	 JQ57dhg6o4eqK9bdZWEatI/MGirmuciUiOJhNAi+n5dVm7EJ0RG8/JiMy11wVcqKL5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5NzmGXt;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C7A606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5NzmGXt
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso483926a91.2
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 02:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983852; x=1797588652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OUyD7I8A3Y7tIcVZICoun2oEbFVMilZCH8iLLwZIplY=;
        b=Q5NzmGXtbZfkcF4RHCJi5QTmucyOWxT1SQz3sGjw4vvTlhS/i7HSPoe2k7eFlPSCpy
         1eS9vrveDn0tGCIcp4KvqofxK+rU6b11fnIVgOMXcF/qRhnHWbZzVDwp364OpfNS7h+E
         FGXKTjE0A6cXZX83X27bSjYEGPx2899aXGxOkDVW+na7yDbx3kFew2nudWde9a1Ag1Ce
         nM2gkotR3GcwFlrb8uYGfftJr0aps6J9ecMvbueIA8UelWCbvH/AmsOwxOTmutM1BgT/
         0jRctByj80bdBVxYEHxDbgvRb/YUnZurZ478d+GMDqsYz4Fr/QgvmKYDB77R0Wo+Y3Rg
         Uy5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983852; x=1797588652;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUyD7I8A3Y7tIcVZICoun2oEbFVMilZCH8iLLwZIplY=;
        b=noWCVCwMvyvLNyAvfr5jxoIwfbccN8xwIfohKh4Bg/wxNoKPMbK6Wm32uj/7csz394
         /MaVXXBaYS9k5jkmUE0dmu6cLuvTbYi20bngQsdJU6/QbAyxwbLmkV1/NiZehtxUgBW6
         o6oVVWO1nDmZp+wqZ2tpHK6XgbNm9A4VRHkakU7YG8wiyGmXu2BxShdSMHblW6WWnjId
         5oMRAagmN4SqcHjz76+uYiS7yPQYo+P4PxgXYvN8KLCxkoixanWmTISFhGzsl+fZz3Bw
         HARtAiBjt6BpKJK+cMfnFEDmpxPObzJUGOEIgHXNc/0tlkPyCcotRqsD0/SaeJTXEXit
         fuuw==
X-Gm-Message-State: AB4q+uH28oGBB+IMv5Y+dNQ8XMjtNzz4HRmI4t9vV6I2hWhK542pu+ra
	CxyPlkoH1V7lCBO1bTzIRwPS1x6qRCPe3oYY2wr/JtfTH/5P5ypKgLtF1kIo/A==
X-Gm-Gg: AZFdTZccqInXsKvc6xq3Wm6QsAGrGI9jrSLYvstYgpSSAkoVGKh90bTgG1zX6UruuFe
	CTCKtlreNhjAY6M7cVuyaCMQsD6p6bHEdnDeWBJ1jffcnRN4z87R4+v0CkTUBPgzUxLAJpmx3kw
	EM1PUMYak2Ub4ro21qVbLIeaykinjLVFLexJL/qMjt8+1MaG1+FeYSh5BHnEHcPr2+vrVp/8p3M
	sBnVFoaV2LHXoTDj0SYRVgSVvjFj9RFz3MTSY7+JZJnYyVKeLCZiPJnyo3LwDGnZDlCu+R3E/EE
	7zEZl/TNjrdek3pn7X+EU2Pe8uAkyw1BsNXM2o+x0GbXQ+I+R4kBpscB1zjXmQxgxM7UI49fRiD
	sizk6+Nz7lgWFNEADLsxae6Rk7U9AZW1SPN8s/vZ2c7xJklsOKPXsavMBy0rXUsMdW+7QEiAJQx
	sxya9LR3whMOSqmdG9OyVIKrf/2i0d3FGgoUod5cYbKkJ/YE4alKwz5tzKXpJNU+16xaIGvOeNc
	5DsQCtSnQa+9/ORk9Vo5sMrLkuHC+qB4UeetrmQoBa+jDZmmev1ePQExkDKdr0bCBNUvy9yebHC
	G+ce4eY/uO6a+Y9UstH8eXlzLegp4iIojMc7PBUqFTA=
X-Received: by 2002:a17:90b:5903:b0:3ab:1e1c:837f with SMTP id 98e67ed59e1d1-3b8ba80de87mr1749038a91.47.1796983851767;
        Fri, 11 Dec 2026 02:10:51 -0800 (PST)
Received: from [192.168.1.34] ([103.215.237.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm2834467a91.13.2026.12.11.02.10.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:10:51 -0800 (PST)
Message-ID: <76329912-7dab-433d-8c6c-c38d6be2a162@gmail.com>
Date: Fri, 11 Dec 2026 15:40:49 +0530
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
Subject: Re: [PATCH v2 0/6] object-file: move logic related to the loose
 backend
To: Patrick Steinhardt <ps@pks.im>
References: <20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im>
 <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
Content-Language: en-US
Cc: git@vger.kernel.org
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 12:55, Patrick Steinhardt wrote:
> Changes in v2:
>    - Restore some comments.
>    - Drop some more unneeded headers.
>    - Link to v1: https://patch.msgid.link/20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im
>

Per the range-diff, I could confirm my v1 comments have been addressed 
and the current version looks good to me!

-- 
Sivaraam

