Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595501;
	b=TM68BmpWX62uo3afiZ2U6ghmOnh95FUJQ/bMOdqO5bMDx92E/YQEYPlANicVcmHHrwhb
	 BrrW3Tsl/mIId/G+eWMzuPythk4GYjLyQjjIAN3KE5VPF7Ku6/IqmSddNN2Yhb1pt9bQ5
	 ie014gg3Hy5ZUTQ4NlRtBL6x/Pb99ucLnqoyEUKiqmZFgkcAzVnnqmhzpUKQEfyM8pcaQ
	 RfCIxvE7EtCg5EFB0X0JmAHzm+gp9m/EMbOyAr9FHpRbw8Ly9/QbYdczu7KBLCINXJMPB
	 MpNm1evy4y3msj0B/jexPyIMQBXcF3wUovlzckvinY4E8x3k4WikAVbkBQlI3267s6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Hg1oQRUf2291xGpitkJt4GUdl71lBiLWekwRn4a7ZQ=;
	b=TA7hPpeNIQO+Nhx9xbvJ1StDqYjvcGG1VDNvmuEKer7fCI5OUE20uxf8LLa1ONJWDXiH
	 EMYSuGkyD5DPfWIao7XV6hXQNjsP2iXc8O2eNJ0PgpPEbyhU6w3XvQi8Tm0CKn4ltxrnn
	 24Q9i0BBjMpmFW2aONSEWAwZLs2vpshGrcaVJ9uZEsqhXDEVcJfFLeqfh9UI0xwm9TyV8
	 WGkvN7J4W1IjE9z+DGX2QYs6kH9pL1Sh1nq+lu2mfo8YB3OQlxHyKd56fs+mvcJHmt2Lk
	 LvVO7k/MIPao5ZrqMPuChe+kNkIjZx6XETkaNWP1y48d72blGAXpzUHzS77ov9rdpxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFh5tMTJ;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA39606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 12:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFh5tMTJ
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so746724a12.2
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 04:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595501; x=1798200301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Hg1oQRUf2291xGpitkJt4GUdl71lBiLWekwRn4a7ZQ=;
        b=BFh5tMTJavukmRaQrndrIZ51IRwSguWNBu8Dmg2O8G39pBZICNeHFeRnZp90c3dkgi
         K8geahI4iWb8fUErfN4j79nUKmiOfp2o9hnNwn4kiPM+HmU4FBfI7W9QlWwF7xd5viEc
         Ln9cDCQ8eqMMDUtQIuA+KqwrRJ9mMvDkDYiKPVVo3XpkPOu8ss/sYHXF2cAwUOJd2vNO
         V40NgXjZBATLqxvpgAKRkSAWxNYJ1qbc54yIs+uV/xNzXZ0K5ixwRIqGpbD9vy9ibNjJ
         MPo+V/nr3Kamjl1y6QIwHrHcP6D1qYu0/EtgFFOuKygL6WTFoTD3RcUB0zNBfZP61KJ0
         2Fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595501; x=1798200301;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Hg1oQRUf2291xGpitkJt4GUdl71lBiLWekwRn4a7ZQ=;
        b=idLNsEPFO05iGODGsW4acr4g/rx8KEnjlYGQli6cnhDdPTikZCgvhgMHkWMDB4CWYc
         9DlSJyhSV8Icl041eLqbViaez8oy8tYLjah1laDXyLHJowRB4ZAdcgRljqdQkP31KSoU
         tIivCIxLpvEp7rZAZ4boNPaaBxRrAWlfxV7Z1ohKpnUEDUpAA12sBLOEoberEp2A4kHd
         ZTk6RWUBvDy/68sQYhyxjCLZBwvxNcOOxWfaOlzTSTy+a6rdXF3VsEEyENXcceB6RDdn
         oIgVRUJjQa2jlWunMHV5yvFG+t0YCnnq7pOx3Hyrd+PkBAugfMRu2l6Nz+FS6T9g9yFa
         MsXw==
X-Forwarded-Encrypted: i=1; AL+hErHZcPAUnncheKL1HUVEGQqiRNxwPjWPXscLD4yaZkrPEAOC8+l8SBy1py/RMWo3Uf+41JI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQJyZA31hvfPxRiEx6su/pbZl3m3yZ5dbNMeh+DCK6DNxJ2ezt
	BJl1u2FUMJs9I2GL1ExTkW6h7QIXw5FHlEqoL+WJHzes9G/A0diKCbVt
X-Gm-Gg: AZFdTZf/qjtiQYHIKCUgRBMw8k7EEDkho3nwxXc3RVswvjm0mlx2yFdQTsQ0Ijjbj2/
	/W+rRSG3iUXdMiX+/VRApag7gSpWdqj1PZpdN3OwSVVRIY3jIXenvxj3ryal9G6Flx8qno4NqHk
	jL1N5z8pd1OLjDtOKIrOOKgUNAtMdYi7MRK9x9lG8dnl1Xwc4BQVhj6+1V+NgBbirWybDaOM2dg
	f1YhkGgNpH95ITwmbDR9+JgoM4FrTfLknvJ9NAoDprfBRCpM9ImNFq0csWmmToC5f3IOgolyy4Q
	9545v4DyLuyUpdLaeDQt+yfVTAEFxaOMoCogFSxqh6UhrF+MsQzeRSJ9l2D5q6dyfjFvuaWppyL
	dzirKQTCYFQMhxxdsWCBA19sLoyAUTz4jlUrh6JyT+0LD0CXykyBHxyZK5G0z8hq28LIrF043aw
	9768AkuI4SaUpmzROjtt29tanXhWsZ2CKczO01vIQ66HXbvXOjy+3M7yCGUJ6spxk39pEr6nR9B
	iMPYZqIQpsWaBN61+AJOIY06CLlwJVJyHvIg2eAdmO5RYf0RbogtDm1GHG1shZ3CTCEW28FXY/G
	9nY5HOGgGFI6DmaSdIdydd4jtkAwprkrAUrlb4hsxSoSQUKAKYsWdKvujGsPHdQjOJbWzoyXnCk
	DHxehiwpQIH7bpbajqakWrLxqlJokGjcvDnR76nzXfCPdcFJk8dQ=
X-Received: by 2002:a05:6372:4584:b0:42a:1a1e:7c96 with SMTP id adf61e73a8af0-42a1a1e7e2emr5360551637.9.1797595500511;
        Fri, 18 Dec 2026 04:05:00 -0800 (PST)
Received: from ?IPV6:2406:7400:12b:ddd7:8d48:9ce3:3460:8b42? ([2406:7400:12b:ddd7:8d48:9ce3:3460:8b42])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm8651760a12.7.2026.12.18.04.04.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:05:00 -0800 (PST)
Message-ID: <93d7a7e9-0b25-456f-9f7d-7ced5d5185b0@gmail.com>
Date: Fri, 18 Dec 2026 17:34:55 +0530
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
Subject: Re: [PATCH v4] pack-objects: handle missing objects when excluding
 promisor objects
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Zoghalchali <daniel@latchkey.dev>, git@vger.kernel.org,
 "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>,
 Junio C Hamano <gitster@pobox.com>,
 Alessio Attilio <attilio.alessio@protonmail.com>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
 <20261214-b4-pks-pack-objects-repack-links-with-missing-objects-v4-1-da40a079ad3f@pks.im>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261214-b4-pks-pack-objects-repack-links-with-missing-objects-v4-1-da40a079ad3f@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> 
> Changes in v4:
>    - Detect corrupt objects.
>    - Improve test setup.
>    - Link to v3: https://patch.msgid.link/20261207-b4-pks-pack-objects-repack-links-with-missing-objects-v3-1-24e4fda3fa90@pks.im
>

The changes in this version look good to me!

--
Sivaraam

