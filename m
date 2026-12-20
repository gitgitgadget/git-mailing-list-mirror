Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800281;
	b=ULojE3jp8wowpCzMRxvtshoUt8Jc360+UTtGJsIn+3Agq1+IgO6KJcT/PJGB0pWoNGv9
	 /rtqQTh7my7U5FbrPQcbvjg1Vn1ny/S7CDr7gPuYtAq2nv/pKvjW76WKH52Nj5FRdF3gc
	 uXQ4M/MEkXSm11ByTjCo5HPgvP8Ei/W6fwESfBoOSSU0Sh8vpGqBllbp+DiOY6nn8lDGv
	 wIw9tZq3tUz0glIKntfMOJYLItcKskPVtgNnS3F4wjTcbpuCbsY6GA2N+KtZHxGBenjz9
	 o5U/DZR2bhDqsttAFUuQ/+6gY0xGaTi1Fq0oAab5LccdoYbXMOBG5G0/vsfaEtOev0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=sJGezMw9kiN0CiDR6JhOVRop7Z2jzOFWywZNk5wWH1Q=;
	b=HuZP+yh59Twa4FEez6hljL/hn/oSTSWcZJkxrSPnPbLA4v4H/Uz0wfH1OXOwZBmWdT/+
	 oApCu4PeYSUW458C/+LxDlT2Guv1cS5niZjtzxxJxQGiUL4HnjTT07nEDk5cabB7sRWGt
	 aHA8rebdY90AO6Zte+ljIfG3ZNFmL41tZOErklDUEqaG1cDEHOcncGGoIJ8HnVObxdnpu
	 vyIqZgE85f9xVmVaWBhY410MazXppeDCRQw3qOQa6I/PfBW95/xXknHnIgBESnchO0Tf9
	 JbhcdgDixcAf/RYMVhCRRxwKhnL28eX9c2XpvL42d7mjl7j997ETNeqMNw4rZlseSCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnMCb0E4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786DD606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnMCb0E4
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so2376156e0c.1
        for <git@vger.kernel.org>; Sun, 20 Dec 2026 12:58:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800280; cv=none;
        d=google.com; s=arc-20260327;
        b=AgMKCdVaDHqnd4zxJNNuLViB5xN9tvrsEWOJ8ypZ62ai0adWQ/qOBBQzkyX8Gs2Zs8
         d+9pNY1DBj3SQg4K6JvSpYrlDF6i6EhGktnun5rnQd/pYfEjkoCjoqyOQmp71IKd80oy
         VzKAaa1W8ImIKYKQKtwXBTDg9MP4kxwZWV5iOi+XtVDaNIRh9lsz5X0A1nBzkORghBYT
         umnzK+ity8cOIxqOOkd5d1vHnTwaooQ4JFqbTv6jKCUEYIL5dVdpE4sUusLTB4y17T2Q
         QwGl5FmSVZrEiECKEQbnDPmZQ+v0xpeK3NOtcNPNoGOcPmXZIU4/f/lTFu0k7ms9qwZj
         +rZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sJGezMw9kiN0CiDR6JhOVRop7Z2jzOFWywZNk5wWH1Q=;
        fh=1/3dtt18tXnIvB8syWQ2wTvDn6umrk66dlnjmb+I9bo=;
        b=Ps7mZYuJvYnxBUjbKWwCKzu3Rf3iH/qkdEQWKpd5TKhkmvlFasc2ZV/7vJ8SNHlbDS
         wNCyZh0YzJwmBkNkneHd5uFCbsI3aX/sTQo3qyRCnfoQUfAP3cJHWV71yrIYwNNSyKNj
         Pg0gWs5ZUpCOm3BTOL23Zf0d8JHtgua0yuSgyoosRSSz9fHYodglN0n+FgDgXxoY3Yxj
         aFGHARkJMis3FiamHWtPI8u5hntUQjww7LpD8WNIJ+oHqhaRCp3CFaxmYwrg51A6nXM0
         RGQPUPzdaFghDXGaQur429lClfn4zvgGN/joqDu0WyxfShR8mMIWQwNJgYTY155Tw2r+
         9kVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800280; x=1798405080; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJGezMw9kiN0CiDR6JhOVRop7Z2jzOFWywZNk5wWH1Q=;
        b=mnMCb0E4VwvomElE9l/J1PJvEYX4RxeLAvSpx323kcJR5YruwRS4AHgMBAxsEp/S/Z
         QF89B2cGSlGH9x+f4v6OmjEQNoIwX1I8zgoBYg6lkc5AmsJ2EKUcyCPYlMMoqXdImDBo
         +HQlUOi5keuJkNyxfvqmIOTard2GQ7eUwkYcR1KV/SbQQnRwxqV06o6zZvySJH2g/uvG
         xtmyP2GCq2W770Nh6I2g5bns9LqTCMhn9UmzGa/CkHSC6V3FDm145sfYQQfYz1ZXkRgL
         EpAgZO921fqmRi5Jvo/EDYwZnEpqT+xnIIeeaMDR3cg6joy66DAwYn3FNcL6Ajb9jin+
         Ks6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800280; x=1798405080;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sJGezMw9kiN0CiDR6JhOVRop7Z2jzOFWywZNk5wWH1Q=;
        b=FNTQfS/wSeIvZIGD18WjnVPqn14rC7LGzycrtIu4e6f6+qrNej9RbpQr6NOa8oV8ix
         SVkehQP2Y1meca0a2yutxneWFNc+R22Rn+zjtk6kRooMDYl/QC5JWADp9ZsKgJ0gL3OL
         Jcl/zp6+TpDz1cikh0Ir4RF0dkl/mKs2RQ5IQgaZ8mY+GDcBq7A4SuKAg/QrnK+ki/Bv
         hwq1vqQMdhZzRcYbF5IQzBKgKtaCXSUEgarUuZVxu9NuKccmmJV5A0C1dU0AuBOL7j4t
         ufHc5aGe6CAxurPYE4O7zLdtVPT1xVVUzm5QFWGaxwZMHYTB4z3Px4XriCkhYG3K0c0N
         oFdw==
X-Gm-Message-State: AB4q+uHFMa5XGS+erXUt+9aNif2zw1hYAWFrMtcUqBRKIOCjGFWD7/F7
	pw5Ythm145Pv0CikPSDCocKdQLICcDf6qpWsCokGyskN8SOiodcGp7Jy5F0YdMQ4/2qpmiynMXf
	ekixsdVuL7OPszaM+EepS44JRxKTYZ9vNi0+UPZ7iu4mQ
X-Gm-Gg: AZFdTZf4wW+bCsJXBpiJw5amCmAcbxMSl2NjTUZTZ/XwYhKJAEDLRywW8FwwBXGUaUn
	/UmfVmcIO+UZwLxEgRAaVkfNJGkPnbvf1k06Fwf7ZNtUeKykWEgtTrQR3fqnsimiIzFZPjjzdYP
	e2C4OBYgmkCAChgDdwT8j3pjF2ZcQzlyUsoukVPiaPXUE6bRux/mU+gvxKKl1m5Do36lvyzoQBl
	/z6BNjcIFbkS2N/eKCdO5huiiM1Q3HdBGeIra2bdKVHPHu3etitbOUKjBhZ9uYKXa4eWkEgYxXt
	wwcbfHH3KVTQ3AuLiu5kTD4SBP2Xu1s4QU+9LiQ2ui6wtkTqLD0BOrQWbAdE5eXCb71eRgQz1vD
	S+8+E8n9wZqHDzp9wzybSRonicIU2b6nF1U7RKIz3bkezNOi0kL6R+ytoVXDLYzcXejRT2VwufA
	XhAA==
X-Received: by 2002:a05:6122:3293:b0:5f0:4e69:57ef with SMTP id
 71dfb90a1353d-5f1d8930a5emr1471628e0c.8.1797800280500; Sun, 20 Dec 2026
 12:58:00 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALYV4wBg7Z23n8r_SSTXC-LUpUo_y0snMvF-3mnP2YaKw4q4bA@mail.gmail.com>
 <xmqqmrpzwvcc.fsf@gitster.g> <CALYV4wB7dZuQYTB9QhEEpmYszNeBq1kCNBS7pE5NNETH=C6b2g@mail.gmail.com>
 <CALYV4wDRZ6hQNtOAuQyzyQoMO_mKs1fkQLG2d9S8BZxN-st1rA@mail.gmail.com>
In-Reply-To: <CALYV4wDRZ6hQNtOAuQyzyQoMO_mKs1fkQLG2d9S8BZxN-st1rA@mail.gmail.com>
From: Arya Fardmanesh <aryafardmanesh.1383@gmail.com>
Date: Mon, 21 Dec 2026 00:27:48 +0330
X-Gm-Features: Aa3M54qjOWRJwU0g7uxA3n1qRgD8SBXjlZaryXPSMfB_GfPzRiGcqAVB4zUeIxA
Message-ID: <CALYV4wAa8zCEHYhJdJzwjEXZ9XfugoqRSiUvyaf-D3j_ng_32g@mail.gmail.com>
Subject: Re: [PATCH] imap-send: use ASN1_STRING_get_length() on OpenSSL 4.1+
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for letting me know, and sorry for the duplicate work.

I followed the link and saw that the other patch already addresses
the same issue. Please consider my patch withdrawn. This was my
first submission to the Git list, so I appreciate you taking the
time to point me to it and explain the formatting issue as well.

I will search the archive more carefully before starting future work.

Thanks again,
Arya
