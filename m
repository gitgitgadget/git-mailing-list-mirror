Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212361;
	b=MhTG+TGqzfgFdXOoKZDcgVY9rd7pgn0w+MiX+xEdH8Z0baV/Fd7Qhc6vBs3r3rYIxgr/
	 Vslk2vRUmX2bHn9WRhBjHaFSbZMHkDYNsmXzGBIXyGDmELePZF+H4rSgNeBffN6eeCKb5
	 PtfvShc3fe9EDlBlNpPOYV+OLs5QGIc+InRwuszF/CQrNos5L1so2NeHTMtOHJN0ZtiH4
	 /pi7nNfAupf5FCeIamdnMilv+BT+/mxPNH2PogY7tXHrUQ4Z9S7kYdDv09zvOnIKY9p58
	 xRhC4/MCqz02ZExWNwRrU4QN6GJbnIa72YD1OiJ61FGSY9rpZzvProAdVtDPWbi8Ilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212361;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WA5x9UGgyqeSYNmPqFWUeMQGdG/s53+fYvlzkcGdLp8=;
	b=aAw+/ZXEEnCQv0AeNR0jORhIl7uQ/ohOk477GhLpUXZVFzq1dnk0P1A8HkaFwcpImaTG
	 p8VCeWvnPzqOjrlbqhL57H+iYkJUldiXFMtMkQDnqYB7KxPEfb72vXW1Wf99Flcb0WzYr
	 oxRstdS9+y+BXpG7Xbp1y3OtDP3XeKBbDCbkGxqYohn5WL7ZXKe7qm9/Q4HGOTTYWiySd
	 B/2pXO3nxZpHmYDyrl7PYxwgbPEZE4cW0cUcRS4r4ahVY03aNia2WKrkadyWhh57kRldK
	 XGfHLgfbEQ5C5LyWF80nrA9jpnAKw4hPrIkS8BtshCN6Xr2Yt2v5FHhXgWiFZS3eDDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.16
Received: from bsmtp2.bon.at (bsmtp2.bon.at [213.33.87.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28702606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 15:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28702606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp2.bon.at (Postfix) with ESMTPSA id 4jwqLl5WYpzRnlT;
	Fri, 25 Dec 2026 16:25:51 +0100 (CET)
Message-ID: <9b0e08eb-e229-4f6c-8a49-43f01fd227ab@kdbg.org>
Date: Fri, 25 Dec 2026 16:25:51 +0100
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
Subject: Re: [PATCH] gitk: Accept pixel font sizes in config
To: Star Scattered <star.scattered@gmail.com>
Cc: Git Mailing List <git@vger.kernel.org>
References: <20261222104636.21199-1-star.scattered@gmail.com>
 <8d43b951-78a7-4b74-a1ec-65c7aa1c69ff@kdbg.org>
 <CANG-pENJPgpF7YEhb0xwx0WtYTHeqx6HgFfbRonCv=2D7rjykA@mail.gmail.com>
 <432e43aa-0cdc-4398-8c65-46c78bc403c0@kdbg.org>
 <CANG-pEOiemBquWi21Rmwe9CykA7XJsoFvRQW7jV4bM+=r2h9zQ@mail.gmail.com>
Content-Language: en-US
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <CANG-pEOiemBquWi21Rmwe9CykA7XJsoFvRQW7jV4bM+=r2h9zQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 23.12.26 um 17:01 schrieb Star Scattered:
> OK.  I've expanded the "why" and "where", and context.
> 
> gitk: accept pixel font sizes to fix distorted bitmap fonts
> 
> Bitmap fonts ship only at a few fixed pixel sizes, for example Gohu has
> 11 px and 14 px sizes.  Other applications use these sizes directly:
> MacVim with "set guifont=GohuFont:h14" and VS Code with
> "'editor.fontSize':14" both render the native 14 px glyphs.
> 
> In gitk the same font looks broken.  Gitk stores font sizes in points,
> and Tk converts points to pixels using [tk scaling] (4/3 at 96 DPI
> Windows displays, or 1.3339 on macOS).  No integer point size maps to
> 14 px: on macOS 10 pt gives 13.34 px and 11 pt gives 14.67 px.  The font
> renderer then scales the 14 px bitmap to a non-native size, and stems of
> equal width come out uneven.  In Gohu the stem of "i" is 3 px wide while
> the stem of "j" is 2 px:
> 
>       ###          ##
> 
>  ########       #####
>       ###          ##
>       ###          ##
>       ########     ##
>                    ##
>             ########
> 
> In gitk the user has no way around this.  [tk fontchooser] returns only
> point sizes.  Tk itself accepts negative sizes as pixels (see
> https://www.tcl-lang.org/man/tcl9.0/TkCmd/font.html#M26), so a user
> could put "set mainfont {Gohu -14}" in ~/.config/git/gitk.  However,
> commit 0ed1dd3 ("gitk: Keep track of font attributes ourselves instead
> of using font actual") converts negative sizes in `parsefont` to integer
> point sizes so that `incrfont` (Ctrl-+/Ctrl-- font resizing) only sees
> positive sizes.  That conversion rounds -14 px to the nearest point
> size: 10 pt on macOS (13.34 px), 11 pt on Windows (14.67 px).
> 
> Thus, keep negative sizes from the config file:
> 
> - `parsefont`: accept negative sizes as-is,
> - `incrfont`: step negative sizes in pixel units (more negative to
>   grow), clamping at -1.
> 
> With this change "set mainfont {Gohu -14}" in ~/.config/git/gitk
> renders the native 14 px glyphs.
Thank you, this makes very clear what the problem is and how it is
solved. Mind resending the patch with this commit message?

-- Hannes

