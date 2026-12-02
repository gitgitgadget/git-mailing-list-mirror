Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201171;
	b=zgWZ+K7V7kMS0iNZHUGAVUFgaVu0rdYoJ2nErTMIo7FfGHKguPs8+pwoHKal5fmYccJG
	 YtC19L276PGpwwlsmORtHKvQalu4y6SD9H7wfNth8mfsm4TCmk2YCN4/5YFvzs+pJx3VJ
	 yCLe/WD+7ivBKXoS010bgxJnhec3nIwIOUNCnxwso60UH8T55V48HFp6KhnGEIHV0MPrW
	 Jf2dVeeFEK1iDoLL5cym2Dm+RltVPq5r3B6DT0t1iM4HzhK+8Cmk2YgW3UdUWApfcJUQl
	 hfjfQd7YEJHFjJ4V8aIgalMCZPVTdpQstJuAzgeOBs9l4YHyC/44CQzuj520NLFNjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201171;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=t/EVrOxAahoFZepHCj3Vj+VsQck1d/eHx5ERhf9Fobs=;
	b=w0YawcyyhwvuAOE9CenUBCx+H9qcwpLITkd9QsA+Rl8cFofR7C8OGZW0rOCyB/wIqd9B
	 Nu7iWItYt5KDr7kNQbZDnpr6fODBwphgFSZQiSJAcRdycGcoVP/xgmeLwhLBOQTNC6poj
	 kfQYURN+GpR/GZvRTlruujtltFAaXpAfRShDBFUQXLithO3541p1NaBgW87hFwd8H1nAp
	 7YwzHlMK+sn01Yi1ggMOkSdvx60hmKlkRKZfu0ptW/vXqa5TRHfi1U7HlyS9KXzX0zw5g
	 7tQIO89lYFv1koLql7w1+XVjyBduCelpQyncUjlZkf1wXTHwJNhciELOr4bCiUQJviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=hNcaFf4A;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AxCNRUPW;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E53C606A687
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E53C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=hNcaFf4A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AxCNRUPW
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id A5533EC04CF
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:46:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 03:46:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796201169;
	 x=1796287569; bh=t/EVrOxAahoFZepHCj3Vj+VsQck1d/eHx5ERhf9Fobs=; b=
	hNcaFf4A02Hpq/8KwmcY1VMLiMOMYyYKWc3oMa6HmGmVgUVTib26jYDE1kX1uAll
	v00O7jwi34Fvot2Es9HhJtZv2K+CNWAXcB28vsZV+7vniffGJu9iGHpXi9MInWkZ
	UNc+4EUekMp+6uTYBw9U4eaNsPO3D5z0MgX9sdxXmBHuUVnuT9UT3KEUOMXjZyjt
	I6NkII1oXgQrGuDYqerLMn4X48rA27Z59TmLpaAJb8x/E4t7ORd+3m4xB3pQCrgY
	zb1c0z9qy9FH9I9DGRbuYuR488wiYLjHC6uc14wBlTJ/573oq/oBY1U2OWV8DnOe
	DzVx/ZrG5dUJ3VR6RjugWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796201169; x=
	1796287569; bh=t/EVrOxAahoFZepHCj3Vj+VsQck1d/eHx5ERhf9Fobs=; b=A
	xCNRUPWUwTs90UgpoLUyGKkpQxAuY45ZZf0Hpc6N5sG6UHLmx0+I0YqZK4fviDOO
	QpAGiVcjD5WE396vyH+/m+ix7PTjTga1y6GUi9sA96uxDABufLWKPOsSKOAd9KOp
	xe5OLzXfnb/PsAJpBQlSg0r2RRvuyL7V5RJH5tyfD9CeE4zBIQC6ML60QrYKAk9i
	4c0FcI4/5u8qk+YRq9P4MVRxqBtyuBsg9NPaiF4aH98kkvRJJn5i0MtCjuTIcJKr
	Fe70GntOj6N16ScyVzv3uQp2KdmBTEo/suQIYyZxTtFJge6sBGbeun0OdosQj6mD
	xrLLSGV5ZcFg5UvYXthAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796201169; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nSISPirtSuQONbzQOIeQJY+ManqDGOQhzX9u1pwsz488raf
	9tREAOmrrEbspIxz6qw0RxOJdKoxqNgTt+hejkriyCGugNE8wMFoRgW+gG3bXduc
	OVx4vesQv4gmnzMjwMt7JPJG6A8YBuDponoYjq7LLeka5vdJYBrZr3R/hrMmi02S
	xP40S/mk1uLs/eGMjg3L2v5cbPpXDRarz4hWk4BGVmfukNfmc7Z75e6wkVSMdG5Y
	j2i8tpgFxPpZSPl8+iO3SvPjDP8QU2JkF1lIGtSg00Txac+A5pjZTKg6sicl1S3X
	J27LNYW3zRUrxP2ZMLYqGxhk5zJNVspBTGuMrCw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qnrwwhF/EzUpygDH+07jGILOVH25tX58TX4bJiD412E=:3HCHXx+6aWjzo2AZ+vT9ZpSG8Ha8c/pTuTifw35CV28=;
X-ME-Sender: <xms:0doPa7x88PbafyF2nPEtg13RCmauBIz9xley4M4d5ojTDQDcxWKubA>
    <xme:0doPa6v7l-uaFvO4WKLsadV1xhYF4vtnWVOnlm4baoHpmPqaJnhsRjw7GQVgnTfLA
    Vp20BIKPnOaPpvsA2MADx_rZrvtq8NdNcoQfyv_ElABiupD2vvEfA>
X-ME-Received: <xmr:0doPayvS81vaPe_weZWs1aceUlyjl4jjfDXG_ypWt_Y7IalPYsp-kg>
X-ME-Proxy-Cause: dmFkZTE7HY12wHOLmTsaOW4z7VmVanGxszY4EoNlG2DfkRr6/EMrVOEZW2r9zQ4EMBGpsx
    VXVI9Mr5HtBEe2/nbQm9HXC8Zjs9f+UPBDyBUi8sLmogOAXttzfk0s7ov4YdIWMMi1sQNk
    vh230y8vKMmtL23edJL2Yo57sIojtz00tvQvA9r0WjP+3dCV3OMmoFg2bhJMSLFYV4PuRu
    sfpZCt80sbbvtrZ3C/TcbELlHC5VVp22qmHISTMJwqwh67/TXJSi8iS08vsC+YFpAsORfl
    CalUvpugMgLSECqRaOL32oM45Xq0grPc7gcEHo63cXZGb3BMoMLzehncQSy3KB4yOq3yP+
    XSs6grZikP2m4aAZ92qOKHLcNmeO6patSpG3tx313OXiq4lzPHI7lc/TgkuqxcnxbnifX0
    J+V00Zg6A7IkWWD0TEsS8zmM/wsV81s2XMZ+at19WicgCdtwwAMv4c3qh1LJnpfqqfLEuj
    bMELT79MwEKI7PaZw5Oq0lowh03pKb+7yvQjZeUCogKrZnce9eJNbEtNgoFj0S9WRdZaA7
    CdK/g+f7MZ+uWLa8tGOtlzCwz+tyaqkuIzbweeciHS7CATB4Xr1vf/XQFuVyQQHkr1ht8P
    iaQl8kr7CfUdKwvYAmCDId7orx8dU6CQiDpV0SEBPhH4mgnzV9Ts7XWrB34A
X-ME-Proxy: <xmx:0doPa_OhESjCIfkZfDKGXR0JxxoXj-aOmH1PvneatwEUo6_0EvvlQQ>
    <xmx:0doPaw3CZ1dWHo0F6sZ5AwluYKNIzQtMSfs2ElwSEoFLYBc1EMYdqQ>
    <xmx:0doPa7POEqRHsLAi7ri9MSH--T_zoKKzenwVTmOvLItIGF8EWhYSFg>
    <xmx:0doPaw3ejfbzXSoG9uZFo0wf8FgruM6BFlO7IRAlnabbDcH32BYVbQ>
    <xmx:0doPaxX7Xqjhz0ufSBsZU0cSZzSS9kWD1NQFYSIJeYtQ-QtlAaOeJIpM>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:46:08 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id cbea14a3 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:46:08 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 09:45:51 +0100
Subject: [PATCH v2 4/4] Documentation/config: fix typo in
 "maintenance.reflog-expire.auto"
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-pks-reflog-expire-performance-v2-4-17b2d6dd4867@pks.im>
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

In the documentation of "maintenance.reflog-expire.auto" we accidentally
refer to "maintenance.loose-objects.auto" instead. Fix this.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Documentation/config/maintenance.adoc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/config/maintenance.adoc b/Documentation/config/maintenance.adoc
index 165102518ce..7066fe0e168 100644
--- a/Documentation/config/maintenance.adoc
+++ b/Documentation/config/maintenance.adoc
@@ -116,7 +116,7 @@ maintenance.reflog-expire.auto::
 	negative value will force the task to run every time. Otherwise, a
 	positive value implies the command should run when the number of
 	expired reflog entries in the "HEAD" reflog is at least the value of
-	`maintenance.loose-objects.auto`. The default value is 100.
+	`maintenance.reflog-expire.auto`. The default value is 100.
 
 maintenance.rerere-gc.auto::
 	This integer config option controls how often the `rerere-gc` task

-- 
2.98.0.rc0.245.g55e557da3a.dirty

