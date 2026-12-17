Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489447;
	b=w9pTM3/nXA8JB+n1g+sU4k62A/YZ25En9FWfVYuord3xx3gWQtpV0fLQ7dL0juqQ6COx
	 cwEqPGXU3j+JRzWbkLnBRn8NIxoCnKItIqPEdAKGgn+gIsZBOpQzs7HJAJnI31Sn0Tz9S
	 bHmb0yB3ObAer0pS2K9s0XZ/0xgqHJKbHk8dfE+zP9t7eJA57hORVgyPpQOIHdiGJ2RVt
	 bbs6KqEDAF4GvJN7h+Kiergk3Y75NDSMggCK9kuC9aU1stqrtJ7BGYzCvVd9OgFJio7RD
	 XSt7F8u7zDPrpvyC7RGhgBCOwFn/KRUFsuXdedCPdMtQ+dpGBaXWCXQlu4aqmeJyN7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=jKmwkBWyDRMofVgCQZ+cSB1CTNBum4lDEnVQomEyQdQ=;
	b=Ej8ldewwIDmOJFQNzCknjl+JXYze/pk8eTJkOu1HOofWyORBzy7LM6US+7pVMZ4mhloe
	 lRs8keSZ21M0+yQ04ROntHG63Vtoq+52jpiUsZLMp0YbFcyFkB2QeLALYi0quZlewXNSF
	 cgQKHqXnwRxq+rY0tKFtW/ALI5wP8QqHLShoiRhmHsbYl8qLbWN2q2hld1ZIZvP7B/DcB
	 3hNindWIoH7IhSPGMRqCIfhl2/d0mc0lJgvsLuYsWxtnMrbUWawLrq/EtVJSwQExrvyML
	 HCtGTxiqZDRRg9TFaqfa1P4YMz6SiWQVWnBhRBbnsSNQ/6nER21zRuRSWjdoePz2GwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFbUYGlo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C685606A32C
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 06:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C685606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFbUYGlo
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-721201be263so280526eaf.3
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:37:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797489446; cv=none;
        d=google.com; s=arc-20260327;
        b=Oazdsx46GLqO2e5GcKVZoe+Qlp3Ki4OqZpZ44/rqmuuSd3TFW9wTGiGAi4tIVQhIjv
         OLuW+Wp/2CgY7yEYS4CubmxFF2NbiX8a9JGTbECDMIz3Jk2XVh7UeZtOwJ14hGFhx58l
         fngzkro+D5EKJItnh4CUvgyEq6Q1qxvQFQvi8Wp0UEnSxWX5xdh3teABcifXagSaEi9O
         A87M2nBGPtTB18eibq0evlVFPgVg/UX/mDvXeiKidbPUeIgECv+rQqpr4blIuDh4zI4B
         rLkYbbtbV8VTUF2uXe+broyVydAPvlRKd2Bx5VA+IO1LDW7ZS6q7doTldvVewZJD+d6W
         bH5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jKmwkBWyDRMofVgCQZ+cSB1CTNBum4lDEnVQomEyQdQ=;
        fh=mKKDE1BltftIrVGBfZkLs5NTy7eSiPHLeuQL/NjyPzM=;
        b=NYCxpYnBrAvp09haGNYVG/OE/E2+l13GRDpmn78ycaAmdiO6qeuJA+zaFnFCVokNnO
         3ii/+HKQLIe/96njSHbO6xueTVKX5w/0qKHP1md/hwMOpNfwUyLNUhghpeBWZL1nL2GS
         +uS2Ae+4Ym8P3UBAnSRys29TvAPGIgS++676uh4tIKMsWft7B2PL08T/RpKzyK3IktCa
         Ej4ljiUVkVBn1A5r+vmwVuH1I4UO6uAxUS8gPg0n/kC8xGKKn7EykdaZyxKYFm1RhawY
         1XsrePaoaWlxAjXeyJlniiTpDunKD1blJTdfrn+r23aGBCa0m94cXnpbwfMwlnM8Izhu
         ZRXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489446; x=1798094246; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jKmwkBWyDRMofVgCQZ+cSB1CTNBum4lDEnVQomEyQdQ=;
        b=BFbUYGloiwF6Rjcxv+9Yx9GtDVsZUlwqloAACosIeeOHiDe9t/pYm2lFQmFZs3KxFU
         zS150sk6uyaDybZDAzeMsf3b0/QYyagIypKZgFw0z/7MTo67oP9O35TxDOTIR+dMcFAo
         8LgAGHuEZLsEc6uFI4Ql+4n/g3VCTqeHqlJU1Es0DvbNH3rZhOQluE0ghnkpkQ/SoXg1
         U0UoIuithwvbivIgStIXCLdZ8pXLzrms7zSMXt1mIxW1DsfXZ8RmG+NZTJcmwwP6CjUC
         QvdPhQFJ5AvPSvtOJfUafed9jt22mBIgiKRGzAyaXGa2LGsRv2YYda8yYDD8rqJZ6w1f
         zyCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489446; x=1798094246;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jKmwkBWyDRMofVgCQZ+cSB1CTNBum4lDEnVQomEyQdQ=;
        b=k0nFI4a5gsvjTHVPdzBpkq722Y/TPn0/w57Ym0vPIS42F0SOVN6mCaUTSsifmwG/yc
         nFlRb6WBlM9t5CjVaXg40zwBJtBcOn8zCyiU0C1v+ChonC6vn+lwrVUzP12y70XqVCve
         BOadgpHcjRXQ50ncN37PsGkYJPMsdSr/ScUZQoNEo/ncj7gzj/G0+g1TKukDRBjqEhz+
         8+rzYDyKSyh3JtlEui2V3HXzqBKvBv24ReVaP5As2NsXKwr3OYkGiIf17WGdmUN7Ij36
         4shETezmN8NNNh1G8c4mi80yTIb/F7HNiZ6h4D9yHPm8wlYYYEETmv1c4IVEtsegWLiI
         3sbw==
X-Gm-Message-State: AB4q+uEuD41lXO3BPVkFZ5E8lv4YXBZAJZavDSsF1J2XgJpVJktwD/Lx
	43l2oy0gVQScXJMx5yOfm0gaBRaM90yWcgouRrilvnUYcEV4D77U9TliAfpJvb4n2XHSo5DmYBZ
	vZ01s/ADFBOisFzBcH+zFuAZZyjPheN/yu9Ht
X-Gm-Gg: AZFdTZciRbLuMwzlWuB0SujJ/Fl9VYQrbwrMLANPCH1h/jlON4Ugcrb3nDebdoqnsEk
	XoxywbRg2pImRZNEyRX/DVauADAp/e9Tx2asA864MNWZq51LUlpvvUWUn9E4EJWduCVdHxM6bSK
	mE9M5No5R6LLb4LmJOgiEpf95ULLZ4STvh8hQS/y8uuHGRbGYO+PTnsepunMnMefZipN3rfZd4q
	exapC5lY1ZU0+CcaQWCO7G24S+ZgZfbjmFMNCGD0NR6ymPk5wuAgtwWudQHRMvWBWlLOOb0YG+B
	ZAhiRPBmmgZswHDp0k/1gPM4NJHwNM+3xIXgJFXyXXcbwLAQzr31PkTBOseFR7UKrbGy5bBHumK
	zPN7j7ciHp5VVZned4Ucde6niDbHJcjoe6rp1s10DxHMICxjC3Rp8xcnE/ei0qHXVTGP5dZ3LUb
	uCpPnlpDCixRQ5Mg==
X-Received: by 2002:a4a:e917:0:b0:71b:81a5:8b97 with SMTP id
 006d021491bc7-725d552e0fcmr509269eaf.15.1797489446058; Wed, 16 Dec 2026
 22:37:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:37:25 -0800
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
Date: Wed, 16 Dec 2026 22:37:25 -0800
X-Gm-Features: Aa3M54pdNrWVGF7pKILOEyIBaHismw1biPiFQdigC0jdIjwJbz2qYU7NTS9lE6A
Message-ID: <CAFsHQ-YVrmrDqsCoY77q8K0mR3CF5rO7M7rkC9Rw3vJCLgbjSA@mail.gmail.com>
Subject: [PATCH RESEND v2 2/2] ls-files: tailor --error-unmatch diagnostics to
 the listing
To: git@vger.kernel.org
Cc: gitster@pobox.com
Content-Type: multipart/mixed; boundary="000000000000eba02c0662ce9fa8"

--000000000000eba02c0662ce9fa8
Content-Type: text/plain; charset="UTF-8"

Run "git ls-files --others --error-unmatch Makefile" in Git's own
worktree. It says that Makefile did not match any file known to Git
and suggests adding it. Being tracked is precisely what keeps
Makefile out of that listing.

Let ls-files supply the error format to report_path_error()'s
existing loop so we still handle repeated pathspecs in one place.
Describe the files we searched, and give one hint for the listing.
For example, suggest --cached to someone looking for a tracked file
with --others. With --modified, a clean tracked file also fails to
match, so suggest checking the spelling and unstaged changes.

When no single category describes the listing, refer to the selected
files and suggest checking the options. This avoids guessing why a
particular path failed to match or scanning the worktree again.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
Resent with an inline diff to avoid line wrapping. No code changes.

1/2: https://lore.kernel.org/git/CAFsHQ-aCKKgwamS4mUhAf29syWXS79VU7HGj8ppy5FZ+uqSYCQ@mail.gmail.com/

 builtin/ls-files.c                | 39 +++++++++++++++++++++++++++----
 dir.c                             | 10 ++++++--
 dir.h                             |  3 +++
 t/t3005-ls-files-relative.sh      |  6 ++---
 t/t3020-ls-files-error-unmatch.sh | 17 +++++++++++++-
 5 files changed, 64 insertions(+), 11 deletions(-)

--000000000000eba02c0662ce9fa8
Content-Type: text/x-patch; charset="UTF-8"; 
	name="v2-0002-ls-files-tailor-error-unmatch-diagnostics-to-the-.patch"
Content-Disposition: attachment; 
	filename="v2-0002-ls-files-tailor-error-unmatch-diagnostics-to-the-.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: d122782f8aa04767_0.1

ZGlmZiAtLWdpdCBhL2J1aWx0aW4vbHMtZmlsZXMuYyBiL2J1aWx0aW4vbHMtZmlsZXMuYwppbmRl
eCAxNzMyYThhMmEzLi5iOWU0NDczODBhIDEwMDY0NAotLS0gYS9idWlsdGluL2xzLWZpbGVzLmMK
KysrIGIvYnVpbHRpbi9scy1maWxlcy5jCkBAIC01ODksNCArNTg5LDM2IEBAIHN0YXRpYyBpbnQg
b3B0aW9uX3BhcnNlX2V4Y2x1ZGVfc3RhbmRhcmQoY29uc3Qgc3RydWN0IG9wdGlvbiAqb3B0LAog
fQogCitzdGF0aWMgaW50IHJlcG9ydF91bm1hdGNoZWRfcGF0aHMoY29uc3Qgc3RydWN0IGRpcl9z
dHJ1Y3QgKmRpcikKK3sKKwlpbnQgc2hvd19pbmRleCA9IHNob3dfY2FjaGVkIHx8IHNob3dfc3Rh
Z2U7CisJY29uc3QgY2hhciAqZm10LCAqaGludDsKKworCS8qIEEgY29tYmluZWQgbGlzdGluZyBu
ZWVkIG5vdCBkZXNjcmliZSBqdXN0IG9uZSBjbGFzcyBvZiBmaWxlcy4gKi8KKwlpZiAoc2hvd191
bm1lcmdlZCB8fCBzaG93X2tpbGxlZCB8fCBzaG93X3Jlc29sdmVfdW5kbyB8fAorCSAgICAoZGly
LT5mbGFncyAmIERJUl9TSE9XX0lHTk9SRUQpIHx8CisJICAgIChzaG93X290aGVycyAmJiAoc2hv
d19pbmRleCB8fCBzaG93X21vZGlmaWVkIHx8IHNob3dfZGVsZXRlZCkpKSB7CisJCWZtdCA9IF8o
InBhdGhzcGVjICclcycgZGlkIG5vdCBtYXRjaCBhbnkgc2VsZWN0ZWQgZmlsZXMiKTsKKwkJaGlu
dCA9IF8oIkNoZWNrIHRoZSBwYXRoIHNwZWxsaW5nIGFuZCB0aGUgZmlsZSBzZWxlY3Rpb24gb3B0
aW9ucy4iKTsKKwl9IGVsc2UgaWYgKHNob3dfb3RoZXJzKSB7CisJCWZtdCA9IF8oInBhdGhzcGVj
ICclcycgZGlkIG5vdCBtYXRjaCBhbnkgdW50cmFja2VkIGZpbGVzIik7CisJCWhpbnQgPSBfKCJV
c2UgLS1jYWNoZWQgaW5zdGVhZCBvZiAtLW90aGVycyB0byBsaXN0IHRyYWNrZWQgZmlsZXMuIik7
CisJfSBlbHNlIGlmIChzaG93X2luZGV4KSB7CisJCWZtdCA9IF8oInBhdGhzcGVjICclcycgZGlk
IG5vdCBtYXRjaCBhbnkgdHJhY2tlZCBmaWxlcyIpOworCQloaW50ID0gXygiRGlkIHlvdSBmb3Jn
ZXQgdG8gJ2dpdCBhZGQnPyIpOworCX0gZWxzZSBpZiAoc2hvd19tb2RpZmllZCkgeworCQlmbXQg
PSBfKCJwYXRoc3BlYyAnJXMnIGRpZCBub3QgbWF0Y2ggYW55IG1vZGlmaWVkIGZpbGVzIik7CisJ
CWhpbnQgPSBfKCJDaGVjayB0aGUgcGF0aCBzcGVsbGluZyBhbmQgbG9vayBmb3IgdW5zdGFnZWQg
Y2hhbmdlcy4iKTsKKwl9IGVsc2UgeworCQlmbXQgPSBfKCJwYXRoc3BlYyAnJXMnIGRpZCBub3Qg
bWF0Y2ggYW55IGRlbGV0ZWQgZmlsZXMiKTsKKwkJaGludCA9IF8oIkNoZWNrIHRoZSBwYXRoIHNw
ZWxsaW5nIGFuZCB3aGV0aGVyIHRoZSBkZWxldGlvbiBpcyBhbHJlYWR5IHN0YWdlZC4iKTsKKwl9
CisKKwlpZiAoIXJlcG9ydF9wYXRoX2Vycm9yX2ZtdChwc19tYXRjaGVkLCAmcGF0aHNwZWMsIGZt
dCkpCisJCXJldHVybiAwOworCWlmIChhZHZpY2VfZW5hYmxlZChBRFZJQ0VfTFNfRklMRVNfRVJS
T1JfVU5NQVRDSCkpCisJCWFkdmlzZSgiJXMiLCBoaW50KTsKKwlyZXR1cm4gMTsKK30KKwogaW50
IGNtZF9sc19maWxlcyhpbnQgYXJnYywKIAkJIGNvbnN0IGNoYXIgKiphcmd2LApAQCAtNzgxLDkg
KzgxMyw2IEBAIGludCBjbWRfbHNfZmlsZXMoaW50IGFyZ2MsCiAJCXNob3dfcnVfaW5mbyhyZXBv
LCByZXBvLT5pbmRleCk7CiAKLQlpZiAocHNfbWF0Y2hlZCAmJiByZXBvcnRfcGF0aF9lcnJvcihw
c19tYXRjaGVkLCAmcGF0aHNwZWMpKSB7Ci0JCWlmIChhZHZpY2VfZW5hYmxlZChBRFZJQ0VfTFNf
RklMRVNfRVJST1JfVU5NQVRDSCkpCi0JCQlhZHZpc2UoXygiRGlkIHlvdSBmb3JnZXQgdG8gJ2dp
dCBhZGQnPyIpKTsKLQkJcmV0ID0gMTsKLQl9CisJaWYgKHBzX21hdGNoZWQpCisJCXJldCA9IHJl
cG9ydF91bm1hdGNoZWRfcGF0aHMoJmRpcik7CiAKIAlzdHJpbmdfbGlzdF9jbGVhcigmZXhjbHVk
ZV9saXN0LCAwKTsKZGlmZiAtLWdpdCBhL2Rpci5jIGIvZGlyLmMKaW5kZXggZDg5NmU3YmU0Yi4u
MTQwOTBlNmNkMSAxMDA2NDQKLS0tIGEvZGlyLmMKKysrIGIvZGlyLmMKQEAgLTY0Miw0ICs2NDIs
MTEgQEAgaW50IHN1Ym1vZHVsZV9wYXRoX21hdGNoKHN0cnVjdCBpbmRleF9zdGF0ZSAqaXN0YXRl
LAogaW50IHJlcG9ydF9wYXRoX2Vycm9yKGNvbnN0IGNoYXIgKnBzX21hdGNoZWQsCiAJCSAgICAg
IGNvbnN0IHN0cnVjdCBwYXRoc3BlYyAqcGF0aHNwZWMpCit7CisJcmV0dXJuIHJlcG9ydF9wYXRo
X2Vycm9yX2ZtdChwc19tYXRjaGVkLCBwYXRoc3BlYywKKwkJCQkgICAgIF8oInBhdGhzcGVjICcl
cycgZGlkIG5vdCBtYXRjaCBhbnkgZmlsZShzKSBrbm93biB0byBnaXQiKSk7Cit9CisKK2ludCBy
ZXBvcnRfcGF0aF9lcnJvcl9mbXQoY29uc3QgY2hhciAqcHNfbWF0Y2hlZCwKKwkJCSAgY29uc3Qg
c3RydWN0IHBhdGhzcGVjICpwYXRoc3BlYywgY29uc3QgY2hhciAqZm10KQogewogCS8qCkBAIC02
NzMsNiArNjgwLDUgQEAgaW50IHJlcG9ydF9wYXRoX2Vycm9yKGNvbnN0IGNoYXIgKnBzX21hdGNo
ZWQsCiAJCQljb250aW51ZTsKIAotCQllcnJvcihfKCJwYXRoc3BlYyAnJXMnIGRpZCBub3QgbWF0
Y2ggYW55IGZpbGUocykga25vd24gdG8gZ2l0IiksCi0JCSAgICAgIHBhdGhzcGVjLT5pdGVtc1tu
dW1dLm9yaWdpbmFsKTsKKwkJZXJyb3IoZm10LCBwYXRoc3BlYy0+aXRlbXNbbnVtXS5vcmlnaW5h
bCk7CiAJCWVycm9ycysrOwogCX0KZGlmZiAtLWdpdCBhL2Rpci5oIGIvZGlyLmgKaW5kZXggODNl
MGY2NDhhOC4uMWFlYjdjY2QyYiAxMDA2NDQKLS0tIGEvZGlyLmgKKysrIGIvZGlyLmgKQEAgLTM5
NCw0ICszOTQsNyBAQCBpbnQgbm9fd2lsZGNhcmQoY29uc3QgY2hhciAqc3RyaW5nKTsKIGNoYXIg
KmNvbW1vbl9wcmVmaXgoY29uc3Qgc3RydWN0IHBhdGhzcGVjICpwYXRoc3BlYyk7CiBpbnQgcmVw
b3J0X3BhdGhfZXJyb3IoY29uc3QgY2hhciAqcHNfbWF0Y2hlZCwgY29uc3Qgc3RydWN0IHBhdGhz
cGVjICpwYXRoc3BlYyk7CisvKiBmbXQgdGFrZXMgYSBzaW5nbGUgJXMgZm9yIHRoZSBvcmlnaW5h
bCBwYXRoc3BlYyBlbGVtZW50LiAqLworaW50IHJlcG9ydF9wYXRoX2Vycm9yX2ZtdChjb25zdCBj
aGFyICpwc19tYXRjaGVkLCBjb25zdCBzdHJ1Y3QgcGF0aHNwZWMgKnBhdGhzcGVjLAorCQkJICBj
b25zdCBjaGFyICpmbXQpOwogaW50IHdpdGhpbl9kZXB0aChjb25zdCBjaGFyICpuYW1lLCBpbnQg
bmFtZWxlbiwgaW50IGRlcHRoLCBpbnQgbWF4X2RlcHRoKTsKIApkaWZmIC0tZ2l0IGEvdC90MzAw
NS1scy1maWxlcy1yZWxhdGl2ZS5zaCBiL3QvdDMwMDUtbHMtZmlsZXMtcmVsYXRpdmUuc2gKaW5k
ZXggNzdiOTFjMzMwYi4uYjUzYmI5YzU5OSAxMDA3NTUKLS0tIGEvdC90MzAwNS1scy1maWxlcy1y
ZWxhdGl2ZS5zaAorKysgYi90L3QzMDA1LWxzLWZpbGVzLXJlbGF0aXZlLnNoCkBAIC0zOSw1ICsz
OSw1IEBAIHRlc3RfZXhwZWN0X3N1Y2Nlc3MgJ2xzLWZpbGVzIC1jJyAnCiAJKAogCQljZCB0b3Av
c3ViICYmCi0JCXByaW50ZiAiZXJyb3I6IHBhdGhzcGVjICRTUSVzJFNRIGRpZCBub3QgbWF0Y2gg
YW55IGZpbGUocykga25vd24gdG8gZ2l0XG4iIC4uL3kqID5leHBlY3QuZXJyICYmCisJCXByaW50
ZiAiZXJyb3I6IHBhdGhzcGVjICRTUSVzJFNRIGRpZCBub3QgbWF0Y2ggYW55IHRyYWNrZWQgZmls
ZXNcbiIgLi4veSogPmV4cGVjdC5lcnIgJiYKIAkJZWNobyAiaGludDogRGlkIHlvdSBmb3JnZXQg
dG8gJHtTUX1naXQgYWRkJHtTUX0/IiA+PmV4cGVjdC5lcnIgJiYKIAkJbHMgLi4veCogPmV4cGVj
dC5vdXQgJiYKQEAgLTUxLDYgKzUxLDYgQEAgdGVzdF9leHBlY3Rfc3VjY2VzcyAnbHMtZmlsZXMg
LW8nICcKIAkoCiAJCWNkIHRvcC9zdWIgJiYKLQkJcHJpbnRmICJlcnJvcjogcGF0aHNwZWMgJFNR
JXMkU1EgZGlkIG5vdCBtYXRjaCBhbnkgZmlsZShzKSBrbm93biB0byBnaXRcbiIgLi4veCogPmV4
cGVjdC5lcnIgJiYKLQkJZWNobyAiaGludDogRGlkIHlvdSBmb3JnZXQgdG8gJHtTUX1naXQgYWRk
JHtTUX0/IiA+PmV4cGVjdC5lcnIgJiYKKwkJcHJpbnRmICJlcnJvcjogcGF0aHNwZWMgJFNRJXMk
U1EgZGlkIG5vdCBtYXRjaCBhbnkgdW50cmFja2VkIGZpbGVzXG4iIC4uL3gqID5leHBlY3QuZXJy
ICYmCisJCWVjaG8gImhpbnQ6IFVzZSAtLWNhY2hlZCBpbnN0ZWFkIG9mIC0tb3RoZXJzIHRvIGxp
c3QgdHJhY2tlZCBmaWxlcy4iID4+ZXhwZWN0LmVyciAmJgogCQlscyAuLi95KiA+ZXhwZWN0Lm91
dCAmJgogCQl0ZXN0X211c3RfZmFpbCBnaXQgbHMtZmlsZXMgLW8gLS1lcnJvci11bm1hdGNoIC4u
L1t4eV0qID5hY3R1YWwub3V0IDI+YWN0dWFsLmVyciAmJgpkaWZmIC0tZ2l0IGEvdC90MzAyMC1s
cy1maWxlcy1lcnJvci11bm1hdGNoLnNoIGIvdC90MzAyMC1scy1maWxlcy1lcnJvci11bm1hdGNo
LnNoCmluZGV4IDI2NDlmNTA0NzIuLjdiMDg0NjI5YTAgMTAwNzU1Ci0tLSBhL3QvdDMwMjAtbHMt
ZmlsZXMtZXJyb3ItdW5tYXRjaC5zaAorKysgYi90L3QzMDIwLWxzLWZpbGVzLWVycm9yLXVubWF0
Y2guc2gKQEAgLTI4LDUgKzI4LDUgQEAgdGVzdF9leHBlY3Rfc3VjY2VzcyAnZ2l0IGxzLWZpbGVz
IC0tZXJyb3ItdW5tYXRjaCBzaG91bGQgc3VjY2VlZCB3aXRoIG1hdGNoZWQgcGEKIAogdGVzdF9l
eHBlY3Rfc3VjY2VzcyAnZGlzYWJsaW5nIGFkdmljZSBsZWF2ZXMgdGhlIHBhdGhzcGVjIGVycm9y
IGludGFjdCcgJwotCWVjaG8gImVycm9yOiBwYXRoc3BlYyAke1NRfW1pc3Npbmcke1NRfSBkaWQg
bm90IG1hdGNoIGFueSBmaWxlKHMpIGtub3duIHRvIGdpdCIgPmV4cGVjdCAmJgorCWVjaG8gImVy
cm9yOiBwYXRoc3BlYyAke1NRfW1pc3Npbmcke1NRfSBkaWQgbm90IG1hdGNoIGFueSB0cmFja2Vk
IGZpbGVzIiA+ZXhwZWN0ICYmCiAJdGVzdF9leHBlY3RfY29kZSAxIGdpdCAtLW5vLWFkdmljZSBs
cy1maWxlcyAtLWVycm9yLXVubWF0Y2ggbWlzc2luZyAyPmVyciAmJgogCXRlc3RfY21wIGV4cGVj
dCBlcnIgJiYKQEAgLTM2LDMgKzM2LDE4IEBAIHRlc3RfZXhwZWN0X3N1Y2Nlc3MgJ2Rpc2FibGlu
ZyBhZHZpY2UgbGVhdmVzIHRoZSBwYXRoc3BlYyBlcnJvciBpbnRhY3QnICcKICcKIAordGVzdF9l
eHBlY3Rfc3VjY2VzcyAnLS1tb2RpZmllZCBhbmQgLS1kZWxldGVkIGV4Y2x1ZGUgYSBjbGVhbiB0
cmFja2VkIGZpbGUnICcKKwl0ZXN0X2V4cGVjdF9jb2RlIDEgZ2l0IGxzLWZpbGVzIC0tbW9kaWZp
ZWQgLS1lcnJvci11bm1hdGNoIGZvbyAyPmVyciAmJgorCXRlc3RfZ3JlcCAiZGlkIG5vdCBtYXRj
aCBhbnkgbW9kaWZpZWQgZmlsZXMiIGVyciAmJgorCXRlc3RfZ3JlcCAiXmhpbnQ6IC4qdW5zdGFn
ZWQgY2hhbmdlcyIgZXJyICYmCisJdGVzdF9leHBlY3RfY29kZSAxIGdpdCBscy1maWxlcyAtLWRl
bGV0ZWQgLS1lcnJvci11bm1hdGNoIGZvbyAyPmVyciAmJgorCXRlc3RfZ3JlcCAiZGlkIG5vdCBt
YXRjaCBhbnkgZGVsZXRlZCBmaWxlcyIgZXJyICYmCisJdGVzdF9ncmVwICJeaGludDogLipkZWxl
dGlvbiIgZXJyCisnCisKK3Rlc3RfZXhwZWN0X3N1Y2Nlc3MgJ2EgbWl4ZWQgbGlzdGluZyBkb2Vz
IG5vdCBhc3N1bWUgYSBzaW5nbGUgdHlwZSBvZiBmaWxlJyAnCisJdGVzdF9leHBlY3RfY29kZSAx
IGdpdCBscy1maWxlcyAtLWNhY2hlZCAtLW90aGVycyAtLWVycm9yLXVubWF0Y2ggbWlzc2luZyAy
PmVyciAmJgorCXRlc3RfZ3JlcCAiZGlkIG5vdCBtYXRjaCBhbnkgc2VsZWN0ZWQgZmlsZXMiIGVy
ciAmJgorCXRlc3RfZ3JlcCAiXmhpbnQ6IC4qc2VsZWN0aW9uIG9wdGlvbnMiIGVycgorJworCiB0
ZXN0X2RvbmUK
--000000000000eba02c0662ce9fa8--
