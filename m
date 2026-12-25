Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211530;
	b=4NSlDBNeLG3F5mSOgwyEkHXfYNF22drP1sOBTd/HUcnsu15ggZyaQscKXDjs2qpsBVTj
	 1ky6b0ipn1PyNYX3hO90bX/R1ZiKRd1YvxyelXO22icnb7zcpNfDgb5T2cv/UigHsNZLZ
	 S4V9nbzL2qvk1JbxG5tZq9LJua0vuXdsvy9ALXXHosDrZXIn6E0AZUQ+Yub4Ek9GHHC+c
	 ycMyTWx1Cg9jGjEve1y5DYR+NaWeAY+V1+jcpyznavldmPwMgUFI3XPqJDTXNNcbuD0vc
	 eSFXeZ08QK24JawpS9+yZq+dbTqU/6DK0c70kIfer8jEVRTKbKno3PrdEPBkDcgEH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bMHx5byij24OAZZzEz3JIceB2gJu6U8LbrhASMSmdmg=;
	b=DMw5LEQ9ghqM3SOZfWtixNclWDPomqIAjsxOU+2rf4CiDdRBXeZvN/YZTY8o9dmv15UT
	 5sN0L2PKd0Lz/YoPMWE+42sfqxS9kqfpVVNmWpzqcdzyQTUre/P6bUYTR1uqfkwkQ3izp
	 tRVpJSwAXul7Xtjy52Juf9d1yO1i1oJC+fMR2MxcosCq0d7nvNi9gfgD3qjt/5f1MVbJZ
	 W3rnVY50HI6f3zRHEYcQ4r1Oajkcy2XVAMY3oH/kNOdgK50GMyos7soPKk9AUpo16N+O0
	 IfIg8Q9a6MGnZyn4YJGdOU16dUugHc93fM2w5VYQwwTWwN7PsK2rXJiDyphWmOTRZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9MLa8AC;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1061B606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 15:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1061B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9MLa8AC
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f242854902so2404844b3a.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 07:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798211529; x=1798816329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bMHx5byij24OAZZzEz3JIceB2gJu6U8LbrhASMSmdmg=;
        b=J9MLa8AC0JaKCof4P444uqEpESFy/NE6XZg3Zt7de3V9ahThdZkY3Su3Ft0e3ws2N9
         Cq/KjbIZATONy/M2sfEJfdHeUlsz8IlItE1vqpRYCNLowRzuEj53Ydb6h14YSzxQlMPE
         u+t7HdhPsbQXEXCvzpzsUI34Aj2MGIwbI3bogfnsNO8BHDYuM4XQvKFlwee86U8dmLw5
         iW0DM1WTgTIsCNcV0FWUPXI1m4cuHm1ZTzH57ZzcDXhZE1CAuMOoolRaVKvI6Y1fJcv/
         sIi93Ik/zoBU5ROKj419G6JgWi5di+SFixgec0Pg3XDBbuwfrV+hQ3GFRnnGRbdMnjsd
         8OtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211529; x=1798816329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bMHx5byij24OAZZzEz3JIceB2gJu6U8LbrhASMSmdmg=;
        b=bR78aK6vvpa+cPr+O9XjAxeKiJ8+WD3sttubLsi1ddE3z8YUmgJVw3EUfT4FjUzLcO
         g67NFUteJQuN09cvSuGYeY6uzehPbvIx1GENYlUPa2PRAg+gfrr42b6itpHRB4OYiDDo
         kxAI1FnHQ1k+roG90W3CoYiDft+dOFH3ZCngWzfUiSSkpeKqBmlwnzs5BAZdxQmI9Sid
         xVATyAXo6PMutVGpcUlDZvatcvRXycT8E3A1ATocKHwYZrPwfkHoRo+DIf4fkzSkWC4q
         NLm5Fa8IdWje/QQcz7LaBZ7t+8zaOtAisreGiXRu2Zt4yi8tVPq3SXFqqoDHOsjgf5cD
         Jv7A==
X-Gm-Message-State: AB4q+uFXnGbkVu4dq3AhwB7hn+t2axLP4F6ug7mFYuOdWoiEAZ5CoUGH
	pk/6czh8kGHAtBCNa3EYHkAI8TgtL39Rp79A22LMP5UoaPsGwkkc0OkTA5pW1g==
X-Gm-Gg: AZFdTZdWxDidPkV3xTOyh2ZHyagIdobgJlHrYvNwOIXRnEdRpj5IhQzuNQs+bjs5HGh
	NFu37E8grkwDFycGzK1whxLWOArMrrzkuB0iJVcL8s7OX7zwGdzfUhMLFcYnfTv1e1X4M/L94ab
	KUu8tE+QjRwNuUWBXemB7gGSPXb5xHCIQ6qxSkKlpC8JQR8Y9PicMw2UcogKJpCVaFzSEHh2Zd4
	OtRpdONa6VGyWcNW3VQCgNyhmxnIF5UXRD/nA/1znEq8hfjZmbHoeobziL7K1Woqm0Sn2pgNFyj
	FcjyYpweDeYG1TN9ieFzxChPDTnXGqXIJ/XswUZDa/UqkN0qmJOw32l57qrfudNEkgBkPhgEk7U
	BcFArZvorsFQPgxuxMQwSP0L+OomjphZU6Y0f5EBYhsKqTrABVTu1q3dmJz9TX5vVvbp8vNwdHA
	uyHrXBeIzuqG8Za64Vehuf3l4a722kAdle4okf0OxIBSeLKcKA3bs7+kECAsDG9M6J9LpUa6tKq
	a/pO0q3c15Wslkp40LkCX6nZAe5EgF59fqEfOZuxGAcC5JWUJTsfj8ePNNPJysSbRsNMmUkixVj
	BzFyPgj7q4BtRQTmL8HNcet+91tn0CCeQAJcctoTWkqaM+0XsDORUjm2e4wgNZIaatDhwCvBtHy
	zVfdPFSiULHTQ8ZtAYGDV6YhNLkT/5RZgm34=
X-Received: by 2002:a05:6a00:f89:b0:8e2:6033:bae1 with SMTP id d2e1a72fcca58-8f274d7913fmr11294776b3a.28.1798211529343;
        Fri, 25 Dec 2026 07:12:09 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm15019108b3a.53.2026.12.25.07.12.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 07:12:08 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: Re: [PATCH v4 2/4] history: suggest --update-refs=head only if it can work
Date: Fri, 25 Dec 2026 20:42:03 +0530
Message-ID: <20261225151203.19639-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143616.96847-3-aniketgupta3001@gmail.com>
References: <20261219133346.87129-1-aniketgupta3001@gmail.com> <20261225143616.96847-1-aniketgupta3001@gmail.com> <20261225143616.96847-3-aniketgupta3001@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Im really sorry I mistakenly put head_mode_can_rewrite() between
resolve_squash_range() and its comment... I can fix this in the next
version
