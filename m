Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024898;
	b=soqNVGlyMVK7orp89PjinPVUWDCjL4vL70wx0kj0/gVrbm3DA/llacnvVkBCNd/gv2Gb
	 6Z4B8Obo2gHynEyDO2NZiEgtoDeTVZ9bfrYQzEVa//Nbom5i8/sBIBIckoEYDkWI42uYk
	 bv2fGZrADN+fd46vb3NffYBAVe7lKlOKDtqjlSVJTWH6e2XujFDYpdg9ECBwlJbqUGA8B
	 0ahNeGFLn9JItQpGa6MVANF4rBDf9TPgg8Cmozvxiyt1wVmTOQUEl6R73hFywttQ5ADEH
	 UvZsmDjwdPKzCA4humL/lOZrR/LIcGrriSsE9LhP7cpEMwaMbQq2R3itDym9ADWB7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024898;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=TR7Uqd0pOyWKIkM3qoBPFa7tj/OhQCf161k4Z2U5aag=;
	b=behvJx52CcLXJW7Uok/eB5amxxyvLSEGsKERzdWCbjhg+sJ3One4I3W/hcbI0RX+XgDS
	 cekALX5LMl2ZrPmrI8c4sPoWRZiBs4ukWiuFuVeEu0IyJEanT7veFIq0QaX/IojxkIhg0
	 DehKvT7mEvtEEcWz6BHXufiK7VshU/qlZplAGvcWj/ftyU22YXqLqcQC4hmT88rLUYFy3
	 lclDuL1dNfvbEhwsRl/ZYd+mkhOc6gz0COiLW3S/lptXMK0jzyvwZvrqxBEHtWrv89RFf
	 VimEo52BjOVZhWwcnb8vFZz0EdskhGXkOfK641xJfy9Qn2t2dhL7uuRrcWEmflVaajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GvxO77pQ;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5295606A33A
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 07:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5295606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GvxO77pQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=TR7Uqd0pOyWKIkM3qoBPFa7tj/OhQCf161k4Z2U5aag=; b=G
	vxO77pQx5Kg8FnDuIyB6JS0vc49yBj75y0qHyDm1YTSrWNYr0jeQIXIbwxT/iHB9
	USvuvho+00BPJkmuMG1x6pEUVtkLUWJ4JC7Lnf+FyYZFExDmYHICmCxWr9WK4hzw
	+cFiDvGGGswUdV+7uV3Kdm4eTjEPtXaT3saqeepnDA=
Date: Mon, 30 Nov 2026 15:47:53 +0800 (CST)
From: "Xing Xin" <bupt_xingxin@163.com>
To: "Junio C Hamano" <gitster@pobox.com>
Cc: "blanet via GitGitGadget" <gitgitgadget@gmail.com>, git@vger.kernel.org,
	"Xing Xin" <xingxin.xx@bytedance.com>
Subject: Re:Re: [PATCH v2] read-cache: hash the shared index even with
 index.skipHash
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <xmqq7bhwvdle.fsf@gitster.g>
References: <pull.2337.git.1795701443098.gitgitgadget@gmail.com>
 <pull.2337.v2.git.1795858039529.gitgitgadget@gmail.com>
 <xmqq7bhwvdle.fsf@gitster.g>
X-NTES-SC: AL_Qu2SBPyZu0As5SiaZukfmU4Xg+42Xsa1uf4n3oNUPJ94jCHr/RAHVnxjAV/14v6RBhmhqTmQVSBf2uBZfJZbT6MBWn3G3JXaMK5sauuGBLHItg==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <47be148e.6b3d.1a22b6cb367.Coremail.bupt_xingxin@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:lCgvCgDXz9QqKg1rpHd4AA--.269W
X-CM-SenderInfo: xexs3sp0lqw5llq6il2tof0z/xtbC7wqyIGsNKipetgAA35
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

QXQgMjAyNi0xMS0yOSAwNTo0MTowMSwgIkp1bmlvIEMgSGFtYW5vIiA8Z2l0c3RlckBwb2JveC5j
b20+IHdyb3RlOgoKPiBUaGUgdXBkYXRlZCBjb21taXQgbWVzc2FnZSBleHBsYWlucyBib3RoIHRo
ZSBmYWlsdXJlIG1vZGUgYW5kIHRoZQo+IHRyYWRlLW9mZiBjbGVhcmx5LCB3aXRob3V0IG92ZXJz
dGF0aW5nIHRoZSBzYXZpbmdzIG9uIHNwbGl0LWluZGV4Cj4gd3JpdGVzLgoKVGhhbmtzLgoKPiBJ
dCBpcyBhbHNvIHdvcnRoIGNoZWNraW5nIGhvdyBjb25jdXJyZW50LXVwZGF0ZSBkZXRlY3Rpb24g
YmVoYXZlcyB3aGVuCj4gYm90aCBmZWF0dXJlcyBhcmUgYWN0aXZlLiAgU3VwcG9zZSBhIHJlcG9z
aXRvcnkgaGFzIGJvdGggY29yZS5zcGxpdEluZGV4Cj4gYW5kIGluZGV4LnNraXBIYXNoIGVuYWJs
ZWQsIGFuZCAiZ2l0IHN0YXR1cyIgcmVhZHMgdGhlIHNwbGl0IGluZGV4IGFuZAo+IGxhdGVyIGNh
bGxzIHJlcG9fdmVyaWZ5X2luZGV4KCkgYmVmb3JlIHdyaXRpbmcgYmFjay4KPgo+IEJlY2F1c2Ug
ZG9fd3JpdGVfbG9ja2VkX2luZGV4KCkgc3RpbGwgd3JpdGVzIHRoZSBzcGxpdCBpbmRleCB3aXRo
Cj4gc2tpcF9oYXNoIGVuYWJsZWQsIHRoZSBzcGxpdCBpbmRleCBoYXMgYSBudWxsIHRyYWlsaW5n
IGhhc2ggb24gZGlzaywgYW5kCj4gbWVyZ2VfYmFzZV9pbmRleCgpIGRvZXMgbm90IG92ZXJ3cml0
ZSAnLm9pZCcgb3IgJy5maWxlX3N0YXQnIG9uIHRoZSBtYWluCj4gaW5kZXhfc3RhdGUuICBUaHVz
IHZlcmlmeV9pbmRleF9mcm9tKCkgc3RpbGwgc2VlcyBhIG51bGwgJy5vaWQnIGFuZAo+IGZhbGxz
IGJhY2sgdG8gaW5kZXhfZmlsZV91bmNoYW5nZWQoKSBvbiAuZ2l0L2luZGV4LCBzbyBjb25jdXJy
ZW50Cj4gdXBkYXRlcyBhcmUgc3RpbGwgZGV0ZWN0ZWQgY29ycmVjdGx5PwoKWWVzLiByZWFkX2lu
ZGV4X2Zyb20oKSByZWFkcyAuZ2l0L2luZGV4IGludG8gdGhlIGluZGV4X3N0YXRlIGl0c2VsZiwK
d2hlcmUgZG9fcmVhZF9pbmRleCgpIHJlY29yZHMgaXRzIG51bGwgdHJhaWxlciBpbiBpc3RhdGUt
Pm9pZCBhbmQgaXRzCnN0YXQgZGF0YSBpbiBpc3RhdGUtPmZpbGVfc3RhdCwgYW5kIHJlYWRzIHRo
ZSBzaGFyZWQgaW5kZXggaW50byB0aGUKc2VwYXJhdGUgaXN0YXRlLT5zcGxpdF9pbmRleC0+YmFz
ZS4gTm90aGluZyB0b3VjaGVzIHRoZXNlIHR3byBmaWVsZHMKb2YgdGhlIG1haW4gaW5kZXhfc3Rh
dGUgYWZ0ZXIgdGhhdDogbWVyZ2VfYmFzZV9pbmRleCgpIG9ubHkgY29waWVzCmNhY2hlIGVudHJp
ZXMgb3V0IG9mIGlzdGF0ZS0+c3BsaXRfaW5kZXgtPmJhc2UsIGFuZCBkb193cml0ZV9pbmRleCgp
CnNldHMgdGhlbSBvbmx5IG9uIHRoZSBpbmRleF9zdGF0ZSB0aGF0IGl0IHdyaXRlcywgd2hpY2gg
aXMKaXN0YXRlLT5zcGxpdF9pbmRleC0+YmFzZSBmb3IgdGhlIHNoYXJlZCBpbmRleC4gU28gdmVy
aWZ5X2luZGV4X2Zyb20oKQphbHdheXMgY2hlY2tzIC5naXQvaW5kZXgsIGFuZCBzaW5jZSBldmVy
eSBpbmRleCB1cGRhdGUsIHdpdGggb3IKd2l0aG91dCBhIG5ldyBzaGFyZWQgaW5kZXgsIGVuZHMg
YnkgcmVuYW1pbmcgYSBuZXcgLmdpdC9pbmRleCBpbnRvCnBsYWNlLCBpbmRleF9maWxlX3VuY2hh
bmdlZCgpIG5vdGljZXMgaXQuCgpUaGUgdHdvIGluZGV4LnNraXBIYXNoPXRydWUgdGVzdHMgaW4g
dDc1MDgsICJzdGF0dXMga2VlcHMgYW4gaW5kZXgKdXBkYXRlIG1hZGUgYWZ0ZXIgaXQgcmVhZCB0
aGUgaW5kZXgiIGFuZCAic3RhdHVzIHJlZnJlc2ggZG9lcyBub3QKb3ZlcndyaXRlIGFuIGluZGV4
IHVwZGF0ZSBtYWRlIHdoaWxlIGNvbGxlY3RpbmciLCBjaGVjayBleGFjdGx5IHRoaXMuClRoaXMg
cGF0Y2ggZHJvcHMgdGhlIHdvcmthcm91bmQgdGhhdCBtYWRlIHRoZW0gdW5zZXQKR0lUX1RFU1Rf
U1BMSVRfSU5ERVgsIHNvIHRoZXkgbm93IGFsc28gcnVuIHdpdGggYSBzcGxpdCBpbmRleCBpbiB0
aGUKbGludXgtZmVhdHVyZS10ZXN0YmVkIENJIGpvYiwgd2hpY2ggc2V0cyBpdC4gV2l0aApHSVRf
VEVTVF9TUExJVF9JTkRFWD0xIHRoZXkgcGFzcywgYW5kIHRoZXkgZmFpbCB3aGVuCnZlcmlmeV9p
bmRleF9mcm9tKCkgc2tpcHMgdGhlIHN0YXQgY2hlY2suIEkgYWxzbyByYW4gdGhlIGZpcnN0IG9u
ZQp3aXRoIGNvcmUuc3BsaXRJbmRleD10cnVlIGluc3RlYWQsIHdpdGggdGhlIHNhbWUgcmVzdWx0
cy4KCj4gTGlrZXdpc2UsICJnaXQgZnNjayIgcnVucyByZWFkX2luZGV4X2Zyb20oKSB3aXRoIHZl
cmlmeV9pbmRleF9jaGVja3N1bQo+IHNldCwgc28gdmVyaWZ5X2hkcigpIGFjY2VwdHMgdGhlIG51
bGwgdHJhaWxlciBvbiAuZ2l0L2luZGV4IHdoaWxlCj4gdmVyaWZ5aW5nIHRoZSByZWFsIGhhc2gg
b24gdGhlIHNoYXJlZCBpbmRleCBmaWxlLgoKUmlnaHQuIGRvX3JlYWRfaW5kZXgoKSBjYWxscyB2
ZXJpZnlfaGRyKCkgZm9yIGJvdGggZmlsZXMsIGFuZCB3aXRoCnRoaXMgcGF0Y2ggdGhlIHNoYXJl
ZCBpbmRleCBhbHdheXMgaGFzIGEgcmVhbCB0cmFpbGVyLCBzbyAiZ2l0IGZzY2siCnZlcmlmaWVz
IGl0OiBmbGlwcGluZyBhIGJ5dGUgaW4gYW4gZW50cnkgb2YgdGhlIHNoYXJlZCBpbmRleCBtYWtl
cyBpdApmYWlsIHdpdGggImJhZCBpbmRleCBmaWxlIHNoYTEgc2lnbmF0dXJlIi4gVGhlIHNwbGl0
IGluZGV4LCBsaWtlIGFueQppbmRleCB3cml0dGVuIHdpdGggaW5kZXguc2tpcEhhc2gsIGhhcyBu
byBjaGVja3N1bSB0byB2ZXJpZnkuCg==
