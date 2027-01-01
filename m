Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808872;
	b=ASdNP1+AbJNc73djQO3EfimVaQsYOwkTddYx4UEhYKKU7CqO5e1IXy7VzYasVDZNe4FS
	 Wn+CAer4ig83rXX9VA3S4bUZ3O9j8JHGxSx7GVLZ2vMQZpw908X8OnS6JLgOh9DBzXr2b
	 PBWrUT5ON6kl2WCP/aS53F040dmMVg3AOU5N512t0H29lOCK+7UTk34JFs+nw/Vh7fVpd
	 mNfhdNY3BO5POD3mp/VG+CArJvq7BYSL6+0N8wv+/NY2SQEZIPNcaY/Kyst/4pPg0V74I
	 xA82ilw/32hc/bcFA1XAO6pXTq6jRwJ4NTRDoNvpr3S/3oYlx1tELdMV+3E9CbRZznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808872;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=g5u8ug9amfi3IwhH4tjAgP3fnSbSmsfkUiuvvMb01no=;
	b=lEAHmz0aaPkBAH5JWRkvuCjBNctvIa0XnAPWL64hKxb571tMMPuDGhpYfhk3pj/10Qoa
	 5If3GRmRBLAIbejVLQFRkHDx9AHUsaDn7vc2N7ys24KmVREyBopQb/BhWRLOh4LhEmN16
	 0fSvvoN4ciVQdMRIfacYHY6F37P8f7+LecwoHS9B/G21aX1orHsd3O3ZgiiUGRqiuuPAT
	 nbG91DPedFsYv2MVOPhXqaUl605fBxjD8lXNALusQE3Bf+/BgGdRpanExPJsvQKYEF3uN
	 TXQKZJvvjtFQbR2tsmrBo/iuy2eSRkzEPnuFIba2sm7S/z34qCH1XLSmby5mvPszfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=D7DP2LPV;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CE5606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 13:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=D7DP2LPV
DKIM2-Signature:  i=1; m=1; t=1798808869;
 mf=PG9zd2FsZC5idWRkZW5oYWdlbkBnbXguZGU+;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:nNs61/VZnebGM7R++oMYvtH9P7S+
   aN1WNT5eOllgSyuqlOTB6j5rADYlVbE42xDhOYLuDqd1XkrmQXfZf5q3Wvv7EGRTMzUMqVzpAq4
   3KjFm2t2CGJkyZsA7FF6fe4cWq7jGPnfHzAHf+kaI0HAP9xObJtSujpJs72ztY2er3zQx4UPHGQ
   ag8mTR+SP8QQE9NUfpJOMdT+m93vz6G7D2+JJaLtEgVy1YIZx9l7//wHRTABOOAmvt97MkrA8LM
   8MG/9Uw6c3j84UUIlZEp2Yp1FrZqxm+as+YcJOfWX2jWLO2oKAY0GZiKbAdLEWnvd14PODwRDKI
   KWDT69N7n8BOrw==;
Message-Instance:  m=1;
 h=sha256:
   GtoS4r82NfFa/b/tycOJhMJ0RIb9G6aAbYlKowWw46U=:
   g5u8ug9amfi3IwhH4tjAgP3fnSbSmsfkUiuvvMb01no=,
  sha512:
   YOJRcO+LcqC84kaCZvU29K/NwJAamNY629YFQ8UNrSZ/pH4g0NBFUbmuECt/iPWJcGy5MHa400X6McCasICpwQ==:
   cA/7v5sXTSi1OOli8JBYNzQqCzzJncSlRTlkql7Cj4AIVm+isK3JoRCRB1F2TYOdtXMH9fvzFkPZLV91MSviow==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798808869; x=1799413669;
	i=oswald.buddenhagen@gmx.de;
	bh=g5u8ug9amfi3IwhH4tjAgP3fnSbSmsfkUiuvvMb01no=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=D7DP2LPVTJYxjKHagriSfZaUnR9nNFhzEUXR8Nmn7BTNKjCWwCxVqR7EB4gH5FPS
	 YhHgO5sfH2kYgt9DtJd1OcoKfv1PADcM/9EmOmoX1VcHheAGk9zMfRgwfc42MFKOh
	 qzdCNNMDh3qRGSz/AmLhFnoXTn75IKhRZEJrqH1SDBUzoVX+YJNNeUfbHByRXcb0T
	 LCYnGeaZu4jazxFPqQ5QszSSviI+1BdB6PaZgpguxewO/1psZdxiMiG29nWtwt5r9
	 cHXCSSx01RXvXWRjDd6FfTKcgcMPS+nDPFmi3gttqhctAooZ2Flm+kg54np6Z3WgD
	 NlIkVABn9Jker9nD0Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MNbp3-1xyHtu3M8h-00X1ao; Fri, 01
 Jan 2027 14:07:49 +0100
Received: by ugly.fritz.box (MasqMail 1.0.0, from userid 1000)
	id 1xjcMH-6m4-00; Fri, 01 Jan 2027 14:07:49 +0100
Date: Fri, 1 Jan 2027 14:07:49 +0100
From: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
To: brsp _editor <bardia.saeidpour@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [RFC] git log: an option to exclude commits by author?
Message-ID: <azelJdV0ZJbNIhwh@ugly.lan>
References: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
X-Provags-ID: V03:K1:3P6paAkqAjUA22EMgcHjKwiqe2qB5hwrHfVrdEhk3umG9FqF+fl
 ApJNgMYggVpiWJh5vkOB5lv0gjbpGNB5TTc03TaaeeuaiRMLOfxqi2iz07e8e8R44ynwYCl
 v7v62ZeL2teXjdGZHiwnFjGbT12dJIq4cfMfwKLUXKV3Q2ahxlgLxo0lOrK87WuF36oHIDQ
 k/SrH9ytdRgeBgUJVDXtQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:nI+I+xBHChA=;KukPwOVL+kiEYhTcW6aC++JrbWQ
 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

On Thu, Dec 31, 2026 at 12:55:17PM +0330, brsp _editor wrote:
>Have you ever run into this? One of our repos is updated by a bot
>(argocd-image-updater).

yeah. https://lore.kernel.org/git/aB3NDl518qJmQrJQ@ugly/T/#u

