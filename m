Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483220;
	b=ey10arOQDJT3j230Jk88Du16T0Gv3yxIOgHp4k3jMF3qX6Nw8IaT7ZGNxwhcRCFvNQvm
	 QOIlaJwjwz80uEWYDg2xHxPmPei1wSsRXDHj04Wmls2+2kYTrZkkhYceudJkYrAFzfYR5
	 WRKwlLOjm08Bg/7rC5/tygclcS0+jZaZmbnN9MwPiQmHhNF3jy0d1FIODJ0uIFHWlqfVU
	 o9mlrUPBgQbzgjf6fBmImWsdPyvDW+GtUQ0ZVfXKdZglVFtbhacfbH8eJUecbxr7fdky2
	 CR2GGYCaKg9t3M+Bj1eOLJnQUF49ErTD0SuED+O3otXerifg0mSH1/KloqHY7dekm0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PJcTXIs9jpH6Hx3PBoC3bJmAq5OM/TGSjulDwj4/AM4=;
	b=VaqqnzQnN/9Z4LoX86t2oldYbWwzcIpiTffDvHJOjN24iVUXW/Mwi+lbSTmSWXC5VZWm
	 lipn2dEtDgSTog1YHwBwtVhHQclYWMago6rBL9415EvB9x/h6QZNzGbCP2eNdqQ11p+5P
	 EjyheoG3VzNwviUmqIiwWr+MwgT9XYJYncmy8pni4NdffPPtiJtKLcx7+ZfMItk8NGeNm
	 NKypAVV+deRT+pRv9kVeti1xt9aLUzNZxXxK9tyiyDl2pd2MmzFDVvXJyVKzsl+DBnPA+
	 JSt18c6W5rzQtS3kymEch1S8MxTLXxHOXBTzmGYG7uWnmQBU6PxTls1tVnF+u0dwHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQ8GTgqo;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234A1606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQ8GTgqo
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-843cf077f10so2880271a34.1
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796483219; x=1797088019; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PJcTXIs9jpH6Hx3PBoC3bJmAq5OM/TGSjulDwj4/AM4=;
        b=pQ8GTgqoZNiAYsx8uq65ebDfBfLWpv9OaqzQi+tkahrWZDgX50PZ7FOJCfgi10yM9d
         v5MftfIGHsub8S+43NabA50YXXSh/tAjRXAsRXPd60xyTp+78WDX7BF61ItI+ib8BiPf
         J8y/CzqJ9ECncucJcya8SW1NIJ/K9ToxMVnFpdloaSetvOY9Q+RBRM7BMcIlj5uFy5iD
         om/9Plb0E9Vm6ZHeTjNVLiSo4Dzt+LZsR41PwgZt6EGiK1E9Sk+GAfZs5xRHpj/zzBcf
         vteUo629MQM4URdQv4UiiZcE0Z2Myybe+ek++8u0kE1rr/zSpO2dnfaDhDLNamBCikeX
         /fjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483219; x=1797088019;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJcTXIs9jpH6Hx3PBoC3bJmAq5OM/TGSjulDwj4/AM4=;
        b=FTSGCQ0W9xNoPn6iSD3tb2iN2BiZNb51gi5n9KGe+J/AhHs/EWwCJtW0XBV1/fMlAa
         vWFzJdwVmBJCDwa6reUdZ1aw2VODfYA8V9OW9njszZS7blnczuAzq3lpBvWHnOPqG25Y
         QMvuhIaKoZCdL0VStGDIw6y0A83v3iBvPf0ZlJx9xftdRdPOyLMbh4sHQbEn62sus8+7
         9b5gVYFzCUyDIYKa0uT6gPDKRoK5D8Tgx7kkf/5yyJC6zhe80q6ANr7MJYZppNi2bKgC
         oTbwUNNXz39vAfaxcLr3pSeC1pVM7dm+RZCcc0XBt52IbUMYmCXY8Xu7OgES+1PH0PZA
         0YUA==
X-Gm-Message-State: APuU4Z8xbF106DlRs9Px91wgaYz+UZrNpK0L4Spd/LDrpx4Dm/SHngsD
	h7MdN+S2ynqplKuwPg19C+er1iNL84oTA6MHHkZ4M0s+DA1FOqwa3uVaNLLww6ayxzs=
X-Gm-Gg: AZFdTZdqkhqZHcw6oSC4coqFHDfStXdEz0ObxSi8GBwL9nkOn5RaSuAHoyuapD5U1XO
	PnlJG6p7cX4GTqaGqxdn0mk5zy6zJCjDqaO9g7DPKbwcMN8937v6o7+ZjQsQ8Rw/0M30qKRyVG/
	++g61+r1Z6xx/7n8Ph7apfd7+ES/I2osm7J/vN/3yY2l1bQ3iigXKkjoEUShx/rVZ6kB1of1gjQ
	V712ErOdlXODmeB32GEUjsbY72sexE9RDYLjHf2jEpJi4hmfhPXgTsvvkSAC5zc2tFJlItpwC7y
	a7vCQFm5AcQskok2iFkPep7HLjjvQaVDBOTyXdDfnfNgRDvPIYN6AtHDFS+G80Ytll8mqVvi3WS
	7cfREGrYkIYPVQgtjw67JdGidfzAsZnA7bPlaVC7cvwFWhAd+laFs5v7RqfZTDJR1uK/mUSmtoQ
	cqyOGy++c5XoHeuLVPnA9iFPqqaZMemaC5y5OJkFU2h6DYYueC0hbDFaga1VDUdEpEYvKLIerp0
	v++QM4O1YGouzF9SC1h+qdwVZdu+zfIb/JEdgeP87QVgYoUPBZz3Z8gBdM2j7UYZw9ws15xggDD
	v0GcGSQpQxRgMcR6DqkDGhMmaDLeJP0Deg==
X-Received: by 2002:a05:6820:151a:b0:703:8835:5fd6 with SMTP id 006d021491bc7-71bf1abc6b8mr4976369eaf.13.1796483219015;
        Sat, 05 Dec 2026 07:06:59 -0800 (PST)
Received: from [127.0.0.1] ([52.165.103.180])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312e24sm5240056a34.17.2026.12.05.07.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:06:57 -0800 (PST)
Message-Id: <bb8225547fb67224a199137ff50a24720b4e506e.1796483214.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2253.v5.git.1796483214.gitgitgadget@gmail.com>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com>
	<pull.2253.v5.git.1796483214.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 05 Dec 2026 15:06:50 +0000
Subject: [PATCH v5 1/5] archive-tar: guard get_path_prefix against zero-length
 input
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Simon Richter <Simon.Richter@hogyros.de>,
    Aniket Gupta <aniketgupta3001@gmail.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

The `get_path_prefix()` function uses a `do ... while()` loop that
unconditionally decrements the `size_t` index variable before checking
the loop condition. When that variable is 0 on entry, the decrement
wraps to `SIZE_MAX`, and `path[SIZE_MAX]` is an out-of-bounds read.

The current caller (`write_tar_entry()`) only invokes this function when
`pathlen > sizeof(header.name)` i.e. when `pathlen` is at least 100.
Therefore, the bug is unreachable in practice.

However, the function's interface accepts arbitrary pathlen and maxlen
values, and a future caller or a maxlen of 0 could trigger the wrap, so
let's add a check for that.

Pointed out by Coverity.

Assisted-by: Claude Opus 4.6
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 archive-tar.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/archive-tar.c b/archive-tar.c
index a1c66024d4..2da6e55484 100644
--- a/archive-tar.c
+++ b/archive-tar.c
@@ -210,6 +210,8 @@ static size_t get_path_prefix(const char *path, size_t pathlen, size_t maxlen)
 		i--;
 	if (i > maxlen)
 		i = maxlen;
+	if (!i)
+		return 0;
 	do {
 		i--;
 	} while (i > 0 && path[i] != '/');
-- 
gitgitgadget

