Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670046;
	b=m2EHwOCf3VqauiDfNqUPMqMxh+9qd+YVayXiVBjUEQJgB2jQNuWa5A8ChLYKac38crgG
	 rAm6N+gPc30n90DXgFSTOsK7T9v+53yD3u8F/k17FIaf8E8L2kB1QJWl+Fs1yjpTCOUP1
	 ZtjRyJIJSSUnBAR8yePq7CK/RKbtFXOEVAm0BVX/oFJSdk5HLSieZkBnIY0ejFtPeFKzq
	 NoaErIQu9kWURTSn3epPJpwSaoUtVUk2Ey8vuLhtAyihQXLilgWVZWXHxo841QgPz63EK
	 0HnYYwXjKXyyfVJ5yRBvb4CJYzi1KOn4KE40YMGGcLQ30FSClYSmSyTEJ+3FAXxb8Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L5SUxylsCVpSP58Mgria6Teb2KReD/6ISmUswT76xco=;
	b=NYY0e8Lo1IepObTHyeh3L6OWsXe+wDtZDgtMVWAbbjPEqpoMyJjbsVclyzrhoKlesw1r
	 jX8cMmk9+ou87I18BwRKaCss3NQifmibfFbj4B8/suZLNUnQRy02YQ0SHs9bLp2SKGcvO
	 fAiYQz7qUjyro8jAzKnAPMnw+ZLZpfrbDIt/P91eq5VjNfgFL9LjzIg0GS0opt2n0R1Xh
	 7pLOt9LTLDfeSMaZ/5MfPsTiNv2RpR4IIZ/XhM5TEvMVsAJi9AXIghJHrwW5tAWXUSho/
	 qSNoHFpOBv5r36SXO3ZlbeE862I3oX2FzuKVJnU6QtOmgFNkyGkz4Tyf3vkFQa21ItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yet5Rzqx;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337A6606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yet5Rzqx
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3808870f8f.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670044; x=1797274844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5SUxylsCVpSP58Mgria6Teb2KReD/6ISmUswT76xco=;
        b=Yet5Rzqxhet3G/kb/NXy5Xtyt0l1zEOWMDtQjvYE7Hu0Bub7vnqpyDRDVRdIVF/KD6
         eiLAHV5JQrvMiP4lLe/h20cQiGQRb4b+g4foPWg0wP1oRO456nc+0+K82fVIl28qWZwP
         e/qv00hHyu7myYoCHJIrYgl8Uq7GZ/dS4hhg98e3HyMHB3FBEvYdgZO0Qvl46EDc3uR9
         w7TOTDABQG2xNO20XYW6xs6weXqdkp/wwLE5pcXFvpK/z0VY3vuUi8uPYzEomYBfzlng
         PfUA0nkg2XBgPhBh8BoN3UGcP7GO+jHlNYI4DuZ/EsYX0VBI2LTDSxXenK0NY9oGSyvt
         VDsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670044; x=1797274844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5SUxylsCVpSP58Mgria6Teb2KReD/6ISmUswT76xco=;
        b=SEGjLK8T1tIiiob7jyydnoZT8XrM/SrJ8DxpSey0L5Fhv9XWFPrckvamQrDZTZ2X0v
         kn1XQUCtu0ftGxSCLFC+bKy1Dd/wa9wHOOpHGVFq8Ajlv3rUDzKficSjwN+SzqU+910M
         3Qo3LCcIRZL10TIIrkgCgUlOYj2+7nwkIy2s0yr6PeTiJvG54arxz0gM2Sy9mWM7q2ib
         19sFNALe/bYa2XB4gPq+46yGdJq9buJazy5mGDIefvTA6WBhU4AyJNOcFZVro6B2Sgf1
         zFa0lKhEfHcJqj9l5M9G8YTxWJRgnOdCtRgZYegV9K0MXN68IGKKSQwJgTmEktcMDGTi
         O/Ag==
X-Gm-Message-State: AB4q+uGXOgj+lpd4LX16bC0o7kVDaYFBY1HCaZb53C9h+REkvtFWVBc5
	7Pl7LfL8mGUs3jVBjpTki5yvX0M7YKJ9WMDWJziIsmEMPg86AkYRgU4D515RrA==
X-Gm-Gg: AZFdTZfhOxaEJZpnLSFHLLTvTfg5sKTGlsHEBWTndHrMZBTjDvZlGAxsMIVmrMd2QGx
	gq293OUDnRZ7M7AUN3fksMTwYgmKBje3ThrSAEI9675ee4Yq+lsb3O48jREZN3gO2vkBxe7glOl
	AUgNjUTvEc5d3JL8WxautDuTKqV4+N0rh4tKmU372i7wakgU9kCQmDM6O5m7RV9aB7id1ALt54n
	lhXtnQdIwIyjea6B8zD7BDZIJiHjx0eyYTXxgApZpBV7VIDHl630OZP6bhyeLXDkaIykFojtv9p
	+mLziiwW7v0KFRjKM1xwlURd2OUsOXGuz1JB1ThzuMLW1U798wePCTUZB74x3mqNaWFSUFp6Rqr
	/Dd7Oznm/f4UHE9/+aoEaiMfDJ+Ms1+yraj1KZlqg1x0VJPES0GYPtiNl5D31rA5UtJDbjx3Muo
	7omimSB2mHiSRxattorKyJcJMrlkLJtG0fBhpXU44nIIMLBf/uNoTQM6qwM1vSjGNDk2nAQQsBl
	TuRM4N+QlOBS+zBdN1WSx8YDetNGBQGpO+5s0bXSfNgg+Gd+Bv/nLw/lDRBzIJT+nDzXoJuLuX0
	VATyQk0OtRwRaGrNXHvteTvVSGfkCzmvLS/G0CMjaEHhvlp2Dj++ZwszhIXdsv86BmqH6us=
X-Received: by 2002:a05:6000:2b89:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4d1ec16d4e5mr15960411f8f.46.1796670044412;
        Mon, 07 Dec 2026 11:00:44 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm26361302f8f.11.2026.12.07.11.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:00:43 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>
Cc: Patrick Steinhardt <ps@pks.im>,
	Alessio Attilio <attilio.alessio@protonmail.com>,
	Kristofer Karlsson <krka@spotify.com>,
	Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: Re: t1600 long test seems to have been broken for quite some time
Date: Mon,  7 Dec 2026 20:00:38 +0100
Message-ID: <20261207190039.31016-1-gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xmqqy0a144vz.fsf@gitster.g>
References: <xmqqy0a144vz.fsf@gitster.g>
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

On Mon, Dec 07, 2026 at 10:06:08PM +0900, Junio C Hamano wrote:
> When t1600-index.sh is run with GIT_TEST_LONG=true set, it fails with
> some tests.

Sorry about that, the breakage comes from my topic. I reproduced it
here on master (d33fd98df5), Linux x86-64. Tests 13, 14 and 15 all
fail the same way, with "fatal: malformed mode in tree entry" instead
of the expected message.

The cause is the one Kristofer described in the other thread. Before
ep/tree-walk-size-t the tree size was truncated, and that hid the
problem. Now the walker sees the whole entry, but the length of the
name is still decoded into an "unsigned int" in decode_tree_entry()
and then kept in the "int" pathlen of struct name_entry. A name of
2^32 - 2 bytes ends up with a length of -2, and update_tree_entry()
steps into the middle of the name.

> I have no time to chase this down before tagging -rc1, so I'll leave it
> broken for now X-<.  Help is appreciated.

As Patrick said, Alessio's v2 [1] fixes it. With it applied on top of
master, test 13 passes again and gives the expected "index entry path
is too long (4294967298 bytes)". I could not finish 14 and 15 because
my VM ran out of memory.

I am happy to review or test Alessio's next version.

[1] https://lore.kernel.org/git/pull.2514.v2.git.git.1796221514213.gitgitgadget@gmail.com/

Thanks,
Elia
