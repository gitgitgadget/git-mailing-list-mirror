Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137136;
	b=k1tko3DU3eNPTkWWecBZ0ZPlIHWPhvy403EgBBgB7lEJU/vDI4I8EqTpHgl+wgQh1wuM
	 1bkfoGFAhC28f9OUR//yALWIhglwKjth1kCB7jjKkZAXN/X7G24YkpgRUO63TVH2gmn2Z
	 g9wEqK7PfT8tiZtvSbpRYosCkO4LnOrMj9jBiEeKOot5PgJKZ38/ID7JEQ6cSx7fdR4Iw
	 149cQfEK+CURSbcDb5r3DGSxcH/78+0wXS+enFsX+7mEveWsqF/zFnnjofQH4ifSZPmhe
	 JMfR4kxWdn613Gv3D7T7aMrZPCMVMkZw9/hiu430fxdAmPNrFZ4lKwMg0yt9e4rw+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6HNMkApjGgrRvcaHIKcjKE7LAhMTYksTgABe7YCyj58=;
	b=AQxjNEfEm8LG+T3FDhFC2HU+hlu5LuPrVIfi5OGq8A84Nqp+EIp3CSscb3R6e1UGsdrC
	 +NVRZBb0JtlLd1yenh45YLJObDzO4rebN+ioA16FHw++58ti3PBVuUSCLyx7KKHyV0xpX
	 OJ3i3EhI4t+Ja0mRBxtbw++KRYEGulye+x2CXWPXE+ari+JHKB0PjBBwFH4HqyOtglcQW
	 k32dSuhzQJDkm9gw3AzkZNURTED5kJM8nkOoK0BYPSUiXseGEHyPmG2gnf96KMOE0NLvz
	 WP02MZp+fYTQF0Z31yeZfc7BuqspsB+kI973qyALhV8K7Mv1Z6+0IdyKwY73DLBAmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgvfOh78;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1063606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 14:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1063606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgvfOh78
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so8004787f8f.3
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 06:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137134; x=1796741934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6HNMkApjGgrRvcaHIKcjKE7LAhMTYksTgABe7YCyj58=;
        b=sgvfOh78MGKDcKzfOkWV4Ljiib4AC9m6/2WSBupOiBEWxrYKsclO3uBJIl/8wqePWT
         j5hLjqL2f85zQTSTmqNAGtF9wOKnosGDE9heu6cQ54HThJ8UBH8xXeoZ5Vhrzk/gOywL
         kgM8WdrFo/BL23bMakD4xXasuLOc3RsnMIBHZZ5AJE7mb31yz+U6PP/LJosq3VTP2HMw
         bYa2Ia6IC03vkoxsAn+ZoyXdCFVdwgJ6sevjfjPTLDivdrjolycCYmZSUL75kbQewZIk
         EwTT/+BNynGClCfrMkuGNQfP1G0RZZjPfXIbX1NIUoVXhQufCrzO0rdd/+vtRuJqh7kG
         UuyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137134; x=1796741934;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6HNMkApjGgrRvcaHIKcjKE7LAhMTYksTgABe7YCyj58=;
        b=BjBUfKNr6nm54p/grneCsqV9F9Rd/4hIKTjjZqjUktysIBt0J0sUhK8G2K5Xc1GhxW
         q17TGPXa+0gc4rWbEt/Yhz7z9iHjM2kUmvQgbwq7JFjC2w8tkp+BzMS6+whBbLILqvJw
         X42Rw1bC30q6gT1NK7MY69Y7682ZYOzXQSQN0dKAXWCfuCQqZqtd2JPVjrICJLzMfEUZ
         MTOWuPvWGIsAzCv6Pnd28xROX1/HUHKISOUFdLhvN4TJnFmlUohRbX7onuVNqyAbeg7p
         ob95WCEzcYCZIxiwmUvIFXTU5u+a4BdsVnuph6tnGAuuiTLeIhAcItu7uIrXfsTq6guG
         0IKA==
X-Forwarded-Encrypted: i=1; AL+hErHe2E4nvwNnsvFcjRatmqUeoQfF/1vW0w206H9XTm6SPDa5bAOy/SJyriZM5Tc3+XvutSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TxGYObs92ST3zWgLU0kcUz55ekJJ3aaU1nTdllz/rzK1JbdJB
	en2tc01lvcWYbHMNegzCZ6Xs9CzBq9DPCw58gbVRL92G1atILJtllvkC
X-Gm-Gg: AZFdTZepceY161gYgOMhqkV6cZ/jDoWAymLUEUnBu0qYX5LkO8FoWXrEbNcKk8KrCuH
	dNOMWh8P8VmUD9fCURhpGiAMrB3bGsd8km5My4SA+ogX16yW7YkJQvwTmVV8w/rjkZZOCkSeX+W
	OcdDAwPI/AB9mhIlFrFggVLbLaU8vCbGkEsYJq42t4Zt/fdHANXYdyZla4jDrugVHOHpvrnFaBN
	Q/1aDYkxTnaKF9xEulKAdLNEnXDEfy9fIZgXIGIa5SgdNn2DqNe3dRhwGOsuyDuuIBmVJlG2PuZ
	Ti55V02cZmDvrMQ291XCRUaVaszA78AUvX4OS9YXzQgIfFO2NghiaG2JWFLak2NNr9ykkD4/uNG
	tsO9BZQvbuiaquSuWUPM8/1tJQ7uXAPK34WcoylqGOc1Us5x10GyfA1sOODw0xtjzN0Wp7kBddE
	VI12w+nsE/EtgJAjgJnKE3iGnuZ72fm9rFnGk3uiBQGgL1oy1VL+BJxThgsWs6auSj6DN2NDT0N
	VjSNXEOkUT20NZm8xTKE1A5fdzqyM5GJcvwtw/lHqIV6Q6FGaZB6tRKYGqb68Wpc+jycFdtZfVL
	LQKLqwS5k1UySfGpd0KRBH8gJsVBUPwDZxsP5ohnDKyT2M6OR9qNTFpD13EaZsB89kJLSOVpEw9
	YLSEZLA==
X-Received: by 2002:a05:6000:2c13:b0:498:7be6:8d69 with SMTP id ffacd0b85a97d-4abad6a1754mr71770803f8f.6.1796137133964;
        Tue, 01 Dec 2026 06:58:53 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm81951403f8f.24.2026.12.01.06.58.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:58:53 -0800 (PST)
Message-ID: <855cce59-9194-4097-8810-520443252072@gmail.com>
Date: Tue, 1 Dec 2026 14:58:50 +0000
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
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [PATCH v5 4/5] ref-filter: add %(currentworktree)
To: Jasper Mayone <me@jaspermayone.com>, git@vger.kernel.org
Cc: gitster@pobox.com, sunshine@sunshineco.com,
 kristofferhaugsbakk@fastmail.com, ben.knoble@gmail.com,
 haraldnordgren@gmail.com
References: <641e821d-ec7a-447c-8311-9cd395d9a5c5@gmail.com>
 <20261119151448.86546-1-me@jaspermayone.com>
Content-Language: en-US
From: Phillip Wood <phillip.wood123@gmail.com>
In-Reply-To: <20261119151448.86546-1-me@jaspermayone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jasper

Sorry for the slow reply

On 19/11/2026 15:14, Jasper Mayone wrote:
> Hi Phillip
> 
> On 16/11/2026 16:42, Phillip Wood wrote:
>> When I suggested %(currentworktree) I was imagining it would be a
>> boolean format like %(HEAD) (i.e. it would print '*' if the ref was
>> checked out in the current worktree).
> 
> Thank you for the review. Our emails crossed: Junio was against 5/5,
> because in a long branch list he wants the "+" next to the branch that
> his own worktree is bisecting, and I agreed to stop the series at 3/5
> [1]. 4/5 existed only for 5/5, so it is dropped too.

That makes sense. I'd misunderstood what was happening as I thought that 
we were printing "* (no branch, rebasing topic) + topic" on the same 
entry, but in fact "* (no branch, rebasing topic)" is printed with HEAD 
and "+ topic" is the entry for the branch so it makes sense to keep the "+"

Thanks

Phillip

> Your idea to extend %(HEAD) to branches that are being rebased or
> bisected is interesting. I will keep it, and your two points on the
> implementation, in mind if I come back to this later.
>
> [1] https://lore.kernel.org/git/20261116161553.56756-1-me@jaspermayone.com/
> 
> Thanks
> Jasper

