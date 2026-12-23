Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017457;
	b=A6WYwHq0uBY9AnDsC/voVgx4PmM+mbNziGv+bVMZaGC7bowM0uKiAqlcK9NoeuwzmPCd
	 BaB4limSBoYidvF5wW/Egp2VY3NHk+qX+Pyc+eUWY3WEU4TMbVP7l2hfS5HleQWZBWhgc
	 lcG1YWW8rWbwzeqkyxNUy7082M9LvENlAUW1mijUVEXxlKFWgsjTb/LjVysPF4ROD2PHF
	 6MY/Eoq1jtFqya7BW71RbyyRqAHwQp3xJg/geolXAuOKGpg6qHAPJWgtRcC9SY+SMmuQY
	 /J2OX/xqMZtP6GojzSMp9Ne1peGDZ5MrLvQhauizrpMQrx2nueF0h/krhxRrtQNEkjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017457;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3BrJi68dP0u1dBsRzEv/F6Gea3rkrndGyiAWJmbikfo=;
	b=v6PCZ4PAJ8udsMoSzd18WhAR9K0LmfH61APf1MPK0TfwRPwTRJ46hx9HeJhva883CSYe
	 NumI+L0eUz2DlblogdrOyxLuFPhD8UKslfFcFB+GPJMZUBtFYQoXOuSAmyMmm6GN3tDxT
	 jTjFFrmjL7qBlg9ZqQ9dLePlf6ftXbjloBD1/CpHEReX+03p659CahhlhHHRUYc4GtNAl
	 lQLmk+e7CBOkCmS10otXJCmSqhbg2nV7So/+E1oreHGUB8E+UL5eBGigB7Vxh486pM+xq
	 eQ43pPS0FOZbYmGZrcQWpEyKtDwlLaPAP2vSjjUVQM9+4SDCmFVa02MFXGOvgtTwJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.15
Received: from bsmtp1.bon.at (bsmtp1.bon.at [213.33.87.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B43606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp1.bon.at (Postfix) with ESMTPSA id 4jvRGc19l6zRpKW;
	Wed, 23 Dec 2026 10:17:28 +0100 (CET)
Message-ID: <8d43b951-78a7-4b74-a1ec-65c7aa1c69ff@kdbg.org>
Date: Wed, 23 Dec 2026 10:17:27 +0100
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
To: Tomasz Jamroszczak <star.scattered@gmail.com>
References: <20261222104636.21199-1-star.scattered@gmail.com>
Content-Language: en-US
From: Johannes Sixt <j6t@kdbg.org>
Cc: git@vger.kernel.org
In-Reply-To: <20261222104636.21199-1-star.scattered@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 22.12.26 um 11:46 schrieb Tomasz Jamroszczak:
> 0ed1dd3 converted negative sizes (which mean pixels, see
> https://www.tcl-lang.org/man/tcl9.0/TkCmd/font.html#M26) to points in
> order to keep incrfont using positive sizes. The integer rounding breaks
> bitmap fonts when [tk scaling] is not a round number (e.g. 1.3339 on
> macOS: -14 px became 10 pt, rendered at 13.34 px).
> 
> Thus:
> 
> - parsefont: accept negative size,
> - incrfont: step negative size away from zero, clamp at -1.
> 
> [tk fontchooser] returns only point sizes, so pixel sizes (needed for
> bitmap fonts with non-integer [tk scaling]) can be set up in the
> ~/.config/git/gitk config file with [set mainfont {Terminus -14}].

I am sorry, but I have a hard time understanding what the problem is.
Please describe the user-visible problem at the beginning of the commit
message. Without that it isn't really possible to tell whether the
chosen implementation solves the problem in the right way.

(And despite being the maintainer of Gitk, I have by no means a firm
grasp of everything that the program can do. So, please do provide some
context that guides beginners-but-not-quite in the direction of where to
look and what is going on.)

> 
> Signed-off-by: Tomasz Jamroszczak <star.scattered@gmail.com>
> ---
>  gitk | 22 ++++++++++------------
>  1 file changed, 10 insertions(+), 12 deletions(-)
> 
> diff --git a/gitk b/gitk
> index 9506739..86ad221 100755
> --- a/gitk
> +++ b/gitk
> @@ -8833,8 +8833,6 @@ proc parsefont {f n} {
>      set s [lindex $n 1]
>      if {$s eq {} || $s == 0} {
>          set s 10
> -    } elseif {$s < 0} {
> -        set s [expr {int(-$s / [winfo fpixels . 1p] + 0.5)}]
>      }
>      set fontattr($f,size) $s
>      set fontattr($f,weight) normal
> @@ -8870,25 +8868,25 @@ proc fontname {f} {
>      return $n
>  }
>  
> +proc stepfontsize {size step} {
> +    if {$size > 0} {
> +        return [expr {max(1, $size + $step)}]
> +    } else {
> +        return [expr {min(-1, $size - $step)}]
> +    }
> +}
> +
>  proc incrfont {inc} {
>      global mainfont textfont ctext canv cflist showrefstop
>      global stopped entries fontattr
>  
>      unmarkmatches
> -    set s $fontattr(mainfont,size)
> -    incr s $inc
> -    if {$s < 1} {
> -        set s 1
> -    }
> +    set s [stepfontsize $fontattr(mainfont,size) $inc]
>      set fontattr(mainfont,size) $s
>      font config mainfont -size $s
>      font config mainfontbold -size $s
>      set mainfont [fontname mainfont]
> -    set s $fontattr(textfont,size)
> -    incr s $inc
> -    if {$s < 1} {
> -        set s 1
> -    }
> +    set s [stepfontsize $fontattr(textfont,size) $inc]
>      set fontattr(textfont,size) $s
>      font config textfont -size $s
>      font config textfontbold -size $s

