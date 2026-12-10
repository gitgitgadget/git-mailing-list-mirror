Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910411;
	b=IWdlnH6ZdPiYm6oLwlqGVHOifniWIiLizbDY99BZCDhhO1xfUPceYBx+o5YRijMUePv8
	 AqBRmu72Sh0ZZ9wAhdQNDslZTls64fzEMOkmWk6xbsaincn1SVaU8mpdPn9U7QNPagv8s
	 JK6f2C18DhRRdXt8Ss4/k3nDJiiM3Z+OMnVsnfcBXazxpQoF9DMSDibkS4A8Xg+aMP/af
	 lIrdZCqwe/ON/DzI6JURB9CLIyeCZlcJNYSNOvOCxEicCiL5mpkMH1NcgKsijNz2PeBYl
	 VH4crubUdI2FdFgNjIrYIv9LfafXz31AFyCTz1ixNp9th86Pj9Zu2v1UoO4FYmTpm7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=8Rb24EgvxOnrTNXjRBq61TOjydwSGxIYmOxSLpEwaZA=;
	b=HEtnoYKRY8fnYXljaOnKviEgSZS/VFOt7MqI1awRQT9AwYZi+kiY4jBbZlppGd28RB4Y
	 CdDIG2nydaJZiY9HPcPjF51q5wg9itZ7pQa4pyyErImGCYYLXuTmBht6YsZxGuot9ogE9
	 l6WTfGtUQNzDqG9vf0V6nHiI1fz1TiZIb1Ey/t6WUflYcIE/Evkqiv5ZHR0ZuSKFyhqGP
	 Y3S61JEXbaWGOVNTwtYtomAJkaqdePndApBJLacV1f0dDLTL57cGY1avgqbLxKxpds8T0
	 2Mg/6hQBzILNYo4kFebrazrwGa0X8QngciMrvlI7GUGGQNY4tCWPHmIj8BXeRcc7EFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2wb1Yl2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AF9606A32D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AF9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2wb1Yl2
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d86f5328so18844127b3.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:46:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796910410; cv=none;
        d=google.com; s=arc-20260327;
        b=TfS0OVzU8E+OnzeddnDzFPNV2iK0SJtZwZU1WQM9ocebjzDTXCkQrQeoN/mhzUl1Lg
         nMXbz3WJiDglsmGI/12pUnem2uRMBicIPnyR4H3d3TrZ3w+MbMWRFJsggTrkIP6ehVF2
         fjbkD/PNznx7jskFvfpE//bttIsdAhpm710xeYoFtBjSJRIPoQd1mK9qYKCAREdG0pD7
         qRbS1PZFuf5L9qezYcrCdwCFmsdV71xwhAdfNndilIDK46Pn+7EH0A6stnhHMtMf22Bh
         +zzBIT3DRaa/uViSXJ2XhtAyEMQzSr3zJcPDsAIWHnOVcuSzgO52l8pRkS3Vceo8uzpQ
         n5Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8Rb24EgvxOnrTNXjRBq61TOjydwSGxIYmOxSLpEwaZA=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=FHGXnkUA+1aZk2wN0CTrG6iDZ3inEj8BTHWWNuqqaHCNSFAquogfaALtq1QjxDJU1R
         Cl2D+3nAQXHiIEpaeYi4Ll0gSml7aMsQ2MSD8DMfR/ruBF7cJB6raol8EahLepWOMZJ2
         29hAqMv7p+cNLabjeZLCyU0vMinL3j+2OkEMvxInlrFe0/tSSBLWRGPsGkPNHfewdBzx
         yqHc+5Im2CG9HG9jDvrqGeUbAICRP7wRj22g/ua9acPakqEOSsfn2sx4YC+mILdTFcvG
         FNIQrDk1BsWEBT8I86tX+XS1Td9BhE17jMX8P5+KO7u78DYid1TyIsmOZuA/eWkmTrOF
         cm6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910410; x=1797515210; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8Rb24EgvxOnrTNXjRBq61TOjydwSGxIYmOxSLpEwaZA=;
        b=t2wb1Yl2YlP94mU60IRR64Wfj0TMG4qoc+3ayzkhSo/W04vm9hPR451i0gpLi+9j26
         tn9y2OenrUj29qv7089mvRqX07uolIj+y7x7MyP7oIX/F3wn6NRz9I+cg+LRZcyccdww
         vNsy9nBjwZTOfs6FaYH+eo5mbUH+VF7ZJfUbcVLOAQhfVrmrXOIG9jzs2163wQ+49GoQ
         YLkoTVrlfz0Kf9J82z2sZz1vVT7tM4nH+XLffI/f+VjlXAlsCZJtx3ZLOiA4fLLWT0Fn
         oF33jtc7koUa1+HDIYUIFXNiPiSkGE4UfAMMs/8Lic20Pio1pub+MrE1eFl/ySGIj+58
         Yl1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910410; x=1797515210;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Rb24EgvxOnrTNXjRBq61TOjydwSGxIYmOxSLpEwaZA=;
        b=Sn2+B47YZDlJiXWvVriDA81Pnsuh0rxafQGCQf0GB60tVMP3TPLvnHQozt5pqqTZ+N
         t4PS6gdbdNdlEdyE9pkGiiJUxfVHvvsMKlMGIztqnbjgStuMs1E77QoGkZZ93+62AqBn
         zufZbTfx8uyoEIY/01JCsrh25P8dN3JafHD23B4DGy+giChRpuQPjd/IyLgbgHr0b0Ei
         8tRd0xOHsJJKZ0Srn2FbD7V0RUbzW895VRkGSO18vbBciLi7Nzc6hCoBGUxnJlw/JjtL
         TBLytUie4QwO7VNqYRohI/I55gvG4rjmGEQlY47Ng3OHQQMxOWBp7fixHiz8ZeDNbaSL
         sq9Q==
X-Gm-Message-State: APuU4Z/mndIqFfUTtQsaOd4M96XUM2N8oOLXXqWvc5Qym3n0hG3lnEFK
	5ahRODvUr3MiKy3RNOc/I6Z12KnhV3CLh4s8hfRV8iZlvJsNfb6cL7QYd6WKXcJ4JbNw7HgDZ6v
	uJergrwqAYvTSdl/V68o3wYgjb6tlz5S5eHo6CJY=
X-Gm-Gg: AZFdTZdif1POytDmUpYrNrFvJqrS8LUjYjXgRLhNB23lOaPd91jPyOTRh/1t3Bu3O2n
	68yFXCYQJ1E3n9ApkWW5PstTLT+KoRN7PHDzEu2ohxs7j6rhSMizpVKMejfQFBwqg+dTy4BhjBV
	8KiUiFnctnQARf/hqjmTn44kZw0y/YpsxY85S3Xl7dR0j2A07kJCK/uwQ9dngXzWO8qN0u5l8AT
	xiPxMRIdLMY1P5zjAY7uFvW2JlijYsdJXeg5oX8F6uBPGZEo9FKAYG5qRVZXmvxlrNO3MYVjidW
	UoQm4a5/RyQfYrI658DqAkR8NQn5BSMz9hq8SK6gb0Mvz1Y2BmBSO1VsYiVC5JwErwc3GpGhNGU
	9VYmqUuhMkftHZ2yaROZLxsXKpau8iHw5ZWHb
X-Received: by 2002:a05:690c:e690:b0:8b0:9f2c:cfa0 with SMTP id
 00721157ae682-8b735b824damr19047957b3.44.1796910410221; Thu, 10 Dec 2026
 05:46:50 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rezanur Rahman Tomal <tomal5085@gmail.com>
Date: Thu, 10 Dec 2026 19:46:38 +0600
X-Gm-Features: Aa3M54oBzxH9DtZyywSkXlx_V7Tk_8_b3kzOeYF1w6Jhgfj3A9l0d8lth-Ky7g0
Message-ID: <CAJViUnENuU0xPbtP9QeNfLa7XQX1r-vYb+5aHHULep3qxx0hEQ@mail.gmail.com>
Subject: Question about test coverage for git init object storage format precedence
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm studying Git's git init implementation and its tests, and I
noticed a possible test-coverage gap around object storage format
precedence.

The existing tests in t/t0001-init.sh cover several precedence
relationships, including:

--object-storage-format overriding GIT_OBJECT_STORAGE_FORMAT
GIT_OBJECT_STORAGE_FORMAT overriding
GIT_DEFAULT_OBJECT_STORAGE_FORMAT
The init.defaultObjectStorageFormat configuration setting

However, I couldn't find a test that directly checks whether an
explicit --object-storage-format option overrides
init.defaultObjectStorageFormat.

The documented precedence indicates that the command-line option
should take priority over the configuration setting.

Would adding a focused test for this specific combination be useful,
or do you think the existing tests already provide sufficient
coverage?

I'm not reporting a behavioral bug I'm trying to understand whether
this additional test would be worthwhile before preparing a patch.

Thanks!
