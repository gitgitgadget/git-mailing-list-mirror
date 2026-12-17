Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489427;
	b=tWA4CfgEYuyYNuNhHRFghHM8Hl07I5UTpI0i9799mjBKGhK0glO2oUmB+fa8xXWrkhk8
	 tzt7Y3R70uH4lfxb7TQmH0IiLrtSKkac1bofRIveqmVuf3ZoX/YcdfekqoYWGcWcmwSd4
	 siK+SzkPvFw8Inh4CrgIe6+Hz9cYXm9kCKO94/zxweCDtgAq/PLvzuRo0LhOWlWaPc1iQ
	 VF3ly9BsqOLHrulIQIGyVcW4I0RTakPPMxJTeG6a2u75bLPunLit9j9jC+RJpbKVkuZtg
	 0yPlrXxzAYefvod25TtgCGyezXWdxyNR8Hc89+BG1u3eyWO8T+/XcZCLR3Th4fN6ZmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=LEHWvIuZoegkQxs0gHF1k8pa4mTFT39bXCQYtoiXHPM=;
	b=HdFRXLeVpNDu2YmbQ0vrg4MZUfkrNJtyNGBSIQnJXlc5aD82Y18+bohV1DWCUVV+Rqsj
	 sPETR7Fw/YONLWwPsWHLUTbCtu+sqZ7BfFHuBgvB4tQzS0qG4C31/EwS0tweHWx/roB3r
	 i6sHaV+xDbF/EC4jhPlv6l8SpfXLT3w6ispW/ujZ355hggDWvgKZ57iVWpwukJNZOEkyE
	 xaAsikbAre7Uu34kaW0ykCXkQ+z/ObReGDL3m3PxtZhRVDn6Pk2NkoaSCznnKEt/lFj6o
	 aWBnyRqNsPNpIyz2t2wGq40BwP6GKJijxKvbhSM1nCVSC9UpUaAVL8qyy8MIyXfqnEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmGS312V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B5B606A321
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 06:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B5B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmGS312V
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-451a49abd8aso242621fac.3
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:37:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797489425; cv=none;
        d=google.com; s=arc-20260327;
        b=KFz3rjm+vHBnaZTU3xklbgEPzCITQZz7/vbpCRj1dNhlQAIwNHQ7GZj8t5p7HdEfmW
         3YWSBQoieIRRiyzXXyD/7nCqmbHnNL+pn07vXWZvzc8U1EKnk10V9qXhbx+APC1m0IVt
         Hdd3Oa93wpfOjRa297mhDnfz1wFAUVNjN+Tw/PrIWDOxA04RdE4LINuZFO5TvlAfxrOv
         V/UV5yorhx9cmEsofny142a7G1xLm6imelN5E1h6dprubkkfdzn10AbO8om6kJ9cS1WP
         fXxvKJvoGV8tlKxbi5SVYCURnKYZHgMDRWJREV6vamDifsLFY8BHSHb5LoYMmVdIPErt
         24ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=LEHWvIuZoegkQxs0gHF1k8pa4mTFT39bXCQYtoiXHPM=;
        fh=mKKDE1BltftIrVGBfZkLs5NTy7eSiPHLeuQL/NjyPzM=;
        b=rHKZabzjRXifudjORu5S2Y4GMuz2YZwztwztuL2sQB/V1Ong8kQCH1wZBYm2J1K/Ke
         9O2BdxUNqe4kCBcUlJr3yoy9FwPLfNha7EPvl9RWtIxaH0HJzsAk+xQ0FLY9qEUcybtU
         77HYJzt1J594lOspB23NaMpU9mJJ7yeFNoKBRq/Gzo3PQGF6Qq4s6rkhEwxl5mUhFoNy
         4Zu9aBh+Ow7/Bja5zYLTCBFg/9WRrKihbCLrGvAVbdXb7MIaeyqdQuiYNT/PI777jty9
         Vbzi9Ckzy6Mf7hHbdZGc78slos+EGKsDl5e0FJ3lX004rpzmtdjhm/YzX0DQHwBH5Ed5
         B6xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489425; x=1798094225; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEHWvIuZoegkQxs0gHF1k8pa4mTFT39bXCQYtoiXHPM=;
        b=EmGS312VvG2UpBqg1qiooixYPmWZHmLG2IcQ8WB6hsCykuwsaCNog8LQgsR9MPT39Z
         Swwgf5YnuwcvAIcdWXlUiVUkC8o2kbfFpnxteu+48yXoszUxfAFw4tqyPnjsoHmAEDxt
         lbGcIUfGe1LdBIJhFRPmfxuQZL92taV+7F8d2HohE4IrcsYAY9rLbFq1RpZkiIj5YK+C
         lj9p95Zv+rFfmtpdoWD5g+DnQxYmcT4gjsLcJ7yUTwkZJrqXbLJ3u0sbWzzPRSuwSMW5
         Wj40ueb4/pOe1hJyVTGAtv50rYBc9rFNUFYFPyj+UhUiU1bfI7yaFKIYTYl0LEzr2TPT
         +yaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489425; x=1798094225;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LEHWvIuZoegkQxs0gHF1k8pa4mTFT39bXCQYtoiXHPM=;
        b=cZKGnrIoC8vr4UVZE3666L5fW0PMn3fYithfHzu89YVLMENgGIV2tYabLaq/2l1MXE
         kQk6Cp8rR9ZTZdmlo2m5mgnVJrmXEoZr6PlBMzLcledE2GI6lNpMQbgYHKbkvrmttJvs
         lRjU2lUI2Fp2wnMH4hXP8AHOH4yWyfeaA83JvWkxhxoEsx3cvGCDnmRzxSXtrmoR8hrp
         k4NJ0q36h8AAH2hbuT/XGNwjaHsHm3ECjc/AXJF+lXpv6Im7IjXZOmXoBEl4FYg1amwY
         umH8uX6j3SHewo95afb8fbd9t9VU38LTTbmeexheROQzuydEl9ix/ql44w1KayddHazD
         KjPA==
X-Gm-Message-State: AB4q+uH85LlFDArcce7J7reXPoOtoCS5p/s1tddS1gWBejTpVeHX3ufl
	tWajaV7dV35rOqQbkIxC/FteqkRrKBIvxifUsUkWrpvanLnLiROQqI8deI0FMUoWEM1qzOObYWA
	c6Qh4l06sqjOGyUfjkY/DX8GUwACqQ2aPo3Yf
X-Gm-Gg: AZFdTZdOGp1JF2fyvbeSNkzl+MZ1RzHOi0t0TncD0zrL4pY0sP4zEBqomE4dHFt2Aoh
	m0goPv5hbi05CJMPqyaeh0GxGBqAYBbvIgH5mYeldtCpCCLr7tYhiuVbKf1fHA3BHRoUo9++EkL
	zHD1ECJ87UZCZ2KcWlK+V7/E1srZ53OOcDktsDNTql/Aq/DSIroBmZL72MJbUfytxhzY1n7vZ8A
	ee6p+I/LUOzIMZtYiYEBXqcIrtkEJQwMoRw9ED4zuntz5yS0s9jNdY/o8fl9oZBoQROrepKe/iw
	YnfJfxQ6/bzUJGEaXyeM0PbcRQtkjTDnzp3PWEovAbcRhW9pOSvxUcuhL8XMgjPIwMI2zwxM2Nn
	ubIj2fWkap8R1WUTJVK/B6lu42shmk6Tqt1u//P4FP+6kXCnghjssllbUUDHfvVv7k4e0Tg6/Rb
	j2CrJVozau11YgpQ==
X-Received: by 2002:a05:6870:3190:b0:493:533e:ac47 with SMTP id
 586e51a60fabf-50c8d84ce1cmr478476fac.40.1797489425369; Wed, 16 Dec 2026
 22:37:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:37:04 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Wed, 16 Dec 2026 22:37:04 -0800
X-Gm-Features: Aa3M54os_rL7VTZmBuEOuy-38hqFZzxQ4J1L4Do3vuUomCNXZpZFGBiu8Cc1Yqc
Message-ID: <CAFsHQ-aCKKgwamS4mUhAf29syWXS79VU7HGj8ppy5FZ+uqSYCQ@mail.gmail.com>
Subject: [PATCH RESEND v2 1/2] ls-files: use the advice API for --error-unmatch
To: git@vger.kernel.org
Cc: gitster@pobox.com
Content-Type: multipart/mixed; boundary="000000000000afe9f20662ce9ef4"

--000000000000afe9f20662ce9ef4
Content-Type: text/plain; charset="UTF-8"

When a pathspec fails to match, "git ls-files --error-unmatch" prints
a hint directly to stderr, even with "git --no-advice".

Use advice_enabled() and advise() to give the hint the usual prefix
and let callers turn it off with advice.lsFilesErrorUnmatch or the
global advice controls. Keep the error and exit status unchanged.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
My mailer wrapped long lines in v2. This is the same series with
the diffs sent as inline text/x-patch parts.

The advice API change comes first in v2. Patch 2/2 adjusts the error
and hint to the listing, as Junio suggested.

Review: https://lore.kernel.org/git/xmqq7bh8yen0.fsf@gitster.g/

 Documentation/config/advice.adoc  | 3 +++
 advice.c                          | 1 +
 advice.h                          | 1 +
 builtin/ls-files.c                | 4 +++-
 t/t3005-ls-files-relative.sh      | 4 ++--
 t/t3020-ls-files-error-unmatch.sh | 9 +++++++++
 6 files changed, 19 insertions(+), 3 deletions(-)

--000000000000afe9f20662ce9ef4
Content-Type: text/x-patch; charset="UTF-8"; 
	name="v2-0001-ls-files-use-the-advice-API-for-error-unmatch.patch"
Content-Disposition: attachment; 
	filename="v2-0001-ls-files-use-the-advice-API-for-error-unmatch.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: ba9fcf3f33293370_0.1

ZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vY29uZmlnL2FkdmljZS5hZG9jIGIvRG9jdW1lbnRh
dGlvbi9jb25maWcvYWR2aWNlLmFkb2MKaW5kZXggODFmODBhOTI3NC4uZGE2ZTE5YTlkMSAxMDA2
NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi9jb25maWcvYWR2aWNlLmFkb2MKKysrIGIvRG9jdW1lbnRh
dGlvbi9jb25maWcvYWR2aWNlLmFkb2MKQEAgLTY3LDQgKzY3LDcgQEAgYWxsIGFkdmljZSBtZXNz
YWdlcy4KIAkJc3lzdGVtIHVzZXJuYW1lIGFuZCBkb21haW4gbmFtZSwgdG8gdGVsbCB0aGUgdXNl
ciBob3cgdG8KIAkJc2V0IHRoZWlyIGlkZW50aXR5IGNvbmZpZ3VyYXRpb24uCisJbHNGaWxlc0Vy
cm9yVW5tYXRjaDo6CisJCVNob3duIHdoZW4gYSBwYXRoc3BlYyBnaXZlbiB0byBgZ2l0IGxzLWZp
bGVzIC0tZXJyb3ItdW5tYXRjaGAKKwkJZG9lcyBub3QgbWF0Y2ggYW55IG9mIHRoZSBzZWxlY3Rl
ZCBmaWxlcy4KIAltZXJnZUNvbmZsaWN0OjoKIAkJU2hvd24gd2hlbiB2YXJpb3VzIGNvbW1hbmRz
IHN0b3AgYmVjYXVzZSBvZiBjb25mbGljdHMuCmRpZmYgLS1naXQgYS9hZHZpY2UuYyBiL2Fkdmlj
ZS5jCmluZGV4IDYzYmY4YjBjNWYuLjI3MWJlYzdiNzEgMTAwNjQ0Ci0tLSBhL2FkdmljZS5jCisr
KyBiL2FkdmljZS5jCkBAIC02MSw0ICs2MSw1IEBAIHN0YXRpYyBzdHJ1Y3QgewogCVtBRFZJQ0Vf
SUdOT1JFRF9IT09LXQkJCQk9IHsgImlnbm9yZWRIb29rIiB9LAogCVtBRFZJQ0VfSU1QTElDSVRf
SURFTlRJVFldCQkJPSB7ICJpbXBsaWNpdElkZW50aXR5IiB9LAorCVtBRFZJQ0VfTFNfRklMRVNf
RVJST1JfVU5NQVRDSF0JCQk9IHsgImxzRmlsZXNFcnJvclVubWF0Y2giIH0sCiAJW0FEVklDRV9N
RVJHRV9DT05GTElDVF0JCQkJPSB7ICJtZXJnZUNvbmZsaWN0IiB9LAogCVtBRFZJQ0VfTkVTVEVE
X1RBR10JCQkJPSB7ICJuZXN0ZWRUYWciIH0sCmRpZmYgLS1naXQgYS9hZHZpY2UuaCBiL2Fkdmlj
ZS5oCmluZGV4IDY2ZjZjZDZhNzcuLjc5MzJiZTE4MzIgMTAwNjQ0Ci0tLSBhL2FkdmljZS5oCisr
KyBiL2FkdmljZS5oCkBAIC0yOCw0ICsyOCw1IEBAIGVudW0gYWR2aWNlX3R5cGUgewogCUFEVklD
RV9JR05PUkVEX0hPT0ssCiAJQURWSUNFX0lNUExJQ0lUX0lERU5USVRZLAorCUFEVklDRV9MU19G
SUxFU19FUlJPUl9VTk1BVENILAogCUFEVklDRV9NRVJHRV9DT05GTElDVCwKIAlBRFZJQ0VfTkVT
VEVEX1RBRywKZGlmZiAtLWdpdCBhL2J1aWx0aW4vbHMtZmlsZXMuYyBiL2J1aWx0aW4vbHMtZmls
ZXMuYwppbmRleCBiMDQ0NTIwZjllLi4xNzMyYThhMmEzIDEwMDY0NAotLS0gYS9idWlsdGluL2xz
LWZpbGVzLmMKKysrIGIvYnVpbHRpbi9scy1maWxlcy5jCkBAIC0xMCw0ICsxMCw1IEBACiAKICNp
bmNsdWRlICJidWlsdGluLmgiCisjaW5jbHVkZSAiYWR2aWNlLmgiCiAjaW5jbHVkZSAiY29uZmln
LmgiCiAjaW5jbHVkZSAiY29udmVydC5oIgpAQCAtNzgxLDUgKzc4Miw2IEBAIGludCBjbWRfbHNf
ZmlsZXMoaW50IGFyZ2MsCiAKIAlpZiAocHNfbWF0Y2hlZCAmJiByZXBvcnRfcGF0aF9lcnJvcihw
c19tYXRjaGVkLCAmcGF0aHNwZWMpKSB7Ci0JCWZwcmludGYoc3RkZXJyLCAiRGlkIHlvdSBmb3Jn
ZXQgdG8gJ2dpdCBhZGQnP1xuIik7CisJCWlmIChhZHZpY2VfZW5hYmxlZChBRFZJQ0VfTFNfRklM
RVNfRVJST1JfVU5NQVRDSCkpCisJCQlhZHZpc2UoXygiRGlkIHlvdSBmb3JnZXQgdG8gJ2dpdCBh
ZGQnPyIpKTsKIAkJcmV0ID0gMTsKIAl9CmRpZmYgLS1naXQgYS90L3QzMDA1LWxzLWZpbGVzLXJl
bGF0aXZlLnNoIGIvdC90MzAwNS1scy1maWxlcy1yZWxhdGl2ZS5zaAppbmRleCBkYjEzYWFiZjYy
Li43N2I5MWMzMzBiIDEwMDc1NQotLS0gYS90L3QzMDA1LWxzLWZpbGVzLXJlbGF0aXZlLnNoCisr
KyBiL3QvdDMwMDUtbHMtZmlsZXMtcmVsYXRpdmUuc2gKQEAgLTQwLDUgKzQwLDUgQEAgdGVzdF9l
eHBlY3Rfc3VjY2VzcyAnbHMtZmlsZXMgLWMnICcKIAkJY2QgdG9wL3N1YiAmJgogCQlwcmludGYg
ImVycm9yOiBwYXRoc3BlYyAkU1ElcyRTUSBkaWQgbm90IG1hdGNoIGFueSBmaWxlKHMpIGtub3du
IHRvIGdpdFxuIiAuLi95KiA+ZXhwZWN0LmVyciAmJgotCQllY2hvICJEaWQgeW91IGZvcmdldCB0
byAke1NRfWdpdCBhZGQke1NRfT8iID4+ZXhwZWN0LmVyciAmJgorCQllY2hvICJoaW50OiBEaWQg
eW91IGZvcmdldCB0byAke1NRfWdpdCBhZGQke1NRfT8iID4+ZXhwZWN0LmVyciAmJgogCQlscyAu
Li94KiA+ZXhwZWN0Lm91dCAmJgogCQl0ZXN0X211c3RfZmFpbCBnaXQgbHMtZmlsZXMgLWMgLS1l
cnJvci11bm1hdGNoIC4uL1t4eV0qID5hY3R1YWwub3V0IDI+YWN0dWFsLmVyciAmJgpAQCAtNTIs
NSArNTIsNSBAQCB0ZXN0X2V4cGVjdF9zdWNjZXNzICdscy1maWxlcyAtbycgJwogCQljZCB0b3Av
c3ViICYmCiAJCXByaW50ZiAiZXJyb3I6IHBhdGhzcGVjICRTUSVzJFNRIGRpZCBub3QgbWF0Y2gg
YW55IGZpbGUocykga25vd24gdG8gZ2l0XG4iIC4uL3gqID5leHBlY3QuZXJyICYmCi0JCWVjaG8g
IkRpZCB5b3UgZm9yZ2V0IHRvICR7U1F9Z2l0IGFkZCR7U1F9PyIgPj5leHBlY3QuZXJyICYmCisJ
CWVjaG8gImhpbnQ6IERpZCB5b3UgZm9yZ2V0IHRvICR7U1F9Z2l0IGFkZCR7U1F9PyIgPj5leHBl
Y3QuZXJyICYmCiAJCWxzIC4uL3kqID5leHBlY3Qub3V0ICYmCiAJCXRlc3RfbXVzdF9mYWlsIGdp
dCBscy1maWxlcyAtbyAtLWVycm9yLXVubWF0Y2ggLi4vW3h5XSogPmFjdHVhbC5vdXQgMj5hY3R1
YWwuZXJyICYmCmRpZmYgLS1naXQgYS90L3QzMDIwLWxzLWZpbGVzLWVycm9yLXVubWF0Y2guc2gg
Yi90L3QzMDIwLWxzLWZpbGVzLWVycm9yLXVubWF0Y2guc2gKaW5kZXggYWM4MmM5Y2VlOC4uMjY0
OWY1MDQ3MiAxMDA3NTUKLS0tIGEvdC90MzAyMC1scy1maWxlcy1lcnJvci11bm1hdGNoLnNoCisr
KyBiL3QvdDMwMjAtbHMtZmlsZXMtZXJyb3ItdW5tYXRjaC5zaApAQCAtMjcsMyArMjcsMTIgQEAg
dGVzdF9leHBlY3Rfc3VjY2VzcyAnZ2l0IGxzLWZpbGVzIC0tZXJyb3ItdW5tYXRjaCBzaG91bGQg
c3VjY2VlZCB3aXRoIG1hdGNoZWQgcGEKICcKIAordGVzdF9leHBlY3Rfc3VjY2VzcyAnZGlzYWJs
aW5nIGFkdmljZSBsZWF2ZXMgdGhlIHBhdGhzcGVjIGVycm9yIGludGFjdCcgJworCWVjaG8gImVy
cm9yOiBwYXRoc3BlYyAke1NRfW1pc3Npbmcke1NRfSBkaWQgbm90IG1hdGNoIGFueSBmaWxlKHMp
IGtub3duIHRvIGdpdCIgPmV4cGVjdCAmJgorCXRlc3RfZXhwZWN0X2NvZGUgMSBnaXQgLS1uby1h
ZHZpY2UgbHMtZmlsZXMgLS1lcnJvci11bm1hdGNoIG1pc3NpbmcgMj5lcnIgJiYKKwl0ZXN0X2Nt
cCBleHBlY3QgZXJyICYmCisJdGVzdF9leHBlY3RfY29kZSAxIGdpdCAtYyBhZHZpY2UubHNGaWxl
c0Vycm9yVW5tYXRjaD1mYWxzZSBcCisJCWxzLWZpbGVzIC0tZXJyb3ItdW5tYXRjaCBtaXNzaW5n
IDI+ZXJyICYmCisJdGVzdF9jbXAgZXhwZWN0IGVycgorJworCiB0ZXN0X2RvbmUKCmJhc2UtY29t
bWl0OiAwM2I0MTUyM2M1NzZmMjZhZDM0MDg1Mzc4NzE3YTBjMWIyODc0NzBmCg==
--000000000000afe9f20662ce9ef4--
