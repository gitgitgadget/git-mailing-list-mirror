Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=195.140.195.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797693885;
	b=J9LaKZNaZM20+5YSmr2EzNqmXktmQEGRqizuFxNXXm0SZOY45us1XN5375+gYdMaIEc6
	 ijQgVW5mcpJrk/SyhgAvGkFwXmHtaZdXYH29ki1qRPUtb/XP7gQRvJBvwnlgCfs+FZ/QO
	 vb0Ug76r8NyNvvNWcZ4Pjr9Z/a2GKe5ufLOMDAEtVRNeG6o/fkUMn+9gJr1bVf65oBT72
	 Od/h+KDntp/xiaTB0MsGZcQw5ay1cDFfimJYOS/SpESvLpwuR2GQHPz1dAFXi90i81arz
	 wYxdA7DoweqAvOo/TTW56+0yJ47eHE8RfzLo6GZbw/fsacOyiwr79Y2Fkw00TgWyPeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693885;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Cc;
	bh=ZugRweqnn3v3zeuTxFnvUfoMwZ9Jt5P8k/JGXDYz2VQ=;
	b=d/ZdDNhuhoJIhqJy5QykwDOUujW4znK6yiqdHY7uTv3a2pi/0xMneBykl0TW0LxGcmR5
	 LtM07sfsYXEOE4rQ+UYO8iLLiWAFBet8TyFoiaMHWxs2M0IqGiwdrHCrNNFAMpxLmIFeL
	 efoLfWxCPBS/qwD0ByX6wkeWn9clPI8Ha7h4dZo6F+ewMA4Nx1xhYq3bJG6qb35KkY934
	 drtwwYMk/3a1E2XJFWQQNj9QhZ+AoSnGxi96EmylhC7C+dm0Q0t/zV5N8iWLUedtcXoQ2
	 2VbuUNh4Jc61e76ALRscWGy683AXdpu4mJvNDi2pR5pQTFG/2ixecec1t9wthSFuY/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=meesny header.b=IWpP+Gfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=195.140.195.201
Received: from meesny.iki.fi (meesny.iki.fi [195.140.195.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18E8606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=meesny header.b=IWpP+Gfd
Received: from [IPV6:2001:14ba:9c08:a400:514f:1061:d0f9:8220] (2001-14ba-9c08-a400-514f-1061-d0f9-8220.rev.dnainternet.fi [IPv6:2001:14ba:9c08:a400:514f:1061:d0f9:8220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: jaakko.luttinen)
	by meesny.iki.fi (Postfix) with ESMTPSA id 4js7c41qtTz11xR;
	Sat, 19 Dec 2026 17:24:35 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=meesny;
	t=1797693876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=ZugRweqnn3v3zeuTxFnvUfoMwZ9Jt5P8k/JGXDYz2VQ=;
	b=IWpP+GfdadoGIo8L+jXS44ft5RCw5VnjbWNoineLPD90l6s3hOHXp6XTPN8JLxHMGgfE8H
	++1e4VWC/TqucZ6ZAFXBcj9CnvnmztLjxeqQy7gT540jNPwOxa+JJsmy+T1Enx77Oy/iaV
	p4tp8+c8NrWt3btB6mIQGlMawY+Q/MQ=
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=meesny; cv=none; t=1797693876;
	b=Jf57zFL1hMAGwkte/snsf1YYeFn+N5tdg9ugGF2MVxPjb/LRwBog+jN4sbPemCbeVo1IqJ
	Rgc3aSvnjYzdFgYSnCkrz59xFsMVHos8R5RO8y6lNYqSBaSdyOlPN5KueuV3NcARPfCBRC
	IPJ8N7aR4UyW8Q/sMki/5Sz7zBAaTlE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=meesny; t=1797693876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=ZugRweqnn3v3zeuTxFnvUfoMwZ9Jt5P8k/JGXDYz2VQ=;
	b=e7rd9y84Fr3UBY335ubDBw+wFObtCnDvH9OOJulOpl/u2iu/t7XaHf7xmxRzdd2lHd0ZE4
	xpDXwXcAiT3ngJQx7zAftrg5SF4niyvTsu9Yj9j2zsUo8rffOJMxRdhZ7W4jQByhLHNnFw
	EYlnellCYnlzC15wl8c0lY3DCYNWYQQ=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=jaakko.luttinen smtp.mailfrom=jaakko.luttinen@iki.fi
Content-Type: multipart/mixed; boundary="------------Zun67CzEpj3p1RUqp7dzBITb"
Message-ID: <ccc04bba-e2d1-401f-af16-81cad50d6819@iki.fi>
Date: Sat, 19 Dec 2026 17:24:35 +0200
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
Content-Language: en-US
To: git@vger.kernel.org
From: Jaakko Luttinen <jaakko.luttinen@iki.fi>
Subject: Fix Secret Portal support for libsecret credential helper
Cc: mirth.hickford@gmail.com, dennis@kaarsemaker.net, grawity@gmail.com

This is a multi-part message in MIME format.
--------------Zun67CzEpj3p1RUqp7dzBITb
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

I had an issue with libsecret credential helper when using it inside a flatpak-like sandbox. I expected the helper to use Secret Portal to get a master key and use file-based encrypted storage for the credentials. Apparently, it did store the credentials there but didn't fetch them from that file but tried to use Secret Service instead of Secret Portal for some reason.

GPT-6 Luna came up with the attached patch (for version 2.56.0). I tried it and it seemed to fix the issue for me.

This is a bug report, but feel free to use the attached patch freely if useful.

Below is the message GPT-6 wrote for this email.

Best regards,
Jaakko Luttinen

GPT-6 Luna:

The libsecret credential helper uses the backend-aware password APIs for storing and erasing credentials, but its get operation uses secret_service_get_sync() and secret_service_search_sync() directly.

That bypasses libsecret's backend selection. In particular, when libsecret selects its portal-backed file backend in a sandbox, store can write to the encrypted keyring file, but get still tries to contact org.freedesktop.secrets.

Use secret_password_searchv_sync() for the search and retrieve the result through SecretRetrievable. This lets get use the same backend as store and erase, while retaining the existing credential schema and search flags.

The patch applies to Git v2.56.0.
--------------Zun67CzEpj3p1RUqp7dzBITb
Content-Type: text/x-patch; charset=UTF-8;
 name="git-credential-libsecret-portal.patch"
Content-Disposition: attachment;
 filename="git-credential-libsecret-portal.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2NvbnRyaWIvY3JlZGVudGlhbC9saWJzZWNyZXQvZ2l0LWNyZWRlbnRp
YWwtbGlic2VjcmV0LmMgYi9jb250cmliL2NyZWRlbnRpYWwvbGlic2VjcmV0L2dpdC1jcmVk
ZW50aWFsLWxpYnNlY3JldC5jCi0tLSBhL2NvbnRyaWIvY3JlZGVudGlhbC9saWJzZWNyZXQv
Z2l0LWNyZWRlbnRpYWwtbGlic2VjcmV0LmMKKysrIGIvY29udHJpYi9jcmVkZW50aWFsL2xp
YnNlY3JldC9naXQtY3JlZGVudGlhbC1saWJzZWNyZXQuYwpAQCAtOTIsMjYgKzkyLDE3IEBA
IHN0YXRpYyBpbnQga2V5cmluZ19nZXQoc3RydWN0IGNyZWRlbnRpYWwgKmMpCiB7Ci0JU2Vj
cmV0U2VydmljZSAqc2VydmljZSA9IE5VTEw7CiAJR0hhc2hUYWJsZSAqYXR0cmlidXRlcyA9
IE5VTEw7CiAJR0Vycm9yICplcnJvciA9IE5VTEw7CiAJR0xpc3QgKml0ZW1zID0gTlVMTDsK
IAogCWlmICghYy0+cHJvdG9jb2wgfHwgIShjLT5ob3N0IHx8IGMtPnBhdGgpKQogCQlyZXR1
cm4gRVhJVF9GQUlMVVJFOwogCi0Jc2VydmljZSA9IHNlY3JldF9zZXJ2aWNlX2dldF9zeW5j
KDAsIE5VTEwsICZlcnJvcik7Ci0JaWYgKGVycm9yICE9IE5VTEwpIHsKLQkJZ19jcml0aWNh
bCgiY291bGQgbm90IGNvbm5lY3QgdG8gU2VjcmV0IFNlcnZpY2U6ICVzIiwgZXJyb3ItPm1l
c3NhZ2UpOwotCQlnX2Vycm9yX2ZyZWUoZXJyb3IpOwotCQlyZXR1cm4gRVhJVF9GQUlMVVJF
OwotCX0KLQogCWF0dHJpYnV0ZXMgPSBtYWtlX2F0dHJfbGlzdChjKTsKLQlpdGVtcyA9IHNl
Y3JldF9zZXJ2aWNlX3NlYXJjaF9zeW5jKHNlcnZpY2UsCi0JCQkJCSAgICZzY2hlbWEsCi0J
CQkJCSAgIGF0dHJpYnV0ZXMsCi0JCQkJCSAgIFNFQ1JFVF9TRUFSQ0hfTE9BRF9TRUNSRVRT
IHwgU0VDUkVUX1NFQVJDSF9VTkxPQ0ssCi0JCQkJCSAgIE5VTEwsCi0JCQkJCSAgICZlcnJv
cik7CisJaXRlbXMgPSBzZWNyZXRfcGFzc3dvcmRfc2VhcmNodl9zeW5jKCZzY2hlbWEsCisJ
CQkJCSAgICAgYXR0cmlidXRlcywKKwkJCQkJICAgICBTRUNSRVRfU0VBUkNIX0xPQURfU0VD
UkVUUyB8IFNFQ1JFVF9TRUFSQ0hfVU5MT0NLLAorCQkJCQkgICAgIE5VTEwsCisJCQkJCSAg
ICAgJmVycm9yKTsKIAlnX2hhc2hfdGFibGVfdW5yZWYoYXR0cmlidXRlcyk7CiAJaWYgKGVy
cm9yICE9IE5VTEwpIHsKIAkJZ19jcml0aWNhbCgibG9va3VwIGZhaWxlZDogJXMiLCBlcnJv
ci0+bWVzc2FnZSk7CkBAIC0xMjQsMTQgKzExNSwyMSBAQCBzdGF0aWMgaW50IGtleXJpbmdf
Z2V0KHN0cnVjdCBjcmVkZW50aWFsICpjKQogCX0KIAogCWlmIChpdGVtcyAhPSBOVUxMKSB7
Ci0JCVNlY3JldEl0ZW0gKml0ZW07CisJCVNlY3JldFJldHJpZXZhYmxlICppdGVtOwogCQlT
ZWNyZXRWYWx1ZSAqc2VjcmV0OwogCQljb25zdCBjaGFyICpzOwogCQlnY2hhciAqKnBhcnRz
OwogCi0JCWl0ZW0gPSBpdGVtcy0+ZGF0YTsKLQkJc2VjcmV0ID0gc2VjcmV0X2l0ZW1fZ2V0
X3NlY3JldChpdGVtKTsKLQkJYXR0cmlidXRlcyA9IHNlY3JldF9pdGVtX2dldF9hdHRyaWJ1
dGVzKGl0ZW0pOworCQlpdGVtID0gU0VDUkVUX1JFVFJJRVZBQkxFKGl0ZW1zLT5kYXRhKTsK
KwkJc2VjcmV0ID0gc2VjcmV0X3JldHJpZXZhYmxlX3JldHJpZXZlX3NlY3JldF9zeW5jKGl0
ZW0sIE5VTEwsICZlcnJvcik7CisJCWlmIChzZWNyZXQgPT0gTlVMTCkgeworCQkJZ19jcml0
aWNhbCgibG9va3VwIGZhaWxlZDogJXMiLAorCQkJCSAgIGVycm9yID8gZXJyb3ItPm1lc3Nh
Z2UgOiAibm8gc2VjcmV0IHJldHVybmVkIik7CisJCQlnX2NsZWFyX2Vycm9yKCZlcnJvcik7
CisJCQlnX2xpc3RfZnJlZV9mdWxsKGl0ZW1zLCBnX29iamVjdF91bnJlZik7CisJCQlyZXR1
cm4gRVhJVF9GQUlMVVJFOworCQl9CisJCWF0dHJpYnV0ZXMgPSBzZWNyZXRfcmV0cmlldmFi
bGVfZ2V0X2F0dHJpYnV0ZXMoaXRlbSk7CiAKIAkJcyA9IGdfaGFzaF90YWJsZV9sb29rdXAo
YXR0cmlidXRlcywgInVzZXIiKTsKIAkJaWYgKHMpIHsK

--------------Zun67CzEpj3p1RUqp7dzBITb--
