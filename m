Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796082663;
	b=jtuq+BzVTXO9U61THdxepCL+HDOFdvumtn3X3ZJox9KP8h5M0BIQ906BTZTHnu/lxn5S
	 nVVITONprJ77oEmxn2CEjSzIu4hZI3CNsxiGi2q1LhNLoPT7EUyFCv5km8jYvL68nvH9/
	 uJ9eKrcbKbeWewICsj6+6gr/bPbTjDsG6+ezBQy8Vka1yENwBAHfUrMB3JGyKcUgh3elN
	 lsVMuTHei237FiP2gM/BsDu0vXiq3vcmVgg+u2rTzD3/xjuFTtxoDklIUMTm5XXMhfw8/
	 K/42dZUXdN3/Hsyw8rYLYBFSMEhFcYwxnlJNfbqhu/vPpRvqiI4rVgAXDhf5Iid6hVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=83g31O7TKYEMxoMbHr0V1U2YBKAd1doQX5oKSFsQcOc=;
	b=FrzdGqNO3WuenOR9FhT2O4yVfwyRUw7r6LU8G2UxQdj5hv6zkmKV/SscYUF1Yy9+jlI3
	 ror0gbXYiy8ZxrhVZA103NqCy3TvL7AhTtsdz9TlTPqOzH9esdb6sX1dUuVyh2C4w3IC2
	 WGAFqeCadpP35sz/lwwN2XjxR65wZsAQ1kjVXwOVlyrQhFcaW+7rLwH+9dCs2x9CkjdQl
	 OA+Dgcp0Gy//LNuH7ZeksDBDCFVR/ZULWrjQybn/rlPF6Ynb6bxkkBvHoEmeA1WNN3oP2
	 E4sW+cZWXM5YXFo92dnkoQTt9gZ5NxB+8aDH25Bb2rhwMvAtJba3kbp+S4ix780yV3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibAFaPSM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A4E606A32D
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 23:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A4E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibAFaPSM
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b563e32936so6706906c88.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:51:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796082662; cv=none;
        d=google.com; s=arc-20260327;
        b=o3ceyLJ6hIqBid1wX6pW4SpPfUXoqIbyzbzAXfrOs1+9AhJw7UG8VassdAVtfRzghL
         GMlh8XNfa47C0GeSlt4vw/zQ/M6w3bB9CUy02PjIs3OernrGEF+T0oljvsE1AsFp9a5c
         e78pDHzLO0m7gstIQNB4TZ3dbEx0uydud5HvUijGh0Aq702t/Dha6T+O2FUyKR0VI1W+
         XkM753v7NHEpJluRqpK0uesDqEei5Z5/QhFZZgCUcLBTlZY1p40PrtbPqSBORt1UGuyO
         ovC3Jcm0ljezG62MJALBo+JcapVq5J9MiwaVfCA6O3A2bgJuEetij12+06m+SOnMS0pj
         aXDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=83g31O7TKYEMxoMbHr0V1U2YBKAd1doQX5oKSFsQcOc=;
        fh=szIIhz9HuXoQXVQ7lpxSfRjJOHRBI2TL8kJy2xAJu7E=;
        b=fG0Rx4sRzcGkNtBSIaVdkFkDh73Z5aJ9SS4imuauJCCpsdl3MvMpMwwwqU6HtBKbUl
         oI5eTkcK850pdeRZjvAyMcYqHh9byPJLFvSoRLYYxUzExZRbRCX5SEWwJJpUEpuv0IUa
         8b4h6ThouLYh69DroHLRyCDF7ViyaN7l+sWAKEcAvr3pv2lKQgJcZ5vpqkiX7VqHZDWz
         0h/tMiKL1BGL7EwNoiCya9Rv1+BUH5dkYvvU2MQ8/poD/DmpECVKxhu5L8QNwiQFt4xM
         7eiru263iejuzL5V+AWFFQpEC84hZSiq+UzTuUSDsAoE5lGmk/DgfIZoQdra4M92jTtX
         ZsJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796082662; x=1796687462; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=83g31O7TKYEMxoMbHr0V1U2YBKAd1doQX5oKSFsQcOc=;
        b=ibAFaPSM1i+mgYX8i8aPwP4b7qzXSJCS4qGo9UtNfgZZ5swOgTCTW8fTobZaAxFapA
         NUgiBtA4PC5iY0aC1J0ICcNRGV/rmWnDU4UCm4bmKfW8cxyG+z+HhWMuTObbdYOyo60N
         1vrtjGca2YXBUdEBhdZ2rBbtThk2GXYa7ZgMULYeutaIFzWweb1A8msByvImRp15S1Xs
         y3R0FZihg01GqWZ1DZSjn5ugJeZ4cW4dmVf7FN0qJc6Tz0GlJ01GLhvPD4FoVngIAout
         WU5Yqx9TNMdtUO1o3kundMdkAafQZ8oBljYJucflzjshiPr5V0CBKh4tsL5qz696NY2l
         8s1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082662; x=1796687462;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=83g31O7TKYEMxoMbHr0V1U2YBKAd1doQX5oKSFsQcOc=;
        b=yDP8DkMwSZ+zpXPSSBgNUXVpymlP6y8a6LKmfVRSLgfuV003065i4xzl2Wch3ih0Fx
         XYVnt1CCDZKCE6qdpjGt/lkGH6uin/mNYJQfxJjWyvnQ44SsZlSihZniz/Sf6iR7Q2CM
         rU8HBvOdEZdw1CoMLw8nmUIvOTlALy0G8pPG3ouR8iEDJBpMV2LhssGu6FzyM5sS4xbZ
         BbJkAIrrmRQpqcGlgVVJgua12FTwTt5DXQxDudd5DIIwuowWYPTStICkt3ON5UxPv7ht
         oNR2o2P40zRbWtYyB0FpCYs05o8dAJlF+uJkRQYWRdHC1Z+N6y7nYzTvuoFfjq1qrA2E
         WwkA==
X-Gm-Message-State: APuU4Z/LLIyWhQQ/dOW99TUw6JKsbaxdhe9WZsabeDnaNOvde29X48Cx
	atuKRERCEW8pZIYSDM6QA9E4ZMXMvJ6I+S2cdYi00hi2A5Av1raMuT0nluDMt8ZnYLBfWdv7JtL
	BsRdjJtYvZjF5QNToV2LLQ6VyUqaYgvDCjiWl5vQ=
X-Gm-Gg: AZFdTZfR46mtG8iKiYWbAUuXbNpJwjPk/hov0zQIJjPxTLzyeUrt942PrCBKjtKbLpH
	j4Mkn9jC+qKWZRjWnlg+gsfNtsQ0HgGInP257y+iUNpOf8/jT7Se35jYIMGp1rIq+mLOimofa9V
	Vb8QSDBWFrGRLnhu3dHbRSVGAYvuGw0gOqKpuawSqlum4zw0uS9bNgRjFzlUxSYH0dKr+AWhR/2
	n+TRcVOoghO6fcpyhvMQzaAz84tK3Nc0ILuNyXjyQE3tUJ8lu0juwRc5EBGE1Wv0SwMrYh9x94U
	SrusszVSPBQ6Q+c9WHhuxRdTj84U/A0Ab+jx6NqhVmY2vDTGUxtQCZKSzsFWYh0gWx6RAd3BT6e
	UmJELxTnlR+U1JtahSt3Y+ykk1frGBjIxQ/MuyV+O/9J1eHec2yERLjh3sT5TxDf64opCB8f3mj
	ZxHSgXBvwZOcadXa+d6urqshJ2Ue+YQLpX+Sg+qKNZSqK6bo0IH5L/AVCstDuLViHLNr2F1m3v0
	TfCUxi40QzF1alSiYHdjQNK
X-Received: by 2002:a05:701a:844d:10b0:181:5cac:8f27 with SMTP id
 a92af1059eb24-1b5824b61d9mr20517649c88.35.1796082662487; Mon, 30 Nov 2026
 15:51:02 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Couder <christian.couder@gmail.com>
Date: Tue, 1 Dec 2026 00:50:50 +0100
X-Gm-Features: Aa3M54px7FbipV_npfIZ1JiXY7-u_68a75czPpMzi_JE9epmgSqjZ9oVLfkcRFk
Message-ID: <CAP8UFD0g8mCfPi0dkySDSPfncP8tBqVzQ3oOLCfr1xdFMoSBNA@mail.gmail.com>
Subject: Draft of Git Rev News edition 141
To: git <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>, Jakub Narebski <jnareb@gmail.com>, 
	Markus Jansen <mja@jansen-preisler.de>, Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, 
	=?UTF-8?B?xaB0xJtww6FuIE7Em21lYw==?= <stepnem@gmail.com>, 
	Taylor Blau <me@ttaylorr.com>, Johannes Schindelin <Johannes.Schindelin@gmx.de>, 
	Tian Yuchen <cat@malon.dev>, Ravi Mistry <rmistry@google.com>, 
	Eric Sunshine <sunshine@sunshineco.com>, Abhijeetsingh Meena <abhijeet040403@gmail.com>, 
	Kristoffer Haugsbakk <code@khaugsbakk.name>, Phillip Wood <phillip.wood@dunelm.org.uk>
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

A draft of a new Git Rev News edition is available here:

  https://github.com/git/git.github.io/blob/master/rev_news/drafts/edition-141.md

Everyone is welcome to contribute in any section either by editing the
above page on GitHub and sending a pull request, or by commenting on
this GitHub issue:

  https://github.com/git/git.github.io/issues/880

You can also reply to this email.

In general all kinds of contributions, for example proofreading,
suggestions for articles or links, help on the issues in GitHub,
volunteering for being interviewed and so on, are very much
appreciated.

I tried to Cc everyone who appears in this edition, but maybe I missed
some people, sorry about that.

Jakub, Markus, Kaartic and I plan to publish this edition early on Wednesday
December 2nd, 2026.

Thanks,
Christian.
