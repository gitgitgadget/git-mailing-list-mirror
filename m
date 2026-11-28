Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892619;
	b=KXVIeUiQZpJmg6sFLVYH4l9TBdaotuDeVJxwK6TI9Ype9JLteZsOXppdLkfkTZZQPJht
	 LeBDivY7Z+4AuYEJdaR9rfBLLJJqGaHcEweb33kESiqxqTD+goZ60O5DuawxYj0Ahm2b0
	 1yvCjiU/Dg+/wbmQSLAEMs93wuVwbpcmb17djrA4TJLgmBZUXEuDidnIzYxDwcOH7DzC9
	 yC06eHZkp+CWW7ZxPLoUmf9BODGPGJTh4SeRhja/rLQQyqUAVb/T2YVgk6dUNY3FLZoqC
	 eH5BlSWlJPOjfRseb/96iSIoTstqGSDOH/UrBMSVSV4XXl7zKcOiC+sLqK0GAkvfHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892619;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yGy5RmpAFFcREEVInoZDhEtjNc5NQlHNxYl0+WDWb/o=;
	b=qqZvz4TjaUhClTBkYKxkox/RXvgB6zpypie43LyYlBu+FXTAkzbYkOHuGrDlaasPDEMV
	 hTQOTZjQzFktHb1K3NUAOV6jqTzPw08rflwZ7EVfl52fo8kRfPY21LEhKFcAyDSi3Fkhp
	 /Oj8vC7UrJsy16Fm7KrlUkvUshI6r3EFoaWCEoBsGqwMixQo6lq12lqtLvSvsCTVGqHhF
	 KfScYSDzq13HYHavseW4OWy74b8ED8Z1iX7iyboaH403lN7t9lYxkFqcTvQXrV8iepan9
	 sV0utZE5hv+Je0bMWrHfUIHlqUOgyiZ/kFBwju409AQ20dtW/iEDkHepvpCbEkrbhPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=DGkS8gVE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ycrwp5mx;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E93606A31C
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 19:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E93606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=DGkS8gVE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ycrwp5mx
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 783FFEC08CB
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 14:03:38 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Sat, 28 Nov 2026 14:03:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795892618; x=1795979018; bh=yGy5RmpAFF
	cREEVInoZDhEtjNc5NQlHNxYl0+WDWb/o=; b=DGkS8gVEdrOBvPAZ/jetekpgYc
	APdszf3hV+qLzPd3R9bI9S492+fgFBShfuYFVsx4cqm5zxr2zg9uWymMNVDMDZkz
	Xb/vNciAHTvpT1Y4QKKCtceyH16kkIl8prHICxqgqod2Zw6Abus7W2INBQYMg0yV
	shahzcBcVaJD3Lz2YcNy+UQSkQszODM6C2wSBq+grSKaOHHwpV7T6lb1/FdLx4F7
	yw4+C1yt7No8khOby+acua07pOz76nJjkDEyiiy4zkKmnnbkFGBzqbpH9OSAoBbF
	4siCAmCT3YeGKdH8oE07W6gjz+BHV0796yXFzihYFAY0s+1tCxXj8Fgpb/mQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795892618; x=1795979018; bh=yGy5RmpAFFcREEVInoZDhEtjNc5NQlHNxYl
	0+WDWb/o=; b=ycrwp5mxHrYpLDm/Thj1kbaLubJfkwOoV7b9QLq9V6hHu9AM5pd
	J3CYNAi4v9NFPSlGImo2NeCBfWlK8Y/p09qLm3jvzQwP2pXcDzKGzDdLc+Vak2xd
	F614WkNYo/N64emirHEFmb3i0YOvVOpBDQ/cd3GS7e/tvpbp3Ki1L+A6Smr5426l
	CKY0tvGiQCP0jew6q4SgLTNW/SCBvK2xC0EFW/FQhwon/EVfy9C4yOb+r0NEV7sj
	yNWQyLfiSG4mbeI4X4sA/zY1d7lZoLvwtOdQPF7I93h1cNhGxhzpo61Uh3L+0kO7
	j6f4Rcr4zxF9cZ/M7XltrnMe/j5XntIWMMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795892618; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:IVWQsFCjWxOvIplRVpaWbU/Xlr6Y+oQkITQ92CAJ5/2HW0S
	LEN8pAq2yND2pEiN2wx/2eduFG58Ikf4W5LYUYhxZb5hCPt9qm/E1VIRB5OvTUty
	2anBUjvxzswGcdaOpbnlznD/SvG++ZbNWZ4HmH870xEMXOt5ddBSyvJ2KXkcS6h0
	oGSAi4lrYPEtilRJ1aikhnPm5uYG2gTKTyNPRBDLvUAEn3BML63+YEaNr6vidVLl
	pmIIQE9VKDxnvpZsTtmgs2ffjry/a/LglYu9qzsOUV3hpSH6tLRdETI+FGKxRFyd
	zj/E+urdhMK5LrbF8Vj922PMloq7MqOczpHgTTg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:h03ZuKdomZHeq4GpOoFCGlI2iUBERmGXdK1mSZR9SeM=:BDi8cA0krxYsFP1oMjpUJdWYhZO7EdPav5tzGLmkPZg=;
X-ME-Sender: <xms:iiULa0tX5BMfQ8Kr0vYCUoeORi3KrHy2_GzSgN3kYOO2Y1U_amPTHA>
    <xme:iiULa4dN-YRhJrQf9rUVnaCmjg5WUuAdexVrYplxEYYZbgbRWG5Z5NI9U6Q3LZifA
    grrejkNfo5gnCOsRJAgpBdzDaffr5ATLdB4xvRXDzl9mnYspl0N9qY>
X-ME-Received: <xmr:iiULa0xaK5Lpw42DVou4iqgfUGF-4yjrbdM6wFOAXuzbUH9tWM0P_lkLcI_iZBiCgUKIkUB5eUwgi2eOma7KiQrJoRVHRfoaL0Ihi3E>
X-ME-Proxy-Cause: dmFkZTEh27TQnNPr6K/5Z8PHP2fV8NUDL79uQLmiE1qxBXXatZ6MMJnbJpUC61dv7amNaH
    GszHDCZVQLmwBGUDuCSsMR4Jauy4m6PueFW/s8usZN7SCjSyU4jclhWYpGeezZnB/1Ra2T
    lJ/ntVKk2VtQI7nh2sTD5bqdlOCFO2fWsADj7TaDLM4d2Uw4qLzsHyZn+OtFK/DRW7ZhiU
    4+expJt3YUArCUlXR1VAnF15hLbohlzt/hF2guh+egv5TrrFWLnTQtTbu3z8ou1pHs0bKo
    +lq3JAts1xLoqs+7fiJGRBHc7g3salAYb8+307Hnr/6K9qP1fSIRSMc96kD+B4VrAn7rBR
    L3a+BPiBrY35wWa3QnRK0gwzboYnRtXY5i0meBevHAKEfSqE/9hZ9lRHV6DreapKI3X0yS
    jjK7nDx1BLbcDQLiVCURukxksn8aMYkyVRaEU1BiLDohDt5/ZJGVsdkAMRulQ2m4EebkTM
    vzqFGc7zcl5f75qD2xSPXuWCvnozgJMCpZ0781qSWrpiZA54M/XhfchSc0x+XLzwAm1xvO
    rkVc/fne4C8P7Y+7rYxGH1X5tOeuql9Zw8zIJSm3vShrrbNXzpGhYlttl9u4EUXVy5VVrR
    09K8lI4G14L9iBzhY7flTLnbWaM1h8Q89yyk7KIPTM3L5qc123fiFsS88K5g
X-ME-Proxy: <xmx:iiULa2HIxS5a21WZgB7uvvdwn-VsNlnBYgiKEfOgNr8cou0TpSjtwA>
    <xmx:iiULawyt6iBKGyOt3EmPdZGzuGtljqN-aziwzviKq8zRu_0kbl0a5w>
    <xmx:iiULa_vDChm8CpAKa_NYpzlDVl2aUjNWosTIqQvklg8KmsDPIsjXvw>
    <xmx:iiULa10H-DJAn2HSipyfpaEtUo7HGVdFWoYEQK8U4P5O3WXpf0TvMQ>
    <xmx:iiULa9A_efgAMaraMmYNyeN4ujnmy09QrC7LD7GmkX32TiLt_flRGNwA>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 28 Nov 2026 14:03:37 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matt Hunter" <m@lfurio.us>
Cc: <git@vger.kernel.org>,  "Windl, Ulrich" <u.windl@ukr.de>
Subject: Re: [PATCH v2] gitignore: rewrite wildcard description
In-Reply-To: <DN6NOUP5N3QB.1F84PP4O8PYYW@lfurio.us> (Matt Hunter's message of
	"Sat, 28 Nov 2026 02:13:06 -0500")
References: <07b3498d83424cac87221724b371839a@ukr.de>
	<xmqq5wyjxgyn.fsf@gitster.g> <xmqqh5hx4jz3.fsf_-_@gitster.g>
	<DN6NOUP5N3QB.1F84PP4O8PYYW@lfurio.us>
Date: Sat, 28 Nov 2026 11:03:36 -0800
Message-ID: <xmqq8q2cwzg7.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Matt Hunter" <m@lfurio.us> writes:

> On Tue Nov 3, 2026 at 5:40 PM EST, Junio C Hamano wrote:
>> The documentation for '.gitignore' makes reference to fnmatch(3) and
>> FNM_PATHNAME to describe how an asterisk "*" and a question mark "?"
>> behave.  Even though it spells out that these wildcard characters
>> do not match a slash, it does not say if an asterisk matches an
>> empty string (it does).
>>
>> Rewrite the section so that the readers would get a more complete
>> picture without requiring them to know what fnmatch(3) and glob(7)
>> says.
>>
>> Signed-off-by: Junio C Hamano <gitster@pobox.com>
>> ---
>
> I see this patch has been stalled for going on a month with no feedback.
>
> However the rewritten section, with its new explicit wording, looks good
> and clear to me.

Thanks for a reminder.  I re-read it as if it were a new submission by
somebody else, as the context that led to the patch has been all paged
out of my brain ;-), and found a few nits.  I'll send out a v3 now.
