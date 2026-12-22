Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952418;
	b=hXeQfGoBannfw+OqGvp0Za8GOmhBsL/8KvbxsIg3po29I2Oyktoh8c4DUI8ISS4pCFqJ
	 UKLIHMl8CKa5yZDJrMXASz44Iw+00JDOOykYwgRm6cxWAkm1AX86FYukAXNRWIf+ZFQU+
	 cyNw3+ezQMRdxFDT9OZTS1hnzF0VyeyiV4ag7pbdPeBzyADyxzxTJABK7a0dr1rcRS9eY
	 8r+VnUmhKmUl4u9QpU6jL69jUPyiPRmDWSekjK1DvXoE979HG7BDlINqyXG+Iv2zGiGw1
	 ysQwmzjd2yjQpzcDqW0+B+EPDjb0MOD/DiY3CSOm074Agjufxg6YuNgg2/Xma4D5RnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XiMLN7EZSB0nFBesGbd8asHrKwJM30DK/msIbcBj0II=;
	b=vVjD/8NdmamWv3N1Gj7FU0O9UAPUtxHcCFeifhUDovsewQfdt/GXYM/Do9MYcac2rn19
	 NxTP6GRBcF6wmks0AIy7BI3BFzdLh3NAzFDpeKZfte1r9LjFBopDiO9DMyQC//OGB3Zqu
	 szT4f7fzki+GtZmwEFxmTGn9SZx1LSx6/vQs1M/3Ix9cJIPbo0Z/Q4xRosAPB5M/q+AiL
	 /mRrqCUllQNJzvhXAH/mcBrdMufVIJEoulU2TQV3JosvkUyHA/qyH3dKS6W6KbDeJQMzL
	 YG0xfwVWNYyd9i8d80c9jy9KAwtt/xkX8XQskxCA8KaK/zc0wpqp8xafPUB0TUM+Dew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thomasbachem.com;
	spf=pass smtp.mailfrom=thomasbachem.com;
	dkim=pass header.d=thomasbachem.com header.i=@thomasbachem.com header.a=rsa-sha256 header.s=google header.b=lEfRZsyE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC82606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=thomasbachem.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thomasbachem.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thomasbachem.com header.i=@thomasbachem.com header.a=rsa-sha256 header.s=google header.b=lEfRZsyE
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7d25a7276so7805607b3.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 07:13:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797952417; cv=none;
        d=google.com; s=arc-20260327;
        b=rVf8r5UYO2F0cAm8cypCIcCf/sY/OHqV3aDX9AOnhNiqOY/ZDObPl9qPtUDdL6u9BM
         8V3RUlndm71DAMq73grrem0SlBIJBNI73SWobgu9yZCrAzcixCdAJJzKURaiyrDaz/bg
         iUwxhNM0rUv3xAvJRfvwU5gsZxuq1bbzdcaww0UKswQMmGJAx25cbdrCUSa/dOvNoyQN
         9F9b/5OjL/EHygubMOQm+ikHBv4Wv8/GEK56fPXQ8bON/hIn4cpD+v5eR6ij/SNjTpx+
         izpRpSVZGblgD6jGljEAPYVDXD0aYagvOyJaA3Tv0BfOoqRGnFgusfIO1SDow5/qaVLK
         R+Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XiMLN7EZSB0nFBesGbd8asHrKwJM30DK/msIbcBj0II=;
        fh=FrhTZ+u4J9LJw3YY0SwBXGqsdFWHJ/FaA9fNXtKeY/4=;
        b=qrMr3g5BjJ8jIhoVQfqADRWLVIrSWBeA6TvPn9C0nIk7XtnaHTOsE9wZrEE77fe7HU
         gE7qXKo6EENGq8+dVLeDehKciVCUx5Qr4j6SSMY1EJUaSdAg7ucc671Mo0fKAIxafr9s
         UtTBjOaezZQmthLCJ0XIx0WEL59+j3p34kiheoHs6PkZe2Osl88HlRnLwFmlnOU87LZc
         B/GxKIPadbCH5/kPtgD/5SUwdrk1k+YxKbINsFWmDG9Gmspi1pv2g1QaYAVNYCldsKAt
         YRSECqNpnlmuxwB4qlcek1GJJpifvxxwqCo/vGwhsbetIyFUn5KEaEHUqNjgb9BCa9+M
         vd6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thomasbachem.com; s=google; t=1797952417; x=1798557217; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiMLN7EZSB0nFBesGbd8asHrKwJM30DK/msIbcBj0II=;
        b=lEfRZsyEoHEk2xiAvgXdwd41/xGbtULdxcPFp70Ja0x30rlX8bxjGCklTgtK3j7sHk
         rXVi1iVg3sSUYxYd6fScHxcgX0CuUnPxnS09DKJj+wW+YiRPp/heBqxmLYOTYu2Np1B1
         ybu4kVstPt3ibxlzykpl9nHy+r9hRh2hbOXo+VU+i58hZV4LXy9Ux4lpXIJud4mIEEg9
         M7zEiY8FyvjYlYDXKTAqnfsI+DbK/xHdGYaBlKUVCupyD7NypqFrXm+AjOnDmOihI9ig
         oCOuIjzafQkCuS3FMVMQGSwoSWMxkb3R+0GjcVEKGtuhGmRSmmDpnf5Oj9j4B3TNYApN
         8exw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952417; x=1798557217;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XiMLN7EZSB0nFBesGbd8asHrKwJM30DK/msIbcBj0II=;
        b=aJQVGT/iVZanBqulddyzx7S1373lndr1VX+sWQIWaHnmXlcZ1547RBYbbMfuTbanQe
         lW/t1pHCAiHAWA6LYcW24FzsRFzfHkh/byM8c80B/1VOYg+YcbnrdkgOV0H5pl6wSlSn
         tgaGYEs+KHvYtrG1aLDl1n3ovctuCn+CZIn5T7/aHYl64vYDkcrPgERMVJmuSGncX9bA
         1BJUu2/vF82ZvNWdkkygcQxGxzmnjKSeDB8q6o+kI/h+GRS/76OdOjCvf44pr8Gjpq6S
         m7wgrwz6FtdDCD17WvwP6NvO7cwpZ7Hf+VArHdco+l0mdjqZ/HUadG2zmPpC3zY4KxBP
         SWrg==
X-Gm-Message-State: AB4q+uEvMWb5s4jewwLpmaf8xw2SJ9S1/UrWXirGGMuCGzkKoaoeGYvx
	82ekkrOg0H/NkqE3D+iNoVEe9SBFrZ+LfVikgi9YyQf8i+w6EKs3c0hLYA6xcDqTolvVn9dfx6m
	S9r3e3cMhUo1YW2khB2MxQP07Yedj4PanFo0zQZ4vq0NmoGBqYtutDmUUwA==
X-Gm-Gg: AZFdTZcVCBHSwV8qe10G1Yi13ss6VJUn9wXUi1wp/5er3CqvUPBcsfx+meue8ExGSr4
	0VWJpHafUYuX95a0B/+CxMolmyJnU33xra45R5lZs8OPNVXZfYoj8cRO7/J5pLJR9XNiySaqUc5
	tqzJtKAaJp3QbZtEy0I6gCfz4fz+eW/EbCvkjmNmopXNvY7QyKs7jvUPd+aQSt/Bj9bmZVDHxlp
	Hg2XZzwcWcQGxorHGkr8sj8XgmnddButZwee9J6usSnMz5s7VHvFGtM8w3Q6yxNZXsJuXXscXJp
	Ku7WpGECciykvRgxCRn+4IpzGxj2vqoFL82I9qsDYc4ITSZeiDzFA8VLc6mhHP4nJVr6lUXhB8z
	u8QtcOvnN6Sdr4NOirf96NZOsRkeKifuoAl44epUNu1ssgU1OOfg1mF3Vd5soIEuHY7PQVyGsQA
	NlVekfyXFQoE5Ix3ZRrGtysqKhRBOwYidX9cRPipjzMcs6/Wc=
X-Received: by 2002:a05:690c:79e:b0:8ac:b167:4877 with SMTP id
 00721157ae682-8b919283570mr5327457b3.36.1797952416588; Tue, 22 Dec 2026
 07:13:36 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thomas Bachem <mail@thomasbachem.com>
Date: Tue, 22 Dec 2026 16:13:25 +0100
X-Gm-Features: Aa3M54rraAcn58DN7mpFUinuEKcl8vc-6t5VoNCWDeqPynuYwRzghno_8kgPuXw
Message-ID: <CAA0xjtrWiFmgrX17Tujck2+TXozG_Fp9FoauxOB1WMRcwArJHA@mail.gmail.com>
Subject: [BUG] git add more likely to fail during maintenance since 2.98.0
To: git@vger.kernel.org
Cc: Manthan Gupta <manthangupta109@gmail.com>, jltobler@gmail.com, 
	Patrick Steinhardt <ps@pks.im>, lists@haller-berlin.de, Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

Since 2.98.0, "git add" is much more likely to fail while "git
maintenance run" is running:

    error: unable to write file .git/objects/...: No such file or directory
    error: unable to migrate temporary objects
    fatal: failed to commit object transaction

To reproduce, in a new directory:

    git init -q repo && cd repo || exit 1
    while :; do git maintenance run --quiet; done &
    for i in $(seq 100)
    do
        mkdir $i && for j in $(seq 50); do echo $i-$j >$i/$j; done
        git add $i || echo "failed: $i"
    done
    kill $!

On my Mac, 46 of 500 calls failed with 2.98.0. Before e928a32355
(object-file: create ODB transaction temporary directory eagerly,
2026-11-18), 3 of 500 failed, with "unable to create temporary file"
instead. On Linux (GitHub Actions), it was 7 of 1000 and none of 1000
before, so it may take a few runs.

The maintenance loop only makes it easy to hit. Without it, a script
that adds and commits 50 new files 300 times still ran into it in 4 of
24 runs, with default settings. "git commit -a" and small fetches can
fail the same way. Nothing gets damaged, and the same command works on
the next try.

Since that commit, "git add" writes its objects to a temporary directory
(before, only with batched fsync). When it moves them to "objects/xx", a
repack or prune can remove that directory while it is empty, and nothing
recreates it. Manthan's patch for the same race in pushes [1] fixes
this, too. With it, none of 1800 calls failed on either system.

Manthan, do you plan to send a v2?

Thomas

[1] https://lore.kernel.org/git/20261216170706.15260-1-manthangupta109@gmail.com/
