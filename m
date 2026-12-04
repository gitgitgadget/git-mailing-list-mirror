Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390482;
	b=ecPTjTkfAUbMbmEAd4GqA6tp8n1zQB1JHyhFzblqGUEoa4xY9NcGOTVoxG/1KH86Y4hb
	 8IXggb8qNpYMzR5b0SDbeidS4b5FfqIKAuIAje5SJJwqmzaGGQlCgtjzH/rroMEveJHxZ
	 IK1IinWAKKCFdY+ZMO/ta8Zi+PbkRg6v434rXN+qomhTniNsKJuygQzWWVFGc414RT9s8
	 ldnMk0OqQdyYI/J5QOlX28rTFy/kvT01WF+p5SHbXTphBwef9w572WwlOWnL+d0y/ZXjh
	 8xTg/gOrGldQ+StkzmJjBiejuBf5NG7R4ztTX5Q1SHUzxvIkLCvNoSEt4K+qApXuD1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=XL7kzlOxr9unkKxyYWdQun1wOGgbu8LSjrDo/znSDmI=;
	b=rMnJF/7WCEhw6NSrpKW/ZREXR7iFKQrBymKoV748rYOuVqg4A4UDj4p7gnj/oUrZubDE
	 DBW7vzcudnKUdQriCUzrU3IdqgqD1OPWGHdyxvPvvsOFwotTx3iI+4ply5YridaTkPcJA
	 8A7HFh5o/0KbNwHvsDzeW4XYXW9LmuPMAxcrjf+TcPCsSckC81rR3NXTSlv80fYuSgScp
	 fUP6cXQ0m9S/GKG4WZK705CnYZOcyost3btZ3XBxuq+RnRek1Cx0LkrS4MUUSWvVE9+yp
	 5SJbpYayNwFwteLj9KQ+W6ZVvQjZkMZROodkgnK2bojK/IbK3fjlLbdSLyQX2FGhQjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+gxqtv9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97A5606A33C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 13:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97A5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+gxqtv9
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1311878a12.1
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 05:21:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796390480; cv=none;
        d=google.com; s=arc-20260327;
        b=UNZPNIAFJYRDIz9CjqcYG2EG//Pa4cPZUWfMK4lqC5t7jX7e6M3CYxdwfqZpdlqq4k
         wr44iKwPqCixQPQ5U7ljGq4mNLcNamYqRKT5W/2yZ+cMYw4xGWBIK11WmjKF3e4AUrGH
         JlE7HcF4fqwTO7QN0io08n+92pS02b8vwiyKoEX6rZacdu1HNrk9gdxBWdpN00aZd7Ea
         VxJv3RY03N9oke5wk716+JN+igTGWHjRnkGfUsN09bY0A1xyoXTm0e0VeB9SP5ZDZvrX
         6iIuXSwpz86NvjfJ9OnnZiK7OGb6WiGeFMD/1OJSvS6O2hgWy4oHkdPmSmc/OyJyKjRI
         kVYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XL7kzlOxr9unkKxyYWdQun1wOGgbu8LSjrDo/znSDmI=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=GfglJXbRsJHopnZc8cVWsldMk79bg6XmJ+ZVo2XMpBo17uFu318V4g+yDSdf0nw5u/
         eoRURDQUzEdNQWOrOB7PgPMlvh5K59WhN5A8sB6W0+lNCORup+/MwzlEeW71fFbB4PTU
         G5Qz3RSKRxpgRJmr8LzcM+Adldjmh8PtOAtP5GBH57/mL717qcusk9roZWSjDG+22PHZ
         GP2Hte+0ZNVGaKWBsoF8GtzuVu1mIP3d0MaunfCaiB94NqvtNSVOka7jciMhbpyY9ii3
         6Ngm/NK56UoF8WgldaGzCDy/tNaX4jwrfXDdZA/6uZOn/gbeHpb0ATdsz1dBj22xbTJT
         G0yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390480; x=1796995280; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XL7kzlOxr9unkKxyYWdQun1wOGgbu8LSjrDo/znSDmI=;
        b=q+gxqtv9cAAQ3eQTMOLIemDi253uEmDZeVn4bTVmMPq0Nt6tY+XmxAujNXqB4LZ2Cg
         aDbxpAJOual1udamaidZ026IOpsEtaLsbEKVHNJhVwRiv66ACvvrocZWxw06Yi27J+6T
         6JvDGdGBH2RQkPoZVHSA73yAYatZNxq9cKZCtJKPec4JVWWS10gf67aDxIbbqBWPeG5H
         6JvEQpNGZI30kEP5/veBi3AZbDbEzWXKnnHy9YZHgrognlmzxub/TQVPGDKQ2r3VDxAx
         QYqDQ0JlzvihZj+Th4AXuvvnl/SNGdkHMD2h1hA4I1imvGpTOK/C1oI2y2R/kFYIQIdR
         8TYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390480; x=1796995280;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XL7kzlOxr9unkKxyYWdQun1wOGgbu8LSjrDo/znSDmI=;
        b=iC1xFBcRGxV46Y9fU/lTrQ+TH2UDYVuq7v7Gm8Pf/j7lLASlcUxU5J0K0Hvb2W5OOC
         iyecpecTALGT2eierHvrc9piuIzCjZWTxPvAYyyUqdfLK8InTyHmDZMDQF0gUjKqXY6+
         ZRcqeEQ8BDsDp/cPYt/htsPyeG/Otxzr1jlHcqFawGQYcZcZqIahmb7EggUpp56pMdjb
         uwdXQbkDSbbmV/0rmJlJyOaRFk9bEBfcuKZVCTEhtDXcatGMc7tQkOOjjT8XV4XAgiUT
         iRar4U1BpoSqNWr7d9+hemi/JWqkCbdwGBphO0F9afmSc4sK3dnBbVnN20KKhSH566bd
         EItg==
X-Gm-Message-State: APuU4Z9uBZjWknpkH7WQYO46Ph6uA3r+2qUIBOEIgepVLyw/PJJ+IV+d
	yrh+kpdYJiGJdz8cjIdcAfl5raadpTUUkdjf7Mvyg9ry/tCkh8Ix/I+KuZgMYM52zf+YY3Cda+y
	judncWZHYO8D5RoClTjpRT7n70rr7SI57VirV
X-Gm-Gg: AZFdTZfzKMiQ0TL1ATkvgkOk6S1Pj3uDSJnvXt9Ll8fgmLtblN4DVOR/Ea7UVVByMBh
	I+xpWIF3tDm628gBjl2I5jz007ax6Kr10A0yfCYuNmtiMa3VZH2Ud1A3gGID6u7IX2OfVHppP4G
	vNZkBsUrZMgZsl8oJM3avft6l9VyMY/vaR4isIoHEKeJhAoxRegSSf1KFBtvirNyT4cC3ZlWE2C
	RRoXS2YOxnQee8v1kgEw9hSaObAdQ2CzFol6ZLhdRhw7j4a+eoN7tnpaJi1z0FL/KZehlKXtUxe
	/15q1FzB964QWHNCjZpHpzbK2p/wKTpvcRbdMKEMkscxDFMIqvOykGCVfTJ31YCFTlRX+MLt2rJ
	Qme+RuTmSRYxj1I4FB5S4uh1mHTVsNYLXYEdTHMIvLUQtwDaSgFA9fkYZtywm5p8NR05yow==
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id
 4fb4d7f45d1cf-6bc9c465f10mr2613900a12.3.1796390480021; Fri, 04 Dec 2026
 05:21:20 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Sarvesh Haldikar <srhaldikar711@gmail.com>
Date: Fri, 4 Dec 2026 18:51:07 +0530
X-Gm-Features: Aa3M54rISkXvBan0M6m2nB3p5ifhC2AZsjqIKhWAYB5XoYD9-GNMZ6Qb7mnWwxk
Message-ID: <CA+d36Y-CvtovxdSZehaCk-LW4W2kU0H+ujHpPHiwRtso9SXsgg@mail.gmail.com>
Subject: Docs: remaining TODO sections in gitprotocol-http.adoc
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

While reading through Documentation/ in the current master, I noticed
that gitprotocol-http.adoc still has several TODO placeholders where
the text was never written:

  - ~line 366: "TODO: Document this further." (want/have list format)
  - ~line 463: "TODO: Document the pack based response"
  - ~line 477: "TODO: Document the non-pack response"
  - ~line 480: "TODO: Document parsing response"
  - ~line 528: "TODO: Document this further." (push commands)

There is also the TODO at ~line 443 (the error when no "want" lines
are requested). I saw the recent threads about invalid "want" handling
(Nov 2025) and the no-"want" error in upload-pack (Feb 2026), so I
assume that one is being handled and I am leaving it alone.

I searched the list archive for "gitprotocol-http" and did not find any
discussion about the five items above. Are these gaps already known, or
is anyone working on them?

I am not a protocol expert and cannot write the technical details on my
own, but I would be happy to help with the documentation side (wording,
structure, formatting) and send a patch if someone can point me to the
best reference for the intended behavior, for example the relevant code
in the source tree or gitprotocol-v2.

If some of these sections are better left as they are, or if there is a
smaller documentation fix that would be more useful to start with, I am
glad to hear that too.

Thanks,
Sarvesh Haldikar
