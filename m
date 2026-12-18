Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564442;
	b=dxaVV+jjOs1S7CaTUDOviU67t8j1cE8SQKqBVdoruRfMZRRaIiZ+YKSWRPZ0YSAzefKI
	 B5zlp7yNq6cKI7xaj6ldpH84/mRu8XR3gFeOvILIfTscCjnhpjbYSDXlkfnCp+4mbgzDo
	 C+0OTz+SwWrDS2XEmDGCpn+ksMR7oCorhBqnmJ2CdEBfo2Gvbtph8jdKtO6o9mXYGo7PT
	 jP9OHSzdt2wgjM1XlE2mvKu6OyxxjjCYTiKePNT753vAAMdzKwZMA44xLwYaXBAjQXtm1
	 IeU5jjlZoUfyAaxfFVECUAULoNJFERN22j3rn8WfyQHuzEj3eqq76JQ9VVbP2DoMwUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=86E6Yuwcnf4wuqvarmuQ7mnEeVFWaagodpCQniXFBpU=;
	b=NN901HslQszEozKtxrBUUbzesrUm16Plx9c4lmbI51ZK0KapFwGY5SYqCqshJMAhz25k
	 tK/zm8eMFm32ZQ5PXbQmr6tblev+cJZCv1OC5u45sZVs/G85v1L/skYOjvIbo+SuEADVG
	 gQ0I8hR0OppMl0YAu0dqbU2iWNVwMr+In7UqwoiaQHex0F2dBYq3+QFy5JVSvx+WP7guh
	 3Emhhueh1fTFQxfa+rdsln/YdWh1wKveDjpC445QfCHWGwxiAiWlUNfAuYLbZjKdGbsxh
	 slKiSxCUxDTt7qAt0cA0YJDFWmzEuoeCqzXXV2FB/UauoJvQx2Jnb+XhY4l82pbB4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrt1TAy4;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78CB606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A78CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrt1TAy4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so119121f8f.2
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 19:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564440; x=1798169240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=86E6Yuwcnf4wuqvarmuQ7mnEeVFWaagodpCQniXFBpU=;
        b=rrt1TAy4Tdt+Q7DLYCi/p+8bhSiRyDdhF5PpZ/lleXQHMiZFlVPv/4YhYEk8lL8ABe
         vWhraktHIPjICoA16euSezEaLFpSE0dZl2qpc48Q/UADBT86JNM+0UzSLJ3cP0vvZ9Uy
         e0gKI3rxy08yiF3v1qj4/S6UohFY9Z43UpDQ465WHG0U2qRQpqjBMMPDkQZ+sDrITAFc
         195HAyJNerIUcBZ0lTrNzLIuyq9qycKqvc3mp6ZD639zfo9aP4Yzq1I0COWTA4rvcN3n
         5usYI0+L0RJbzSmcuS/p7w0TVZ/J55Ov4TVI+ndhv1FIaklEt94Adzwz7eesZs4Lynuq
         g4aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564440; x=1798169240;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86E6Yuwcnf4wuqvarmuQ7mnEeVFWaagodpCQniXFBpU=;
        b=jnsLwb6nLER9uFX6aISVLAmiI3+eYhOtnQCSEfkWFq7LxmniR/zeSFsGCmXeVysvVz
         IoQ9nsyXORPuYbx7hd5Sa70gt6oMSkpNDGmeMKQB98ll2u4+xQN3vQ99iV5UtOrdcpSj
         2s7wfLvzSQvbtUxh3EbfgBsuSX/F68zVMfLgW4v6jJwydQ5AhujgKl69PWj7rejR4Hbq
         w/ck6217r/n5oMWd8jOS7fyEyy0GmcFz4ceZbZKw1F6wNZn09biPERP2CKYv3oaUY1pP
         EA0TKY/YsM5kBeCFChXW8xwXF1Sj+cdv0ogrVGN2WfIbI/oazhHpcYLj7rgn3Hzo+JDc
         xO0w==
X-Forwarded-Encrypted: i=1; AL+hErGJGmSz6eM7HzY3fp0pJcOyk2npsFSIdhr8ze1+k5zBRx8hHy2r6DCjxyLvOPAbjhb2bto=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8TIUByPCzJhKqlziHqolbKF4zTYHl2RswbHr1u0ZWVEV9Nb57
	/dwK2YXGBmFBizvN3cdXlsHvHOUvXX05EpLxkKV9kDCdHifdTe10P0wt
X-Gm-Gg: AZFdTZfO8WbxF/3PGyQ2Olrw3dRCRg+s3r5hZvRZUfaae5TRDAz+lgeAdIAx/HzeGND
	3a/6P9xcQU+E9ZTgx5+q/rE81bbLrFBOAmxKVUl54Mc5AWngqkAGa6Lz4UVedLbzk7p/KPSpx6N
	dMh6zIK1JvWs7GQY3ZbFNyf0zNW5ZNKcK9yjhWXFX1Lu1mF4lrILI4sUJnrxmWZ1AnkvZ1hr3CK
	q6hVSkU026TynbQJsBNgJNh3DnCCNNmcsaAWb17ysw7c6D7zfnMf0icdnQaBEIC2apOnkLQd2E2
	TRUXZr16NdTb63NY1vUbhN/NOSLlsmV9VeoW/1J2LlecGJ3D2r32hVhXpJo5VqkK1kVBda+zL49
	cIA8Qj+XoDLzEzzHZc9YUWFj7vzmuPVUGLCRiJ5Jpw8zC5PgGm5xWe0axYoJav3tNB7vV+X3sea
	8dO9ApQuZts4nnAk9u49LlEL8VgbHARD/MQcY3U8p73dDkqg5SqTtQIT7f1esK6uBoVVwgv/TUE
	rGOOZBT9IAr0heNQ2nd/YZkPylNKUBSMkF4vo+7IaOxjlUGWKMjp1hfLS8oxML2H09osqWebjlx
	z+HErFyukesJtZrJEETGJ+D7AY30alFfWRbgj9RW5FAhonhZ4WzMWxWAY6SA0vkG6m5cFNJDJXO
	gO4zVemfapL/eNNAA8lZJ
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr6542854f8f.52.1797564439887;
        Thu, 17 Dec 2026 19:27:19 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm16618230f8f.30.2026.12.17.19.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:27:19 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Patrick Steinhardt <ps@pks.im>,
	git@vger.kernel.org
Subject: Re: [PATCH v4 0/2] fetch: document that --prune-tags needs --force to update tags
Date: Fri, 18 Dec 2026 03:27:18 +0000
Message-ID: <20261218032718.2620880-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <xmqqwlp7qyft.fsf@gitster.g>
References: <cover.1797497491.git.orgads@gmail.com> <ayP4_h5Xfm-2gKv7@pks.im> <xmqqwlp7qyft.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Junio C Hamano <gitster@pobox.com> writes:

> Not just "respond", but these older iterations must be concluded by a
> discussion between the author and the reviewers to achieve a shared
> understanding on what the final iteration should look like, before a new
> iteration is sent.

You're right, sorry. I sent v4 and v5 before anyone had a chance to
reply. Please treat them as proposals. I won't send a v6 until you and
Patrick are happy with the shape of it.

To your v3 comments: I renamed the helper in 1/2, and added a note to
fetch.pruneTags that changed tags still need --force. v5 also has
Patrick's changes: the reworded commit message, the note moved to the
end, and a test for pruning with --force.

Does that look right to you both?

- Orgad
