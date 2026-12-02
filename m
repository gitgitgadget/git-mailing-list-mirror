Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236372;
	b=q8Q+KKDOFsoF3gxzG9WteYy36rTGHD5YJM9q7ml9Kn5kw/vOOYEOxYKT8npm7FoysfGV
	 +Tg22IBqwlUCQPISbZVZV3zobbfP5axh6xdaULopcihOxB5LaRONM+UV1qEKLOKBTsUOy
	 Vuau+ItlVkX3p6zqZT9A3JwgSCP8gImKKzbB7U8wMpFmsfdBfjmac7MPI6T6d2KkV0HmN
	 JljnbuohUnL05LDr6cd1wnAtRbB7Mz0S97aoYFwP+iUePi3C9fdYP7YZ5GAFjtHTedrIL
	 SbxZOOiZZfdkTTOvCF3DRzmpN0/1Ag3Ou6PCVswAEN0HdmlXfl2ztSt4czGbeDdwTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Date:
	 Message-ID:MIME-Version:Reply-To;
	bh=a3U5tuZS4i6fQ88Vsli0H63ca6EL0K+ArMmE8Hrr8ME=;
	b=2ShKkKxUgvl5F3JB3dZOVRMU58Q+ML+swglTQoh9344mjwhFyuLa/BwGp5lS5pu5TGUD
	 Im2mS4iPkoablbTKSFkmGNL5Az/4yRzWpNJhdgpgrsaNnBgJbyLvqauuflfx3/iBuY9uQ
	 CSrpz8QOXttB0AyeGEYuNE0wG87cX03aJPCdt+cqkz3ACuGilEb0v8oxqzUDnnULlk0x2
	 YfBpE7JnyvfmHHH8MOsG3ThitVVe9VwB+F68kwzYtUfZbTByI0ExXU3+yQBn9J7tJZyYs
	 mrupRwj2C6IzhdzAJIKz2JV0DmU79g2gTmg3wRd9X9gO5OHEIIpG0HgyLJIewQM6F+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b0J/QL+J";
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6BF606A33F
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 18:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6BF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0J/QL+J
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so15207102eec.1
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 10:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796236371; x=1796841171; darn=vger.kernel.org;
        h=reply-to:mime-version:message-id:date:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a3U5tuZS4i6fQ88Vsli0H63ca6EL0K+ArMmE8Hrr8ME=;
        b=b0J/QL+Jm6Tzdys7N4cVFSnEuvwhsZZ4nQju/0T+Py8azoXF1Cx/UePBVGtCAS0ZGm
         DXDCn240Vlfkg7+kroexwvXms78OKkARlVwtt1LxlEagp82yWS48DjJYIU7/adFhh4CR
         C+E/p4kVFJ8cJobkU3SxgL5V1OiTWAbUjnTKIdehW2xZmmVguGIHMvDMA05dBGHEongI
         iE5ic8lbaDOCy2yg+lgbmL0EQ+5q6BBNhmlt2bVAJbeom4TNc+YTCEU4lyUb7S6Mxzlp
         5c7pLIsrWc9xzMDnBKBy5Mn2x78gAVnG+OlHqvH8Jnpul2jROR5G7WPW5cfeU+OWjwjM
         gPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236371; x=1796841171;
        h=reply-to:mime-version:message-id:date:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3U5tuZS4i6fQ88Vsli0H63ca6EL0K+ArMmE8Hrr8ME=;
        b=n7th/h+/erKS16ZQzz1Wlu6eAvGViQ7OgrTc1zlq2Pzrx8LZO+fKWv6VEPcUreD0Y9
         NiZNyQA0qiEkFYJpTCPF9w5/bGrdzjL63u67I8zNrkKPlvEQrx0uLQHUgU6tn3lxP7Bd
         kt/xqBzPx9IjSHdXlZ4kCPcny1w03/Loig6/hyy0GpqpSwcGf3m0+IXOm7aUXjPmMnsb
         +nF3Gr7M23SpaksyTNF6NlCRShT5hvMcU13Qx/iLtfB6x9Fvhu/Vsu/g6wWrhHJsU39E
         NL+porF/o3irOAmofEFNWshqKpo+CKAaRfqbn5pI2VFFMKOwtJRodlYLnLeZkZ0hcrQK
         SRpg==
X-Gm-Message-State: APuU4Z9WfA6suqya9UCV24aD3c0lV5QWvHiA93TKFf9x4dA9fVH1gUDn
	dfCdrIoZanvUNDoR1WSdPHNG+rbGPTR2JKPasKGGScAqg72/b3FoxgI5FsFSECf119o=
X-Gm-Gg: AZFdTZeDC2XbZ502HQdPLEcyrUfc4Z7EnhYgVaOihqWuJGRrrsIy1u0zkrYgQ8bgEbX
	tBKHOi0MPxl1DwGDCvuN9adv+p1NTcpsIqmr77XgHzVn5xvDnkxdwrShts/QiNJ+DkWbVtN51z8
	0eKE3mev81DiglS/ezvn/2cxpTGNeFZAwKiSwdr+l3IvkDQiQGhHkifZnIgSH4o9/UzSvZJMUBj
	6jzpof3yIXs+CnWBCnRvnfg9G6HeuA1KKrhloHMrTCNlILsUw0qfJaBhtf1SJr4ky2LIu332TR/
	wK43Oi250+0LLkd+ohjl33ujso8/oQhAdscMUOQClLFYZRMrlPtXn9/LRQyG5J0W3FDQ1DcF9NT
	mx+c0foAMAJCKpiP+dX5oKY4vUXLmpOs6k0pnHnAPeNjfWZXrBBy8+oIZEOxuPcvr2LEW5ZIEb5
	wnGUYdCVgwgC9Kxd2NBCP5K6A+BjcKNWsdZGtxJjT2Ue9lM3+HJGfv8yMxLsT3dXYQZpOG+M2A5
	4NSO8VWbvHBiVIOqJxOC/D92Outh1PpDr5JjUOAcewVNPt7BlPTja8a/8/nb1o0BVYOT+xcKbNT
	4AW9smIp4h1pbMApzkG3/4DdHtrYkVRdYU5An/lTVuojeWsO+LFgnstd
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr36885619eec.7.1796236370567;
        Wed, 02 Dec 2026 10:32:50 -0800 (PST)
Received: from [192.168.68.104] ([183.87.162.139])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm138476833eec.5.2026.12.02.10.32.48
        for <git@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:32:50 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Subject: =?utf-8?q?Mumbai_OEM_inquiry=3A_Kumkumadi_=26_1=25_Bakuchiol_Serums_=28India_+_UK_Export=29?=
From: Shahid Ahmed | KesarGlow <sales.kesarglow@gmail.com>
To: git@vger.kernel.org
Date: Thu, 03 Dec 2026 00:02:48 +0530
Message-ID: <179623636820.46236.12930389338556524344@gmail.com>
MIME-Version: 1.0
Reply-To: hello@kesarglow.com

SGVsbG8gZ2l0Zm9yd2luZG93cy5vcmdodHRwczovL2dpdGZvcndpbmRvd3Mub3JnIOKAuiBwYWNr
YWdlLW1hbmFnZW1lbnQuaHRtbCB0ZWFtLAoKSSdtIFNoYWhpZCBmcm9tIEtlc2FyR2xvdyAoTWFo
aW0sIE11bWJhaSkuIFdlIGFyZSBmaW5hbGl6aW5nIGEgbG9uZy10ZXJtIGNvc21ldGljIG1hbnVm
YWN0dXJpbmcgcGFydG5lciBpbiB0aGUgTXVtYmFpLCBOYXZpIE11bWJhaSwgVGhhbmUsIG9yIFZh
c2FpLVBhbGdoYXIgYmVsdCBmb3IgYnVsayB3aG9sZXNhbGUgJiBwcml2YXRlIGxhYmVsaW5nIChm
b3IgYm90aCBJbmRpYSBhbmQgVUsgZXhwb3J0KSBvZiB0d28gMzAgbWwgZmFjaWFsIHNlcnVtczoK
CjEuIEt1bWt1bWFkaSBUYWlsYW0gRmFjaWFsIFNlcnVtIOKAlCBhdXRoZW50aWMgdG9wLWdyYWRl
IEthc2htaXJpIFNhZmZyb24gKElTTyAzNjMyIC8gcHVyZSBzdHJhbmRzLCB6ZXJvIHN5bnRoZXRp
YyBjb2xvdXIgb3IgYXJ0aWZpY2lhbCBzYWZmcm9uIGVzc2VuY2UpIGluIGNsZWFuIGJvdGFuaWNh
bCBjYXJyaWVyIG9pbHMuCjIuIDElIEJha3VjaGlvbCBQbGFudC1SZXRpbm9sIFNlcnVtIOKAlCB0
cnVlIHB1cmlmaWVkIEJha3VjaGlvbCAoQ0FTIDEwMzA5LTM3LTIsIHBzb3JhbGVuLWZyZWUsIGdl
bnRsZSAmIHByZWduYW5jeS1zYWZlKS4KClBsZWFzZSBzaGFyZSB0aGVzZSBleGFjdCBkZXRhaWxz
IG9uIGVtYWlsIHNvIHdlIGNhbiBzaG9ydGxpc3QgcXVpY2tseToKMS4gRm9ybXVsYXRpb24gJiBG
dWxsIERpc2Nsb3N1cmU6IERvIHlvdSBjdXJyZW50bHkgbWFudWZhY3R1cmUgYm90aCB3aXRoIHB1
cmUgS2FzaG1pcmkgU2FmZnJvbiAmIHB1cmlmaWVkIDElIEJha3VjaGlvbD8gQ2FuIHlvdSBwcm92
aWRlIHRoZSBjb21wbGV0ZSBJTkNJICsgQ0FTICsgZXhhY3QgJSBicmVha2Rvd24gdW5kZXIgTkRB
IChtYW5kYXRvcnkgZm9yIG91ciBVSyBTYWZldHkgQXNzZXNzb3IgLyBDUFNSKT8KMi4gVGVzdGVy
IEtpdCAmIFZpc2l0OiBTYW1wbGUvdGVzdGVyIGtpdCBjaGFyZ2VzIChhbmQgd2hldGhlciByZWZ1
bmRhYmxlIGFnYWluc3Qgb3VyIGZpcnN0IFBPKSwgcGx1cyBhdmFpbGFiaWxpdHkgZm9yIG1lIHRv
IHZpc2l0IHlvdXIgTXVtYmFpIC8gTmF2aSBNdW1iYWkgLyBUaGFuZSBvZmZpY2Ugb3IgcGxhbnQg
aW4gcGVyc29uIHRvIGluc3BlY3QgcXVhbGl0eS4KMy4gQ29tcGxldGUgQ2VydGlmaWNhdGVzICYg
VUsgRXhwb3J0IERvY3M6IFBsZWFzZSBsaXN0IHlvdXIgdmFsaWQgY2VydGlmaWNhdGlvbnMgJiBy
ZXBvcnRzIOKAlCBGREEgQ29zbWV0aWMgLyBBWVVTSCBMaWNlbnNlLCBJU08gMjI3MTYgLyBHTVAs
IENPQSwgTVNEUywgSGVhdnktTWV0YWwgJiBNaWNyb2JpYWwgVGVzdCBSZXBvcnRzLCAzLU1vbnRo
IFN0YWJpbGl0eSBEYXRhLCBJRlJBIEFsbGVyZ2VuIENlcnRpZmljYXRlLCBGcmVlIFNhbGUgQ2Vy
dGlmaWNhdGUgKEZTQyksIGFuZCBzdXBwb3J0IGZvciBVSyBQSUYgLyBDUFNSIC8gVUsgUlAgY29t
cGxpYW5jZS4KNC4gTGFiZWxpbmcsIFBhY2thZ2luZyAmIEZ1bGwgVW5pdCBFY29ub21pY3MgKDMw
IG1sKTogRG8geW91IGhhbmRsZSBsYWJlbCBkZXNpZ24vcHJpbnRpbmcgYW5kIGFtYmVyIGdsYXNz
IGRyb3BwZXIgYm90dGxlICsgbW9ub2NhcnRvbiBzb3VyY2luZz8gUGxlYXNlIHNoYXJlIE1PUSAo
dHJpYWwgYmF0Y2ggdnMuIHNjYWxlLXVwKSwgZnVsbCBwZXItdW5pdCBjb3N0aW5nIChidWxrIHNl
cnVtICsgYm90dGxlL2Ryb3BwZXIgKyBsYWJlbCArIG91dGVyIGJveCArIGxhYm9yIHZzLiBsb29z
ZSBidWxrIGtnIHJhdGUpLCBHU1QgYmlsbGluZywgc2hlbGYgbGlmZSwgYW5kIHByb2R1Y3Rpb24g
bGVhZCB0aW1lLgoKT25jZSBhbGlnbmVkLCBJIHdpbGwgc2hhcmUgb3VyIGV4YWN0IGJ1bGsgdm9s
dW1lIGZvcmVjYXN0IGFuZCBLZXNhckdsb3cgYnJhbmRpbmcgc3BlY3MuCgpCZXN0IHJlZ2FyZHMs
ClNoYWhpZCBBaG1lZCB8IEtlc2FyR2xvdyAoTWFoaW0sIE11bWJhaSkKRW1haWw6IGhlbGxvQGtl
c2FyZ2xvdy5jb20KUGhvbmUgLyBXaGF0c0FwcDogKzkxIDg0NTEwMzQ4NDY=
